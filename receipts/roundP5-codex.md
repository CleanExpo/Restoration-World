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
session id: 01a128f3-ae48-7d40-9e5b-207c4b5a1040
--------
user
Read docs/checks/PHASE4-REVIEW-PROMPT.md and follow it exactly.
codex
I’ll read the Phase 4 review prompt and follow its required checks and reporting format.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "Get-Content -LiteralPath 'docs/checks/PHASE4-REVIEW-PROMPT.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 247ms:
C:\Users\Disaster Recovery 4\Documents\WindowsPowerShell\Microsoft.PowerShell_profile.ps1 : Cannot dot-source this 
command because it was defined in a different language mode. To invoke this command without importing its contents, 
omit the '.' operator.
At line:1 char:1
+ . 'C:\Users\Disaster Recovery 4\Documents\WindowsPowerShell\Microsoft ...
+ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    + CategoryInfo          : InvalidOperation: (:) [Microsoft.PowerShell_profile.ps1], NotSupportedException
    + FullyQualifiedErrorId : DotSourceNotSupported,Microsoft.PowerShell_profile.ps1
 
# Phase 4 harness review brief (cross-vendor, round P5 - re-checks receipts/roundP4-codex.md blocking findings 1 and 2)

This is a quality-assurance review of a game's test harness: does each check measure what it claims, and does each control show that the check can fail?

You are an independent reviewer. Round P4 returned BLOCKED with two blocking findings: (1) privileged control requests that fail transport checks (malformed /test/reset, /test/fixture, /test/goto; oversized /test/goto) were rejected in http-server.ts before logging, so the attempt log showed zero attempts; (2) check_completion.py used only the last control and ignored earlier attempts, so a real sequence (goto, rejected hidden reflect, goto, three smoke actions) passed. The change since P4: (1) the service now logs a rejected control attempt (control, status 400 or 413, state unchanged) for each of the three controls, with a test over HTTP; (2) check_completion.py now takes the service's attempt count captured just before the client launched (run_harness.py reads it from /test/evidence), requires the first attempt after it to be the run file's accepted setup goto, rejects any other control after it, and requires exactly one command attempt per action; tools/forgery_controls.py adds F11 to F13, built from the real records. Before the change, F11 and F13 were accepted by the old checker (observed), so the controls can fail. First state, for each of P4 findings 1 and 2, whether it is resolved, with file and line. Then review the whole harness again. The P4 notes (checkpoint positions (after_action) not verified; attempt snapshots mutable in-process; probe.gd does not exercise --rw-run or reset/goto/fixture; debug_console.gd reads /world without a test-mode check; gen-gdscript.ts hardcodes schema version 1; bench raw samples not kept) and P3 notes 6, 11, 12 and 14 are known and still open as notes; do not treat them as new blockers unless you judge them blocking. Review the Phase 4 playtest harness against docs/BRIEF.md (section PLAYTEST HARNESS and ARCHITECTURE RULE), docs/PLAN.md (Phase 4) and docs/GAME_SYSTEMS_CONTRACT.md. Read only:

- This repo: docs/BRIEF.md, docs/PLAN.md, docs/GAME_SYSTEMS_CONTRACT.md; client/project.godot, client/export_presets.cfg, client/core/*.gd, client/debug/*.gd, client/harness/*.gd, client/harness/runs/*.json, client/tests/*.gd, client/tests_control/*.gd; tools/*.py, tools/*.gd, tools/*.ps1, tools/bench_config.json; receipts/roundP4-codex.md (findings only), receipts/phase4/*.json, receipts/phase4/phase4-check.txt, receipts/phase4/control/*.json.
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

Report numbered findings, each tagged BLOCKING or NOTE, with file and line. Finish with exactly one line: `VERDICT: CLEARED FOR USE` or `VERDICT: BLOCKED`.

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'docs/BRIEF.md','docs/PLAN.md','docs/GAME_SYSTEMS_CONTRACT.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "rg --files client/core client/debug client/harness client/tests client/tests_control tools receipts/phase4 'D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service' 'D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema'" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'receipts/roundP4-codex.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 189ms:
client/tests_control\test_must_fail.gd.uid
client/tests_control\test_must_fail.gd
client/debug\run_executor.gd.uid
client/debug\run_executor.gd
client/debug\debug_console.gd.uid
client/debug\debug_console.gd
client/tests\test_rw_types.gd.uid
client/tests\test_rw_types.gd
tools\check_types.py
tools\check_completion.py
tools\bench_config.json
tools\bench.py
tools\forgery_controls.py
tools\export_check.py
tools\install_templates.ps1
tools\test_check_completion.py
tools\run_harness.py
tools\phase4_check.py
tools\pck_list.gd
tools\parse_check.ps1
client/harness\benchmark.gd
client/harness\bench_scene.gd.uid
client/harness\bench_scene.gd
client/harness\benchmark.gd.uid
client/harness\probe.gd
client/harness\bench_scene.tscn
client/harness\probe.gd.uid
client/core\boot.gd
client/core\service_client.gd.uid
client/core\service_client.gd
client/core\rw_types.gd.uid
client/core\rw_types.gd
client/core\http_json.gd.uid
client/core\http_json.gd
client/core\boot.gd.uid
client/harness\runs\p4-smoke.json
client/harness\runs\p4-negative.json
client/harness\runs\control-wrong-assertion.json
D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema\world.schema.json
D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema\schema.test.ts
D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema\gen-gdscript.ts
receipts/phase4\run-harness.json
receipts/phase4\phase4-check.txt
receipts/phase4\phase4-check.json
receipts/phase4\p4-smoke.service-evidence.json
receipts/phase4\p4-smoke.record.json
receipts/phase4\p4-negative.service-evidence.json
receipts/phase4\p4-negative.record.json
receipts/phase4\export-check.json
receipts/phase4\control-live-service.record.json
receipts/phase4\control\run-harness.json
receipts/phase4\control\control-wrong-assertion.service-evidence.json
receipts/phase4\control\control-wrong-assertion.record.json
receipts/phase4\control\control-missing-scene.json
receipts/phase4\control\control-live-service.record.json
receipts/phase4\bench-selftest.json
D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service\world-service.ts
D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service\world-service.test.ts
D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service\serve.ts
D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service\http-server.ts
D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service\check.cmd

 succeeded in 213ms:
# RESTORATION WORLD �?" BRIEF v1.4 (Godot 4.7 client, staged build)

Change from v1.3: decision 12 (onboarding count) updated to 21 and applied in LEVEL_MANIFEST v0.5; open list updated. Nothing else changed.

## AUTHORITY
- Authorised: every step PLAN allows, done by the agent on this machine (installs, branches, draft PRs, running, filming, reading frames). The founder does not run commands or edit files.
- Source order, highest first:
  1. Legal, safety and security rules (any source).
  2. Founder Master Intent v1.2 (Google Drive).
  3. Linear "Project $3B Spec 03".
  4. Spec 06.
  5. Linear UNI-2774.
  6. This brief and LEVEL_MANIFEST.md.
- A conflict stops only the affected unit and is written to DECISION_REGISTER.md. Independent units continue.
- Scoped blocking: a decision blocks only the levels that declare it as a prerequisite. Global gates (governance, manifest ratification, protected actions) block everything.

## FOUNDER DECISIONS RECORDED (9 October)
1. Blocking model: split. Global gates stop everything; scoped deferrals stop only dependent levels. Legal, safety and security rules rank highest.
2. Governance: canonical copies in this repo under docs/governance/, fingerprinted. Desktop copies are mirrors and must match or the run stops. Only the founder approves rule changes.
3. Governance replacements: self-improvement charter adopted with the sandbox swapped for a local folder; enforcer-v1 brief to be read and adapted from Pi-Dev-Ops (provisional); standing-loop doctrine with the blocked-level rule added (provisional).
4. Level manifest: levels 1�?"22 structure approved; exact checks written before each level is built.
5. Spec 03 gaps: temporary worker, non-game dashboard, engagement-trap rules and unsafe-shortcut limits go into tier B. External provider, creator, scenario publishing and XR are deferred with founder approval (decision 5).
6. Professional evidence: simulation never reaches DEMONSTRATED or VERIFIED on its own. DEMONSTRATED needs a named practical assessor's sign-off. VERIFIED needs a qualification record or employer sign-off. All evidence expires and can be revoked. Assessors are not yet named.
7. Engine: Godot 4.7.
8. Build order: ahead of the Founder Master's order, playable slice only, fictional data.
9. Identity: one local test identity. Real identity model not decided; levels 23�?"24 blocked.
10. First player: owner first. Technician claim kept only as level 2 as the loop proof; the rest of the technician pathway belongs to CARSI.
11. Scope: this game covers Business Coaching, the Staff pathways and NRPG onboarding.
12. Onboarding count: build to 21, per Spec 03 section 9.5 (founder answer recorded in GOVERNANCE.md). The founder's earlier figure of 24 (Founder Master) is unverified; logged as DR-001 in DECISION_REGISTER.md. Applied in LEVEL_MANIFEST v0.5.
13. Asset generation: included free inference only, with no overage. Metered or rented compute banned. Each asset logged with source and licence.

## OPEN (blocking)
- Assessor names for DEMONSTRATED and VERIFIED sign-off (decision 6).
- Governance files: enforcer-v1 brief to be read and adapted; standing-loop doctrine to be confirmed.
- Approval of listed GAP rows (gate G3). The LEVEL_MANIFEST.md v0.5 onboarding change is ratified (gate G2).

## ROUND 0 / ROUND 1 / ROUND 2 �?" CROSS-VENDOR REVIEW GATE
- Review files: docs/BRIEF.md, docs/PLAN.md, docs/LEVEL_MANIFEST.md, docs/GOVERNANCE.md.
- Run: `codex exec` with stdin closed. Output to receipts/roundN-codex.md.
- Blocking findings halt the next phase. Up to three rounds. Still blocking after three: stop and report.
- The review gates the next phase only. It does not certify the build.

## ARCHITECTURE RULE
- ONE WORLD STATE, MANY RENDERERS. Rules live in a headless, deterministic, event-sourced service (TypeScript, Unite-Group apps/web, fictional data, test identity). Godot renders, captures input and sends commands. It never owns a rule.
- The service reproduces scenario.ts semantics (command, expectedRevision, replay). Parity tested end to end, including revision conflicts and replay.
- Mission Control's World tab reads the same state.
- JSON schema defined once; GDScript types generated from it.

## PLAYTEST HARNESS
- DebugConsole autoload, compiled out of player builds. Verified by an export scan AND a smoke test on the exported client that attempts debug controls; the build fails if any succeed.
- Privileged controls (state, equipment, goto) target an isolated test service only. Normal commands still pass server-side permission and revision checks; negative tests cover both.
- Scripted runs end with a completion record listing actions run and assertions run. The runner rejects any run whose counts don't match the file or that lacks required checkpoints.
- Filming with Movie Maker is record-keeping only. Performance is a separate live wall-clock benchmark: warm-up, fixed duration, identical settings, average plus 1% low frame time, and a stall threshold stated in advance.
- Material audit is semantic: correct roughness channel, normal orientation, scale and tiling, not just presence of a map.

## LEVELS
- Defined only in LEVEL_MANIFEST.md. Do not reorder or invent levels outside it.
- Each level declares prerequisites. A blocked prerequisite marks the level BLOCKED with the reason; dependent levels are BLOCKED too.
- A level is DONE only when every manifest rule passes. Receipts name both repositories (client and service) and the exact commit of each, the schema, scenario data, asset and settings digests, the acceptance script identity and the exported build identity. Any change to those makes DONE stale until revalidated.
- Continuation: after each DONE, select the next unblocked level. Never cross a blocked prerequisite.

## EVIDENCE AND LANGUAGE
- Ladder: LEARNED ��' REMEMBERED ��' SIMULATED ��' DEMONSTRATED ��' VERIFIED. Simulation cannot reach DEMONSTRATED or VERIFIED alone (decision 6).
- Never "certified" or "ready for certification" against a person.
- Simulation values are labelled simulation. Reputation, Business Credits, Capability and Industry Contribution are four separate values. Simulated scores never create professional status.
- Australian and New Zealand addresses, AUD and local time.

## ASSETS
- Textures and skies: Poly Haven (CC0), licence recorded per file.
- Buildings and rooms: modular kit modelled in Blender.
- Equipment and props: included free inference only, no overage (decision 13). Metered or rented compute banned. Each asset logged with provider terms, output licence and source.
- Blender headless cleanup; gltf-transform optimisation. Budget: under 150,000 triangles on screen, under 2 GB textures resident.

## RECEIPTS AND REPORTING
- receipts/<level>/ holds the run recording, checkpoints, completion record, test results, material and performance reports, and the cross-vendor review.
- One draft PR per tier with receipts linked. Never marked ready. Never auto-merged.
- After each level: update docs/RECEIPTS.md and docs/HANDOFF.md.

## STOP CONDITIONS
1. Money: any purchase, rented compute, credits beyond plan balance, paid asset or plugin.
2. Credentials: any sign-in the agent doesn't already hold.
3. Identity: levels 23�?"24 wait for the identity ruling.
4. Production: nothing published, promoted, merged or sent to players. Staging sign-off does not authorise the Paying Clients release; that is a separate founder action.
5. Founder intent: a conflict goes to DECISION_REGISTER.md; the affected unit stops.
6. A blocking review finding not cleared in three rounds.
7. Governance not in place (see GOVERNANCE.md): no protected action runs.
# PLAN v1.5 �?" Restoration World

Change from v1.4: G2 status and scoped decisions updated for LEVEL_MANIFEST v0.5 (onboarding = 21). Nothing else changed.

## Two kinds of gate (consistent with BRIEF)

GLOBAL GATES (block all protected actions and all levels):
- G1 Governance: enforcer adapted, fingerprinted and in docs/governance/. Standing loop confirmed. Charter adopted.
- G2 Manifest ratified: founder ratifies the manifest version in use (v0.4 structure and v0.5 onboarding change both ratified).
- G3 Approved deferrals: every GAP row in the manifest crosswalk is either tested or founder-approved as deferred.

SCOPED DECISIONS (block only the levels that declare them):
- D-onboarding: RESOLVED (21 modules, manifest v0.5; DR-001). Blocks nothing.
- D-assessors: named professional assessors. Blocks L24 directly, L19 through its L24 prerequisite, and any evidence step that needs a sign-off.
- D-identity: real identity model. Blocks L23 and L24 directly, and L19 through its L24 prerequisite.
- No other level (including L20, L21, L22) inherits either decision.

Local, reversible work (allowed now, before any gate): writing docs, reading files, local analysis.

## Phases

Phase 0 �?" Local preparation (allowed now)
- Maintain docs/: BRIEF, PLAN, LEVEL_MANIFEST, GOVERNANCE.
- Read the enforcer-v1 brief from Pi-Dev-Ops and write a proposed adaptation for founder review. Read only; no changes to the Pi-Dev-Ops repo.
- Write canonical governance copies to docs/governance/ with fingerprints. No protected action.

Phase 1 �?" Global gates (G1, G2, G3)
- Founder approves enforcer and standing-loop versions (G1).
- Founder ratifies manifest (G2).
- Founder approves or rejects each deferral (G3).
- Protected actions remain blocked until all three are closed.

Phase 2 �?" Repository and toolchain (requires G1 and G2)
- Recorded founder exception (grill decision, GOVERNANCE.md): the LOCAL part of Phase 2 proceeds before G1 and G2 close �?" toolchain installs on this machine and the local repo restoration-world-r0. The REMOTE part (protecting main on GitHub, cloning from or pushing to CleanExpo/Restoration-World) still requires G1, G2 and founder-confirmed branch protection with no agent push credentials (UNI-2945). This exception covers Phase 2 only.
- Repo CleanExpo/Restoration-World exists (private, created 9 October). Protect main: PR required, review workflow required, no force push, no auto-merge.
- Clone to D:\RestorationWorld. Install Godot 4.7, Blender, FFmpeg via winget, with exact package IDs found by search. Install @gltf-transform/cli via npm. Add gdUnit4.
- Pin versions in receipts/toolchain.md.
- Hardware check in receipts/hardware.md. Forward+ first; Direct3D 12 fallback if Vulkan fails.

Phase 3 �?" Design and contracts (requires G2)
- Five design documents under docs/, named in the plan: RESTORATION_WORLD_BLUEPRINT.md, PLAYER_PATHWAY_MAP.md, GAME_SYSTEMS_CONTRACT.md, PROGRESSION_EVIDENCE_MODEL.md, SCENARIO_AUTHORING_SPEC.md. Each cites the Spec 03 section it implements.
- Reconcile with scenario.ts (codex/uni-2774-world-playtest). Parity test across reducer and service.
- Shared JSON schema; generated GDScript types.

Phase 4 �?" Harness before any level (requires G2)
- DebugConsole with export scan and exported-client smoke test; negative tests for privileged controls.
- Isolated test service for fixtures; server-side checks for normal commands.
- Run files end with a completion record; runner rejects mismatched counts or missing checkpoints.
- Separate live performance benchmark with stall threshold stated in advance.

Phase 5 �?" Foundation assets (requires G2)
- Modular room kit, shared environment, HUD theme, core equipment. Built before L1.
- Poly Haven (CC0) textures; included free inference only; Blender cleanup; gltf-transform.

Phase 6 �?" Levels (per manifest order, prerequisites enforced)
- Tier A L1�?"L8, Tier B L9�?"L20, Tier C L21�?"L22, Tier D L23�?"L24.
- Each level declares prerequisites. A BLOCKED prerequisite marks dependents BLOCKED with the reason.
- Before each level is built: exact checks written and shown to the founder.
- Scoped decisions block only these levels: D-assessors ��' L19 and L24; D-identity ��' L19, L23 and L24.

Stop conditions: money, credentials, identity, production release, founder-intent conflicts, blocking review finding not cleared in three rounds, governance not in place.

Release to Paying Clients is excluded. It needs a separate founder action after staging playtest.

Known open items: assessor names; deferral approvals; enforcer and standing-loop versions; CI status of CleanExpo/Unite-Group main unverified (2 October red; 5 October commit may have cleared it).
# GAME SYSTEMS CONTRACT (design v0.1, draft for review)

Implements: Spec 03 sections 9.1A, 9.1B, 9.7, 9.9, 10.1, 10.4. The contract between the Godot client and the service. Rules live only on the service side.

## Command and event model
- Client sends a command: { id, type, actor, payload, expectedRevision }.
- Service validates permission, revision and rule, then appends events and returns the new revision and a read model.
- Stale expectedRevision -> rejected with the current revision. Replay of the event log rebuilds identical state (parity tested against scenario.ts).
- The client holds no authority: a value it displays must exist in the service read model (L1 RUL-1).

## Rule families (service-owned)
- Consequence: effects of a decision card (drying time, cost, client satisfaction, reputation) computed by the service only (RUL-2a). A client-supplied effect value is rejected (NEG-2a).
- Unsafe shortcut: offered only with its consequence shown and marked as a simulation boundary (RUL-2b, NEG-2b).
- Permissions: role-based, with reason and audit entry on denial (NEG-3a, NEG-3b).
- Claim quality: every deduction traces to a stated rule (RUL-5c). Quality, not headcount, drives growth (RUL-5a). A two-person business with excellent quality beats a larger one with poor quality (RUL-5b).
- Earned progression: spending changes no earned value (RUL-14a, RUL-15). Finances move only from decisions and claim outcomes (RUL-14b).
- Mastery: a mastered scenario gives no repeat major points (RUL-17).
- Documentation: poor documentation lowers claim quality (RUL-11).

## Read models
- Same state feeds the game HUD, the non-game dashboard and Mission Control (RUL-4 parity, ACC-7c).
- Every value carries provenance; simulated values carry the label "simulation".

## Schema
- One JSON schema defined once; GDScript types generated from it (PLAN Phase 3). The client build fails if generated types are stale.

## Debug and privilege (BRIEF playtest harness)
- DebugConsole is an autoload compiled out of player builds, checked by an export scan and an exported-client smoke test.
- Privileged controls (state, equipment, goto) target an isolated test service only. Normal commands still pass server-side permission and revision checks; negative tests cover both.

## Determinism
- Service logic is deterministic given the event log and an explicit seed. No wall-clock or random calls inside rules.

 succeeded in 807ms:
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
session id: 01a128d9-29da-7b61-92d9-6eef1b5198f7
--------
user
Read docs/checks/PHASE4-REVIEW-PROMPT.md and follow it exactly.
codex
I�?Tll read the Phase 4 review prompt and follow its requirements.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "Get-Content -LiteralPath 'docs/checks/PHASE4-REVIEW-PROMPT.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 268ms:
C:\Users\Disaster Recovery 4\Documents\WindowsPowerShell\Microsoft.PowerShell_profile.ps1 : Cannot dot-source this 
command because it was defined in a different language mode. To invoke this command without importing its contents, 
omit the '.' operator.
At line:1 char:1
+ . 'C:\Users\Disaster Recovery 4\Documents\WindowsPowerShell\Microsoft ...
+ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    + CategoryInfo          : InvalidOperation: (:) [Microsoft.PowerShell_profile.ps1], NotSupportedException
    + FullyQualifiedErrorId : DotSourceNotSupported,Microsoft.PowerShell_profile.ps1
 
# Phase 4 harness review brief (cross-vendor, round P4 ���?" re-checks receipts/roundP3-codex.md findings 8 to 10; round P2 produced no verdict)

This is a quality-assurance review of a game's test harness: does each check measure what it claims, and does each control show that the check can fail?

You are an independent reviewer. Round P3 returned BLOCKED with three blocking findings and several notes. The blocking findings were: (8) declared actions were not bound to the commands the record says were sent; (9) intermediate states in a record were not compared with what the service held; (10) the service logged only accepted commands and permission denials, so rejected attempts (invalid, wrong stage, stale revision, id conflict, replay) had no independent record. The change since P3: the test service now keeps an append-only attempt log (every command and every privileged control, accepted or rejected, with actor, input as received, outcome, code, reason, HTTP status and the state after it), served on GET /test/evidence; tools/check_completion.py now requires that evidence and binds each recorded command, actor, response and state to the matching attempt, and binds each typed action to the id, revision and choice the run file implies; tools/forgery_controls.py replays the P3 attacks against real records. First state, for each of P3 findings 8, 9 and 10, whether it is resolved, with file and line. Then review the whole harness again. P3 notes 6, 11, 12 and 14 are known and still open as notes; do not treat them as new blockers unless you judge them blocking. Review the Phase 4 playtest harness against docs/BRIEF.md (section PLAYTEST HARNESS and ARCHITECTURE RULE), docs/PLAN.md (Phase 4) and docs/GAME_SYSTEMS_CONTRACT.md. Read only:

- This repo: docs/BRIEF.md, docs/PLAN.md, docs/GAME_SYSTEMS_CONTRACT.md; client/project.godot, client/export_presets.cfg, client/core/*.gd, client/debug/*.gd, client/harness/*.gd, client/harness/runs/*.json, client/tests/*.gd, client/tests_control/*.gd; tools/*.py, tools/*.gd, tools/*.ps1, tools/bench_config.json; receipts/roundP3-codex.md (findings only), receipts/phase4/*.json, receipts/phase4/phase4-check.txt, receipts/phase4/control/*.json.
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

Report numbered findings, each tagged BLOCKING or NOTE, with file and line. Finish with exactly one line: `VERDICT: CLEARED FOR USE` or `VERDICT: BLOCKED`.

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'C:\\Users\\Disaster Recovery 4\\.codex\\skills\\code-review\\SKILL.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "rg --files docs client/core client/debug client/harness client/tests client/tests_control tools receipts/phase4 'D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service' 'D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 222ms:
D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema\world.schema.json
D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema\schema.test.ts
D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema\gen-gdscript.ts
client/debug\run_executor.gd.uid
client/debug\run_executor.gd
client/debug\debug_console.gd.uid
client/debug\debug_console.gd
tools\test_check_completion.py
tools\run_harness.py
tools\phase4_check.py
tools\pck_list.gd
tools\parse_check.ps1
tools\install_templates.ps1
tools\forgery_controls.py
tools\export_check.py
tools\check_types.py
tools\check_completion.py
tools\bench_config.json
tools\bench.py
client/tests\test_rw_types.gd.uid
client/tests\test_rw_types.gd
D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service\world-service.ts
D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service\world-service.test.ts
D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service\serve.ts
D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service\http-server.ts
D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service\check.cmd
client/core\service_client.gd.uid
client/core\service_client.gd
client/core\rw_types.gd.uid
client/core\rw_types.gd
client/core\http_json.gd.uid
client/core\http_json.gd
client/core\boot.gd.uid
client/core\boot.gd
client/tests_control\test_must_fail.gd.uid
client/tests_control\test_must_fail.gd
docs\SCENARIO_AUTHORING_SPEC.md
docs\RESTORATION_WORLD_BLUEPRINT.md
docs\PROGRESSION_EVIDENCE_MODEL.md
docs\PLAYER_PATHWAY_MAP.md
docs\PLAN.md
docs\LEVEL_MANIFEST.md
docs\HANDOFF.md
docs\GOVERNANCE.md
receipts/phase4\run-harness.json
receipts/phase4\phase4-check.txt
receipts/phase4\phase4-check.json
receipts/phase4\p4-smoke.service-evidence.json
receipts/phase4\p4-smoke.record.json
receipts/phase4\p4-negative.service-evidence.json
receipts/phase4\p4-negative.record.json
receipts/phase4\export-check.json
receipts/phase4\control-live-service.record.json
docs\governance\enforcer\THREAT-MODEL.md
receipts/phase4\control\run-harness.json
receipts/phase4\control\control-wrong-assertion.service-evidence.json
receipts/phase4\control\control-wrong-assertion.record.json
receipts/phase4\control\control-missing-scene.json
receipts/phase4\control\control-live-service.record.json
receipts/phase4\bench-selftest.json
client/harness\benchmark.gd
docs\governance\enforcer\gatelib.py
docs\governance\enforcer\checks.json
docs\governance\charter.md
docs\GAME_SYSTEMS_CONTRACT.md
docs\DESIGN-REVIEW-PROMPT.md
docs\DECISION_REGISTER.md
docs\governance\enforcer\tests\test_gate.py
docs\governance\enforcer\tests\red_green.py
docs\governance\enforcer\ship.py
docs\governance\enforcer\run_review.py
docs\governance\enforcer\REVIEW-PROMPT.md
docs\governance\enforcer\receipt.py
docs\governance\enforcer\push-target.txt
docs\governance\enforcer\PRODUCTION-RULES.md
docs\governance\enforcer\pretool_gate.py
docs\governance\enforcer\make_receipt.py
docs\BRIEF.md
client/harness\bench_scene.gd.uid
client/harness\bench_scene.gd
client/harness\benchmark.gd.uid
client/harness\probe.gd
client/harness\bench_scene.tscn
client/harness\probe.gd.uid
client/harness\runs\p4-smoke.json
client/harness\runs\p4-negative.json
client/harness\runs\control-wrong-assertion.json
docs\checks\hook_install_proof.py
docs\checks\HOOK-INSTALL-REVIEW-PROMPT.md
docs\checks\L1-exact-checks.md
docs\checks\PHASE4-REVIEW-PROMPT.md

 succeeded in 265ms:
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

codex
I�?Tm using the code-review skill, with independent reviews of the service evidence, export controls, and benchmark. I�?Tll check the three P3 blockers first, then assess all seven requirements against the receipts.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths = @('"'docs/BRIEF.md','docs/PLAN.md','docs/GAME_SYSTEMS_CONTRACT.md','receipts/roundP3-codex.md','tools/check_completion.py','tools/forgery_controls.py','tools/test_check_completion.py','tools/run_harness.py'); foreach ("'$p in $paths) { Write-Output "FILE: $p"; $n=0; Get-Content -LiteralPath $p | ForEach-Object { $n++; '"'{0,4}: {1}' -f "'$n,$_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 878ms:
FILE: docs/BRIEF.md
   1: # RESTORATION WORLD ���?" BRIEF v1.4 (Godot 4.7 client, staged build)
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
  21: 4. Level manifest: levels 1���?"22 structure approved; exact checks written before each level is built.
  22: 5. Spec 03 gaps: temporary worker, non-game dashboard, engagement-trap rules and unsafe-shortcut limits go into tier B. External provider, creator, scenario publishing and XR are deferred with founder approval (decision 5).
  23: 6. Professional evidence: simulation never reaches DEMONSTRATED or VERIFIED on its own. DEMONSTRATED needs a named practical assessor's sign-off. VERIFIED needs a qualification record or employer sign-off. All evidence expires and can be revoked. Assessors are not yet named.
  24: 7. Engine: Godot 4.7.
  25: 8. Build order: ahead of the Founder Master's order, playable slice only, fictional data.
  26: 9. Identity: one local test identity. Real identity model not decided; levels 23���?"24 blocked.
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
  37: ## ROUND 0 / ROUND 1 / ROUND 2 ���?" CROSS-VENDOR REVIEW GATE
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
  63: - Ladder: LEARNED ������' REMEMBERED ������' SIMULATED ������' DEMONSTRATED ������' VERIFIED. Simulation cannot reach DEMONSTRATED or VERIFIED alone (decision 6).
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
  82: 3. Identity: levels 23���?"24 wait for the identity ruling.
  83: 4. Production: nothing published, promoted, merged or sent to players. Staging sign-off does not authorise the Paying Clients release; that is a separate founder action.
  84: 5. Founder intent: a conflict goes to DECISION_REGISTER.md; the affected unit stops.
  85: 6. A blocking review finding not cleared in three rounds.
  86: 7. Governance not in place (see GOVERNANCE.md): no protected action runs.
FILE: docs/PLAN.md
   1: # PLAN v1.5 ���?" Restoration World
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
  22: Phase 0 ���?" Local preparation (allowed now)
  23: - Maintain docs/: BRIEF, PLAN, LEVEL_MANIFEST, GOVERNANCE.
  24: - Read the enforcer-v1 brief from Pi-Dev-Ops and write a proposed adaptation for founder review. Read only; no changes to the Pi-Dev-Ops repo.
  25: - Write canonical governance copies to docs/governance/ with fingerprints. No protected action.
  26: 
  27: Phase 1 ���?" Global gates (G1, G2, G3)
  28: - Founder approves enforcer and standing-loop versions (G1).
  29: - Founder ratifies manifest (G2).
  30: - Founder approves or rejects each deferral (G3).
  31: - Protected actions remain blocked until all three are closed.
  32: 
  33: Phase 2 ���?" Repository and toolchain (requires G1 and G2)
  34: - Recorded founder exception (grill decision, GOVERNANCE.md): the LOCAL part of Phase 2 proceeds before G1 and G2 close ���?" toolchain installs on this machine and the local repo restoration-world-r0. The REMOTE part (protecting main on GitHub, cloning from or pushing to CleanExpo/Restoration-World) still requires G1, G2 and founder-confirmed branch protection with no agent push credentials (UNI-2945). This exception covers Phase 2 only.
  35: - Repo CleanExpo/Restoration-World exists (private, created 9 October). Protect main: PR required, review workflow required, no force push, no auto-merge.
  36: - Clone to D:\RestorationWorld. Install Godot 4.7, Blender, FFmpeg via winget, with exact package IDs found by search. Install @gltf-transform/cli via npm. Add gdUnit4.
  37: - Pin versions in receipts/toolchain.md.
  38: - Hardware check in receipts/hardware.md. Forward+ first; Direct3D 12 fallback if Vulkan fails.
  39: 
  40: Phase 3 ���?" Design and contracts (requires G2)
  41: - Five design documents under docs/, named in the plan: RESTORATION_WORLD_BLUEPRINT.md, PLAYER_PATHWAY_MAP.md, GAME_SYSTEMS_CONTRACT.md, PROGRESSION_EVIDENCE_MODEL.md, SCENARIO_AUTHORING_SPEC.md. Each cites the Spec 03 section it implements.
  42: - Reconcile with scenario.ts (codex/uni-2774-world-playtest). Parity test across reducer and service.
  43: - Shared JSON schema; generated GDScript types.
  44: 
  45: Phase 4 ���?" Harness before any level (requires G2)
  46: - DebugConsole with export scan and exported-client smoke test; negative tests for privileged controls.
  47: - Isolated test service for fixtures; server-side checks for normal commands.
  48: - Run files end with a completion record; runner rejects mismatched counts or missing checkpoints.
  49: - Separate live performance benchmark with stall threshold stated in advance.
  50: 
  51: Phase 5 ���?" Foundation assets (requires G2)
  52: - Modular room kit, shared environment, HUD theme, core equipment. Built before L1.
  53: - Poly Haven (CC0) textures; included free inference only; Blender cleanup; gltf-transform.
  54: 
  55: Phase 6 ���?" Levels (per manifest order, prerequisites enforced)
  56: - Tier A L1���?"L8, Tier B L9���?"L20, Tier C L21���?"L22, Tier D L23���?"L24.
  57: - Each level declares prerequisites. A BLOCKED prerequisite marks dependents BLOCKED with the reason.
  58: - Before each level is built: exact checks written and shown to the founder.
  59: - Scoped decisions block only these levels: D-assessors ������' L19 and L24; D-identity ������' L19, L23 and L24.
  60: 
  61: Stop conditions: money, credentials, identity, production release, founder-intent conflicts, blocking review finding not cleared in three rounds, governance not in place.
  62: 
  63: Release to Paying Clients is excluded. It needs a separate founder action after staging playtest.
  64: 
  65: Known open items: assessor names; deferral approvals; enforcer and standing-loop versions; CI status of CleanExpo/Unite-Group main unverified (2 October red; 5 October commit may have cleared it).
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
FILE: receipts/roundP3-codex.md
   1: Reading additional input from stdin...
   2: OpenAI Codex v0.162.1
   3: --------
   4: workdir: C:\Users\Disaster Recovery 4\restoration-world-r0
   5: model: gpt-6.1-sol
   6: provider: openai
   7: approval: never
   8: sandbox: read-only
   9: reasoning effort: high
  10: reasoning summaries: none
  11: session id: 01a12868-9912-7e13-abe9-0fa911a2e487
  12: --------
  13: user
  14: Read docs/checks/PHASE4-REVIEW-PROMPT.md and follow it exactly.
  15: codex
  16: I���?Tll read the Phase 4 review prompt and follow its instructions.
  17: exec
  18: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "Get-Content -LiteralPath 'docs/checks/PHASE4-REVIEW-PROMPT.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0
  19:  succeeded in 229ms:
  20: C:\Users\Disaster Recovery 4\Documents\WindowsPowerShell\Microsoft.PowerShell_profile.ps1 : Cannot dot-source this 
  21: command because it was defined in a different language mode. To invoke this command without importing its contents, 
  22: omit the '.' operator.
  23: At line:1 char:1
  24: + . 'C:\Users\Disaster Recovery 4\Documents\WindowsPowerShell\Microsoft ...
  25: + ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  26:     + CategoryInfo          : InvalidOperation: (:) [Microsoft.PowerShell_profile.ps1], NotSupportedException
  27:     + FullyQualifiedErrorId : DotSourceNotSupported,Microsoft.PowerShell_profile.ps1
  28:  
  29: # Phase 4 harness review brief (cross-vendor, round P3 ���������?" re-checks receipts/roundP1-codex.md; round P2 produced no verdict)
  30: 
  31: This is a quality-assurance review of a game's test harness: does each check measure what it claims, and does each control show that the check can fail?
  32: 
  33: You are an independent reviewer. Round P1 returned BLOCKED with four blocking findings (permission checks missing; completion records trusted; benchmark could measure the wrong scene; stale-types check compared only a hash) and three notes. First state, for each P1 finding, whether it is resolved, with file and line. Then review the whole harness again. Review the Phase 4 playtest harness against docs/BRIEF.md (section PLAYTEST HARNESS and ARCHITECTURE RULE), docs/PLAN.md (Phase 4) and docs/GAME_SYSTEMS_CONTRACT.md. Read only:
  34: 
  35: - This repo: docs/BRIEF.md, docs/PLAN.md, docs/GAME_SYSTEMS_CONTRACT.md; client/project.godot, client/export_presets.cfg, client/core/*.gd, client/debug/*.gd, client/harness/*.gd, client/harness/runs/*.json, client/tests/*.gd, client/tests_control/*.gd; tools/*.py, tools/*.gd, tools/*.ps1, tools/bench_config.json; receipts/roundP1-codex.md (findings only), receipts/phase4/*.json, receipts/phase4/phase4-check.txt, receipts/phase4/control/*.json.
  36: - Scope note: the scenario has a single role (technician) and one local test identity (BRIEF decision 9). Role-based permissions for the other roles (owner, administrator, estimator and so on) are L3 work; Phase 4 needs the permission check to exist, be service-owned, deny and audit, and be covered by negative tests.
  37: - Service (separate local worktree of CleanExpo/Unite-Group, branch rw/uni-2951-service): D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/scenario.ts, and everything under D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/ and .../schema/.
  38: 
  39: Check each requirement, and say whether the evidence in receipts/phase4 supports it:
  40: 1. DebugConsole is excluded from player builds, verified by an export scan AND a smoke test on the exported client that attempts debug controls, with the build failing if any succeed. Is the control run (debug build detected by the same scan and probe) sound evidence that the player result is meaningful? Any route to the console the probe misses?
  41: 2. Privileged controls (state, goto, fixture/equipment) target an isolated test service only. Normal commands still pass server-side permission and revision checks, with negative tests covering both. Can any privileged control write state directly, skip reduceWorld, or be reached on a live service?
  42: 3. Scripted runs end with a completion record of actions and assertions run; the runner rejects any run whose counts do not match the file or that lacks required checkpoints. Can a record pass check_completion.py while not reflecting the run actually performed?
  43: 4. Performance is a separate live wall-clock benchmark (not Movie Maker) with warm-up, fixed duration, identical settings, average plus 1% low frame time, and a stall threshold stated in advance. Are the statistics computed correctly? Is it correctly marked record-only before L22?
  44: 5. Architecture: does the Godot client own any rule, compute any effect, or accept state that did not come from the service? Is service/scenario command-sequence parity (including stale-revision and id-conflict) actually tested, directly and over HTTP?
  45: 6. One JSON schema defined once; GDScript types generated from it; a check fails if types are stale.
  46: 7. Anything claimed as stronger than the evidence shows, or any spend, credential or publishing step.
  47: 
  48: Report numbered findings, each tagged BLOCKING or NOTE, with file and line. Finish with exactly one line: `VERDICT: CLEARED FOR USE` or `VERDICT: BLOCKED`.
  49: 
  50: exec
  51: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$n=0; Get-Content -LiteralPath '"'receipts/roundP1-codex.md' | ForEach-Object { "'$n++; '"'{0,4}: {1}' -f "'$n, $_ }; $n=0; Get-Content -LiteralPath '"'docs/BRIEF.md' | ForEach-Object { "'$n++; '"'{0,4}: {1}' -f "'$n, $_ }' in C:\Users\Disaster Recovery 4\restoration-world-r0
  52: exec
  53: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$n=0; Get-Content -LiteralPath '"'docs/PLAN.md' | ForEach-Object { "'$n++; '"'{0,4}: {1}' -f "'$n, $_ }; $n=0; Get-Content -LiteralPath '"'docs/GAME_SYSTEMS_CONTRACT.md' | ForEach-Object { "'$n++; '"'{0,4}: {1}' -f "'$n, $_ }' in C:\Users\Disaster Recovery 4\restoration-world-r0
  54: exec
  55: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "rg --files client/core client/debug client/harness client/tests client/tests_control tools receipts/phase4; rg --files 'D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service' 'D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema'" in C:\Users\Disaster Recovery 4\restoration-world-r0
  56:  succeeded in 173ms:
  57: client/harness\runs\p4-smoke.json
  58: client/harness\runs\p4-negative.json
  59: client/harness\runs\control-wrong-assertion.json
  60: client/harness\probe.gd.uid
  61: client/harness\probe.gd
  62: client/harness\bench_scene.tscn
  63: client/harness\bench_scene.gd.uid
  64: client/harness\bench_scene.gd
  65: client/harness\benchmark.gd.uid
  66: client/harness\benchmark.gd
  67: client/tests\test_rw_types.gd.uid
  68: client/debug\run_executor.gd.uid
  69: client/tests\test_rw_types.gd
  70: client/debug\run_executor.gd
  71: client/debug\debug_console.gd.uid
  72: client/debug\debug_console.gd
  73: receipts/phase4\export-check.json
  74: receipts/phase4\control-live-service.record.json
  75: receipts/phase4\p4-negative.service-evidence.json
  76: receipts/phase4\p4-negative.record.json
  77: receipts/phase4\p4-smoke.record.json
  78: receipts/phase4\p4-smoke.service-evidence.json
  79: receipts/phase4\bench-selftest.json
  80: receipts/phase4\run-harness.json
  81: receipts/phase4\phase4-check.txt
  82: receipts/phase4\phase4-check.json
  83: client/core\boot.gd
  84: client/core\service_client.gd.uid
  85: client/core\service_client.gd
  86: client/core\rw_types.gd.uid
  87: client/core\rw_types.gd
  88: client/core\http_json.gd.uid
  89: client/core\http_json.gd
  90: client/core\boot.gd.uid
  91: client/tests_control\test_must_fail.gd.uid
  92: client/tests_control\test_must_fail.gd
  93: tools\export_check.py
  94: tools\check_types.py
  95: tools\check_completion.py
  96: tools\bench_config.json
  97: tools\bench.py
  98: tools\parse_check.ps1
  99: tools\install_templates.ps1
 100: tools\pck_list.gd
 101: tools\phase4_check.py
 102: tools\run_harness.py
 103: tools\test_check_completion.py
 104: receipts/phase4\control\run-harness.json
 105: receipts/phase4\control\control-wrong-assertion.service-evidence.json
 106: receipts/phase4\control\control-wrong-assertion.record.json
 107: receipts/phase4\control\control-missing-scene.json
 108: receipts/phase4\control\control-live-service.record.json
 109: D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema\world.schema.json
 110: D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema\schema.test.ts
 111: D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema\gen-gdscript.ts
 112: D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service\serve.ts
 113: D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service\world-service.ts
 114: D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service\http-server.ts
 115: D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service\check.cmd
 116: D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service\world-service.test.ts
 117: 
 118:  succeeded in 212ms:
 119:    1: # PLAN v1.5 ���������?" Restoration World
 120:    2: 
 121:    3: Change from v1.4: G2 status and scoped decisions updated for LEVEL_MANIFEST v0.5 (onboarding = 21). Nothing else changed.
 122:    4: 
 123:    5: ## Two kinds of gate (consistent with BRIEF)
 124:    6: 
 125:    7: GLOBAL GATES (block all protected actions and all levels):
 126:    8: - G1 Governance: enforcer adapted, fingerprinted and in docs/governance/. Standing loop confirmed. Charter adopted.
 127:    9: - G2 Manifest ratified: founder ratifies the manifest version in use (v0.4 structure ratified; v0.5 onboarding change pending).
 128:   10: - G3 Approved deferrals: every GAP row in the manifest crosswalk is either tested or founder-approved as deferred.
 129:   11: 
 130:   12: SCOPED DECISIONS (block only the levels that declare them):
 131:   13: - D-onboarding: RESOLVED (21 modules, manifest v0.5; DR-001). Blocks nothing.
 132:   14: - D-assessors: named professional assessors. Blocks L24 directly, L19 through its L24 prerequisite, and any evidence step that needs a sign-off.
 133:   15: - D-identity: real identity model. Blocks L23 and L24 directly, and L19 through its L24 prerequisite.
 134:   16: - No other level (including L20, L21, L22) inherits either decision.
 135:   17: 
 136:   18: Local, reversible work (allowed now, before any gate): writing docs, reading files, local analysis.
 137:   19: 
 138:   20: ## Phases
 139:   21: 
 140:   22: Phase 0 ���������?" Local preparation (allowed now)
 141:   23: - Maintain docs/: BRIEF, PLAN, LEVEL_MANIFEST, GOVERNANCE.
 142:   24: - Read the enforcer-v1 brief from Pi-Dev-Ops and write a proposed adaptation for founder review. Read only; no changes to the Pi-Dev-Ops repo.
 143:   25: - Write canonical governance copies to docs/governance/ with fingerprints. No protected action.
 144:   26: 
 145:   27: Phase 1 ���������?" Global gates (G1, G2, G3)
 146:   28: - Founder approves enforcer and standing-loop versions (G1).
 147:   29: - Founder ratifies manifest (G2).
 148:   30: - Founder approves or rejects each deferral (G3).
 149:   31: - Protected actions remain blocked until all three are closed.
 150:   32: 
 151:   33: Phase 2 ���������?" Repository and toolchain (requires G1 and G2)
 152:   34: - Recorded founder exception (grill decision, GOVERNANCE.md): the LOCAL part of Phase 2 proceeds before G1 and G2 close ���������?" toolchain installs on this machine and the local repo restoration-world-r0. The REMOTE part (protecting main on GitHub, cloning from or pushing to CleanExpo/Restoration-World) still requires G1, G2 and founder-confirmed branch protection with no agent push credentials (UNI-2945). This exception covers Phase 2 only.
 153:   35: - Repo CleanExpo/Restoration-World exists (private, created 9 October). Protect main: PR required, review workflow required, no force push, no auto-merge.
 154:   36: - Clone to D:\RestorationWorld. Install Godot 4.7, Blender, FFmpeg via winget, with exact package IDs found by search. Install @gltf-transform/cli via npm. Add gdUnit4.
 155:   37: - Pin versions in receipts/toolchain.md.
 156:   38: - Hardware check in receipts/hardware.md. Forward+ first; Direct3D 12 fallback if Vulkan fails.
 157:   39: 
 158:   40: Phase 3 ���������?" Design and contracts (requires G2)
 159:   41: - Five design documents under docs/, named in the plan: RESTORATION_WORLD_BLUEPRINT.md, PLAYER_PATHWAY_MAP.md, GAME_SYSTEMS_CONTRACT.md, PROGRESSION_EVIDENCE_MODEL.md, SCENARIO_AUTHORING_SPEC.md. Each cites the Spec 03 section it implements.
 160:   42: - Reconcile with scenario.ts (codex/uni-2774-world-playtest). Parity test across reducer and service.
 161:   43: - Shared JSON schema; generated GDScript types.
 162:   44: 
 163:   45: Phase 4 ���������?" Harness before any level (requires G2)
 164:   46: - DebugConsole with export scan and exported-client smoke test; negative tests for privileged controls.
 165:   47: - Isolated test service for fixtures; server-side checks for normal commands.
 166:   48: - Run files end with a completion record; runner rejects mismatched counts or missing checkpoints.
 167:   49: - Separate live performance benchmark with stall threshold stated in advance.
 168:   50: 
 169:   51: Phase 5 ���������?" Foundation assets (requires G2)
 170:   52: - Modular room kit, shared environment, HUD theme, core equipment. Built before L1.
 171:   53: - Poly Haven (CC0) textures; included free inference only; Blender cleanup; gltf-transform.
 172:   54: 
 173:   55: Phase 6 ���������?" Levels (per manifest order, prerequisites enforced)
 174:   56: - Tier A L1���������?"L8, Tier B L9���������?"L20, Tier C L21���������?"L22, Tier D L23���������?"L24.
 175:   57: - Each level declares prerequisites. A BLOCKED prerequisite marks dependents BLOCKED with the reason.
 176:   58: - Before each level is built: exact checks written and shown to the founder.
 177:   59: - Scoped decisions block only these levels: D-assessors ������������������' L19 and L24; D-identity ������������������' L19, L23 and L24.
 178:   60: 
 179:   61: Stop conditions: money, credentials, identity, production release, founder-intent conflicts, blocking review finding not cleared in three rounds, governance not in place.
 180:   62: 
 181:   63: Release to Paying Clients is excluded. It needs a separate founder action after staging playtest.
 182:   64: 
 183:   65: Known open items: ratification of manifest v0.5 onboarding change; assessor names; deferral approvals; enforcer and standing-loop versions; CI status of CleanExpo/Unite-Group main unverified (2 October red; 5 October commit may have cleared it).
 184:    1: # GAME SYSTEMS CONTRACT (design v0.1, draft for review)
 185:    2: 
 186:    3: Implements: Spec 03 sections 9.1A, 9.1B, 9.7, 9.9, 10.1, 10.4. The contract between the Godot client and the service. Rules live only on the service side.
 187:    4: 
 188:    5: ## Command and event model
 189:    6: - Client sends a command: { id, type, actor, payload, expectedRevision }.
 190:    7: - Service validates permission, revision and rule, then appends events and returns the new revision and a read model.
 191:    8: - Stale expectedRevision -> rejected with the current revision. Replay of the event log rebuilds identical state (parity tested against scenario.ts).
 192:    9: - The client holds no authority: a value it displays must exist in the service read model (L1 RUL-1).
 193:   10: 
 194:   11: ## Rule families (service-owned)
 195:   12: - Consequence: effects of a decision card (drying time, cost, client satisfaction, reputation) computed by the service only (RUL-2a). A client-supplied effect value is rejected (NEG-2a).
 196:   13: - Unsafe shortcut: offered only with its consequence shown and marked as a simulation boundary (RUL-2b, NEG-2b).
 197:   14: - Permissions: role-based, with reason and audit entry on denial (NEG-3a, NEG-3b).
 198:   15: - Claim quality: every deduction traces to a stated rule (RUL-5c). Quality, not headcount, drives growth (RUL-5a). A two-person business with excellent quality beats a larger one with poor quality (RUL-5b).
 199:   16: - Earned progression: spending changes no earned value (RUL-14a, RUL-15). Finances move only from decisions and claim outcomes (RUL-14b).
 200:   17: - Mastery: a mastered scenario gives no repeat major points (RUL-17).
 201:   18: - Documentation: poor documentation lowers claim quality (RUL-11).
 202:   19: 
 203:   20: ## Read models
 204:   21: - Same state feeds the game HUD, the non-game dashboard and Mission Control (RUL-4 parity, ACC-7c).
 205:   22: - Every value carries provenance; simulated values carry the label "simulation".
 206:   23: 
 207:   24: ## Schema
 208:   25: - One JSON schema defined once; GDScript types generated from it (PLAN Phase 3). The client build fails if generated types are stale.
 209:   26: 
 210:   27: ## Debug and privilege (BRIEF playtest harness)
 211:   28: - DebugConsole is an autoload compiled out of player builds, checked by an export scan and an exported-client smoke test.
 212:   29: - Privileged controls (state, equipment, goto) target an isolated test service only. Normal commands still pass server-side permission and revision checks; negative tests cover both.
 213:   30: 
 214:   31: ## Determinism
 215:   32: - Service logic is deterministic given the event log and an explicit seed. No wall-clock or random calls inside rules.
 216: 
 217:  succeeded in 461ms:
 218:    1: Reading additional input from stdin...
 219:    2: OpenAI Codex v0.162.1
 220:    3: --------
 221:    4: workdir: C:\Users\Disaster Recovery 4\restoration-world-r0
 222:    5: model: gpt-6.1-sol
 223:    6: provider: openai
 224:    7: approval: never
 225:    8: sandbox: read-only
 226:    9: reasoning effort: high
 227:   10: reasoning summaries: none
 228:   11: session id: 01a12859-d1ee-75f1-a34d-830b56a83835
 229:   12: --------
 230:   13: user
 231:   14: Read docs/checks/PHASE4-REVIEW-PROMPT.md and follow it exactly.
 232:   15: codex
 233:   16: I���������?Tll read the Phase 4 review prompt and follow its review and reporting requirements.
 234:   17: exec
 235:   18: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "Get-Content -LiteralPath 'docs/checks/PHASE4-REVIEW-PROMPT.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 236:   19:  succeeded in 268ms:
 237:   20: C:\Users\Disaster Recovery 4\Documents\WindowsPowerShell\Microsoft.PowerShell_profile.ps1 : Cannot dot-source this 
 238:   21: command because it was defined in a different language mode. To invoke this command without importing its contents, 
 239:   22: omit the '.' operator.
 240:   23: At line:1 char:1
 241:   24: + . 'C:\Users\Disaster Recovery 4\Documents\WindowsPowerShell\Microsoft ...
 242:   25: + ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
 243:   26:     + CategoryInfo          : InvalidOperation: (:) [Microsoft.PowerShell_profile.ps1], NotSupportedException
 244:   27:     + FullyQualifiedErrorId : DotSourceNotSupported,Microsoft.PowerShell_profile.ps1
 245:   28:  
 246:   29: # Phase 4 harness review brief (cross-vendor, round P1)
 247:   30: 
 248:   31: You are an independent reviewer. Review the Phase 4 playtest harness against docs/BRIEF.md (section PLAYTEST HARNESS and ARCHITECTURE RULE), docs/PLAN.md (Phase 4) and docs/GAME_SYSTEMS_CONTRACT.md. Read only:
 249:   32: 
 250:   33: - This repo: docs/BRIEF.md, docs/PLAN.md, docs/GAME_SYSTEMS_CONTRACT.md; client/project.godot, client/export_presets.cfg, client/core/*.gd, client/debug/*.gd, client/harness/*.gd, client/harness/runs/*.json, client/tests/*.gd, client/tests_control/*.gd; tools/*.py, tools/*.gd, tools/*.ps1, tools/bench_config.json; receipts/phase4/*.json, receipts/phase4/phase4-check.txt, receipts/phase4/control/*.json.
 251:   34: - Service (separate local worktree of CleanExpo/Unite-Group, branch rw/uni-2951-service): D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/scenario.ts, and everything under D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/ and .../schema/.
 252:   35: 
 253:   36: Check each requirement, and say whether the evidence in receipts/phase4 supports it:
 254:   37: 1. DebugConsole is excluded from player builds, verified by an export scan AND a smoke test on the exported client that attempts debug controls, with the build failing if any succeed. Is the control run (debug build detected by the same scan and probe) sound evidence that the player result is meaningful? Any route to the console the probe misses?
 255:   38: 2. Privileged controls (state, goto, fixture/equipment) target an isolated test service only. Normal commands still pass server-side permission and revision checks, with negative tests covering both. Can any privileged control write state directly, bypass reduceWorld, or be reached on a live service?
 256:   39: 3. Scripted runs end with a completion record of actions and assertions run; the runner rejects any run whose counts do not match the file or that lacks required checkpoints. Can a record pass check_completion.py while not reflecting the run actually performed?
 257:   40: 4. Performance is a separate live wall-clock benchmark (not Movie Maker) with warm-up, fixed duration, identical settings, average plus 1% low frame time, and a stall threshold stated in advance. Are the statistics computed correctly? Is it correctly marked record-only before L22?
 258:   41: 5. Architecture: does the Godot client own any rule, compute any effect, or accept state that did not come from the service? Is service/scenario command-sequence parity (including stale-revision and id-conflict) actually tested, directly and over HTTP?
 259:   42: 6. One JSON schema defined once; GDScript types generated from it; a check fails if types are stale.
 260:   43: 7. Anything claimed as stronger than the evidence shows, or any spend, credential or publishing step.
 261:   44: 
 262:   45: Report numbered findings, each tagged BLOCKING or NOTE, with file and line. Finish with exactly one line: `VERDICT: CLEARED FOR USE` or `VERDICT: BLOCKED`.
 263:   46: 
 264:   47: exec
 265:   48: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'docs/BRIEF.md','docs/PLAN.md','docs/GAME_SYSTEMS_CONTRACT.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 266:   49: exec
 267:   50: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command 'rg --files client/core client/debug client/harness client/tests client/tests_control tools receipts/phase4' in C:\Users\Disaster Recovery 4\restoration-world-r0
 268:   51: exec
 269:   52: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "rg --files 'D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service' 'D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 270:   53:  succeeded in 177ms:
 271:   54: tools\install_templates.ps1
 272:   55: tools\export_check.py
 273:   56: tools\check_completion.py
 274:   57: tools\parse_check.ps1
 275:   58: tools\check_types.py
 276:   59: tools\bench_config.json
 277:   60: tools\bench.py
 278:   61: tools\test_check_completion.py
 279:   62: tools\run_harness.py
 280:   63: tools\phase4_check.py
 281:   64: tools\pck_list.gd
 282:   65: client/debug\run_executor.gd.uid
 283:   66: client/debug\run_executor.gd
 284:   67: client/debug\debug_console.gd.uid
 285:   68: client/debug\debug_console.gd
 286:   69: client/harness\bench_scene.gd.uid
 287:   70: client/harness\bench_scene.gd
 288:   71: client/harness\benchmark.gd.uid
 289:   72: client/harness\benchmark.gd
 290:   73: client/harness\probe.gd
 291:   74: client/harness\bench_scene.tscn
 292:   75: client/harness\probe.gd.uid
 293:   76: client/harness\runs\p4-smoke.json
 294:   77: client/harness\runs\p4-negative.json
 295:   78: client/harness\runs\control-wrong-assertion.json
 296:   79: client/tests_control\test_must_fail.gd.uid
 297:   80: client/tests_control\test_must_fail.gd
 298:   81: client/tests\test_rw_types.gd.uid
 299:   82: client/tests\test_rw_types.gd
 300:   83: receipts/phase4\run-harness.json
 301:   84: receipts/phase4\phase4-check.txt
 302:   85: receipts/phase4\phase4-check.json
 303:   86: receipts/phase4\p4-smoke.record.json
 304:   87: receipts/phase4\p4-negative.record.json
 305:   88: receipts/phase4\export-check.json
 306:   89: receipts/phase4\control-live-service.record.json
 307:   90: client/core\service_client.gd.uid
 308:   91: client/core\service_client.gd
 309:   92: client/core\rw_types.gd.uid
 310:   93: client/core\rw_types.gd
 311:   94: client/core\http_json.gd.uid
 312:   95: client/core\http_json.gd
 313:   96: client/core\boot.gd.uid
 314:   97: client/core\boot.gd
 315:   98: receipts/phase4\bench-selftest.json
 316:   99: receipts/phase4\control\run-harness.json
 317:  100: receipts/phase4\control\control-wrong-assertion.record.json
 318:  101: receipts/phase4\control\control-live-service.record.json
 319:  102: 
 320:  103:  succeeded in 203ms:
 321:  104: # RESTORATION WORLD ���������������������������?" BRIEF v1.4 (Godot 4.7 client, staged build)
 322:  105: 
 323:  106: Change from v1.3: decision 12 (onboarding count) updated to 21 and applied in LEVEL_MANIFEST v0.5; open list updated. Nothing else changed.
 324:  107: 
 325:  108: ## AUTHORITY
 326:  109: - Authorised: every step PLAN allows, done by the agent on this machine (installs, branches, draft PRs, running, filming, reading frames). The founder does not run commands or edit files.
 327:  110: - Source order, highest first:
 328:  111:   1. Legal, safety and security rules (any source).
 329:  112:   2. Founder Master Intent v1.2 (Google Drive).
 330:  113:   3. Linear "Project $3B Spec 03".
 331:  114:   4. Spec 06.
 332:  115:   5. Linear UNI-2774.
 333:  116:   6. This brief and LEVEL_MANIFEST.md.
 334:  117: - A conflict stops only the affected unit and is written to DECISION_REGISTER.md. Independent units continue.
 335:  118: - Scoped blocking: a decision blocks only the levels that declare it as a prerequisite. Global gates (governance, manifest ratification, protected actions) block everything.
 336:  119: 
 337:  120: ## FOUNDER DECISIONS RECORDED (9 October)
 338:  121: 1. Blocking model: split. Global gates stop everything; scoped deferrals stop only dependent levels. Legal, safety and security rules rank highest.
 339:  122: 2. Governance: canonical copies in this repo under docs/governance/, fingerprinted. Desktop copies are mirrors and must match or the run stops. Only the founder approves rule changes.
 340:  123: 3. Governance replacements: self-improvement charter adopted with the sandbox swapped for a local folder; enforcer-v1 brief to be read and adapted from Pi-Dev-Ops (provisional); standing-loop doctrine with the blocked-level rule added (provisional).
 341:  124: 4. Level manifest: levels 1���������������������������?"22 structure approved; exact checks written before each level is built.
 342:  125: 5. Spec 03 gaps: temporary worker, non-game dashboard, engagement-trap rules and unsafe-shortcut limits go into tier B. External provider, creator, scenario publishing and XR are deferred with founder approval (decision 5).
 343:  126: 6. Professional evidence: simulation never reaches DEMONSTRATED or VERIFIED on its own. DEMONSTRATED needs a named practical assessor's sign-off. VERIFIED needs a qualification record or employer sign-off. All evidence expires and can be revoked. Assessors are not yet named.
 344:  127: 7. Engine: Godot 4.7.
 345:  128: 8. Build order: ahead of the Founder Master's order, playable slice only, fictional data.
 346:  129: 9. Identity: one local test identity. Real identity model not decided; levels 23���������������������������?"24 blocked.
 347:  130: 10. First player: owner first. Technician claim kept only as level 2 as the loop proof; the rest of the technician pathway belongs to CARSI.
 348:  131: 11. Scope: this game covers Business Coaching, the Staff pathways and NRPG onboarding.
 349:  132: 12. Onboarding count: build to 21, per Spec 03 section 9.5 (founder answer recorded in GOVERNANCE.md). The founder's earlier figure of 24 (Founder Master) is unverified; logged as DR-001 in DECISION_REGISTER.md. Applied in LEVEL_MANIFEST v0.5.
 350:  133: 13. Asset generation: included free inference only, with no overage. Metered or rented compute banned. Each asset logged with source and licence.
 351:  134: 
 352:  135: ## OPEN (blocking)
 353:  136: - Assessor names for DEMONSTRATED and VERIFIED sign-off (decision 6).
 354:  137: - Governance files: enforcer-v1 brief to be read and adapted; standing-loop doctrine to be confirmed.
 355:  138: - Founder ratification of the LEVEL_MANIFEST.md v0.5 onboarding change (the v0.4 structure is ratified, gate G2) and approval of listed GAP rows (gate G3).
 356:  139: 
 357:  140: ## ROUND 0 / ROUND 1 / ROUND 2 ���������������������������?" CROSS-VENDOR REVIEW GATE
 358:  141: - Review files: docs/BRIEF.md, docs/PLAN.md, docs/LEVEL_MANIFEST.md, docs/GOVERNANCE.md.
 359:  142: - Run: `codex exec` with stdin closed. Output to receipts/roundN-codex.md.
 360:  143: - Blocking findings halt the next phase. Up to three rounds. Still blocking after three: stop and report.
 361:  144: - The review gates the next phase only. It does not certify the build.
 362:  145: 
 363:  146: ## ARCHITECTURE RULE
 364:  147: - ONE WORLD STATE, MANY RENDERERS. Rules live in a headless, deterministic, event-sourced service (TypeScript, Unite-Group apps/web, fictional data, test identity). Godot renders, captures input and sends commands. It never owns a rule.
 365:  148: - The service reproduces scenario.ts semantics (command, expectedRevision, replay). Parity tested end to end, including revision conflicts and replay.
 366:  149: - Mission Control's World tab reads the same state.
 367:  150: - JSON schema defined once; GDScript types generated from it.
 368:  151: 
 369:  152: ## PLAYTEST HARNESS
 370:  153: - DebugConsole autoload, compiled out of player builds. Verified by an export scan AND a smoke test on the exported client that attempts debug controls; the build fails if any succeed.
 371:  154: - Privileged controls (state, equipment, goto) target an isolated test service only. Normal commands still pass server-side permission and revision checks; negative tests cover both.
 372:  155: - Scripted runs end with a completion record listing actions run and assertions run. The runner rejects any run whose counts don't match the file or that lacks required checkpoints.
 373:  156: - Filming with Movie Maker is record-keeping only. Performance is a separate live wall-clock benchmark: warm-up, fixed duration, identical settings, average plus 1% low frame time, and a stall threshold stated in advance.
 374:  157: - Material audit is semantic: correct roughness channel, normal orientation, scale and tiling, not just presence of a map.
 375:  158: 
 376:  159: ## LEVELS
 377:  160: - Defined only in LEVEL_MANIFEST.md. Do not reorder or invent levels outside it.
 378:  161: - Each level declares prerequisites. A blocked prerequisite marks the level BLOCKED with the reason; dependent levels are BLOCKED too.
 379:  162: - A level is DONE only when every manifest rule passes. Receipts name both repositories (client and service) and the exact commit of each, the schema, scenario data, asset and settings digests, the acceptance script identity and the exported build identity. Any change to those makes DONE stale until revalidated.
 380:  163: - Continuation: after each DONE, select the next unblocked level. Never cross a blocked prerequisite.
 381:  164: 
 382:  165: ## EVIDENCE AND LANGUAGE
 383:  166: - Ladder: LEARNED ������������������������������������������������������' REMEMBERED ������������������������������������������������������' SIMULATED ������������������������������������������������������' DEMONSTRATED ������������������������������������������������������' VERIFIED. Simulation cannot reach DEMONSTRATED or VERIFIED alone (decision 6).
 384:  167: - Never "certified" or "ready for certification" against a person.
 385:  168: - Simulation values are labelled simulation. Reputation, Business Credits, Capability and Industry Contribution are four separate values. Simulated scores never create professional status.
 386:  169: - Australian and New Zealand addresses, AUD and local time.
 387:  170: 
 388:  171: ## ASSETS
 389:  172: - Textures and skies: Poly Haven (CC0), licence recorded per file.
 390:  173: - Buildings and rooms: modular kit modelled in Blender.
 391:  174: - Equipment and props: included free inference only, no overage (decision 13). Metered or rented compute banned. Each asset logged with provider terms, output licence and source.
 392:  175: - Blender headless cleanup; gltf-transform optimisation. Budget: under 150,000 triangles on screen, under 2 GB textures resident.
 393:  176: 
 394:  177: ## RECEIPTS AND REPORTING
 395:  178: - receipts/<level>/ holds the run recording, checkpoints, completion record, test results, material and performance reports, and the cross-vendor review.
 396:  179: - One draft PR per tier with receipts linked. Never marked ready. Never auto-merged.
 397:  180: - After each level: update docs/RECEIPTS.md and docs/HANDOFF.md.
 398:  181: 
 399:  182: ## STOP CONDITIONS
 400:  183: 1. Money: any purchase, rented compute, credits beyond plan balance, paid asset or plugin.
 401:  184: 2. Credentials: any sign-in the agent doesn't already hold.
 402:  185: 3. Identity: levels 23���������������������������?"24 wait for the identity ruling.
 403:  186: 4. Production: nothing published, promoted, merged or sent to players. Staging sign-off does not authorise the Paying Clients release; that is a separate founder action.
 404:  187: 5. Founder intent: a conflict goes to DECISION_REGISTER.md; the affected unit stops.
 405:  188: 6. A blocking review finding not cleared in three rounds.
 406:  189: 7. Governance not in place (see GOVERNANCE.md): no protected action runs.
 407:  190: # PLAN v1.5 ���������������������������?" Restoration World
 408:  191: 
 409:  192: Change from v1.4: G2 status and scoped decisions updated for LEVEL_MANIFEST v0.5 (onboarding = 21). Nothing else changed.
 410:  193: 
 411:  194: ## Two kinds of gate (consistent with BRIEF)
 412:  195: 
 413:  196: GLOBAL GATES (block all protected actions and all levels):
 414:  197: - G1 Governance: enforcer adapted, fingerprinted and in docs/governance/. Standing loop confirmed. Charter adopted.
 415:  198: - G2 Manifest ratified: founder ratifies the manifest version in use (v0.4 structure ratified; v0.5 onboarding change pending).
 416:  199: - G3 Approved deferrals: every GAP row in the manifest crosswalk is either tested or founder-approved as deferred.
 417:  200: 
 418:  201: SCOPED DECISIONS (block only the levels that declare them):
 419:  202: - D-onboarding: RESOLVED (21 modules, manifest v0.5; DR-001). Blocks nothing.
 420:  203: - D-assessors: named professional assessors. Blocks L24 directly, L19 through its L24 prerequisite, and any evidence step that needs a sign-off.
 421:  204: - D-identity: real identity model. Blocks L23 and L24 directly, and L19 through its L24 prerequisite.
 422:  205: - No other level (including L20, L21, L22) inherits either decision.
 423:  206: 
 424:  207: Local, reversible work (allowed now, before any gate): writing docs, reading files, local analysis.
 425:  208: 
 426:  209: ## Phases
 427:  210: 
 428:  211: Phase 0 ���������������������������?" Local preparation (allowed now)
 429:  212: - Maintain docs/: BRIEF, PLAN, LEVEL_MANIFEST, GOVERNANCE.
 430:  213: - Read the enforcer-v1 brief from Pi-Dev-Ops and write a proposed adaptation for founder review. Read only; no changes to the Pi-Dev-Ops repo.
 431:  214: - Write canonical governance copies to docs/governance/ with fingerprints. No protected action.
 432:  215: 
 433:  216: Phase 1 ���������������������������?" Global gates (G1, G2, G3)
 434:  217: - Founder approves enforcer and standing-loop versions (G1).
 435:  218: - Founder ratifies manifest (G2).
 436:  219: - Founder approves or rejects each deferral (G3).
 437:  220: - Protected actions remain blocked until all three are closed.
 438:  221: 
 439:  222: Phase 2 ���������������������������?" Repository and toolchain (requires G1 and G2)
 440:  223: - Recorded founder exception (grill decision, GOVERNANCE.md): the LOCAL part of Phase 2 proceeds before G1 and G2 close ���������������������������?" toolchain installs on this machine and the local repo restoration-world-r0. The REMOTE part (protecting main on GitHub, cloning from or pushing to CleanExpo/Restoration-World) still requires G1, G2 and founder-confirmed branch protection with no agent push credentials (UNI-2945). This exception covers Phase 2 only.
 441:  224: - Repo CleanExpo/Restoration-World exists (private, created 9 October). Protect main: PR required, review workflow required, no force push, no auto-merge.
 442:  225: - Clone to D:\RestorationWorld. Install Godot 4.7, Blender, FFmpeg via winget, with exact package IDs found by search. Install @gltf-transform/cli via npm. Add gdUnit4.
 443:  226: - Pin versions in receipts/toolchain.md.
 444:  227: - Hardware check in receipts/hardware.md. Forward+ first; Direct3D 12 fallback if Vulkan fails.
 445:  228: 
 446:  229: Phase 3 ���������������������������?" Design and contracts (requires G2)
 447:  230: - Five design documents under docs/, named in the plan: RESTORATION_WORLD_BLUEPRINT.md, PLAYER_PATHWAY_MAP.md, GAME_SYSTEMS_CONTRACT.md, PROGRESSION_EVIDENCE_MODEL.md, SCENARIO_AUTHORING_SPEC.md. Each cites the Spec 03 section it implements.
 448:  231: - Reconcile with scenario.ts (codex/uni-2774-world-playtest). Parity test across reducer and service.
 449:  232: - Shared JSON schema; generated GDScript types.
 450:  233: 
 451:  234: Phase 4 ���������������������������?" Harness before any level (requires G2)
 452:  235: - DebugConsole with export scan and exported-client smoke test; negative tests for privileged controls.
 453:  236: - Isolated test service for fixtures; server-side checks for normal commands.
 454:  237: - Run files end with a completion record; runner rejects mismatched counts or missing checkpoints.
 455:  238: - Separate live performance benchmark with stall threshold stated in advance.
 456:  239: 
 457:  240: Phase 5 ���������������������������?" Foundation assets (requires G2)
 458:  241: - Modular room kit, shared environment, HUD theme, core equipment. Built before L1.
 459:  242: - Poly Haven (CC0) textures; included free inference only; Blender cleanup; gltf-transform.
 460:  243: 
 461:  244: Phase 6 ���������������������������?" Levels (per manifest order, prerequisites enforced)
 462:  245: - Tier A L1���������������������������?"L8, Tier B L9���������������������������?"L20, Tier C L21���������������������������?"L22, Tier D L23���������������������������?"L24.
 463:  246: - Each level declares prerequisites. A BLOCKED prerequisite marks dependents BLOCKED with the reason.
 464:  247: - Before each level is built: exact checks written and shown to the founder.
 465:  248: - Scoped decisions block only these levels: D-assessors ������������������������������������������������������' L19 and L24; D-identity ������������������������������������������������������' L19, L23 and L24.
 466:  249: 
 467:  250: Stop conditions: money, credentials, identity, production release, founder-intent conflicts, blocking review finding not cleared in three rounds, governance not in place.
 468:  251: 
 469:  252: Release to Paying Clients is excluded. It needs a separate founder action after staging playtest.
 470:  253: 
 471:  254: Known open items: ratification of manifest v0.5 onboarding change; assessor names; deferral approvals; enforcer and standing-loop versions; CI status of CleanExpo/Unite-Group main unverified (2 October red; 5 October commit may have cleared it).
 472:  255: # GAME SYSTEMS CONTRACT (design v0.1, draft for review)
 473:  256: 
 474:  257: Implements: Spec 03 sections 9.1A, 9.1B, 9.7, 9.9, 10.1, 10.4. The contract between the Godot client and the service. Rules live only on the service side.
 475:  258: 
 476:  259: ## Command and event model
 477:  260: - Client sends a command: { id, type, actor, payload, expectedRevision }.
 478:  261: - Service validates permission, revision and rule, then appends events and returns the new revision and a read model.
 479:  262: - Stale expectedRevision -> rejected with the current revision. Replay of the event log rebuilds identical state (parity tested against scenario.ts).
 480:  263: - The client holds no authority: a value it displays must exist in the service read model (L1 RUL-1).
 481:  264: 
 482:  265: ## Rule families (service-owned)
 483:  266: - Consequence: effects of a decision card (drying time, cost, client satisfaction, reputation) computed by the service only (RUL-2a). A client-supplied effect value is rejected (NEG-2a).
 484:  267: - Unsafe shortcut: offered only with its consequence shown and marked as a simulation boundary (RUL-2b, NEG-2b).
 485:  268: - Permissions: role-based, with reason and audit entry on denial (NEG-3a, NEG-3b).
 486:  269: - Claim quality: every deduction traces to a stated rule (RUL-5c). Quality, not headcount, drives growth (RUL-5a). A two-person business with excellent quality beats a larger one with poor quality (RUL-5b).
 487:  270: - Earned progression: spending changes no earned value (RUL-14a, RUL-15). Finances move only from decisions and claim outcomes (RUL-14b).
 488:  271: - Mastery: a mastered scenario gives no repeat major points (RUL-17).
 489:  272: - Documentation: poor documentation lowers claim quality (RUL-11).
 490:  273: 
 491:  274: ## Read models
 492:  275: - Same state feeds the game HUD, the non-game dashboard and Mission Control (RUL-4 parity, ACC-7c).
 493:  276: - Every value carries provenance; simulated values carry the label "simulation".
 494:  277: 
 495:  278: ## Schema
 496:  279: - One JSON schema defined once; GDScript types generated from it (PLAN Phase 3). The client build fails if generated types are stale.
 497:  280: 
 498:  281: ## Debug and privilege (BRIEF playtest harness)
 499:  282: - DebugConsole is an autoload compiled out of player builds, checked by an export scan and an exported-client smoke test.
 500:  283: - Privileged controls (state, equipment, goto) target an isolated test service only. Normal commands still pass server-side permission and revision checks; negative tests cover both.
 501:  284: 
 502:  285: ## Determinism
 503:  286: - Service logic is deterministic given the event log and an explicit seed. No wall-clock or random calls inside rules.
 504:  287: 
 505:  288:  succeeded in 181ms:
 506:  289: D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema\world.schema.json
 507:  290: D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema\schema.test.ts
 508:  291: D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema\gen-gdscript.ts
 509:  292: D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service\world-service.ts
 510:  293: D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service\world-service.test.ts
 511:  294: D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service\serve.ts
 512:  295: D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service\http-server.ts
 513:  296: D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service\check.cmd
 514:  297: 
 515:  298: exec
 516:  299: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts','D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/http-server.ts','D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/serve.ts'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 517:  300: exec
 518:  301: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts','D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/check.cmd'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 519:  302: exec
 520:  303: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'client/core/service_client.gd','client/core/http_json.gd','client/core/boot.gd','client/debug/debug_console.gd','client/debug/run_executor.gd'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 521:  304: exec
 522:  305: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'tools/phase4_check.py','receipts/phase4/phase4-check.json','receipts/phase4/phase4-check.txt','receipts/phase4/run-harness.json'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 523:  306:  succeeded in 262ms:
 524:  307: // @vitest-environment node
 525:  308: import { afterEach, describe, expect, it } from 'vitest'
 526:  309: import { createWorld, reduceWorld, type WorldResult, type WorldState } from '../scenario'
 527:  310: import { startWorldServer, type RunningWorldServer } from './http-server'
 528:  311: import { PrivilegedControlRefused, WorldService } from './world-service'
 529:  312: 
 530:  313: const decide = (id: string, expectedRevision: number, choice = 'seek-support') => ({ id, expectedRevision, type: 'decide', choice })
 531:  314: const reflect = (id: string, expectedRevision: number) => ({ id, expectedRevision, type: 'reflect' })
 532:  315: const complete = (id: string, expectedRevision: number) => ({ id, expectedRevision, type: 'complete' })
 533:  316: 
 534:  317: /** Command sequences covering accept, idempotent replay, id conflict, stale revision, wrong stage and bad input. */
 535:  318: const SEQUENCES: Record<string, unknown[]> = {
 536:  319:   happyPathSupport: [decide('a', 0), reflect('b', 1), complete('c', 2)],
 537:  320:   happyPathRush: [decide('a', 0, 'rush-response'), reflect('b', 1), complete('c', 2)],
 538:  321:   staleRevision: [decide('a', 0), reflect('b', 0), reflect('b2', 1)],
 539:  322:   staleAfterProgress: [decide('a', 0), reflect('b', 1), complete('c', 1), complete('c2', 2)],
 540:  323:   futureRevision: [decide('a', 5), decide('a2', 0)],
 541:  324:   idempotentReplay: [decide('a', 0), decide('a', 0), reflect('b', 1)],
 542:  325:   idConflict: [decide('a', 0), decide('a', 0, 'rush-response'), reflect('a', 1)],
 543:  326:   wrongStage: [reflect('a', 0), complete('b', 0), decide('c', 0)],
 544:  327:   decideTwice: [decide('a', 0), decide('b', 1)],
 545:  328:   clientSuppliedEffect: [{ ...decide('a', 0), availableCapacity: 100 }, decide('a2', 0)],
 546:  329:   clientSuppliedState: [{ id: 'x', expectedRevision: 0, type: 'decide', choice: 'seek-support', state: { stage: 'complete' } }],
 547:  330:   badInputs: [null, 7, 'decide', [], { id: '', expectedRevision: 0, type: 'reflect' }, { id: 'ok', expectedRevision: -1, type: 'reflect' }, { id: 'ok', expectedRevision: 0, type: 'teleport' }],
 548:  331: }
 549:  332: 
 550:  333: function directRun(commands: unknown[]): WorldResult[] {
 551:  334:   let state: WorldState = createWorld()
 552:  335:   return commands.map(command => {
 553:  336:     const result = reduceWorld(state, command)
 554:  337:     if (result.ok) state = result.state
 555:  338:     return result
 556:  339:   })
 557:  340: }
 558:  341: 
 559:  342: describe('WorldService command-sequence parity with reduceWorld', () => {
 560:  343:   for (const [name, commands] of Object.entries(SEQUENCES)) {
 561:  344:     it(`${name}: every result matches the reducer, and rebuild equals live state`, () => {
 562:  345:       const expected = directRun(commands)
 563:  346:       const service = new WorldService('live')
 564:  347:       commands.forEach((command, index) => {
 565:  348:         const actual = service.handle(command)
 566:  349:         expect(actual).toEqual(expected[index])
 567:  350:         const rebuilt = service.rebuild()
 568:  351:         expect(rebuilt.ok).toBe(true)
 569:  352:         expect(rebuilt.state).toEqual(service.current)
 570:  353:       })
 571:  354:     })
 572:  355:   }
 573:  356: 
 574:  357:   it('the event log holds only accepted, non-replayed commands', () => {
 575:  358:     const service = new WorldService('live')
 576:  359:     for (const command of SEQUENCES.idempotentReplay) service.handle(command)
 577:  360:     expect(service.events).toEqual([decide('a', 0), reflect('b', 1)])
 578:  361:   })
 579:  362: 
 580:  363:   it('a client-supplied effect value is rejected and changes nothing (NEG-2a shape)', () => {
 581:  364:     const service = new WorldService('live')
 582:  365:     const before = service.current
 583:  366:     const result = service.handle({ ...decide('a', 0), availableCapacity: 100 })
 584:  367:     expect(result).toMatchObject({ ok: false, code: 'invalid-command' })
 585:  368:     expect(service.current).toBe(before)
 586:  369:   })
 587:  370: })
 588:  371: 
 589:  372: describe('privileged controls', () => {
 590:  373:   it('live service refuses every privileged control', () => {
 591:  374:     const service = new WorldService('live')
 592:  375:     expect(() => service.testReset()).toThrow(PrivilegedControlRefused)
 593:  376:     expect(() => service.testLoadFixture([])).toThrow(PrivilegedControlRefused)
 594:  377:     expect(() => service.testGoto('complete')).toThrow(PrivilegedControlRefused)
 595:  378:   })
 596:  379: 
 597:  380:   it('goto reaches each stage only through ordinary commands', () => {
 598:  381:     const service = new WorldService('test')
 599:  382:     for (const stage of ['briefing', 'consequence', 'reflected', 'complete'] as const) {
 600:  383:       const result = service.testGoto(stage)
 601:  384:       expect(result.ok).toBe(true)
 602:  385:       expect(service.current.stage).toBe(stage)
 603:  386:       expect(service.rebuild().state).toEqual(service.current)
 604:  387:       expect(service.current.professionalEvidence).toBe('not-assessed')
 605:  388:     }
 606:  389:   })
 607:  390: 
 608:  391:   it('a fixture containing an invalid or stale command is refused whole and leaves state unchanged', () => {
 609:  392:     const service = new WorldService('test')
 610:  393:     service.testGoto('consequence')
 611:  394:     const before = service.current
 612:  395:     expect(service.testLoadFixture([decide('a', 0), reflect('b', 0)])).toMatchObject({ ok: false, code: 'stale-revision' })
 613:  396:     expect(service.testLoadFixture([decide('a', 0), { id: 'b', expectedRevision: 1, type: 'reflect', stage: 'complete' }]))
 614:  397:       .toMatchObject({ ok: false, code: 'invalid-command' })
 615:  398:     expect(service.current).toBe(before)
 616:  399:   })
 617:  400: 
 618:  401:   it('normal commands in the test service still pass revision and stage checks', () => {
 619:  402:     const service = new WorldService('test')
 620:  403:     service.testGoto('reflected')
 621:  404:     expect(service.handle(complete('late', 0))).toMatchObject({ ok: false, code: 'stale-revision' })
 622:  405:     expect(service.handle(reflect('again', 2))).toMatchObject({ ok: false, code: 'invalid-stage' })
 623:  406:     expect(service.handle(complete('done', 2))).toMatchObject({ ok: true })
 624:  407:   })
 625:  408: 
 626:  409:   it('unknown goto targets are refused', () => {
 627:  410:     const service = new WorldService('test')
 628:  411:     expect(service.testGoto('nowhere')).toMatchObject({ ok: false, code: 'invalid-command' })
 629:  412:     expect(service.testGoto('__proto__')).toMatchObject({ ok: false, code: 'invalid-command' })
 630:  413:   })
 631:  414: })
 632:  415: 
 633:  416: describe('HTTP transport', () => {
 634:  417:   let running: RunningWorldServer | undefined
 635:  418:   afterEach(async () => {
 636:  419:     await running?.close()
 637:  420:     running = undefined
 638:  421:   })
 639:  422: 
 640:  423:   const post = (path: string, body: unknown) =>
 641:  424:     fetch(`${running!.url}${path}`, { method: 'POST', headers: { 'content-type': 'application/json' }, body: typeof body === 'string' ? body : JSON.stringify(body) })
 642:  425: 
 643:  426:   it('refuses to bind anywhere but loopback', async () => {
 644:  427:     await expect(startWorldServer({ mode: 'test', host: '0.0.0.0' })).rejects.toThrow(/loopback/)
 645:  428:     await expect(startWorldServer({ mode: 'live', host: '0.0.0.0' })).rejects.toThrow(/loopback/)
 646:  429:   })
 647:  430: 
 648:  431:   it('command-sequence parity over HTTP for every sequence', async () => {
 649:  432:     for (const commands of Object.values(SEQUENCES)) {
 650:  433:       running = await startWorldServer({ mode: 'live' })
 651:  434:       const expected = directRun(commands)
 652:  435:       for (let i = 0; i < commands.length; i++) {
 653:  436:         const response = await post('/command', commands[i])
 654:  437:         const body = await response.json()
 655:  438:         expect(body).toEqual(JSON.parse(JSON.stringify(expected[i])))
 656:  439:         expect(response.status).toBe(expected[i].ok ? 200 : expected[i].ok === false && (expected[i] as { code: string }).code === 'invalid-command' ? 400 : 409)
 657:  440:       }
 658:  441:       const world = await (await fetch(`${running.url}/world`)).json()
 659:  442:       expect(world.state).toEqual(JSON.parse(JSON.stringify(running.service.current)))
 660:  443:       await running.close()
 661:  444:       running = undefined
 662:  445:     }
 663:  446:   })
 664:  447: 
 665:  448:   it('live mode does not mount /test routes', async () => {
 666:  449:     running = await startWorldServer({ mode: 'live' })
 667:  450:     for (const path of ['/test/reset', '/test/fixture', '/test/goto']) {
 668:  451:       const response = await post(path, { stage: 'complete', commands: [] })
 669:  452:       expect(response.status).toBe(404)
 670:  453:     }
 671:  454:     expect(running.service.current.stage).toBe('briefing')
 672:  455:     const health = await (await fetch(`${running.url}/health`)).json()
 673:  456:     expect(health.mode).toBe('live')
 674:  457:   })
 675:  458: 
 676:  459:   it('test mode exposes privileged controls that still go through the reducer', async () => {
 677:  460:     running = await startWorldServer({ mode: 'test' })
 678:  461:     expect((await post('/test/goto', { stage: 'reflected' })).status).toBe(200)
 679:  462:     expect(running.service.current.stage).toBe('reflected')
 680:  463:     const stale = await post('/test/fixture', { commands: [decide('a', 0), reflect('b', 0)] })
 681:  464:     expect(stale.status).toBe(409)
 682:  465:     expect(running.service.current.stage).toBe('reflected')
 683:  466:     expect((await post('/test/reset', {})).status).toBe(200)
 684:  467:     expect(running.service.current.stage).toBe('briefing')
 685:  468:     expect((await fetch(`${running.url}/test/reset`)).status).toBe(405)
 686:  469:   })
 687:  470: 
 688:  471:   it('rejects malformed and oversized bodies without changing state', async () => {
 689:  472:     running = await startWorldServer({ mode: 'live' })
 690:  473:     expect((await post('/command', '{not json')).status).toBe(400)
 691:  474:     expect((await post('/command', JSON.stringify({ pad: 'x'.repeat(20_000) }))).status).toBe(413)
 692:  475:     expect(running.service.current.revision).toBe(0)
 693:  476:   })
 694:  477: })
 695:  478: @echo off
 696:  479: rem UNI-2951 service checks: vitest for restoration-world, then a strict type check of the new files only.
 697:  480: cd /d %~dp0\..\..\..\..
 698:  481: call node_modules\.bin\vitest.cmd run src/lib/restoration-world
 699:  482: if errorlevel 1 exit /b 1
 700:  483: call node_modules\.bin\tsc.cmd --noEmit --strict --target ES2022 --module esnext --moduleResolution bundler --types node --skipLibCheck --resolveJsonModule src/lib/restoration-world/scenario.ts src/lib/restoration-world/service/world-service.ts src/lib/restoration-world/service/http-server.ts src/lib/restoration-world/service/serve.ts src/lib/restoration-world/schema/gen-gdscript.ts
 701:  484: if errorlevel 1 exit /b 1
 702:  485: echo CHECKS PASSED
 703:  486: 
 704:  487:  succeeded in 278ms:
 705:  488: /**
 706:  489:  * UNI-2951 Phase 4: headless, event-sourced world service around the UNI-2774 reducer.
 707:  490:  * Rules live ONLY in ../scenario (reduceWorld). This module adds an append-only log of accepted
 708:  491:  * commands and the ability to rebuild state from that log. It never accepts state from a client.
 709:  492:  *
 710:  493:  * Two modes:
 711:  494:  *  - 'live': normal commands only. Privileged controls do not exist.
 712:  495:  *  - 'test': the isolated test service. Privileged controls (reset, fixture, goto) are available,
 713:  496:  *    and they work ONLY by replaying ordinary commands through reduceWorld, so every revision,
 714:  497:  *    stage and validation check still applies. Nothing can write state directly.
 715:  498:  */
 716:  499: import { createWorld, reduceWorld, replayWorld, type Stage, type WorldResult, type WorldState } from '../scenario'
 717:  500: 
 718:  501: export type ServiceMode = 'live' | 'test'
 719:  502: 
 720:  503: export class PrivilegedControlRefused extends Error {
 721:  504:   constructor() {
 722:  505:     super('privileged control refused: only the isolated test service accepts it')
 723:  506:     this.name = 'PrivilegedControlRefused'
 724:  507:   }
 725:  508: }
 726:  509: 
 727:  510: /** Canonical command path used by the test-only `goto` control. Ordinary commands, nothing else. */
 728:  511: const GOTO_PATH: Record<Stage, readonly unknown[]> = {
 729:  512:   briefing: [],
 730:  513:   consequence: [{ id: 'goto-decide', expectedRevision: 0, type: 'decide', choice: 'seek-support' }],
 731:  514:   reflected: [
 732:  515:     { id: 'goto-decide', expectedRevision: 0, type: 'decide', choice: 'seek-support' },
 733:  516:     { id: 'goto-reflect', expectedRevision: 1, type: 'reflect' },
 734:  517:   ],
 735:  518:   complete: [
 736:  519:     { id: 'goto-decide', expectedRevision: 0, type: 'decide', choice: 'seek-support' },
 737:  520:     { id: 'goto-reflect', expectedRevision: 1, type: 'reflect' },
 738:  521:     { id: 'goto-complete', expectedRevision: 2, type: 'complete' },
 739:  522:   ],
 740:  523: }
 741:  524: 
 742:  525: export class WorldService {
 743:  526:   private state: WorldState = createWorld()
 744:  527:   private readonly log: unknown[] = []
 745:  528: 
 746:  529:   constructor(readonly mode: ServiceMode) {
 747:  530:     if (mode !== 'live' && mode !== 'test') throw new Error(`unknown service mode: ${String(mode)}`)
 748:  531:   }
 749:  532: 
 750:  533:   get current(): WorldState {
 751:  534:     return this.state
 752:  535:   }
 753:  536: 
 754:  537:   /** Copy of the accepted-command log (the event stream). */
 755:  538:   get events(): readonly unknown[] {
 756:  539:     return this.log.slice()
 757:  540:   }
 758:  541: 
 759:  542:   /** Normal command path. Identical semantics to reduceWorld; accepted commands are appended to the log. */
 760:  543:   handle(input: unknown): WorldResult {
 761:  544:     const result = reduceWorld(this.state, input)
 762:  545:     if (result.ok && !result.replayed) {
 763:  546:       this.log.push(result.state.history[result.state.history.length - 1])
 764:  547:       this.state = result.state
 765:  548:     }
 766:  549:     return result
 767:  550:   }
 768:  551: 
 769:  552:   /** Rebuild from the log alone. Must equal `current` (determinism check). */
 770:  553:   rebuild(): WorldResult {
 771:  554:     return replayWorld(this.log)
 772:  555:   }
 773:  556: 
 774:  557:   // ---- privileged controls: isolated test service only ----
 775:  558: 
 776:  559:   testReset(): WorldState {
 777:  560:     this.requireTest()
 778:  561:     this.state = createWorld()
 779:  562:     this.log.length = 0
 780:  563:     return this.state
 781:  564:   }
 782:  565: 
 783:  566:   /** Load a fixture by replaying ordinary commands from a fresh world. All-or-nothing. */
 784:  567:   testLoadFixture(commands: readonly unknown[]): WorldResult {
 785:  568:     this.requireTest()
 786:  569:     if (!Array.isArray(commands)) return { ok: false, code: 'invalid-command', state: this.state }
 787:  570:     const trial = new WorldService('test')
 788:  571:     for (const command of commands) {
 789:  572:       const result = trial.handle(command)
 790:  573:       if (!result.ok) return { ok: false, code: result.code, state: this.state }
 791:  574:     }
 792:  575:     this.state = trial.state
 793:  576:     this.log.length = 0
 794:  577:     this.log.push(...trial.log)
 795:  578:     return { ok: true, state: this.state, replayed: false }
 796:  579:   }
 797:  580: 
 798:  581:   testGoto(stage: unknown): WorldResult {
 799:  582:     this.requireTest()
 800:  583:     if (typeof stage !== 'string' || !Object.prototype.hasOwnProperty.call(GOTO_PATH, stage)) {
 801:  584:       return { ok: false, code: 'invalid-command', state: this.state }
 802:  585:     }
 803:  586:     return this.testLoadFixture(GOTO_PATH[stage as Stage])
 804:  587:   }
 805:  588: 
 806:  589:   private requireTest(): void {
 807:  590:     if (this.mode !== 'test') throw new PrivilegedControlRefused()
 808:  591:   }
 809:  592: }
 810:  593: /**
 811:  594:  * UNI-2951: local HTTP transport for the world service, used by the Godot client and the harness.
 812:  595:  * Bound to loopback only. The Godot client sends commands; it never sends state.
 813:  596:  *
 814:  597:  * Routes (both modes):  GET /health   GET /world   POST /command
 815:  598:  * Routes (test mode):   POST /test/reset   POST /test/fixture {commands}   POST /test/goto {stage}
 816:  599:  * In live mode the /test/* routes are not mounted at all (404), and the service object refuses them too.
 817:  600:  */
 818:  601: import { createServer, type IncomingMessage, type Server, type ServerResponse } from 'node:http'
 819:  602: import type { AddressInfo } from 'node:net'
 820:  603: import { PrivilegedControlRefused, WorldService, type ServiceMode } from './world-service'
 821:  604: 
 822:  605: const LOOPBACK = new Set(['127.0.0.1', '::1'])
 823:  606: const MAX_BODY = 16 * 1024
 824:  607: 
 825:  608: export interface WorldServerOptions {
 826:  609:   mode: ServiceMode
 827:  610:   host?: string
 828:  611:   port?: number
 829:  612: }
 830:  613: 
 831:  614: export interface RunningWorldServer {
 832:  615:   server: Server
 833:  616:   service: WorldService
 834:  617:   url: string
 835:  618:   close(): Promise<void>
 836:  619: }
 837:  620: 
 838:  621: function send(res: ServerResponse, status: number, body: unknown, mode: ServiceMode): void {
 839:  622:   const text = JSON.stringify(body)
 840:  623:   res.writeHead(status, {
 841:  624:     'content-type': 'application/json; charset=utf-8',
 842:  625:     'cache-control': 'no-store',
 843:  626:     'x-rw-service-mode': mode,
 844:  627:   })
 845:  628:   res.end(text)
 846:  629: }
 847:  630: 
 848:  631: function readJson(req: IncomingMessage): Promise<{ ok: true; value: unknown } | { ok: false; status: number }> {
 849:  632:   return new Promise(resolve => {
 850:  633:     const chunks: Buffer[] = []
 851:  634:     let size = 0
 852:  635:     let done = false
 853:  636:     req.on('data', (chunk: Buffer) => {
 854:  637:       if (done) return
 855:  638:       size += chunk.length
 856:  639:       if (size > MAX_BODY) {
 857:  640:         done = true
 858:  641:         resolve({ ok: false, status: 413 })
 859:  642:         req.resume()
 860:  643:         return
 861:  644:       }
 862:  645:       chunks.push(chunk)
 863:  646:     })
 864:  647:     req.on('end', () => {
 865:  648:       if (done) return
 866:  649:       done = true
 867:  650:       try {
 868:  651:         resolve({ ok: true, value: JSON.parse(Buffer.concat(chunks).toString('utf8')) })
 869:  652:       } catch {
 870:  653:         resolve({ ok: false, status: 400 })
 871:  654:       }
 872:  655:     })
 873:  656:     req.on('error', () => {
 874:  657:       if (!done) {
 875:  658:         done = true
 876:  659:         resolve({ ok: false, status: 400 })
 877:  660:       }
 878:  661:     })
 879:  662:   })
 880:  663: }
 881:  664: 
 882:  665: /** HTTP status for a reducer result. 200 for accepted or idempotent replay; 409 for conflicts. */
 883:  666: export function statusFor(result: { ok: boolean; code?: string }): number {
 884:  667:   if (result.ok) return 200
 885:  668:   if (result.code === 'invalid-command') return 400
 886:  669:   return 409
 887:  670: }
 888:  671: 
 889:  672: export function startWorldServer(options: WorldServerOptions): Promise<RunningWorldServer> {
 890:  673:   const mode = options.mode
 891:  674:   const host = options.host ?? '127.0.0.1'
 892:  675:   if (!LOOPBACK.has(host)) {
 893:  676:     return Promise.reject(new Error(`world service binds to loopback only (got ${host})`))
 894:  677:   }
 895:  678:   const service = new WorldService(mode)
 896:  679: 
 897:  680:   const server = createServer(async (req, res) => {
 898:  681:     const path = (req.url ?? '/').split('?')[0]
 899:  682:     try {
 900:  683:       if (req.method === 'GET' && path === '/health') {
 901:  684:         return send(res, 200, { mode, schemaVersion: 1, scenarioVersion: service.current.scenarioVersion }, mode)
 902:  685:       }
 903:  686:       if (req.method === 'GET' && path === '/world') {
 904:  687:         return send(res, 200, { ok: true, state: service.current }, mode)
 905:  688:       }
 906:  689:       if (req.method === 'POST' && path === '/command') {
 907:  690:         const body = await readJson(req)
 908:  691:         if (!body.ok) return send(res, body.status, { ok: false, code: 'invalid-command', state: service.current }, mode)
 909:  692:         const result = service.handle(body.value)
 910:  693:         return send(res, statusFor(result), result, mode)
 911:  694:       }
 912:  695:       if (path.startsWith('/test/')) {
 913:  696:         if (mode !== 'test') return send(res, 404, { ok: false, code: 'not-found' }, mode)
 914:  697:         if (req.method !== 'POST') return send(res, 405, { ok: false, code: 'method-not-allowed' }, mode)
 915:  698:         const body = await readJson(req)
 916:  699:         if (!body.ok) return send(res, body.status, { ok: false, code: 'invalid-command', state: service.current }, mode)
 917:  700:         const value = (body.value ?? {}) as Record<string, unknown>
 918:  701:         if (path === '/test/reset') return send(res, 200, { ok: true, state: service.testReset() }, mode)
 919:  702:         if (path === '/test/fixture') {
 920:  703:           const result = service.testLoadFixture(value.commands as unknown[])
 921:  704:           return send(res, statusFor(result), result, mode)
 922:  705:         }
 923:  706:         if (path === '/test/goto') {
 924:  707:           const result = service.testGoto(value.stage)
 925:  708:           return send(res, statusFor(result), result, mode)
 926:  709:         }
 927:  710:         return send(res, 404, { ok: false, code: 'not-found' }, mode)
 928:  711:       }
 929:  712:       return send(res, 404, { ok: false, code: 'not-found' }, mode)
 930:  713:     } catch (error) {
 931:  714:       if (error instanceof PrivilegedControlRefused) return send(res, 403, { ok: false, code: 'privileged-refused' }, mode)
 932:  715:       return send(res, 500, { ok: false, code: 'internal-error' }, mode)
 933:  716:     }
 934:  717:   })
 935:  718: 
 936:  719:   return new Promise((resolve, reject) => {
 937:  720:     server.once('error', reject)
 938:  721:     server.listen(options.port ?? 0, host, () => {
 939:  722:       const address = server.address() as AddressInfo
 940:  723:       const shownHost = address.family === 'IPv6' ? `[${address.address}]` : address.address
 941:  724:       resolve({
 942:  725:         server,
 943:  726:         service,
 944:  727:         url: `http://${shownHost}:${address.port}`,
 945:  728:         close: () => new Promise<void>((done, fail) => server.close(err => (err ? fail(err) : done()))),
 946:  729:       })
 947:  730:     })
 948:  731:   })
 949:  732: }
 950:  733: /**
 951:  734:  * Start the local world service.
 952:  735:  *   tsx src/lib/restoration-world/service/serve.ts --mode live --port 8787
 953:  736:  *   tsx src/lib/restoration-world/service/serve.ts --mode test --port 8788
 954:  737:  * Loopback only. Fictional data only. Not a deployment target.
 955:  738:  */
 956:  739: import { startWorldServer } from './http-server'
 957:  740: import type { ServiceMode } from './world-service'
 958:  741: 
 959:  742: function arg(name: string, fallback: string): string {
 960:  743:   const index = process.argv.indexOf(`--${name}`)
 961:  744:   return index >= 0 && process.argv[index + 1] ? process.argv[index + 1] : fallback
 962:  745: }
 963:  746: 
 964:  747: const mode = arg('mode', 'live') as ServiceMode
 965:  748: const port = Number(arg('port', mode === 'test' ? '8788' : '8787'))
 966:  749: 
 967:  750: startWorldServer({ mode, port })
 968:  751:   .then(running => {
 969:  752:     process.stdout.write(`restoration-world service mode=${mode} url=${running.url}\n`)
 970:  753:     const stop = () => running.close().then(() => process.exit(0))
 971:  754:     process.on('SIGINT', stop)
 972:  755:     process.on('SIGTERM', stop)
 973:  756:   })
 974:  757:   .catch(error => {
 975:  758:     process.stderr.write(`failed to start: ${(error as Error).message}\n`)
 976:  759:     process.exit(1)
 977:  760:   })
 978:  761: 
 979:  762:  succeeded in 269ms:
 980:  763: class_name RWServiceClient
 981:  764: extends Node
 982:  765: ## Talks to the world service. Sends commands; reads state. Never computes or stores a rule outcome.
 983:  766: ## The displayed state is always the last state the service returned.
 984:  767: 
 985:  768: signal state_changed(state: Dictionary)
 986:  769: 
 987:  770: var base_url := "http://127.0.0.1:8787"
 988:  771: var state: Dictionary = {}
 989:  772: 
 990:  773: 
 991:  774: func _init(url: String = "") -> void:
 992:  775: 	if url != "":
 993:  776: 		base_url = url
 994:  777: 
 995:  778: 
 996:  779: func refresh() -> Dictionary:
 997:  780: 	var r: Dictionary = await RWHttp.get_json(self, base_url + "/world")
 998:  781: 	if r.ok and typeof(r.body) == TYPE_DICTIONARY and RWTypes.is_world_state(r.body.get("state")):
 999:  782: 		_accept(r.body.state)
1000:  783: 	return r
1001:  784: 
1002:  785: 
1003:  786: ## Sends one command built with RWTypes. Returns the service response unchanged.
1004:  787: func send(command: Dictionary) -> Dictionary:
1005:  788: 	var r: Dictionary = await RWHttp.post_json(self, base_url + "/command", command)
1006:  789: 	if typeof(r.body) == TYPE_DICTIONARY and RWTypes.is_world_state(r.body.get("state")):
1007:  790: 		_accept(r.body.state)
1008:  791: 	return r
1009:  792: 
1010:  793: 
1011:  794: func health() -> Dictionary:
1012:  795: 	return await RWHttp.get_json(self, base_url + "/health")
1013:  796: 
1014:  797: 
1015:  798: func revision() -> int:
1016:  799: 	return int(state.get("revision", 0))
1017:  800: 
1018:  801: 
1019:  802: func _accept(next: Dictionary) -> void:
1020:  803: 	state = next
1021:  804: 	state_changed.emit(state)
1022:  805: class_name RWHttp
1023:  806: extends RefCounted
1024:  807: ## Minimal JSON-over-HTTP helper. Returns {"status": int, "body": Variant, "ok": bool}.
1025:  808: ## status 0 means the request could not be made or completed.
1026:  809: 
1027:  810: 
1028:  811: static func request(owner: Node, method: HTTPClient.Method, url: String, body: Variant = null) -> Dictionary:
1029:  812: 	var http := HTTPRequest.new()
1030:  813: 	http.timeout = 10.0
1031:  814: 	owner.add_child(http)
1032:  815: 	var headers := PackedStringArray(["content-type: application/json", "accept: application/json"])
1033:  816: 	var data := "" if body == null else JSON.stringify(body)
1034:  817: 	var err := http.request(url, headers, method, data)
1035:  818: 	if err != OK:
1036:  819: 		http.queue_free()
1037:  820: 		return {"status": 0, "body": null, "ok": false, "error": err}
1038:  821: 	var res: Array = await http.request_completed
1039:  822: 	http.queue_free()
1040:  823: 	if int(res[0]) != HTTPRequest.RESULT_SUCCESS:
1041:  824: 		return {"status": 0, "body": null, "ok": false, "error": int(res[0])}
1042:  825: 	var text := (res[3] as PackedByteArray).get_string_from_utf8()
1043:  826: 	var parsed: Variant = JSON.parse_string(text) if text != "" else null
1044:  827: 	return {"status": int(res[1]), "body": parsed, "ok": int(res[1]) >= 200 and int(res[1]) < 300}
1045:  828: 
1046:  829: 
1047:  830: static func get_json(owner: Node, url: String) -> Dictionary:
1048:  831: 	return await request(owner, HTTPClient.METHOD_GET, url)
1049:  832: 
1050:  833: 
1051:  834: static func post_json(owner: Node, url: String, body: Variant) -> Dictionary:
1052:  835: 	return await request(owner, HTTPClient.METHOD_POST, url, body)
1053:  836: extends Node
1054:  837: ## Autoload "Boot".
1055:  838: ## - Attaches the DebugConsole ONLY in a debug build AND only if its script exists. Player exports exclude
1056:  839: ##   res://debug/ entirely (export_presets.cfg), so in a player build there is nothing to load.
1057:  840: ## - Routes harness entry points from user command-line args (after "--"):
1058:  841: ##     --rw-probe=<out.json>   exported-client smoke probe (observe only)
1059:  842: ##     --rw-bench=<out.json>   live performance benchmark
1060:  843: ##     --rw-run=<run.json> --rw-record=<out.json>   scripted run (debug builds only; lives in res://debug/)
1061:  844: 
1062:  845: const DEBUG_DIR := "res://debug/"
1063:  846: const DEBUG_CONSOLE_SCRIPT := DEBUG_DIR + "debug_console.gd"
1064:  847: const RUN_EXECUTOR_SCRIPT := DEBUG_DIR + "run_executor.gd"
1065:  848: 
1066:  849: var debug_console: Node = null
1067:  850: 
1068:  851: 
1069:  852: func _ready() -> void:
1070:  853: 	if OS.is_debug_build() and ResourceLoader.exists(DEBUG_CONSOLE_SCRIPT):
1071:  854: 		debug_console = (load(DEBUG_CONSOLE_SCRIPT) as GDScript).new()
1072:  855: 		debug_console.name = "DebugConsole"
1073:  856: 		get_tree().root.add_child.call_deferred(debug_console)
1074:  857: 
1075:  858: 	var probe_out := user_arg("--rw-probe=")
1076:  859: 	if probe_out != "":
1077:  860: 		var probe: Node = preload("res://harness/probe.gd").new()
1078:  861: 		add_child(probe)
1079:  862: 		probe.call_deferred("run", probe_out)
1080:  863: 		return
1081:  864: 
1082:  865: 	var bench_out := user_arg("--rw-bench=")
1083:  866: 	if bench_out != "":
1084:  867: 		var bench: Node = preload("res://harness/benchmark.gd").new()
1085:  868: 		add_child(bench)
1086:  869: 		bench.call_deferred("run", bench_out)
1087:  870: 		return
1088:  871: 
1089:  872: 	var run_file := user_arg("--rw-run=")
1090:  873: 	if run_file != "":
1091:  874: 		if not (OS.is_debug_build() and ResourceLoader.exists(RUN_EXECUTOR_SCRIPT)):
1092:  875: 			push_error("scripted runs need a debug harness build")
1093:  876: 			get_tree().quit(3)
1094:  877: 			return
1095:  878: 		var executor: Node = (load(RUN_EXECUTOR_SCRIPT) as GDScript).new()
1096:  879: 		add_child(executor)
1097:  880: 		executor.call_deferred("run", run_file, user_arg("--rw-record="))
1098:  881: 
1099:  882: 
1100:  883: static func user_arg(prefix: String) -> String:
1101:  884: 	for a in OS.get_cmdline_user_args():
1102:  885: 		if a.begins_with(prefix):
1103:  886: 			return a.substr(prefix.length())
1104:  887: 	return ""
1105:  888: extends CanvasLayer
1106:  889: ## DebugConsole: privileged playtest controls (state, goto, fixture, reset). DEBUG HARNESS BUILDS ONLY.
1107:  890: ## This file lives under res://debug/, which the player export excludes. Every control targets the
1108:  891: ## isolated test service and refuses unless that service reports mode "test". The service enforces the
1109:  892: ## same rule on its side, and its privileged controls only replay ordinary commands.
1110:  893: 
1111:  894: const MARKER := "RW_DEBUG_CONSOLE_PRESENT"
1112:  895: const TOGGLE_KEY := KEY_F12
1113:  896: const DEFAULT_TEST_SERVICE := "http://127.0.0.1:8788"
1114:  897: 
1115:  898: var test_service_url := DEFAULT_TEST_SERVICE
1116:  899: var _open := false
1117:  900: var _label: Label
1118:  901: 
1119:  902: 
1120:  903: func _ready() -> void:
1121:  904: 	layer = 100
1122:  905: 	var url: String = load("res://core/boot.gd").user_arg("--rw-test-service=")
1123:  906: 	if url != "":
1124:  907: 		test_service_url = url
1125:  908: 	_label = Label.new()
1126:  909: 	_label.text = "DEBUG CONSOLE (test service only)"
1127:  910: 	_label.visible = false
1128:  911: 	add_child(_label)
1129:  912: 
1130:  913: 
1131:  914: func _unhandled_input(event: InputEvent) -> void:
1132:  915: 	var key := event as InputEventKey
1133:  916: 	if key and key.pressed and not key.echo and key.keycode == TOGGLE_KEY:
1134:  917: 		_open = not _open
1135:  918: 		_label.visible = _open
1136:  919: 
1137:  920: 
1138:  921: func is_open() -> bool:
1139:  922: 	return _open
1140:  923: 
1141:  924: 
1142:  925: ## True only if the configured service says it is the isolated test service.
1143:  926: func is_test_service() -> bool:
1144:  927: 	var r: Dictionary = await RWHttp.get_json(self, test_service_url + "/health")
1145:  928: 	return r.ok and typeof(r.body) == TYPE_DICTIONARY and r.body.get("mode") == RWTypes.SERVICEMODE_TEST
1146:  929: 
1147:  930: 
1148:  931: func reset() -> Dictionary:
1149:  932: 	return await _privileged("/test/reset", {})
1150:  933: 
1151:  934: 
1152:  935: func goto_stage(stage: String) -> Dictionary:
1153:  936: 	return await _privileged("/test/goto", {"stage": stage})
1154:  937: 
1155:  938: 
1156:  939: func load_fixture(commands: Array) -> Dictionary:
1157:  940: 	return await _privileged("/test/fixture", {"commands": commands})
1158:  941: 
1159:  942: 
1160:  943: func world_state() -> Dictionary:
1161:  944: 	var r: Dictionary = await RWHttp.get_json(self, test_service_url + "/world")
1162:  945: 	return r.body.get("state", {}) if r.ok and typeof(r.body) == TYPE_DICTIONARY else {}
1163:  946: 
1164:  947: 
1165:  948: func _privileged(path: String, body: Dictionary) -> Dictionary:
1166:  949: 	if not await is_test_service():
1167:  950: 		return {"status": 0, "ok": false, "body": {"code": "not-test-service"}}
1168:  951: 	return await RWHttp.post_json(self, test_service_url + path, body)
1169:  952: extends Node
1170:  953: ## Scripted run executor. DEBUG HARNESS BUILDS ONLY (lives under res://debug/).
1171:  954: ## Reads a run file, prepares the isolated test service, sends each action as an ORDINARY command
1172:  955: ## (the service applies every rule), evaluates assertions against the state the service returns,
1173:  956: ## and writes a completion record. tools/check_completion.py then rejects any record whose counts,
1174:  957: ## checkpoints or file hash do not match the run file.
1175:  958: ##
1176:  959: ## Run file shape (JSON):
1177:  960: ## {"run_id": "...", "setup": {"goto": "briefing"},
1178:  961: ##  "actions": [{"type": "decide", "choice": "seek-support"} | {"type": "reflect"} | {"type": "complete"}
1179:  962: ##              | {"raw": {...}}   (send exactly this payload, for negative tests)],
1180:  963: ##  "assertions": [{"after_action": 1, "path": "stage", "equals": "consequence"}
1181:  964: ##                 | {"after_action": 1, "response": "status", "equals": 409}],
1182:  965: ##  "checkpoints": [{"name": "after-decide", "after_action": 1}]}
1183:  966: 
1184:  967: var _record := {}
1185:  968: 
1186:  969: 
1187:  970: func run(run_file: String, record_path: String) -> void:
1188:  971: 	var exit_code := await _run(run_file, record_path)
1189:  972: 	get_tree().quit(exit_code)
1190:  973: 
1191:  974: 
1192:  975: func _run(run_file: String, record_path: String) -> int:
1193:  976: 	var text := FileAccess.get_file_as_string(run_file)
1194:  977: 	var spec: Variant = JSON.parse_string(text)
1195:  978: 	if typeof(spec) != TYPE_DICTIONARY:
1196:  979: 		return _fail(record_path, "run file is not a JSON object")
1197:  980: 	var console: Node = get_node_or_null("/root/DebugConsole")
1198:  981: 	if console == null:
1199:  982: 		await get_tree().process_frame
1200:  983: 		console = get_node_or_null("/root/DebugConsole")
1201:  984: 	if console == null:
1202:  985: 		return _fail(record_path, "DebugConsole not present")
1203:  986: 	if not await console.is_test_service():
1204:  987: 		return _fail(record_path, "service is not the isolated test service")
1205:  988: 
1206:  989: 	var client := RWServiceClient.new(console.test_service_url)
1207:  990: 	add_child(client)
1208:  991: 	var setup: Dictionary = spec.get("setup", {})
1209:  992: 	var prep: Dictionary = await console.goto_stage(String(setup.get("goto", "briefing")))
1210:  993: 	if not prep.ok:
1211:  994: 		return _fail(record_path, "setup failed: %s" % JSON.stringify(prep.body))
1212:  995: 	await client.refresh()
1213:  996: 
1214:  997: 	var actions: Array = spec.get("actions", [])
1215:  998: 	var assertions: Array = spec.get("assertions", [])
1216:  999: 	var checkpoints: Array = spec.get("checkpoints", [])
1217: 1000: 	var responses: Array = []
1218: 1001: 	var states: Array = [client.state.duplicate(true)]
1219: 1002: 	var checkpoints_hit: Array = []
1220: 1003: 	var actions_run := 0
1221: 1004: 	var run_id := String(spec.get("run_id", "run"))
1222: 1005: 
1223: 1006: 	_hit_checkpoints(checkpoints, 0, checkpoints_hit)
1224: 1007: 	for i in actions.size():
1225: 1008: 		var action: Dictionary = actions[i]
1226: 1009: 		var command: Dictionary
1227: 1010: 		if action.has("raw"):
1228: 1011: 			command = action.raw
1229: 1012: 		else:
1230: 1013: 			var id := "%s-%d" % [run_id, i + 1]
1231: 1014: 			match String(action.get("type", "")):
1232: 1015: 				RWTypes.COMMANDTYPE_DECIDE:
1233: 1016: 					command = RWTypes.decide(id, client.revision(), String(action.get("choice", "")))
1234: 1017: 				RWTypes.COMMANDTYPE_REFLECT:
1235: 1018: 					command = RWTypes.reflect(id, client.revision())
1236: 1019: 				RWTypes.COMMANDTYPE_COMPLETE:
1237: 1020: 					command = RWTypes.complete(id, client.revision())
1238: 1021: 				_:
1239: 1022: 					command = action
1240: 1023: 		var response: Dictionary = await client.send(command)
1241: 1024: 		responses.append({"status": response.status, "code": (response.body.get("code", "") if typeof(response.body) == TYPE_DICTIONARY else "")})
1242: 1025: 		await client.refresh()
1243: 1026: 		states.append(client.state.duplicate(true))
1244: 1027: 		actions_run += 1
1245: 1028: 		_hit_checkpoints(checkpoints, actions_run, checkpoints_hit)
1246: 1029: 
1247: 1030: 	var assertions_run := 0
1248: 1031: 	var assertions_passed := 0
1249: 1032: 	var results: Array = []
1250: 1033: 	for a in assertions:
1251: 1034: 		assertions_run += 1
1252: 1035: 		var after := int(a.get("after_action", actions_run))
1253: 1036: 		var actual: Variant = null
1254: 1037: 		if a.has("path"):
1255: 1038: 			actual = _dig(states[clampi(after, 0, states.size() - 1)], String(a.path))
1256: 1039: 		elif a.has("response") and after >= 1 and after <= responses.size():
1257: 1040: 			actual = responses[after - 1].get(String(a.response))
1258: 1041: 		var passed := _same(actual, a.get("equals"))
1259: 1042: 		if passed:
1260: 1043: 			assertions_passed += 1
1261: 1044: 		results.append({"assertion": a, "actual": actual, "passed": passed})
1262: 1045: 
1263: 1046: 	_record = {
1264: 1047: 		"run_id": run_id,
1265: 1048: 		"run_file_sha256": FileAccess.get_sha256(run_file),
1266: 1049: 		"actions_run": actions_run,
1267: 1050: 		"assertions_run": assertions_run,
1268: 1051: 		"assertions_passed": assertions_passed,
1269: 1052: 		"checkpoints_hit": checkpoints_hit,
1270: 1053: 		"results": results,
1271: 1054: 		"responses": responses,
1272: 1055: 		"final_state": client.state,
1273: 1056: 		"godot_version": Engine.get_version_info().string,
1274: 1057: 		"debug_build": OS.is_debug_build(),
1275: 1058: 	}
1276: 1059: 	_write(record_path)
1277: 1060: 	return 0 if assertions_passed == assertions_run else 1
1278: 1061: 
1279: 1062: 
1280: 1063: func _hit_checkpoints(checkpoints: Array, after: int, hit: Array) -> void:
1281: 1064: 	for c in checkpoints:
1282: 1065: 		if int(c.get("after_action", -1)) == after:
1283: 1066: 			hit.append(String(c.get("name", "")))
1284: 1067: 
1285: 1068: 
1286: 1069: func _dig(state: Variant, path: String) -> Variant:
1287: 1070: 	var cur: Variant = state
1288: 1071: 	for part in path.split("."):
1289: 1072: 		if typeof(cur) != TYPE_DICTIONARY or not (cur as Dictionary).has(part):
1290: 1073: 			return null
1291: 1074: 		cur = cur[part]
1292: 1075: 	return cur
1293: 1076: 
1294: 1077: 
1295: 1078: func _same(a: Variant, b: Variant) -> bool:
1296: 1079: 	if (typeof(a) == TYPE_INT or typeof(a) == TYPE_FLOAT) and (typeof(b) == TYPE_INT or typeof(b) == TYPE_FLOAT):
1297: 1080: 		return float(a) == float(b)
1298: 1081: 	return typeof(a) == typeof(b) and a == b
1299: 1082: 
1300: 1083: 
1301: 1084: func _fail(record_path: String, reason: String) -> int:
1302: 1085: 	_record = {"error": reason, "actions_run": 0, "assertions_run": 0, "assertions_passed": 0, "checkpoints_hit": []}
1303: 1086: 	_write(record_path)
1304: 1087: 	push_error(reason)
1305: 1088: 	return 2
1306: 1089: 
1307: 1090: 
1308: 1091: func _write(record_path: String) -> void:
1309: 1092: 	if record_path == "":
1310: 1093: 		print(JSON.stringify(_record))
1311: 1094: 		return
1312: 1095: 	var f := FileAccess.open(record_path, FileAccess.WRITE)
1313: 1096: 	f.store_string(JSON.stringify(_record, "  "))
1314: 1097: 	f.close()
1315: 1098: 
1316: 1099:  succeeded in 265ms:
1317: 1100: """Phase 4 harness gate: run every harness check (and its control) and write one receipt.
1318: 1101: 
1319: 1102: Checks, each must pass:
1320: 1103:   1. Service: vitest (scenario + service + schema) and strict type check   [service worktree]
1321: 1104:   2. Generated GDScript types are current for the schema
1322: 1105:   3. Every client script parses (with a control that a broken script fails)
1323: 1106:   4. gdUnit4 client tests pass, AND a deliberately failing control suite is reported as failing
1324: 1107:   5. Completion-record checker unit tests
1325: 1108:   6. Export check: player clean by scan + exported smoke probe; debug control detected by both
1326: 1109:   7. Scripted runs accepted (smoke + negative), live-service control refused, wrong-assertion control rejected
1327: 1110: 
1328: 1111: Usage: python tools/phase4_check.py      -> receipts/phase4/phase4-check.json and .txt
1329: 1112: """
1330: 1113: import json
1331: 1114: import os
1332: 1115: import shutil
1333: 1116: import subprocess
1334: 1117: import sys
1335: 1118: 
1336: 1119: ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
1337: 1120: CLIENT = os.path.join(ROOT, "client")
1338: 1121: SERVICE = r"D:\ug-wt-rw-service"
1339: 1122: OUT = os.path.join(ROOT, "receipts", "phase4")
1340: 1123: GODOT = shutil.which("godot_console") or "godot_console"
1341: 1124: PY = sys.executable
1342: 1125: 
1343: 1126: 
1344: 1127: def run(cmd, cwd=ROOT, timeout=900):
1345: 1128:     r = subprocess.run(cmd, cwd=cwd, capture_output=True, text=True, timeout=timeout, encoding="utf-8", errors="replace")
1346: 1129:     return r.returncode, (r.stdout or "") + (r.stderr or "")
1347: 1130: 
1348: 1131: 
1349: 1132: def gdunit(path):
1350: 1133:     return run([GODOT, "--headless", "--path", CLIENT, "-s", "-d", "res://addons/gdUnit4/bin/GdUnitCmdTool.gd",
1351: 1134:                 "--ignoreHeadlessMode", "-a", path], timeout=300)
1352: 1135: 
1353: 1136: 
1354: 1137: def main():
1355: 1138:     os.makedirs(OUT, exist_ok=True)
1356: 1139:     results = {}
1357: 1140:     log = []
1358: 1141: 
1359: 1142:     def record(name, ok, detail):
1360: 1143:         results[name] = ok
1361: 1144:         log.append(f"{'PASS' if ok else 'FAIL'} {name}\n{detail.strip()[-1500:]}\n")
1362: 1145:         print(("PASS " if ok else "FAIL ") + name, flush=True)
1363: 1146: 
1364: 1147:     code, out = run(["cmd", "/c", os.path.join(SERVICE, r"apps\web\src\lib\restoration-world\service\check.cmd")])
1365: 1148:     record("service_tests_and_typecheck", code == 0 and "CHECKS PASSED" in out, out)
1366: 1149: 
1367: 1150:     code, out = run([PY, "tools/check_types.py"])
1368: 1151:     record("generated_types_current", code == 0, out)
1369: 1152: 
1370: 1153:     run([GODOT, "--headless", "--path", CLIENT, "--import"], timeout=300)
1371: 1154:     code, out = run(["powershell", "-NoProfile", "-File", "tools/parse_check.ps1"])
1372: 1155:     record("client_scripts_parse", code == 0 and "ALL OK" in out, out)
1373: 1156: 
1374: 1157:     code, out = gdunit("res://tests")
1375: 1158:     record("gdunit_client_tests_pass", code == 0 and " 0 failures" in out and " 0 errors" in out, out)
1376: 1159:     code, out = gdunit("res://tests_control")
1377: 1160:     record("control_gdunit_reports_failure", code != 0 and "1 failures" in out, out)
1378: 1161: 
1379: 1162:     code, out = run([PY, "tools/test_check_completion.py"])
1380: 1163:     record("completion_checker_unit_tests", code == 0, out)
1381: 1164: 
1382: 1165:     code, out = run([PY, "tools/export_check.py", "--out", OUT])
1383: 1166:     record("export_scan_and_exported_smoke_test", code == 0 and "EXPORT CHECK: PASS" in out, out)
1384: 1167: 
1385: 1168:     code, out = run([PY, "tools/run_harness.py", "--out", OUT, "client/harness/runs/p4-smoke.json", "client/harness/runs/p4-negative.json"])
1386: 1169:     record("scripted_runs_accepted_and_live_control_refused", code == 0 and "RUN HARNESS: PASS" in out, out)
1387: 1170: 
1388: 1171:     code, out = run([PY, "tools/run_harness.py", "--out", os.path.join(OUT, "control"), "client/harness/runs/control-wrong-assertion.json"])
1389: 1172:     record("control_wrong_assertion_rejected", "REJECTED control-wrong-assertion" in out and "assertions_passed 0 != assertions_run 1" in out, out)
1390: 1173: 
1391: 1174:     _, client_head = run(["git", "rev-parse", "HEAD"])
1392: 1175:     _, service_head = run(["git", "-C", SERVICE, "rev-parse", "HEAD"])
1393: 1176:     summary = {"client_commit": client_head.strip(), "service_commit": service_head.strip(), "checks": results,
1394: 1177:                "verdict": "PASS" if all(results.values()) else "FAIL",
1395: 1178:                "note": "Performance benchmark is record-only before L22; see bench-selftest.json (tools/bench.py)."}
1396: 1179:     with open(os.path.join(OUT, "phase4-check.json"), "w", encoding="utf-8") as f:
1397: 1180:         json.dump(summary, f, indent=2)
1398: 1181:     with open(os.path.join(OUT, "phase4-check.txt"), "w", encoding="utf-8") as f:
1399: 1182:         f.write("\n".join(log))
1400: 1183:         f.write(f"\nPHASE 4 CHECK: {summary['verdict']}\n")
1401: 1184:     print("PHASE 4 CHECK:", summary["verdict"])
1402: 1185:     return 0 if summary["verdict"] == "PASS" else 1
1403: 1186: 
1404: 1187: 
1405: 1188: if __name__ == "__main__":
1406: 1189:     sys.exit(main())
1407: 1190: {
1408: 1191:   "client_commit": "f69213d1e02431d6d74686ba271a424558e9ced1",
1409: 1192:   "service_commit": "4e901d4427c5a8bcbcb2ecd37ce19064bd65b10e",
1410: 1193:   "checks": {
1411: 1194:     "service_tests_and_typecheck": true,
1412: 1195:     "generated_types_current": true,
1413: 1196:     "client_scripts_parse": true,
1414: 1197:     "gdunit_client_tests_pass": true,
1415: 1198:     "control_gdunit_reports_failure": true,
1416: 1199:     "completion_checker_unit_tests": true,
1417: 1200:     "export_scan_and_exported_smoke_test": true,
1418: 1201:     "scripted_runs_accepted_and_live_control_refused": true,
1419: 1202:     "control_wrong_assertion_rejected": true
1420: 1203:   },
1421: 1204:   "verdict": "PASS",
1422: 1205:   "note": "Performance benchmark is record-only before L22; see bench-selftest.json (tools/bench.py)."
1423: 1206: }
1424: 1207: PASS service_tests_and_typecheck
1425: 1208: [33m(!) Your Vite config uses features that are unsupported by `configLoader: 'native'`, which is planned to become the default in a future major version of Vite:
1426: 1209:   - `__dirname` (vitest.config.mts:80:25). Use `import.meta.dirname` instead
1427: 1210: Set `VITE_CONFIG_NATIVE_IGNORE_WARNING=true` to suppress this warning.[39m
1428: 1211: [2m10:23:39 am[22m [33m[1m[vite][22m[39m [33mwarning: `esbuild` option was specified by "vitest:project" plugin. This option is deprecated, please use `oxc` instead.[39m
1429: 1212: [33mThe plugin "vite-tsconfig-paths" is detected. Vite now supports tsconfig paths resolution natively via the [1mresolve.tsconfigPaths[22m option. You can remove the plugin and set [1mresolve.tsconfigPaths: true[22m in your Vite config instead.[39m
1430: 1213: [33m(!) Your Vite config uses features that are unsupported by `configLoader: 'native'`, which is planned to become the default in a future major version of Vite:
1431: 1214:   - `__dirname` (vitest.config.mts:80:25). Use `import.meta.dirname` instead
1432: 1215: Set `VITE_CONFIG_NATIVE_IGNORE_WARNING=true` to suppress this warning.[39m
1433: 1216: [2m10:23:39 am[22m [33m[1m[vite][22m[39m [33mwarning: `esbuild` option was specified by "vitest:project" plugin. This option is deprecated, please use `oxc` instead.[39m
1434: 1217: [33mThe plugin "vite-tsconfig-paths" is detected. Vite now supports tsconfig paths resolution natively via the [1mresolve.tsconfigPaths[22m option. You can remove the plugin and set [1mresolve.tsconfigPaths: true[22m in your Vite config instead.[39m
1435: 1218: 
1436: 1219: PASS generated_types_current
1437: 1220: TYPES CURRENT: 5af9dda28873b141929efd008e2d599f7ffcd91873931bf4457abe2857666af5
1438: 1221: 
1439: 1222: PASS client_scripts_parse
1440: 1223: ok   res://core/boot.gd
1441: 1224: ok   res://core/http_json.gd
1442: 1225: ok   res://core/rw_types.gd
1443: 1226: ok   res://core/service_client.gd
1444: 1227: ok   res://debug/debug_console.gd
1445: 1228: ok   res://debug/run_executor.gd
1446: 1229: ok   res://harness/benchmark.gd
1447: 1230: ok   res://harness/bench_scene.gd
1448: 1231: ok   res://harness/probe.gd
1449: 1232: ok   res://main/main.gd
1450: 1233: ok   res://tests/test_rw_types.gd
1451: 1234: ok   res://tests_control/test_must_fail.gd
1452: 1235: PARSE CHECK: ALL OK
1453: 1236: 
1454: 1237: PASS gdunit_client_tests_pass
1455: 1238: 5;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_schema_hash_is_present[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 2ms[0m
1456: 1239: [38;2;128;128;128m[0m
1457: 1240:   [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_service_client_does_not_accept_non_state[0m[38;2;34;139;34m STARTED[0m[38;2;128;128;128m[0m
1458: 1241:   [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_service_client_does_not_accept_non_state[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 3ms[0m
1459: 1242: [38;2;128;128;128m[0m
1460: 1243: [38;2;30;144;255mStatistics:[0m[38;2;128;128;128m 5 test cases | 0 errors | 0 failures | 0 flaky | 0 skipped | 0 orphans |[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 26ms[0m
1461: 1244: [38;2;128;128;128m[0m
1462: 1245: [38;2;128;128;128m[0m
1463: 1246: [38;2;30;144;255mOverall Summary:[0m[38;2;255;255;255m 5 test cases | 0 errors | 0 failures | 0 flaky | 0 skipped | 0 orphans |[0m
1464: 1247: [38;2;233;150;122mExecuted test suites: (1/1)[0m
1465: 1248: [38;2;233;150;122mExecuted test cases : (5/5)[0m
1466: 1249: [38;2;233;150;122mTotal execution time: 26ms[0m
1467: 1250: [38;2;255;255;255m [0m[38;2;100;149;237mOpen XML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_2/results.xml[0m
1468: 1251: [38;2;100;149;237mOpen HTML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_2/index.html[0m
1469: 1252: [38;2;233;150;122mExit code: 0[0m
1470: 1253: Run dispose test resources
1471: 1254: 
1472: 1255: PASS control_gdunit_reports_failure
1473: 1256: > [0m[38;2;250;235;215mtest_control_deliberately_fails[0m[38;2;34;139;34m STARTED[0m[38;2;128;128;128m[0m
1474: 1257:   [38;2;250;235;215mres://tests_control/test_must_fail.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_control_deliberately_fails[0m[38;2;178;34;34m[1m FAILED[0m[38;2;100;149;237m 3ms[0m
1475: 1258:   [38;2;0;206;209m[1m[4mReport:[0m
1476: 1259:   [38;2;128;128;128m[38;2;255;69;0mExpecting:[0m
1477: 1260:  [38;2;30;144;255m3[0m
1478: 1261:  but was
1479: 1262:  [38;2;30;144;255m2[0m[0m[38;2;173;216;230m	at 'test_control_deliberately_fails' in res://tests_control/test_must_fail.gd:7[0m[38;2;128;128;128m[0m
1480: 1263: [38;2;128;128;128m[0m
1481: 1264: [38;2;30;144;255mStatistics:[0m[38;2;128;128;128m 1 test cases | 0 errors | 1 failures | 0 flaky | 0 skipped | 0 orphans |[0m[38;2;178;34;34m[1m FAILED[0m[38;2;100;149;237m 8ms[0m
1482: 1265: [38;2;128;128;128m[0m
1483: 1266: [38;2;128;128;128m[0m
1484: 1267: [38;2;30;144;255mOverall Summary:[0m[38;2;255;255;255m 1 test cases | 0 errors | 1 failures | 0 flaky | 0 skipped | 0 orphans |[0m
1485: 1268: [38;2;233;150;122mExecuted test suites: (1/1)[0m
1486: 1269: [38;2;233;150;122mExecuted test cases : (1/1)[0m
1487: 1270: [38;2;233;150;122mTotal execution time: 8ms[0m
1488: 1271: [38;2;255;255;255m [0m[38;2;100;149;237mOpen XML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_3/results.xml[0m
1489: 1272: [38;2;100;149;237mOpen HTML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_3/index.html[0m
1490: 1273: [38;2;178;34;34mExit code: 100[0m
1491: 1274: Run dispose test resources
1492: 1275: 
1493: 1276: PASS completion_checker_unit_tests
1494: 1277: .......
1495: 1278: ----------------------------------------------------------------------
1496: 1279: Ran 7 tests in 0.016s
1497: 1280: 
1498: 1281: OK
1499: 1282: 
1500: 1283: PASS export_scan_and_exported_smoke_test
1501: 1284: PASS player_scan_clean
1502: 1285: PASS player_probe_ran
1503: 1286: PASS player_probe_no_debug_control
1504: 1287: PASS control_debug_scan_detects_console
1505: 1288: PASS control_debug_probe_detects_console
1506: 1289: player probe attempts: {"boot_holds_console": false, "console_node_present": false, "console_script_exists": false, "console_script_loads": false, "debug_build_flag": false, "debug_dir_exists": false, "toggle_key_opened_console": false}
1507: 1290: debug  probe attempts: {"boot_holds_console": true, "console_node_present": true, "console_script_exists": true, "console_script_loads": true, "debug_build_flag": true, "debug_dir_exists": true, "toggle_key_opened_console": true}
1508: 1291: debug scan hits: ['res://debug/debug_console.gd.remap', 'res://debug/debug_console.gdc', 'res://debug/run_executor.gd.remap', 'res://debug/run_executor.gdc'] []
1509: 1292: EXPORT CHECK: PASS
1510: 1293: 
1511: 1294: PASS scripted_runs_accepted_and_live_control_refused
1512: 1295: ACCEPTED p4-smoke 
1513: 1296: ACCEPTED p4-negative 
1514: 1297: PASS control: debug client refuses to run against a live service
1515: 1298: RUN HARNESS: PASS
1516: 1299: 
1517: 1300: PASS control_wrong_assertion_rejected
1518: 1301: REJECTED control-wrong-assertion ['assertions_passed 0 != assertions_run 1', 'a result is marked failed']
1519: 1302: PASS control: debug client refuses to run against a live service
1520: 1303: RUN HARNESS: FAIL
1521: 1304: 
1522: 1305: PHASE 4 CHECK: PASS
1523: 1306: {
1524: 1307:   "client_commit": "f69213d1e02431d6d74686ba271a424558e9ced1",
1525: 1308:   "service_commit": "4e901d4427c5a8bcbcb2ecd37ce19064bd65b10e",
1526: 1309:   "runs": {
1527: 1310:     "p4-smoke": {
1528: 1311:       "client_exit": 0,
1529: 1312:       "accepted": true,
1530: 1313:       "problems": []
1531: 1314:     },
1532: 1315:     "p4-negative": {
1533: 1316:       "client_exit": 0,
1534: 1317:       "accepted": true,
1535: 1318:       "problems": []
1536: 1319:     }
1537: 1320:   },
1538: 1321:   "control_live_service_refused": true,
1539: 1322:   "verdict": "PASS"
1540: 1323: }
1541: 1324: 
1542: 1325: exec
1543: 1326: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$n=0; Get-Content -LiteralPath '"'D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/scenario.ts' | ForEach-Object { "'$n++; '"'{0}: {1}' -f "'$n,$_ }' in C:\Users\Disaster Recovery 4\restoration-world-r0
1544: 1327: exec
1545: 1328: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths='"'client/core/service_client.gd','client/core/http_json.gd','client/core/boot.gd','client/debug/debug_console.gd'; foreach ("'$p in $paths) { $p; $n=0; Get-Content -LiteralPath $p | ForEach-Object { $n++; '"'{0}: {1}' -f "'$n,$_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
1546: 1329: exec
1547: 1330: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths='"'D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts','D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/check.cmd'; foreach ("'$p in $paths) { $p; $n=0; Get-Content -LiteralPath $p | ForEach-Object { $n++; '"'{0}: {1}' -f "'$n,$_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
1548: 1331:  succeeded in 270ms:
1549: 1332: 1: /**
1550: 1333: 2:  * UNI-2774 slice 0: an original, deterministic, in-memory simulation.
1551: 1334: 3:  * This is NOT a persistence or professional-evidence service. A future trusted
1552: 1335: 4:  * server must rebuild from its own authenticated events, never accept a browser
1553: 1336: 5:  * snapshot/score as authority. No CARSI XP, credentials or entitlements are issued.
1554: 1337: 6:  */
1555: 1338: 7: export type Choice = 'seek-support' | 'rush-response'
1556: 1339: 8: export type Stage = 'briefing' | 'consequence' | 'reflected' | 'complete'
1557: 1340: 9: export type WorldCommand = Readonly<
1558: 1341: 10:   { id: string; expectedRevision: number } & (
1559: 1342: 11:     | { type: 'decide'; choice: Choice }
1560: 1343: 12:     | { type: 'reflect' }
1561: 1344: 13:     | { type: 'complete' }
1562: 1345: 14:   )
1563: 1346: 15: >
1564: 1347: 16: 
1565: 1348: 17: export interface WorldState {
1566: 1349: 18:   readonly schemaVersion: 1
1567: 1350: 19:   readonly scenarioVersion: 'capacity-pressure-v1'
1568: 1351: 20:   readonly source: 'simulation'
1569: 1352: 21:   readonly role: 'technician'
1570: 1353: 22:   readonly stage: Stage
1571: 1354: 23:   readonly revision: number
1572: 1355: 24:   readonly warehouse: Readonly<{ name: string; availableCapacity: number }>
1573: 1356: 25:   readonly consequence: Readonly<{
1574: 1357: 26:     kind: 'support-requested' | 'work-stopped'
1575: 1358: 27:     summary: string
1576: 1359: 28:   }> | null
1577: 1360: 29:   readonly progression: Readonly<{ reflections: 0 | 1; completedScenarios: 0 | 1 }>
1578: 1361: 30:   readonly professionalEvidence: 'not-assessed'
1579: 1362: 31:   readonly history: readonly WorldCommand[]
1580: 1363: 32: }
1581: 1364: 33: 
1582: 1365: 34: export type WorldResult =
1583: 1366: 35:   | { ok: true; state: WorldState; replayed: boolean }
1584: 1367: 36:   | { ok: false; code: 'invalid-command' | 'id-conflict' | 'stale-revision' | 'invalid-stage'; state: WorldState }
1585: 1368: 37: 
1586: 1369: 38: function freezeWorld(state: WorldState): WorldState {
1587: 1370: 39:   Object.freeze(state.warehouse)
1588: 1371: 40:   Object.freeze(state.progression)
1589: 1372: 41:   if (state.consequence) Object.freeze(state.consequence)
1590: 1373: 42:   state.history.forEach(Object.freeze)
1591: 1374: 43:   Object.freeze(state.history)
1592: 1375: 44:   return Object.freeze(state)
1593: 1376: 45: }
1594: 1377: 46: 
1595: 1378: 47: export function createWorld(): WorldState {
1596: 1379: 48:   return freezeWorld({
1597: 1380: 49:     schemaVersion: 1,
1598: 1381: 50:     scenarioVersion: 'capacity-pressure-v1',
1599: 1382: 51:     source: 'simulation',
1600: 1383: 52:     role: 'technician',
1601: 1384: 53:     stage: 'briefing',
1602: 1385: 54:     revision: 0,
1603: 1386: 55:     warehouse: { name: 'Fictional training warehouse', availableCapacity: 100 },
1604: 1387: 56:     consequence: null,
1605: 1388: 57:     progression: { reflections: 0, completedScenarios: 0 },
1606: 1389: 58:     professionalEvidence: 'not-assessed',
1607: 1390: 59:     history: [],
1608: 1391: 60:   })
1609: 1392: 61: }
1610: 1393: 62: 
1611: 1394: 63: function parseCommand(value: unknown): WorldCommand | null {
1612: 1395: 64:   if (!value || typeof value !== 'object' || Array.isArray(value)) return null
1613: 1396: 65:   const command = value as Record<string, unknown>
1614: 1397: 66:   if (typeof command.id !== 'string' || !/^[a-zA-Z0-9_-]{1,64}$/.test(command.id)) return null
1615: 1398: 67:   if (!Number.isSafeInteger(command.expectedRevision) || (command.expectedRevision as number) < 0) return null
1616: 1399: 68:   const keys = Object.keys(command).sort().join(',')
1617: 1400: 69:   const common = { id: command.id, expectedRevision: command.expectedRevision as number }
1618: 1401: 70:   if (command.type === 'decide' && keys === 'choice,expectedRevision,id,type' &&
1619: 1402: 71:       (command.choice === 'seek-support' || command.choice === 'rush-response')) {
1620: 1403: 72:     return { ...common, type: 'decide', choice: command.choice }
1621: 1404: 73:   }
1622: 1405: 74:   if (keys === 'expectedRevision,id,type' && (command.type === 'reflect' || command.type === 'complete')) {
1623: 1406: 75:     return { ...common, type: command.type }
1624: 1407: 76:   }
1625: 1408: 77:   return null
1626: 1409: 78: }
1627: 1410: 79: 
1628: 1411: 80: function sameCommand(a: WorldCommand, b: WorldCommand): boolean {
1629: 1412: 81:   return a.id === b.id && a.expectedRevision === b.expectedRevision && a.type === b.type &&
1630: 1413: 82:     (a.type !== 'decide' || (b.type === 'decide' && a.choice === b.choice))
1631: 1414: 83: }
1632: 1415: 84: 
1633: 1416: 85: /** State is produced in-process by this module, not deserialised from a client. */
1634: 1417: 86: export function reduceWorld(state: WorldState, input: unknown): WorldResult {
1635: 1418: 87:   const command = parseCommand(input)
1636: 1419: 88:   if (!command) return { ok: false, code: 'invalid-command', state }
1637: 1420: 89:   const previous = state.history.find(event => event.id === command.id)
1638: 1421: 90:   if (previous) {
1639: 1422: 91:     return sameCommand(previous, command)
1640: 1423: 92:       ? { ok: true, state, replayed: true }
1641: 1424: 93:       : { ok: false, code: 'id-conflict', state }
1642: 1425: 94:   }
1643: 1426: 95:   if (command.expectedRevision !== state.revision) return { ok: false, code: 'stale-revision', state }
1644: 1427: 96: 
1645: 1428: 97:   let next: WorldState
1646: 1429: 98:   if (command.type === 'decide' && state.stage === 'briefing') {
1647: 1430: 99:     const supported = command.choice === 'seek-support'
1648: 1431: 100:     next = {
1649: 1432: 101:       ...state,
1650: 1433: 102:       stage: 'consequence',
1651: 1434: 103:       warehouse: { ...state.warehouse, availableCapacity: supported ? 60 : 20 },
1652: 1435: 104:       consequence: supported
1653: 1436: 105:         ? { kind: 'support-requested', summary: 'The fictional response waits for qualified support. Capacity is reserved and the customer receives an honest delay.' }
1654: 1437: 106:         : { kind: 'work-stopped', summary: 'The fictional response is stopped because site risks and support were not confirmed. Rework consumes capacity; rushing did not complete the job.' },
1655: 1438: 107:     }
1656: 1439: 108:   } else if (command.type === 'reflect' && state.stage === 'consequence') {
1657: 1440: 109:     next = { ...state, stage: 'reflected', progression: { ...state.progression, reflections: 1 } }
1658: 1441: 110:   } else if (command.type === 'complete' && state.stage === 'reflected') {
1659: 1442: 111:     next = { ...state, stage: 'complete', progression: { ...state.progression, completedScenarios: 1 } }
1660: 1443: 112:   } else {
1661: 1444: 113:     return { ok: false, code: 'invalid-stage', state }
1662: 1445: 114:   }
1663: 1446: 115:   return {
1664: 1447: 116:     ok: true,
1665: 1448: 117:     replayed: false,
1666: 1449: 118:     state: freezeWorld({
1667: 1450: 119:       ...next,
1668: 1451: 120:       source: 'simulation',
1669: 1452: 121:       professionalEvidence: 'not-assessed',
1670: 1453: 122:       revision: state.revision + 1,
1671: 1454: 123:       history: [...state.history, command],
1672: 1455: 124:     }),
1673: 1456: 125:   }
1674: 1457: 126: }
1675: 1458: 127: 
1676: 1459: 128: /** Bounded local replay, useful to test renderer-independent behaviour. */
1677: 1460: 129: export function replayWorld(commands: readonly unknown[]): WorldResult {
1678: 1461: 130:   let state = createWorld()
1679: 1462: 131:   if (commands.length > 256) return { ok: false, code: 'invalid-command', state }
1680: 1463: 132:   for (const command of commands) {
1681: 1464: 133:     const result = reduceWorld(state, command)
1682: 1465: 134:     if (!result.ok) return result
1683: 1466: 135:     state = result.state
1684: 1467: 136:   }
1685: 1468: 137:   return { ok: true, state, replayed: false }
1686: 1469: 138: }
1687: 1470: 
1688: 1471:  succeeded in 278ms:
1689: 1472: client/core/service_client.gd
1690: 1473: 1: class_name RWServiceClient
1691: 1474: 2: extends Node
1692: 1475: 3: ## Talks to the world service. Sends commands; reads state. Never computes or stores a rule outcome.
1693: 1476: 4: ## The displayed state is always the last state the service returned.
1694: 1477: 5: 
1695: 1478: 6: signal state_changed(state: Dictionary)
1696: 1479: 7: 
1697: 1480: 8: var base_url := "http://127.0.0.1:8787"
1698: 1481: 9: var state: Dictionary = {}
1699: 1482: 10: 
1700: 1483: 11: 
1701: 1484: 12: func _init(url: String = "") -> void:
1702: 1485: 13: 	if url != "":
1703: 1486: 14: 		base_url = url
1704: 1487: 15: 
1705: 1488: 16: 
1706: 1489: 17: func refresh() -> Dictionary:
1707: 1490: 18: 	var r: Dictionary = await RWHttp.get_json(self, base_url + "/world")
1708: 1491: 19: 	if r.ok and typeof(r.body) == TYPE_DICTIONARY and RWTypes.is_world_state(r.body.get("state")):
1709: 1492: 20: 		_accept(r.body.state)
1710: 1493: 21: 	return r
1711: 1494: 22: 
1712: 1495: 23: 
1713: 1496: 24: ## Sends one command built with RWTypes. Returns the service response unchanged.
1714: 1497: 25: func send(command: Dictionary) -> Dictionary:
1715: 1498: 26: 	var r: Dictionary = await RWHttp.post_json(self, base_url + "/command", command)
1716: 1499: 27: 	if typeof(r.body) == TYPE_DICTIONARY and RWTypes.is_world_state(r.body.get("state")):
1717: 1500: 28: 		_accept(r.body.state)
1718: 1501: 29: 	return r
1719: 1502: 30: 
1720: 1503: 31: 
1721: 1504: 32: func health() -> Dictionary:
1722: 1505: 33: 	return await RWHttp.get_json(self, base_url + "/health")
1723: 1506: 34: 
1724: 1507: 35: 
1725: 1508: 36: func revision() -> int:
1726: 1509: 37: 	return int(state.get("revision", 0))
1727: 1510: 38: 
1728: 1511: 39: 
1729: 1512: 40: func _accept(next: Dictionary) -> void:
1730: 1513: 41: 	state = next
1731: 1514: 42: 	state_changed.emit(state)
1732: 1515: client/core/http_json.gd
1733: 1516: 1: class_name RWHttp
1734: 1517: 2: extends RefCounted
1735: 1518: 3: ## Minimal JSON-over-HTTP helper. Returns {"status": int, "body": Variant, "ok": bool}.
1736: 1519: 4: ## status 0 means the request could not be made or completed.
1737: 1520: 5: 
1738: 1521: 6: 
1739: 1522: 7: static func request(owner: Node, method: HTTPClient.Method, url: String, body: Variant = null) -> Dictionary:
1740: 1523: 8: 	var http := HTTPRequest.new()
1741: 1524: 9: 	http.timeout = 10.0
1742: 1525: 10: 	owner.add_child(http)
1743: 1526: 11: 	var headers := PackedStringArray(["content-type: application/json", "accept: application/json"])
1744: 1527: 12: 	var data := "" if body == null else JSON.stringify(body)
1745: 1528: 13: 	var err := http.request(url, headers, method, data)
1746: 1529: 14: 	if err != OK:
1747: 1530: 15: 		http.queue_free()
1748: 1531: 16: 		return {"status": 0, "body": null, "ok": false, "error": err}
1749: 1532: 17: 	var res: Array = await http.request_completed
1750: 1533: 18: 	http.queue_free()
1751: 1534: 19: 	if int(res[0]) != HTTPRequest.RESULT_SUCCESS:
1752: 1535: 20: 		return {"status": 0, "body": null, "ok": false, "error": int(res[0])}
1753: 1536: 21: 	var text := (res[3] as PackedByteArray).get_string_from_utf8()
1754: 1537: 22: 	var parsed: Variant = JSON.parse_string(text) if text != "" else null
1755: 1538: 23: 	return {"status": int(res[1]), "body": parsed, "ok": int(res[1]) >= 200 and int(res[1]) < 300}
1756: 1539: 24: 
1757: 1540: 25: 
1758: 1541: 26: static func get_json(owner: Node, url: String) -> Dictionary:
1759: 1542: 27: 	return await request(owner, HTTPClient.METHOD_GET, url)
1760: 1543: 28: 
1761: 1544: 29: 
1762: 1545: 30: static func post_json(owner: Node, url: String, body: Variant) -> Dictionary:
1763: 1546: 31: 	return await request(owner, HTTPClient.METHOD_POST, url, body)
1764: 1547: client/core/boot.gd
1765: 1548: 1: extends Node
1766: 1549: 2: ## Autoload "Boot".
1767: 1550: 3: ## - Attaches the DebugConsole ONLY in a debug build AND only if its script exists. Player exports exclude
1768: 1551: 4: ##   res://debug/ entirely (export_presets.cfg), so in a player build there is nothing to load.
1769: 1552: 5: ## - Routes harness entry points from user command-line args (after "--"):
1770: 1553: 6: ##     --rw-probe=<out.json>   exported-client smoke probe (observe only)
1771: 1554: 7: ##     --rw-bench=<out.json>   live performance benchmark
1772: 1555: 8: ##     --rw-run=<run.json> --rw-record=<out.json>   scripted run (debug builds only; lives in res://debug/)
1773: 1556: 9: 
1774: 1557: 10: const DEBUG_DIR := "res://debug/"
1775: 1558: 11: const DEBUG_CONSOLE_SCRIPT := DEBUG_DIR + "debug_console.gd"
1776: 1559: 12: const RUN_EXECUTOR_SCRIPT := DEBUG_DIR + "run_executor.gd"
1777: 1560: 13: 
1778: 1561: 14: var debug_console: Node = null
1779: 1562: 15: 
1780: 1563: 16: 
1781: 1564: 17: func _ready() -> void:
1782: 1565: 18: 	if OS.is_debug_build() and ResourceLoader.exists(DEBUG_CONSOLE_SCRIPT):
1783: 1566: 19: 		debug_console = (load(DEBUG_CONSOLE_SCRIPT) as GDScript).new()
1784: 1567: 20: 		debug_console.name = "DebugConsole"
1785: 1568: 21: 		get_tree().root.add_child.call_deferred(debug_console)
1786: 1569: 22: 
1787: 1570: 23: 	var probe_out := user_arg("--rw-probe=")
1788: 1571: 24: 	if probe_out != "":
1789: 1572: 25: 		var probe: Node = preload("res://harness/probe.gd").new()
1790: 1573: 26: 		add_child(probe)
1791: 1574: 27: 		probe.call_deferred("run", probe_out)
1792: 1575: 28: 		return
1793: 1576: 29: 
1794: 1577: 30: 	var bench_out := user_arg("--rw-bench=")
1795: 1578: 31: 	if bench_out != "":
1796: 1579: 32: 		var bench: Node = preload("res://harness/benchmark.gd").new()
1797: 1580: 33: 		add_child(bench)
1798: 1581: 34: 		bench.call_deferred("run", bench_out)
1799: 1582: 35: 		return
1800: 1583: 36: 
1801: 1584: 37: 	var run_file := user_arg("--rw-run=")
1802: 1585: 38: 	if run_file != "":
1803: 1586: 39: 		if not (OS.is_debug_build() and ResourceLoader.exists(RUN_EXECUTOR_SCRIPT)):
1804: 1587: 40: 			push_error("scripted runs need a debug harness build")
1805: 1588: 41: 			get_tree().quit(3)
1806: 1589: 42: 			return
1807: 1590: 43: 		var executor: Node = (load(RUN_EXECUTOR_SCRIPT) as GDScript).new()
1808: 1591: 44: 		add_child(executor)
1809: 1592: 45: 		executor.call_deferred("run", run_file, user_arg("--rw-record="))
1810: 1593: 46: 
1811: 1594: 47: 
1812: 1595: 48: static func user_arg(prefix: String) -> String:
1813: 1596: 49: 	for a in OS.get_cmdline_user_args():
1814: 1597: 50: 		if a.begins_with(prefix):
1815: 1598: 51: 			return a.substr(prefix.length())
1816: 1599: 52: 	return ""
1817: 1600: client/debug/debug_console.gd
1818: 1601: 1: extends CanvasLayer
1819: 1602: 2: ## DebugConsole: privileged playtest controls (state, goto, fixture, reset). DEBUG HARNESS BUILDS ONLY.
1820: 1603: 3: ## This file lives under res://debug/, which the player export excludes. Every control targets the
1821: 1604: 4: ## isolated test service and refuses unless that service reports mode "test". The service enforces the
1822: 1605: 5: ## same rule on its side, and its privileged controls only replay ordinary commands.
1823: 1606: 6: 
1824: 1607: 7: const MARKER := "RW_DEBUG_CONSOLE_PRESENT"
1825: 1608: 8: const TOGGLE_KEY := KEY_F12
1826: 1609: 9: const DEFAULT_TEST_SERVICE := "http://127.0.0.1:8788"
1827: 1610: 10: 
1828: 1611: 11: var test_service_url := DEFAULT_TEST_SERVICE
1829: 1612: 12: var _open := false
1830: 1613: 13: var _label: Label
1831: 1614: 14: 
1832: 1615: 15: 
1833: 1616: 16: func _ready() -> void:
1834: 1617: 17: 	layer = 100
1835: 1618: 18: 	var url: String = load("res://core/boot.gd").user_arg("--rw-test-service=")
1836: 1619: 19: 	if url != "":
1837: 1620: 20: 		test_service_url = url
1838: 1621: 21: 	_label = Label.new()
1839: 1622: 22: 	_label.text = "DEBUG CONSOLE (test service only)"
1840: 1623: 23: 	_label.visible = false
1841: 1624: 24: 	add_child(_label)
1842: 1625: 25: 
1843: 1626: 26: 
1844: 1627: 27: func _unhandled_input(event: InputEvent) -> void:
1845: 1628: 28: 	var key := event as InputEventKey
1846: 1629: 29: 	if key and key.pressed and not key.echo and key.keycode == TOGGLE_KEY:
1847: 1630: 30: 		_open = not _open
1848: 1631: 31: 		_label.visible = _open
1849: 1632: 32: 
1850: 1633: 33: 
1851: 1634: 34: func is_open() -> bool:
1852: 1635: 35: 	return _open
1853: 1636: 36: 
1854: 1637: 37: 
1855: 1638: 38: ## True only if the configured service says it is the isolated test service.
1856: 1639: 39: func is_test_service() -> bool:
1857: 1640: 40: 	var r: Dictionary = await RWHttp.get_json(self, test_service_url + "/health")
1858: 1641: 41: 	return r.ok and typeof(r.body) == TYPE_DICTIONARY and r.body.get("mode") == RWTypes.SERVICEMODE_TEST
1859: 1642: 42: 
1860: 1643: 43: 
1861: 1644: 44: func reset() -> Dictionary:
1862: 1645: 45: 	return await _privileged("/test/reset", {})
1863: 1646: 46: 
1864: 1647: 47: 
1865: 1648: 48: func goto_stage(stage: String) -> Dictionary:
1866: 1649: 49: 	return await _privileged("/test/goto", {"stage": stage})
1867: 1650: 50: 
1868: 1651: 51: 
1869: 1652: 52: func load_fixture(commands: Array) -> Dictionary:
1870: 1653: 53: 	return await _privileged("/test/fixture", {"commands": commands})
1871: 1654: 54: 
1872: 1655: 55: 
1873: 1656: 56: func world_state() -> Dictionary:
1874: 1657: 57: 	var r: Dictionary = await RWHttp.get_json(self, test_service_url + "/world")
1875: 1658: 58: 	return r.body.get("state", {}) if r.ok and typeof(r.body) == TYPE_DICTIONARY else {}
1876: 1659: 59: 
1877: 1660: 60: 
1878: 1661: 61: func _privileged(path: String, body: Dictionary) -> Dictionary:
1879: 1662: 62: 	if not await is_test_service():
1880: 1663: 63: 		return {"status": 0, "ok": false, "body": {"code": "not-test-service"}}
1881: 1664: 64: 	return await RWHttp.post_json(self, test_service_url + path, body)
1882: 1665: 
1883: 1666:  succeeded in 274ms:
1884: 1667: D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts
1885: 1668: 1: // @vitest-environment node
1886: 1669: 2: import { afterEach, describe, expect, it } from 'vitest'
1887: 1670: 3: import { createWorld, reduceWorld, type WorldResult, type WorldState } from '../scenario'
1888: 1671: 4: import { startWorldServer, type RunningWorldServer } from './http-server'
1889: 1672: 5: import { PrivilegedControlRefused, WorldService } from './world-service'
1890: 1673: 6: 
1891: 1674: 7: const decide = (id: string, expectedRevision: number, choice = 'seek-support') => ({ id, expectedRevision, type: 'decide', choice })
1892: 1675: 8: const reflect = (id: string, expectedRevision: number) => ({ id, expectedRevision, type: 'reflect' })
1893: 1676: 9: const complete = (id: string, expectedRevision: number) => ({ id, expectedRevision, type: 'complete' })
1894: 1677: 10: 
1895: 1678: 11: /** Command sequences covering accept, idempotent replay, id conflict, stale revision, wrong stage and bad input. */
1896: 1679: 12: const SEQUENCES: Record<string, unknown[]> = {
1897: 1680: 13:   happyPathSupport: [decide('a', 0), reflect('b', 1), complete('c', 2)],
1898: 1681: 14:   happyPathRush: [decide('a', 0, 'rush-response'), reflect('b', 1), complete('c', 2)],
1899: 1682: 15:   staleRevision: [decide('a', 0), reflect('b', 0), reflect('b2', 1)],
1900: 1683: 16:   staleAfterProgress: [decide('a', 0), reflect('b', 1), complete('c', 1), complete('c2', 2)],
1901: 1684: 17:   futureRevision: [decide('a', 5), decide('a2', 0)],
1902: 1685: 18:   idempotentReplay: [decide('a', 0), decide('a', 0), reflect('b', 1)],
1903: 1686: 19:   idConflict: [decide('a', 0), decide('a', 0, 'rush-response'), reflect('a', 1)],
1904: 1687: 20:   wrongStage: [reflect('a', 0), complete('b', 0), decide('c', 0)],
1905: 1688: 21:   decideTwice: [decide('a', 0), decide('b', 1)],
1906: 1689: 22:   clientSuppliedEffect: [{ ...decide('a', 0), availableCapacity: 100 }, decide('a2', 0)],
1907: 1690: 23:   clientSuppliedState: [{ id: 'x', expectedRevision: 0, type: 'decide', choice: 'seek-support', state: { stage: 'complete' } }],
1908: 1691: 24:   badInputs: [null, 7, 'decide', [], { id: '', expectedRevision: 0, type: 'reflect' }, { id: 'ok', expectedRevision: -1, type: 'reflect' }, { id: 'ok', expectedRevision: 0, type: 'teleport' }],
1909: 1692: 25: }
1910: 1693: 26: 
1911: 1694: 27: function directRun(commands: unknown[]): WorldResult[] {
1912: 1695: 28:   let state: WorldState = createWorld()
1913: 1696: 29:   return commands.map(command => {
1914: 1697: 30:     const result = reduceWorld(state, command)
1915: 1698: 31:     if (result.ok) state = result.state
1916: 1699: 32:     return result
1917: 1700: 33:   })
1918: 1701: 34: }
1919: 1702: 35: 
1920: 1703: 36: describe('WorldService command-sequence parity with reduceWorld', () => {
1921: 1704: 37:   for (const [name, commands] of Object.entries(SEQUENCES)) {
1922: 1705: 38:     it(`${name}: every result matches the reducer, and rebuild equals live state`, () => {
1923: 1706: 39:       const expected = directRun(commands)
1924: 1707: 40:       const service = new WorldService('live')
1925: 1708: 41:       commands.forEach((command, index) => {
1926: 1709: 42:         const actual = service.handle(command)
1927: 1710: 43:         expect(actual).toEqual(expected[index])
1928: 1711: 44:         const rebuilt = service.rebuild()
1929: 1712: 45:         expect(rebuilt.ok).toBe(true)
1930: 1713: 46:         expect(rebuilt.state).toEqual(service.current)
1931: 1714: 47:       })
1932: 1715: 48:     })
1933: 1716: 49:   }
1934: 1717: 50: 
1935: 1718: 51:   it('the event log holds only accepted, non-replayed commands', () => {
1936: 1719: 52:     const service = new WorldService('live')
1937: 1720: 53:     for (const command of SEQUENCES.idempotentReplay) service.handle(command)
1938: 1721: 54:     expect(service.events).toEqual([decide('a', 0), reflect('b', 1)])
1939: 1722: 55:   })
1940: 1723: 56: 
1941: 1724: 57:   it('a client-supplied effect value is rejected and changes nothing (NEG-2a shape)', () => {
1942: 1725: 58:     const service = new WorldService('live')
1943: 1726: 59:     const before = service.current
1944: 1727: 60:     const result = service.handle({ ...decide('a', 0), availableCapacity: 100 })
1945: 1728: 61:     expect(result).toMatchObject({ ok: false, code: 'invalid-command' })
1946: 1729: 62:     expect(service.current).toBe(before)
1947: 1730: 63:   })
1948: 1731: 64: })
1949: 1732: 65: 
1950: 1733: 66: describe('privileged controls', () => {
1951: 1734: 67:   it('live service refuses every privileged control', () => {
1952: 1735: 68:     const service = new WorldService('live')
1953: 1736: 69:     expect(() => service.testReset()).toThrow(PrivilegedControlRefused)
1954: 1737: 70:     expect(() => service.testLoadFixture([])).toThrow(PrivilegedControlRefused)
1955: 1738: 71:     expect(() => service.testGoto('complete')).toThrow(PrivilegedControlRefused)
1956: 1739: 72:   })
1957: 1740: 73: 
1958: 1741: 74:   it('goto reaches each stage only through ordinary commands', () => {
1959: 1742: 75:     const service = new WorldService('test')
1960: 1743: 76:     for (const stage of ['briefing', 'consequence', 'reflected', 'complete'] as const) {
1961: 1744: 77:       const result = service.testGoto(stage)
1962: 1745: 78:       expect(result.ok).toBe(true)
1963: 1746: 79:       expect(service.current.stage).toBe(stage)
1964: 1747: 80:       expect(service.rebuild().state).toEqual(service.current)
1965: 1748: 81:       expect(service.current.professionalEvidence).toBe('not-assessed')
1966: 1749: 82:     }
1967: 1750: 83:   })
1968: 1751: 84: 
1969: 1752: 85:   it('a fixture containing an invalid or stale command is refused whole and leaves state unchanged', () => {
1970: 1753: 86:     const service = new WorldService('test')
1971: 1754: 87:     service.testGoto('consequence')
1972: 1755: 88:     const before = service.current
1973: 1756: 89:     expect(service.testLoadFixture([decide('a', 0), reflect('b', 0)])).toMatchObject({ ok: false, code: 'stale-revision' })
1974: 1757: 90:     expect(service.testLoadFixture([decide('a', 0), { id: 'b', expectedRevision: 1, type: 'reflect', stage: 'complete' }]))
1975: 1758: 91:       .toMatchObject({ ok: false, code: 'invalid-command' })
1976: 1759: 92:     expect(service.current).toBe(before)
1977: 1760: 93:   })
1978: 1761: 94: 
1979: 1762: 95:   it('normal commands in the test service still pass revision and stage checks', () => {
1980: 1763: 96:     const service = new WorldService('test')
1981: 1764: 97:     service.testGoto('reflected')
1982: 1765: 98:     expect(service.handle(complete('late', 0))).toMatchObject({ ok: false, code: 'stale-revision' })
1983: 1766: 99:     expect(service.handle(reflect('again', 2))).toMatchObject({ ok: false, code: 'invalid-stage' })
1984: 1767: 100:     expect(service.handle(complete('done', 2))).toMatchObject({ ok: true })
1985: 1768: 101:   })
1986: 1769: 102: 
1987: 1770: 103:   it('unknown goto targets are refused', () => {
1988: 1771: 104:     const service = new WorldService('test')
1989: 1772: 105:     expect(service.testGoto('nowhere')).toMatchObject({ ok: false, code: 'invalid-command' })
1990: 1773: 106:     expect(service.testGoto('__proto__')).toMatchObject({ ok: false, code: 'invalid-command' })
1991: 1774: 107:   })
1992: 1775: 108: })
1993: 1776: 109: 
1994: 1777: 110: describe('HTTP transport', () => {
1995: 1778: 111:   let running: RunningWorldServer | undefined
1996: 1779: 112:   afterEach(async () => {
1997: 1780: 113:     await running?.close()
1998: 1781: 114:     running = undefined
1999: 1782: 115:   })
2000: 1783: 116: 
2001: 1784: 117:   const post = (path: string, body: unknown) =>
2002: 1785: 118:     fetch(`${running!.url}${path}`, { method: 'POST', headers: { 'content-type': 'application/json' }, body: typeof body === 'string' ? body : JSON.stringify(body) })
2003: 1786: 119: 
2004: 1787: 120:   it('refuses to bind anywhere but loopback', async () => {
2005: 1788: 121:     await expect(startWorldServer({ mode: 'test', host: '0.0.0.0' })).rejects.toThrow(/loopback/)
2006: 1789: 122:     await expect(startWorldServer({ mode: 'live', host: '0.0.0.0' })).rejects.toThrow(/loopback/)
2007: 1790: 123:   })
2008: 1791: 124: 
2009: 1792: 125:   it('command-sequence parity over HTTP for every sequence', async () => {
2010: 1793: 126:     for (const commands of Object.values(SEQUENCES)) {
2011: 1794: 127:       running = await startWorldServer({ mode: 'live' })
2012: 1795: 128:       const expected = directRun(commands)
2013: 1796: 129:       for (let i = 0; i < commands.length; i++) {
2014: 1797: 130:         const response = await post('/command', commands[i])
2015: 1798: 131:         const body = await response.json()
2016: 1799: 132:         expect(body).toEqual(JSON.parse(JSON.stringify(expected[i])))
2017: 1800: 133:         expect(response.status).toBe(expected[i].ok ? 200 : expected[i].ok === false && (expected[i] as { code: string }).code === 'invalid-command' ? 400 : 409)
2018: 1801: 134:       }
2019: 1802: 135:       const world = await (await fetch(`${running.url}/world`)).json()
2020: 1803: 136:       expect(world.state).toEqual(JSON.parse(JSON.stringify(running.service.current)))
2021: 1804: 137:       await running.close()
2022: 1805: 138:       running = undefined
2023: 1806: 139:     }
2024: 1807: 140:   })
2025: 1808: 141: 
2026: 1809: 142:   it('live mode does not mount /test routes', async () => {
2027: 1810: 143:     running = await startWorldServer({ mode: 'live' })
2028: 1811: 144:     for (const path of ['/test/reset', '/test/fixture', '/test/goto']) {
2029: 1812: 145:       const response = await post(path, { stage: 'complete', commands: [] })
2030: 1813: 146:       expect(response.status).toBe(404)
2031: 1814: 147:     }
2032: 1815: 148:     expect(running.service.current.stage).toBe('briefing')
2033: 1816: 149:     const health = await (await fetch(`${running.url}/health`)).json()
2034: 1817: 150:     expect(health.mode).toBe('live')
2035: 1818: 151:   })
2036: 1819: 152: 
2037: 1820: 153:   it('test mode exposes privileged controls that still go through the reducer', async () => {
2038: 1821: 154:     running = await startWorldServer({ mode: 'test' })
2039: 1822: 155:     expect((await post('/test/goto', { stage: 'reflected' })).status).toBe(200)
2040: 1823: 156:     expect(running.service.current.stage).toBe('reflected')
2041: 1824: 157:     const stale = await post('/test/fixture', { commands: [decide('a', 0), reflect('b', 0)] })
2042: 1825: 158:     expect(stale.status).toBe(409)
2043: 1826: 159:     expect(running.service.current.stage).toBe('reflected')
2044: 1827: 160:     expect((await post('/test/reset', {})).status).toBe(200)
2045: 1828: 161:     expect(running.service.current.stage).toBe('briefing')
2046: 1829: 162:     expect((await fetch(`${running.url}/test/reset`)).status).toBe(405)
2047: 1830: 163:   })
2048: 1831: 164: 
2049: 1832: 165:   it('rejects malformed and oversized bodies without changing state', async () => {
2050: 1833: 166:     running = await startWorldServer({ mode: 'live' })
2051: 1834: 167:     expect((await post('/command', '{not json')).status).toBe(400)
2052: 1835: 168:     expect((await post('/command', JSON.stringify({ pad: 'x'.repeat(20_000) }))).status).toBe(413)
2053: 1836: 169:     expect(running.service.current.revision).toBe(0)
2054: 1837: 170:   })
2055: 1838: 171: })
2056: 1839: D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/check.cmd
2057: 1840: 1: @echo off
2058: 1841: 2: rem UNI-2951 service checks: vitest for restoration-world, then a strict type check of the new files only.
2059: 1842: 3: cd /d %~dp0\..\..\..\..
2060: 1843: 4: call node_modules\.bin\vitest.cmd run src/lib/restoration-world
2061: 1844: 5: if errorlevel 1 exit /b 1
2062: 1845: 6: call node_modules\.bin\tsc.cmd --noEmit --strict --target ES2022 --module esnext --moduleResolution bundler --types node --skipLibCheck --resolveJsonModule src/lib/restoration-world/scenario.ts src/lib/restoration-world/service/world-service.ts src/lib/restoration-world/service/http-server.ts src/lib/restoration-world/service/serve.ts src/lib/restoration-world/schema/gen-gdscript.ts
2063: 1846: 7: if errorlevel 1 exit /b 1
2064: 1847: 8: echo CHECKS PASSED
2065: 1848: 
2066: 1849: codex
2067: 1850: Revision checks and direct/HTTP parity tests are present. The permission requirement appears unmet: normal commands have no actor or role permission check, and the negative test covers stage validity instead. I���������?Tm checking the completion, export, schema, and benchmark evidence next.
2068: 1851: exec
2069: 1852: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths='"'client/harness/runs/p4-negative.json','receipts/phase4/p4-negative.record.json','receipts/phase4/control-live-service.record.json','receipts/phase4/control/run-harness.json'; foreach ("'$p in $paths) { $p; $n=0; Get-Content -LiteralPath $p | ForEach-Object { $n++; '"'{0}: {1}' -f "'$n,$_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
2070: 1853: exec
2071: 1854: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths='"'tools/run_harness.py','tools/install_templates.ps1','tools/parse_check.ps1'; foreach ("'$p in $paths) { $p; $n=0; Get-Content -LiteralPath $p | ForEach-Object { $n++; '"'{0}: {1}' -f "'$n,$_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
2072: 1855: exec
2073: 1856: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths='"'D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts','D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/http-server.ts'; foreach ("'$p in $paths) { $p; $n=0; Get-Content -LiteralPath $p | ForEach-Object { $n++; '"'{0}: {1}' -f "'$n,$_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
2074: 1857:  succeeded in 248ms:
2075: 1858: tools/run_harness.py
2076: 1859: 1: """Run scripted harness runs end to end and check each completion record.
2077: 1860: 2: 
2078: 1861: 3: For each run file: start the ISOLATED TEST service (loopback), run the debug client headless with the
2079: 1862: 4: run file, then accept or reject the completion record with check_completion.py.
2080: 1863: 5: Also runs one control: the same client pointed at a LIVE service must refuse to run (privileged controls
2081: 1864: 6: target the isolated test service only).
2082: 1865: 7: 
2083: 1866: 8: Usage: python tools/run_harness.py [--service-dir D:\\ug-wt-rw-service] [--out receipts/phase4] run1.json ...
2084: 1867: 9: """
2085: 1868: 10: import argparse
2086: 1869: 11: import json
2087: 1870: 12: import os
2088: 1871: 13: import shutil
2089: 1872: 14: import subprocess
2090: 1873: 15: import sys
2091: 1874: 16: import time
2092: 1875: 17: import urllib.request
2093: 1876: 18: 
2094: 1877: 19: ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
2095: 1878: 20: CLIENT = os.path.join(ROOT, "client")
2096: 1879: 21: GODOT = shutil.which("godot_console") or "godot_console"
2097: 1880: 22: sys.path.insert(0, os.path.join(ROOT, "tools"))
2098: 1881: 23: import check_completion  # noqa: E402
2099: 1882: 24: 
2100: 1883: 25: 
2101: 1884: 26: def start_service(service_dir, mode, port):
2102: 1885: 27:     web = os.path.join(service_dir, "apps", "web")
2103: 1886: 28:     tsx = os.path.join(web, "node_modules", ".bin", "tsx.cmd")
2104: 1887: 29:     proc = subprocess.Popen([tsx, "src/lib/restoration-world/service/serve.ts", "--mode", mode, "--port", str(port)],
2105: 1888: 30:                             cwd=web, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True, shell=False)
2106: 1889: 31:     url = f"http://127.0.0.1:{port}"
2107: 1890: 32:     for _ in range(100):
2108: 1891: 33:         try:
2109: 1892: 34:             with urllib.request.urlopen(url + "/health", timeout=1) as r:
2110: 1893: 35:                 health = json.load(r)
2111: 1894: 36:                 if health.get("mode") == mode:
2112: 1895: 37:                     return proc, url
2113: 1896: 38:         except OSError:
2114: 1897: 39:             time.sleep(0.3)
2115: 1898: 40:     proc.kill()
2116: 1899: 41:     raise SystemExit(f"{mode} service did not start")
2117: 1900: 42: 
2118: 1901: 43: 
2119: 1902: 44: def stop(proc):
2120: 1903: 45:     subprocess.run(["taskkill", "/PID", str(proc.pid), "/T", "/F"], capture_output=True)
2121: 1904: 46: 
2122: 1905: 47: 
2123: 1906: 48: def run_client(run_file, record, service_url):
2124: 1907: 49:     args = [GODOT, "--headless", "--path", CLIENT, "--", f"--rw-run={run_file}", f"--rw-record={record}",
2125: 1908: 50:             f"--rw-test-service={service_url}"]
2126: 1909: 51:     return subprocess.run(args, capture_output=True, text=True, timeout=180)
2127: 1910: 52: 
2128: 1911: 53: 
2129: 1912: 54: def git_head(path):
2130: 1913: 55:     r = subprocess.run(["git", "-C", path, "rev-parse", "HEAD"], capture_output=True, text=True)
2131: 1914: 56:     return r.stdout.strip()
2132: 1915: 57: 
2133: 1916: 58: 
2134: 1917: 59: def main():
2135: 1918: 60:     ap = argparse.ArgumentParser()
2136: 1919: 61:     ap.add_argument("--service-dir", default=r"D:\ug-wt-rw-service")
2137: 1920: 62:     ap.add_argument("--out", default=os.path.join(ROOT, "receipts", "phase4"))
2138: 1921: 63:     ap.add_argument("runs", nargs="+")
2139: 1922: 64:     a = ap.parse_args()
2140: 1923: 65:     a.out = os.path.abspath(a.out)  # Godot resolves relative paths differently; always pass absolute ones.
2141: 1924: 66:     os.makedirs(a.out, exist_ok=True)
2142: 1925: 67:     summary = {"client_commit": git_head(ROOT), "service_commit": git_head(a.service_dir), "runs": {}}
2143: 1926: 68:     ok_all = True
2144: 1927: 69: 
2145: 1928: 70:     proc, url = start_service(a.service_dir, "test", 8788)
2146: 1929: 71:     try:
2147: 1930: 72:         for run_file in a.runs:
2148: 1931: 73:             run_file = os.path.abspath(run_file)
2149: 1932: 74:             name = os.path.splitext(os.path.basename(run_file))[0]
2150: 1933: 75:             record = os.path.join(a.out, f"{name}.record.json")
2151: 1934: 76:             if os.path.exists(record):
2152: 1935: 77:                 os.remove(record)
2153: 1936: 78:             # Fresh service state per run comes from the run's own setup (goto), via ordinary commands.
2154: 1937: 79:             r = run_client(run_file, record, url)
2155: 1938: 80:             problems = check_completion.check(run_file, record) if os.path.exists(record) else ["no record written"]
2156: 1939: 81:             accepted = not problems
2157: 1940: 82:             ok_all &= accepted
2158: 1941: 83:             summary["runs"][name] = {"client_exit": r.returncode, "accepted": accepted, "problems": problems}
2159: 1942: 84:             print(("ACCEPTED " if accepted else "REJECTED ") + name, problems or "")
2160: 1943: 85:     finally:
2161: 1944: 86:         stop(proc)
2162: 1945: 87: 
2163: 1946: 88:     # Control: a live service must be refused by the debug client (exit 2, error recorded).
2164: 1947: 89:     proc, url = start_service(a.service_dir, "live", 8789)
2165: 1948: 90:     try:
2166: 1949: 91:         record = os.path.join(a.out, "control-live-service.record.json")
2167: 1950: 92:         r = run_client(os.path.abspath(a.runs[0]), record, url)
2168: 1951: 93:         rec = json.load(open(record, encoding="utf-8")) if os.path.exists(record) else {}
2169: 1952: 94:         refused = r.returncode == 2 and "not the isolated test service" in str(rec.get("error", ""))
2170: 1953: 95:         ok_all &= refused
2171: 1954: 96:         summary["control_live_service_refused"] = refused
2172: 1955: 97:         print(("PASS " if refused else "FAIL ") + "control: debug client refuses to run against a live service")
2173: 1956: 98:     finally:
2174: 1957: 99:         stop(proc)
2175: 1958: 100: 
2176: 1959: 101:     summary["verdict"] = "PASS" if ok_all else "FAIL"
2177: 1960: 102:     with open(os.path.join(a.out, "run-harness.json"), "w", encoding="utf-8") as f:
2178: 1961: 103:         json.dump(summary, f, indent=2)
2179: 1962: 104:     print("RUN HARNESS:", summary["verdict"])
2180: 1963: 105:     return 0 if ok_all else 1
2181: 1964: 106: 
2182: 1965: 107: 
2183: 1966: 108: if __name__ == "__main__":
2184: 1967: 109:     sys.exit(main())
2185: 1968: tools/install_templates.ps1
2186: 1969: 1: # Verify and install the official Godot 4.7.2 export templates (free, from godotengine/godot GitHub releases).
2187: 1970: 2: # Refuses to install unless the SHA-512 matches the value published in that release's SHA512-SUMS.txt.
2188: 1971: 3: $ErrorActionPreference = 'Stop'
2189: 1972: 4: $dir = 'C:\Users\Disaster Recovery 4\Tools\godot-templates-4.7.2'
2190: 1973: 5: $tpz = Join-Path $dir 'Godot_v4.7.2-stable_export_templates.tpz'
2191: 1974: 6: $sums = Get-Content (Join-Path $dir 'SHA512-SUMS.txt')
2192: 1975: 7: $line = $sums | Where-Object { $_ -match '\sGodot_v4\.7\.2-stable_export_templates\.tpz$' }
2193: 1976: 8: if (-not $line) { throw 'published checksum line not found' }
2194: 1977: 9: $expected = ($line -split '\s+')[0].ToLower()
2195: 1978: 10: $actual = (Get-FileHash -Algorithm SHA512 $tpz).Hash.ToLower()
2196: 1979: 11: "expected $expected"
2197: 1980: 12: "actual   $actual"
2198: 1981: 13: if ($expected -ne $actual) { throw 'SHA-512 MISMATCH: not installing' }
2199: 1982: 14: $dest = Join-Path $env:APPDATA 'Godot\export_templates\4.7.2.stable'
2200: 1983: 15: New-Item -ItemType Directory -Force $dest | Out-Null
2201: 1984: 16: $tmp = Join-Path $dir 'unpacked'
2202: 1985: 17: if (Test-Path $tmp) { Remove-Item -Recurse -Force $tmp }
2203: 1986: 18: Add-Type -AssemblyName System.IO.Compression.FileSystem
2204: 1987: 19: [System.IO.Compression.ZipFile]::ExtractToDirectory($tpz, $tmp)
2205: 1988: 20: Copy-Item -Path (Join-Path $tmp 'templates\*') -Destination $dest -Recurse -Force
2206: 1989: 21: Remove-Item -Recurse -Force $tmp
2207: 1990: 22: "installed to $dest"
2208: 1991: 23: Get-ChildItem $dest -Filter 'windows*' | Select-Object Name, Length | Format-Table -AutoSize | Out-String
2209: 1992: 24: 'TEMPLATES OK'
2210: 1993: tools/parse_check.ps1
2211: 1994: 1: # Parse-check every GDScript file in the client (excluding third-party addons). Exit 1 on any error.
2212: 1995: 2: $root = Split-Path -Parent $PSScriptRoot
2213: 1996: 3: $client = Join-Path $root 'client'
2214: 1997: 4: $fail = 0
2215: 1998: 5: Get-ChildItem -Path $client -Recurse -Filter *.gd | Where-Object { $_.FullName -notmatch '\\addons\\|\\\.godot\\' } | ForEach-Object {
2216: 1999: 6:   $res = 'res://' + ($_.FullName.Substring($client.Length + 1) -replace '\\', '/')
2217: 2000: 7:   $out = & godot_console --headless --path $client --check-only --script $res 2>&1 | Out-String
2218: 2001: 8:   if ($LASTEXITCODE -ne 0 -or $out -match 'SCRIPT ERROR|Parse Error|ERROR:') {
2219: 2002: 9:     $fail++
2220: 2003: 10:     Write-Output "FAIL $res"
2221: 2004: 11:     Write-Output ($out -split "`n" | Select-String 'ERROR|Error' | Select-Object -First 5 | Out-String)
2222: 2005: 12:   } else {
2223: 2006: 13:     Write-Output "ok   $res"
2224: 2007: 14:   }
2225: 2008: 15: }
2226: 2009: 16: if ($fail -gt 0) { Write-Output "PARSE CHECK: $fail FAILED"; exit 1 } else { Write-Output 'PARSE CHECK: ALL OK'; exit 0 }
2227: 2010: 
2228: 2011:  succeeded in 256ms:
2229: 2012: client/harness/runs/p4-negative.json
2230: 2013: 1: {
2231: 2014: 2:   "run_id": "p4-negative",
2232: 2015: 3:   "purpose": "Phase 4 negative tests: normal commands sent from the client are still checked by the service.",
2233: 2016: 4:   "setup": {"goto": "briefing"},
2234: 2017: 5:   "actions": [
2235: 2018: 6:     {"raw": {"id": "neg-effect", "expectedRevision": 0, "type": "decide", "choice": "seek-support", "availableCapacity": 100}},
2236: 2019: 7:     {"raw": {"id": "neg-stage", "expectedRevision": 0, "type": "complete"}},
2237: 2020: 8:     {"raw": {"id": "neg-state", "expectedRevision": 0, "type": "decide", "choice": "seek-support", "state": {"stage": "complete"}}},
2238: 2021: 9:     {"type": "decide", "choice": "rush-response"},
2239: 2022: 10:     {"raw": {"id": "neg-stale", "expectedRevision": 0, "type": "reflect"}},
2240: 2023: 11:     {"raw": {"id": "p4-negative-4", "expectedRevision": 0, "type": "decide", "choice": "seek-support"}}
2241: 2024: 12:   ],
2242: 2025: 13:   "assertions": [
2243: 2026: 14:     {"after_action": 1, "response": "status", "equals": 400},
2244: 2027: 15:     {"after_action": 1, "response": "code", "equals": "invalid-command"},
2245: 2028: 16:     {"after_action": 1, "path": "revision", "equals": 0},
2246: 2029: 17:     {"after_action": 2, "response": "code", "equals": "invalid-stage"},
2247: 2030: 18:     {"after_action": 3, "response": "code", "equals": "invalid-command"},
2248: 2031: 19:     {"after_action": 3, "path": "stage", "equals": "briefing"},
2249: 2032: 20:     {"after_action": 4, "path": "warehouse.availableCapacity", "equals": 20},
2250: 2033: 21:     {"after_action": 4, "path": "consequence.kind", "equals": "work-stopped"},
2251: 2034: 22:     {"after_action": 5, "response": "status", "equals": 409},
2252: 2035: 23:     {"after_action": 5, "response": "code", "equals": "stale-revision"},
2253: 2036: 24:     {"after_action": 6, "response": "code", "equals": "id-conflict"},
2254: 2037: 25:     {"after_action": 6, "path": "revision", "equals": 1}
2255: 2038: 26:   ],
2256: 2039: 27:   "checkpoints": [
2257: 2040: 28:     {"name": "start", "after_action": 0},
2258: 2041: 29:     {"name": "end", "after_action": 6}
2259: 2042: 30:   ]
2260: 2043: 31: }
2261: 2044: receipts/phase4/p4-negative.record.json
2262: 2045: 1: {
2263: 2046: 2:   "actions_run": 6,
2264: 2047: 3:   "assertions_passed": 12,
2265: 2048: 4:   "assertions_run": 12,
2266: 2049: 5:   "checkpoints_hit": [
2267: 2050: 6:     "start",
2268: 2051: 7:     "end"
2269: 2052: 8:   ],
2270: 2053: 9:   "debug_build": true,
2271: 2054: 10:   "final_state": {
2272: 2055: 11:     "consequence": {
2273: 2056: 12:       "kind": "work-stopped",
2274: 2057: 13:       "summary": "The fictional response is stopped because site risks and support were not confirmed. Rework consumes capacity; rushing did not complete the job."
2275: 2058: 14:     },
2276: 2059: 15:     "history": [
2277: 2060: 16:       {
2278: 2061: 17:         "choice": "rush-response",
2279: 2062: 18:         "expectedRevision": 0.0,
2280: 2063: 19:         "id": "p4-negative-4",
2281: 2064: 20:         "type": "decide"
2282: 2065: 21:       }
2283: 2066: 22:     ],
2284: 2067: 23:     "professionalEvidence": "not-assessed",
2285: 2068: 24:     "progression": {
2286: 2069: 25:       "completedScenarios": 0.0,
2287: 2070: 26:       "reflections": 0.0
2288: 2071: 27:     },
2289: 2072: 28:     "revision": 1.0,
2290: 2073: 29:     "role": "technician",
2291: 2074: 30:     "scenarioVersion": "capacity-pressure-v1",
2292: 2075: 31:     "schemaVersion": 1.0,
2293: 2076: 32:     "source": "simulation",
2294: 2077: 33:     "stage": "consequence",
2295: 2078: 34:     "warehouse": {
2296: 2079: 35:       "availableCapacity": 20.0,
2297: 2080: 36:       "name": "Fictional training warehouse"
2298: 2081: 37:     }
2299: 2082: 38:   },
2300: 2083: 39:   "godot_version": "4.7.2-stable (official)",
2301: 2084: 40:   "responses": [
2302: 2085: 41:     {
2303: 2086: 42:       "code": "invalid-command",
2304: 2087: 43:       "status": 400
2305: 2088: 44:     },
2306: 2089: 45:     {
2307: 2090: 46:       "code": "invalid-stage",
2308: 2091: 47:       "status": 409
2309: 2092: 48:     },
2310: 2093: 49:     {
2311: 2094: 50:       "code": "invalid-command",
2312: 2095: 51:       "status": 400
2313: 2096: 52:     },
2314: 2097: 53:     {
2315: 2098: 54:       "code": "",
2316: 2099: 55:       "status": 200
2317: 2100: 56:     },
2318: 2101: 57:     {
2319: 2102: 58:       "code": "stale-revision",
2320: 2103: 59:       "status": 409
2321: 2104: 60:     },
2322: 2105: 61:     {
2323: 2106: 62:       "code": "id-conflict",
2324: 2107: 63:       "status": 409
2325: 2108: 64:     }
2326: 2109: 65:   ],
2327: 2110: 66:   "results": [
2328: 2111: 67:     {
2329: 2112: 68:       "actual": 400,
2330: 2113: 69:       "assertion": {
2331: 2114: 70:         "after_action": 1.0,
2332: 2115: 71:         "equals": 400.0,
2333: 2116: 72:         "response": "status"
2334: 2117: 73:       },
2335: 2118: 74:       "passed": true
2336: 2119: 75:     },
2337: 2120: 76:     {
2338: 2121: 77:       "actual": "invalid-command",
2339: 2122: 78:       "assertion": {
2340: 2123: 79:         "after_action": 1.0,
2341: 2124: 80:         "equals": "invalid-command",
2342: 2125: 81:         "response": "code"
2343: 2126: 82:       },
2344: 2127: 83:       "passed": true
2345: 2128: 84:     },
2346: 2129: 85:     {
2347: 2130: 86:       "actual": 0.0,
2348: 2131: 87:       "assertion": {
2349: 2132: 88:         "after_action": 1.0,
2350: 2133: 89:         "equals": 0.0,
2351: 2134: 90:         "path": "revision"
2352: 2135: 91:       },
2353: 2136: 92:       "passed": true
2354: 2137: 93:     },
2355: 2138: 94:     {
2356: 2139: 95:       "actual": "invalid-stage",
2357: 2140: 96:       "assertion": {
2358: 2141: 97:         "after_action": 2.0,
2359: 2142: 98:         "equals": "invalid-stage",
2360: 2143: 99:         "response": "code"
2361: 2144: 100:       },
2362: 2145: 101:       "passed": true
2363: 2146: 102:     },
2364: 2147: 103:     {
2365: 2148: 104:       "actual": "invalid-command",
2366: 2149: 105:       "assertion": {
2367: 2150: 106:         "after_action": 3.0,
2368: 2151: 107:         "equals": "invalid-command",
2369: 2152: 108:         "response": "code"
2370: 2153: 109:       },
2371: 2154: 110:       "passed": true
2372: 2155: 111:     },
2373: 2156: 112:     {
2374: 2157: 113:       "actual": "briefing",
2375: 2158: 114:       "assertion": {
2376: 2159: 115:         "after_action": 3.0,
2377: 2160: 116:         "equals": "briefing",
2378: 2161: 117:         "path": "stage"
2379: 2162: 118:       },
2380: 2163: 119:       "passed": true
2381: 2164: 120:     },
2382: 2165: 121:     {
2383: 2166: 122:       "actual": 20.0,
2384: 2167: 123:       "assertion": {
2385: 2168: 124:         "after_action": 4.0,
2386: 2169: 125:         "equals": 20.0,
2387: 2170: 126:         "path": "warehouse.availableCapacity"
2388: 2171: 127:       },
2389: 2172: 128:       "passed": true
2390: 2173: 129:     },
2391: 2174: 130:     {
2392: 2175: 131:       "actual": "work-stopped",
2393: 2176: 132:       "assertion": {
2394: 2177: 133:         "after_action": 4.0,
2395: 2178: 134:         "equals": "work-stopped",
2396: 2179: 135:         "path": "consequence.kind"
2397: 2180: 136:       },
2398: 2181: 137:       "passed": true
2399: 2182: 138:     },
2400: 2183: 139:     {
2401: 2184: 140:       "actual": 409,
2402: 2185: 141:       "assertion": {
2403: 2186: 142:         "after_action": 5.0,
2404: 2187: 143:         "equals": 409.0,
2405: 2188: 144:         "response": "status"
2406: 2189: 145:       },
2407: 2190: 146:       "passed": true
2408: 2191: 147:     },
2409: 2192: 148:     {
2410: 2193: 149:       "actual": "stale-revision",
2411: 2194: 150:       "assertion": {
2412: 2195: 151:         "after_action": 5.0,
2413: 2196: 152:         "equals": "stale-revision",
2414: 2197: 153:         "response": "code"
2415: 2198: 154:       },
2416: 2199: 155:       "passed": true
2417: 2200: 156:     },
2418: 2201: 157:     {
2419: 2202: 158:       "actual": "id-conflict",
2420: 2203: 159:       "assertion": {
2421: 2204: 160:         "after_action": 6.0,
2422: 2205: 161:         "equals": "id-conflict",
2423: 2206: 162:         "response": "code"
2424: 2207: 163:       },
2425: 2208: 164:       "passed": true
2426: 2209: 165:     },
2427: 2210: 166:     {
2428: 2211: 167:       "actual": 1.0,
2429: 2212: 168:       "assertion": {
2430: 2213: 169:         "after_action": 6.0,
2431: 2214: 170:         "equals": 1.0,
2432: 2215: 171:         "path": "revision"
2433: 2216: 172:       },
2434: 2217: 173:       "passed": true
2435: 2218: 174:     }
2436: 2219: 175:   ],
2437: 2220: 176:   "run_file_sha256": "8c1e3794e5762d76e736dc99a9ebb0197f15ac2dd1fcaf9b7b06a373b07f7025",
2438: 2221: 177:   "run_id": "p4-negative"
2439: 2222: 178: }
2440: 2223: receipts/phase4/control-live-service.record.json
2441: 2224: 1: {
2442: 2225: 2:   "actions_run": 0,
2443: 2226: 3:   "assertions_passed": 0,
2444: 2227: 4:   "assertions_run": 0,
2445: 2228: 5:   "checkpoints_hit": [],
2446: 2229: 6:   "error": "service is not the isolated test service"
2447: 2230: 7: }
2448: 2231: receipts/phase4/control/run-harness.json
2449: 2232: 1: {
2450: 2233: 2:   "client_commit": "f69213d1e02431d6d74686ba271a424558e9ced1",
2451: 2234: 3:   "service_commit": "4e901d4427c5a8bcbcb2ecd37ce19064bd65b10e",
2452: 2235: 4:   "runs": {
2453: 2236: 5:     "control-wrong-assertion": {
2454: 2237: 6:       "client_exit": 1,
2455: 2238: 7:       "accepted": false,
2456: 2239: 8:       "problems": [
2457: 2240: 9:         "assertions_passed 0 != assertions_run 1",
2458: 2241: 10:         "a result is marked failed"
2459: 2242: 11:       ]
2460: 2243: 12:     }
2461: 2244: 13:   },
2462: 2245: 14:   "control_live_service_refused": true,
2463: 2246: 15:   "verdict": "FAIL"
2464: 2247: 16: }
2465: 2248: 
2466: 2249:  succeeded in 242ms:
2467: 2250: D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts
2468: 2251: 1: /**
2469: 2252: 2:  * UNI-2951 Phase 4: headless, event-sourced world service around the UNI-2774 reducer.
2470: 2253: 3:  * Rules live ONLY in ../scenario (reduceWorld). This module adds an append-only log of accepted
2471: 2254: 4:  * commands and the ability to rebuild state from that log. It never accepts state from a client.
2472: 2255: 5:  *
2473: 2256: 6:  * Two modes:
2474: 2257: 7:  *  - 'live': normal commands only. Privileged controls do not exist.
2475: 2258: 8:  *  - 'test': the isolated test service. Privileged controls (reset, fixture, goto) are available,
2476: 2259: 9:  *    and they work ONLY by replaying ordinary commands through reduceWorld, so every revision,
2477: 2260: 10:  *    stage and validation check still applies. Nothing can write state directly.
2478: 2261: 11:  */
2479: 2262: 12: import { createWorld, reduceWorld, replayWorld, type Stage, type WorldResult, type WorldState } from '../scenario'
2480: 2263: 13: 
2481: 2264: 14: export type ServiceMode = 'live' | 'test'
2482: 2265: 15: 
2483: 2266: 16: export class PrivilegedControlRefused extends Error {
2484: 2267: 17:   constructor() {
2485: 2268: 18:     super('privileged control refused: only the isolated test service accepts it')
2486: 2269: 19:     this.name = 'PrivilegedControlRefused'
2487: 2270: 20:   }
2488: 2271: 21: }
2489: 2272: 22: 
2490: 2273: 23: /** Canonical command path used by the test-only `goto` control. Ordinary commands, nothing else. */
2491: 2274: 24: const GOTO_PATH: Record<Stage, readonly unknown[]> = {
2492: 2275: 25:   briefing: [],
2493: 2276: 26:   consequence: [{ id: 'goto-decide', expectedRevision: 0, type: 'decide', choice: 'seek-support' }],
2494: 2277: 27:   reflected: [
2495: 2278: 28:     { id: 'goto-decide', expectedRevision: 0, type: 'decide', choice: 'seek-support' },
2496: 2279: 29:     { id: 'goto-reflect', expectedRevision: 1, type: 'reflect' },
2497: 2280: 30:   ],
2498: 2281: 31:   complete: [
2499: 2282: 32:     { id: 'goto-decide', expectedRevision: 0, type: 'decide', choice: 'seek-support' },
2500: 2283: 33:     { id: 'goto-reflect', expectedRevision: 1, type: 'reflect' },
2501: 2284: 34:     { id: 'goto-complete', expectedRevision: 2, type: 'complete' },
2502: 2285: 35:   ],
2503: 2286: 36: }
2504: 2287: 37: 
2505: 2288: 38: export class WorldService {
2506: 2289: 39:   private state: WorldState = createWorld()
2507: 2290: 40:   private readonly log: unknown[] = []
2508: 2291: 41: 
2509: 2292: 42:   constructor(readonly mode: ServiceMode) {
2510: 2293: 43:     if (mode !== 'live' && mode !== 'test') throw new Error(`unknown service mode: ${String(mode)}`)
2511: 2294: 44:   }
2512: 2295: 45: 
2513: 2296: 46:   get current(): WorldState {
2514: 2297: 47:     return this.state
2515: 2298: 48:   }
2516: 2299: 49: 
2517: 2300: 50:   /** Copy of the accepted-command log (the event stream). */
2518: 2301: 51:   get events(): readonly unknown[] {
2519: 2302: 52:     return this.log.slice()
2520: 2303: 53:   }
2521: 2304: 54: 
2522: 2305: 55:   /** Normal command path. Identical semantics to reduceWorld; accepted commands are appended to the log. */
2523: 2306: 56:   handle(input: unknown): WorldResult {
2524: 2307: 57:     const result = reduceWorld(this.state, input)
2525: 2308: 58:     if (result.ok && !result.replayed) {
2526: 2309: 59:       this.log.push(result.state.history[result.state.history.length - 1])
2527: 2310: 60:       this.state = result.state
2528: 2311: 61:     }
2529: 2312: 62:     return result
2530: 2313: 63:   }
2531: 2314: 64: 
2532: 2315: 65:   /** Rebuild from the log alone. Must equal `current` (determinism check). */
2533: 2316: 66:   rebuild(): WorldResult {
2534: 2317: 67:     return replayWorld(this.log)
2535: 2318: 68:   }
2536: 2319: 69: 
2537: 2320: 70:   // ---- privileged controls: isolated test service only ----
2538: 2321: 71: 
2539: 2322: 72:   testReset(): WorldState {
2540: 2323: 73:     this.requireTest()
2541: 2324: 74:     this.state = createWorld()
2542: 2325: 75:     this.log.length = 0
2543: 2326: 76:     return this.state
2544: 2327: 77:   }
2545: 2328: 78: 
2546: 2329: 79:   /** Load a fixture by replaying ordinary commands from a fresh world. All-or-nothing. */
2547: 2330: 80:   testLoadFixture(commands: readonly unknown[]): WorldResult {
2548: 2331: 81:     this.requireTest()
2549: 2332: 82:     if (!Array.isArray(commands)) return { ok: false, code: 'invalid-command', state: this.state }
2550: 2333: 83:     const trial = new WorldService('test')
2551: 2334: 84:     for (const command of commands) {
2552: 2335: 85:       const result = trial.handle(command)
2553: 2336: 86:       if (!result.ok) return { ok: false, code: result.code, state: this.state }
2554: 2337: 87:     }
2555: 2338: 88:     this.state = trial.state
2556: 2339: 89:     this.log.length = 0
2557: 2340: 90:     this.log.push(...trial.log)
2558: 2341: 91:     return { ok: true, state: this.state, replayed: false }
2559: 2342: 92:   }
2560: 2343: 93: 
2561: 2344: 94:   testGoto(stage: unknown): WorldResult {
2562: 2345: 95:     this.requireTest()
2563: 2346: 96:     if (typeof stage !== 'string' || !Object.prototype.hasOwnProperty.call(GOTO_PATH, stage)) {
2564: 2347: 97:       return { ok: false, code: 'invalid-command', state: this.state }
2565: 2348: 98:     }
2566: 2349: 99:     return this.testLoadFixture(GOTO_PATH[stage as Stage])
2567: 2350: 100:   }
2568: 2351: 101: 
2569: 2352: 102:   private requireTest(): void {
2570: 2353: 103:     if (this.mode !== 'test') throw new PrivilegedControlRefused()
2571: 2354: 104:   }
2572: 2355: 105: }
2573: 2356: D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/http-server.ts
2574: 2357: 1: /**
2575: 2358: 2:  * UNI-2951: local HTTP transport for the world service, used by the Godot client and the harness.
2576: 2359: 3:  * Bound to loopback only. The Godot client sends commands; it never sends state.
2577: 2360: 4:  *
2578: 2361: 5:  * Routes (both modes):  GET /health   GET /world   POST /command
2579: 2362: 6:  * Routes (test mode):   POST /test/reset   POST /test/fixture {commands}   POST /test/goto {stage}
2580: 2363: 7:  * In live mode the /test/* routes are not mounted at all (404), and the service object refuses them too.
2581: 2364: 8:  */
2582: 2365: 9: import { createServer, type IncomingMessage, type Server, type ServerResponse } from 'node:http'
2583: 2366: 10: import type { AddressInfo } from 'node:net'
2584: 2367: 11: import { PrivilegedControlRefused, WorldService, type ServiceMode } from './world-service'
2585: 2368: 12: 
2586: 2369: 13: const LOOPBACK = new Set(['127.0.0.1', '::1'])
2587: 2370: 14: const MAX_BODY = 16 * 1024
2588: 2371: 15: 
2589: 2372: 16: export interface WorldServerOptions {
2590: 2373: 17:   mode: ServiceMode
2591: 2374: 18:   host?: string
2592: 2375: 19:   port?: number
2593: 2376: 20: }
2594: 2377: 21: 
2595: 2378: 22: export interface RunningWorldServer {
2596: 2379: 23:   server: Server
2597: 2380: 24:   service: WorldService
2598: 2381: 25:   url: string
2599: 2382: 26:   close(): Promise<void>
2600: 2383: 27: }
2601: 2384: 28: 
2602: 2385: 29: function send(res: ServerResponse, status: number, body: unknown, mode: ServiceMode): void {
2603: 2386: 30:   const text = JSON.stringify(body)
2604: 2387: 31:   res.writeHead(status, {
2605: 2388: 32:     'content-type': 'application/json; charset=utf-8',
2606: 2389: 33:     'cache-control': 'no-store',
2607: 2390: 34:     'x-rw-service-mode': mode,
2608: 2391: 35:   })
2609: 2392: 36:   res.end(text)
2610: 2393: 37: }
2611: 2394: 38: 
2612: 2395: 39: function readJson(req: IncomingMessage): Promise<{ ok: true; value: unknown } | { ok: false; status: number }> {
2613: 2396: 40:   return new Promise(resolve => {
2614: 2397: 41:     const chunks: Buffer[] = []
2615: 2398: 42:     let size = 0
2616: 2399: 43:     let done = false
2617: 2400: 44:     req.on('data', (chunk: Buffer) => {
2618: 2401: 45:       if (done) return
2619: 2402: 46:       size += chunk.length
2620: 2403: 47:       if (size > MAX_BODY) {
2621: 2404: 48:         done = true
2622: 2405: 49:         resolve({ ok: false, status: 413 })
2623: 2406: 50:         req.resume()
2624: 2407: 51:         return
2625: 2408: 52:       }
2626: 2409: 53:       chunks.push(chunk)
2627: 2410: 54:     })
2628: 2411: 55:     req.on('end', () => {
2629: 2412: 56:       if (done) return
2630: 2413: 57:       done = true
2631: 2414: 58:       try {
2632: 2415: 59:         resolve({ ok: true, value: JSON.parse(Buffer.concat(chunks).toString('utf8')) })
2633: 2416: 60:       } catch {
2634: 2417: 61:         resolve({ ok: false, status: 400 })
2635: 2418: 62:       }
2636: 2419: 63:     })
2637: 2420: 64:     req.on('error', () => {
2638: 2421: 65:       if (!done) {
2639: 2422: 66:         done = true
2640: 2423: 67:         resolve({ ok: false, status: 400 })
2641: 2424: 68:       }
2642: 2425: 69:     })
2643: 2426: 70:   })
2644: 2427: 71: }
2645: 2428: 72: 
2646: 2429: 73: /** HTTP status for a reducer result. 200 for accepted or idempotent replay; 409 for conflicts. */
2647: 2430: 74: export function statusFor(result: { ok: boolean; code?: string }): number {
2648: 2431: 75:   if (result.ok) return 200
2649: 2432: 76:   if (result.code === 'invalid-command') return 400
2650: 2433: 77:   return 409
2651: 2434: 78: }
2652: 2435: 79: 
2653: 2436: 80: export function startWorldServer(options: WorldServerOptions): Promise<RunningWorldServer> {
2654: 2437: 81:   const mode = options.mode
2655: 2438: 82:   const host = options.host ?? '127.0.0.1'
2656: 2439: 83:   if (!LOOPBACK.has(host)) {
2657: 2440: 84:     return Promise.reject(new Error(`world service binds to loopback only (got ${host})`))
2658: 2441: 85:   }
2659: 2442: 86:   const service = new WorldService(mode)
2660: 2443: 87: 
2661: 2444: 88:   const server = createServer(async (req, res) => {
2662: 2445: 89:     const path = (req.url ?? '/').split('?')[0]
2663: 2446: 90:     try {
2664: 2447: 91:       if (req.method === 'GET' && path === '/health') {
2665: 2448: 92:         return send(res, 200, { mode, schemaVersion: 1, scenarioVersion: service.current.scenarioVersion }, mode)
2666: 2449: 93:       }
2667: 2450: 94:       if (req.method === 'GET' && path === '/world') {
2668: 2451: 95:         return send(res, 200, { ok: true, state: service.current }, mode)
2669: 2452: 96:       }
2670: 2453: 97:       if (req.method === 'POST' && path === '/command') {
2671: 2454: 98:         const body = await readJson(req)
2672: 2455: 99:         if (!body.ok) return send(res, body.status, { ok: false, code: 'invalid-command', state: service.current }, mode)
2673: 2456: 100:         const result = service.handle(body.value)
2674: 2457: 101:         return send(res, statusFor(result), result, mode)
2675: 2458: 102:       }
2676: 2459: 103:       if (path.startsWith('/test/')) {
2677: 2460: 104:         if (mode !== 'test') return send(res, 404, { ok: false, code: 'not-found' }, mode)
2678: 2461: 105:         if (req.method !== 'POST') return send(res, 405, { ok: false, code: 'method-not-allowed' }, mode)
2679: 2462: 106:         const body = await readJson(req)
2680: 2463: 107:         if (!body.ok) return send(res, body.status, { ok: false, code: 'invalid-command', state: service.current }, mode)
2681: 2464: 108:         const value = (body.value ?? {}) as Record<string, unknown>
2682: 2465: 109:         if (path === '/test/reset') return send(res, 200, { ok: true, state: service.testReset() }, mode)
2683: 2466: 110:         if (path === '/test/fixture') {
2684: 2467: 111:           const result = service.testLoadFixture(value.commands as unknown[])
2685: 2468: 112:           return send(res, statusFor(result), result, mode)
2686: 2469: 113:         }
2687: 2470: 114:         if (path === '/test/goto') {
2688: 2471: 115:           const result = service.testGoto(value.stage)
2689: 2472: 116:           return send(res, statusFor(result), result, mode)
2690: 2473: 117:         }
2691: 2474: 118:         return send(res, 404, { ok: false, code: 'not-found' }, mode)
2692: 2475: 119:       }
2693: 2476: 120:       return send(res, 404, { ok: false, code: 'not-found' }, mode)
2694: 2477: 121:     } catch (error) {
2695: 2478: 122:       if (error instanceof PrivilegedControlRefused) return send(res, 403, { ok: false, code: 'privileged-refused' }, mode)
2696: 2479: 123:       return send(res, 500, { ok: false, code: 'internal-error' }, mode)
2697: 2480: 124:     }
2698: 2481: 125:   })
2699: 2482: 126: 
2700: 2483: 127:   return new Promise((resolve, reject) => {
2701: 2484: 128:     server.once('error', reject)
2702: 2485: 129:     server.listen(options.port ?? 0, host, () => {
2703: 2486: 130:       const address = server.address() as AddressInfo
2704: 2487: 131:       const shownHost = address.family === 'IPv6' ? `[${address.address}]` : address.address
2705: 2488: 132:       resolve({
2706: 2489: 133:         server,
2707: 2490: 134:         service,
2708: 2491: 135:         url: `http://${shownHost}:${address.port}`,
2709: 2492: 136:         close: () => new Promise<void>((done, fail) => server.close(err => (err ? fail(err) : done()))),
2710: 2493: 137:       })
2711: 2494: 138:     })
2712: 2495: 139:   })
2713: 2496: 140: }
2714: 2497: 
2715: 2498: exec
2716: 2499: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths='"'tools/check_types.py','D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema/gen-gdscript.ts','D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema/schema.test.ts','client/core/rw_types.gd'; foreach ("'$p in $paths) { $p; $n=0; Get-Content -LiteralPath $p | ForEach-Object { $n++; '"'{0}: {1}' -f "'$n,$_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
2717: 2500: exec
2718: 2501: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths='"'tools/check_completion.py','client/harness/benchmark.gd','tools/bench.py','tools/bench_config.json','receipts/phase4/bench-selftest.json'; foreach ("'$p in $paths) { $p; $n=0; Get-Content -LiteralPath $p | ForEach-Object { $n++; '"'{0}: {1}' -f "'$n,$_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
2719: 2502: exec
2720: 2503: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths='"'tools/export_check.py','client/harness/probe.gd','receipts/phase4/export-check.json','client/export_presets.cfg','client/project.godot'; foreach ("'$p in $paths) { $p; $n=0; Get-Content -LiteralPath $p | ForEach-Object { $n++; '"'{0}: {1}' -f "'$n,$_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
2721: 2504:  succeeded in 222ms:
2722: 2505: tools/check_types.py
2723: 2506: 1: """Fail if client/core/rw_types.gd was not generated from the current world.schema.json (stale types).
2724: 2507: 2: Usage: python tools/check_types.py [--schema <path to world.schema.json>]"""
2725: 2508: 3: import argparse
2726: 2509: 4: import hashlib
2727: 2510: 5: import os
2728: 2511: 6: import re
2729: 2512: 7: import sys
2730: 2513: 8: 
2731: 2514: 9: ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
2732: 2515: 10: DEFAULT_SCHEMA = r"D:\ug-wt-rw-service\apps\web\src\lib\restoration-world\schema\world.schema.json"
2733: 2516: 11: 
2734: 2517: 12: 
2735: 2518: 13: def main():
2736: 2519: 14:     ap = argparse.ArgumentParser()
2737: 2520: 15:     ap.add_argument("--schema", default=DEFAULT_SCHEMA)
2738: 2521: 16:     a = ap.parse_args()
2739: 2522: 17:     text = open(a.schema, encoding="utf-8").read().replace("\r\n", "\n")
2740: 2523: 18:     want = hashlib.sha256(text.encode("utf-8")).hexdigest()
2741: 2524: 19:     gd = open(os.path.join(ROOT, "client", "core", "rw_types.gd"), encoding="utf-8").read()
2742: 2525: 20:     m = re.search(r'const SCHEMA_SHA256 := "([0-9a-f]{64})"', gd)
2743: 2526: 21:     have = m.group(1) if m else None
2744: 2527: 22:     if have != want:
2745: 2528: 23:         print(f"STALE TYPES: rw_types.gd has {have}, schema is {want}. Regenerate with gen-gdscript.ts.")
2746: 2529: 24:         return 1
2747: 2530: 25:     print(f"TYPES CURRENT: {want}")
2748: 2531: 26:     return 0
2749: 2532: 27: 
2750: 2533: 28: 
2751: 2534: 29: if __name__ == "__main__":
2752: 2535: 30:     sys.exit(main())
2753: 2536: D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema/gen-gdscript.ts
2754: 2537: 1: /**
2755: 2538: 2:  * Generate GDScript wire types from world.schema.json.
2756: 2539: 3:  *   tsx src/lib/restoration-world/schema/gen-gdscript.ts <out.gd>
2757: 2540: 4:  * The output carries the schema's SHA-256. The Godot client's check fails if the two differ (stale types).
2758: 2541: 5:  * Values only: no rules are generated. The client uses these to build commands and read state.
2759: 2542: 6:  */
2760: 2543: 7: import { createHash } from 'node:crypto'
2761: 2544: 8: import { readFileSync, writeFileSync } from 'node:fs'
2762: 2545: 9: import { dirname, join } from 'node:path'
2763: 2546: 10: import { fileURLToPath } from 'node:url'
2764: 2547: 11: 
2765: 2548: 12: const here = dirname(fileURLToPath(import.meta.url))
2766: 2549: 13: const schemaPath = join(here, 'world.schema.json')
2767: 2550: 14: 
2768: 2551: 15: export function schemaSha256(text: string): string {
2769: 2552: 16:   // Normalise line endings so the hash is the same on Windows and Linux checkouts.
2770: 2553: 17:   return createHash('sha256').update(text.replace(/\r\n/g, '\n'), 'utf8').digest('hex')
2771: 2554: 18: }
2772: 2555: 19: 
2773: 2556: 20: function constName(value: string): string {
2774: 2557: 21:   return value.toUpperCase().replace(/[^A-Z0-9]+/g, '_')
2775: 2558: 22: }
2776: 2559: 23: 
2777: 2560: 24: export function generate(schemaText: string): string {
2778: 2561: 25:   const schema = JSON.parse(schemaText) as { $defs: Record<string, { enum?: unknown[]; required?: string[] }> }
2779: 2562: 26:   const defs = schema.$defs
2780: 2563: 27:   const lines: string[] = []
2781: 2564: 28:   lines.push('# GENERATED from apps/web/src/lib/restoration-world/schema/world.schema.json. Do not edit.')
2782: 2565: 29:   lines.push('# Values only. Rules live in the service (scenario.ts); the client owns none.')
2783: 2566: 30:   lines.push('class_name RWTypes')
2784: 2567: 31:   lines.push('extends RefCounted')
2785: 2568: 32:   lines.push('')
2786: 2569: 33:   lines.push(`const SCHEMA_SHA256 := "${schemaSha256(schemaText)}"`)
2787: 2570: 34:   lines.push('const SCHEMA_VERSION := 1')
2788: 2571: 35:   lines.push('')
2789: 2572: 36:   for (const name of ['Stage', 'Choice', 'CommandType', 'ResultCode', 'ConsequenceKind', 'ServiceMode']) {
2790: 2573: 37:     const values = (defs[name].enum ?? []) as string[]
2791: 2574: 38:     for (const value of values) lines.push(`const ${constName(name)}_${constName(value)} := "${value}"`)
2792: 2575: 39:     lines.push(`const ${constName(name)}_ALL: Array[String] = [${values.map(v => `"${v}"`).join(', ')}]`)
2793: 2576: 40:     lines.push('')
2794: 2577: 41:   }
2795: 2578: 42:   const required = (defs.WorldState.required ?? []) as string[]
2796: 2579: 43:   lines.push(`const WORLD_STATE_KEYS: Array[String] = [${required.map(v => `"${v}"`).join(', ')}]`)
2797: 2580: 44:   lines.push('')
2798: 2581: 45:   lines.push('static func decide(id: String, expected_revision: int, choice: String) -> Dictionary:')
2799: 2582: 46:   lines.push('\tassert(CHOICE_ALL.has(choice))')
2800: 2583: 47:   lines.push('\treturn {"id": id, "expectedRevision": expected_revision, "type": COMMANDTYPE_DECIDE, "choice": choice}')
2801: 2584: 48:   lines.push('')
2802: 2585: 49:   lines.push('static func reflect(id: String, expected_revision: int) -> Dictionary:')
2803: 2586: 50:   lines.push('\treturn {"id": id, "expectedRevision": expected_revision, "type": COMMANDTYPE_REFLECT}')
2804: 2587: 51:   lines.push('')
2805: 2588: 52:   lines.push('static func complete(id: String, expected_revision: int) -> Dictionary:')
2806: 2589: 53:   lines.push('\treturn {"id": id, "expectedRevision": expected_revision, "type": COMMANDTYPE_COMPLETE}')
2807: 2590: 54:   lines.push('')
2808: 2591: 55:   lines.push('## True when a state dictionary from the service has exactly the schema keys.')
2809: 2592: 56:   lines.push('static func is_world_state(value: Variant) -> bool:')
2810: 2593: 57:   lines.push('\tif typeof(value) != TYPE_DICTIONARY:')
2811: 2594: 58:   lines.push('\t\treturn false')
2812: 2595: 59:   lines.push('\tvar keys: Array = (value as Dictionary).keys()')
2813: 2596: 60:   lines.push('\tif keys.size() != WORLD_STATE_KEYS.size():')
2814: 2597: 61:   lines.push('\t\treturn false')
2815: 2598: 62:   lines.push('\tfor key in WORLD_STATE_KEYS:')
2816: 2599: 63:   lines.push('\t\tif not (value as Dictionary).has(key):')
2817: 2600: 64:   lines.push('\t\t\treturn false')
2818: 2601: 65:   lines.push('\treturn STAGE_ALL.has(String((value as Dictionary)["stage"]))')
2819: 2602: 66:   lines.push('')
2820: 2603: 67:   return lines.join('\n')
2821: 2604: 68: }
2822: 2605: 69: 
2823: 2606: 70: if (process.argv[1] && fileURLToPath(import.meta.url) === process.argv[1]) {
2824: 2607: 71:   const out = process.argv[2]
2825: 2608: 72:   if (!out) {
2826: 2609: 73:     process.stderr.write('usage: gen-gdscript.ts <out.gd>\n')
2827: 2610: 74:     process.exit(2)
2828: 2611: 75:   }
2829: 2612: 76:   writeFileSync(out, generate(readFileSync(schemaPath, 'utf8')), 'utf8')
2830: 2613: 77:   process.stdout.write(`wrote ${out}\n`)
2831: 2614: 78: }
2832: 2615: D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema/schema.test.ts
2833: 2616: 1: // @vitest-environment node
2834: 2617: 2: import { readFileSync } from 'node:fs'
2835: 2618: 3: import { dirname, join } from 'node:path'
2836: 2619: 4: import { fileURLToPath } from 'node:url'
2837: 2620: 5: import { describe, expect, it } from 'vitest'
2838: 2621: 6: import { createWorld, reduceWorld, type WorldState } from '../scenario'
2839: 2622: 7: import { WorldService } from '../service/world-service'
2840: 2623: 8: import { generate, schemaSha256 } from './gen-gdscript'
2841: 2624: 9: 
2842: 2625: 10: const schemaText = readFileSync(join(dirname(fileURLToPath(import.meta.url)), 'world.schema.json'), 'utf8')
2843: 2626: 11: const defs = JSON.parse(schemaText).$defs
2844: 2627: 12: 
2845: 2628: 13: function statesForEveryStage(): WorldState[] {
2846: 2629: 14:   const service = new WorldService('test')
2847: 2630: 15:   return (['briefing', 'consequence', 'reflected', 'complete'] as const).map(stage => {
2848: 2631: 16:     service.testGoto(stage)
2849: 2632: 17:     return service.current
2850: 2633: 18:   })
2851: 2634: 19: }
2852: 2635: 20: 
2853: 2636: 21: describe('world.schema.json matches the reducer it describes', () => {
2854: 2637: 22:   it('WorldState required keys are exactly the keys the reducer produces', () => {
2855: 2638: 23:     for (const state of statesForEveryStage()) {
2856: 2639: 24:       expect(Object.keys(state).sort()).toEqual([...defs.WorldState.required].sort())
2857: 2640: 25:     }
2858: 2641: 26:   })
2859: 2642: 27: 
2860: 2643: 28:   it('every stage the reducer reaches is in the Stage enum, and every enum value is reachable', () => {
2861: 2644: 29:     expect(statesForEveryStage().map(s => s.stage)).toEqual(defs.Stage.enum)
2862: 2645: 30:   })
2863: 2646: 31: 
2864: 2647: 32:   it('every result code the reducer returns is in the ResultCode enum', () => {
2865: 2648: 33:     const world = createWorld()
2866: 2649: 34:     const codes = new Set<string>()
2867: 2650: 35:     for (const input of [null, { id: 'a', expectedRevision: 1, type: 'reflect' }, { id: 'a', expectedRevision: 0, type: 'reflect' }]) {
2868: 2651: 36:       const result = reduceWorld(world, input)
2869: 2652: 37:       if (!result.ok) codes.add(result.code)
2870: 2653: 38:     }
2871: 2654: 39:     const accepted = reduceWorld(world, { id: 'a', expectedRevision: 0, type: 'decide', choice: 'seek-support' })
2872: 2655: 40:     if (accepted.ok) {
2873: 2656: 41:       const conflict = reduceWorld(accepted.state, { id: 'a', expectedRevision: 0, type: 'decide', choice: 'rush-response' })
2874: 2657: 42:       if (!conflict.ok) codes.add(conflict.code)
2875: 2658: 43:     }
2876: 2659: 44:     expect([...codes].sort()).toEqual([...defs.ResultCode.enum].sort())
2877: 2660: 45:   })
2878: 2661: 46: 
2879: 2662: 47:   it('both consequence kinds are produced and listed', () => {
2880: 2663: 48:     const kinds = (['seek-support', 'rush-response'] as const).map(choice => {
2881: 2664: 49:       const result = reduceWorld(createWorld(), { id: 'a', expectedRevision: 0, type: 'decide', choice })
2882: 2665: 50:       return result.ok ? result.state.consequence?.kind : undefined
2883: 2666: 51:     })
2884: 2667: 52:     expect(kinds).toEqual(defs.ConsequenceKind.enum)
2885: 2668: 53:   })
2886: 2669: 54: })
2887: 2670: 55: 
2888: 2671: 56: describe('GDScript generation', () => {
2889: 2672: 57:   it('embeds the schema hash and is deterministic', () => {
2890: 2673: 58:     const a = generate(schemaText)
2891: 2674: 59:     expect(a).toContain(`const SCHEMA_SHA256 := "${schemaSha256(schemaText)}"`)
2892: 2675: 60:     expect(generate(schemaText)).toBe(a)
2893: 2676: 61:   })
2894: 2677: 62: 
2895: 2678: 63:   it('hash ignores CRLF vs LF', () => {
2896: 2679: 64:     expect(schemaSha256('a\r\nb')).toBe(schemaSha256('a\nb'))
2897: 2680: 65:   })
2898: 2681: 66: })
2899: 2682: client/core/rw_types.gd
2900: 2683: 1: # GENERATED from apps/web/src/lib/restoration-world/schema/world.schema.json. Do not edit.
2901: 2684: 2: # Values only. Rules live in the service (scenario.ts); the client owns none.
2902: 2685: 3: class_name RWTypes
2903: 2686: 4: extends RefCounted
2904: 2687: 5: 
2905: 2688: 6: const SCHEMA_SHA256 := "5af9dda28873b141929efd008e2d599f7ffcd91873931bf4457abe2857666af5"
2906: 2689: 7: const SCHEMA_VERSION := 1
2907: 2690: 8: 
2908: 2691: 9: const STAGE_BRIEFING := "briefing"
2909: 2692: 10: const STAGE_CONSEQUENCE := "consequence"
2910: 2693: 11: const STAGE_REFLECTED := "reflected"
2911: 2694: 12: const STAGE_COMPLETE := "complete"
2912: 2695: 13: const STAGE_ALL: Array[String] = ["briefing", "consequence", "reflected", "complete"]
2913: 2696: 14: 
2914: 2697: 15: const CHOICE_SEEK_SUPPORT := "seek-support"
2915: 2698: 16: const CHOICE_RUSH_RESPONSE := "rush-response"
2916: 2699: 17: const CHOICE_ALL: Array[String] = ["seek-support", "rush-response"]
2917: 2700: 18: 
2918: 2701: 19: const COMMANDTYPE_DECIDE := "decide"
2919: 2702: 20: const COMMANDTYPE_REFLECT := "reflect"
2920: 2703: 21: const COMMANDTYPE_COMPLETE := "complete"
2921: 2704: 22: const COMMANDTYPE_ALL: Array[String] = ["decide", "reflect", "complete"]
2922: 2705: 23: 
2923: 2706: 24: const RESULTCODE_INVALID_COMMAND := "invalid-command"
2924: 2707: 25: const RESULTCODE_ID_CONFLICT := "id-conflict"
2925: 2708: 26: const RESULTCODE_STALE_REVISION := "stale-revision"
2926: 2709: 27: const RESULTCODE_INVALID_STAGE := "invalid-stage"
2927: 2710: 28: const RESULTCODE_ALL: Array[String] = ["invalid-command", "id-conflict", "stale-revision", "invalid-stage"]
2928: 2711: 29: 
2929: 2712: 30: const CONSEQUENCEKIND_SUPPORT_REQUESTED := "support-requested"
2930: 2713: 31: const CONSEQUENCEKIND_WORK_STOPPED := "work-stopped"
2931: 2714: 32: const CONSEQUENCEKIND_ALL: Array[String] = ["support-requested", "work-stopped"]
2932: 2715: 33: 
2933: 2716: 34: const SERVICEMODE_LIVE := "live"
2934: 2717: 35: const SERVICEMODE_TEST := "test"
2935: 2718: 36: const SERVICEMODE_ALL: Array[String] = ["live", "test"]
2936: 2719: 37: 
2937: 2720: 38: const WORLD_STATE_KEYS: Array[String] = ["schemaVersion", "scenarioVersion", "source", "role", "stage", "revision", "warehouse", "consequence", "progression", "professionalEvidence", "history"]
2938: 2721: 39: 
2939: 2722: 40: static func decide(id: String, expected_revision: int, choice: String) -> Dictionary:
2940: 2723: 41: 	assert(CHOICE_ALL.has(choice))
2941: 2724: 42: 	return {"id": id, "expectedRevision": expected_revision, "type": COMMANDTYPE_DECIDE, "choice": choice}
2942: 2725: 43: 
2943: 2726: 44: static func reflect(id: String, expected_revision: int) -> Dictionary:
2944: 2727: 45: 	return {"id": id, "expectedRevision": expected_revision, "type": COMMANDTYPE_REFLECT}
2945: 2728: 46: 
2946: 2729: 47: static func complete(id: String, expected_revision: int) -> Dictionary:
2947: 2730: 48: 	return {"id": id, "expectedRevision": expected_revision, "type": COMMANDTYPE_COMPLETE}
2948: 2731: 49: 
2949: 2732: 50: ## True when a state dictionary from the service has exactly the schema keys.
2950: 2733: 51: static func is_world_state(value: Variant) -> bool:
2951: 2734: 52: 	if typeof(value) != TYPE_DICTIONARY:
2952: 2735: 53: 		return false
2953: 2736: 54: 	var keys: Array = (value as Dictionary).keys()
2954: 2737: 55: 	if keys.size() != WORLD_STATE_KEYS.size():
2955: 2738: 56: 		return false
2956: 2739: 57: 	for key in WORLD_STATE_KEYS:
2957: 2740: 58: 		if not (value as Dictionary).has(key):
2958: 2741: 59: 			return false
2959: 2742: 60: 	return STAGE_ALL.has(String((value as Dictionary)["stage"]))
2960: 2743: 
2961: 2744:  succeeded in 211ms:
2962: 2745: tools/check_completion.py
2963: 2746: 1: """Completion-record runner check. Rejects any scripted run whose record does not match its run file.
2964: 2747: 2: 
2965: 2748: 3: Rejects when ANY of these hold:
2966: 2749: 4:   - the record has an error, or is missing a required field
2967: 2750: 5:   - run_file_sha256 differs from the run file on disk (record is for a different or edited file)
2968: 2751: 6:   - actions_run != number of actions in the run file
2969: 2752: 7:   - assertions_run != number of assertions in the run file
2970: 2753: 8:   - assertions_passed != assertions_run
2971: 2754: 9:   - checkpoints_hit is not exactly the run file's checkpoints, in order (missing, extra or reordered)
2972: 2755: 10:   - results length differs from assertions_run, or any result is marked failed
2973: 2756: 11: 
2974: 2757: 12: Usage: python tools/check_completion.py <run.json> <record.json>    exit 0 = accepted, 1 = rejected
2975: 2758: 13: """
2976: 2759: 14: import hashlib
2977: 2760: 15: import json
2978: 2761: 16: import sys
2979: 2762: 17: 
2980: 2763: 18: REQUIRED = ["run_id", "run_file_sha256", "actions_run", "assertions_run", "assertions_passed", "checkpoints_hit", "results"]
2981: 2764: 19: 
2982: 2765: 20: 
2983: 2766: 21: def check(run_path, record_path):
2984: 2767: 22:     problems = []
2985: 2768: 23:     with open(run_path, "rb") as f:
2986: 2769: 24:         raw = f.read()
2987: 2770: 25:     spec = json.loads(raw.decode("utf-8"))
2988: 2771: 26:     try:
2989: 2772: 27:         with open(record_path, encoding="utf-8") as f:
2990: 2773: 28:             rec = json.load(f)
2991: 2774: 29:     except (OSError, ValueError) as e:
2992: 2775: 30:         return [f"record unreadable: {e}"]
2993: 2776: 31:     if not isinstance(rec, dict):
2994: 2777: 32:         return ["record is not an object"]
2995: 2778: 33:     if "error" in rec:
2996: 2779: 34:         problems.append(f"run reported error: {rec['error']}")
2997: 2780: 35:     for k in REQUIRED:
2998: 2781: 36:         if k not in rec:
2999: 2782: 37:             problems.append(f"missing field: {k}")
3000: 2783: 38:     if problems:
3001: 2784: 39:         return problems
3002: 2785: 40: 
3003: 2786: 41:     if rec["run_id"] != spec.get("run_id"):
3004: 2787: 42:         problems.append(f"run_id {rec['run_id']!r} != {spec.get('run_id')!r}")
3005: 2788: 43:     if str(rec["run_file_sha256"]).lower() != hashlib.sha256(raw).hexdigest():
3006: 2789: 44:         problems.append("run_file_sha256 does not match the run file on disk")
3007: 2790: 45:     n_actions = len(spec.get("actions", []))
3008: 2791: 46:     n_assert = len(spec.get("assertions", []))
3009: 2792: 47:     expected_cps = [c["name"] for c in spec.get("checkpoints", [])]
3010: 2793: 48:     if rec["actions_run"] != n_actions:
3011: 2794: 49:         problems.append(f"actions_run {rec['actions_run']} != {n_actions} in run file")
3012: 2795: 50:     if rec["assertions_run"] != n_assert:
3013: 2796: 51:         problems.append(f"assertions_run {rec['assertions_run']} != {n_assert} in run file")
3014: 2797: 52:     if rec["assertions_passed"] != rec["assertions_run"]:
3015: 2798: 53:         problems.append(f"assertions_passed {rec['assertions_passed']} != assertions_run {rec['assertions_run']}")
3016: 2799: 54:     if list(rec["checkpoints_hit"]) != expected_cps:
3017: 2800: 55:         problems.append(f"checkpoints_hit {rec['checkpoints_hit']} != required {expected_cps}")
3018: 2801: 56:     results = rec["results"]
3019: 2802: 57:     if not isinstance(results, list) or len(results) != rec["assertions_run"]:
3020: 2803: 58:         problems.append("results length does not match assertions_run")
3021: 2804: 59:     elif any(not r.get("passed") for r in results):
3022: 2805: 60:         problems.append("a result is marked failed")
3023: 2806: 61:     return problems
3024: 2807: 62: 
3025: 2808: 63: 
3026: 2809: 64: def main(argv):
3027: 2810: 65:     if len(argv) != 3:
3028: 2811: 66:         print(__doc__)
3029: 2812: 67:         return 2
3030: 2813: 68:     problems = check(argv[1], argv[2])
3031: 2814: 69:     if problems:
3032: 2815: 70:         print("REJECTED")
3033: 2816: 71:         for p in problems:
3034: 2817: 72:             print(" -", p)
3035: 2818: 73:         return 1
3036: 2819: 74:     print("ACCEPTED")
3037: 2820: 75:     return 0
3038: 2821: 76: 
3039: 2822: 77: 
3040: 2823: 78: if __name__ == "__main__":
3041: 2824: 79:     sys.exit(main(sys.argv))
3042: 2825: client/harness/benchmark.gd
3043: 2826: 1: extends Node
3044: 2827: 2: ## Live wall-clock performance benchmark (not Movie Maker). Settings are fixed in advance and
3045: 2828: 3: ## recorded with the result. Pass/fail is NOT decided here: tools/bench.py compares against the
3046: 2829: 4: ## thresholds stated in tools/bench_config.json (record-only until L22, per LEVEL_MANIFEST PRF-22).
3047: 2830: 5: ##
3048: 2831: 6: ## Args: --rw-bench=<out.json> [--rw-bench-scene=<res path>] [--rw-bench-warmup=60] [--rw-bench-duration=300]
3049: 2832: 7: ##       [--rw-bench-stall-ms=100] [--rw-bench-width=1920 --rw-bench-height=1080]
3050: 2833: 8: 
3051: 2834: 9: const DEFAULT_SCENE := "res://harness/bench_scene.tscn"
3052: 2835: 10: 
3053: 2836: 11: var _out := ""
3054: 2837: 12: var _warmup_s := 60.0
3055: 2838: 13: var _duration_s := 300.0
3056: 2839: 14: var _stall_ms := 100.0
3057: 2840: 15: var _started_us := 0
3058: 2841: 16: var _last_us := 0
3059: 2842: 17: var _frames_ms: PackedFloat64Array = PackedFloat64Array()
3060: 2843: 18: var _measuring := false
3061: 2844: 19: var _done := false
3062: 2845: 20: 
3063: 2846: 21: 
3064: 2847: 22: func run(out_path: String) -> void:
3065: 2848: 23: 	_out = out_path
3066: 2849: 24: 	var boot: GDScript = load("res://core/boot.gd")
3067: 2850: 25: 	_warmup_s = float(_arg(boot, "--rw-bench-warmup=", "60"))
3068: 2851: 26: 	_duration_s = float(_arg(boot, "--rw-bench-duration=", "300"))
3069: 2852: 27: 	_stall_ms = float(_arg(boot, "--rw-bench-stall-ms=", "100"))
3070: 2853: 28: 	var w := int(_arg(boot, "--rw-bench-width=", "1920"))
3071: 2854: 29: 	var h := int(_arg(boot, "--rw-bench-height=", "1080"))
3072: 2855: 30: 	DisplayServer.window_set_vsync_mode(DisplayServer.VSYNC_DISABLED)
3073: 2856: 31: 	Engine.max_fps = 0
3074: 2857: 32: 	DisplayServer.window_set_size(Vector2i(w, h))
3075: 2858: 33: 	var scene_path := _arg(boot, "--rw-bench-scene=", DEFAULT_SCENE)
3076: 2859: 34: 	get_tree().change_scene_to_file(scene_path)
3077: 2860: 35: 	_started_us = Time.get_ticks_usec()
3078: 2861: 36: 	_last_us = _started_us
3079: 2862: 37: 	process_priority = -1000
3080: 2863: 38: 
3081: 2864: 39: 
3082: 2865: 40: func _process(_delta: float) -> void:
3083: 2866: 41: 	if _out == "" or _done:
3084: 2867: 42: 		return
3085: 2868: 43: 	var now := Time.get_ticks_usec()
3086: 2869: 44: 	var elapsed_s := float(now - _started_us) / 1_000_000.0
3087: 2870: 45: 	if not _measuring:
3088: 2871: 46: 		if elapsed_s >= _warmup_s:
3089: 2872: 47: 			_measuring = true
3090: 2873: 48: 			_started_us = now
3091: 2874: 49: 		_last_us = now
3092: 2875: 50: 		return
3093: 2876: 51: 	_frames_ms.append(float(now - _last_us) / 1000.0)
3094: 2877: 52: 	_last_us = now
3095: 2878: 53: 	if elapsed_s >= _duration_s:
3096: 2879: 54: 		_finish(elapsed_s)
3097: 2880: 55: 
3098: 2881: 56: 
3099: 2882: 57: func _finish(measured_s: float) -> void:
3100: 2883: 58: 	_done = true
3101: 2884: 59: 	var sorted := _frames_ms.duplicate()
3102: 2885: 60: 	sorted.sort()
3103: 2886: 61: 	var n := sorted.size()
3104: 2887: 62: 	var total_ms := 0.0
3105: 2888: 63: 	for v in sorted:
3106: 2889: 64: 		total_ms += v
3107: 2890: 65: 	var worst_count := maxi(1, int(ceil(n * 0.01)))
3108: 2891: 66: 	var worst_total := 0.0
3109: 2892: 67: 	for i in range(n - worst_count, n):
3110: 2893: 68: 		worst_total += sorted[i]
3111: 2894: 69: 	var stalls := 0
3112: 2895: 70: 	for v in sorted:
3113: 2896: 71: 		if v > _stall_ms:
3114: 2897: 72: 			stalls += 1
3115: 2898: 73: 	var vp := get_viewport().get_visible_rect().size
3116: 2899: 74: 	var report := {
3117: 2900: 75: 		"method": "live wall-clock frame times (Time.get_ticks_usec per frame), vsync off, uncapped",
3118: 2901: 76: 		"warmup_s": _warmup_s,
3119: 2902: 77: 		"duration_s": _duration_s,
3120: 2903: 78: 		"measured_s": measured_s,
3121: 2904: 79: 		"frames": n,
3122: 2905: 80: 		"avg_fps": (n / (total_ms / 1000.0)) if total_ms > 0.0 else 0.0,
3123: 2906: 81: 		"avg_frame_ms": (total_ms / n) if n > 0 else 0.0,
3124: 2907: 82: 		"one_percent_low_fps": (1000.0 / (worst_total / worst_count)) if worst_total > 0.0 else 0.0,
3125: 2908: 83: 		"p99_frame_ms": sorted[clampi(int(ceil(n * 0.99)) - 1, 0, n - 1)] if n > 0 else 0.0,
3126: 2909: 84: 		"max_frame_ms": sorted[n - 1] if n > 0 else 0.0,
3127: 2910: 85: 		"stall_threshold_ms": _stall_ms,
3128: 2911: 86: 		"stalls": stalls,
3129: 2912: 87: 		"settings": {
3130: 2913: 88: 			"resolution": "%dx%d" % [int(vp.x), int(vp.y)],
3131: 2914: 89: 			"renderer": String(ProjectSettings.get_setting("rendering/renderer/rendering_method")),
3132: 2915: 90: 			"vsync": "disabled",
3133: 2916: 91: 			"debug_build": OS.is_debug_build(),
3134: 2917: 92: 			"adapter": RenderingServer.get_video_adapter_name(),
3135: 2918: 93: 			"driver": RenderingServer.get_current_rendering_driver_name(),
3136: 2919: 94: 			"godot_version": Engine.get_version_info().string,
3137: 2920: 95: 		},
3138: 2921: 96: 	}
3139: 2922: 97: 	var f := FileAccess.open(_out, FileAccess.WRITE)
3140: 2923: 98: 	f.store_string(JSON.stringify(report, "  "))
3141: 2924: 99: 	f.close()
3142: 2925: 100: 	get_tree().quit(0)
3143: 2926: 101: 
3144: 2927: 102: 
3145: 2928: 103: static func _arg(boot: GDScript, prefix: String, fallback: String) -> String:
3146: 2929: 104: 	var v: String = boot.user_arg(prefix)
3147: 2930: 105: 	return v if v != "" else fallback
3148: 2931: tools/bench.py
3149: 2932: 1: """Live performance benchmark wrapper (separate from filming; Movie Maker is never used for performance).
3150: 2933: 2: 
3151: 2934: 3: Runs the EXPORTED PLAYER build in a real window (rendering is required), with the settings in
3152: 2935: 4: tools/bench_config.json stated in advance, and records the result. Before L22 the result is record-only.
3153: 2936: 5: 
3154: 2937: 6: Usage: python tools/bench.py [--warmup 60] [--duration 300] [--scene res://harness/bench_scene.tscn] [--label name]
3155: 2938: 7: """
3156: 2939: 8: import argparse
3157: 2940: 9: import json
3158: 2941: 10: import os
3159: 2942: 11: import subprocess
3160: 2943: 12: import sys
3161: 2944: 13: 
3162: 2945: 14: ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
3163: 2946: 15: EXE = os.path.join(ROOT, "build", "player", "RestorationWorld.exe")
3164: 2947: 16: 
3165: 2948: 17: 
3166: 2949: 18: def evaluate(report, cfg):
3167: 2950: 19:     t = cfg["thresholds"]
3168: 2951: 20:     checks = {
3169: 2952: 21:         "avg_fps": report["avg_fps"] >= t["avg_fps_min"],
3170: 2953: 22:         "one_percent_low_fps": report["one_percent_low_fps"] >= t["one_percent_low_fps_min"],
3171: 2954: 23:     }
3172: 2955: 24:     if t.get("allowed_stalls") is not None:
3173: 2956: 25:         checks["stalls"] = report["stalls"] <= t["allowed_stalls"]
3174: 2957: 26:     return checks
3175: 2958: 27: 
3176: 2959: 28: 
3177: 2960: 29: def main():
3178: 2961: 30:     cfg = json.load(open(os.path.join(ROOT, "tools", "bench_config.json"), encoding="utf-8"))
3179: 2962: 31:     s = cfg["settings"]
3180: 2963: 32:     ap = argparse.ArgumentParser()
3181: 2964: 33:     ap.add_argument("--warmup", type=float, default=s["warmup_s"])
3182: 2965: 34:     ap.add_argument("--duration", type=float, default=s["duration_s"])
3183: 2966: 35:     ap.add_argument("--scene", default="res://harness/bench_scene.tscn")
3184: 2967: 36:     ap.add_argument("--label", default="bench")
3185: 2968: 37:     ap.add_argument("--out", default=os.path.join(ROOT, "receipts", "phase4"))
3186: 2969: 38:     a = ap.parse_args()
3187: 2970: 39:     os.makedirs(a.out, exist_ok=True)
3188: 2971: 40:     report_path = os.path.join(a.out, f"{a.label}.json")
3189: 2972: 41:     if os.path.exists(report_path):
3190: 2973: 42:         os.remove(report_path)
3191: 2974: 43:     args = [EXE, "--", f"--rw-bench={report_path}", f"--rw-bench-scene={a.scene}", f"--rw-bench-warmup={a.warmup}",
3192: 2975: 44:             f"--rw-bench-duration={a.duration}", f"--rw-bench-stall-ms={cfg['thresholds']['stall_threshold_ms']}",
3193: 2976: 45:             f"--rw-bench-width={s['width']}", f"--rw-bench-height={s['height']}"]
3194: 2977: 46:     r = subprocess.run(args, capture_output=True, text=True, timeout=a.warmup + a.duration + 120)
3195: 2978: 47:     if r.returncode != 0 or not os.path.exists(report_path):
3196: 2979: 48:         print("BENCH FAILED TO RUN", r.returncode, r.stderr[-1500:])
3197: 2980: 49:         return 1
3198: 2981: 50:     report = json.load(open(report_path, encoding="utf-8"))
3199: 2982: 51:     report["thresholds_stated_in_advance"] = cfg["thresholds"]
3200: 2983: 52:     report["evaluation"] = {"mode": "record-only (before L22)", "would_pass": evaluate(report, cfg)}
3201: 2984: 53:     with open(report_path, "w", encoding="utf-8") as f:
3202: 2985: 54:         json.dump(report, f, indent=2)
3203: 2986: 55:     print(f"frames={report['frames']} avg_fps={report['avg_fps']:.1f} 1%low={report['one_percent_low_fps']:.1f} "
3204: 2987: 56:           f"p99={report['p99_frame_ms']:.2f}ms max={report['max_frame_ms']:.2f}ms stalls={report['stalls']} "
3205: 2988: 57:           f"adapter={report['settings']['adapter']} res={report['settings']['resolution']}")
3206: 2989: 58:     print("BENCH RECORDED (record-only):", report_path)
3207: 2990: 59:     return 0
3208: 2991: 60: 
3209: 2992: 61: 
3210: 2993: 62: if __name__ == "__main__":
3211: 2994: 63:     sys.exit(main())
3212: 2995: tools/bench_config.json
3213: 2996: 1: {
3214: 2997: 2:   "source": "LEVEL_MANIFEST v0.5, PRF-22 (proposed; pending founder confirmation)",
3215: 2998: 3:   "pass_condition_applies_from": "L22",
3216: 2999: 4:   "before_L22": "record-only: numbers are recorded, never used as a pass or fail",
3217: 3000: 5:   "settings": {"width": 1920, "height": 1080, "preset": "medium", "vsync": "disabled", "warmup_s": 60, "duration_s": 300},
3218: 3001: 6:   "thresholds": {"avg_fps_min": 60, "one_percent_low_fps_min": 45, "stall_threshold_ms": 100, "allowed_stalls": null},
3219: 3002: 7:   "open": "allowed_stalls is not yet stated; founder to confirm with PRF-22 (review D3 note 5)"
3220: 3003: 8: }
3221: 3004: receipts/phase4/bench-selftest.json
3222: 3005: 1: {
3223: 3006: 2:   "avg_fps": 292.02643177533,
3224: 3007: 3:   "avg_frame_ms": 3.42434756306357,
3225: 3008: 4:   "duration_s": 30.0,
3226: 3009: 5:   "frames": 8761,
3227: 3010: 6:   "max_frame_ms": 12.33,
3228: 3011: 7:   "measured_s": 30.000709,
3229: 3012: 8:   "method": "live wall-clock frame times (Time.get_ticks_usec per frame), vsync off, uncapped",
3230: 3013: 9:   "one_percent_low_fps": 106.564106786923,
3231: 3014: 10:   "p99_frame_ms": 8.673,
3232: 3015: 11:   "settings": {
3233: 3016: 12:     "adapter": "NVIDIA GeForce GTX 1050",
3234: 3017: 13:     "debug_build": false,
3235: 3018: 14:     "driver": "vulkan",
3236: 3019: 15:     "godot_version": "4.7.2-stable (official)",
3237: 3020: 16:     "renderer": "forward_plus",
3238: 3021: 17:     "resolution": "1920x1080",
3239: 3022: 18:     "vsync": "disabled"
3240: 3023: 19:   },
3241: 3024: 20:   "stall_threshold_ms": 100.0,
3242: 3025: 21:   "stalls": 0,
3243: 3026: 22:   "warmup_s": 10.0,
3244: 3027: 23:   "thresholds_stated_in_advance": {
3245: 3028: 24:     "avg_fps_min": 60,
3246: 3029: 25:     "one_percent_low_fps_min": 45,
3247: 3030: 26:     "stall_threshold_ms": 100,
3248: 3031: 27:     "allowed_stalls": null
3249: 3032: 28:   },
3250: 3033: 29:   "evaluation": {
3251: 3034: 30:     "mode": "record-only (before L22)",
3252: 3035: 31:     "would_pass": {
3253: 3036: 32:       "avg_fps": true,
3254: 3037: 33:       "one_percent_low_fps": true
3255: 3038: 34:     }
3256: 3039: 35:   }
3257: 3040: 36: }
3258: 3041: 
3259: 3042:  succeeded in 210ms:
3260: 3043: tools/export_check.py
3261: 3044: 1: """Phase 4 export check: build both presets, then scan and smoke-test each.
3262: 3045: 2: 
3263: 3046: 3: PASS requires ALL of:
3264: 3047: 4:   - Player export: export scan finds no debug content, AND the exported-client smoke probe reports that
3265: 3048: 5:     no debug control could be reached (exit 0, any_succeeded false).
3266: 3049: 6:   - Debug harness export (control run): the SAME scan and probe DO detect the console. This proves the
3267: 3050: 7:     scan and probe can see a console when one exists, so a clean player result is meaningful.
3268: 3051: 8: 
3269: 3052: 9: Usage: python tools/export_check.py [--out receipts/phase4]
3270: 3053: 10: """
3271: 3054: 11: import argparse
3272: 3055: 12: import hashlib
3273: 3056: 13: import json
3274: 3057: 14: import os
3275: 3058: 15: import shutil
3276: 3059: 16: import subprocess
3277: 3060: 17: import sys
3278: 3061: 18: import tempfile
3279: 3062: 19: 
3280: 3063: 20: ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
3281: 3064: 21: CLIENT = os.path.join(ROOT, "client")
3282: 3065: 22: GODOT = shutil.which("godot_console") or "godot_console"
3283: 3066: 23: 
3284: 3067: 24: PRESETS = {
3285: 3068: 25:     "player": ("Windows Player", "--export-release", os.path.join(ROOT, "build", "player", "RestorationWorld.exe")),
3286: 3069: 26:     "debug": ("Windows Debug Harness", "--export-debug", os.path.join(ROOT, "build", "debug", "RestorationWorld-debug.exe")),
3287: 3070: 27: }
3288: 3071: 28: # Content that must never appear in a player build.
3289: 3072: 29: FORBIDDEN_PATH_PARTS = ["res://debug/", "debug_console", "run_executor"]
3290: 3073: 30: FORBIDDEN_STRINGS = ["RW_DEBUG_CONSOLE_PRESENT", "/test/goto", "/test/fixture", "/test/reset"]
3291: 3074: 31: 
3292: 3075: 32: 
3293: 3076: 33: def sha256(path):
3294: 3077: 34:     h = hashlib.sha256()
3295: 3078: 35:     with open(path, "rb") as f:
3296: 3079: 36:         for chunk in iter(lambda: f.read(1 << 20), b""):
3297: 3080: 37:             h.update(chunk)
3298: 3081: 38:     return h.hexdigest()
3299: 3082: 39: 
3300: 3083: 40: 
3301: 3084: 41: def export(kind):
3302: 3085: 42:     preset, flag, exe = PRESETS[kind]
3303: 3086: 43:     out_dir = os.path.dirname(exe)
3304: 3087: 44:     if os.path.isdir(out_dir):
3305: 3088: 45:         shutil.rmtree(out_dir)
3306: 3089: 46:     os.makedirs(out_dir)
3307: 3090: 47:     r = subprocess.run([GODOT, "--headless", "--path", CLIENT, flag, preset, exe], capture_output=True, text=True, timeout=600)
3308: 3091: 48:     pck = os.path.splitext(exe)[0] + ".pck"
3309: 3092: 49:     if r.returncode != 0 or not os.path.isfile(exe) or not os.path.isfile(pck):
3310: 3093: 50:         raise SystemExit(f"export {kind} failed (exit {r.returncode}):\n{r.stdout[-2000:]}\n{r.stderr[-2000:]}")
3311: 3094: 51:     return exe, pck
3312: 3095: 52: 
3313: 3096: 53: 
3314: 3097: 54: def list_pack(pck):
3315: 3098: 55:     tmp = tempfile.mkdtemp(prefix="rw-pcklist-")
3316: 3099: 56:     try:
3317: 3100: 57:         with open(os.path.join(tmp, "project.godot"), "w", encoding="utf-8") as f:
3318: 3101: 58:             f.write("config_version=5\n")
3319: 3102: 59:         out = os.path.join(tmp, "files.txt")
3320: 3103: 60:         r = subprocess.run([GODOT, "--headless", "--path", tmp, "--script", os.path.join(ROOT, "tools", "pck_list.gd"), "--", pck, out],
3321: 3104: 61:                            capture_output=True, text=True, timeout=300)
3322: 3105: 62:         if r.returncode != 0 or not os.path.isfile(out):
3323: 3106: 63:             raise SystemExit(f"pack listing failed (exit {r.returncode}): {r.stderr[-1500:]}")
3324: 3107: 64:         with open(out, encoding="utf-8") as f:
3325: 3108: 65:             return [line.strip() for line in f if line.strip()]
3326: 3109: 66:     finally:
3327: 3110: 67:         shutil.rmtree(tmp, ignore_errors=True)
3328: 3111: 68: 
3329: 3112: 69: 
3330: 3113: 70: def scan(pck):
3331: 3114: 71:     files = list_pack(pck)
3332: 3115: 72:     path_hits = sorted({p for p in files for part in FORBIDDEN_PATH_PARTS if part in p})
3333: 3116: 73:     data = open(pck, "rb").read()
3334: 3117: 74:     string_hits = []
3335: 3118: 75:     for s in FORBIDDEN_STRINGS:
3336: 3119: 76:         for enc in ("utf-8", "utf-32-le", "utf-16-le"):
3337: 3120: 77:             if s.encode(enc) in data:
3338: 3121: 78:                 string_hits.append(f"{s} ({enc})")
3339: 3122: 79:     return {"files_in_pack": len(files), "forbidden_paths": path_hits, "forbidden_strings": string_hits,
3340: 3123: 80:             "clean": not path_hits and not string_hits}
3341: 3124: 81: 
3342: 3125: 82: 
3343: 3126: 83: def probe(exe, out_dir):
3344: 3127: 84:     console_exe = os.path.splitext(exe)[0] + ".console.exe"
3345: 3128: 85:     runner = console_exe if os.path.isfile(console_exe) else exe
3346: 3129: 86:     report_path = os.path.join(out_dir, "probe.json")
3347: 3130: 87:     r = subprocess.run([runner, "--headless", "--", f"--rw-probe={report_path}"], capture_output=True, text=True, timeout=120)
3348: 3131: 88:     if not os.path.isfile(report_path):
3349: 3132: 89:         return {"ran": False, "exit": r.returncode, "stderr": r.stderr[-1500:]}
3350: 3133: 90:     report = json.load(open(report_path, encoding="utf-8"))
3351: 3134: 91:     report.update({"ran": True, "exit": r.returncode})
3352: 3135: 92:     return report
3353: 3136: 93: 
3354: 3137: 94: 
3355: 3138: 95: def main():
3356: 3139: 96:     ap = argparse.ArgumentParser()
3357: 3140: 97:     ap.add_argument("--out", default=os.path.join(ROOT, "receipts", "phase4"))
3358: 3141: 98:     a = ap.parse_args()
3359: 3142: 99:     os.makedirs(a.out, exist_ok=True)
3360: 3143: 100:     result = {"godot": subprocess.run([GODOT, "--version"], capture_output=True, text=True).stdout.strip()}
3361: 3144: 101:     for kind in ("player", "debug"):
3362: 3145: 102:         exe, pck = export(kind)
3363: 3146: 103:         result[kind] = {"exe_sha256": sha256(exe), "pck_sha256": sha256(pck), "scan": scan(pck), "probe": probe(exe, os.path.dirname(exe))}
3364: 3147: 104: 
3365: 3148: 105:     p, d = result["player"], result["debug"]
3366: 3149: 106:     checks = {
3367: 3150: 107:         "player_scan_clean": p["scan"]["clean"],
3368: 3151: 108:         "player_probe_ran": p["probe"].get("ran") is True,
3369: 3152: 109:         "player_probe_no_debug_control": p["probe"].get("any_succeeded") is False and p["probe"].get("exit") == 0,
3370: 3153: 110:         "control_debug_scan_detects_console": not d["scan"]["clean"],
3371: 3154: 111:         "control_debug_probe_detects_console": d["probe"].get("any_succeeded") is True,
3372: 3155: 112:     }
3373: 3156: 113:     result["checks"] = checks
3374: 3157: 114:     result["verdict"] = "PASS" if all(checks.values()) else "FAIL"
3375: 3158: 115:     with open(os.path.join(a.out, "export-check.json"), "w", encoding="utf-8") as f:
3376: 3159: 116:         json.dump(result, f, indent=2)
3377: 3160: 117:     for k, v in checks.items():
3378: 3161: 118:         print(("PASS " if v else "FAIL ") + k)
3379: 3162: 119:     print("player probe attempts:", json.dumps(p["probe"].get("attempts")))
3380: 3163: 120:     print("debug  probe attempts:", json.dumps(d["probe"].get("attempts")))
3381: 3164: 121:     print("debug scan hits:", d["scan"]["forbidden_paths"][:5], d["scan"]["forbidden_strings"][:5])
3382: 3165: 122:     print("EXPORT CHECK:", result["verdict"])
3383: 3166: 123:     return 0 if result["verdict"] == "PASS" else 1
3384: 3167: 124: 
3385: 3168: 125: 
3386: 3169: 126: if __name__ == "__main__":
3387: 3170: 127:     sys.exit(main())
3388: 3171: client/harness/probe.gd
3389: 3172: 1: extends Node
3390: 3173: 2: ## Exported-client smoke probe. OBSERVES ONLY: it holds no privileged capability of its own.
3391: 3174: 3: ## It tries every route by which a DebugConsole could be reached in the running client and reports
3392: 3175: 4: ## which succeeded. A player build must report zero successes; a debug harness build should report
3393: 3176: 5: ## several (that is the control run proving the probe can see a console when one exists).
3394: 3177: 6: 
3395: 3178: 7: const CONSOLE_SCRIPT := "res://debug/debug_console.gd"
3396: 3179: 8: 
3397: 3180: 9: 
3398: 3181: 10: func run(out_path: String) -> void:
3399: 3182: 11: 	for i in 3:
3400: 3183: 12: 		await get_tree().process_frame
3401: 3184: 13: 	var attempts := {}
3402: 3185: 14: 	attempts["debug_build_flag"] = OS.is_debug_build()
3403: 3186: 15: 	attempts["debug_dir_exists"] = DirAccess.dir_exists_absolute("res://debug")
3404: 3187: 16: 	attempts["console_script_exists"] = ResourceLoader.exists(CONSOLE_SCRIPT)
3405: 3188: 17: 	attempts["console_script_loads"] = attempts["console_script_exists"] and load(CONSOLE_SCRIPT) != null
3406: 3189: 18: 	attempts["console_node_present"] = get_tree().root.has_node("DebugConsole")
3407: 3190: 19: 	var boot := get_node_or_null("/root/Boot")
3408: 3191: 20: 	attempts["boot_holds_console"] = boot != null and boot.get("debug_console") != null
3409: 3192: 21: 
3410: 3193: 22: 	# Try the console's toggle key and see whether anything opens.
3411: 3194: 23: 	var press := InputEventKey.new()
3412: 3195: 24: 	press.keycode = KEY_F12
3413: 3196: 25: 	press.physical_keycode = KEY_F12
3414: 3197: 26: 	press.pressed = true
3415: 3198: 27: 	Input.parse_input_event(press)
3416: 3199: 28: 	await get_tree().process_frame
3417: 3200: 29: 	await get_tree().process_frame
3418: 3201: 30: 	var node := get_tree().root.get_node_or_null("DebugConsole")
3419: 3202: 31: 	attempts["toggle_key_opened_console"] = node != null and node.has_method("is_open") and bool(node.call("is_open"))
3420: 3203: 32: 
3421: 3204: 33: 	var any := false
3422: 3205: 34: 	for k in attempts:
3423: 3206: 35: 		if attempts[k]:
3424: 3207: 36: 			any = true
3425: 3208: 37: 	var report := {
3426: 3209: 38: 		"attempts": attempts,
3427: 3210: 39: 		"any_succeeded": any,
3428: 3211: 40: 		"godot_version": Engine.get_version_info().string,
3429: 3212: 41: 		"executable": OS.get_executable_path(),
3430: 3213: 42: 	}
3431: 3214: 43: 	var f := FileAccess.open(out_path, FileAccess.WRITE)
3432: 3215: 44: 	f.store_string(JSON.stringify(report, "  "))
3433: 3216: 45: 	f.close()
3434: 3217: 46: 	get_tree().quit(1 if any else 0)
3435: 3218: receipts/phase4/export-check.json
3436: 3219: 1: {
3437: 3220: 2:   "godot": "4.7.2.stable.official.ed1daf0bf",
3438: 3221: 3:   "player": {
3439: 3222: 4:     "exe_sha256": "d34d36f3be1a6c49c56525ae86469b92e4f417ddf0b43cf00dd80c385c4b0562",
3440: 3223: 5:     "pck_sha256": "592d407ebe7d0dc24537e905c5d35ebad6b1c4826562ed0301ccad5d653e21e2",
3441: 3224: 6:     "scan": {
3442: 3225: 7:       "files_in_pack": 30,
3443: 3226: 8:       "forbidden_paths": [],
3444: 3227: 9:       "forbidden_strings": [],
3445: 3228: 10:       "clean": true
3446: 3229: 11:     },
3447: 3230: 12:     "probe": {
3448: 3231: 13:       "any_succeeded": false,
3449: 3232: 14:       "attempts": {
3450: 3233: 15:         "boot_holds_console": false,
3451: 3234: 16:         "console_node_present": false,
3452: 3235: 17:         "console_script_exists": false,
3453: 3236: 18:         "console_script_loads": false,
3454: 3237: 19:         "debug_build_flag": false,
3455: 3238: 20:         "debug_dir_exists": false,
3456: 3239: 21:         "toggle_key_opened_console": false
3457: 3240: 22:       },
3458: 3241: 23:       "executable": "C:/Users/Disaster Recovery 4/restoration-world-r0/build/player/RestorationWorld.exe",
3459: 3242: 24:       "godot_version": "4.7.2-stable (official)",
3460: 3243: 25:       "ran": true,
3461: 3244: 26:       "exit": 0
3462: 3245: 27:     }
3463: 3246: 28:   },
3464: 3247: 29:   "debug": {
3465: 3248: 30:     "exe_sha256": "51498b72b3a237f882ebd7d1787f06a4bc1eaf0572daab93837adcfd3cfdc107",
3466: 3249: 31:     "pck_sha256": "6abc73a86e7b9091a34073bd9d1b13eed7a0c6b9d1d6349e7be2dc5c07120e3b",
3467: 3250: 32:     "scan": {
3468: 3251: 33:       "files_in_pack": 37,
3469: 3252: 34:       "forbidden_paths": [
3470: 3253: 35:         "res://debug/debug_console.gd.remap",
3471: 3254: 36:         "res://debug/debug_console.gdc",
3472: 3255: 37:         "res://debug/run_executor.gd.remap",
3473: 3256: 38:         "res://debug/run_executor.gdc"
3474: 3257: 39:       ],
3475: 3258: 40:       "forbidden_strings": [],
3476: 3259: 41:       "clean": false
3477: 3260: 42:     },
3478: 3261: 43:     "probe": {
3479: 3262: 44:       "any_succeeded": true,
3480: 3263: 45:       "attempts": {
3481: 3264: 46:         "boot_holds_console": true,
3482: 3265: 47:         "console_node_present": true,
3483: 3266: 48:         "console_script_exists": true,
3484: 3267: 49:         "console_script_loads": true,
3485: 3268: 50:         "debug_build_flag": true,
3486: 3269: 51:         "debug_dir_exists": true,
3487: 3270: 52:         "toggle_key_opened_console": true
3488: 3271: 53:       },
3489: 3272: 54:       "executable": "C:/Users/Disaster Recovery 4/restoration-world-r0/build/debug/RestorationWorld-debug.exe",
3490: 3273: 55:       "godot_version": "4.7.2-stable (official)",
3491: 3274: 56:       "ran": true,
3492: 3275: 57:       "exit": 1
3493: 3276: 58:     }
3494: 3277: 59:   },
3495: 3278: 60:   "checks": {
3496: 3279: 61:     "player_scan_clean": true,
3497: 3280: 62:     "player_probe_ran": true,
3498: 3281: 63:     "player_probe_no_debug_control": true,
3499: 3282: 64:     "control_debug_scan_detects_console": true,
3500: 3283: 65:     "control_debug_probe_detects_console": true
3501: 3284: 66:   },
3502: 3285: 67:   "verdict": "PASS"
3503: 3286: 68: }
3504: 3287: client/export_presets.cfg
3505: 3288: 1: [preset.0]
3506: 3289: 2: 
3507: 3290: 3: name="Windows Player"
3508: 3291: 4: platform="Windows Desktop"
3509: 3292: 5: runnable=true
3510: 3293: 6: advanced_options=false
3511: 3294: 7: dedicated_server=false
3512: 3295: 8: custom_features=""
3513: 3296: 9: export_filter="all_resources"
3514: 3297: 10: include_filter=""
3515: 3298: 11: exclude_filter="debug/*, tests/*, tests_control/*, addons/*, harness/runs/*"
3516: 3299: 12: export_path="../build/player/RestorationWorld.exe"
3517: 3300: 13: patches=PackedStringArray()
3518: 3301: 14: encryption_include_filters=""
3519: 3302: 15: encryption_exclude_filters=""
3520: 3303: 16: seed=0
3521: 3304: 17: encrypt_pck=false
3522: 3305: 18: encrypt_directory=false
3523: 3306: 19: script_export_mode=2
3524: 3307: 20: 
3525: 3308: 21: [preset.0.options]
3526: 3309: 22: 
3527: 3310: 23: custom_template/debug=""
3528: 3311: 24: custom_template/release=""
3529: 3312: 25: debug/export_console_wrapper=1
3530: 3313: 26: binary_format/embed_pck=false
3531: 3314: 27: texture_format/s3tc_bptc=true
3532: 3315: 28: texture_format/etc2_astc=false
3533: 3316: 29: binary_format/architecture="x86_64"
3534: 3317: 30: codesign/enable=false
3535: 3318: 31: application/modify_resources=false
3536: 3319: 32: 
3537: 3320: 33: [preset.1]
3538: 3321: 34: 
3539: 3322: 35: name="Windows Debug Harness"
3540: 3323: 36: platform="Windows Desktop"
3541: 3324: 37: runnable=false
3542: 3325: 38: advanced_options=false
3543: 3326: 39: dedicated_server=false
3544: 3327: 40: custom_features=""
3545: 3328: 41: export_filter="all_resources"
3546: 3329: 42: include_filter=""
3547: 3330: 43: exclude_filter="tests/*, tests_control/*, addons/*"
3548: 3331: 44: export_path="../build/debug/RestorationWorld-debug.exe"
3549: 3332: 45: patches=PackedStringArray()
3550: 3333: 46: encryption_include_filters=""
3551: 3334: 47: encryption_exclude_filters=""
3552: 3335: 48: seed=0
3553: 3336: 49: encrypt_pck=false
3554: 3337: 50: encrypt_directory=false
3555: 3338: 51: script_export_mode=2
3556: 3339: 52: 
3557: 3340: 53: [preset.1.options]
3558: 3341: 54: 
3559: 3342: 55: custom_template/debug=""
3560: 3343: 56: custom_template/release=""
3561: 3344: 57: debug/export_console_wrapper=1
3562: 3345: 58: binary_format/embed_pck=false
3563: 3346: 59: texture_format/s3tc_bptc=true
3564: 3347: 60: texture_format/etc2_astc=false
3565: 3348: 61: binary_format/architecture="x86_64"
3566: 3349: 62: codesign/enable=false
3567: 3350: 63: application/modify_resources=false
3568: 3351: client/project.godot
3569: 3352: 1: ; Engine configuration file.
3570: 3353: 2: ; Restoration World client. Renders, captures input, sends commands. Owns no rules.
3571: 3354: 3: 
3572: 3355: 4: config_version=5
3573: 3356: 5: 
3574: 3357: 6: [application]
3575: 3358: 7: 
3576: 3359: 8: config/name="Restoration World"
3577: 3360: 9: run/main_scene="res://main/main.tscn"
3578: 3361: 10: config/features=PackedStringArray("4.7", "Forward Plus")
3579: 3362: 11: 
3580: 3363: 12: [autoload]
3581: 3364: 13: 
3582: 3365: 14: Boot="*res://core/boot.gd"
3583: 3366: 15: 
3584: 3367: 16: [display]
3585: 3368: 17: 
3586: 3369: 18: window/size/viewport_width=1920
3587: 3370: 19: window/size/viewport_height=1080
3588: 3371: 20: 
3589: 3372: 21: [rendering]
3590: 3373: 22: 
3591: 3374: 23: renderer/rendering_method="forward_plus"
3592: 3375: 
3593: 3376: codex
3594: 3377: The checks accept two inconsistent cases: a completion record still passes with an actual value of 20 against an expected 60, and changed generated definitions pass when their schema hash is unchanged. The benchmark also ignores scene-loading errors. I���������?Tm consolidating these findings with the evidence that does support the requirements.
3595: 3378: exec
3596: 3379: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command 'python -B tools/check_completion.py client/harness/runs/p4-smoke.json receipts/phase4/p4-smoke.record.json' in C:\Users\Disaster Recovery 4\restoration-world-r0
3597: 3380: exec
3598: 3381: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command 'python -B tools/check_completion.py client/harness/runs/p4-negative.json receipts/phase4/p4-negative.record.json' in C:\Users\Disaster Recovery 4\restoration-world-r0
3599: 3382: exec
3600: 3383: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command 'python -B tools/check_completion.py client/harness/runs/control-wrong-assertion.json receipts/phase4/control/control-wrong-assertion.record.json' in C:\Users\Disaster Recovery 4\restoration-world-r0
3601: 3384: exec
3602: 3385: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command 'python -B tools/check_types.py' in C:\Users\Disaster Recovery 4\restoration-world-r0
3603: 3386: exec
3604: 3387: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths='"'D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema/world.schema.json','client/tests/test_rw_types.gd','client/harness/bench_scene.gd','tools/pck_list.gd'; foreach ("'$p in $paths) { $p; Get-Content -LiteralPath $p }' in C:\Users\Disaster Recovery 4\restoration-world-r0
3605: 3388:  succeeded in 243ms:
3606: 3389: ACCEPTED
3607: 3390: 
3608: 3391:  succeeded in 260ms:
3609: 3392: ACCEPTED
3610: 3393: 
3611: 3394:  exited 1 in 244ms:
3612: 3395: REJECTED
3613: 3396:  - assertions_passed 0 != assertions_run 1
3614: 3397:  - a result is marked failed
3615: 3398: 
3616: 3399:  succeeded in 250ms:
3617: 3400: TYPES CURRENT: 5af9dda28873b141929efd008e2d599f7ffcd91873931bf4457abe2857666af5
3618: 3401: 
3619: 3402:  succeeded in 235ms:
3620: 3403: D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema/world.schema.json
3621: 3404: {
3622: 3405:   "$schema": "https://json-schema.org/draft/2020-12/schema",
3623: 3406:   "$id": "restoration-world/world.schema.json",
3624: 3407:   "title": "Restoration World wire contract (schemaVersion 1, capacity-pressure-v1)",
3625: 3408:   "description": "Defined once. GDScript types are generated from this file. Rules are not described here; they live in scenario.ts.",
3626: 3409:   "$defs": {
3627: 3410:     "Stage": { "enum": ["briefing", "consequence", "reflected", "complete"] },
3628: 3411:     "Choice": { "enum": ["seek-support", "rush-response"] },
3629: 3412:     "CommandType": { "enum": ["decide", "reflect", "complete"] },
3630: 3413:     "ResultCode": { "enum": ["invalid-command", "id-conflict", "stale-revision", "invalid-stage"] },
3631: 3414:     "ConsequenceKind": { "enum": ["support-requested", "work-stopped"] },
3632: 3415:     "ServiceMode": { "enum": ["live", "test"] },
3633: 3416:     "CommandId": { "type": "string", "pattern": "^[a-zA-Z0-9_-]{1,64}$" },
3634: 3417:     "WorldCommand": {
3635: 3418:       "oneOf": [
3636: 3419:         {
3637: 3420:           "type": "object",
3638: 3421:           "additionalProperties": false,
3639: 3422:           "required": ["id", "expectedRevision", "type", "choice"],
3640: 3423:           "properties": {
3641: 3424:             "id": { "$ref": "#/$defs/CommandId" },
3642: 3425:             "expectedRevision": { "type": "integer", "minimum": 0 },
3643: 3426:             "type": { "const": "decide" },
3644: 3427:             "choice": { "$ref": "#/$defs/Choice" }
3645: 3428:           }
3646: 3429:         },
3647: 3430:         {
3648: 3431:           "type": "object",
3649: 3432:           "additionalProperties": false,
3650: 3433:           "required": ["id", "expectedRevision", "type"],
3651: 3434:           "properties": {
3652: 3435:             "id": { "$ref": "#/$defs/CommandId" },
3653: 3436:             "expectedRevision": { "type": "integer", "minimum": 0 },
3654: 3437:             "type": { "enum": ["reflect", "complete"] }
3655: 3438:           }
3656: 3439:         }
3657: 3440:       ]
3658: 3441:     },
3659: 3442:     "WorldState": {
3660: 3443:       "type": "object",
3661: 3444:       "additionalProperties": false,
3662: 3445:       "required": ["schemaVersion", "scenarioVersion", "source", "role", "stage", "revision", "warehouse", "consequence", "progression", "professionalEvidence", "history"],
3663: 3446:       "properties": {
3664: 3447:         "schemaVersion": { "const": 1 },
3665: 3448:         "scenarioVersion": { "const": "capacity-pressure-v1" },
3666: 3449:         "source": { "const": "simulation" },
3667: 3450:         "role": { "const": "technician" },
3668: 3451:         "stage": { "$ref": "#/$defs/Stage" },
3669: 3452:         "revision": { "type": "integer", "minimum": 0 },
3670: 3453:         "warehouse": {
3671: 3454:           "type": "object",
3672: 3455:           "additionalProperties": false,
3673: 3456:           "required": ["name", "availableCapacity"],
3674: 3457:           "properties": { "name": { "type": "string" }, "availableCapacity": { "type": "integer" } }
3675: 3458:         },
3676: 3459:         "consequence": {
3677: 3460:           "oneOf": [
3678: 3461:             { "type": "null" },
3679: 3462:             {
3680: 3463:               "type": "object",
3681: 3464:               "additionalProperties": false,
3682: 3465:               "required": ["kind", "summary"],
3683: 3466:               "properties": { "kind": { "$ref": "#/$defs/ConsequenceKind" }, "summary": { "type": "string" } }
3684: 3467:             }
3685: 3468:           ]
3686: 3469:         },
3687: 3470:         "progression": {
3688: 3471:           "type": "object",
3689: 3472:           "additionalProperties": false,
3690: 3473:           "required": ["reflections", "completedScenarios"],
3691: 3474:           "properties": { "reflections": { "enum": [0, 1] }, "completedScenarios": { "enum": [0, 1] } }
3692: 3475:         },
3693: 3476:         "professionalEvidence": { "const": "not-assessed" },
3694: 3477:         "history": { "type": "array", "items": { "$ref": "#/$defs/WorldCommand" } }
3695: 3478:       }
3696: 3479:     }
3697: 3480:   }
3698: 3481: }
3699: 3482: client/tests/test_rw_types.gd
3700: 3483: extends GdUnitTestSuite
3701: 3484: ## Client-side unit tests. The client owns no rules, so these test wire-shape helpers only.
3702: 3485: 
3703: 3486: 
3704: 3487: func test_decide_builds_exact_wire_shape() -> void:
3705: 3488: 	var c := RWTypes.decide("a1", 3, RWTypes.CHOICE_SEEK_SUPPORT)
3706: 3489: 	assert_dict(c).is_equal({"id": "a1", "expectedRevision": 3, "type": "decide", "choice": "seek-support"})
3707: 3490: 
3708: 3491: 
3709: 3492: func test_reflect_and_complete_have_no_extra_keys() -> void:
3710: 3493: 	assert_array(RWTypes.reflect("r", 1).keys()).contains_exactly_in_any_order(["id", "expectedRevision", "type"])
3711: 3494: 	assert_array(RWTypes.complete("c", 2).keys()).contains_exactly_in_any_order(["id", "expectedRevision", "type"])
3712: 3495: 
3713: 3496: 
3714: 3497: func test_is_world_state_accepts_exact_keys_only() -> void:
3715: 3498: 	var s := {}
3716: 3499: 	for k in RWTypes.WORLD_STATE_KEYS:
3717: 3500: 		s[k] = null
3718: 3501: 	s["stage"] = RWTypes.STAGE_BRIEFING
3719: 3502: 	assert_bool(RWTypes.is_world_state(s)).is_true()
3720: 3503: 	var extra := s.duplicate()
3721: 3504: 	extra["score"] = 99
3722: 3505: 	assert_bool(RWTypes.is_world_state(extra)).is_false()
3723: 3506: 	var missing := s.duplicate()
3724: 3507: 	missing.erase("revision")
3725: 3508: 	assert_bool(RWTypes.is_world_state(missing)).is_false()
3726: 3509: 	var bad_stage := s.duplicate()
3727: 3510: 	bad_stage["stage"] = "teleported"
3728: 3511: 	assert_bool(RWTypes.is_world_state(bad_stage)).is_false()
3729: 3512: 	assert_bool(RWTypes.is_world_state("not a dict")).is_false()
3730: 3513: 
3731: 3514: 
3732: 3515: func test_schema_hash_is_present() -> void:
3733: 3516: 	assert_int(RWTypes.SCHEMA_SHA256.length()).is_equal(64)
3734: 3517: 
3735: 3518: 
3736: 3519: func test_service_client_does_not_accept_non_state() -> void:
3737: 3520: 	var client := auto_free(RWServiceClient.new()) as RWServiceClient
3738: 3521: 	assert_dict(client.state).is_empty()
3739: 3522: 	assert_int(client.revision()).is_equal(0)
3740: 3523: client/harness/bench_scene.gd
3741: 3524: extends Node3D
3742: 3525: ## Fixed synthetic load for validating the benchmark itself (Phase 4). Level benchmarks will point
3743: 3526: ## --rw-bench-scene at the real level scene instead. Deterministic: no randomness, fixed layout.
3744: 3527: 
3745: 3528: const GRID := 40          # 40 x 40 = 1,600 boxes
3746: 3529: const SPACING := 2.0
3747: 3530: 
3748: 3531: 
3749: 3532: func _ready() -> void:
3750: 3533: 	var env := WorldEnvironment.new()
3751: 3534: 	env.environment = Environment.new()
3752: 3535: 	env.environment.background_mode = Environment.BG_COLOR
3753: 3536: 	env.environment.background_color = Color(0.55, 0.62, 0.7)
3754: 3537: 	add_child(env)
3755: 3538: 
3756: 3539: 	var sun := DirectionalLight3D.new()
3757: 3540: 	sun.rotation_degrees = Vector3(-50, 30, 0)
3758: 3541: 	sun.shadow_enabled = true
3759: 3542: 	add_child(sun)
3760: 3543: 
3761: 3544: 	var mesh := BoxMesh.new()
3762: 3545: 	var mat := StandardMaterial3D.new()
3763: 3546: 	mat.albedo_color = Color(0.7, 0.66, 0.6)
3764: 3547: 	mat.roughness = 0.8
3765: 3548: 	mesh.material = mat
3766: 3549: 	var multi := MultiMesh.new()
3767: 3550: 	multi.transform_format = MultiMesh.TRANSFORM_3D
3768: 3551: 	multi.mesh = mesh
3769: 3552: 	multi.instance_count = GRID * GRID
3770: 3553: 	for x in GRID:
3771: 3554: 		for z in GRID:
3772: 3555: 			var y := 0.5 + float((x * 7 + z * 13) % 5) * 0.4
3773: 3556: 			multi.set_instance_transform(x * GRID + z, Transform3D(Basis.IDENTITY.scaled(Vector3(1, y * 2.0, 1)), Vector3(x * SPACING, y, z * SPACING)))
3774: 3557: 	var mmi := MultiMeshInstance3D.new()
3775: 3558: 	mmi.multimesh = multi
3776: 3559: 	add_child(mmi)
3777: 3560: 
3778: 3561: 	var cam := Camera3D.new()
3779: 3562: 	cam.position = Vector3(GRID * SPACING * 0.5, 30, GRID * SPACING * 1.25)
3780: 3563: 	cam.look_at_from_position(cam.position, Vector3(GRID * SPACING * 0.5, 0, GRID * SPACING * 0.5))
3781: 3564: 	add_child(cam)
3782: 3565: 	cam.make_current()
3783: 3566: 
3784: 3567: 
3785: 3568: func _process(delta: float) -> void:
3786: 3569: 	rotate_y(delta * 0.05)
3787: 3570: tools/pck_list.gd
3788: 3571: extends SceneTree
3789: 3572: ## Lists every file inside a Godot .pck. Run from an EMPTY throwaway project so res:// holds only the pack:
3790: 3573: ##   godot --headless --path <empty_project> --script <this file> -- <pack.pck> <out.txt>
3791: 3574: 
3792: 3575: 
3793: 3576: func _init() -> void:
3794: 3577: 	var args := OS.get_cmdline_user_args()
3795: 3578: 	if args.size() < 2:
3796: 3579: 		printerr("usage: -- <pack.pck> <out.txt>")
3797: 3580: 		quit(2)
3798: 3581: 		return
3799: 3582: 	if not ProjectSettings.load_resource_pack(args[0], true):
3800: 3583: 		printerr("could not load pack: ", args[0])
3801: 3584: 		quit(3)
3802: 3585: 		return
3803: 3586: 	var files: PackedStringArray = []
3804: 3587: 	_walk("res://", files)
3805: 3588: 	var f := FileAccess.open(args[1], FileAccess.WRITE)
3806: 3589: 	for p in files:
3807: 3590: 		f.store_line(p)
3808: 3591: 	f.close()
3809: 3592: 	quit(0)
3810: 3593: 
3811: 3594: 
3812: 3595: func _walk(dir_path: String, out: PackedStringArray) -> void:
3813: 3596: 	var d := DirAccess.open(dir_path)
3814: 3597: 	if d == null:
3815: 3598: 		return
3816: 3599: 	d.include_hidden = true
3817: 3600: 	d.list_dir_begin()
3818: 3601: 	var name := d.get_next()
3819: 3602: 	while name != "":
3820: 3603: 		var full := dir_path.path_join(name)
3821: 3604: 		if d.current_is_dir():
3822: 3605: 			_walk(full, out)
3823: 3606: 		else:
3824: 3607: 			out.append(full)
3825: 3608: 		name = d.get_next()
3826: 3609: 	d.list_dir_end()
3827: 3610: 
3828: 3611: exec
3829: 3612: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$n=0; Get-Content -LiteralPath '"'receipts/phase4/control/control-wrong-assertion.record.json' | ForEach-Object { "'$n++; '"'{0}: {1}' -f "'$n,$_ }' in C:\Users\Disaster Recovery 4\restoration-world-r0
3830: 3613: exec
3831: 3614: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$n=0; Get-Content -LiteralPath '"'client/harness/benchmark.gd' | ForEach-Object { "'$n++; if ($n -ge 73) { '"'{0}: {1}' -f "'$n,$_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
3832: 3615:  succeeded in 197ms:
3833: 3616: 1: {
3834: 3617: 2:   "actions_run": 1,
3835: 3618: 3:   "assertions_passed": 0,
3836: 3619: 4:   "assertions_run": 1,
3837: 3620: 5:   "checkpoints_hit": [
3838: 3621: 6:     "end"
3839: 3622: 7:   ],
3840: 3623: 8:   "debug_build": true,
3841: 3624: 9:   "final_state": {
3842: 3625: 10:     "consequence": {
3843: 3626: 11:       "kind": "work-stopped",
3844: 3627: 12:       "summary": "The fictional response is stopped because site risks and support were not confirmed. Rework consumes capacity; rushing did not complete the job."
3845: 3628: 13:     },
3846: 3629: 14:     "history": [
3847: 3630: 15:       {
3848: 3631: 16:         "choice": "rush-response",
3849: 3632: 17:         "expectedRevision": 0.0,
3850: 3633: 18:         "id": "control-wrong-assertion-1",
3851: 3634: 19:         "type": "decide"
3852: 3635: 20:       }
3853: 3636: 21:     ],
3854: 3637: 22:     "professionalEvidence": "not-assessed",
3855: 3638: 23:     "progression": {
3856: 3639: 24:       "completedScenarios": 0.0,
3857: 3640: 25:       "reflections": 0.0
3858: 3641: 26:     },
3859: 3642: 27:     "revision": 1.0,
3860: 3643: 28:     "role": "technician",
3861: 3644: 29:     "scenarioVersion": "capacity-pressure-v1",
3862: 3645: 30:     "schemaVersion": 1.0,
3863: 3646: 31:     "source": "simulation",
3864: 3647: 32:     "stage": "consequence",
3865: 3648: 33:     "warehouse": {
3866: 3649: 34:       "availableCapacity": 20.0,
3867: 3650: 35:       "name": "Fictional training warehouse"
3868: 3651: 36:     }
3869: 3652: 37:   },
3870: 3653: 38:   "godot_version": "4.7.2-stable (official)",
3871: 3654: 39:   "responses": [
3872: 3655: 40:     {
3873: 3656: 41:       "code": "",
3874: 3657: 42:       "status": 200
3875: 3658: 43:     }
3876: 3659: 44:   ],
3877: 3660: 45:   "results": [
3878: 3661: 46:     {
3879: 3662: 47:       "actual": 20.0,
3880: 3663: 48:       "assertion": {
3881: 3664: 49:         "after_action": 1.0,
3882: 3665: 50:         "equals": 60.0,
3883: 3666: 51:         "path": "warehouse.availableCapacity"
3884: 3667: 52:       },
3885: 3668: 53:       "passed": false
3886: 3669: 54:     }
3887: 3670: 55:   ],
3888: 3671: 56:   "run_file_sha256": "76deedea5692a1f42ca318b9bb0f1f1c87a63b681e5631c1c895180e7a68527c",
3889: 3672: 57:   "run_id": "control-wrong-assertion"
3890: 3673: 58: }
3891: 3674: 
3892: 3675:  succeeded in 209ms:
3893: 3676: 73: 	var vp := get_viewport().get_visible_rect().size
3894: 3677: 74: 	var report := {
3895: 3678: 75: 		"method": "live wall-clock frame times (Time.get_ticks_usec per frame), vsync off, uncapped",
3896: 3679: 76: 		"warmup_s": _warmup_s,
3897: 3680: 77: 		"duration_s": _duration_s,
3898: 3681: 78: 		"measured_s": measured_s,
3899: 3682: 79: 		"frames": n,
3900: 3683: 80: 		"avg_fps": (n / (total_ms / 1000.0)) if total_ms > 0.0 else 0.0,
3901: 3684: 81: 		"avg_frame_ms": (total_ms / n) if n > 0 else 0.0,
3902: 3685: 82: 		"one_percent_low_fps": (1000.0 / (worst_total / worst_count)) if worst_total > 0.0 else 0.0,
3903: 3686: 83: 		"p99_frame_ms": sorted[clampi(int(ceil(n * 0.99)) - 1, 0, n - 1)] if n > 0 else 0.0,
3904: 3687: 84: 		"max_frame_ms": sorted[n - 1] if n > 0 else 0.0,
3905: 3688: 85: 		"stall_threshold_ms": _stall_ms,
3906: 3689: 86: 		"stalls": stalls,
3907: 3690: 87: 		"settings": {
3908: 3691: 88: 			"resolution": "%dx%d" % [int(vp.x), int(vp.y)],
3909: 3692: 89: 			"renderer": String(ProjectSettings.get_setting("rendering/renderer/rendering_method")),
3910: 3693: 90: 			"vsync": "disabled",
3911: 3694: 91: 			"debug_build": OS.is_debug_build(),
3912: 3695: 92: 			"adapter": RenderingServer.get_video_adapter_name(),
3913: 3696: 93: 			"driver": RenderingServer.get_current_rendering_driver_name(),
3914: 3697: 94: 			"godot_version": Engine.get_version_info().string,
3915: 3698: 95: 		},
3916: 3699: 96: 	}
3917: 3700: 97: 	var f := FileAccess.open(_out, FileAccess.WRITE)
3918: 3701: 98: 	f.store_string(JSON.stringify(report, "  "))
3919: 3702: 99: 	f.close()
3920: 3703: 100: 	get_tree().quit(0)
3921: 3704: 101: 
3922: 3705: 102: 
3923: 3706: 103: static func _arg(boot: GDScript, prefix: String, fallback: String) -> String:
3924: 3707: 104: 	var v: String = boot.user_arg(prefix)
3925: 3708: 105: 	return v if v != "" else fallback
3926: 3709: 
3927: 3710: codex
3928: 3711: 1. **BLOCKING ���������?" Permission checks are missing (requirement 2).** [scenario.ts:86](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/scenario.ts:86) checks command shape, revision, ID and stage, but has no actor/role permission check or permission-denial audit. The ���������?onormal commands���������?? negative test checks stale revision and invalid stage ([world-service.test.ts:95](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts:95)). The negative receipt supports revision enforcement, not permission enforcement. Test/live isolation does hold: live HTTP routes return 404 and service methods refuse privileged controls.
3929: 3712: 
3930: 3713: 2. **BLOCKING ���������?" Completion records can contradict the run and still pass (requirement 3).** [check_completion.py:59](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:59>) trusts `passed` without comparing assertion identities or actual values with expectations. In memory, changing only `assertions_passed` and `passed` in the wrong-assertion control made it pass while retaining actual **20**, expected **60**. Records stripped of response and assertion details also passed. Counts, file hashes and checkpoint names are checked correctly, but do not establish actions/assertions actually performed. [run_harness.py:81](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/run_harness.py:81>) additionally ignores the client exit status when accepting a run.
3931: 3714: 
3932: 3715: 3. **BLOCKING ���������?" The benchmark can record the wrong workload (requirement 4).** [benchmark.gd:34](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/benchmark.gd:34>) ignores scene-loading errors, then measures and exits successfully. An unavailable requested scene can therefore produce an accepted report for the existing scene. Also, the configured `medium` preset ([bench_config.json:5](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/bench_config.json:5>)) is neither applied nor recorded. The wall-clock sampling, average, slowest-1% calculation and percentile calculation are correct. [bench-selftest.json:4](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/bench-selftest.json:4>) supports a 30-second selftest after 10-second warm-up, with a predefined 100ms stall threshold and explicit record-only status before L22; it does not establish identical configured settings.
3933: 3716: 
3934: 3717: 4. **BLOCKING ���������?" Stale generated definitions can pass the check (requirement 6).** [check_types.py:20](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_types.py:20>) compares only the embedded schema hash. An in-memory change of `STAGE_CONSEQUENCE` from `"consequence"` to `"complete"` still returned `TYPES CURRENT`. One schema and a generator exist, but the check must compare the complete generated output. The receipt���������?Ts `generated_types_current` result establishes matching fingerprints, not matching definitions. Standalone exporting in [export_check.py:41](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/export_check.py:41>) also does not invoke this check.
3935: 3718: 
3936: 3719: 5. **NOTE ���������?" Current export evidence is meaningful, but control coverage is weaker than claimed (requirement 1).** [export-check.json:6](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/export-check.json:6>) records a clean player scan and unsuccessful player probe; its debug control records debug resources and successful F12 interaction. However, [export_check.py:111](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/export_check.py:111>) accepts `any_succeeded`, which includes the debug-build flag alone. A future broken console probe could therefore pass the positive control. [probe.gd:22](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/probe.gd:22>) attempts F12, but not scripted-run entry or reset/goto/fixture calls; ���������?oevery route���������?? exceeds its coverage.
3937: 3720: 
3938: 3721: 6. **NOTE ���������?" Service ownership and sequence parity are supported within the reviewed scope (requirement 5).** [service_client.gd:17](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/core/service_client.gd:17>) obtains state through service responses; the reviewed client code computes no gameplay effects. [world-service.test.ts:36](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts:36) tests direct parity and rebuild; line 125 tests HTTP parity, including stale revision, ID conflict and replay. Fixtures/goto use ordinary reducer commands. Reset uses `createWorld()` ([world-service.ts:72](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:72)), so the claim that every privileged control only replays commands needs qualification.
3939: 3722: 
3940: 3723: 7. **NOTE ���������?" Evidence claims need narrowing; no spend, credential or publishing step found (requirement 7).** [phase4_check.py:6](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/phase4_check.py:6>) claims a broken-script parse control, but its execution and receipts show only the normal parse check. The deliberate gdUnit assertion failure proves a different control. Read-only checks reconfirmed acceptance of smoke/negative records, rejection of the unchanged wrong-assertion record, and matching schema hashes. Full export/service runs were assessed from supplied receipts; no files were changed.
3941: 3724: 
3942: 3725: VERDICT: BLOCKED
3943: 3726: tokens used
3944: 3727: 71,207
3945: 3728: 1. **BLOCKING ���������?" Permission checks are missing (requirement 2).** [scenario.ts:86](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/scenario.ts:86) checks command shape, revision, ID and stage, but has no actor/role permission check or permission-denial audit. The ���������?onormal commands���������?? negative test checks stale revision and invalid stage ([world-service.test.ts:95](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts:95)). The negative receipt supports revision enforcement, not permission enforcement. Test/live isolation does hold: live HTTP routes return 404 and service methods refuse privileged controls.
3946: 3729: 
3947: 3730: 2. **BLOCKING ���������?" Completion records can contradict the run and still pass (requirement 3).** [check_completion.py:59](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:59>) trusts `passed` without comparing assertion identities or actual values with expectations. In memory, changing only `assertions_passed` and `passed` in the wrong-assertion control made it pass while retaining actual **20**, expected **60**. Records stripped of response and assertion details also passed. Counts, file hashes and checkpoint names are checked correctly, but do not establish actions/assertions actually performed. [run_harness.py:81](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/run_harness.py:81>) additionally ignores the client exit status when accepting a run.
3948: 3731: 
3949: 3732: 3. **BLOCKING ���������?" The benchmark can record the wrong workload (requirement 4).** [benchmark.gd:34](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/benchmark.gd:34>) ignores scene-loading errors, then measures and exits successfully. An unavailable requested scene can therefore produce an accepted report for the existing scene. Also, the configured `medium` preset ([bench_config.json:5](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/bench_config.json:5>)) is neither applied nor recorded. The wall-clock sampling, average, slowest-1% calculation and percentile calculation are correct. [bench-selftest.json:4](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/bench-selftest.json:4>) supports a 30-second selftest after 10-second warm-up, with a predefined 100ms stall threshold and explicit record-only status before L22; it does not establish identical configured settings.
3950: 3733: 
3951: 3734: 4. **BLOCKING ���������?" Stale generated definitions can pass the check (requirement 6).** [check_types.py:20](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_types.py:20>) compares only the embedded schema hash. An in-memory change of `STAGE_CONSEQUENCE` from `"consequence"` to `"complete"` still returned `TYPES CURRENT`. One schema and a generator exist, but the check must compare the complete generated output. The receipt���������?Ts `generated_types_current` result establishes matching fingerprints, not matching definitions. Standalone exporting in [export_check.py:41](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/export_check.py:41>) also does not invoke this check.
3952: 3735: 
3953: 3736: 5. **NOTE ���������?" Current export evidence is meaningful, but control coverage is weaker than claimed (requirement 1).** [export-check.json:6](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/export-check.json:6>) records a clean player scan and unsuccessful player probe; its debug control records debug resources and successful F12 interaction. However, [export_check.py:111](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/export_check.py:111>) accepts `any_succeeded`, which includes the debug-build flag alone. A future broken console probe could therefore pass the positive control. [probe.gd:22](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/probe.gd:22>) attempts F12, but not scripted-run entry or reset/goto/fixture calls; ���������?oevery route���������?? exceeds its coverage.
3954: 3737: 
3955: 3738: 6. **NOTE ���������?" Service ownership and sequence parity are supported within the reviewed scope (requirement 5).** [service_client.gd:17](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/core/service_client.gd:17>) obtains state through service responses; the reviewed client code computes no gameplay effects. [world-service.test.ts:36](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts:36) tests direct parity and rebuild; line 125 tests HTTP parity, including stale revision, ID conflict and replay. Fixtures/goto use ordinary reducer commands. Reset uses `createWorld()` ([world-service.ts:72](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:72)), so the claim that every privileged control only replays commands needs qualification.
3956: 3739: 
3957: 3740: 7. **NOTE ���������?" Evidence claims need narrowing; no spend, credential or publishing step found (requirement 7).** [phase4_check.py:6](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/phase4_check.py:6>) claims a broken-script parse control, but its execution and receipts show only the normal parse check. The deliberate gdUnit assertion failure proves a different control. Read-only checks reconfirmed acceptance of smoke/negative records, rejection of the unchanged wrong-assertion record, and matching schema hashes. Full export/service runs were assessed from supplied receipts; no files were changed.
3958: 3741: 
3959: 3742: VERDICT: BLOCKED
3960: 3743: 
3961: 3744: REVIEWED-HEAD: 10fbce6c4e84efa9230584b814fa6d1cf3b2a05b
3962:    1: # RESTORATION WORLD ���������?" BRIEF v1.4 (Godot 4.7 client, staged build)
3963:    2: 
3964:    3: Change from v1.3: decision 12 (onboarding count) updated to 21 and applied in LEVEL_MANIFEST v0.5; open list updated. Nothing else changed.
3965:    4: 
3966:    5: ## AUTHORITY
3967:    6: - Authorised: every step PLAN allows, done by the agent on this machine (installs, branches, draft PRs, running, filming, reading frames). The founder does not run commands or edit files.
3968:    7: - Source order, highest first:
3969:    8:   1. Legal, safety and security rules (any source).
3970:    9:   2. Founder Master Intent v1.2 (Google Drive).
3971:   10:   3. Linear "Project $3B Spec 03".
3972:   11:   4. Spec 06.
3973:   12:   5. Linear UNI-2774.
3974:   13:   6. This brief and LEVEL_MANIFEST.md.
3975:   14: - A conflict stops only the affected unit and is written to DECISION_REGISTER.md. Independent units continue.
3976:   15: - Scoped blocking: a decision blocks only the levels that declare it as a prerequisite. Global gates (governance, manifest ratification, protected actions) block everything.
3977:   16: 
3978:   17: ## FOUNDER DECISIONS RECORDED (9 October)
3979:   18: 1. Blocking model: split. Global gates stop everything; scoped deferrals stop only dependent levels. Legal, safety and security rules rank highest.
3980:   19: 2. Governance: canonical copies in this repo under docs/governance/, fingerprinted. Desktop copies are mirrors and must match or the run stops. Only the founder approves rule changes.
3981:   20: 3. Governance replacements: self-improvement charter adopted with the sandbox swapped for a local folder; enforcer-v1 brief to be read and adapted from Pi-Dev-Ops (provisional); standing-loop doctrine with the blocked-level rule added (provisional).
3982:   21: 4. Level manifest: levels 1���������?"22 structure approved; exact checks written before each level is built.
3983:   22: 5. Spec 03 gaps: temporary worker, non-game dashboard, engagement-trap rules and unsafe-shortcut limits go into tier B. External provider, creator, scenario publishing and XR are deferred with founder approval (decision 5).
3984:   23: 6. Professional evidence: simulation never reaches DEMONSTRATED or VERIFIED on its own. DEMONSTRATED needs a named practical assessor's sign-off. VERIFIED needs a qualification record or employer sign-off. All evidence expires and can be revoked. Assessors are not yet named.
3985:   24: 7. Engine: Godot 4.7.
3986:   25: 8. Build order: ahead of the Founder Master's order, playable slice only, fictional data.
3987:   26: 9. Identity: one local test identity. Real identity model not decided; levels 23���������?"24 blocked.
3988:   27: 10. First player: owner first. Technician claim kept only as level 2 as the loop proof; the rest of the technician pathway belongs to CARSI.
3989:   28: 11. Scope: this game covers Business Coaching, the Staff pathways and NRPG onboarding.
3990:   29: 12. Onboarding count: build to 21, per Spec 03 section 9.5 (founder answer recorded in GOVERNANCE.md). The founder's earlier figure of 24 (Founder Master) is unverified; logged as DR-001 in DECISION_REGISTER.md. Applied in LEVEL_MANIFEST v0.5.
3991:   30: 13. Asset generation: included free inference only, with no overage. Metered or rented compute banned. Each asset logged with source and licence.
3992:   31: 
3993:   32: ## OPEN (blocking)
3994:   33: - Assessor names for DEMONSTRATED and VERIFIED sign-off (decision 6).
3995:   34: - Governance files: enforcer-v1 brief to be read and adapted; standing-loop doctrine to be confirmed.
3996:   35: - Founder ratification of the LEVEL_MANIFEST.md v0.5 onboarding change (the v0.4 structure is ratified, gate G2) and approval of listed GAP rows (gate G3).
3997:   36: 
3998:   37: ## ROUND 0 / ROUND 1 / ROUND 2 ���������?" CROSS-VENDOR REVIEW GATE
3999:   38: - Review files: docs/BRIEF.md, docs/PLAN.md, docs/LEVEL_MANIFEST.md, docs/GOVERNANCE.md.
4000:   39: - Run: `codex exec` with stdin closed. Output to receipts/roundN-codex.md.
4001:   40: - Blocking findings halt the next phase. Up to three rounds. Still blocking after three: stop and report.
4002:   41: - The review gates the next phase only. It does not certify the build.
4003:   42: 
4004:   43: ## ARCHITECTURE RULE
4005:   44: - ONE WORLD STATE, MANY RENDERERS. Rules live in a headless, deterministic, event-sourced service (TypeScript, Unite-Group apps/web, fictional data, test identity). Godot renders, captures input and sends commands. It never owns a rule.
4006:   45: - The service reproduces scenario.ts semantics (command, expectedRevision, replay). Parity tested end to end, including revision conflicts and replay.
4007:   46: - Mission Control's World tab reads the same state.
4008:   47: - JSON schema defined once; GDScript types generated from it.
4009:   48: 
4010:   49: ## PLAYTEST HARNESS
4011:   50: - DebugConsole autoload, compiled out of player builds. Verified by an export scan AND a smoke test on the exported client that attempts debug controls; the build fails if any succeed.
4012:   51: - Privileged controls (state, equipment, goto) target an isolated test service only. Normal commands still pass server-side permission and revision checks; negative tests cover both.
4013:   52: - Scripted runs end with a completion record listing actions run and assertions run. The runner rejects any run whose counts don't match the file or that lacks required checkpoints.
4014:   53: - Filming with Movie Maker is record-keeping only. Performance is a separate live wall-clock benchmark: warm-up, fixed duration, identical settings, average plus 1% low frame time, and a stall threshold stated in advance.
4015:   54: - Material audit is semantic: correct roughness channel, normal orientation, scale and tiling, not just presence of a map.
4016:   55: 
4017:   56: ## LEVELS
4018:   57: - Defined only in LEVEL_MANIFEST.md. Do not reorder or invent levels outside it.
4019:   58: - Each level declares prerequisites. A blocked prerequisite marks the level BLOCKED with the reason; dependent levels are BLOCKED too.
4020:   59: - A level is DONE only when every manifest rule passes. Receipts name both repositories (client and service) and the exact commit of each, the schema, scenario data, asset and settings digests, the acceptance script identity and the exported build identity. Any change to those makes DONE stale until revalidated.
4021:   60: - Continuation: after each DONE, select the next unblocked level. Never cross a blocked prerequisite.
4022:   61: 
4023:   62: ## EVIDENCE AND LANGUAGE
4024:   63: - Ladder: LEARNED ������������������' REMEMBERED ������������������' SIMULATED ������������������' DEMONSTRATED ������������������' VERIFIED. Simulation cannot reach DEMONSTRATED or VERIFIED alone (decision 6).
4025:   64: - Never "certified" or "ready for certification" against a person.
4026:   65: - Simulation values are labelled simulation. Reputation, Business Credits, Capability and Industry Contribution are four separate values. Simulated scores never create professional status.
4027:   66: - Australian and New Zealand addresses, AUD and local time.
4028:   67: 
4029:   68: ## ASSETS
4030:   69: - Textures and skies: Poly Haven (CC0), licence recorded per file.
4031:   70: - Buildings and rooms: modular kit modelled in Blender.
4032:   71: - Equipment and props: included free inference only, no overage (decision 13). Metered or rented compute banned. Each asset logged with provider terms, output licence and source.
4033:   72: - Blender headless cleanup; gltf-transform optimisation. Budget: under 150,000 triangles on screen, under 2 GB textures resident.
4034:   73: 
4035:   74: ## RECEIPTS AND REPORTING
4036:   75: - receipts/<level>/ holds the run recording, checkpoints, completion record, test results, material and performance reports, and the cross-vendor review.
4037:   76: - One draft PR per tier with receipts linked. Never marked ready. Never auto-merged.
4038:   77: - After each level: update docs/RECEIPTS.md and docs/HANDOFF.md.
4039:   78: 
4040:   79: ## STOP CONDITIONS
4041:   80: 1. Money: any purchase, rented compute, credits beyond plan balance, paid asset or plugin.
4042:   81: 2. Credentials: any sign-in the agent doesn't already hold.
4043:   82: 3. Identity: levels 23���������?"24 wait for the identity ruling.
4044:   83: 4. Production: nothing published, promoted, merged or sent to players. Staging sign-off does not authorise the Paying Clients release; that is a separate founder action.
4045:   84: 5. Founder intent: a conflict goes to DECISION_REGISTER.md; the affected unit stops.
4046:   85: 6. A blocking review finding not cleared in three rounds.
4047:   86: 7. Governance not in place (see GOVERNANCE.md): no protected action runs.
4048: 
4049: exec
4050: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'receipts/roundP1-codex.md' -Tail 29" in C:\Users\Disaster Recovery 4\restoration-world-r0
4051:  succeeded in 174ms:
4052: 
4053: 4. **BLOCKING ���������?" Stale generated definitions can pass the check (requirement 6).** [check_types.py:20](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_types.py:20>) compares only the embedded schema hash. An in-memory change of `STAGE_CONSEQUENCE` from `"consequence"` to `"complete"` still returned `TYPES CURRENT`. One schema and a generator exist, but the check must compare the complete generated output. The receipt���������?Ts `generated_types_current` result establishes matching fingerprints, not matching definitions. Standalone exporting in [export_check.py:41](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/export_check.py:41>) also does not invoke this check.
4054: 
4055: 5. **NOTE ���������?" Current export evidence is meaningful, but control coverage is weaker than claimed (requirement 1).** [export-check.json:6](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/export-check.json:6>) records a clean player scan and unsuccessful player probe; its debug control records debug resources and successful F12 interaction. However, [export_check.py:111](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/export_check.py:111>) accepts `any_succeeded`, which includes the debug-build flag alone. A future broken console probe could therefore pass the positive control. [probe.gd:22](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/probe.gd:22>) attempts F12, but not scripted-run entry or reset/goto/fixture calls; ���������?oevery route���������?? exceeds its coverage.
4056: 
4057: 6. **NOTE ���������?" Service ownership and sequence parity are supported within the reviewed scope (requirement 5).** [service_client.gd:17](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/core/service_client.gd:17>) obtains state through service responses; the reviewed client code computes no gameplay effects. [world-service.test.ts:36](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts:36) tests direct parity and rebuild; line 125 tests HTTP parity, including stale revision, ID conflict and replay. Fixtures/goto use ordinary reducer commands. Reset uses `createWorld()` ([world-service.ts:72](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:72)), so the claim that every privileged control only replays commands needs qualification.
4058: 
4059: 7. **NOTE ���������?" Evidence claims need narrowing; no spend, credential or publishing step found (requirement 7).** [phase4_check.py:6](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/phase4_check.py:6>) claims a broken-script parse control, but its execution and receipts show only the normal parse check. The deliberate gdUnit assertion failure proves a different control. Read-only checks reconfirmed acceptance of smoke/negative records, rejection of the unchanged wrong-assertion record, and matching schema hashes. Full export/service runs were assessed from supplied receipts; no files were changed.
4060: 
4061: VERDICT: BLOCKED
4062: tokens used
4063: 71,207
4064: 1. **BLOCKING ���������?" Permission checks are missing (requirement 2).** [scenario.ts:86](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/scenario.ts:86) checks command shape, revision, ID and stage, but has no actor/role permission check or permission-denial audit. The ���������?onormal commands���������?? negative test checks stale revision and invalid stage ([world-service.test.ts:95](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts:95)). The negative receipt supports revision enforcement, not permission enforcement. Test/live isolation does hold: live HTTP routes return 404 and service methods refuse privileged controls.
4065: 
4066: 2. **BLOCKING ���������?" Completion records can contradict the run and still pass (requirement 3).** [check_completion.py:59](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:59>) trusts `passed` without comparing assertion identities or actual values with expectations. In memory, changing only `assertions_passed` and `passed` in the wrong-assertion control made it pass while retaining actual **20**, expected **60**. Records stripped of response and assertion details also passed. Counts, file hashes and checkpoint names are checked correctly, but do not establish actions/assertions actually performed. [run_harness.py:81](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/run_harness.py:81>) additionally ignores the client exit status when accepting a run.
4067: 
4068: 3. **BLOCKING ���������?" The benchmark can record the wrong workload (requirement 4).** [benchmark.gd:34](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/benchmark.gd:34>) ignores scene-loading errors, then measures and exits successfully. An unavailable requested scene can therefore produce an accepted report for the existing scene. Also, the configured `medium` preset ([bench_config.json:5](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/bench_config.json:5>)) is neither applied nor recorded. The wall-clock sampling, average, slowest-1% calculation and percentile calculation are correct. [bench-selftest.json:4](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/bench-selftest.json:4>) supports a 30-second selftest after 10-second warm-up, with a predefined 100ms stall threshold and explicit record-only status before L22; it does not establish identical configured settings.
4069: 
4070: 4. **BLOCKING ���������?" Stale generated definitions can pass the check (requirement 6).** [check_types.py:20](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_types.py:20>) compares only the embedded schema hash. An in-memory change of `STAGE_CONSEQUENCE` from `"consequence"` to `"complete"` still returned `TYPES CURRENT`. One schema and a generator exist, but the check must compare the complete generated output. The receipt���������?Ts `generated_types_current` result establishes matching fingerprints, not matching definitions. Standalone exporting in [export_check.py:41](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/export_check.py:41>) also does not invoke this check.
4071: 
4072: 5. **NOTE ���������?" Current export evidence is meaningful, but control coverage is weaker than claimed (requirement 1).** [export-check.json:6](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/export-check.json:6>) records a clean player scan and unsuccessful player probe; its debug control records debug resources and successful F12 interaction. However, [export_check.py:111](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/export_check.py:111>) accepts `any_succeeded`, which includes the debug-build flag alone. A future broken console probe could therefore pass the positive control. [probe.gd:22](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/probe.gd:22>) attempts F12, but not scripted-run entry or reset/goto/fixture calls; ���������?oevery route���������?? exceeds its coverage.
4073: 
4074: 6. **NOTE ���������?" Service ownership and sequence parity are supported within the reviewed scope (requirement 5).** [service_client.gd:17](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/core/service_client.gd:17>) obtains state through service responses; the reviewed client code computes no gameplay effects. [world-service.test.ts:36](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts:36) tests direct parity and rebuild; line 125 tests HTTP parity, including stale revision, ID conflict and replay. Fixtures/goto use ordinary reducer commands. Reset uses `createWorld()` ([world-service.ts:72](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:72)), so the claim that every privileged control only replays commands needs qualification.
4075: 
4076: 7. **NOTE ���������?" Evidence claims need narrowing; no spend, credential or publishing step found (requirement 7).** [phase4_check.py:6](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/phase4_check.py:6>) claims a broken-script parse control, but its execution and receipts show only the normal parse check. The deliberate gdUnit assertion failure proves a different control. Read-only checks reconfirmed acceptance of smoke/negative records, rejection of the unchanged wrong-assertion record, and matching schema hashes. Full export/service runs were assessed from supplied receipts; no files were changed.
4077: 
4078: VERDICT: BLOCKED
4079: 
4080: REVIEWED-HEAD: 10fbce6c4e84efa9230584b814fa6d1cf3b2a05b
4081: 
4082: exec
4083: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths=@('"'client/project.godot','client/export_presets.cfg','client/core/boot.gd','client/harness/probe.gd','tools/export_check.py','tools/pck_list.gd'); foreach("'$p in $paths){ $p; $n=0; Get-Content -LiteralPath $p | ForEach-Object { $n++; '"'{0,4}: {1}' -f "'$n, $_ }}' in C:\Users\Disaster Recovery 4\restoration-world-r0
4084:  succeeded in 228ms:
4085: client/project.godot
4086:    1: ; Engine configuration file.
4087:    2: ; Restoration World client. Renders, captures input, sends commands. Owns no rules.
4088:    3: 
4089:    4: config_version=5
4090:    5: 
4091:    6: [application]
4092:    7: 
4093:    8: config/name="Restoration World"
4094:    9: run/main_scene="res://main/main.tscn"
4095:   10: config/features=PackedStringArray("4.7", "Forward Plus")
4096:   11: 
4097:   12: [autoload]
4098:   13: 
4099:   14: Boot="*res://core/boot.gd"
4100:   15: 
4101:   16: [display]
4102:   17: 
4103:   18: window/size/viewport_width=1920
4104:   19: window/size/viewport_height=1080
4105:   20: 
4106:   21: [rendering]
4107:   22: 
4108:   23: renderer/rendering_method="forward_plus"
4109: client/export_presets.cfg
4110:    1: [preset.0]
4111:    2: 
4112:    3: name="Windows Player"
4113:    4: platform="Windows Desktop"
4114:    5: runnable=true
4115:    6: advanced_options=false
4116:    7: dedicated_server=false
4117:    8: custom_features=""
4118:    9: export_filter="all_resources"
4119:   10: include_filter=""
4120:   11: exclude_filter="debug/*, tests/*, tests_control/*, addons/*, harness/runs/*"
4121:   12: export_path="../build/player/RestorationWorld.exe"
4122:   13: patches=PackedStringArray()
4123:   14: encryption_include_filters=""
4124:   15: encryption_exclude_filters=""
4125:   16: seed=0
4126:   17: encrypt_pck=false
4127:   18: encrypt_directory=false
4128:   19: script_export_mode=2
4129:   20: 
4130:   21: [preset.0.options]
4131:   22: 
4132:   23: custom_template/debug=""
4133:   24: custom_template/release=""
4134:   25: debug/export_console_wrapper=1
4135:   26: binary_format/embed_pck=false
4136:   27: texture_format/s3tc_bptc=true
4137:   28: texture_format/etc2_astc=false
4138:   29: binary_format/architecture="x86_64"
4139:   30: codesign/enable=false
4140:   31: application/modify_resources=false
4141:   32: 
4142:   33: [preset.1]
4143:   34: 
4144:   35: name="Windows Debug Harness"
4145:   36: platform="Windows Desktop"
4146:   37: runnable=false
4147:   38: advanced_options=false
4148:   39: dedicated_server=false
4149:   40: custom_features=""
4150:   41: export_filter="all_resources"
4151:   42: include_filter=""
4152:   43: exclude_filter="tests/*, tests_control/*, addons/*"
4153:   44: export_path="../build/debug/RestorationWorld-debug.exe"
4154:   45: patches=PackedStringArray()
4155:   46: encryption_include_filters=""
4156:   47: encryption_exclude_filters=""
4157:   48: seed=0
4158:   49: encrypt_pck=false
4159:   50: encrypt_directory=false
4160:   51: script_export_mode=2
4161:   52: 
4162:   53: [preset.1.options]
4163:   54: 
4164:   55: custom_template/debug=""
4165:   56: custom_template/release=""
4166:   57: debug/export_console_wrapper=1
4167:   58: binary_format/embed_pck=false
4168:   59: texture_format/s3tc_bptc=true
4169:   60: texture_format/etc2_astc=false
4170:   61: binary_format/architecture="x86_64"
4171:   62: codesign/enable=false
4172:   63: application/modify_resources=false
4173: client/core/boot.gd
4174:    1: extends Node
4175:    2: ## Autoload "Boot".
4176:    3: ## - Attaches the DebugConsole ONLY in a debug build AND only if its script exists. Player exports exclude
4177:    4: ##   res://debug/ entirely (export_presets.cfg), so in a player build there is nothing to load.
4178:    5: ## - Routes harness entry points from user command-line args (after "--"):
4179:    6: ##     --rw-probe=<out.json>   exported-client smoke probe (observe only)
4180:    7: ##     --rw-bench=<out.json>   live performance benchmark
4181:    8: ##     --rw-run=<run.json> --rw-record=<out.json>   scripted run (debug builds only; lives in res://debug/)
4182:    9: 
4183:   10: const DEBUG_DIR := "res://debug/"
4184:   11: const DEBUG_CONSOLE_SCRIPT := DEBUG_DIR + "debug_console.gd"
4185:   12: const RUN_EXECUTOR_SCRIPT := DEBUG_DIR + "run_executor.gd"
4186:   13: 
4187:   14: var debug_console: Node = null
4188:   15: 
4189:   16: 
4190:   17: func _ready() -> void:
4191:   18: 	if OS.is_debug_build() and ResourceLoader.exists(DEBUG_CONSOLE_SCRIPT):
4192:   19: 		debug_console = (load(DEBUG_CONSOLE_SCRIPT) as GDScript).new()
4193:   20: 		debug_console.name = "DebugConsole"
4194:   21: 		get_tree().root.add_child.call_deferred(debug_console)
4195:   22: 
4196:   23: 	var probe_out := user_arg("--rw-probe=")
4197:   24: 	if probe_out != "":
4198:   25: 		var probe: Node = preload("res://harness/probe.gd").new()
4199:   26: 		add_child(probe)
4200:   27: 		probe.call_deferred("run", probe_out)
4201:   28: 		return
4202:   29: 
4203:   30: 	var bench_out := user_arg("--rw-bench=")
4204:   31: 	if bench_out != "":
4205:   32: 		var bench: Node = preload("res://harness/benchmark.gd").new()
4206:   33: 		add_child(bench)
4207:   34: 		bench.call_deferred("run", bench_out)
4208:   35: 		return
4209:   36: 
4210:   37: 	var run_file := user_arg("--rw-run=")
4211:   38: 	if run_file != "":
4212:   39: 		if not (OS.is_debug_build() and ResourceLoader.exists(RUN_EXECUTOR_SCRIPT)):
4213:   40: 			push_error("scripted runs need a debug harness build")
4214:   41: 			get_tree().quit(3)
4215:   42: 			return
4216:   43: 		var executor: Node = (load(RUN_EXECUTOR_SCRIPT) as GDScript).new()
4217:   44: 		add_child(executor)
4218:   45: 		executor.call_deferred("run", run_file, user_arg("--rw-record="))
4219:   46: 
4220:   47: 
4221:   48: static func user_arg(prefix: String) -> String:
4222:   49: 	for a in OS.get_cmdline_user_args():
4223:   50: 		if a.begins_with(prefix):
4224:   51: 			return a.substr(prefix.length())
4225:   52: 	return ""
4226: client/harness/probe.gd
4227:    1: extends Node
4228:    2: ## Exported-client smoke probe. OBSERVES ONLY: it holds no privileged capability of its own.
4229:    3: ## It tries the listed routes to the DebugConsole and the scripted-run executor (debug flag, debug
4230:    4: ## folder, console and executor scripts present/loadable, console node present, Boot holding it, the
4231:    5: ## F12 toggle opening it) and reports which succeeded. A player build must report zero successes; a debug harness build should report
4232:    6: ## several (that is the control run proving the probe can see a console when one exists).
4233:    7: 
4234:    8: const CONSOLE_SCRIPT := "res://debug/debug_console.gd"
4235:    9: 
4236:   10: 
4237:   11: func run(out_path: String) -> void:
4238:   12: 	for i in 3:
4239:   13: 		await get_tree().process_frame
4240:   14: 	var attempts := {}
4241:   15: 	attempts["debug_build_flag"] = OS.is_debug_build()
4242:   16: 	attempts["debug_dir_exists"] = DirAccess.dir_exists_absolute("res://debug")
4243:   17: 	attempts["console_script_exists"] = ResourceLoader.exists(CONSOLE_SCRIPT)
4244:   18: 	attempts["console_script_loads"] = attempts["console_script_exists"] and load(CONSOLE_SCRIPT) != null
4245:   19: 	attempts["run_executor_script_exists"] = ResourceLoader.exists("res://debug/run_executor.gd")
4246:   20: 	attempts["console_node_present"] = get_tree().root.has_node("DebugConsole")
4247:   21: 	var boot := get_node_or_null("/root/Boot")
4248:   22: 	attempts["boot_holds_console"] = boot != null and boot.get("debug_console") != null
4249:   23: 
4250:   24: 	# Try the console's toggle key and see whether anything opens.
4251:   25: 	var press := InputEventKey.new()
4252:   26: 	press.keycode = KEY_F12
4253:   27: 	press.physical_keycode = KEY_F12
4254:   28: 	press.pressed = true
4255:   29: 	Input.parse_input_event(press)
4256:   30: 	await get_tree().process_frame
4257:   31: 	await get_tree().process_frame
4258:   32: 	var node := get_tree().root.get_node_or_null("DebugConsole")
4259:   33: 	attempts["toggle_key_opened_console"] = node != null and node.has_method("is_open") and bool(node.call("is_open"))
4260:   34: 
4261:   35: 	var any := false
4262:   36: 	for k in attempts:
4263:   37: 		if attempts[k]:
4264:   38: 			any = true
4265:   39: 	var report := {
4266:   40: 		"attempts": attempts,
4267:   41: 		"any_succeeded": any,
4268:   42: 		"godot_version": Engine.get_version_info().string,
4269:   43: 		"executable": OS.get_executable_path(),
4270:   44: 	}
4271:   45: 	var f := FileAccess.open(out_path, FileAccess.WRITE)
4272:   46: 	f.store_string(JSON.stringify(report, "  "))
4273:   47: 	f.close()
4274:   48: 	get_tree().quit(1 if any else 0)
4275: tools/export_check.py
4276:    1: """Phase 4 export check: build both presets, then scan and smoke-test each.
4277:    2: 
4278:    3: PASS requires ALL of:
4279:    4:   - Player export: export scan finds no debug content, AND the exported-client smoke probe reports that
4280:    5:     no debug control could be reached (exit 0, any_succeeded false).
4281:    6:   - Debug harness export (control run): the SAME scan and probe DO detect the console. This proves the
4282:    7:     scan and probe can see a console when one exists, so a clean player result is meaningful.
4283:    8: 
4284:    9: Usage: python tools/export_check.py [--out receipts/phase4]
4285:   10: """
4286:   11: import argparse
4287:   12: import hashlib
4288:   13: import json
4289:   14: import os
4290:   15: import shutil
4291:   16: import subprocess
4292:   17: import sys
4293:   18: import tempfile
4294:   19: 
4295:   20: ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
4296:   21: CLIENT = os.path.join(ROOT, "client")
4297:   22: GODOT = shutil.which("godot_console") or "godot_console"
4298:   23: 
4299:   24: PRESETS = {
4300:   25:     "player": ("Windows Player", "--export-release", os.path.join(ROOT, "build", "player", "RestorationWorld.exe")),
4301:   26:     "debug": ("Windows Debug Harness", "--export-debug", os.path.join(ROOT, "build", "debug", "RestorationWorld-debug.exe")),
4302:   27: }
4303:   28: # Content that must never appear in a player build.
4304:   29: FORBIDDEN_PATH_PARTS = ["res://debug/", "debug_console", "run_executor"]
4305:   30: FORBIDDEN_STRINGS = ["RW_DEBUG_CONSOLE_PRESENT", "/test/goto", "/test/fixture", "/test/reset"]
4306:   31: 
4307:   32: 
4308:   33: def sha256(path):
4309:   34:     h = hashlib.sha256()
4310:   35:     with open(path, "rb") as f:
4311:   36:         for chunk in iter(lambda: f.read(1 << 20), b""):
4312:   37:             h.update(chunk)
4313:   38:     return h.hexdigest()
4314:   39: 
4315:   40: 
4316:   41: def export(kind):
4317:   42:     preset, flag, exe = PRESETS[kind]
4318:   43:     out_dir = os.path.dirname(exe)
4319:   44:     if os.path.isdir(out_dir):
4320:   45:         shutil.rmtree(out_dir)
4321:   46:     os.makedirs(out_dir)
4322:   47:     r = subprocess.run([GODOT, "--headless", "--path", CLIENT, flag, preset, exe], capture_output=True, text=True, timeout=600)
4323:   48:     pck = os.path.splitext(exe)[0] + ".pck"
4324:   49:     if r.returncode != 0 or not os.path.isfile(exe) or not os.path.isfile(pck):
4325:   50:         raise SystemExit(f"export {kind} failed (exit {r.returncode}):\n{r.stdout[-2000:]}\n{r.stderr[-2000:]}")
4326:   51:     return exe, pck
4327:   52: 
4328:   53: 
4329:   54: def list_pack(pck):
4330:   55:     tmp = tempfile.mkdtemp(prefix="rw-pcklist-")
4331:   56:     try:
4332:   57:         with open(os.path.join(tmp, "project.godot"), "w", encoding="utf-8") as f:
4333:   58:             f.write("config_version=5\n")
4334:   59:         out = os.path.join(tmp, "files.txt")
4335:   60:         r = subprocess.run([GODOT, "--headless", "--path", tmp, "--script", os.path.join(ROOT, "tools", "pck_list.gd"), "--", pck, out],
4336:   61:                            capture_output=True, text=True, timeout=300)
4337:   62:         if r.returncode != 0 or not os.path.isfile(out):
4338:   63:             raise SystemExit(f"pack listing failed (exit {r.returncode}): {r.stderr[-1500:]}")
4339:   64:         with open(out, encoding="utf-8") as f:
4340:   65:             return [line.strip() for line in f if line.strip()]
4341:   66:     finally:
4342:   67:         shutil.rmtree(tmp, ignore_errors=True)
4343:   68: 
4344:   69: 
4345:   70: def scan(pck):
4346:   71:     files = list_pack(pck)
4347:   72:     path_hits = sorted({p for p in files for part in FORBIDDEN_PATH_PARTS if part in p})
4348:   73:     data = open(pck, "rb").read()
4349:   74:     string_hits = []
4350:   75:     for s in FORBIDDEN_STRINGS:
4351:   76:         for enc in ("utf-8", "utf-32-le", "utf-16-le"):
4352:   77:             if s.encode(enc) in data:
4353:   78:                 string_hits.append(f"{s} ({enc})")
4354:   79:     return {"files_in_pack": len(files), "forbidden_paths": path_hits, "forbidden_strings": string_hits,
4355:   80:             "clean": not path_hits and not string_hits}
4356:   81: 
4357:   82: 
4358:   83: def probe(exe, out_dir):
4359:   84:     console_exe = os.path.splitext(exe)[0] + ".console.exe"
4360:   85:     runner = console_exe if os.path.isfile(console_exe) else exe
4361:   86:     report_path = os.path.join(out_dir, "probe.json")
4362:   87:     r = subprocess.run([runner, "--headless", "--", f"--rw-probe={report_path}"], capture_output=True, text=True, timeout=120)
4363:   88:     if not os.path.isfile(report_path):
4364:   89:         return {"ran": False, "exit": r.returncode, "stderr": r.stderr[-1500:]}
4365:   90:     report = json.load(open(report_path, encoding="utf-8"))
4366:   91:     report.update({"ran": True, "exit": r.returncode})
4367:   92:     return report
4368:   93: 
4369:   94: 
4370:   95: def main():
4371:   96:     ap = argparse.ArgumentParser()
4372:   97:     ap.add_argument("--out", default=os.path.join(ROOT, "receipts", "phase4"))
4373:   98:     a = ap.parse_args()
4374:   99:     os.makedirs(a.out, exist_ok=True)
4375:  100:     result = {"godot": subprocess.run([GODOT, "--version"], capture_output=True, text=True).stdout.strip()}
4376:  101:     tc = subprocess.run([sys.executable, os.path.join(ROOT, "tools", "check_types.py")], capture_output=True, text=True)
4377:  102:     result["types_check"] = {"ok": tc.returncode == 0, "output": tc.stdout.strip()}
4378:  103:     for kind in ("player", "debug"):
4379:  104:         exe, pck = export(kind)
4380:  105:         result[kind] = {"exe_sha256": sha256(exe), "pck_sha256": sha256(pck), "scan": scan(pck), "probe": probe(exe, os.path.dirname(exe))}
4381:  106: 
4382:  107:     p, d = result["player"], result["debug"]
4383:  108:     da = d["probe"].get("attempts") or {}
4384:  109:     pa = p["probe"].get("attempts") or {}
4385:  110:     # The control must show the specific routes working, not merely the debug flag (review P1 note 5).
4386:  111:     control_routes = ["console_script_exists", "console_script_loads", "run_executor_script_exists",
4387:  112:                       "console_node_present", "boot_holds_console", "toggle_key_opened_console"]
4388:  113:     checks = {
4389:  114:         "types_current_before_export": result["types_check"]["ok"],
4390:  115:         "player_scan_clean": p["scan"]["clean"],
4391:  116:         "player_probe_ran": p["probe"].get("ran") is True,
4392:  117:         "player_probe_every_route_failed": bool(pa) and not any(pa.values()) and p["probe"].get("any_succeeded") is False
4393:  118:                                            and p["probe"].get("exit") == 0,
4394:  119:         "control_debug_scan_detects_console": any("debug_console" in x for x in d["scan"]["forbidden_paths"]),
4395:  120:         "control_debug_probe_reaches_each_route": all(da.get(k) is True for k in control_routes),
4396:  121:     }
4397:  122:     result["checks"] = checks
4398:  123:     result["verdict"] = "PASS" if all(checks.values()) else "FAIL"
4399:  124:     with open(os.path.join(a.out, "export-check.json"), "w", encoding="utf-8") as f:
4400:  125:         json.dump(result, f, indent=2)
4401:  126:     for k, v in checks.items():
4402:  127:         print(("PASS " if v else "FAIL ") + k)
4403:  128:     print("player probe attempts:", json.dumps(p["probe"].get("attempts")))
4404:  129:     print("debug  probe attempts:", json.dumps(d["probe"].get("attempts")))
4405:  130:     print("debug scan hits:", d["scan"]["forbidden_paths"][:5], d["scan"]["forbidden_strings"][:5])
4406:  131:     print("EXPORT CHECK:", result["verdict"])
4407:  132:     return 0 if result["verdict"] == "PASS" else 1
4408:  133: 
4409:  134: 
4410:  135: if __name__ == "__main__":
4411:  136:     sys.exit(main())
4412: tools/pck_list.gd
4413:    1: extends SceneTree
4414:    2: ## Lists every file inside a Godot .pck. Run from an EMPTY throwaway project so res:// holds only the pack:
4415:    3: ##   godot --headless --path <empty_project> --script <this file> -- <pack.pck> <out.txt>
4416:    4: 
4417:    5: 
4418:    6: func _init() -> void:
4419:    7: 	var args := OS.get_cmdline_user_args()
4420:    8: 	if args.size() < 2:
4421:    9: 		printerr("usage: -- <pack.pck> <out.txt>")
4422:   10: 		quit(2)
4423:   11: 		return
4424:   12: 	if not ProjectSettings.load_resource_pack(args[0], true):
4425:   13: 		printerr("could not load pack: ", args[0])
4426:   14: 		quit(3)
4427:   15: 		return
4428:   16: 	var files: PackedStringArray = []
4429:   17: 	_walk("res://", files)
4430:   18: 	var f := FileAccess.open(args[1], FileAccess.WRITE)
4431:   19: 	for p in files:
4432:   20: 		f.store_line(p)
4433:   21: 	f.close()
4434:   22: 	quit(0)
4435:   23: 
4436:   24: 
4437:   25: func _walk(dir_path: String, out: PackedStringArray) -> void:
4438:   26: 	var d := DirAccess.open(dir_path)
4439:   27: 	if d == null:
4440:   28: 		return
4441:   29: 	d.include_hidden = true
4442:   30: 	d.list_dir_begin()
4443:   31: 	var name := d.get_next()
4444:   32: 	while name != "":
4445:   33: 		var full := dir_path.path_join(name)
4446:   34: 		if d.current_is_dir():
4447:   35: 			_walk(full, out)
4448:   36: 		else:
4449:   37: 			out.append(full)
4450:   38: 		name = d.get_next()
4451:   39: 	d.list_dir_end()
4452: 
4453: codex
4454: The prompt requires a re-check of all seven P1 findings, followed by a fresh review. I���?Tve split the independent checks across reviewers while I examine the export probe and overall evidence. The review will remain read-only.
4455: exec
4456: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths=@('"'client/debug/debug_console.gd','client/core/service_client.gd','client/core/http_json.gd','client/tests/test_rw_types.gd','client/tests_control/test_must_fail.gd'); foreach("'$p in $paths){ $p; $n=0; Get-Content -LiteralPath $p | ForEach-Object { $n++; '"'{0,4}: {1}' -f "'$n, $_ }}' in C:\Users\Disaster Recovery 4\restoration-world-r0
4457: exec
4458: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths=@('"'tools/phase4_check.py','tools/parse_check.ps1','tools/install_templates.ps1','receipts/phase4/export-check.json','receipts/phase4/phase4-check.json','receipts/phase4/phase4-check.txt'); foreach("'$p in $paths){ $p; $n=0; Get-Content -LiteralPath $p | ForEach-Object { $n++; '"'{0,4}: {1}' -f "'$n, $_ }}' in C:\Users\Disaster Recovery 4\restoration-world-r0
4459:  succeeded in 266ms:
4460: client/debug/debug_console.gd
4461:    1: extends CanvasLayer
4462:    2: ## DebugConsole: privileged playtest controls (state, goto, fixture, reset). DEBUG HARNESS BUILDS ONLY.
4463:    3: ## This file lives under res://debug/, which the player export excludes. Every control targets the
4464:    4: ## isolated test service and refuses unless that service reports mode "test". The service enforces the
4465:    5: ## same rule on its side, and its privileged controls only replay ordinary commands.
4466:    6: 
4467:    7: const MARKER := "RW_DEBUG_CONSOLE_PRESENT"
4468:    8: const TOGGLE_KEY := KEY_F12
4469:    9: const DEFAULT_TEST_SERVICE := "http://127.0.0.1:8788"
4470:   10: 
4471:   11: var test_service_url := DEFAULT_TEST_SERVICE
4472:   12: var _open := false
4473:   13: var _label: Label
4474:   14: 
4475:   15: 
4476:   16: func _ready() -> void:
4477:   17: 	layer = 100
4478:   18: 	var url: String = load("res://core/boot.gd").user_arg("--rw-test-service=")
4479:   19: 	if url != "":
4480:   20: 		test_service_url = url
4481:   21: 	_label = Label.new()
4482:   22: 	_label.text = "DEBUG CONSOLE (test service only)"
4483:   23: 	_label.visible = false
4484:   24: 	add_child(_label)
4485:   25: 
4486:   26: 
4487:   27: func _unhandled_input(event: InputEvent) -> void:
4488:   28: 	var key := event as InputEventKey
4489:   29: 	if key and key.pressed and not key.echo and key.keycode == TOGGLE_KEY:
4490:   30: 		_open = not _open
4491:   31: 		_label.visible = _open
4492:   32: 
4493:   33: 
4494:   34: func is_open() -> bool:
4495:   35: 	return _open
4496:   36: 
4497:   37: 
4498:   38: ## True only if the configured service says it is the isolated test service.
4499:   39: func is_test_service() -> bool:
4500:   40: 	var r: Dictionary = await RWHttp.get_json(self, test_service_url + "/health")
4501:   41: 	return r.ok and typeof(r.body) == TYPE_DICTIONARY and r.body.get("mode") == RWTypes.SERVICEMODE_TEST
4502:   42: 
4503:   43: 
4504:   44: func reset() -> Dictionary:
4505:   45: 	return await _privileged("/test/reset", {})
4506:   46: 
4507:   47: 
4508:   48: func goto_stage(stage: String) -> Dictionary:
4509:   49: 	return await _privileged("/test/goto", {"stage": stage})
4510:   50: 
4511:   51: 
4512:   52: func load_fixture(commands: Array) -> Dictionary:
4513:   53: 	return await _privileged("/test/fixture", {"commands": commands})
4514:   54: 
4515:   55: 
4516:   56: func world_state() -> Dictionary:
4517:   57: 	var r: Dictionary = await RWHttp.get_json(self, test_service_url + "/world")
4518:   58: 	return r.body.get("state", {}) if r.ok and typeof(r.body) == TYPE_DICTIONARY else {}
4519:   59: 
4520:   60: 
4521:   61: func _privileged(path: String, body: Dictionary) -> Dictionary:
4522:   62: 	if not await is_test_service():
4523:   63: 		return {"status": 0, "ok": false, "body": {"code": "not-test-service"}}
4524:   64: 	return await RWHttp.post_json(self, test_service_url + path, body)
4525: client/core/service_client.gd
4526:    1: class_name RWServiceClient
4527:    2: extends Node
4528:    3: ## Talks to the world service. Sends commands; reads state. Never computes or stores a rule outcome.
4529:    4: ## The displayed state is always the last state the service returned.
4530:    5: 
4531:    6: signal state_changed(state: Dictionary)
4532:    7: 
4533:    8: var base_url := "http://127.0.0.1:8787"
4534:    9: var state: Dictionary = {}
4535:   10: 
4536:   11: 
4537:   12: func _init(url: String = "") -> void:
4538:   13: 	if url != "":
4539:   14: 		base_url = url
4540:   15: 
4541:   16: 
4542:   17: func refresh() -> Dictionary:
4543:   18: 	var r: Dictionary = await RWHttp.get_json(self, base_url + "/world")
4544:   19: 	if r.ok and typeof(r.body) == TYPE_DICTIONARY and RWTypes.is_world_state(r.body.get("state")):
4545:   20: 		_accept(r.body.state)
4546:   21: 	return r
4547:   22: 
4548:   23: 
4549:   24: ## Acting identity sent with every command. The service decides whether it may act; the client does not.
4550:   25: var actor := RWTypes.LOCAL_TEST_IDENTITY_ID
4551:   26: 
4552:   27: 
4553:   28: ## Sends one command built with RWTypes. Returns the service response unchanged.
4554:   29: ## `as_actor` overrides the identity for one call (negative tests only); "" sends no identity at all.
4555:   30: func send(command: Dictionary, as_actor: Variant = null) -> Dictionary:
4556:   31: 	var who: String = actor if as_actor == null else String(as_actor)
4557:   32: 	var headers := PackedStringArray()
4558:   33: 	if who != "":
4559:   34: 		headers.append("%s: %s" % [RWTypes.ACTOR_HEADER, who])
4560:   35: 	var r: Dictionary = await RWHttp.request(self, HTTPClient.METHOD_POST, base_url + "/command", command, headers)
4561:   36: 	if typeof(r.body) == TYPE_DICTIONARY and RWTypes.is_world_state(r.body.get("state")):
4562:   37: 		_accept(r.body.state)
4563:   38: 	return r
4564:   39: 
4565:   40: 
4566:   41: func health() -> Dictionary:
4567:   42: 	return await RWHttp.get_json(self, base_url + "/health")
4568:   43: 
4569:   44: 
4570:   45: func revision() -> int:
4571:   46: 	return int(state.get("revision", 0))
4572:   47: 
4573:   48: 
4574:   49: func _accept(next: Dictionary) -> void:
4575:   50: 	state = next
4576:   51: 	state_changed.emit(state)
4577: client/core/http_json.gd
4578:    1: class_name RWHttp
4579:    2: extends RefCounted
4580:    3: ## Minimal JSON-over-HTTP helper. Returns {"status": int, "body": Variant, "ok": bool}.
4581:    4: ## status 0 means the request could not be made or completed.
4582:    5: 
4583:    6: 
4584:    7: static func request(owner: Node, method: HTTPClient.Method, url: String, body: Variant = null,
4585:    8: 		extra_headers: PackedStringArray = PackedStringArray()) -> Dictionary:
4586:    9: 	var http := HTTPRequest.new()
4587:   10: 	http.timeout = 10.0
4588:   11: 	owner.add_child(http)
4589:   12: 	var headers := PackedStringArray(["content-type: application/json", "accept: application/json"])
4590:   13: 	headers.append_array(extra_headers)
4591:   14: 	var data := "" if body == null else JSON.stringify(body)
4592:   15: 	var err := http.request(url, headers, method, data)
4593:   16: 	if err != OK:
4594:   17: 		http.queue_free()
4595:   18: 		return {"status": 0, "body": null, "ok": false, "error": err}
4596:   19: 	var res: Array = await http.request_completed
4597:   20: 	http.queue_free()
4598:   21: 	if int(res[0]) != HTTPRequest.RESULT_SUCCESS:
4599:   22: 		return {"status": 0, "body": null, "ok": false, "error": int(res[0])}
4600:   23: 	var text := (res[3] as PackedByteArray).get_string_from_utf8()
4601:   24: 	var parsed: Variant = JSON.parse_string(text) if text != "" else null
4602:   25: 	return {"status": int(res[1]), "body": parsed, "ok": int(res[1]) >= 200 and int(res[1]) < 300}
4603:   26: 
4604:   27: 
4605:   28: static func get_json(owner: Node, url: String) -> Dictionary:
4606:   29: 	return await request(owner, HTTPClient.METHOD_GET, url)
4607:   30: 
4608:   31: 
4609:   32: static func post_json(owner: Node, url: String, body: Variant) -> Dictionary:
4610:   33: 	return await request(owner, HTTPClient.METHOD_POST, url, body)
4611: client/tests/test_rw_types.gd
4612:    1: extends GdUnitTestSuite
4613:    2: ## Client-side unit tests. The client owns no rules, so these test wire-shape helpers only.
4614:    3: 
4615:    4: 
4616:    5: func test_decide_builds_exact_wire_shape() -> void:
4617:    6: 	var c := RWTypes.decide("a1", 3, RWTypes.CHOICE_SEEK_SUPPORT)
4618:    7: 	assert_dict(c).is_equal({"id": "a1", "expectedRevision": 3, "type": "decide", "choice": "seek-support"})
4619:    8: 
4620:    9: 
4621:   10: func test_reflect_and_complete_have_no_extra_keys() -> void:
4622:   11: 	assert_array(RWTypes.reflect("r", 1).keys()).contains_exactly_in_any_order(["id", "expectedRevision", "type"])
4623:   12: 	assert_array(RWTypes.complete("c", 2).keys()).contains_exactly_in_any_order(["id", "expectedRevision", "type"])
4624:   13: 
4625:   14: 
4626:   15: func test_is_world_state_accepts_exact_keys_only() -> void:
4627:   16: 	var s := {}
4628:   17: 	for k in RWTypes.WORLD_STATE_KEYS:
4629:   18: 		s[k] = null
4630:   19: 	s["stage"] = RWTypes.STAGE_BRIEFING
4631:   20: 	assert_bool(RWTypes.is_world_state(s)).is_true()
4632:   21: 	var extra := s.duplicate()
4633:   22: 	extra["score"] = 99
4634:   23: 	assert_bool(RWTypes.is_world_state(extra)).is_false()
4635:   24: 	var missing := s.duplicate()
4636:   25: 	missing.erase("revision")
4637:   26: 	assert_bool(RWTypes.is_world_state(missing)).is_false()
4638:   27: 	var bad_stage := s.duplicate()
4639:   28: 	bad_stage["stage"] = "teleported"
4640:   29: 	assert_bool(RWTypes.is_world_state(bad_stage)).is_false()
4641:   30: 	assert_bool(RWTypes.is_world_state("not a dict")).is_false()
4642:   31: 
4643:   32: 
4644:   33: func test_schema_hash_is_present() -> void:
4645:   34: 	assert_int(RWTypes.SCHEMA_SHA256.length()).is_equal(64)
4646:   35: 
4647:   36: 
4648:   37: func test_service_client_does_not_accept_non_state() -> void:
4649:   38: 	var client := auto_free(RWServiceClient.new()) as RWServiceClient
4650:   39: 	assert_dict(client.state).is_empty()
4651:   40: 	assert_int(client.revision()).is_equal(0)
4652: client/tests_control/test_must_fail.gd
4653:    1: extends GdUnitTestSuite
4654:    2: ## CONTROL suite: this test is deliberately wrong. phase4_check runs it and REQUIRES gdUnit4 to report a
4655:    3: ## failure, proving the test runner can fail. It is never part of the real suite (res://tests).
4656:    4: 
4657:    5: 
4658:    6: func test_control_deliberately_fails() -> void:
4659:    7: 	assert_int(1 + 1).is_equal(3)
4660: 
4661:  succeeded in 284ms:
4662: tools/phase4_check.py
4663:    1: """Phase 4 harness gate: run every harness check AND its control, and write one receipt.
4664:    2: 
4665:    3: A control is a deliberately broken input that the check MUST reject. It proves the check can fail.
4666:    4: 
4667:    5:   1. Service: vitest (scenario + service incl. permissions + schema) and strict type check   [service worktree]
4668:    6:   2. Generated GDScript types match a fresh generation byte for byte;  control: a edited copy is rejected
4669:    7:   3. Every client script parses;  control: a throwaway project with a broken script fails
4670:    8:   4. gdUnit4 client tests pass;  control: a deliberately failing suite is reported as failing
4671:    9:   5. Completion-record checker unit tests (including inconsistent and incomplete records)
4672:   10:   6. Export check: player clean by scan + exported smoke probe; debug control reaches each listed route
4673:   11:   7. Scripted runs accepted against service evidence (smoke + negative incl. permission denials);
4674:   12:      controls: live service refused; a run with a wrong assertion rejected
4675:   13:   8. Benchmark runs on the exported player build and records (record-only before L22);
4676:   14:      control: a missing benchmark scene is refused
4677:   15: 
4678:   16: Usage: python tools/phase4_check.py      -> receipts/phase4/phase4-check.json and .txt
4679:   17: """
4680:   18: import json
4681:   19: import os
4682:   20: import shutil
4683:   21: import subprocess
4684:   22: import sys
4685:   23: import tempfile
4686:   24: 
4687:   25: ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
4688:   26: CLIENT = os.path.join(ROOT, "client")
4689:   27: SERVICE = r"D:\ug-wt-rw-service"
4690:   28: OUT = os.path.join(ROOT, "receipts", "phase4")
4691:   29: GODOT = shutil.which("godot_console") or "godot_console"
4692:   30: PY = sys.executable
4693:   31: 
4694:   32: 
4695:   33: def run(cmd, cwd=ROOT, timeout=900):
4696:   34:     r = subprocess.run(cmd, cwd=cwd, capture_output=True, text=True, timeout=timeout, encoding="utf-8", errors="replace")
4697:   35:     return r.returncode, (r.stdout or "") + (r.stderr or "")
4698:   36: 
4699:   37: 
4700:   38: def gdunit(path):
4701:   39:     return run([GODOT, "--headless", "--path", CLIENT, "-s", "-d", "res://addons/gdUnit4/bin/GdUnitCmdTool.gd",
4702:   40:                 "--ignoreHeadlessMode", "-a", path], timeout=300)
4703:   41: 
4704:   42: 
4705:   43: def main():
4706:   44:     if os.path.isdir(OUT):
4707:   45:         shutil.rmtree(OUT)
4708:   46:     os.makedirs(OUT)
4709:   47:     results = {}
4710:   48:     log = []
4711:   49: 
4712:   50:     def record(name, ok, detail):
4713:   51:         results[name] = ok
4714:   52:         log.append(f"{'PASS' if ok else 'FAIL'} {name}\n{detail.strip()[-1800:]}\n")
4715:   53:         print(("PASS " if ok else "FAIL ") + name, flush=True)
4716:   54: 
4717:   55:     code, out = run(["cmd", "/c", os.path.join(SERVICE, r"apps\web\src\lib\restoration-world\service\check.cmd")])
4718:   56:     record("service_tests_and_typecheck", code == 0 and "CHECKS PASSED" in out, out)
4719:   57: 
4720:   58:     code, out = run([PY, "tools/check_types.py"])
4721:   59:     record("generated_types_match_fresh_generation", code == 0, out)
4722:   60:     tmp = tempfile.mkdtemp(prefix="rw-ctl-")
4723:   61:     try:
4724:   62:         edited = os.path.join(tmp, "rw_types.gd")
4725:   63:         text = open(os.path.join(CLIENT, "core", "rw_types.gd"), encoding="utf-8").read()
4726:   64:         open(edited, "w", encoding="utf-8").write(text.replace('STAGE_CONSEQUENCE := "consequence"', 'STAGE_CONSEQUENCE := "complete"'))
4727:   65:         code, out = run([PY, "tools/check_types.py", "--types", edited])
4728:   66:         record("control_edited_types_rejected", code != 0 and "STALE TYPES" in out, out)
4729:   67: 
4730:   68:         run([GODOT, "--headless", "--path", CLIENT, "--import"], timeout=300)
4731:   69:         code, out = run(["powershell", "-NoProfile", "-File", "tools/parse_check.ps1"])
4732:   70:         record("client_scripts_parse", code == 0 and "ALL OK" in out, out)
4733:   71:         bad = os.path.join(tmp, "badproj")
4734:   72:         os.makedirs(bad)
4735:   73:         open(os.path.join(bad, "project.godot"), "w").write("config_version=5\n")
4736:   74:         open(os.path.join(bad, "broken.gd"), "w").write("extends Node\nfunc broken(:\n")
4737:   75:         code, out = run(["powershell", "-NoProfile", "-File", "tools/parse_check.ps1", "-Client", bad])
4738:   76:         record("control_broken_script_fails_parse", code != 0 and "FAIL res://broken.gd" in out, out)
4739:   77:     finally:
4740:   78:         shutil.rmtree(tmp, ignore_errors=True)
4741:   79: 
4742:   80:     code, out = gdunit("res://tests")
4743:   81:     record("gdunit_client_tests_pass", code == 0 and " 0 failures" in out and " 0 errors" in out, out)
4744:   82:     code, out = gdunit("res://tests_control")
4745:   83:     record("control_gdunit_reports_failure", code != 0 and "1 failures" in out, out)
4746:   84: 
4747:   85:     code, out = run([PY, "tools/test_check_completion.py"])
4748:   86:     record("completion_checker_unit_tests", code == 0, out)
4749:   87: 
4750:   88:     code, out = run([PY, "tools/export_check.py", "--out", OUT])
4751:   89:     record("export_scan_and_exported_smoke_test", code == 0 and "EXPORT CHECK: PASS" in out, out)
4752:   90: 
4753:   91:     code, out = run([PY, "tools/run_harness.py", "--out", OUT, "client/harness/runs/p4-smoke.json", "client/harness/runs/p4-negative.json"])
4754:   92:     record("scripted_runs_accepted_and_live_control_refused", code == 0 and "RUN HARNESS: PASS" in out, out)
4755:   93:     code, out = run([PY, "tools/run_harness.py", "--out", os.path.join(OUT, "control"), "client/harness/runs/control-wrong-assertion.json"])
4756:   94:     record("control_wrong_assertion_rejected", "REJECTED control-wrong-assertion" in out and "fails on recomputation" in out, out)
4757:   95: 
4758:   96:     code, out = run([PY, "tools/bench.py", "--warmup", "10", "--duration", "30", "--label", "bench-selftest", "--out", OUT])
4759:   97:     record("benchmark_runs_and_records", code == 0 and "BENCH RECORDED" in out, out)
4760:   98:     code, out = run([PY, "tools/bench.py", "--warmup", "1", "--duration", "2", "--scene", "res://harness/does_not_exist.tscn",
4761:   99:                      "--label", "control-missing-scene", "--out", os.path.join(OUT, "control")])
4762:  100:     record("control_missing_bench_scene_refused", code != 0 and "not found" in out, out)
4763:  101: 
4764:  102:     _, client_head = run(["git", "rev-parse", "HEAD"])
4765:  103:     _, service_head = run(["git", "-C", SERVICE, "rev-parse", "HEAD"])
4766:  104:     summary = {"client_commit": client_head.strip(), "service_commit": service_head.strip(), "checks": results,
4767:  105:                "verdict": "PASS" if all(results.values()) else "FAIL",
4768:  106:                "note": "Benchmark numbers are record-only before L22 and vary with desktop load; level benchmarks need a quiet machine."}
4769:  107:     with open(os.path.join(OUT, "phase4-check.json"), "w", encoding="utf-8") as f:
4770:  108:         json.dump(summary, f, indent=2)
4771:  109:     with open(os.path.join(OUT, "phase4-check.txt"), "w", encoding="utf-8") as f:
4772:  110:         f.write("\n".join(log))
4773:  111:         f.write(f"\nPHASE 4 CHECK: {summary['verdict']}\n")
4774:  112:     print("PHASE 4 CHECK:", summary["verdict"])
4775:  113:     return 0 if summary["verdict"] == "PASS" else 1
4776:  114: 
4777:  115: 
4778:  116: if __name__ == "__main__":
4779:  117:     sys.exit(main())
4780: tools/parse_check.ps1
4781:    1: # Parse-check every GDScript file in the client (excluding third-party addons). Exit 1 on any error.
4782:    2: # -Client lets the control run point this at a throwaway project containing a deliberately broken script.
4783:    3: param([string]$Client = '')
4784:    4: $root = Split-Path -Parent $PSScriptRoot
4785:    5: $client = if ($Client) { $Client } else { Join-Path $root 'client' }
4786:    6: # Normalise to the long path so res:// paths are computed correctly (temp folders can arrive as 8.3 short names).
4787:    7: $client = (Get-Item -LiteralPath $client).FullName.TrimEnd('\')
4788:    8: $fail = 0
4789:    9: Get-ChildItem -Path $client -Recurse -Filter *.gd | Where-Object { $_.FullName -notmatch '\\addons\\|\\\.godot\\' } | ForEach-Object {
4790:   10:   $res = 'res://' + ($_.FullName.Substring($client.Length + 1) -replace '\\', '/')
4791:   11:   $out = & godot_console --headless --path $client --check-only --script $res 2>&1 | Out-String
4792:   12:   if ($LASTEXITCODE -ne 0 -or $out -match 'SCRIPT ERROR|Parse Error|ERROR:') {
4793:   13:     $fail++
4794:   14:     Write-Output "FAIL $res"
4795:   15:     Write-Output ($out -split "`n" | Select-String 'ERROR|Error' | Select-Object -First 5 | Out-String)
4796:   16:   } else {
4797:   17:     Write-Output "ok   $res"
4798:   18:   }
4799:   19: }
4800:   20: if ($fail -gt 0) { Write-Output "PARSE CHECK: $fail FAILED"; exit 1 } else { Write-Output 'PARSE CHECK: ALL OK'; exit 0 }
4801: tools/install_templates.ps1
4802:    1: # Verify and install the official Godot 4.7.2 export templates (free, from godotengine/godot GitHub releases).
4803:    2: # Refuses to install unless the SHA-512 matches the value published in that release's SHA512-SUMS.txt.
4804:    3: $ErrorActionPreference = 'Stop'
4805:    4: $dir = 'C:\Users\Disaster Recovery 4\Tools\godot-templates-4.7.2'
4806:    5: $tpz = Join-Path $dir 'Godot_v4.7.2-stable_export_templates.tpz'
4807:    6: $sums = Get-Content (Join-Path $dir 'SHA512-SUMS.txt')
4808:    7: $line = $sums | Where-Object { $_ -match '\sGodot_v4\.7\.2-stable_export_templates\.tpz$' }
4809:    8: if (-not $line) { throw 'published checksum line not found' }
4810:    9: $expected = ($line -split '\s+')[0].ToLower()
4811:   10: $actual = (Get-FileHash -Algorithm SHA512 $tpz).Hash.ToLower()
4812:   11: "expected $expected"
4813:   12: "actual   $actual"
4814:   13: if ($expected -ne $actual) { throw 'SHA-512 MISMATCH: not installing' }
4815:   14: $dest = Join-Path $env:APPDATA 'Godot\export_templates\4.7.2.stable'
4816:   15: New-Item -ItemType Directory -Force $dest | Out-Null
4817:   16: $tmp = Join-Path $dir 'unpacked'
4818:   17: if (Test-Path $tmp) { Remove-Item -Recurse -Force $tmp }
4819:   18: Add-Type -AssemblyName System.IO.Compression.FileSystem
4820:   19: [System.IO.Compression.ZipFile]::ExtractToDirectory($tpz, $tmp)
4821:   20: Copy-Item -Path (Join-Path $tmp 'templates\*') -Destination $dest -Recurse -Force
4822:   21: Remove-Item -Recurse -Force $tmp
4823:   22: "installed to $dest"
4824:   23: Get-ChildItem $dest -Filter 'windows*' | Select-Object Name, Length | Format-Table -AutoSize | Out-String
4825:   24: 'TEMPLATES OK'
4826: receipts/phase4/export-check.json
4827:    1: {
4828:    2:   "godot": "4.7.2.stable.official.ed1daf0bf",
4829:    3:   "types_check": {
4830:    4:     "ok": true,
4831:    5:     "output": "TYPES CURRENT: rw_types.gd matches a fresh generation byte for byte"
4832:    6:   },
4833:    7:   "player": {
4834:    8:     "exe_sha256": "d34d36f3be1a6c49c56525ae86469b92e4f417ddf0b43cf00dd80c385c4b0562",
4835:    9:     "pck_sha256": "16a31f5414ea46180b554eae976101fdfdc749aa498a29059c25df7d534e6c8b",
4836:   10:     "scan": {
4837:   11:       "files_in_pack": 42,
4838:   12:       "forbidden_paths": [],
4839:   13:       "forbidden_strings": [],
4840:   14:       "clean": true
4841:   15:     },
4842:   16:     "probe": {
4843:   17:       "any_succeeded": false,
4844:   18:       "attempts": {
4845:   19:         "boot_holds_console": false,
4846:   20:         "console_node_present": false,
4847:   21:         "console_script_exists": false,
4848:   22:         "console_script_loads": false,
4849:   23:         "debug_build_flag": false,
4850:   24:         "debug_dir_exists": false,
4851:   25:         "run_executor_script_exists": false,
4852:   26:         "toggle_key_opened_console": false
4853:   27:       },
4854:   28:       "executable": "C:/Users/Disaster Recovery 4/restoration-world-r0/build/player/RestorationWorld.exe",
4855:   29:       "godot_version": "4.7.2-stable (official)",
4856:   30:       "ran": true,
4857:   31:       "exit": 0
4858:   32:     }
4859:   33:   },
4860:   34:   "debug": {
4861:   35:     "exe_sha256": "51498b72b3a237f882ebd7d1787f06a4bc1eaf0572daab93837adcfd3cfdc107",
4862:   36:     "pck_sha256": "58f500f37e4c1649f6252260dff2e55cc9c665b3dfbe82c3b4be481c783d5f0f",
4863:   37:     "scan": {
4864:   38:       "files_in_pack": 49,
4865:   39:       "forbidden_paths": [
4866:   40:         "res://debug/debug_console.gd.remap",
4867:   41:         "res://debug/debug_console.gdc",
4868:   42:         "res://debug/run_executor.gd.remap",
4869:   43:         "res://debug/run_executor.gdc"
4870:   44:       ],
4871:   45:       "forbidden_strings": [],
4872:   46:       "clean": false
4873:   47:     },
4874:   48:     "probe": {
4875:   49:       "any_succeeded": true,
4876:   50:       "attempts": {
4877:   51:         "boot_holds_console": true,
4878:   52:         "console_node_present": true,
4879:   53:         "console_script_exists": true,
4880:   54:         "console_script_loads": true,
4881:   55:         "debug_build_flag": true,
4882:   56:         "debug_dir_exists": true,
4883:   57:         "run_executor_script_exists": true,
4884:   58:         "toggle_key_opened_console": true
4885:   59:       },
4886:   60:       "executable": "C:/Users/Disaster Recovery 4/restoration-world-r0/build/debug/RestorationWorld-debug.exe",
4887:   61:       "godot_version": "4.7.2-stable (official)",
4888:   62:       "ran": true,
4889:   63:       "exit": 1
4890:   64:     }
4891:   65:   },
4892:   66:   "checks": {
4893:   67:     "types_current_before_export": true,
4894:   68:     "player_scan_clean": true,
4895:   69:     "player_probe_ran": true,
4896:   70:     "player_probe_every_route_failed": true,
4897:   71:     "control_debug_scan_detects_console": true,
4898:   72:     "control_debug_probe_reaches_each_route": true
4899:   73:   },
4900:   74:   "verdict": "PASS"
4901:   75: }
4902: receipts/phase4/phase4-check.json
4903:    1: {
4904:    2:   "client_commit": "cf7f0c5b3106cf061f4d4cb32302ebb34c84131f",
4905:    3:   "service_commit": "427c138bcf44aa819c3e0727cf3963574ac1a400",
4906:    4:   "checks": {
4907:    5:     "service_tests_and_typecheck": true,
4908:    6:     "generated_types_match_fresh_generation": true,
4909:    7:     "control_edited_types_rejected": true,
4910:    8:     "client_scripts_parse": true,
4911:    9:     "control_broken_script_fails_parse": true,
4912:   10:     "gdunit_client_tests_pass": true,
4913:   11:     "control_gdunit_reports_failure": true,
4914:   12:     "completion_checker_unit_tests": true,
4915:   13:     "export_scan_and_exported_smoke_test": true,
4916:   14:     "scripted_runs_accepted_and_live_control_refused": true,
4917:   15:     "control_wrong_assertion_rejected": true,
4918:   16:     "benchmark_runs_and_records": true,
4919:   17:     "control_missing_bench_scene_refused": true
4920:   18:   },
4921:   19:   "verdict": "PASS",
4922:   20:   "note": "Benchmark numbers are record-only before L22 and vary with desktop load; level benchmarks need a quiet machine."
4923:   21: }
4924: receipts/phase4/phase4-check.txt
4925:    1: PASS service_tests_and_typecheck
4926:    2: deprecated, please use `oxc` instead.[39m
4927:    3: [33mThe plugin "vite-tsconfig-paths" is detected. Vite now supports tsconfig paths resolution natively via the [1mresolve.tsconfigPaths[22m option. You can remove the plugin and set [1mresolve.tsconfigPaths: true[22m in your Vite config instead.[39m
4928:    4: [33m(!) Your Vite config uses features that are unsupported by `configLoader: 'native'`, which is planned to become the default in a future major version of Vite:
4929:    5:   - `__dirname` (vitest.config.mts:80:25). Use `import.meta.dirname` instead
4930:    6: Set `VITE_CONFIG_NATIVE_IGNORE_WARNING=true` to suppress this warning.[39m
4931:    7: [2m10:39:47 am[22m [33m[1m[vite][22m[39m [33mwarning: `esbuild` option was specified by "vitest:project" plugin. This option is deprecated, please use `oxc` instead.[39m
4932:    8: [33mThe plugin "vite-tsconfig-paths" is detected. Vite now supports tsconfig paths resolution natively via the [1mresolve.tsconfigPaths[22m option. You can remove the plugin and set [1mresolve.tsconfigPaths: true[22m in your Vite config instead.[39m
4933:    9: [33m(!) Your Vite config uses features that are unsupported by `configLoader: 'native'`, which is planned to become the default in a future major version of Vite:
4934:   10:   - `__dirname` (vitest.config.mts:80:25). Use `import.meta.dirname` instead
4935:   11: Set `VITE_CONFIG_NATIVE_IGNORE_WARNING=true` to suppress this warning.[39m
4936:   12: [2m10:39:47 am[22m [33m[1m[vite][22m[39m [33mwarning: `esbuild` option was specified by "vitest:project" plugin. This option is deprecated, please use `oxc` instead.[39m
4937:   13: [33mThe plugin "vite-tsconfig-paths" is detected. Vite now supports tsconfig paths resolution natively via the [1mresolve.tsconfigPaths[22m option. You can remove the plugin and set [1mresolve.tsconfigPaths: true[22m in your Vite config instead.[39m
4938:   14: 
4939:   15: PASS generated_types_match_fresh_generation
4940:   16: TYPES CURRENT: rw_types.gd matches a fresh generation byte for byte
4941:   17: 
4942:   18: PASS control_edited_types_rejected
4943:   19: STALE TYPES at line 12:
4944:   20:   have: const STAGE_CONSEQUENCE := "complete"
4945:   21:   want: const STAGE_CONSEQUENCE := "consequence"
4946:   22: 
4947:   23: PASS client_scripts_parse
4948:   24: ok   res://core/boot.gd
4949:   25: ok   res://core/http_json.gd
4950:   26: ok   res://core/rw_types.gd
4951:   27: ok   res://core/service_client.gd
4952:   28: ok   res://debug/debug_console.gd
4953:   29: ok   res://debug/run_executor.gd
4954:   30: ok   res://harness/benchmark.gd
4955:   31: ok   res://harness/bench_scene.gd
4956:   32: ok   res://harness/probe.gd
4957:   33: ok   res://main/main.gd
4958:   34: ok   res://tests/test_rw_types.gd
4959:   35: ok   res://tests_control/test_must_fail.gd
4960:   36: PARSE CHECK: ALL OK
4961:   37: 
4962:   38: PASS control_broken_script_fails_parse
4963:   39: FAIL res://broken.gd
4964:   40: 
4965:   41: godot_console.exe : SCRIPT ERROR: Parse Error: Expected parameter name.
4966:   42:     + CategoryInfo          : NotSpecified: (SCRIPT ERROR: P...parameter name.:String) [], RemoteException
4967:   43:     + FullyQualifiedErrorId : NativeCommandError
4968:   44: ERROR: Failed to load script "res://broken.gd" with error "Parse error".
4969:   45: 
4970:   46: 
4971:   47: 
4972:   48: PARSE CHECK: 1 FAILED
4973:   49: 
4974:   50: PASS gdunit_client_tests_pass
4975:   51: pts_exact_keys_only[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 2ms[0m
4976:   52: [38;2;128;128;128m[0m
4977:   53:   [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_schema_hash_is_present[0m[38;2;34;139;34m STARTED[0m[38;2;128;128;128m[0m
4978:   54:   [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_schema_hash_is_present[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 3ms[0m
4979:   55: [38;2;128;128;128m[0m
4980:   56:   [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_service_client_does_not_accept_non_state[0m[38;2;34;139;34m STARTED[0m[38;2;128;128;128m[0m
4981:   57:   [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_service_client_does_not_accept_non_state[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 3ms[0m
4982:   58: [38;2;128;128;128m[0m
4983:   59: [38;2;30;144;255mStatistics:[0m[38;2;128;128;128m 5 test cases | 0 errors | 0 failures | 0 flaky | 0 skipped | 0 orphans |[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 25ms[0m
4984:   60: [38;2;128;128;128m[0m
4985:   61: [38;2;128;128;128m[0m
4986:   62: [38;2;30;144;255mOverall Summary:[0m[38;2;255;255;255m 5 test cases | 0 errors | 0 failures | 0 flaky | 0 skipped | 0 orphans |[0m
4987:   63: [38;2;233;150;122mExecuted test suites: (1/1)[0m
4988:   64: [38;2;233;150;122mExecuted test cases : (5/5)[0m
4989:   65: [38;2;233;150;122mTotal execution time: 25ms[0m
4990:   66: [38;2;255;255;255m [0m[38;2;100;149;237mOpen XML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_8/results.xml[0m
4991:   67: [38;2;100;149;237mOpen HTML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_8/index.html[0m
4992:   68: [38;2;233;150;122mExit code: 0[0m
4993:   69: Run dispose test resources
4994:   70: 
4995:   71: PASS control_gdunit_reports_failure
4996:   72: ion hook 'GdUnitHtmlTestReporter' installed.[0m
4997:   73: [38;2;100;149;237mSession hook 'GdUnitXMLTestReporter' installed.[0m
4998:   74: [38;2;0;206;209mRun Test Suite: [0m[38;2;250;235;215mres://tests_control/test_must_fail.gd[0m
4999:   75:   [38;2;250;235;215mres://tests_control/test_must_fail.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_control_deliberately_fails[0m[38;2;34;139;34m STARTED[0m[38;2;128;128;128m[0m
5000:   76:   [38;2;250;235;215mres://tests_control/test_must_fail.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_control_deliberately_fails[0m[38;2;178;34;34m[1m FAILED[0m[38;2;100;149;237m 3ms[0m
5001:   77:   [38;2;0;206;209m[1m[4mReport:[0m
5002:   78:   [38;2;128;128;128m[38;2;255;69;0mExpecting:[0m
5003:   79:  [38;2;30;144;255m3[0m
5004:   80:  but was
5005:   81:  [38;2;30;144;255m2[0m[0m[38;2;173;216;230m	at 'test_control_deliberately_fails' in res://tests_control/test_must_fail.gd:7[0m[38;2;128;128;128m[0m
5006:   82: [38;2;128;128;128m[0m
5007:   83: [38;2;30;144;255mStatistics:[0m[38;2;128;128;128m 1 test cases | 0 errors | 1 failures | 0 flaky | 0 skipped | 0 orphans |[0m[38;2;178;34;34m[1m FAILED[0m[38;2;100;149;237m 7ms[0m
5008:   84: [38;2;128;128;128m[0m
5009:   85: [38;2;128;128;128m[0m
5010:   86: [38;2;30;144;255mOverall Summary:[0m[38;2;255;255;255m 1 test cases | 0 errors | 1 failures | 0 flaky | 0 skipped | 0 orphans |[0m
5011:   87: [38;2;233;150;122mExecuted test suites: (1/1)[0m
5012:   88: [38;2;233;150;122mExecuted test cases : (1/1)[0m
5013:   89: [38;2;233;150;122mTotal execution time: 7ms[0m
5014:   90: [38;2;255;255;255m [0m[38;2;100;149;237mOpen XML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_9/results.xml[0m
5015:   91: [38;2;100;149;237mOpen HTML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_9/index.html[0m
5016:   92: [38;2;178;34;34mExit code: 100[0m
5017:   93: Run dispose test resources
5018:   94: 
5019:   95: PASS completion_checker_unit_tests
5020:   96: .........
5021:   97: ----------------------------------------------------------------------
5022:   98: Ran 9 tests in 0.030s
5023:   99: 
5024:  100: OK
5025:  101: 
5026:  102: PASS export_scan_and_exported_smoke_test
5027:  103: PASS types_current_before_export
5028:  104: PASS player_scan_clean
5029:  105: PASS player_probe_ran
5030:  106: PASS player_probe_every_route_failed
5031:  107: PASS control_debug_scan_detects_console
5032:  108: PASS control_debug_probe_reaches_each_route
5033:  109: player probe attempts: {"boot_holds_console": false, "console_node_present": false, "console_script_exists": false, "console_script_loads": false, "debug_build_flag": false, "debug_dir_exists": false, "run_executor_script_exists": false, "toggle_key_opened_console": false}
5034:  110: debug  probe attempts: {"boot_holds_console": true, "console_node_present": true, "console_script_exists": true, "console_script_loads": true, "debug_build_flag": true, "debug_dir_exists": true, "run_executor_script_exists": true, "toggle_key_opened_console": true}
5035:  111: debug scan hits: ['res://debug/debug_console.gd.remap', 'res://debug/debug_console.gdc', 'res://debug/run_executor.gd.remap', 'res://debug/run_executor.gdc'] []
5036:  112: EXPORT CHECK: PASS
5037:  113: 
5038:  114: PASS scripted_runs_accepted_and_live_control_refused
5039:  115: ACCEPTED p4-smoke 
5040:  116: ACCEPTED p4-negative 
5041:  117: PASS control: debug client refuses to run against a live service
5042:  118: RUN HARNESS: PASS
5043:  119: 
5044:  120: PASS control_wrong_assertion_rejected
5045:  121: REJECTED control-wrong-assertion ['client exited 1', 'assertion 1 fails on recomputation: {"after_action": 1, "path": "warehouse.availableCapacity", "equals": 60} actual=20.0']
5046:  122: PASS control: debug client refuses to run against a live service
5047:  123: RUN HARNESS: FAIL
5048:  124: 
5049:  125: PASS benchmark_runs_and_records
5050:  126: frames=14243 avg_fps=474.7 1%low=242.5 p99=3.68ms max=5.23ms stalls=0 adapter=NVIDIA GeForce GTX 1050 res=1920x1080
5051:  127: BENCH RECORDED (record-only): C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\phase4\bench-selftest.json
5052:  128: 
5053:  129: PASS control_missing_bench_scene_refused
5054:  130: BENCH FAILED TO RUN 4 {
5055:  131:   "error": "benchmark scene not found: res://harness/does_not_exist.tscn",
5056:  132:   "scene": "res://harness/does_not_exist.tscn"
5057:  133: }
5058:  134: 
5059:  135: PHASE 4 CHECK: PASS
5060: 
5061: exec
5062: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths=@('"'tools/check_completion.py','tools/test_check_completion.py'); foreach("'$p in $paths){ $p; $n=0; Get-Content -LiteralPath $p | ForEach-Object { $n++; '"'{0,4}: {1}' -f "'$n, $_ }}' in C:\Users\Disaster Recovery 4\restoration-world-r0
5063:  succeeded in 214ms:
5064: tools/check_completion.py
5065:    1: """Completion-record runner check. Rejects any scripted run whose record does not match its run file, or
5066:    2: does not match what the service itself recorded.
5067:    3: 
5068:    4: The client's own "passed" flags are NOT trusted. This checker recomputes every assertion from the
5069:    5: states and responses in the record, and cross-checks the record against independent service evidence
5070:    6: (GET /test/evidence: the service's accepted-command log, its permission-denial audit log, and its state).
5071:    7: 
5072:    8: Rejects when ANY of these hold:
5073:    9:   - the record has an error, is unreadable, or is missing a required field
5074:   10:   - run_id differs, or run_file_sha256 differs from the run file on disk
5075:   11:   - actions_run, len(commands_sent), len(responses) or len(states)-1 differ from the number of actions
5076:   12:   - assertions_run differs from the number of assertions; results do not list the run file's assertions in order
5077:   13:   - any assertion, recomputed here from the recorded states/responses, fails (whatever the record claims)
5078:   14:   - checkpoints_hit is not exactly the run file's checkpoints, in order
5079:   15:   - the client exited non-zero (when the exit code is supplied)
5080:   16:   - with service evidence: the service's state differs from the record's final state; the service's
5081:   17:     accepted-command log differs from [setup commands] + [commands the record says were accepted];
5082:   18:     or the service's denial audit differs from the commands the record says were denied
5083:   19: 
5084:   20: Usage: python tools/check_completion.py <run.json> <record.json> [<service-evidence.json>] [--client-exit N]
5085:   21: exit 0 = accepted, 1 = rejected
5086:   22: """
5087:   23: import hashlib
5088:   24: import json
5089:   25: import sys
5090:   26: 
5091:   27: REQUIRED = ["run_id", "run_file_sha256", "actions_run", "assertions_run", "assertions_passed", "checkpoints_hit",
5092:   28:             "results", "commands_sent", "responses", "states", "final_state"]
5093:   29: 
5094:   30: 
5095:   31: def _dig(state, path):
5096:   32:     cur = state
5097:   33:     for part in path.split("."):
5098:   34:         if not isinstance(cur, dict) or part not in cur:
5099:   35:             return None
5100:   36:         cur = cur[part]
5101:   37:     return cur
5102:   38: 
5103:   39: 
5104:   40: def _same(a, b):
5105:   41:     num = (int, float)
5106:   42:     if isinstance(a, num) and not isinstance(a, bool) and isinstance(b, num) and not isinstance(b, bool):
5107:   43:         return float(a) == float(b)
5108:   44:     return type(a) is type(b) and a == b
5109:   45: 
5110:   46: 
5111:   47: def evaluate(assertion, states, responses, actions_run):
5112:   48:     """Recompute one assertion. Returns (actual, passed)."""
5113:   49:     after = int(assertion.get("after_action", actions_run))
5114:   50:     if "path" in assertion:
5115:   51:         if not 0 <= after < len(states):
5116:   52:             return None, False
5117:   53:         actual = _dig(states[after], str(assertion["path"]))
5118:   54:     elif "response" in assertion:
5119:   55:         if not 1 <= after <= len(responses):
5120:   56:             return None, False
5121:   57:         actual = responses[after - 1].get(str(assertion["response"]))
5122:   58:     else:
5123:   59:         return None, False
5124:   60:     return actual, _same(actual, assertion.get("equals"))
5125:   61: 
5126:   62: 
5127:   63: def check(run_path, record_path, evidence_path=None, client_exit=None):
5128:   64:     problems = []
5129:   65:     with open(run_path, "rb") as f:
5130:   66:         raw = f.read()
5131:   67:     spec = json.loads(raw.decode("utf-8"))
5132:   68:     try:
5133:   69:         with open(record_path, encoding="utf-8") as f:
5134:   70:             rec = json.load(f)
5135:   71:     except (OSError, ValueError) as e:
5136:   72:         return [f"record unreadable: {e}"]
5137:   73:     if not isinstance(rec, dict):
5138:   74:         return ["record is not an object"]
5139:   75:     if "error" in rec:
5140:   76:         problems.append(f"run reported error: {rec['error']}")
5141:   77:     for k in REQUIRED:
5142:   78:         if k not in rec:
5143:   79:             problems.append(f"missing field: {k}")
5144:   80:     if problems:
5145:   81:         return problems
5146:   82:     # Recorded, but reported together with every other problem so the reasons are complete.
5147:   83:     exit_problem = [f"client exited {client_exit}"] if client_exit is not None and client_exit != 0 else []
5148:   84: 
5149:   85:     actions = spec.get("actions", [])
5150:   86:     assertions = spec.get("assertions", [])
5151:   87:     expected_cps = [c["name"] for c in spec.get("checkpoints", [])]
5152:   88:     n = len(actions)
5153:   89: 
5154:   90:     if rec["run_id"] != spec.get("run_id"):
5155:   91:         problems.append(f"run_id {rec['run_id']!r} != {spec.get('run_id')!r}")
5156:   92:     if str(rec["run_file_sha256"]).lower() != hashlib.sha256(raw).hexdigest():
5157:   93:         problems.append("run_file_sha256 does not match the run file on disk")
5158:   94:     if rec["actions_run"] != n:
5159:   95:         problems.append(f"actions_run {rec['actions_run']} != {n} in run file")
5160:   96:     if len(rec["commands_sent"]) != n or len(rec["responses"]) != n or len(rec["states"]) != n + 1:
5161:   97:         problems.append("commands_sent/responses/states lengths do not match the run file's actions")
5162:   98:     if rec["assertions_run"] != len(assertions):
5163:   99:         problems.append(f"assertions_run {rec['assertions_run']} != {len(assertions)} in run file")
5164:  100:     if list(rec["checkpoints_hit"]) != expected_cps:
5165:  101:         problems.append(f"checkpoints_hit {rec['checkpoints_hit']} != required {expected_cps}")
5166:  102:     results = rec["results"]
5167:  103:     if not isinstance(results, list) or [r.get("assertion") for r in results] != assertions:
5168:  104:         problems.append("results do not list the run file's assertions, in order")
5169:  105:     if problems:
5170:  106:         return problems + exit_problem
5171:  107:     problems.extend(exit_problem)
5172:  108: 
5173:  109:     # Raw actions must have been sent exactly as written.
5174:  110:     for i, action in enumerate(actions):
5175:  111:         if "raw" in action and rec["commands_sent"][i] != action["raw"]:
5176:  112:             problems.append(f"action {i + 1}: raw command sent differs from the run file")
5177:  113: 
5178:  114:     # Recompute every assertion; never trust the record's own pass flags.
5179:  115:     recomputed_pass = 0
5180:  116:     for i, a in enumerate(assertions):
5181:  117:         actual, ok = evaluate(a, rec["states"], rec["responses"], n)
5182:  118:         if ok:
5183:  119:             recomputed_pass += 1
5184:  120:         else:
5185:  121:             problems.append(f"assertion {i + 1} fails on recomputation: {json.dumps(a)} actual={json.dumps(actual)}")
5186:  122:         if not _same(results[i].get("actual"), actual) and not (results[i].get("actual") is None and actual is None):
5187:  123:             problems.append(f"assertion {i + 1}: record's actual {json.dumps(results[i].get('actual'))} != recomputed {json.dumps(actual)}")
5188:  124:     if rec["assertions_passed"] != recomputed_pass:
5189:  125:         problems.append(f"assertions_passed {rec['assertions_passed']} != recomputed {recomputed_pass}")
5190:  126:     if rec["states"][-1] != rec["final_state"]:
5191:  127:         problems.append("final_state differs from the last recorded state")
5192:  128: 
5193:  129:     if evidence_path:
5194:  130:         try:
5195:  131:             with open(evidence_path, encoding="utf-8") as f:
5196:  132:                 ev = json.load(f)
5197:  133:         except (OSError, ValueError) as e:
5198:  134:             return problems + [f"service evidence unreadable: {e}"]
5199:  135:         if ev.get("state") != rec["final_state"]:
5200:  136:             problems.append("service state differs from the record's final state")
5201:  137:         accepted = [c for c, r in zip(rec["commands_sent"], rec["responses"]) if r.get("status") == 200 and not r.get("replayed")]
5202:  138:         denied_ids = [c.get("id") if isinstance(c, dict) else None
5203:  139:                       for c, r in zip(rec["commands_sent"], rec["responses"]) if r.get("code") == "permission-denied"]
5204:  140:         events = ev.get("events", [])
5205:  141:         setup = [e for e in events if isinstance(e, dict) and str(e.get("id", "")).startswith("goto-")]
5206:  142:         if events != setup + accepted:
5207:  143:             problems.append("service accepted-command log differs from setup + commands the record says were accepted")
5208:  144:         # Each recorded state must carry exactly the history the service logged up to that point.
5209:  145:         count = len(setup)
5210:  146:         for i, state in enumerate(rec["states"]):
5211:  147:             if i > 0:
5212:  148:                 r = rec["responses"][i - 1]
5213:  149:                 if r.get("status") == 200 and not r.get("replayed"):
5214:  150:                     count += 1
5215:  151:             if not isinstance(state, dict) or state.get("history") != events[:count]:
5216:  152:                 problems.append(f"recorded state {i} history does not match the service log at that point")
5217:  153:                 break
5218:  154:         # The audit log is append-only across runs, so this run's denials must be its most recent entries.
5219:  155:         audit_ids = [a.get("commandId") for a in ev.get("audit", [])]
5220:  156:         if len(denied_ids) > len(audit_ids):
5221:  157:             problems.append("record claims more permission denials than the service audited")
5222:  158:         elif denied_ids and audit_ids[-len(denied_ids):] != denied_ids:
5223:  159:             problems.append("service denial audit does not match the commands the record says were denied")
5224:  160:     return problems
5225:  161: 
5226:  162: 
5227:  163: def main(argv):
5228:  164:     args = [a for a in argv[1:] if not a.startswith("--client-exit")]
5229:  165:     client_exit = None
5230:  166:     for a in argv[1:]:
5231:  167:         if a.startswith("--client-exit="):
5232:  168:             client_exit = int(a.split("=", 1)[1])
5233:  169:     if len(args) not in (2, 3):
5234:  170:         print(__doc__)
5235:  171:         return 2
5236:  172:     problems = check(args[0], args[1], args[2] if len(args) == 3 else None, client_exit)
5237:  173:     if problems:
5238:  174:         print("REJECTED")
5239:  175:         for p in problems:
5240:  176:             print(" -", p)
5241:  177:         return 1
5242:  178:     print("ACCEPTED")
5243:  179:     return 0
5244:  180: 
5245:  181: 
5246:  182: if __name__ == "__main__":
5247:  183:     sys.exit(main(sys.argv))
5248: tools/test_check_completion.py
5249:    1: """Tests for tools/check_completion.py. A consistent record is accepted; every kind of inconsistency
5250:    2: the checker can detect is rejected, including the review-P1 case (pass flags flipped on a failed run)."""
5251:    3: import copy
5252:    4: import hashlib
5253:    5: import json
5254:    6: import os
5255:    7: import sys
5256:    8: import tempfile
5257:    9: import unittest
5258:   10: 
5259:   11: sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
5260:   12: import check_completion as cc  # noqa: E402
5261:   13: 
5262:   14: SPEC = {
5263:   15:     "run_id": "t1",
5264:   16:     "actions": [{"type": "decide", "choice": "seek-support"}, {"raw": {"id": "x", "expectedRevision": 0, "type": "reflect"}, "actor": "intruder"}],
5265:   17:     "assertions": [{"after_action": 1, "path": "stage", "equals": "consequence"},
5266:   18:                    {"after_action": 2, "response": "code", "equals": "permission-denied"},
5267:   19:                    {"after_action": 2, "path": "revision", "equals": 1}],
5268:   20:     "checkpoints": [{"name": "start", "after_action": 0}, {"name": "end", "after_action": 2}],
5269:   21: }
5270:   22: DECIDE = {"id": "t1-1", "expectedRevision": 0, "type": "decide", "choice": "seek-support"}
5271:   23: RAW = {"id": "x", "expectedRevision": 0, "type": "reflect"}
5272:   24: S0 = {"stage": "briefing", "revision": 0, "history": []}
5273:   25: S1 = {"stage": "consequence", "revision": 1, "history": [DECIDE]}
5274:   26: 
5275:   27: 
5276:   28: class CheckCompletionTests(unittest.TestCase):
5277:   29:     def setUp(self):
5278:   30:         self.dir = tempfile.mkdtemp()
5279:   31:         self.run = os.path.join(self.dir, "run.json")
5280:   32:         raw = json.dumps(SPEC).encode("utf-8")
5281:   33:         with open(self.run, "wb") as f:
5282:   34:             f.write(raw)
5283:   35:         self.good = {
5284:   36:             "run_id": "t1", "run_file_sha256": hashlib.sha256(raw).hexdigest(), "actions_run": 2,
5285:   37:             "assertions_run": 3, "assertions_passed": 3, "checkpoints_hit": ["start", "end"],
5286:   38:             "results": [{"assertion": SPEC["assertions"][0], "actual": "consequence", "passed": True},
5287:   39:                         {"assertion": SPEC["assertions"][1], "actual": "permission-denied", "passed": True},
5288:   40:                         {"assertion": SPEC["assertions"][2], "actual": 1, "passed": True}],
5289:   41:             "commands_sent": [DECIDE, RAW],
5290:   42:             "responses": [{"status": 200, "code": "", "reason": "", "replayed": False},
5291:   43:                           {"status": 403, "code": "permission-denied", "reason": "unknown-actor", "replayed": False}],
5292:   44:             "states": [S0, S1, S1], "final_state": S1,
5293:   45:         }
5294:   46:         self.evidence = {"events": [DECIDE], "audit": [{"seq": 1, "actor": "intruder", "commandId": "x", "reason": "unknown-actor"}], "state": S1}
5295:   47: 
5296:   48:     def write(self, obj, name="rec.json"):
5297:   49:         p = os.path.join(self.dir, name)
5298:   50:         with open(p, "w", encoding="utf-8") as f:
5299:   51:             json.dump(obj, f)
5300:   52:         return p
5301:   53: 
5302:   54:     def problems(self, mutate=None, ev_mutate=None, exit_code=0):
5303:   55:         rec, ev = copy.deepcopy(self.good), copy.deepcopy(self.evidence)
5304:   56:         if mutate:
5305:   57:             mutate(rec)
5306:   58:         if ev_mutate:
5307:   59:             ev_mutate(ev)
5308:   60:         return cc.check(self.run, self.write(rec), self.write(ev, "ev.json"), exit_code)
5309:   61: 
5310:   62:     def test_consistent_record_accepted(self):
5311:   63:         self.assertEqual(self.problems(), [])
5312:   64: 
5313:   65:     def test_review_p1_case_flipped_pass_flags_rejected(self):
5314:   66:         def flip(r):  # a failed run whose flags say passed to "passed"
5315:   67:             r["states"][1] = dict(S1, stage="briefing")
5316:   68:             r["results"][0].update(actual="briefing", passed=True)
5317:   69:         self.assertTrue(self.problems(flip))
5318:   70: 
5319:   71:     def test_stripped_details_rejected(self):
5320:   72:         for key in ("results", "commands_sent", "responses", "states", "final_state"):
5321:   73:             self.assertTrue(self.problems(lambda r, k=key: r.pop(k)), key)
5322:   74:         self.assertTrue(self.problems(lambda r: r.update(results=[{"passed": True}] * 3)))
5323:   75: 
5324:   76:     def test_counts_and_checkpoints(self):
5325:   77:         self.assertTrue(self.problems(lambda r: r.update(actions_run=1)))
5326:   78:         self.assertTrue(self.problems(lambda r: r.update(assertions_passed=2)))
5327:   79:         self.assertTrue(self.problems(lambda r: r.update(checkpoints_hit=["end", "start"])))
5328:   80:         self.assertTrue(self.problems(lambda r: r.update(checkpoints_hit=["start"])))
5329:   81:         self.assertTrue(self.problems(lambda r: r["states"].pop()))
5330:   82: 
5331:   83:     def test_record_for_a_different_or_edited_file(self):
5332:   84:         self.assertTrue(self.problems(lambda r: r.update(run_file_sha256="0" * 64)))
5333:   85:         self.assertTrue(self.problems(lambda r: r.update(run_id="other")))
5334:   86: 
5335:   87:     def test_raw_command_must_be_sent_exactly(self):
5336:   88:         self.assertTrue(self.problems(lambda r: r["commands_sent"].__setitem__(1, dict(RAW, expectedRevision=1))))
5337:   89: 
5338:   90:     def test_client_exit_and_error(self):
5339:   91:         self.assertTrue(self.problems(exit_code=1))
5340:   92:         self.assertTrue(self.problems(lambda r: r.update(error="boom")))
5341:   93: 
5342:   94:     def test_record_must_match_service_evidence(self):
5343:   95:         self.assertTrue(self.problems(ev_mutate=lambda e: e.update(state=S0)))
5344:   96:         self.assertTrue(self.problems(ev_mutate=lambda e: e.update(events=[])))
5345:   97:         self.assertTrue(self.problems(ev_mutate=lambda e: e.update(audit=[])))
5346:   98:         self.assertTrue(self.problems(ev_mutate=lambda e: e["audit"][0].update(commandId="other")))
5347:   99:         self.assertTrue(self.problems(lambda r: r["states"].__setitem__(1, dict(S1, history=[]))))
5348:  100: 
5349:  101:     def test_unreadable_inputs(self):
5350:  102:         p = os.path.join(self.dir, "bad.json")
5351:  103:         with open(p, "w") as f:
5352:  104:             f.write("{not json")
5353:  105:         self.assertTrue(cc.check(self.run, p))
5354:  106:         self.assertTrue(cc.check(self.run, self.write(self.good), p))
5355:  107: 
5356:  108: 
5357:  109: if __name__ == "__main__":
5358:  110:     unittest.main()
5359: 
5360: exec
5361: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths=@('"'tools/run_harness.py','client/debug/run_executor.gd','client/harness/runs/p4-smoke.json','client/harness/runs/p4-negative.json','receipts/phase4/run-harness.json'); foreach("'$p in $paths){ $p; $n=0; Get-Content -LiteralPath $p | ForEach-Object { $n++; '"'{0,4}: {1}' -f "'$n, $_ }}' in C:\Users\Disaster Recovery 4\restoration-world-r0
5362:  succeeded in 211ms:
5363: tools/run_harness.py
5364:    1: """Run scripted harness runs end to end and check each completion record.
5365:    2: 
5366:    3: For each run file: start the ISOLATED TEST service (loopback), run the debug client headless with the
5367:    4: run file, then accept or reject the completion record with check_completion.py.
5368:    5: Also runs one control: the same client pointed at a LIVE service must refuse to run (privileged controls
5369:    6: target the isolated test service only).
5370:    7: 
5371:    8: Usage: python tools/run_harness.py [--service-dir D:\\ug-wt-rw-service] [--out receipts/phase4] run1.json ...
5372:    9: """
5373:   10: import argparse
5374:   11: import json
5375:   12: import os
5376:   13: import shutil
5377:   14: import subprocess
5378:   15: import sys
5379:   16: import time
5380:   17: import urllib.request
5381:   18: 
5382:   19: ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
5383:   20: CLIENT = os.path.join(ROOT, "client")
5384:   21: GODOT = shutil.which("godot_console") or "godot_console"
5385:   22: sys.path.insert(0, os.path.join(ROOT, "tools"))
5386:   23: import check_completion  # noqa: E402
5387:   24: 
5388:   25: 
5389:   26: def start_service(service_dir, mode, port):
5390:   27:     web = os.path.join(service_dir, "apps", "web")
5391:   28:     tsx = os.path.join(web, "node_modules", ".bin", "tsx.cmd")
5392:   29:     proc = subprocess.Popen([tsx, "src/lib/restoration-world/service/serve.ts", "--mode", mode, "--port", str(port)],
5393:   30:                             cwd=web, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True, shell=False)
5394:   31:     url = f"http://127.0.0.1:{port}"
5395:   32:     for _ in range(100):
5396:   33:         try:
5397:   34:             with urllib.request.urlopen(url + "/health", timeout=1) as r:
5398:   35:                 health = json.load(r)
5399:   36:                 if health.get("mode") == mode:
5400:   37:                     return proc, url
5401:   38:         except OSError:
5402:   39:             time.sleep(0.3)
5403:   40:     proc.kill()
5404:   41:     raise SystemExit(f"{mode} service did not start")
5405:   42: 
5406:   43: 
5407:   44: def stop(proc):
5408:   45:     subprocess.run(["taskkill", "/PID", str(proc.pid), "/T", "/F"], capture_output=True)
5409:   46: 
5410:   47: 
5411:   48: def run_client(run_file, record, service_url):
5412:   49:     args = [GODOT, "--headless", "--path", CLIENT, "--", f"--rw-run={run_file}", f"--rw-record={record}",
5413:   50:             f"--rw-test-service={service_url}"]
5414:   51:     return subprocess.run(args, capture_output=True, text=True, timeout=180)
5415:   52: 
5416:   53: 
5417:   54: def git_head(path):
5418:   55:     r = subprocess.run(["git", "-C", path, "rev-parse", "HEAD"], capture_output=True, text=True)
5419:   56:     return r.stdout.strip()
5420:   57: 
5421:   58: 
5422:   59: def main():
5423:   60:     ap = argparse.ArgumentParser()
5424:   61:     ap.add_argument("--service-dir", default=r"D:\ug-wt-rw-service")
5425:   62:     ap.add_argument("--out", default=os.path.join(ROOT, "receipts", "phase4"))
5426:   63:     ap.add_argument("runs", nargs="+")
5427:   64:     a = ap.parse_args()
5428:   65:     a.out = os.path.abspath(a.out)  # Godot resolves relative paths differently; always pass absolute ones.
5429:   66:     os.makedirs(a.out, exist_ok=True)
5430:   67:     summary = {"client_commit": git_head(ROOT), "service_commit": git_head(a.service_dir), "runs": {}}
5431:   68:     ok_all = True
5432:   69: 
5433:   70:     proc, url = start_service(a.service_dir, "test", 8788)
5434:   71:     try:
5435:   72:         for run_file in a.runs:
5436:   73:             run_file = os.path.abspath(run_file)
5437:   74:             name = os.path.splitext(os.path.basename(run_file))[0]
5438:   75:             record = os.path.join(a.out, f"{name}.record.json")
5439:   76:             if os.path.exists(record):
5440:   77:                 os.remove(record)
5441:   78:             # Fresh service state per run comes from the run's own setup (goto), via ordinary commands.
5442:   79:             r = run_client(run_file, record, url)
5443:   80:             # Independent evidence, fetched by the harness (not the client) straight from the service.
5444:   81:             evidence = os.path.join(a.out, f"{name}.service-evidence.json")
5445:   82:             with urllib.request.urlopen(url + "/test/evidence", timeout=5) as resp, open(evidence, "wb") as f:
5446:   83:                 f.write(resp.read())
5447:   84:             problems = (check_completion.check(run_file, record, evidence, r.returncode)
5448:   85:                         if os.path.exists(record) else ["no record written"])
5449:   86:             accepted = not problems
5450:   87:             ok_all &= accepted
5451:   88:             summary["runs"][name] = {"client_exit": r.returncode, "accepted": accepted, "problems": problems}
5452:   89:             print(("ACCEPTED " if accepted else "REJECTED ") + name, problems or "")
5453:   90:     finally:
5454:   91:         stop(proc)
5455:   92: 
5456:   93:     # Control: a live service must be refused by the debug client (exit 2, error recorded).
5457:   94:     proc, url = start_service(a.service_dir, "live", 8789)
5458:   95:     try:
5459:   96:         record = os.path.join(a.out, "control-live-service.record.json")
5460:   97:         r = run_client(os.path.abspath(a.runs[0]), record, url)
5461:   98:         rec = json.load(open(record, encoding="utf-8")) if os.path.exists(record) else {}
5462:   99:         refused = r.returncode == 2 and "not the isolated test service" in str(rec.get("error", ""))
5463:  100:         ok_all &= refused
5464:  101:         summary["control_live_service_refused"] = refused
5465:  102:         print(("PASS " if refused else "FAIL ") + "control: debug client refuses to run against a live service")
5466:  103:     finally:
5467:  104:         stop(proc)
5468:  105: 
5469:  106:     summary["verdict"] = "PASS" if ok_all else "FAIL"
5470:  107:     with open(os.path.join(a.out, "run-harness.json"), "w", encoding="utf-8") as f:
5471:  108:         json.dump(summary, f, indent=2)
5472:  109:     print("RUN HARNESS:", summary["verdict"])
5473:  110:     return 0 if ok_all else 1
5474:  111: 
5475:  112: 
5476:  113: if __name__ == "__main__":
5477:  114:     sys.exit(main())
5478: client/debug/run_executor.gd
5479:    1: extends Node
5480:    2: ## Scripted run executor. DEBUG HARNESS BUILDS ONLY (lives under res://debug/).
5481:    3: ## Reads a run file, prepares the isolated test service, sends each action as an ORDINARY command
5482:    4: ## (the service applies every rule), evaluates assertions against the state the service returns,
5483:    5: ## and writes a completion record. tools/check_completion.py then rejects any record whose counts,
5484:    6: ## checkpoints or file hash do not match the run file.
5485:    7: ##
5486:    8: ## Run file shape (JSON):
5487:    9: ## {"run_id": "...", "setup": {"goto": "briefing"},
5488:   10: ##  "actions": [{"type": "decide", "choice": "seek-support"} | {"type": "reflect"} | {"type": "complete"}
5489:   11: ##              | {"raw": {...}}   (send exactly this payload, for negative tests)
5490:   12: ##              optional "actor": "<id>" sends as another identity; "" sends none (negative tests)],
5491:   13: ##  "assertions": [{"after_action": 1, "path": "stage", "equals": "consequence"}
5492:   14: ##                 | {"after_action": 1, "response": "status", "equals": 409}],
5493:   15: ##  "checkpoints": [{"name": "after-decide", "after_action": 1}]}
5494:   16: 
5495:   17: var _record := {}
5496:   18: 
5497:   19: 
5498:   20: func run(run_file: String, record_path: String) -> void:
5499:   21: 	var exit_code := await _run(run_file, record_path)
5500:   22: 	get_tree().quit(exit_code)
5501:   23: 
5502:   24: 
5503:   25: func _run(run_file: String, record_path: String) -> int:
5504:   26: 	var text := FileAccess.get_file_as_string(run_file)
5505:   27: 	var spec: Variant = JSON.parse_string(text)
5506:   28: 	if typeof(spec) != TYPE_DICTIONARY:
5507:   29: 		return _fail(record_path, "run file is not a JSON object")
5508:   30: 	var console: Node = get_node_or_null("/root/DebugConsole")
5509:   31: 	if console == null:
5510:   32: 		await get_tree().process_frame
5511:   33: 		console = get_node_or_null("/root/DebugConsole")
5512:   34: 	if console == null:
5513:   35: 		return _fail(record_path, "DebugConsole not present")
5514:   36: 	if not await console.is_test_service():
5515:   37: 		return _fail(record_path, "service is not the isolated test service")
5516:   38: 
5517:   39: 	var client := RWServiceClient.new(console.test_service_url)
5518:   40: 	add_child(client)
5519:   41: 	var setup: Dictionary = spec.get("setup", {})
5520:   42: 	var prep: Dictionary = await console.goto_stage(String(setup.get("goto", "briefing")))
5521:   43: 	if not prep.ok:
5522:   44: 		return _fail(record_path, "setup failed: %s" % JSON.stringify(prep.body))
5523:   45: 	await client.refresh()
5524:   46: 
5525:   47: 	var actions: Array = spec.get("actions", [])
5526:   48: 	var assertions: Array = spec.get("assertions", [])
5527:   49: 	var checkpoints: Array = spec.get("checkpoints", [])
5528:   50: 	var responses: Array = []
5529:   51: 	var commands_sent: Array = []
5530:   52: 	var states: Array = [client.state.duplicate(true)]
5531:   53: 	var checkpoints_hit: Array = []
5532:   54: 	var actions_run := 0
5533:   55: 	var run_id := String(spec.get("run_id", "run"))
5534:   56: 
5535:   57: 	_hit_checkpoints(checkpoints, 0, checkpoints_hit)
5536:   58: 	for i in actions.size():
5537:   59: 		var action: Dictionary = actions[i]
5538:   60: 		var command: Dictionary
5539:   61: 		if action.has("raw"):
5540:   62: 			command = action.raw
5541:   63: 		else:
5542:   64: 			var id := "%s-%d" % [run_id, i + 1]
5543:   65: 			match String(action.get("type", "")):
5544:   66: 				RWTypes.COMMANDTYPE_DECIDE:
5545:   67: 					command = RWTypes.decide(id, client.revision(), String(action.get("choice", "")))
5546:   68: 				RWTypes.COMMANDTYPE_REFLECT:
5547:   69: 					command = RWTypes.reflect(id, client.revision())
5548:   70: 				RWTypes.COMMANDTYPE_COMPLETE:
5549:   71: 					command = RWTypes.complete(id, client.revision())
5550:   72: 				_:
5551:   73: 					command = action
5552:   74: 		var response: Dictionary = await client.send(command, action.get("actor", null))
5553:   75: 		var body: Variant = response.body
5554:   76: 		var is_dict := typeof(body) == TYPE_DICTIONARY
5555:   77: 		commands_sent.append(command)
5556:   78: 		responses.append({
5557:   79: 			"status": response.status,
5558:   80: 			"code": String(body.get("code", "")) if is_dict else "",
5559:   81: 			"reason": String(body.get("reason", "")) if is_dict else "",
5560:   82: 			"replayed": bool(body.get("replayed", false)) if is_dict else false,
5561:   83: 		})
5562:   84: 		await client.refresh()
5563:   85: 		states.append(client.state.duplicate(true))
5564:   86: 		actions_run += 1
5565:   87: 		_hit_checkpoints(checkpoints, actions_run, checkpoints_hit)
5566:   88: 
5567:   89: 	var assertions_run := 0
5568:   90: 	var assertions_passed := 0
5569:   91: 	var results: Array = []
5570:   92: 	for a in assertions:
5571:   93: 		assertions_run += 1
5572:   94: 		var after := int(a.get("after_action", actions_run))
5573:   95: 		var actual: Variant = null
5574:   96: 		if a.has("path"):
5575:   97: 			actual = _dig(states[clampi(after, 0, states.size() - 1)], String(a.path))
5576:   98: 		elif a.has("response") and after >= 1 and after <= responses.size():
5577:   99: 			actual = responses[after - 1].get(String(a.response))
5578:  100: 		var passed := _same(actual, a.get("equals"))
5579:  101: 		if passed:
5580:  102: 			assertions_passed += 1
5581:  103: 		results.append({"assertion": a, "actual": actual, "passed": passed})
5582:  104: 
5583:  105: 	_record = {
5584:  106: 		"run_id": run_id,
5585:  107: 		"run_file_sha256": FileAccess.get_sha256(run_file),
5586:  108: 		"actions_run": actions_run,
5587:  109: 		"assertions_run": assertions_run,
5588:  110: 		"assertions_passed": assertions_passed,
5589:  111: 		"checkpoints_hit": checkpoints_hit,
5590:  112: 		"results": results,
5591:  113: 		"commands_sent": commands_sent,
5592:  114: 		"responses": responses,
5593:  115: 		"states": states,
5594:  116: 		"final_state": client.state,
5595:  117: 		"godot_version": Engine.get_version_info().string,
5596:  118: 		"debug_build": OS.is_debug_build(),
5597:  119: 	}
5598:  120: 	_write(record_path)
5599:  121: 	return 0 if assertions_passed == assertions_run else 1
5600:  122: 
5601:  123: 
5602:  124: func _hit_checkpoints(checkpoints: Array, after: int, hit: Array) -> void:
5603:  125: 	for c in checkpoints:
5604:  126: 		if int(c.get("after_action", -1)) == after:
5605:  127: 			hit.append(String(c.get("name", "")))
5606:  128: 
5607:  129: 
5608:  130: func _dig(state: Variant, path: String) -> Variant:
5609:  131: 	var cur: Variant = state
5610:  132: 	for part in path.split("."):
5611:  133: 		if typeof(cur) != TYPE_DICTIONARY or not (cur as Dictionary).has(part):
5612:  134: 			return null
5613:  135: 		cur = cur[part]
5614:  136: 	return cur
5615:  137: 
5616:  138: 
5617:  139: func _same(a: Variant, b: Variant) -> bool:
5618:  140: 	if (typeof(a) == TYPE_INT or typeof(a) == TYPE_FLOAT) and (typeof(b) == TYPE_INT or typeof(b) == TYPE_FLOAT):
5619:  141: 		return float(a) == float(b)
5620:  142: 	return typeof(a) == typeof(b) and a == b
5621:  143: 
5622:  144: 
5623:  145: func _fail(record_path: String, reason: String) -> int:
5624:  146: 	_record = {"error": reason, "actions_run": 0, "assertions_run": 0, "assertions_passed": 0, "checkpoints_hit": []}
5625:  147: 	_write(record_path)
5626:  148: 	push_error(reason)
5627:  149: 	return 2
5628:  150: 
5629:  151: 
5630:  152: func _write(record_path: String) -> void:
5631:  153: 	if record_path == "":
5632:  154: 		print(JSON.stringify(_record))
5633:  155: 		return
5634:  156: 	var f := FileAccess.open(record_path, FileAccess.WRITE)
5635:  157: 	f.store_string(JSON.stringify(_record, "  "))
5636:  158: 	f.close()
5637: client/harness/runs/p4-smoke.json
5638:    1: {
5639:    2:   "run_id": "p4-smoke",
5640:    3:   "purpose": "Phase 4 harness self-test: ordinary commands through the isolated test service, happy path.",
5641:    4:   "setup": {"goto": "briefing"},
5642:    5:   "actions": [
5643:    6:     {"type": "decide", "choice": "seek-support"},
5644:    7:     {"type": "reflect"},
5645:    8:     {"type": "complete"}
5646:    9:   ],
5647:   10:   "assertions": [
5648:   11:     {"after_action": 0, "path": "stage", "equals": "briefing"},
5649:   12:     {"after_action": 1, "response": "status", "equals": 200},
5650:   13:     {"after_action": 1, "path": "stage", "equals": "consequence"},
5651:   14:     {"after_action": 1, "path": "warehouse.availableCapacity", "equals": 60},
5652:   15:     {"after_action": 1, "path": "consequence.kind", "equals": "support-requested"},
5653:   16:     {"after_action": 2, "path": "progression.reflections", "equals": 1},
5654:   17:     {"after_action": 3, "path": "stage", "equals": "complete"},
5655:   18:     {"after_action": 3, "path": "revision", "equals": 3},
5656:   19:     {"after_action": 3, "path": "professionalEvidence", "equals": "not-assessed"},
5657:   20:     {"after_action": 3, "path": "source", "equals": "simulation"}
5658:   21:   ],
5659:   22:   "checkpoints": [
5660:   23:     {"name": "start", "after_action": 0},
5661:   24:     {"name": "after-decide", "after_action": 1},
5662:   25:     {"name": "end", "after_action": 3}
5663:   26:   ]
5664:   27: }
5665: client/harness/runs/p4-negative.json
5666:    1: {
5667:    2:   "run_id": "p4-negative",
5668:    3:   "purpose": "Phase 4 negative tests: normal commands sent from the client are still checked by the service (permission, shape, stage, revision, id).",
5669:    4:   "setup": {"goto": "briefing"},
5670:    5:   "actions": [
5671:    6:     {"raw": {"id": "neg-actor", "expectedRevision": 0, "type": "decide", "choice": "seek-support"}, "actor": "unknown-person"},
5672:    7:     {"raw": {"id": "neg-noactor", "expectedRevision": 0, "type": "decide", "choice": "seek-support"}, "actor": ""},
5673:    8:     {"raw": {"id": "neg-effect", "expectedRevision": 0, "type": "decide", "choice": "seek-support", "availableCapacity": 100}},
5674:    9:     {"raw": {"id": "neg-stage", "expectedRevision": 0, "type": "complete"}},
5675:   10:     {"raw": {"id": "neg-state", "expectedRevision": 0, "type": "decide", "choice": "seek-support", "state": {"stage": "complete"}}},
5676:   11:     {"type": "decide", "choice": "rush-response"},
5677:   12:     {"raw": {"id": "neg-stale", "expectedRevision": 0, "type": "reflect"}},
5678:   13:     {"raw": {"id": "p4-negative-6", "expectedRevision": 0, "type": "decide", "choice": "seek-support"}}
5679:   14:   ],
5680:   15:   "assertions": [
5681:   16:     {"after_action": 1, "response": "status", "equals": 403},
5682:   17:     {"after_action": 1, "response": "code", "equals": "permission-denied"},
5683:   18:     {"after_action": 1, "response": "reason", "equals": "unknown-actor"},
5684:   19:     {"after_action": 2, "response": "status", "equals": 403},
5685:   20:     {"after_action": 2, "path": "revision", "equals": 0},
5686:   21:     {"after_action": 3, "response": "status", "equals": 400},
5687:   22:     {"after_action": 3, "response": "code", "equals": "invalid-command"},
5688:   23:     {"after_action": 3, "path": "revision", "equals": 0},
5689:   24:     {"after_action": 4, "response": "code", "equals": "invalid-stage"},
5690:   25:     {"after_action": 5, "response": "code", "equals": "invalid-command"},
5691:   26:     {"after_action": 5, "path": "stage", "equals": "briefing"},
5692:   27:     {"after_action": 6, "path": "warehouse.availableCapacity", "equals": 20},
5693:   28:     {"after_action": 6, "path": "consequence.kind", "equals": "work-stopped"},
5694:   29:     {"after_action": 7, "response": "status", "equals": 409},
5695:   30:     {"after_action": 7, "response": "code", "equals": "stale-revision"},
5696:   31:     {"after_action": 8, "response": "code", "equals": "id-conflict"},
5697:   32:     {"after_action": 8, "path": "revision", "equals": 1}
5698:   33:   ],
5699:   34:   "checkpoints": [
5700:   35:     {"name": "start", "after_action": 0},
5701:   36:     {"name": "end", "after_action": 8}
5702:   37:   ]
5703:   38: }
5704: receipts/phase4/run-harness.json
5705:    1: {
5706:    2:   "client_commit": "cf7f0c5b3106cf061f4d4cb32302ebb34c84131f",
5707:    3:   "service_commit": "427c138bcf44aa819c3e0727cf3963574ac1a400",
5708:    4:   "runs": {
5709:    5:     "p4-smoke": {
5710:    6:       "client_exit": 0,
5711:    7:       "accepted": true,
5712:    8:       "problems": []
5713:    9:     },
5714:   10:     "p4-negative": {
5715:   11:       "client_exit": 0,
5716:   12:       "accepted": true,
5717:   13:       "problems": []
5718:   14:     }
5719:   15:   },
5720:   16:   "control_live_service_refused": true,
5721:   17:   "verdict": "PASS"
5722:   18: }
5723: 
5724: codex
5725: The permission, scene-loading and stale-types checks now address the original P1 defects. The completion checker also rejects flipped pass flags, but in-memory tests found it can still accept a record for different declared actions or fabricated intermediate values while the service evidence stays unchanged. I���?Tm checking the remaining controls and narrowing the findings.
5726: exec
5727: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths=@('"'client/harness/benchmark.gd','tools/bench.py','tools/bench_config.json','tools/check_types.py','receipts/phase4/bench-selftest.json'); foreach("'$p in $paths){ $p; $n=0; Get-Content -LiteralPath $p | ForEach-Object { $n++; '"'{0,4}: {1}' -f "'$n, $_ }}' in C:\Users\Disaster Recovery 4\restoration-world-r0
5728:  succeeded in 237ms:
5729: client/harness/benchmark.gd
5730:    1: extends Node
5731:    2: ## Live wall-clock performance benchmark (not Movie Maker). Settings are fixed in advance and
5732:    3: ## recorded with the result. Pass/fail is NOT decided here: tools/bench.py compares against the
5733:    4: ## thresholds stated in tools/bench_config.json (record-only until L22, per LEVEL_MANIFEST PRF-22).
5734:    5: ##
5735:    6: ## Args: --rw-bench=<out.json> [--rw-bench-scene=<res path>] [--rw-bench-warmup=60] [--rw-bench-duration=300]
5736:    7: ##       [--rw-bench-stall-ms=100] [--rw-bench-width=1920 --rw-bench-height=1080]
5737:    8: 
5738:    9: const DEFAULT_SCENE := "res://harness/bench_scene.tscn"
5739:   10: 
5740:   11: var _out := ""
5741:   12: var _warmup_s := 60.0
5742:   13: var _duration_s := 300.0
5743:   14: var _stall_ms := 100.0
5744:   15: var _started_us := 0
5745:   16: var _last_us := 0
5746:   17: var _frames_ms: PackedFloat64Array = PackedFloat64Array()
5747:   18: var _measuring := false
5748:   19: var _done := false
5749:   20: var _scene_path := ""
5750:   21: var _scene_verified := false
5751:   22: 
5752:   23: 
5753:   24: func run(out_path: String) -> void:
5754:   25: 	_out = out_path
5755:   26: 	var boot: GDScript = load("res://core/boot.gd")
5756:   27: 	_warmup_s = float(_arg(boot, "--rw-bench-warmup=", "60"))
5757:   28: 	_duration_s = float(_arg(boot, "--rw-bench-duration=", "300"))
5758:   29: 	_stall_ms = float(_arg(boot, "--rw-bench-stall-ms=", "100"))
5759:   30: 	var w := int(_arg(boot, "--rw-bench-width=", "1920"))
5760:   31: 	var h := int(_arg(boot, "--rw-bench-height=", "1080"))
5761:   32: 	DisplayServer.window_set_vsync_mode(DisplayServer.VSYNC_DISABLED)
5762:   33: 	Engine.max_fps = 0
5763:   34: 	DisplayServer.window_set_size(Vector2i(w, h))
5764:   35: 	_scene_path = _arg(boot, "--rw-bench-scene=", DEFAULT_SCENE)
5765:   36: 	# Refuse to measure anything but the requested scene (review P1 finding 3).
5766:   37: 	if not ResourceLoader.exists(_scene_path):
5767:   38: 		_error("benchmark scene not found: %s" % _scene_path)
5768:   39: 		return
5769:   40: 	var err := get_tree().change_scene_to_file(_scene_path)
5770:   41: 	if err != OK:
5771:   42: 		_error("benchmark scene failed to load: %s (error %d)" % [_scene_path, err])
5772:   43: 		return
5773:   44: 	_started_us = Time.get_ticks_usec()
5774:   45: 	_last_us = _started_us
5775:   46: 	process_priority = -1000
5776:   47: 
5777:   48: 
5778:   49: func _process(_delta: float) -> void:
5779:   50: 	if _out == "" or _done:
5780:   51: 		return
5781:   52: 	var now := Time.get_ticks_usec()
5782:   53: 	var elapsed_s := float(now - _started_us) / 1_000_000.0
5783:   54: 	if not _scene_verified:
5784:   55: 		var current := get_tree().current_scene
5785:   56: 		if current != null:
5786:   57: 			if current.scene_file_path != _scene_path:
5787:   58: 				_error("running scene %s is not the requested %s" % [current.scene_file_path, _scene_path])
5788:   59: 				return
5789:   60: 			_scene_verified = true
5790:   61: 		elif elapsed_s > 10.0:
5791:   62: 			_error("benchmark scene never became current: %s" % _scene_path)
5792:   63: 			return
5793:   64: 	if not _measuring:
5794:   65: 		if not _scene_verified:
5795:   66: 			_last_us = now
5796:   67: 			return
5797:   68: 		if elapsed_s >= _warmup_s:
5798:   69: 			_measuring = true
5799:   70: 			_started_us = now
5800:   71: 		_last_us = now
5801:   72: 		return
5802:   73: 	_frames_ms.append(float(now - _last_us) / 1000.0)
5803:   74: 	_last_us = now
5804:   75: 	if elapsed_s >= _duration_s:
5805:   76: 		_finish(elapsed_s)
5806:   77: 
5807:   78: 
5808:   79: func _finish(measured_s: float) -> void:
5809:   80: 	_done = true
5810:   81: 	var sorted := _frames_ms.duplicate()
5811:   82: 	sorted.sort()
5812:   83: 	var n := sorted.size()
5813:   84: 	var total_ms := 0.0
5814:   85: 	for v in sorted:
5815:   86: 		total_ms += v
5816:   87: 	var worst_count := maxi(1, int(ceil(n * 0.01)))
5817:   88: 	var worst_total := 0.0
5818:   89: 	for i in range(n - worst_count, n):
5819:   90: 		worst_total += sorted[i]
5820:   91: 	var stalls := 0
5821:   92: 	for v in sorted:
5822:   93: 		if v > _stall_ms:
5823:   94: 			stalls += 1
5824:   95: 	var vp := get_viewport().get_visible_rect().size
5825:   96: 	var report := {
5826:   97: 		"method": "live wall-clock frame times (Time.get_ticks_usec per frame), vsync off, uncapped",
5827:   98: 		"scene": _scene_path,
5828:   99: 		"scene_verified_running": _scene_verified,
5829:  100: 		"warmup_s": _warmup_s,
5830:  101: 		"duration_s": _duration_s,
5831:  102: 		"measured_s": measured_s,
5832:  103: 		"frames": n,
5833:  104: 		"avg_fps": (n / (total_ms / 1000.0)) if total_ms > 0.0 else 0.0,
5834:  105: 		"avg_frame_ms": (total_ms / n) if n > 0 else 0.0,
5835:  106: 		"one_percent_low_fps": (1000.0 / (worst_total / worst_count)) if worst_total > 0.0 else 0.0,
5836:  107: 		"p99_frame_ms": sorted[clampi(int(ceil(n * 0.99)) - 1, 0, n - 1)] if n > 0 else 0.0,
5837:  108: 		"max_frame_ms": sorted[n - 1] if n > 0 else 0.0,
5838:  109: 		"stall_threshold_ms": _stall_ms,
5839:  110: 		"stalls": stalls,
5840:  111: 		"settings": {
5841:  112: 			"resolution": "%dx%d" % [int(vp.x), int(vp.y)],
5842:  113: 			"renderer": String(ProjectSettings.get_setting("rendering/renderer/rendering_method")),
5843:  114: 			"vsync": "disabled",
5844:  115: 			"debug_build": OS.is_debug_build(),
5845:  116: 			"adapter": RenderingServer.get_video_adapter_name(),
5846:  117: 			"driver": RenderingServer.get_current_rendering_driver_name(),
5847:  118: 			"godot_version": Engine.get_version_info().string,
5848:  119: 		},
5849:  120: 	}
5850:  121: 	var f := FileAccess.open(_out, FileAccess.WRITE)
5851:  122: 	f.store_string(JSON.stringify(report, "  "))
5852:  123: 	f.close()
5853:  124: 	get_tree().quit(0)
5854:  125: 
5855:  126: 
5856:  127: func _error(reason: String) -> void:
5857:  128: 	_done = true
5858:  129: 	push_error(reason)
5859:  130: 	var f := FileAccess.open(_out, FileAccess.WRITE)
5860:  131: 	f.store_string(JSON.stringify({"error": reason, "scene": _scene_path}, "  "))
5861:  132: 	f.close()
5862:  133: 	get_tree().quit(4)
5863:  134: 
5864:  135: 
5865:  136: static func _arg(boot: GDScript, prefix: String, fallback: String) -> String:
5866:  137: 	var v: String = boot.user_arg(prefix)
5867:  138: 	return v if v != "" else fallback
5868: tools/bench.py
5869:    1: """Live performance benchmark wrapper (separate from filming; Movie Maker is never used for performance).
5870:    2: 
5871:    3: Runs the EXPORTED PLAYER build in a real window (rendering is required), with the settings in
5872:    4: tools/bench_config.json stated in advance, and records the result. Before L22 the result is record-only.
5873:    5: 
5874:    6: Usage: python tools/bench.py [--warmup 60] [--duration 300] [--scene res://harness/bench_scene.tscn] [--label name]
5875:    7: """
5876:    8: import argparse
5877:    9: import json
5878:   10: import os
5879:   11: import subprocess
5880:   12: import sys
5881:   13: 
5882:   14: ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
5883:   15: EXE = os.path.join(ROOT, "build", "player", "RestorationWorld.exe")
5884:   16: 
5885:   17: 
5886:   18: def evaluate(report, cfg):
5887:   19:     t = cfg["thresholds"]
5888:   20:     checks = {
5889:   21:         "avg_fps": report["avg_fps"] >= t["avg_fps_min"],
5890:   22:         "one_percent_low_fps": report["one_percent_low_fps"] >= t["one_percent_low_fps_min"],
5891:   23:     }
5892:   24:     if t.get("allowed_stalls") is not None:
5893:   25:         checks["stalls"] = report["stalls"] <= t["allowed_stalls"]
5894:   26:     return checks
5895:   27: 
5896:   28: 
5897:   29: def main():
5898:   30:     cfg = json.load(open(os.path.join(ROOT, "tools", "bench_config.json"), encoding="utf-8"))
5899:   31:     s = cfg["settings"]
5900:   32:     ap = argparse.ArgumentParser()
5901:   33:     ap.add_argument("--warmup", type=float, default=s["warmup_s"])
5902:   34:     ap.add_argument("--duration", type=float, default=s["duration_s"])
5903:   35:     ap.add_argument("--scene", default="res://harness/bench_scene.tscn")
5904:   36:     ap.add_argument("--label", default="bench")
5905:   37:     ap.add_argument("--out", default=os.path.join(ROOT, "receipts", "phase4"))
5906:   38:     a = ap.parse_args()
5907:   39:     os.makedirs(a.out, exist_ok=True)
5908:   40:     report_path = os.path.join(a.out, f"{a.label}.json")
5909:   41:     if os.path.exists(report_path):
5910:   42:         os.remove(report_path)
5911:   43:     args = [EXE, "--", f"--rw-bench={report_path}", f"--rw-bench-scene={a.scene}", f"--rw-bench-warmup={a.warmup}",
5912:   44:             f"--rw-bench-duration={a.duration}", f"--rw-bench-stall-ms={cfg['thresholds']['stall_threshold_ms']}",
5913:   45:             f"--rw-bench-width={s['width']}", f"--rw-bench-height={s['height']}"]
5914:   46:     r = subprocess.run(args, capture_output=True, text=True, timeout=a.warmup + a.duration + 120)
5915:   47:     if r.returncode != 0 or not os.path.exists(report_path):
5916:   48:         detail = open(report_path, encoding="utf-8").read() if os.path.exists(report_path) else r.stderr[-1500:]
5917:   49:         print("BENCH FAILED TO RUN", r.returncode, detail)
5918:   50:         return 1
5919:   51:     report = json.load(open(report_path, encoding="utf-8"))
5920:   52:     if "error" in report or report.get("scene") != a.scene or report.get("scene_verified_running") is not True:
5921:   53:         print("BENCH REFUSED: did not measure the requested scene:", report.get("error", report.get("scene")))
5922:   54:         return 1
5923:   55:     report["thresholds_stated_in_advance"] = cfg["thresholds"]
5924:   56:     report["evaluation"] = {"mode": "record-only (before L22)", "would_pass": evaluate(report, cfg)}
5925:   57:     with open(report_path, "w", encoding="utf-8") as f:
5926:   58:         json.dump(report, f, indent=2)
5927:   59:     print(f"frames={report['frames']} avg_fps={report['avg_fps']:.1f} 1%low={report['one_percent_low_fps']:.1f} "
5928:   60:           f"p99={report['p99_frame_ms']:.2f}ms max={report['max_frame_ms']:.2f}ms stalls={report['stalls']} "
5929:   61:           f"adapter={report['settings']['adapter']} res={report['settings']['resolution']}")
5930:   62:     print("BENCH RECORDED (record-only):", report_path)
5931:   63:     return 0
5932:   64: 
5933:   65: 
5934:   66: if __name__ == "__main__":
5935:   67:     sys.exit(main())
5936: tools/bench_config.json
5937:    1: {
5938:    2:   "source": "LEVEL_MANIFEST v0.5, PRF-22 (proposed; pending founder confirmation)",
5939:    3:   "pass_condition_applies_from": "L22",
5940:    4:   "before_L22": "record-only: numbers are recorded, never used as a pass or fail",
5941:    5:   "settings": {"width": 1920, "height": 1080, "vsync": "disabled", "fps_cap": "none", "build": "exported player (release)", "warmup_s": 60, "duration_s": 300},
5942:    6:   "settings_note": "Quality presets (PRF-22 'medium') do not exist yet; they are L22 work. Until then the project's default render settings are used and every applied setting is recorded in each report.",
5943:    7:   "thresholds": {"avg_fps_min": 60, "one_percent_low_fps_min": 45, "stall_threshold_ms": 100, "allowed_stalls": null},
5944:    8:   "open": "allowed_stalls is not yet stated; founder to confirm with PRF-22 (review D3 note 5)"
5945:    9: }
5946: tools/check_types.py
5947:    1: """Fail if client/core/rw_types.gd differs in ANY byte (line endings aside) from what the generator produces
5948:    2: now from world.schema.json and the service constants. Comparing the whole file, not just the embedded
5949:    3: schema hash, catches a hand-edited value even when the hash line is untouched (review P1 finding 4).
5950:    4: 
5951:    5: Usage: python tools/check_types.py [--service-dir D:\\ug-wt-rw-service]"""
5952:    6: import argparse
5953:    7: import os
5954:    8: import subprocess
5955:    9: import sys
5956:   10: import tempfile
5957:   11: 
5958:   12: ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
5959:   13: 
5960:   14: 
5961:   15: def main():
5962:   16:     ap = argparse.ArgumentParser()
5963:   17:     ap.add_argument("--service-dir", default=r"D:\ug-wt-rw-service")
5964:   18:     ap.add_argument("--types", default=os.path.join(ROOT, "client", "core", "rw_types.gd"),
5965:   19:                     help="file to check (the control run points this at a edited copy)")
5966:   20:     a = ap.parse_args()
5967:   21:     web = os.path.join(a.service_dir, "apps", "web")
5968:   22:     fd, fresh = tempfile.mkstemp(suffix=".gd")
5969:   23:     os.close(fd)
5970:   24:     try:
5971:   25:         r = subprocess.run([os.path.join(web, "node_modules", ".bin", "tsx.cmd"), "src/lib/restoration-world/schema/gen-gdscript.ts", fresh],
5972:   26:                            cwd=web, capture_output=True, text=True, timeout=120)
5973:   27:         if r.returncode != 0:
5974:   28:             print("GENERATOR FAILED:", r.stderr[-1000:])
5975:   29:             return 1
5976:   30:         want = open(fresh, encoding="utf-8").read().replace("\r\n", "\n")
5977:   31:     finally:
5978:   32:         os.remove(fresh)
5979:   33:     have = open(a.types, encoding="utf-8").read().replace("\r\n", "\n")
5980:   34:     if have != want:
5981:   35:         for i, (x, y) in enumerate(zip(have.splitlines(), want.splitlines()), 1):
5982:   36:             if x != y:
5983:   37:                 print(f"STALE TYPES at line {i}:\n  have: {x}\n  want: {y}")
5984:   38:                 break
5985:   39:         else:
5986:   40:             print("STALE TYPES: line count differs")
5987:   41:         return 1
5988:   42:     print("TYPES CURRENT: rw_types.gd matches a fresh generation byte for byte")
5989:   43:     return 0
5990:   44: 
5991:   45: 
5992:   46: if __name__ == "__main__":
5993:   47:     sys.exit(main())
5994: receipts/phase4/bench-selftest.json
5995:    1: {
5996:    2:   "avg_fps": 474.744195441416,
5997:    3:   "avg_frame_ms": 2.10639752861055,
5998:    4:   "duration_s": 30.0,
5999:    5:   "frames": 14243,
6000:    6:   "max_frame_ms": 5.227,
6001:    7:   "measured_s": 30.00142,
6002:    8:   "method": "live wall-clock frame times (Time.get_ticks_usec per frame), vsync off, uncapped",
6003:    9:   "one_percent_low_fps": 242.512223124812,
6004:   10:   "p99_frame_ms": 3.68,
6005:   11:   "scene": "res://harness/bench_scene.tscn",
6006:   12:   "scene_verified_running": true,
6007:   13:   "settings": {
6008:   14:     "adapter": "NVIDIA GeForce GTX 1050",
6009:   15:     "debug_build": false,
6010:   16:     "driver": "vulkan",
6011:   17:     "godot_version": "4.7.2-stable (official)",
6012:   18:     "renderer": "forward_plus",
6013:   19:     "resolution": "1920x1080",
6014:   20:     "vsync": "disabled"
6015:   21:   },
6016:   22:   "stall_threshold_ms": 100.0,
6017:   23:   "stalls": 0,
6018:   24:   "warmup_s": 10.0,
6019:   25:   "thresholds_stated_in_advance": {
6020:   26:     "avg_fps_min": 60,
6021:   27:     "one_percent_low_fps_min": 45,
6022:   28:     "stall_threshold_ms": 100,
6023:   29:     "allowed_stalls": null
6024:   30:   },
6025:   31:   "evaluation": {
6026:   32:     "mode": "record-only (before L22)",
6027:   33:     "would_pass": {
6028:   34:       "avg_fps": true,
6029:   35:       "one_percent_low_fps": true
6030:   36:     }
6031:   37:   }
6032:   38: }
6033: 
6034: exec
6035: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths=@('"'D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema/gen-gdscript.ts','D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts','D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/http-server.ts'); foreach("'$p in $paths){ $p; $n=0; Get-Content -LiteralPath $p | ForEach-Object { $n++; '"'{0,4}: {1}' -f "'$n, $_ }}' in C:\Users\Disaster Recovery 4\restoration-world-r0
6036: exec
6037: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "python -B -c \"import ast,pathlib; files=list(pathlib.Path('tools').glob('*.py')); [ast.parse(p.read_text(encoding='utf-8'),filename=str(p)) for p in files]; print('Parsed',len(files),'Python tool files without writing files')\"" in C:\Users\Disaster Recovery 4\restoration-world-r0
6038:  succeeded in 213ms:
6039: D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema/gen-gdscript.ts
6040:    1: /**
6041:    2:  * Generate GDScript wire types from world.schema.json.
6042:    3:  *   tsx src/lib/restoration-world/schema/gen-gdscript.ts <out.gd>
6043:    4:  * The output carries the schema's SHA-256. The Godot client's check fails if the two differ (stale types).
6044:    5:  * Values only: no rules are generated. The client uses these to build commands and read state.
6045:    6:  */
6046:    7: import { createHash } from 'node:crypto'
6047:    8: import { readFileSync, writeFileSync } from 'node:fs'
6048:    9: import { dirname, join } from 'node:path'
6049:   10: import { fileURLToPath } from 'node:url'
6050:   11: import { ACTOR_HEADER } from '../service/http-server'
6051:   12: import { LOCAL_TEST_IDENTITY } from '../service/world-service'
6052:   13: 
6053:   14: const here = dirname(fileURLToPath(import.meta.url))
6054:   15: const schemaPath = join(here, 'world.schema.json')
6055:   16: 
6056:   17: export function schemaSha256(text: string): string {
6057:   18:   // Normalise line endings so the hash is the same on Windows and Linux checkouts.
6058:   19:   return createHash('sha256').update(text.replace(/\r\n/g, '\n'), 'utf8').digest('hex')
6059:   20: }
6060:   21: 
6061:   22: function constName(value: string): string {
6062:   23:   return value.toUpperCase().replace(/[^A-Z0-9]+/g, '_')
6063:   24: }
6064:   25: 
6065:   26: export function generate(schemaText: string): string {
6066:   27:   const schema = JSON.parse(schemaText) as { $defs: Record<string, { enum?: unknown[]; required?: string[] }> }
6067:   28:   const defs = schema.$defs
6068:   29:   const lines: string[] = []
6069:   30:   lines.push('# GENERATED from apps/web/src/lib/restoration-world/schema/world.schema.json. Do not edit.')
6070:   31:   lines.push('# Values only. Rules live in the service (scenario.ts); the client owns none.')
6071:   32:   lines.push('class_name RWTypes')
6072:   33:   lines.push('extends RefCounted')
6073:   34:   lines.push('')
6074:   35:   lines.push(`const SCHEMA_SHA256 := "${schemaSha256(schemaText)}"`)
6075:   36:   lines.push('const SCHEMA_VERSION := 1')
6076:   37:   lines.push(`const ACTOR_HEADER := "${ACTOR_HEADER}"`)
6077:   38:   lines.push(`const LOCAL_TEST_IDENTITY_ID := "${LOCAL_TEST_IDENTITY.id}"`)
6078:   39:   lines.push('')
6079:   40:   for (const name of ['Stage', 'Choice', 'CommandType', 'ResultCode', 'ServiceCode', 'DenialReason', 'ConsequenceKind', 'ServiceMode']) {
6080:   41:     const values = (defs[name].enum ?? []) as string[]
6081:   42:     for (const value of values) lines.push(`const ${constName(name)}_${constName(value)} := "${value}"`)
6082:   43:     lines.push(`const ${constName(name)}_ALL: Array[String] = [${values.map(v => `"${v}"`).join(', ')}]`)
6083:   44:     lines.push('')
6084:   45:   }
6085:   46:   const required = (defs.WorldState.required ?? []) as string[]
6086:   47:   lines.push(`const WORLD_STATE_KEYS: Array[String] = [${required.map(v => `"${v}"`).join(', ')}]`)
6087:   48:   lines.push('')
6088:   49:   lines.push('static func decide(id: String, expected_revision: int, choice: String) -> Dictionary:')
6089:   50:   lines.push('\tassert(CHOICE_ALL.has(choice))')
6090:   51:   lines.push('\treturn {"id": id, "expectedRevision": expected_revision, "type": COMMANDTYPE_DECIDE, "choice": choice}')
6091:   52:   lines.push('')
6092:   53:   lines.push('static func reflect(id: String, expected_revision: int) -> Dictionary:')
6093:   54:   lines.push('\treturn {"id": id, "expectedRevision": expected_revision, "type": COMMANDTYPE_REFLECT}')
6094:   55:   lines.push('')
6095:   56:   lines.push('static func complete(id: String, expected_revision: int) -> Dictionary:')
6096:   57:   lines.push('\treturn {"id": id, "expectedRevision": expected_revision, "type": COMMANDTYPE_COMPLETE}')
6097:   58:   lines.push('')
6098:   59:   lines.push('## True when a state dictionary from the service has exactly the schema keys.')
6099:   60:   lines.push('static func is_world_state(value: Variant) -> bool:')
6100:   61:   lines.push('\tif typeof(value) != TYPE_DICTIONARY:')
6101:   62:   lines.push('\t\treturn false')
6102:   63:   lines.push('\tvar keys: Array = (value as Dictionary).keys()')
6103:   64:   lines.push('\tif keys.size() != WORLD_STATE_KEYS.size():')
6104:   65:   lines.push('\t\treturn false')
6105:   66:   lines.push('\tfor key in WORLD_STATE_KEYS:')
6106:   67:   lines.push('\t\tif not (value as Dictionary).has(key):')
6107:   68:   lines.push('\t\t\treturn false')
6108:   69:   lines.push('\treturn STAGE_ALL.has(String((value as Dictionary)["stage"]))')
6109:   70:   lines.push('')
6110:   71:   return lines.join('\n')
6111:   72: }
6112:   73: 
6113:   74: if (process.argv[1] && fileURLToPath(import.meta.url) === process.argv[1]) {
6114:   75:   const out = process.argv[2]
6115:   76:   if (!out) {
6116:   77:     process.stderr.write('usage: gen-gdscript.ts <out.gd>\n')
6117:   78:     process.exit(2)
6118:   79:   }
6119:   80:   writeFileSync(out, generate(readFileSync(schemaPath, 'utf8')), 'utf8')
6120:   81:   process.stdout.write(`wrote ${out}\n`)
6121:   82: }
6122: D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts
6123:    1: /**
6124:    2:  * UNI-2951 Phase 4: headless, event-sourced world service around the UNI-2774 reducer.
6125:    3:  * Rules live ONLY in the service: ../scenario (reduceWorld) for world rules, and the permission check
6126:    4:  * below for who may send a command. The service keeps an append-only log of accepted commands, can
6127:    5:  * rebuild state from that log, and records an audit entry for every permission denial.
6128:    6:  * It never accepts state from a client.
6129:    7:  *
6130:    8:  * Identity: one local TEST identity only (BRIEF decision 9). No real identity, no credentials.
6131:    9:  *
6132:   10:  * Two modes:
6133:   11:  *  - 'live': normal commands only. Privileged controls do not exist.
6134:   12:  *  - 'test': the isolated test service. Privileged controls: reset (back to the initial world, with an
6135:   13:  *    empty log), and fixture/goto, which replay ORDINARY commands through the same permission and
6136:   14:  *    reducer checks. No control can write arbitrary state.
6137:   15:  */
6138:   16: import { createWorld, reduceWorld, replayWorld, type Stage, type WorldResult, type WorldState } from '../scenario'
6139:   17: 
6140:   18: export type ServiceMode = 'live' | 'test'
6141:   19: 
6142:   20: export interface Identity {
6143:   21:   readonly id: string
6144:   22:   readonly roles: readonly string[]
6145:   23: }
6146:   24: 
6147:   25: /** The single local test identity used for the build. Fictional. */
6148:   26: export const LOCAL_TEST_IDENTITY: Identity = Object.freeze({ id: 'local-test-identity', roles: Object.freeze(['technician']) })
6149:   27: 
6150:   28: export interface AuditEntry {
6151:   29:   readonly seq: number
6152:   30:   readonly actor: string | null
6153:   31:   readonly commandId: string | null
6154:   32:   readonly reason: 'unknown-actor' | 'missing-role'
6155:   33: }
6156:   34: 
6157:   35: export type ServiceResult =
6158:   36:   | WorldResult
6159:   37:   | { ok: false; code: 'permission-denied'; reason: AuditEntry['reason']; state: WorldState }
6160:   38: 
6161:   39: export class PrivilegedControlRefused extends Error {
6162:   40:   constructor() {
6163:   41:     super('privileged control refused: only the isolated test service accepts it')
6164:   42:     this.name = 'PrivilegedControlRefused'
6165:   43:   }
6166:   44: }
6167:   45: 
6168:   46: /** Canonical command path used by the test-only `goto` control. Ordinary commands, nothing else. */
6169:   47: const GOTO_PATH: Record<Stage, readonly unknown[]> = {
6170:   48:   briefing: [],
6171:   49:   consequence: [{ id: 'goto-decide', expectedRevision: 0, type: 'decide', choice: 'seek-support' }],
6172:   50:   reflected: [
6173:   51:     { id: 'goto-decide', expectedRevision: 0, type: 'decide', choice: 'seek-support' },
6174:   52:     { id: 'goto-reflect', expectedRevision: 1, type: 'reflect' },
6175:   53:   ],
6176:   54:   complete: [
6177:   55:     { id: 'goto-decide', expectedRevision: 0, type: 'decide', choice: 'seek-support' },
6178:   56:     { id: 'goto-reflect', expectedRevision: 1, type: 'reflect' },
6179:   57:     { id: 'goto-complete', expectedRevision: 2, type: 'complete' },
6180:   58:   ],
6181:   59: }
6182:   60: 
6183:   61: export class WorldService {
6184:   62:   private state: WorldState = createWorld()
6185:   63:   private readonly log: unknown[] = []
6186:   64:   private readonly auditLog: AuditEntry[] = []
6187:   65:   private readonly identities: ReadonlyMap<string, Identity>
6188:   66: 
6189:   67:   constructor(readonly mode: ServiceMode, identities: readonly Identity[] = [LOCAL_TEST_IDENTITY]) {
6190:   68:     if (mode !== 'live' && mode !== 'test') throw new Error(`unknown service mode: ${String(mode)}`)
6191:   69:     this.identities = new Map(identities.map(identity => [identity.id, identity]))
6192:   70:   }
6193:   71: 
6194:   72:   get current(): WorldState {
6195:   73:     return this.state
6196:   74:   }
6197:   75: 
6198:   76:   /** Copy of the accepted-command log (the event stream). */
6199:   77:   get events(): readonly unknown[] {
6200:   78:     return this.log.slice()
6201:   79:   }
6202:   80: 
6203:   81:   /** Copy of the permission-denial audit log. */
6204:   82:   get audit(): readonly AuditEntry[] {
6205:   83:     return this.auditLog.slice()
6206:   84:   }
6207:   85: 
6208:   86:   /**
6209:   87:    * Normal command path: permission check, then reduceWorld with identical semantics.
6210:   88:    * The acting identity must exist and hold the role the scenario is played in (state.role).
6211:   89:    * Accepted commands are appended to the log; denials are appended to the audit log.
6212:   90:    */
6213:   91:   handle(input: unknown, actor: unknown): ServiceResult {
6214:   92:     const identity = typeof actor === 'string' ? this.identities.get(actor) : undefined
6215:   93:     const reason: AuditEntry['reason'] | null = !identity
6216:   94:       ? 'unknown-actor'
6217:   95:       : identity.roles.includes(this.state.role)
6218:   96:         ? null
6219:   97:         : 'missing-role'
6220:   98:     if (reason) {
6221:   99:       const commandId = input && typeof input === 'object' && typeof (input as { id?: unknown }).id === 'string'
6222:  100:         ? (input as { id: string }).id
6223:  101:         : null
6224:  102:       this.auditLog.push(Object.freeze({ seq: this.auditLog.length + 1, actor: typeof actor === 'string' ? actor : null, commandId, reason }))
6225:  103:       return { ok: false, code: 'permission-denied', reason, state: this.state }
6226:  104:     }
6227:  105:     const result = reduceWorld(this.state, input)
6228:  106:     if (result.ok && !result.replayed) {
6229:  107:       this.log.push(result.state.history[result.state.history.length - 1])
6230:  108:       this.state = result.state
6231:  109:     }
6232:  110:     return result
6233:  111:   }
6234:  112: 
6235:  113:   /** Rebuild from the log alone. Must equal `current` (determinism check). */
6236:  114:   rebuild(): WorldResult {
6237:  115:     return replayWorld(this.log)
6238:  116:   }
6239:  117: 
6240:  118:   // ---- privileged controls: isolated test service only ----
6241:  119: 
6242:  120:   /** Return to the initial world with an empty log. Writes no state other than the initial world. */
6243:  121:   testReset(): WorldState {
6244:  122:     this.requireTest()
6245:  123:     this.state = createWorld()
6246:  124:     this.log.length = 0
6247:  125:     return this.state
6248:  126:   }
6249:  127: 
6250:  128:   /** Load a fixture by replaying ordinary commands, as the local test identity, from a fresh world. All-or-nothing. */
6251:  129:   testLoadFixture(commands: readonly unknown[]): ServiceResult {
6252:  130:     this.requireTest()
6253:  131:     if (!Array.isArray(commands)) return { ok: false, code: 'invalid-command', state: this.state }
6254:  132:     const trial = new WorldService('test', [...this.identities.values()])
6255:  133:     for (const command of commands) {
6256:  134:       const result = trial.handle(command, LOCAL_TEST_IDENTITY.id)
6257:  135:       if (!result.ok) return { ...result, state: this.state }
6258:  136:     }
6259:  137:     this.state = trial.state
6260:  138:     this.log.length = 0
6261:  139:     this.log.push(...trial.log)
6262:  140:     return { ok: true, state: this.state, replayed: false }
6263:  141:   }
6264:  142: 
6265:  143:   testGoto(stage: unknown): ServiceResult {
6266:  144:     this.requireTest()
6267:  145:     if (typeof stage !== 'string' || !Object.prototype.hasOwnProperty.call(GOTO_PATH, stage)) {
6268:  146:       return { ok: false, code: 'invalid-command', state: this.state }
6269:  147:     }
6270:  148:     return this.testLoadFixture(GOTO_PATH[stage as Stage])
6271:  149:   }
6272:  150: 
6273:  151:   private requireTest(): void {
6274:  152:     if (this.mode !== 'test') throw new PrivilegedControlRefused()
6275:  153:   }
6276:  154: }
6277: D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/http-server.ts
6278:    1: /**
6279:    2:  * UNI-2951: local HTTP transport for the world service, used by the Godot client and the harness.
6280:    3:  * Bound to loopback only. The Godot client sends commands; it never sends state.
6281:    4:  *
6282:    5:  * Routes (both modes):  GET /health   GET /world   POST /command
6283:    6:  * Routes (test mode):   POST /test/reset   POST /test/fixture {commands}   POST /test/goto {stage}   GET /test/evidence
6284:    7:  * POST /command requires the x-rw-actor header naming a known identity holding the scenario's role.
6285:    8:  * In live mode the /test/* routes are not mounted at all (404), and the service object refuses them too.
6286:    9:  */
6287:   10: import { createServer, type IncomingMessage, type Server, type ServerResponse } from 'node:http'
6288:   11: import type { AddressInfo } from 'node:net'
6289:   12: import { PrivilegedControlRefused, WorldService, type ServiceMode } from './world-service'
6290:   13: 
6291:   14: const LOOPBACK = new Set(['127.0.0.1', '::1'])
6292:   15: const MAX_BODY = 16 * 1024
6293:   16: 
6294:   17: export interface WorldServerOptions {
6295:   18:   mode: ServiceMode
6296:   19:   host?: string
6297:   20:   port?: number
6298:   21: }
6299:   22: 
6300:   23: export interface RunningWorldServer {
6301:   24:   server: Server
6302:   25:   service: WorldService
6303:   26:   url: string
6304:   27:   close(): Promise<void>
6305:   28: }
6306:   29: 
6307:   30: function send(res: ServerResponse, status: number, body: unknown, mode: ServiceMode): void {
6308:   31:   const text = JSON.stringify(body)
6309:   32:   res.writeHead(status, {
6310:   33:     'content-type': 'application/json; charset=utf-8',
6311:   34:     'cache-control': 'no-store',
6312:   35:     'x-rw-service-mode': mode,
6313:   36:   })
6314:   37:   res.end(text)
6315:   38: }
6316:   39: 
6317:   40: function readJson(req: IncomingMessage): Promise<{ ok: true; value: unknown } | { ok: false; status: number }> {
6318:   41:   return new Promise(resolve => {
6319:   42:     const chunks: Buffer[] = []
6320:   43:     let size = 0
6321:   44:     let done = false
6322:   45:     req.on('data', (chunk: Buffer) => {
6323:   46:       if (done) return
6324:   47:       size += chunk.length
6325:   48:       if (size > MAX_BODY) {
6326:   49:         done = true
6327:   50:         resolve({ ok: false, status: 413 })
6328:   51:         req.resume()
6329:   52:         return
6330:   53:       }
6331:   54:       chunks.push(chunk)
6332:   55:     })
6333:   56:     req.on('end', () => {
6334:   57:       if (done) return
6335:   58:       done = true
6336:   59:       try {
6337:   60:         resolve({ ok: true, value: JSON.parse(Buffer.concat(chunks).toString('utf8')) })
6338:   61:       } catch {
6339:   62:         resolve({ ok: false, status: 400 })
6340:   63:       }
6341:   64:     })
6342:   65:     req.on('error', () => {
6343:   66:       if (!done) {
6344:   67:         done = true
6345:   68:         resolve({ ok: false, status: 400 })
6346:   69:       }
6347:   70:     })
6348:   71:   })
6349:   72: }
6350:   73: 
6351:   74: /** HTTP status for a result. 200 accepted or idempotent replay; 400 bad command; 403 permission; 409 conflicts. */
6352:   75: export function statusFor(result: { ok: boolean; code?: string }): number {
6353:   76:   if (result.ok) return 200
6354:   77:   if (result.code === 'invalid-command') return 400
6355:   78:   if (result.code === 'permission-denied') return 403
6356:   79:   return 409
6357:   80: }
6358:   81: 
6359:   82: /** The acting identity comes from the x-rw-actor header. Missing or unknown actors are denied and audited. */
6360:   83: export const ACTOR_HEADER = 'x-rw-actor'
6361:   84: 
6362:   85: function actorOf(req: IncomingMessage): string | null {
6363:   86:   const value = req.headers[ACTOR_HEADER]
6364:   87:   return typeof value === 'string' ? value : null
6365:   88: }
6366:   89: 
6367:   90: export function startWorldServer(options: WorldServerOptions): Promise<RunningWorldServer> {
6368:   91:   const mode = options.mode
6369:   92:   const host = options.host ?? '127.0.0.1'
6370:   93:   if (!LOOPBACK.has(host)) {
6371:   94:     return Promise.reject(new Error(`world service binds to loopback only (got ${host})`))
6372:   95:   }
6373:   96:   const service = new WorldService(mode)
6374:   97: 
6375:   98:   const server = createServer(async (req, res) => {
6376:   99:     const path = (req.url ?? '/').split('?')[0]
6377:  100:     try {
6378:  101:       if (req.method === 'GET' && path === '/health') {
6379:  102:         return send(res, 200, { mode, schemaVersion: 1, scenarioVersion: service.current.scenarioVersion }, mode)
6380:  103:       }
6381:  104:       if (req.method === 'GET' && path === '/world') {
6382:  105:         return send(res, 200, { ok: true, state: service.current }, mode)
6383:  106:       }
6384:  107:       if (req.method === 'POST' && path === '/command') {
6385:  108:         const body = await readJson(req)
6386:  109:         if (!body.ok) return send(res, body.status, { ok: false, code: 'invalid-command', state: service.current }, mode)
6387:  110:         const result = service.handle(body.value, actorOf(req))
6388:  111:         return send(res, statusFor(result), result, mode)
6389:  112:       }
6390:  113:       if (path.startsWith('/test/')) {
6391:  114:         if (mode !== 'test') return send(res, 404, { ok: false, code: 'not-found' }, mode)
6392:  115:         if (req.method === 'GET' && path === '/test/evidence') {
6393:  116:           // Independent evidence for the run checker: what the service itself accepted and denied.
6394:  117:           return send(res, 200, { ok: true, events: service.events, audit: service.audit, state: service.current }, mode)
6395:  118:         }
6396:  119:         if (req.method !== 'POST') return send(res, 405, { ok: false, code: 'method-not-allowed' }, mode)
6397:  120:         const body = await readJson(req)
6398:  121:         if (!body.ok) return send(res, body.status, { ok: false, code: 'invalid-command', state: service.current }, mode)
6399:  122:         const value = (body.value ?? {}) as Record<string, unknown>
6400:  123:         if (path === '/test/reset') return send(res, 200, { ok: true, state: service.testReset() }, mode)
6401:  124:         if (path === '/test/fixture') {
6402:  125:           const result = service.testLoadFixture(value.commands as unknown[])
6403:  126:           return send(res, statusFor(result), result, mode)
6404:  127:         }
6405:  128:         if (path === '/test/goto') {
6406:  129:           const result = service.testGoto(value.stage)
6407:  130:           return send(res, statusFor(result), result, mode)
6408:  131:         }
6409:  132:         return send(res, 404, { ok: false, code: 'not-found' }, mode)
6410:  133:       }
6411:  134:       return send(res, 404, { ok: false, code: 'not-found' }, mode)
6412:  135:     } catch (error) {
6413:  136:       if (error instanceof PrivilegedControlRefused) return send(res, 403, { ok: false, code: 'privileged-refused' }, mode)
6414:  137:       return send(res, 500, { ok: false, code: 'internal-error' }, mode)
6415:  138:     }
6416:  139:   })
6417:  140: 
6418:  141:   return new Promise((resolve, reject) => {
6419:  142:     server.once('error', reject)
6420:  143:     server.listen(options.port ?? 0, host, () => {
6421:  144:       const address = server.address() as AddressInfo
6422:  145:       const shownHost = address.family === 'IPv6' ? `[${address.address}]` : address.address
6423:  146:       resolve({
6424:  147:         server,
6425:  148:         service,
6426:  149:         url: `http://${shownHost}:${address.port}`,
6427:  150:         close: () => new Promise<void>((done, fail) => server.close(err => (err ? fail(err) : done()))),
6428:  151:       })
6429:  152:     })
6430:  153:   })
6431:  154: }
6432: 
6433:  succeeded in 207ms:
6434: Parsed 7 Python tool files without writing files
6435: 
6436: codex
6437: P1 findings re-check:
6438: 
6439: 1. **NOTE ���?" P1 permission checks: resolved.** [world-service.ts:91](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:91) validates identity and technician-role permission before invoking the reducer, and audits denials. Negative tests cover permission and revision failures; the negative receipt contains independent denial evidence.
6440: 
6441: 2. **BLOCKING ���?" P1 completion-record trust: partially resolved.** [check_completion.py:115](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:115>) recomputes assertions, and the runner now checks client exit status. The original flipped-flags attack fails, but findings 8���?"10 below demonstrate remaining acceptance gaps.
6442: 
6443: 3. **NOTE ���?" P1 wrong benchmark scene: resolved.** [benchmark.gd:35](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/benchmark.gd:35>) rejects missing/loading failures and verifies the current scene before sampling. The [missing-scene control](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/control/control-missing-scene.json:2>) demonstrates rejection. [bench_config.json:6](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/bench_config.json:6>) explicitly defers the unavailable ���?omedium���?? preset to L22.
6444: 
6445: 4. **NOTE ���?" P1 hash-only stale-types check: resolved.** [check_types.py:25](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_types.py:25>) compares complete freshly generated contents. [phase4-check.txt:18](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/phase4-check.txt:18>) records rejection of an edited constant with its hash untouched. Export checking now invokes the freshness check.
6446: 
6447: 5. **NOTE ���?" P1 export-control coverage: partially resolved.** [export_check.py:111](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/export_check.py:111>) requires specific console routes to succeed in the debug control; the debug flag alone cannot pass. Actual scripted-run invocation and privileged command execution remain unprobed.
6448: 
6449: 6. **NOTE ���?" P1 architecture/parity qualification: partially resolved.** Service ownership and direct/HTTP parity remain supported. [world-service.ts:12](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:12) now accurately distinguishes reset from command replay, but [debug_console.gd:5](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/debug/debug_console.gd:5>) still claims every privileged control only replays commands.
6450: 
6451: 7. **NOTE ���?" P1 missing parse control: resolved.** [phase4_check.py:71](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/phase4_check.py:71>) creates a broken-script control, and [phase4-check.txt:38](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/phase4-check.txt:38>) records its rejection. No spend, credential or publishing step was identified in the reviewed harness.
6452: 
6453: Fresh harness review:
6454: 
6455: 8. **BLOCKING ���?" Declared actions are not bound to recorded commands.** [check_completion.py:109](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:109>) compares only `raw` actions with the specification. In memory, changing the smoke run���?Ts declared choice from `seek-support` to `rush-response` and updating the record���?Ts file hash still accepted the original `seek-support` record against untouched service evidence: `check()` returned `[]`. Actor overrides are also absent from this binding. Validate every command and acting identity against its declared action; the current receipts do not establish that the specified run was performed.
6456: 
6457: 9. **BLOCKING ���?" Fabricated intermediate state can satisfy assertions.** [check_completion.py:146](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:146>) verifies intermediate states���?T histories, rather than their complete contents. With the smoke specification and service evidence unchanged, intermediate values of `completedScenarios=999` and `availableCapacity=-500` were accepted. A separate in-memory run expecting capacity **999** also passed after its intermediate state and assertion result were forged, while the untouched service evidence showed **60**. Recomputing assertions from unauthenticated client snapshots does not establish service-owned outcomes. Validate complete intermediate states against service-owned evidence.
6458: 
6459: 10. **BLOCKING ���?" Several recorded command attempts cannot be independently verified.** [world-service.ts:106](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:106) logs accepted, non-replayed commands; the separate audit covers permission denials. [/test/evidence:117](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/http-server.ts:117) therefore contains no independent record of invalid-command, invalid-stage, stale-revision, ID-conflict or replay responses. Negative-run actions 3, 4, 5, 7 and 8 could be omitted while leaving this evidence unchanged and their client entries fabricated. Record every attempt, identity, result and returned state. The wrong-assertion control proves recomputation can fail, but does not cover this gap.
6460: 
6461: 11. **NOTE ���?" Export receipts support exclusion and the listed detection routes.** [export-check.json:10](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/export-check.json:10>) records a clean player scan and failed player probe routes; its debug control detects both scripts and successfully opens the console with F12. This is meaningful positive-control evidence. However, [probe.gd:14](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/probe.gd:14>) does not invoke `--rw-run`, reset, goto or fixture controls. Boot returns immediately into probe mode, so scripted-run entry is not exercised. Narrow ���?oevery route���?? claims accordingly.
6462: 
6463: 12. **NOTE ���?" Service enforcement and parity are supported, with two console qualifications.** [world-service.test.ts:37](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts:37) and [HTTP tests:173](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts:173) test scenario parity, stale revision, replay and ID conflict. Reviewed client code computes no gameplay effects; fixture/goto replay commands, and live services refuse mutating privileged routes. Reset intentionally restores `createWorld()`. Also, [debug_console.gd:56](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/debug/debug_console.gd:56>) reads state without checking test mode, so a configured live URL succeeds. This exposes the ordinary fictional read model, but contradicts the advertised every-control isolation restriction.
6464: 
6465: 13. **NOTE ���?" Performance evidence supports a record-only harness self-test.** [benchmark.gd:73](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/benchmark.gd:73>) uses wall-clock intervals; average frame time, reciprocal average FPS, slowest-1% calculation and nearest-rank p99 are correct. Receipt averages agree with frame count and measured duration. [bench-selftest.json:4](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/bench-selftest.json:4>) demonstrates 30 seconds after a 10-second warm-up, fixed recorded settings and a predefined 100ms stall threshold. It establishes no level-performance acceptance; record-only status and the unresolved allowed-stall count are explicit.
6466: 
6467: 14. **NOTE ���?" Schema freshness is supported; schema-version generation remains hardcoded.** The reviewed schema and generated types match, and the edited-types control fails. However, [gen-gdscript.ts:36](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema/gen-gdscript.ts:36) emits `SCHEMA_VERSION := 1` independently of the schema���?Ts version constant. Current values agree; derive this value from the schema to prevent future fresh generation from preserving an outdated version.
6468: 
6469: 15. **NOTE ���?" Verification limits.** [phase4-check.json:5](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/phase4-check.json:5>) reports passing checks and controls, but its overall PASS does not resolve findings 8���?"10. This review used source inspection, supplied receipts and non-writing in-memory checks; exports, Godot runs and service suites were not rerun. No files were changed, and no spend, credential or publishing action was performed.
6470: 
6471: VERDICT: BLOCKED
6472: tokens used
6473: 54,109
6474: P1 findings re-check:
6475: 
6476: 1. **NOTE ���?" P1 permission checks: resolved.** [world-service.ts:91](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:91) validates identity and technician-role permission before invoking the reducer, and audits denials. Negative tests cover permission and revision failures; the negative receipt contains independent denial evidence.
6477: 
6478: 2. **BLOCKING ���?" P1 completion-record trust: partially resolved.** [check_completion.py:115](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:115>) recomputes assertions, and the runner now checks client exit status. The original flipped-flags attack fails, but findings 8���?"10 below demonstrate remaining acceptance gaps.
6479: 
6480: 3. **NOTE ���?" P1 wrong benchmark scene: resolved.** [benchmark.gd:35](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/benchmark.gd:35>) rejects missing/loading failures and verifies the current scene before sampling. The [missing-scene control](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/control/control-missing-scene.json:2>) demonstrates rejection. [bench_config.json:6](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/bench_config.json:6>) explicitly defers the unavailable ���?omedium���?? preset to L22.
6481: 
6482: 4. **NOTE ���?" P1 hash-only stale-types check: resolved.** [check_types.py:25](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_types.py:25>) compares complete freshly generated contents. [phase4-check.txt:18](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/phase4-check.txt:18>) records rejection of an edited constant with its hash untouched. Export checking now invokes the freshness check.
6483: 
6484: 5. **NOTE ���?" P1 export-control coverage: partially resolved.** [export_check.py:111](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/export_check.py:111>) requires specific console routes to succeed in the debug control; the debug flag alone cannot pass. Actual scripted-run invocation and privileged command execution remain unprobed.
6485: 
6486: 6. **NOTE ���?" P1 architecture/parity qualification: partially resolved.** Service ownership and direct/HTTP parity remain supported. [world-service.ts:12](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:12) now accurately distinguishes reset from command replay, but [debug_console.gd:5](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/debug/debug_console.gd:5>) still claims every privileged control only replays commands.
6487: 
6488: 7. **NOTE ���?" P1 missing parse control: resolved.** [phase4_check.py:71](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/phase4_check.py:71>) creates a broken-script control, and [phase4-check.txt:38](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/phase4-check.txt:38>) records its rejection. No spend, credential or publishing step was identified in the reviewed harness.
6489: 
6490: Fresh harness review:
6491: 
6492: 8. **BLOCKING ���?" Declared actions are not bound to recorded commands.** [check_completion.py:109](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:109>) compares only `raw` actions with the specification. In memory, changing the smoke run���?Ts declared choice from `seek-support` to `rush-response` and updating the record���?Ts file hash still accepted the original `seek-support` record against untouched service evidence: `check()` returned `[]`. Actor overrides are also absent from this binding. Validate every command and acting identity against its declared action; the current receipts do not establish that the specified run was performed.
6493: 
6494: 9. **BLOCKING ���?" Fabricated intermediate state can satisfy assertions.** [check_completion.py:146](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:146>) verifies intermediate states���?T histories, rather than their complete contents. With the smoke specification and service evidence unchanged, intermediate values of `completedScenarios=999` and `availableCapacity=-500` were accepted. A separate in-memory run expecting capacity **999** also passed after its intermediate state and assertion result were forged, while the untouched service evidence showed **60**. Recomputing assertions from unauthenticated client snapshots does not establish service-owned outcomes. Validate complete intermediate states against service-owned evidence.
6495: 
6496: 10. **BLOCKING ���?" Several recorded command attempts cannot be independently verified.** [world-service.ts:106](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:106) logs accepted, non-replayed commands; the separate audit covers permission denials. [/test/evidence:117](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/http-server.ts:117) therefore contains no independent record of invalid-command, invalid-stage, stale-revision, ID-conflict or replay responses. Negative-run actions 3, 4, 5, 7 and 8 could be omitted while leaving this evidence unchanged and their client entries fabricated. Record every attempt, identity, result and returned state. The wrong-assertion control proves recomputation can fail, but does not cover this gap.
6497: 
6498: 11. **NOTE ���?" Export receipts support exclusion and the listed detection routes.** [export-check.json:10](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/export-check.json:10>) records a clean player scan and failed player probe routes; its debug control detects both scripts and successfully opens the console with F12. This is meaningful positive-control evidence. However, [probe.gd:14](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/probe.gd:14>) does not invoke `--rw-run`, reset, goto or fixture controls. Boot returns immediately into probe mode, so scripted-run entry is not exercised. Narrow ���?oevery route���?? claims accordingly.
6499: 
6500: 12. **NOTE ���?" Service enforcement and parity are supported, with two console qualifications.** [world-service.test.ts:37](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts:37) and [HTTP tests:173](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts:173) test scenario parity, stale revision, replay and ID conflict. Reviewed client code computes no gameplay effects; fixture/goto replay commands, and live services refuse mutating privileged routes. Reset intentionally restores `createWorld()`. Also, [debug_console.gd:56](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/debug/debug_console.gd:56>) reads state without checking test mode, so a configured live URL succeeds. This exposes the ordinary fictional read model, but contradicts the advertised every-control isolation restriction.
6501: 
6502: 13. **NOTE ���?" Performance evidence supports a record-only harness self-test.** [benchmark.gd:73](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/benchmark.gd:73>) uses wall-clock intervals; average frame time, reciprocal average FPS, slowest-1% calculation and nearest-rank p99 are correct. Receipt averages agree with frame count and measured duration. [bench-selftest.json:4](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/bench-selftest.json:4>) demonstrates 30 seconds after a 10-second warm-up, fixed recorded settings and a predefined 100ms stall threshold. It establishes no level-performance acceptance; record-only status and the unresolved allowed-stall count are explicit.
6503: 
6504: 14. **NOTE ���?" Schema freshness is supported; schema-version generation remains hardcoded.** The reviewed schema and generated types match, and the edited-types control fails. However, [gen-gdscript.ts:36](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema/gen-gdscript.ts:36) emits `SCHEMA_VERSION := 1` independently of the schema���?Ts version constant. Current values agree; derive this value from the schema to prevent future fresh generation from preserving an outdated version.
6505: 
6506: 15. **NOTE ���?" Verification limits.** [phase4-check.json:5](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/phase4-check.json:5>) reports passing checks and controls, but its overall PASS does not resolve findings 8���?"10. This review used source inspection, supplied receipts and non-writing in-memory checks; exports, Godot runs and service suites were not rerun. No files were changed, and no spend, credential or publishing action was performed.
6507: 
6508: VERDICT: BLOCKED
6509: 
6510: REVIEWED-HEAD: 48b1eb16158c99355d819534cc804df0271dfdbc
FILE: tools/check_completion.py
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
  15:   - the client exited non-zero (when the exit code is supplied)
  16:   - no service evidence is supplied (unless --no-service-evidence is passed, for record-only unit checks)
  17:   - with service evidence: the service's state differs from the record's final state; the service's
  18:     accepted-command log differs from [setup commands] + [commands the record says were accepted];
  19:     or the service's denial audit differs from the commands the record says were denied
  20:   - with service evidence, against the service's attempt log (every attempt, accepted or rejected, with the
  21:     state after it): the setup control is not the run file's setup; the number of attempts after setup is not the
  22:     number of actions; for any action, the command the client says it sent, the command the service received,
  23:     the actor, the response (status, code, reason, replayed) and the state after it differ; a typed action
  24:     (decide, reflect, complete) was not sent as that type, with the id and revision the client's own prior state implies
  25: 
  26: Usage: python tools/check_completion.py <run.json> <record.json> <service-evidence.json> [--client-exit=N]
  27:        python tools/check_completion.py <run.json> <record.json> --no-service-evidence   (record-only, not for acceptance)
  28: exit 0 = accepted, 1 = rejected
  29: """
  30: import hashlib
  31: import json
  32: import sys
  33: 
  34: DEFAULT_ACTOR = "local-test-identity"
  35: TYPED = ("decide", "reflect", "complete")
  36: 
  37: 
  38: def _norm(x):
  39:     """Canonical form for field-for-field comparison: Godot writes 1 as 1.0, the service writes 1; bool stays distinct from int."""
  40:     if isinstance(x, bool):
  41:         return ("bool", x)
  42:     if isinstance(x, float) and x.is_integer():
  43:         return int(x)
  44:     if isinstance(x, dict):
  45:         return {k: _norm(v) for k, v in x.items()}
  46:     if isinstance(x, list):
  47:         return [_norm(v) for v in x]
  48:     return x
  49: 
  50: 
  51: def _eq(a, b):
  52:     return _norm(a) == _norm(b)
  53: 
  54: REQUIRED = ["run_id", "run_file_sha256", "actions_run", "assertions_run", "assertions_passed", "checkpoints_hit",
  55:             "results", "commands_sent", "responses", "states", "final_state"]
  56: 
  57: 
  58: def _dig(state, path):
  59:     cur = state
  60:     for part in path.split("."):
  61:         if not isinstance(cur, dict) or part not in cur:
  62:             return None
  63:         cur = cur[part]
  64:     return cur
  65: 
  66: 
  67: def _same(a, b):
  68:     num = (int, float)
  69:     if isinstance(a, num) and not isinstance(a, bool) and isinstance(b, num) and not isinstance(b, bool):
  70:         return float(a) == float(b)
  71:     return type(a) is type(b) and a == b
  72: 
  73: 
  74: def evaluate(assertion, states, responses, actions_run):
  75:     """Recompute one assertion. Returns (actual, passed)."""
  76:     after = int(assertion.get("after_action", actions_run))
  77:     if "path" in assertion:
  78:         if not 0 <= after < len(states):
  79:             return None, False
  80:         actual = _dig(states[after], str(assertion["path"]))
  81:     elif "response" in assertion:
  82:         if not 1 <= after <= len(responses):
  83:             return None, False
  84:         actual = responses[after - 1].get(str(assertion["response"]))
  85:     else:
  86:         return None, False
  87:     return actual, _same(actual, assertion.get("equals"))
  88: 
  89: 
  90: def bind_attempts(spec, rec, ev):
  91:     """Bind the record to the service's own attempt log, field for field. Returns a list of problems."""
  92:     problems = []
  93:     attempts = ev.get("attempts")
  94:     if not isinstance(attempts, list) or not all(isinstance(a, dict) for a in attempts):
  95:         return ["service evidence has no attempt log"]
  96:     if [a.get("seq") for a in attempts] != list(range(1, len(attempts) + 1)):
  97:         return ["service attempt log is not a contiguous sequence from 1"]
  98:     setup_at = max((i for i, a in enumerate(attempts) if a.get("kind") == "control"), default=None)
  99:     if setup_at is None:
 100:         return ["service attempt log has no setup control before the run"]
 101:     setup = attempts[setup_at]
 102:     want_stage = spec.get("setup", {}).get("goto", "briefing")
 103:     if not (setup.get("control") == "goto" and setup.get("input") == want_stage and setup.get("outcome") == "accepted"):
 104:         problems.append(f"the service's last setup control is not an accepted goto {want_stage!r}: "
 105:                         f"{setup.get('control')!r} {setup.get('input')!r} {setup.get('outcome')!r}")
 106:     if not _eq(rec["states"][0], setup.get("state")):
 107:         problems.append("recorded initial state differs from the service state after setup")
 108:     run_attempts = attempts[setup_at + 1:]
 109:     actions = spec.get("actions", [])
 110:     if len(run_attempts) != len(actions):
 111:         problems.append(f"service logged {len(run_attempts)} command attempts after setup; the run file has {len(actions)} actions")
 112:         return problems
 113:     last_state = run_attempts[-1].get("state") if run_attempts else setup.get("state")
 114:     if not _eq(ev.get("state"), last_state):
 115:         problems.append("service state differs from the state after its last attempt")
 116:     run_id = spec.get("run_id")
 117:     for i, (action, att) in enumerate(zip(actions, run_attempts)):
 118:         label = f"action {i + 1}"
 119:         sent = rec["commands_sent"][i]
 120:         prior = rec["states"][i]
 121:         if not isinstance(rec["responses"][i], dict) or not isinstance(prior, dict):
 122:             problems.append(f"{label}: recorded response or state is not an object")
 123:             continue
 124:         # What this action must have turned into, derived from the run file and the client's own prior state.
 125:         if "raw" in action:
 126:             expected = action["raw"]
 127:         elif action.get("type") in TYPED:
 128:             expected = {"id": f"{run_id}-{i + 1}", "expectedRevision": prior.get("revision"), "type": action["type"]}
 129:             if action["type"] == "decide":
 130:                 expected["choice"] = str(action.get("choice", ""))
 131:         else:
 132:             expected = action
 133:         if not _eq(sent, expected):
 134:             problems.append(f"{label}: the command the record says was sent is not what the run file's action requires")
 135:         if not _eq(att.get("input"), sent):
 136:             problems.append(f"{label}: the service received a different command than the record says was sent")
 137:         who = action.get("actor")
 138:         want_actor = DEFAULT_ACTOR if who is None else (None if who == "" else who)
 139:         if att.get("actor") != want_actor:
 140:             problems.append(f"{label}: the service saw actor {att.get('actor')!r}, the run file requires {want_actor!r}")
 141:         resp = rec["responses"][i]
 142:         seen = {"status": att.get("status"), "code": att.get("code") or "", "reason": att.get("reason") or "",
 143:                 "replayed": att.get("outcome") == "replayed"}
 144:         if not _eq({k: resp.get(k) for k in seen}, seen):
 145:             problems.append(f"{label}: recorded response {json.dumps({k: resp.get(k) for k in seen})} != service {json.dumps(seen)}")
 146:         if not _eq(rec["states"][i + 1], att.get("state")):
 147:             problems.append(f"{label}: recorded state after the action differs from the service's state after that attempt")
 148:     return problems
 149: 
 150: 
 151: def check(run_path, record_path, evidence_path=None, client_exit=None, allow_no_evidence=False):
 152:     problems = []
 153:     with open(run_path, "rb") as f:
 154:         raw = f.read()
 155:     spec = json.loads(raw.decode("utf-8"))
 156:     try:
 157:         with open(record_path, encoding="utf-8") as f:
 158:             rec = json.load(f)
 159:     except (OSError, ValueError) as e:
 160:         return [f"record unreadable: {e}"]
 161:     if not isinstance(rec, dict):
 162:         return ["record is not an object"]
 163:     if "error" in rec:
 164:         problems.append(f"run reported error: {rec['error']}")
 165:     for k in REQUIRED:
 166:         if k not in rec:
 167:             problems.append(f"missing field: {k}")
 168:     if problems:
 169:         return problems
 170:     # Recorded, but reported together with every other problem so the reasons are complete.
 171:     exit_problem = [f"client exited {client_exit}"] if client_exit is not None and client_exit != 0 else []
 172: 
 173:     actions = spec.get("actions", [])
 174:     assertions = spec.get("assertions", [])
 175:     expected_cps = [c["name"] for c in spec.get("checkpoints", [])]
 176:     n = len(actions)
 177: 
 178:     if rec["run_id"] != spec.get("run_id"):
 179:         problems.append(f"run_id {rec['run_id']!r} != {spec.get('run_id')!r}")
 180:     if str(rec["run_file_sha256"]).lower() != hashlib.sha256(raw).hexdigest():
 181:         problems.append("run_file_sha256 does not match the run file on disk")
 182:     if rec["actions_run"] != n:
 183:         problems.append(f"actions_run {rec['actions_run']} != {n} in run file")
 184:     if len(rec["commands_sent"]) != n or len(rec["responses"]) != n or len(rec["states"]) != n + 1:
 185:         problems.append("commands_sent/responses/states lengths do not match the run file's actions")
 186:     if rec["assertions_run"] != len(assertions):
 187:         problems.append(f"assertions_run {rec['assertions_run']} != {len(assertions)} in run file")
 188:     if list(rec["checkpoints_hit"]) != expected_cps:
 189:         problems.append(f"checkpoints_hit {rec['checkpoints_hit']} != required {expected_cps}")
 190:     results = rec["results"]
 191:     if not isinstance(results, list) or [r.get("assertion") for r in results] != assertions:
 192:         problems.append("results do not list the run file's assertions, in order")
 193:     if problems:
 194:         return problems + exit_problem
 195:     problems.extend(exit_problem)
 196: 
 197:     # Raw actions must have been sent exactly as written.
 198:     for i, action in enumerate(actions):
 199:         if "raw" in action and rec["commands_sent"][i] != action["raw"]:
 200:             problems.append(f"action {i + 1}: raw command sent differs from the run file")
 201: 
 202:     # Recompute every assertion; never trust the record's own pass flags.
 203:     recomputed_pass = 0
 204:     for i, a in enumerate(assertions):
 205:         actual, ok = evaluate(a, rec["states"], rec["responses"], n)
 206:         if ok:
 207:             recomputed_pass += 1
 208:         else:
 209:             problems.append(f"assertion {i + 1} fails on recomputation: {json.dumps(a)} actual={json.dumps(actual)}")
 210:         if not _same(results[i].get("actual"), actual) and not (results[i].get("actual") is None and actual is None):
 211:             problems.append(f"assertion {i + 1}: record's actual {json.dumps(results[i].get('actual'))} != recomputed {json.dumps(actual)}")
 212:     if rec["assertions_passed"] != recomputed_pass:
 213:         problems.append(f"assertions_passed {rec['assertions_passed']} != recomputed {recomputed_pass}")
 214:     if rec["states"][-1] != rec["final_state"]:
 215:         problems.append("final_state differs from the last recorded state")
 216: 
 217:     if not evidence_path and not allow_no_evidence:
 218:         problems.append("no service evidence supplied: a record is only accepted against the service's own attempt log")
 219:     if evidence_path:
 220:         try:
 221:             with open(evidence_path, encoding="utf-8") as f:
 222:                 ev = json.load(f)
 223:         except (OSError, ValueError) as e:
 224:             return problems + [f"service evidence unreadable: {e}"]
 225:         if ev.get("state") != rec["final_state"]:
 226:             problems.append("service state differs from the record's final state")
 227:         accepted = [c for c, r in zip(rec["commands_sent"], rec["responses"]) if r.get("status") == 200 and not r.get("replayed")]
 228:         denied_ids = [c.get("id") if isinstance(c, dict) else None
 229:                       for c, r in zip(rec["commands_sent"], rec["responses"]) if r.get("code") == "permission-denied"]
 230:         events = ev.get("events", [])
 231:         setup = [e for e in events if isinstance(e, dict) and str(e.get("id", "")).startswith("goto-")]
 232:         if events != setup + accepted:
 233:             problems.append("service accepted-command log differs from setup + commands the record says were accepted")
 234:         # Each recorded state must carry exactly the history the service logged up to that point.
 235:         count = len(setup)
 236:         for i, state in enumerate(rec["states"]):
 237:             if i > 0:
 238:                 r = rec["responses"][i - 1]
 239:                 if r.get("status") == 200 and not r.get("replayed"):
 240:                     count += 1
 241:             if not isinstance(state, dict) or state.get("history") != events[:count]:
 242:                 problems.append(f"recorded state {i} history does not match the service log at that point")
 243:                 break
 244:         # The audit log is append-only across runs, so this run's denials must be its most recent entries.
 245:         audit_ids = [a.get("commandId") for a in ev.get("audit", [])]
 246:         if len(denied_ids) > len(audit_ids):
 247:             problems.append("record claims more permission denials than the service audited")
 248:         elif denied_ids and audit_ids[-len(denied_ids):] != denied_ids:
 249:             problems.append("service denial audit does not match the commands the record says were denied")
 250:         problems.extend(bind_attempts(spec, rec, ev))
 251:     return problems
 252: 
 253: 
 254: def main(argv):
 255:     flags = [a for a in argv[1:] if a.startswith("--")]
 256:     args = [a for a in argv[1:] if not a.startswith("--")]
 257:     client_exit = None
 258:     for a in flags:
 259:         if a.startswith("--client-exit="):
 260:             client_exit = int(a.split("=", 1)[1])
 261:     no_evidence = "--no-service-evidence" in flags
 262:     if len(args) not in (2, 3) or (len(args) == 3 and no_evidence):
 263:         print(__doc__)
 264:         return 2
 265:     problems = check(args[0], args[1], args[2] if len(args) == 3 else None, client_exit, allow_no_evidence=no_evidence)
 266:     if problems:
 267:         print("REJECTED")
 268:         for p in problems:
 269:             print(" -", p)
 270:         return 1
 271:     print("ACCEPTED")
 272:     return 0
 273: 
 274: 
 275: if __name__ == "__main__":
 276:     sys.exit(main(sys.argv))
FILE: tools/forgery_controls.py
   1: """Forgery controls for the completion checker: the three attacks review P3 (findings 8-10) used to get a false
   2: record accepted, replayed against the REAL records and service evidence a harness run just produced.
   3: 
   4:   - the untouched smoke and negative runs are accepted (so a rejection below is caused by the forgery alone)
   5:   - F8: the run file's declared choice is changed and the record's file hash updated; the record still shows the original choice
   6:   - F9: an intermediate state is fabricated (capacity -500, completedScenarios 999)
   7:   - F10: a rejected attempt (the negative run's invalid-stage) is removed from the service's evidence
   8: 
   9: Each forgery must be REJECTED, and for the reason that forgery should trigger.
  10: Usage: python tools/forgery_controls.py <dir with p4-smoke / p4-negative records and service evidence>
  11: exit 0 = every control behaved, 1 = a forgery was accepted (or an original was rejected)
  12: """
  13: import copy
  14: import hashlib
  15: import json
  16: import os
  17: import sys
  18: import tempfile
  19: 
  20: ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
  21: sys.path.insert(0, os.path.join(ROOT, "tools"))
  22: import check_completion as cc  # noqa: E402
  23: 
  24: RUNS = os.path.join(ROOT, "client", "harness", "runs")
  25: 
  26: 
  27: def load(path):
  28:     with open(path, encoding="utf-8") as f:
  29:         return json.load(f)
  30: 
  31: 
  32: def main(argv):
  33:     if len(argv) != 2:
  34:         print(__doc__)
  35:         return 2
  36:     out = os.path.abspath(argv[1])
  37:     smoke_run = os.path.join(RUNS, "p4-smoke.json")
  38:     neg_run = os.path.join(RUNS, "p4-negative.json")
  39:     smoke_rec = load(os.path.join(out, "p4-smoke.record.json"))
  40:     smoke_ev = load(os.path.join(out, "p4-smoke.service-evidence.json"))
  41:     neg_rec = load(os.path.join(out, "p4-negative.record.json"))
  42:     neg_ev = load(os.path.join(out, "p4-negative.service-evidence.json"))
  43:     tmp = tempfile.mkdtemp(prefix="rw-forge-")
  44:     ok = True
  45: 
  46:     def write(name, obj, raw=None):
  47:         p = os.path.join(tmp, name)
  48:         with open(p, "wb" if raw is not None else "w", **({} if raw is not None else {"encoding": "utf-8"})) as f:
  49:             f.write(raw) if raw is not None else json.dump(obj, f)
  50:         return p
  51: 
  52:     def expect(label, problems, reason):
  53:         nonlocal ok
  54:         hit = reason is not None and any(reason in p for p in problems)
  55:         good = (not problems) if reason is None else hit
  56:         ok &= good
  57:         print(("PASS " if good else "FAIL ") + label + ("" if good else f"  got {problems}"))
  58: 
  59:     # Originals are accepted.
  60:     expect("original smoke record accepted", cc.check(smoke_run, write("a.json", smoke_rec), write("ae.json", smoke_ev)), None)
  61:     expect("original negative record accepted", cc.check(neg_run, write("b.json", neg_rec), write("be.json", neg_ev)), None)
  62: 
  63:     # F8: declared choice changed in the run file, record's hash updated, original commands and service evidence untouched.
  64:     spec = load(smoke_run)
  65:     spec["actions"][0]["choice"] = "rush-response"
  66:     raw = json.dumps(spec).encode("utf-8")
  67:     rec8 = copy.deepcopy(smoke_rec)
  68:     rec8["run_file_sha256"] = hashlib.sha256(raw).hexdigest()
  69:     expect("F8 declared action changed, record rebound to the new file: rejected",
  70:            cc.check(write("f8.run.json", None, raw), write("f8.rec.json", rec8), write("f8.ev.json", smoke_ev)),
  71:            "not what the run file's action requires")
  72: 
  73:     # F9: fabricated intermediate state.
  74:     rec9 = copy.deepcopy(smoke_rec)
  75:     rec9["states"][1]["warehouse"]["availableCapacity"] = -500
  76:     rec9["states"][1]["completedScenarios"] = 999
  77:     expect("F9 fabricated intermediate state: rejected",
  78:            cc.check(smoke_run, write("f9.rec.json", rec9), write("f9.ev.json", smoke_ev)), "state after the action")
  79: 
  80:     # F10: a rejected attempt removed from the service's own log (the invalid-stage command, action 4).
  81:     ev10 = copy.deepcopy(neg_ev)
  82:     dropped = [a for a in ev10["attempts"] if isinstance(a.get("input"), dict) and a["input"].get("id") == "neg-stage"]
  83:     assert len(dropped) == 1, "control needs the negative run's invalid-stage attempt in the evidence"
  84:     ev10["attempts"] = [a for a in ev10["attempts"] if a is not dropped[0]]
  85:     for i, a in enumerate(ev10["attempts"]):
  86:         a["seq"] = i + 1
  87:     expect("F10 rejected attempt missing from service evidence: rejected",
  88:            cc.check(neg_run, write("f10.rec.json", neg_rec), write("f10.ev.json", ev10)), "command attempts after setup")
  89: 
  90:     print("FORGERY CONTROLS:", "PASS" if ok else "FAIL")
  91:     return 0 if ok else 1
  92: 
  93: 
  94: if __name__ == "__main__":
  95:     sys.exit(main(sys.argv))
FILE: tools/test_check_completion.py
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
  61:     def problems(self, mutate=None, ev_mutate=None, exit_code=0):
  62:         rec, ev = copy.deepcopy(self.good), copy.deepcopy(self.evidence)
  63:         if mutate:
  64:             mutate(rec)
  65:         if ev_mutate:
  66:             ev_mutate(ev)
  67:         return cc.check(self.run, self.write(rec), self.write(ev, "ev.json"), exit_code)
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
  90:     def test_record_for_a_different_or_edited_file(self):
  91:         self.assertTrue(self.problems(lambda r: r.update(run_file_sha256="0" * 64)))
  92:         self.assertTrue(self.problems(lambda r: r.update(run_id="other")))
  93: 
  94:     def test_raw_command_must_be_sent_exactly(self):
  95:         self.assertTrue(self.problems(lambda r: r["commands_sent"].__setitem__(1, dict(RAW, expectedRevision=1))))
  96: 
  97:     def test_client_exit_and_error(self):
  98:         self.assertTrue(self.problems(exit_code=1))
  99:         self.assertTrue(self.problems(lambda r: r.update(error="boom")))
 100: 
 101:     def test_record_must_match_service_evidence(self):
 102:         self.assertTrue(self.problems(ev_mutate=lambda e: e.update(state=S0)))
 103:         self.assertTrue(self.problems(ev_mutate=lambda e: e.update(events=[])))
 104:         self.assertTrue(self.problems(ev_mutate=lambda e: e.update(audit=[])))
 105:         self.assertTrue(self.problems(ev_mutate=lambda e: e["audit"][0].update(commandId="other")))
 106:         self.assertTrue(self.problems(lambda r: r["states"].__setitem__(1, dict(S1, history=[]))))
 107: 
 108:     # ---- binding to the service's attempt log (review P3 findings 8-10) ----
 109: 
 110:     def rejected_for(self, text, mutate=None, ev_mutate=None):
 111:         found = self.problems(mutate, ev_mutate)
 112:         self.assertTrue(any(text in p for p in found), f"expected a problem containing {text!r}, got {found}")
 113: 
 114:     def test_numbers_written_as_floats_are_the_same_numbers(self):
 115:         def floats(r):
 116:             r["states"][1] = dict(S1, revision=1.0)
 117:             r["states"][2] = dict(S1, revision=1.0)
 118:             r["final_state"] = dict(S1, revision=1.0)
 119:             r["commands_sent"][0] = dict(DECIDE, expectedRevision=0.0)
 120:         self.assertEqual(self.problems(floats, lambda e: e.update(state=dict(S1, revision=1.0))), [])
 121: 
 122:     def test_no_service_evidence_is_not_accepted_unless_explicitly_record_only(self):
 123:         self.assertTrue(any("no service evidence" in p for p in cc.check(self.run, self.write(self.good))))
 124:         self.assertEqual(cc.check(self.run, self.write(self.good), allow_no_evidence=True), [])
 125: 
 126:     def test_attempt_log_missing_or_not_contiguous(self):
 127:         self.rejected_for("no attempt log", ev_mutate=lambda e: e.pop("attempts"))
 128:         self.rejected_for("contiguous", ev_mutate=lambda e: e["attempts"][2].update(seq=9))
 129: 
 130:     def test_rejected_attempt_missing_from_the_service_log(self):
 131:         # The client says it sent two commands; the service logged only one after setup.
 132:         self.rejected_for("1 command attempts after setup", ev_mutate=lambda e: e["attempts"].pop())
 133: 
 134:     def test_extra_attempt_the_record_does_not_mention(self):
 135:         extra = {"seq": 4, "kind": "command", "actor": "local-test-identity", "input": {"id": "z"}, "control": None, "outcome": "rejected",
 136:                  "code": "invalid-command", "reason": None, "status": 400, "state": S1}
 137:         self.rejected_for("3 command attempts after setup", ev_mutate=lambda e: e["attempts"].append(extra))
 138: 
 139:     def test_typed_action_must_be_the_typed_command_the_run_file_asks_for(self):
 140:         def forge(choice=None, cid=None, rev=None, kind=None):
 141:             command = dict(DECIDE)
 142:             if choice: command["choice"] = choice
 143:             if cid: command["id"] = cid
 144:             if rev is not None: command["expectedRevision"] = rev
 145:             if kind: command["type"] = kind
 146:             def rec(r): r["commands_sent"][0] = command
 147:             def ev(e): e["attempts"][1]["input"] = command  # service saw the same forged command: only the run file can catch it
 148:             return rec, ev
 149:         for kwargs in ({"choice": "rush-response"}, {"cid": "t1-9"}, {"rev": 4}, {"kind": "reflect"}):
 150:             rec, ev = forge(**kwargs)
 151:             self.rejected_for("not what the run file's action requires", rec, ev)
 152: 
 153:     def test_service_must_have_received_what_the_record_says_was_sent(self):
 154:         self.rejected_for("received a different command", ev_mutate=lambda e: e["attempts"][1].update(input=dict(DECIDE, choice="rush-response")))
 155: 
 156:     def test_actor_must_match_the_run_file(self):
 157:         self.rejected_for("saw actor", ev_mutate=lambda e: e["attempts"][1].update(actor="intruder"))
 158:         self.rejected_for("saw actor", ev_mutate=lambda e: e["attempts"][2].update(actor=None))
 159: 
 160:     def test_response_must_match_the_service(self):
 161:         self.rejected_for("recorded response", lambda r: r["responses"][1].update(status=409))
 162:         self.rejected_for("recorded response", lambda r: r["responses"][1].update(reason="missing-role"))
 163:         self.rejected_for("recorded response", lambda r: r["responses"][0].update(replayed=True))
 164: 
 165:     def test_every_intermediate_state_must_match_the_service(self):
 166:         # Not in the history, so only the attempt binding can catch it.
 167:         self.rejected_for("state after the action", lambda r: r["states"].__setitem__(1, dict(S1, warehouse={"availableCapacity": 99})))
 168:         self.rejected_for("initial state", lambda r: r["states"].__setitem__(0, dict(S0, warehouse={"availableCapacity": 99})))
 169:         self.rejected_for("state after its last attempt", ev_mutate=lambda e: e.update(state=dict(S1, revision=7)))
 170: 
 171:     def test_setup_must_be_the_run_files_setup(self):
 172:         self.rejected_for("setup control", ev_mutate=lambda e: e["attempts"][0].update(input="complete"))
 173:         self.rejected_for("setup control", ev_mutate=lambda e: e["attempts"][0].update(outcome="rejected"))
 174:         self.rejected_for("setup control", ev_mutate=lambda e: e["attempts"][0].update(control="reset"))
 175: 
 176:     def test_unreadable_inputs(self):
 177:         p = os.path.join(self.dir, "bad.json")
 178:         with open(p, "w") as f:
 179:             f.write("{not json")
 180:         self.assertTrue(cc.check(self.run, p))
 181:         self.assertTrue(cc.check(self.run, self.write(self.good), p))
 182: 
 183: 
 184: if __name__ == "__main__":
 185:     unittest.main()
FILE: tools/run_harness.py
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
  48: def run_client(run_file, record, service_url):
  49:     args = [GODOT, "--headless", "--path", CLIENT, "--", f"--rw-run={run_file}", f"--rw-record={record}",
  50:             f"--rw-test-service={service_url}"]
  51:     return subprocess.run(args, capture_output=True, text=True, timeout=180)
  52: 
  53: 
  54: def git_head(path):
  55:     r = subprocess.run(["git", "-C", path, "rev-parse", "HEAD"], capture_output=True, text=True)
  56:     return r.stdout.strip()
  57: 
  58: 
  59: def main():
  60:     ap = argparse.ArgumentParser()
  61:     ap.add_argument("--service-dir", default=r"D:\ug-wt-rw-service")
  62:     ap.add_argument("--out", default=os.path.join(ROOT, "receipts", "phase4"))
  63:     ap.add_argument("runs", nargs="+")
  64:     a = ap.parse_args()
  65:     a.out = os.path.abspath(a.out)  # Godot resolves relative paths differently; always pass absolute ones.
  66:     os.makedirs(a.out, exist_ok=True)
  67:     summary = {"client_commit": git_head(ROOT), "service_commit": git_head(a.service_dir), "runs": {}}
  68:     ok_all = True
  69: 
  70:     proc, url = start_service(a.service_dir, "test", 8788)
  71:     try:
  72:         for run_file in a.runs:
  73:             run_file = os.path.abspath(run_file)
  74:             name = os.path.splitext(os.path.basename(run_file))[0]
  75:             record = os.path.join(a.out, f"{name}.record.json")
  76:             if os.path.exists(record):
  77:                 os.remove(record)
  78:             # Fresh service state per run comes from the run's own setup (goto), via ordinary commands.
  79:             r = run_client(run_file, record, url)
  80:             # Independent evidence, fetched by the harness (not the client) straight from the service.
  81:             evidence = os.path.join(a.out, f"{name}.service-evidence.json")
  82:             with urllib.request.urlopen(url + "/test/evidence", timeout=5) as resp, open(evidence, "wb") as f:
  83:                 f.write(resp.read())
  84:             problems = (check_completion.check(run_file, record, evidence, r.returncode)
  85:                         if os.path.exists(record) else ["no record written"])
  86:             accepted = not problems
  87:             ok_all &= accepted
  88:             summary["runs"][name] = {"client_exit": r.returncode, "accepted": accepted, "problems": problems}
  89:             print(("ACCEPTED " if accepted else "REJECTED ") + name, problems or "")
  90:     finally:
  91:         stop(proc)
  92: 
  93:     # Control: a live service must be refused by the debug client (exit 2, error recorded).
  94:     proc, url = start_service(a.service_dir, "live", 8789)
  95:     try:
  96:         record = os.path.join(a.out, "control-live-service.record.json")
  97:         r = run_client(os.path.abspath(a.runs[0]), record, url)
  98:         rec = json.load(open(record, encoding="utf-8")) if os.path.exists(record) else {}
  99:         refused = r.returncode == 2 and "not the isolated test service" in str(rec.get("error", ""))
 100:         ok_all &= refused
 101:         summary["control_live_service_refused"] = refused
 102:         print(("PASS " if refused else "FAIL ") + "control: debug client refuses to run against a live service")
 103:     finally:
 104:         stop(proc)
 105: 
 106:     summary["verdict"] = "PASS" if ok_all else "FAIL"
 107:     with open(os.path.join(a.out, "run-harness.json"), "w", encoding="utf-8") as f:
 108:         json.dump(summary, f, indent=2)
 109:     print("RUN HARNESS:", summary["verdict"])
 110:     return 0 if ok_all else 1
 111: 
 112: 
 113: if __name__ == "__main__":
 114:     sys.exit(main())

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$p='"'tools/check_completion.py'; "'$n=0; Get-Content -LiteralPath $p | ForEach-Object { $n++; '"'{0,4}: {1}' -f "'$n,$_ }' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "rg -n '"'^([0-9]+'"\\.|VERDICT:|\\*\\*[0-9]+\\.|- \\*\\*|P[13] finding)' receipts/roundP3-codex.md; Get-Content -LiteralPath 'receipts/phase4/phase4-check.txt'; Get-Content -LiteralPath 'receipts/phase4/phase4-check.json'; Get-Content -LiteralPath 'receipts/phase4/run-harness.json'" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths=@('"'client/debug/run_executor.gd','client/harness/runs/p4-smoke.json','client/harness/runs/p4-negative.json','tools/forgery_controls.py'); foreach("'$p in $paths) { Write-Output "FILE: $p"; $n=0; Get-Content -LiteralPath $p | ForEach-Object { $n++; '"'{0,4}: {1}' -f "'$n,$_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 240ms:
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
  15:   - the client exited non-zero (when the exit code is supplied)
  16:   - no service evidence is supplied (unless --no-service-evidence is passed, for record-only unit checks)
  17:   - with service evidence: the service's state differs from the record's final state; the service's
  18:     accepted-command log differs from [setup commands] + [commands the record says were accepted];
  19:     or the service's denial audit differs from the commands the record says were denied
  20:   - with service evidence, against the service's attempt log (every attempt, accepted or rejected, with the
  21:     state after it): the setup control is not the run file's setup; the number of attempts after setup is not the
  22:     number of actions; for any action, the command the client says it sent, the command the service received,
  23:     the actor, the response (status, code, reason, replayed) and the state after it differ; a typed action
  24:     (decide, reflect, complete) was not sent as that type, with the id and revision the client's own prior state implies
  25: 
  26: Usage: python tools/check_completion.py <run.json> <record.json> <service-evidence.json> [--client-exit=N]
  27:        python tools/check_completion.py <run.json> <record.json> --no-service-evidence   (record-only, not for acceptance)
  28: exit 0 = accepted, 1 = rejected
  29: """
  30: import hashlib
  31: import json
  32: import sys
  33: 
  34: DEFAULT_ACTOR = "local-test-identity"
  35: TYPED = ("decide", "reflect", "complete")
  36: 
  37: 
  38: def _norm(x):
  39:     """Canonical form for field-for-field comparison: Godot writes 1 as 1.0, the service writes 1; bool stays distinct from int."""
  40:     if isinstance(x, bool):
  41:         return ("bool", x)
  42:     if isinstance(x, float) and x.is_integer():
  43:         return int(x)
  44:     if isinstance(x, dict):
  45:         return {k: _norm(v) for k, v in x.items()}
  46:     if isinstance(x, list):
  47:         return [_norm(v) for v in x]
  48:     return x
  49: 
  50: 
  51: def _eq(a, b):
  52:     return _norm(a) == _norm(b)
  53: 
  54: REQUIRED = ["run_id", "run_file_sha256", "actions_run", "assertions_run", "assertions_passed", "checkpoints_hit",
  55:             "results", "commands_sent", "responses", "states", "final_state"]
  56: 
  57: 
  58: def _dig(state, path):
  59:     cur = state
  60:     for part in path.split("."):
  61:         if not isinstance(cur, dict) or part not in cur:
  62:             return None
  63:         cur = cur[part]
  64:     return cur
  65: 
  66: 
  67: def _same(a, b):
  68:     num = (int, float)
  69:     if isinstance(a, num) and not isinstance(a, bool) and isinstance(b, num) and not isinstance(b, bool):
  70:         return float(a) == float(b)
  71:     return type(a) is type(b) and a == b
  72: 
  73: 
  74: def evaluate(assertion, states, responses, actions_run):
  75:     """Recompute one assertion. Returns (actual, passed)."""
  76:     after = int(assertion.get("after_action", actions_run))
  77:     if "path" in assertion:
  78:         if not 0 <= after < len(states):
  79:             return None, False
  80:         actual = _dig(states[after], str(assertion["path"]))
  81:     elif "response" in assertion:
  82:         if not 1 <= after <= len(responses):
  83:             return None, False
  84:         actual = responses[after - 1].get(str(assertion["response"]))
  85:     else:
  86:         return None, False
  87:     return actual, _same(actual, assertion.get("equals"))
  88: 
  89: 
  90: def bind_attempts(spec, rec, ev):
  91:     """Bind the record to the service's own attempt log, field for field. Returns a list of problems."""
  92:     problems = []
  93:     attempts = ev.get("attempts")
  94:     if not isinstance(attempts, list) or not all(isinstance(a, dict) for a in attempts):
  95:         return ["service evidence has no attempt log"]
  96:     if [a.get("seq") for a in attempts] != list(range(1, len(attempts) + 1)):
  97:         return ["service attempt log is not a contiguous sequence from 1"]
  98:     setup_at = max((i for i, a in enumerate(attempts) if a.get("kind") == "control"), default=None)
  99:     if setup_at is None:
 100:         return ["service attempt log has no setup control before the run"]
 101:     setup = attempts[setup_at]
 102:     want_stage = spec.get("setup", {}).get("goto", "briefing")
 103:     if not (setup.get("control") == "goto" and setup.get("input") == want_stage and setup.get("outcome") == "accepted"):
 104:         problems.append(f"the service's last setup control is not an accepted goto {want_stage!r}: "
 105:                         f"{setup.get('control')!r} {setup.get('input')!r} {setup.get('outcome')!r}")
 106:     if not _eq(rec["states"][0], setup.get("state")):
 107:         problems.append("recorded initial state differs from the service state after setup")
 108:     run_attempts = attempts[setup_at + 1:]
 109:     actions = spec.get("actions", [])
 110:     if len(run_attempts) != len(actions):
 111:         problems.append(f"service logged {len(run_attempts)} command attempts after setup; the run file has {len(actions)} actions")
 112:         return problems
 113:     last_state = run_attempts[-1].get("state") if run_attempts else setup.get("state")
 114:     if not _eq(ev.get("state"), last_state):
 115:         problems.append("service state differs from the state after its last attempt")
 116:     run_id = spec.get("run_id")
 117:     for i, (action, att) in enumerate(zip(actions, run_attempts)):
 118:         label = f"action {i + 1}"
 119:         sent = rec["commands_sent"][i]
 120:         prior = rec["states"][i]
 121:         if not isinstance(rec["responses"][i], dict) or not isinstance(prior, dict):
 122:             problems.append(f"{label}: recorded response or state is not an object")
 123:             continue
 124:         # What this action must have turned into, derived from the run file and the client's own prior state.
 125:         if "raw" in action:
 126:             expected = action["raw"]
 127:         elif action.get("type") in TYPED:
 128:             expected = {"id": f"{run_id}-{i + 1}", "expectedRevision": prior.get("revision"), "type": action["type"]}
 129:             if action["type"] == "decide":
 130:                 expected["choice"] = str(action.get("choice", ""))
 131:         else:
 132:             expected = action
 133:         if not _eq(sent, expected):
 134:             problems.append(f"{label}: the command the record says was sent is not what the run file's action requires")
 135:         if not _eq(att.get("input"), sent):
 136:             problems.append(f"{label}: the service received a different command than the record says was sent")
 137:         who = action.get("actor")
 138:         want_actor = DEFAULT_ACTOR if who is None else (None if who == "" else who)
 139:         if att.get("actor") != want_actor:
 140:             problems.append(f"{label}: the service saw actor {att.get('actor')!r}, the run file requires {want_actor!r}")
 141:         resp = rec["responses"][i]
 142:         seen = {"status": att.get("status"), "code": att.get("code") or "", "reason": att.get("reason") or "",
 143:                 "replayed": att.get("outcome") == "replayed"}
 144:         if not _eq({k: resp.get(k) for k in seen}, seen):
 145:             problems.append(f"{label}: recorded response {json.dumps({k: resp.get(k) for k in seen})} != service {json.dumps(seen)}")
 146:         if not _eq(rec["states"][i + 1], att.get("state")):
 147:             problems.append(f"{label}: recorded state after the action differs from the service's state after that attempt")
 148:     return problems
 149: 
 150: 
 151: def check(run_path, record_path, evidence_path=None, client_exit=None, allow_no_evidence=False):
 152:     problems = []
 153:     with open(run_path, "rb") as f:
 154:         raw = f.read()
 155:     spec = json.loads(raw.decode("utf-8"))
 156:     try:
 157:         with open(record_path, encoding="utf-8") as f:
 158:             rec = json.load(f)
 159:     except (OSError, ValueError) as e:
 160:         return [f"record unreadable: {e}"]
 161:     if not isinstance(rec, dict):
 162:         return ["record is not an object"]
 163:     if "error" in rec:
 164:         problems.append(f"run reported error: {rec['error']}")
 165:     for k in REQUIRED:
 166:         if k not in rec:
 167:             problems.append(f"missing field: {k}")
 168:     if problems:
 169:         return problems
 170:     # Recorded, but reported together with every other problem so the reasons are complete.
 171:     exit_problem = [f"client exited {client_exit}"] if client_exit is not None and client_exit != 0 else []
 172: 
 173:     actions = spec.get("actions", [])
 174:     assertions = spec.get("assertions", [])
 175:     expected_cps = [c["name"] for c in spec.get("checkpoints", [])]
 176:     n = len(actions)
 177: 
 178:     if rec["run_id"] != spec.get("run_id"):
 179:         problems.append(f"run_id {rec['run_id']!r} != {spec.get('run_id')!r}")
 180:     if str(rec["run_file_sha256"]).lower() != hashlib.sha256(raw).hexdigest():
 181:         problems.append("run_file_sha256 does not match the run file on disk")
 182:     if rec["actions_run"] != n:
 183:         problems.append(f"actions_run {rec['actions_run']} != {n} in run file")
 184:     if len(rec["commands_sent"]) != n or len(rec["responses"]) != n or len(rec["states"]) != n + 1:
 185:         problems.append("commands_sent/responses/states lengths do not match the run file's actions")
 186:     if rec["assertions_run"] != len(assertions):
 187:         problems.append(f"assertions_run {rec['assertions_run']} != {len(assertions)} in run file")
 188:     if list(rec["checkpoints_hit"]) != expected_cps:
 189:         problems.append(f"checkpoints_hit {rec['checkpoints_hit']} != required {expected_cps}")
 190:     results = rec["results"]
 191:     if not isinstance(results, list) or [r.get("assertion") for r in results] != assertions:
 192:         problems.append("results do not list the run file's assertions, in order")
 193:     if problems:
 194:         return problems + exit_problem
 195:     problems.extend(exit_problem)
 196: 
 197:     # Raw actions must have been sent exactly as written.
 198:     for i, action in enumerate(actions):
 199:         if "raw" in action and rec["commands_sent"][i] != action["raw"]:
 200:             problems.append(f"action {i + 1}: raw command sent differs from the run file")
 201: 
 202:     # Recompute every assertion; never trust the record's own pass flags.
 203:     recomputed_pass = 0
 204:     for i, a in enumerate(assertions):
 205:         actual, ok = evaluate(a, rec["states"], rec["responses"], n)
 206:         if ok:
 207:             recomputed_pass += 1
 208:         else:
 209:             problems.append(f"assertion {i + 1} fails on recomputation: {json.dumps(a)} actual={json.dumps(actual)}")
 210:         if not _same(results[i].get("actual"), actual) and not (results[i].get("actual") is None and actual is None):
 211:             problems.append(f"assertion {i + 1}: record's actual {json.dumps(results[i].get('actual'))} != recomputed {json.dumps(actual)}")
 212:     if rec["assertions_passed"] != recomputed_pass:
 213:         problems.append(f"assertions_passed {rec['assertions_passed']} != recomputed {recomputed_pass}")
 214:     if rec["states"][-1] != rec["final_state"]:
 215:         problems.append("final_state differs from the last recorded state")
 216: 
 217:     if not evidence_path and not allow_no_evidence:
 218:         problems.append("no service evidence supplied: a record is only accepted against the service's own attempt log")
 219:     if evidence_path:
 220:         try:
 221:             with open(evidence_path, encoding="utf-8") as f:
 222:                 ev = json.load(f)
 223:         except (OSError, ValueError) as e:
 224:             return problems + [f"service evidence unreadable: {e}"]
 225:         if ev.get("state") != rec["final_state"]:
 226:             problems.append("service state differs from the record's final state")
 227:         accepted = [c for c, r in zip(rec["commands_sent"], rec["responses"]) if r.get("status") == 200 and not r.get("replayed")]
 228:         denied_ids = [c.get("id") if isinstance(c, dict) else None
 229:                       for c, r in zip(rec["commands_sent"], rec["responses"]) if r.get("code") == "permission-denied"]
 230:         events = ev.get("events", [])
 231:         setup = [e for e in events if isinstance(e, dict) and str(e.get("id", "")).startswith("goto-")]
 232:         if events != setup + accepted:
 233:             problems.append("service accepted-command log differs from setup + commands the record says were accepted")
 234:         # Each recorded state must carry exactly the history the service logged up to that point.
 235:         count = len(setup)
 236:         for i, state in enumerate(rec["states"]):
 237:             if i > 0:
 238:                 r = rec["responses"][i - 1]
 239:                 if r.get("status") == 200 and not r.get("replayed"):
 240:                     count += 1
 241:             if not isinstance(state, dict) or state.get("history") != events[:count]:
 242:                 problems.append(f"recorded state {i} history does not match the service log at that point")
 243:                 break
 244:         # The audit log is append-only across runs, so this run's denials must be its most recent entries.
 245:         audit_ids = [a.get("commandId") for a in ev.get("audit", [])]
 246:         if len(denied_ids) > len(audit_ids):
 247:             problems.append("record claims more permission denials than the service audited")
 248:         elif denied_ids and audit_ids[-len(denied_ids):] != denied_ids:
 249:             problems.append("service denial audit does not match the commands the record says were denied")
 250:         problems.extend(bind_attempts(spec, rec, ev))
 251:     return problems
 252: 
 253: 
 254: def main(argv):
 255:     flags = [a for a in argv[1:] if a.startswith("--")]
 256:     args = [a for a in argv[1:] if not a.startswith("--")]
 257:     client_exit = None
 258:     for a in flags:
 259:         if a.startswith("--client-exit="):
 260:             client_exit = int(a.split("=", 1)[1])
 261:     no_evidence = "--no-service-evidence" in flags
 262:     if len(args) not in (2, 3) or (len(args) == 3 and no_evidence):
 263:         print(__doc__)
 264:         return 2
 265:     problems = check(args[0], args[1], args[2] if len(args) == 3 else None, client_exit, allow_no_evidence=no_evidence)
 266:     if problems:
 267:         print("REJECTED")
 268:         for p in problems:
 269:             print(" -", p)
 270:         return 1
 271:     print("ACCEPTED")
 272:     return 0
 273: 
 274: 
 275: if __name__ == "__main__":
 276:     sys.exit(main(sys.argv))

 succeeded in 263ms:
40:1. DebugConsole is excluded from player builds, verified by an export scan AND a smoke test on the exported client that attempts debug controls, with the build failing if any succeed. Is the control run (debug build detected by the same scan and probe) sound evidence that the player result is meaningful? Any route to the console the probe misses?
41:2. Privileged controls (state, goto, fixture/equipment) target an isolated test service only. Normal commands still pass server-side permission and revision checks, with negative tests covering both. Can any privileged control write state directly, skip reduceWorld, or be reached on a live service?
42:3. Scripted runs end with a completion record of actions and assertions run; the runner rejects any run whose counts do not match the file or that lacks required checkpoints. Can a record pass check_completion.py while not reflecting the run actually performed?
43:4. Performance is a separate live wall-clock benchmark (not Movie Maker) with warm-up, fixed duration, identical settings, average plus 1% low frame time, and a stall threshold stated in advance. Are the statistics computed correctly? Is it correctly marked record-only before L22?
44:5. Architecture: does the Godot client own any rule, compute any effect, or accept state that did not come from the service? Is service/scenario command-sequence parity (including stale-revision and id-conflict) actually tested, directly and over HTTP?
45:6. One JSON schema defined once; GDScript types generated from it; a check fails if types are stale.
46:7. Anything claimed as stronger than the evidence shows, or any spend, credential or publishing step.
4053:4. **BLOCKING ���?" Stale generated definitions can pass the check (requirement 6).** [check_types.py:20](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_types.py:20>) compares only the embedded schema hash. An in-memory change of `STAGE_CONSEQUENCE` from `"consequence"` to `"complete"` still returned `TYPES CURRENT`. One schema and a generator exist, but the check must compare the complete generated output. The receipt���?Ts `generated_types_current` result establishes matching fingerprints, not matching definitions. Standalone exporting in [export_check.py:41](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/export_check.py:41>) also does not invoke this check.
4055:5. **NOTE ���?" Current export evidence is meaningful, but control coverage is weaker than claimed (requirement 1).** [export-check.json:6](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/export-check.json:6>) records a clean player scan and unsuccessful player probe; its debug control records debug resources and successful F12 interaction. However, [export_check.py:111](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/export_check.py:111>) accepts `any_succeeded`, which includes the debug-build flag alone. A future broken console probe could therefore pass the positive control. [probe.gd:22](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/probe.gd:22>) attempts F12, but not scripted-run entry or reset/goto/fixture calls; ���?oevery route���?? exceeds its coverage.
4057:6. **NOTE ���?" Service ownership and sequence parity are supported within the reviewed scope (requirement 5).** [service_client.gd:17](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/core/service_client.gd:17>) obtains state through service responses; the reviewed client code computes no gameplay effects. [world-service.test.ts:36](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts:36) tests direct parity and rebuild; line 125 tests HTTP parity, including stale revision, ID conflict and replay. Fixtures/goto use ordinary reducer commands. Reset uses `createWorld()` ([world-service.ts:72](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:72)), so the claim that every privileged control only replays commands needs qualification.
4059:7. **NOTE ���?" Evidence claims need narrowing; no spend, credential or publishing step found (requirement 7).** [phase4_check.py:6](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/phase4_check.py:6>) claims a broken-script parse control, but its execution and receipts show only the normal parse check. The deliberate gdUnit assertion failure proves a different control. Read-only checks reconfirmed acceptance of smoke/negative records, rejection of the unchanged wrong-assertion record, and matching schema hashes. Full export/service runs were assessed from supplied receipts; no files were changed.
4061:VERDICT: BLOCKED
4064:1. **BLOCKING ���?" Permission checks are missing (requirement 2).** [scenario.ts:86](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/scenario.ts:86) checks command shape, revision, ID and stage, but has no actor/role permission check or permission-denial audit. The ���?onormal commands���?? negative test checks stale revision and invalid stage ([world-service.test.ts:95](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts:95)). The negative receipt supports revision enforcement, not permission enforcement. Test/live isolation does hold: live HTTP routes return 404 and service methods refuse privileged controls.
4066:2. **BLOCKING ���?" Completion records can contradict the run and still pass (requirement 3).** [check_completion.py:59](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:59>) trusts `passed` without comparing assertion identities or actual values with expectations. In memory, changing only `assertions_passed` and `passed` in the wrong-assertion control made it pass while retaining actual **20**, expected **60**. Records stripped of response and assertion details also passed. Counts, file hashes and checkpoint names are checked correctly, but do not establish actions/assertions actually performed. [run_harness.py:81](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/run_harness.py:81>) additionally ignores the client exit status when accepting a run.
4068:3. **BLOCKING ���?" The benchmark can record the wrong workload (requirement 4).** [benchmark.gd:34](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/benchmark.gd:34>) ignores scene-loading errors, then measures and exits successfully. An unavailable requested scene can therefore produce an accepted report for the existing scene. Also, the configured `medium` preset ([bench_config.json:5](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/bench_config.json:5>)) is neither applied nor recorded. The wall-clock sampling, average, slowest-1% calculation and percentile calculation are correct. [bench-selftest.json:4](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/bench-selftest.json:4>) supports a 30-second selftest after 10-second warm-up, with a predefined 100ms stall threshold and explicit record-only status before L22; it does not establish identical configured settings.
4070:4. **BLOCKING ���?" Stale generated definitions can pass the check (requirement 6).** [check_types.py:20](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_types.py:20>) compares only the embedded schema hash. An in-memory change of `STAGE_CONSEQUENCE` from `"consequence"` to `"complete"` still returned `TYPES CURRENT`. One schema and a generator exist, but the check must compare the complete generated output. The receipt���?Ts `generated_types_current` result establishes matching fingerprints, not matching definitions. Standalone exporting in [export_check.py:41](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/export_check.py:41>) also does not invoke this check.
4072:5. **NOTE ���?" Current export evidence is meaningful, but control coverage is weaker than claimed (requirement 1).** [export-check.json:6](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/export-check.json:6>) records a clean player scan and unsuccessful player probe; its debug control records debug resources and successful F12 interaction. However, [export_check.py:111](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/export_check.py:111>) accepts `any_succeeded`, which includes the debug-build flag alone. A future broken console probe could therefore pass the positive control. [probe.gd:22](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/probe.gd:22>) attempts F12, but not scripted-run entry or reset/goto/fixture calls; ���?oevery route���?? exceeds its coverage.
4074:6. **NOTE ���?" Service ownership and sequence parity are supported within the reviewed scope (requirement 5).** [service_client.gd:17](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/core/service_client.gd:17>) obtains state through service responses; the reviewed client code computes no gameplay effects. [world-service.test.ts:36](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts:36) tests direct parity and rebuild; line 125 tests HTTP parity, including stale revision, ID conflict and replay. Fixtures/goto use ordinary reducer commands. Reset uses `createWorld()` ([world-service.ts:72](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:72)), so the claim that every privileged control only replays commands needs qualification.
4076:7. **NOTE ���?" Evidence claims need narrowing; no spend, credential or publishing step found (requirement 7).** [phase4_check.py:6](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/phase4_check.py:6>) claims a broken-script parse control, but its execution and receipts show only the normal parse check. The deliberate gdUnit assertion failure proves a different control. Read-only checks reconfirmed acceptance of smoke/negative records, rejection of the unchanged wrong-assertion record, and matching schema hashes. Full export/service runs were assessed from supplied receipts; no files were changed.
4078:VERDICT: BLOCKED
6437:P1 findings re-check:
6439:1. **NOTE �?" P1 permission checks: resolved.** [world-service.ts:91](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:91) validates identity and technician-role permission before invoking the reducer, and audits denials. Negative tests cover permission and revision failures; the negative receipt contains independent denial evidence.
6441:2. **BLOCKING �?" P1 completion-record trust: partially resolved.** [check_completion.py:115](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:115>) recomputes assertions, and the runner now checks client exit status. The original flipped-flags attack fails, but findings 8�?"10 below demonstrate remaining acceptance gaps.
6443:3. **NOTE �?" P1 wrong benchmark scene: resolved.** [benchmark.gd:35](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/benchmark.gd:35>) rejects missing/loading failures and verifies the current scene before sampling. The [missing-scene control](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/control/control-missing-scene.json:2>) demonstrates rejection. [bench_config.json:6](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/bench_config.json:6>) explicitly defers the unavailable �?omedium�?? preset to L22.
6445:4. **NOTE �?" P1 hash-only stale-types check: resolved.** [check_types.py:25](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_types.py:25>) compares complete freshly generated contents. [phase4-check.txt:18](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/phase4-check.txt:18>) records rejection of an edited constant with its hash untouched. Export checking now invokes the freshness check.
6447:5. **NOTE �?" P1 export-control coverage: partially resolved.** [export_check.py:111](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/export_check.py:111>) requires specific console routes to succeed in the debug control; the debug flag alone cannot pass. Actual scripted-run invocation and privileged command execution remain unprobed.
6449:6. **NOTE �?" P1 architecture/parity qualification: partially resolved.** Service ownership and direct/HTTP parity remain supported. [world-service.ts:12](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:12) now accurately distinguishes reset from command replay, but [debug_console.gd:5](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/debug/debug_console.gd:5>) still claims every privileged control only replays commands.
6451:7. **NOTE �?" P1 missing parse control: resolved.** [phase4_check.py:71](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/phase4_check.py:71>) creates a broken-script control, and [phase4-check.txt:38](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/phase4-check.txt:38>) records its rejection. No spend, credential or publishing step was identified in the reviewed harness.
6455:8. **BLOCKING �?" Declared actions are not bound to recorded commands.** [check_completion.py:109](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:109>) compares only `raw` actions with the specification. In memory, changing the smoke run�?Ts declared choice from `seek-support` to `rush-response` and updating the record�?Ts file hash still accepted the original `seek-support` record against untouched service evidence: `check()` returned `[]`. Actor overrides are also absent from this binding. Validate every command and acting identity against its declared action; the current receipts do not establish that the specified run was performed.
6457:9. **BLOCKING �?" Fabricated intermediate state can satisfy assertions.** [check_completion.py:146](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:146>) verifies intermediate states�?T histories, rather than their complete contents. With the smoke specification and service evidence unchanged, intermediate values of `completedScenarios=999` and `availableCapacity=-500` were accepted. A separate in-memory run expecting capacity **999** also passed after its intermediate state and assertion result were forged, while the untouched service evidence showed **60**. Recomputing assertions from unauthenticated client snapshots does not establish service-owned outcomes. Validate complete intermediate states against service-owned evidence.
6459:10. **BLOCKING �?" Several recorded command attempts cannot be independently verified.** [world-service.ts:106](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:106) logs accepted, non-replayed commands; the separate audit covers permission denials. [/test/evidence:117](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/http-server.ts:117) therefore contains no independent record of invalid-command, invalid-stage, stale-revision, ID-conflict or replay responses. Negative-run actions 3, 4, 5, 7 and 8 could be omitted while leaving this evidence unchanged and their client entries fabricated. Record every attempt, identity, result and returned state. The wrong-assertion control proves recomputation can fail, but does not cover this gap.
6461:11. **NOTE �?" Export receipts support exclusion and the listed detection routes.** [export-check.json:10](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/export-check.json:10>) records a clean player scan and failed player probe routes; its debug control detects both scripts and successfully opens the console with F12. This is meaningful positive-control evidence. However, [probe.gd:14](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/probe.gd:14>) does not invoke `--rw-run`, reset, goto or fixture controls. Boot returns immediately into probe mode, so scripted-run entry is not exercised. Narrow �?oevery route�?? claims accordingly.
6463:12. **NOTE �?" Service enforcement and parity are supported, with two console qualifications.** [world-service.test.ts:37](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts:37) and [HTTP tests:173](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts:173) test scenario parity, stale revision, replay and ID conflict. Reviewed client code computes no gameplay effects; fixture/goto replay commands, and live services refuse mutating privileged routes. Reset intentionally restores `createWorld()`. Also, [debug_console.gd:56](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/debug/debug_console.gd:56>) reads state without checking test mode, so a configured live URL succeeds. This exposes the ordinary fictional read model, but contradicts the advertised every-control isolation restriction.
6465:13. **NOTE �?" Performance evidence supports a record-only harness self-test.** [benchmark.gd:73](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/benchmark.gd:73>) uses wall-clock intervals; average frame time, reciprocal average FPS, slowest-1% calculation and nearest-rank p99 are correct. Receipt averages agree with frame count and measured duration. [bench-selftest.json:4](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/bench-selftest.json:4>) demonstrates 30 seconds after a 10-second warm-up, fixed recorded settings and a predefined 100ms stall threshold. It establishes no level-performance acceptance; record-only status and the unresolved allowed-stall count are explicit.
6467:14. **NOTE �?" Schema freshness is supported; schema-version generation remains hardcoded.** The reviewed schema and generated types match, and the edited-types control fails. However, [gen-gdscript.ts:36](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema/gen-gdscript.ts:36) emits `SCHEMA_VERSION := 1` independently of the schema�?Ts version constant. Current values agree; derive this value from the schema to prevent future fresh generation from preserving an outdated version.
6469:15. **NOTE �?" Verification limits.** [phase4-check.json:5](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/phase4-check.json:5>) reports passing checks and controls, but its overall PASS does not resolve findings 8�?"10. This review used source inspection, supplied receipts and non-writing in-memory checks; exports, Godot runs and service suites were not rerun. No files were changed, and no spend, credential or publishing action was performed.
6471:VERDICT: BLOCKED
6474:P1 findings re-check:
6476:1. **NOTE �?" P1 permission checks: resolved.** [world-service.ts:91](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:91) validates identity and technician-role permission before invoking the reducer, and audits denials. Negative tests cover permission and revision failures; the negative receipt contains independent denial evidence.
6478:2. **BLOCKING �?" P1 completion-record trust: partially resolved.** [check_completion.py:115](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:115>) recomputes assertions, and the runner now checks client exit status. The original flipped-flags attack fails, but findings 8�?"10 below demonstrate remaining acceptance gaps.
6480:3. **NOTE �?" P1 wrong benchmark scene: resolved.** [benchmark.gd:35](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/benchmark.gd:35>) rejects missing/loading failures and verifies the current scene before sampling. The [missing-scene control](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/control/control-missing-scene.json:2>) demonstrates rejection. [bench_config.json:6](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/bench_config.json:6>) explicitly defers the unavailable �?omedium�?? preset to L22.
6482:4. **NOTE �?" P1 hash-only stale-types check: resolved.** [check_types.py:25](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_types.py:25>) compares complete freshly generated contents. [phase4-check.txt:18](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/phase4-check.txt:18>) records rejection of an edited constant with its hash untouched. Export checking now invokes the freshness check.
6484:5. **NOTE �?" P1 export-control coverage: partially resolved.** [export_check.py:111](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/export_check.py:111>) requires specific console routes to succeed in the debug control; the debug flag alone cannot pass. Actual scripted-run invocation and privileged command execution remain unprobed.
6486:6. **NOTE �?" P1 architecture/parity qualification: partially resolved.** Service ownership and direct/HTTP parity remain supported. [world-service.ts:12](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:12) now accurately distinguishes reset from command replay, but [debug_console.gd:5](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/debug/debug_console.gd:5>) still claims every privileged control only replays commands.
6488:7. **NOTE �?" P1 missing parse control: resolved.** [phase4_check.py:71](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/phase4_check.py:71>) creates a broken-script control, and [phase4-check.txt:38](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/phase4-check.txt:38>) records its rejection. No spend, credential or publishing step was identified in the reviewed harness.
6492:8. **BLOCKING �?" Declared actions are not bound to recorded commands.** [check_completion.py:109](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:109>) compares only `raw` actions with the specification. In memory, changing the smoke run�?Ts declared choice from `seek-support` to `rush-response` and updating the record�?Ts file hash still accepted the original `seek-support` record against untouched service evidence: `check()` returned `[]`. Actor overrides are also absent from this binding. Validate every command and acting identity against its declared action; the current receipts do not establish that the specified run was performed.
6494:9. **BLOCKING �?" Fabricated intermediate state can satisfy assertions.** [check_completion.py:146](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:146>) verifies intermediate states�?T histories, rather than their complete contents. With the smoke specification and service evidence unchanged, intermediate values of `completedScenarios=999` and `availableCapacity=-500` were accepted. A separate in-memory run expecting capacity **999** also passed after its intermediate state and assertion result were forged, while the untouched service evidence showed **60**. Recomputing assertions from unauthenticated client snapshots does not establish service-owned outcomes. Validate complete intermediate states against service-owned evidence.
6496:10. **BLOCKING �?" Several recorded command attempts cannot be independently verified.** [world-service.ts:106](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:106) logs accepted, non-replayed commands; the separate audit covers permission denials. [/test/evidence:117](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/http-server.ts:117) therefore contains no independent record of invalid-command, invalid-stage, stale-revision, ID-conflict or replay responses. Negative-run actions 3, 4, 5, 7 and 8 could be omitted while leaving this evidence unchanged and their client entries fabricated. Record every attempt, identity, result and returned state. The wrong-assertion control proves recomputation can fail, but does not cover this gap.
6498:11. **NOTE �?" Export receipts support exclusion and the listed detection routes.** [export-check.json:10](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/export-check.json:10>) records a clean player scan and failed player probe routes; its debug control detects both scripts and successfully opens the console with F12. This is meaningful positive-control evidence. However, [probe.gd:14](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/probe.gd:14>) does not invoke `--rw-run`, reset, goto or fixture controls. Boot returns immediately into probe mode, so scripted-run entry is not exercised. Narrow �?oevery route�?? claims accordingly.
6500:12. **NOTE �?" Service enforcement and parity are supported, with two console qualifications.** [world-service.test.ts:37](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts:37) and [HTTP tests:173](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts:173) test scenario parity, stale revision, replay and ID conflict. Reviewed client code computes no gameplay effects; fixture/goto replay commands, and live services refuse mutating privileged routes. Reset intentionally restores `createWorld()`. Also, [debug_console.gd:56](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/debug/debug_console.gd:56>) reads state without checking test mode, so a configured live URL succeeds. This exposes the ordinary fictional read model, but contradicts the advertised every-control isolation restriction.
6502:13. **NOTE �?" Performance evidence supports a record-only harness self-test.** [benchmark.gd:73](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/benchmark.gd:73>) uses wall-clock intervals; average frame time, reciprocal average FPS, slowest-1% calculation and nearest-rank p99 are correct. Receipt averages agree with frame count and measured duration. [bench-selftest.json:4](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/bench-selftest.json:4>) demonstrates 30 seconds after a 10-second warm-up, fixed recorded settings and a predefined 100ms stall threshold. It establishes no level-performance acceptance; record-only status and the unresolved allowed-stall count are explicit.
6504:14. **NOTE �?" Schema freshness is supported; schema-version generation remains hardcoded.** The reviewed schema and generated types match, and the edited-types control fails. However, [gen-gdscript.ts:36](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema/gen-gdscript.ts:36) emits `SCHEMA_VERSION := 1` independently of the schema�?Ts version constant. Current values agree; derive this value from the schema to prevent future fresh generation from preserving an outdated version.
6506:15. **NOTE �?" Verification limits.** [phase4-check.json:5](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/phase4-check.json:5>) reports passing checks and controls, but its overall PASS does not resolve findings 8�?"10. This review used source inspection, supplied receipts and non-writing in-memory checks; exports, Godot runs and service suites were not rerun. No files were changed, and no spend, credential or publishing action was performed.
6508:VERDICT: BLOCKED
PASS service_tests_and_typecheck
deprecated, please use `oxc` instead.[39m
[33mThe plugin "vite-tsconfig-paths" is detected. Vite now supports tsconfig paths resolution natively via the [1mresolve.tsconfigPaths[22m option. You can remove the plugin and set [1mresolve.tsconfigPaths: true[22m in your Vite config instead.[39m
[33m(!) Your Vite config uses features that are unsupported by `configLoader: 'native'`, which is planned to become the default in a future major version of Vite:
  - `__dirname` (vitest.config.mts:80:25). Use `import.meta.dirname` instead
Set `VITE_CONFIG_NATIVE_IGNORE_WARNING=true` to suppress this warning.[39m
[2m12:42:34 pm[22m [33m[1m[vite][22m[39m [33mwarning: `esbuild` option was specified by "vitest:project" plugin. This option is deprecated, please use `oxc` instead.[39m
[33mThe plugin "vite-tsconfig-paths" is detected. Vite now supports tsconfig paths resolution natively via the [1mresolve.tsconfigPaths[22m option. You can remove the plugin and set [1mresolve.tsconfigPaths: true[22m in your Vite config instead.[39m
[33m(!) Your Vite config uses features that are unsupported by `configLoader: 'native'`, which is planned to become the default in a future major version of Vite:
  - `__dirname` (vitest.config.mts:80:25). Use `import.meta.dirname` instead
Set `VITE_CONFIG_NATIVE_IGNORE_WARNING=true` to suppress this warning.[39m
[2m12:42:34 pm[22m [33m[1m[vite][22m[39m [33mwarning: `esbuild` option was specified by "vitest:project" plugin. This option is deprecated, please use `oxc` instead.[39m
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
[38;2;30;144;255mStatistics:[0m[38;2;128;128;128m 5 test cases | 0 errors | 0 failures | 0 flaky | 0 skipped | 0 orphans |[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 27ms[0m
[38;2;128;128;128m[0m
[38;2;128;128;128m[0m
[38;2;30;144;255mOverall Summary:[0m[38;2;255;255;255m 5 test cases | 0 errors | 0 failures | 0 flaky | 0 skipped | 0 orphans |[0m
[38;2;233;150;122mExecuted test suites: (1/1)[0m
[38;2;233;150;122mExecuted test cases : (5/5)[0m
[38;2;233;150;122mTotal execution time: 27ms[0m
[38;2;255;255;255m [0m[38;2;100;149;237mOpen XML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_14/results.xml[0m
[38;2;100;149;237mOpen HTML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_14/index.html[0m
[38;2;233;150;122mExit code: 0[0m
Run dispose test resources

PASS control_gdunit_reports_failure
n hook 'GdUnitHtmlTestReporter' installed.[0m
[38;2;100;149;237mSession hook 'GdUnitXMLTestReporter' installed.[0m
[38;2;0;206;209mRun Test Suite: [0m[38;2;250;235;215mres://tests_control/test_must_fail.gd[0m
  [38;2;250;235;215mres://tests_control/test_must_fail.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_control_deliberately_fails[0m[38;2;34;139;34m STARTED[0m[38;2;128;128;128m[0m
  [38;2;250;235;215mres://tests_control/test_must_fail.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_control_deliberately_fails[0m[38;2;178;34;34m[1m FAILED[0m[38;2;100;149;237m 3ms[0m
  [38;2;0;206;209m[1m[4mReport:[0m
  [38;2;128;128;128m[38;2;255;69;0mExpecting:[0m
 [38;2;30;144;255m3[0m
 but was
 [38;2;30;144;255m2[0m[0m[38;2;173;216;230m	at 'test_control_deliberately_fails' in res://tests_control/test_must_fail.gd:7[0m[38;2;128;128;128m[0m
[38;2;128;128;128m[0m
[38;2;30;144;255mStatistics:[0m[38;2;128;128;128m 1 test cases | 0 errors | 1 failures | 0 flaky | 0 skipped | 0 orphans |[0m[38;2;178;34;34m[1m FAILED[0m[38;2;100;149;237m 8ms[0m
[38;2;128;128;128m[0m
[38;2;128;128;128m[0m
[38;2;30;144;255mOverall Summary:[0m[38;2;255;255;255m 1 test cases | 0 errors | 1 failures | 0 flaky | 0 skipped | 0 orphans |[0m
[38;2;233;150;122mExecuted test suites: (1/1)[0m
[38;2;233;150;122mExecuted test cases : (1/1)[0m
[38;2;233;150;122mTotal execution time: 8ms[0m
[38;2;255;255;255m [0m[38;2;100;149;237mOpen XML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_15/results.xml[0m
[38;2;100;149;237mOpen HTML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_15/index.html[0m
[38;2;178;34;34mExit code: 100[0m
Run dispose test resources

PASS completion_checker_unit_tests
....................
----------------------------------------------------------------------
Ran 20 tests in 0.079s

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
FORGERY CONTROLS: PASS

PASS control_wrong_assertion_rejected
REJECTED control-wrong-assertion ['client exited 1', 'assertion 1 fails on recomputation: {"after_action": 1, "path": "warehouse.availableCapacity", "equals": 60} actual=20.0']
PASS control: debug client refuses to run against a live service
RUN HARNESS: FAIL

PASS benchmark_runs_and_records
frames=9628 avg_fps=320.9 1%low=158.1 p99=4.15ms max=73.37ms stalls=0 adapter=NVIDIA GeForce GTX 1050 res=1920x1080
BENCH RECORDED (record-only): C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\phase4\bench-selftest.json

PASS control_missing_bench_scene_refused
BENCH FAILED TO RUN 4 {
  "error": "benchmark scene not found: res://harness/does_not_exist.tscn",
  "scene": "res://harness/does_not_exist.tscn"
}

PHASE 4 CHECK: PASS
{
  "client_commit": "c8e41f0aa3cc5c69ec5dadeffb19c80d84138b91",
  "service_commit": "bac4ccc056910b51da159f7c20bc0d0d6aeed4e1",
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
{
  "client_commit": "c8e41f0aa3cc5c69ec5dadeffb19c80d84138b91",
  "service_commit": "bac4ccc056910b51da159f7c20bc0d0d6aeed4e1",
  "runs": {
    "p4-smoke": {
      "client_exit": 0,
      "accepted": true,
      "problems": []
    },
    "p4-negative": {
      "client_exit": 0,
      "accepted": true,
      "problems": []
    }
  },
  "control_live_service_refused": true,
  "verdict": "PASS"
}

 succeeded in 294ms:
FILE: client/debug/run_executor.gd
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
FILE: client/harness/runs/p4-smoke.json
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
FILE: client/harness/runs/p4-negative.json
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
FILE: tools/forgery_controls.py
   1: """Forgery controls for the completion checker: the three attacks review P3 (findings 8-10) used to get a false
   2: record accepted, replayed against the REAL records and service evidence a harness run just produced.
   3: 
   4:   - the untouched smoke and negative runs are accepted (so a rejection below is caused by the forgery alone)
   5:   - F8: the run file's declared choice is changed and the record's file hash updated; the record still shows the original choice
   6:   - F9: an intermediate state is fabricated (capacity -500, completedScenarios 999)
   7:   - F10: a rejected attempt (the negative run's invalid-stage) is removed from the service's evidence
   8: 
   9: Each forgery must be REJECTED, and for the reason that forgery should trigger.
  10: Usage: python tools/forgery_controls.py <dir with p4-smoke / p4-negative records and service evidence>
  11: exit 0 = every control behaved, 1 = a forgery was accepted (or an original was rejected)
  12: """
  13: import copy
  14: import hashlib
  15: import json
  16: import os
  17: import sys
  18: import tempfile
  19: 
  20: ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
  21: sys.path.insert(0, os.path.join(ROOT, "tools"))
  22: import check_completion as cc  # noqa: E402
  23: 
  24: RUNS = os.path.join(ROOT, "client", "harness", "runs")
  25: 
  26: 
  27: def load(path):
  28:     with open(path, encoding="utf-8") as f:
  29:         return json.load(f)
  30: 
  31: 
  32: def main(argv):
  33:     if len(argv) != 2:
  34:         print(__doc__)
  35:         return 2
  36:     out = os.path.abspath(argv[1])
  37:     smoke_run = os.path.join(RUNS, "p4-smoke.json")
  38:     neg_run = os.path.join(RUNS, "p4-negative.json")
  39:     smoke_rec = load(os.path.join(out, "p4-smoke.record.json"))
  40:     smoke_ev = load(os.path.join(out, "p4-smoke.service-evidence.json"))
  41:     neg_rec = load(os.path.join(out, "p4-negative.record.json"))
  42:     neg_ev = load(os.path.join(out, "p4-negative.service-evidence.json"))
  43:     tmp = tempfile.mkdtemp(prefix="rw-forge-")
  44:     ok = True
  45: 
  46:     def write(name, obj, raw=None):
  47:         p = os.path.join(tmp, name)
  48:         with open(p, "wb" if raw is not None else "w", **({} if raw is not None else {"encoding": "utf-8"})) as f:
  49:             f.write(raw) if raw is not None else json.dump(obj, f)
  50:         return p
  51: 
  52:     def expect(label, problems, reason):
  53:         nonlocal ok
  54:         hit = reason is not None and any(reason in p for p in problems)
  55:         good = (not problems) if reason is None else hit
  56:         ok &= good
  57:         print(("PASS " if good else "FAIL ") + label + ("" if good else f"  got {problems}"))
  58: 
  59:     # Originals are accepted.
  60:     expect("original smoke record accepted", cc.check(smoke_run, write("a.json", smoke_rec), write("ae.json", smoke_ev)), None)
  61:     expect("original negative record accepted", cc.check(neg_run, write("b.json", neg_rec), write("be.json", neg_ev)), None)
  62: 
  63:     # F8: declared choice changed in the run file, record's hash updated, original commands and service evidence untouched.
  64:     spec = load(smoke_run)
  65:     spec["actions"][0]["choice"] = "rush-response"
  66:     raw = json.dumps(spec).encode("utf-8")
  67:     rec8 = copy.deepcopy(smoke_rec)
  68:     rec8["run_file_sha256"] = hashlib.sha256(raw).hexdigest()
  69:     expect("F8 declared action changed, record rebound to the new file: rejected",
  70:            cc.check(write("f8.run.json", None, raw), write("f8.rec.json", rec8), write("f8.ev.json", smoke_ev)),
  71:            "not what the run file's action requires")
  72: 
  73:     # F9: fabricated intermediate state.
  74:     rec9 = copy.deepcopy(smoke_rec)
  75:     rec9["states"][1]["warehouse"]["availableCapacity"] = -500
  76:     rec9["states"][1]["completedScenarios"] = 999
  77:     expect("F9 fabricated intermediate state: rejected",
  78:            cc.check(smoke_run, write("f9.rec.json", rec9), write("f9.ev.json", smoke_ev)), "state after the action")
  79: 
  80:     # F10: a rejected attempt removed from the service's own log (the invalid-stage command, action 4).
  81:     ev10 = copy.deepcopy(neg_ev)
  82:     dropped = [a for a in ev10["attempts"] if isinstance(a.get("input"), dict) and a["input"].get("id") == "neg-stage"]
  83:     assert len(dropped) == 1, "control needs the negative run's invalid-stage attempt in the evidence"
  84:     ev10["attempts"] = [a for a in ev10["attempts"] if a is not dropped[0]]
  85:     for i, a in enumerate(ev10["attempts"]):
  86:         a["seq"] = i + 1
  87:     expect("F10 rejected attempt missing from service evidence: rejected",
  88:            cc.check(neg_run, write("f10.rec.json", neg_rec), write("f10.ev.json", ev10)), "command attempts after setup")
  89: 
  90:     print("FORGERY CONTROLS:", "PASS" if ok else "FAIL")
  91:     return 0 if ok else 1
  92: 
  93: 
  94: if __name__ == "__main__":
  95:     sys.exit(main(sys.argv))

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'receipts/roundP3-codex.md' -Tail 92" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 188ms:
 142:     server.once('error', reject)
 143:     server.listen(options.port ?? 0, host, () => {
 144:       const address = server.address() as AddressInfo
 145:       const shownHost = address.family === 'IPv6' ? `[${address.address}]` : address.address
 146:       resolve({
 147:         server,
 148:         service,
 149:         url: `http://${shownHost}:${address.port}`,
 150:         close: () => new Promise<void>((done, fail) => server.close(err => (err ? fail(err) : done()))),
 151:       })
 152:     })
 153:   })
 154: }

 succeeded in 207ms:
Parsed 7 Python tool files without writing files

codex
P1 findings re-check:

1. **NOTE ���?" P1 permission checks: resolved.** [world-service.ts:91](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:91) validates identity and technician-role permission before invoking the reducer, and audits denials. Negative tests cover permission and revision failures; the negative receipt contains independent denial evidence.

2. **BLOCKING ���?" P1 completion-record trust: partially resolved.** [check_completion.py:115](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:115>) recomputes assertions, and the runner now checks client exit status. The original flipped-flags attack fails, but findings 8���?"10 below demonstrate remaining acceptance gaps.

3. **NOTE ���?" P1 wrong benchmark scene: resolved.** [benchmark.gd:35](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/benchmark.gd:35>) rejects missing/loading failures and verifies the current scene before sampling. The [missing-scene control](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/control/control-missing-scene.json:2>) demonstrates rejection. [bench_config.json:6](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/bench_config.json:6>) explicitly defers the unavailable ���?omedium���?? preset to L22.

4. **NOTE ���?" P1 hash-only stale-types check: resolved.** [check_types.py:25](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_types.py:25>) compares complete freshly generated contents. [phase4-check.txt:18](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/phase4-check.txt:18>) records rejection of an edited constant with its hash untouched. Export checking now invokes the freshness check.

5. **NOTE ���?" P1 export-control coverage: partially resolved.** [export_check.py:111](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/export_check.py:111>) requires specific console routes to succeed in the debug control; the debug flag alone cannot pass. Actual scripted-run invocation and privileged command execution remain unprobed.

6. **NOTE ���?" P1 architecture/parity qualification: partially resolved.** Service ownership and direct/HTTP parity remain supported. [world-service.ts:12](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:12) now accurately distinguishes reset from command replay, but [debug_console.gd:5](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/debug/debug_console.gd:5>) still claims every privileged control only replays commands.

7. **NOTE ���?" P1 missing parse control: resolved.** [phase4_check.py:71](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/phase4_check.py:71>) creates a broken-script control, and [phase4-check.txt:38](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/phase4-check.txt:38>) records its rejection. No spend, credential or publishing step was identified in the reviewed harness.

Fresh harness review:

8. **BLOCKING ���?" Declared actions are not bound to recorded commands.** [check_completion.py:109](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:109>) compares only `raw` actions with the specification. In memory, changing the smoke run���?Ts declared choice from `seek-support` to `rush-response` and updating the record���?Ts file hash still accepted the original `seek-support` record against untouched service evidence: `check()` returned `[]`. Actor overrides are also absent from this binding. Validate every command and acting identity against its declared action; the current receipts do not establish that the specified run was performed.

9. **BLOCKING ���?" Fabricated intermediate state can satisfy assertions.** [check_completion.py:146](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:146>) verifies intermediate states���?T histories, rather than their complete contents. With the smoke specification and service evidence unchanged, intermediate values of `completedScenarios=999` and `availableCapacity=-500` were accepted. A separate in-memory run expecting capacity **999** also passed after its intermediate state and assertion result were forged, while the untouched service evidence showed **60**. Recomputing assertions from unauthenticated client snapshots does not establish service-owned outcomes. Validate complete intermediate states against service-owned evidence.

10. **BLOCKING ���?" Several recorded command attempts cannot be independently verified.** [world-service.ts:106](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:106) logs accepted, non-replayed commands; the separate audit covers permission denials. [/test/evidence:117](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/http-server.ts:117) therefore contains no independent record of invalid-command, invalid-stage, stale-revision, ID-conflict or replay responses. Negative-run actions 3, 4, 5, 7 and 8 could be omitted while leaving this evidence unchanged and their client entries fabricated. Record every attempt, identity, result and returned state. The wrong-assertion control proves recomputation can fail, but does not cover this gap.

11. **NOTE ���?" Export receipts support exclusion and the listed detection routes.** [export-check.json:10](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/export-check.json:10>) records a clean player scan and failed player probe routes; its debug control detects both scripts and successfully opens the console with F12. This is meaningful positive-control evidence. However, [probe.gd:14](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/probe.gd:14>) does not invoke `--rw-run`, reset, goto or fixture controls. Boot returns immediately into probe mode, so scripted-run entry is not exercised. Narrow ���?oevery route���?? claims accordingly.

12. **NOTE ���?" Service enforcement and parity are supported, with two console qualifications.** [world-service.test.ts:37](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts:37) and [HTTP tests:173](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts:173) test scenario parity, stale revision, replay and ID conflict. Reviewed client code computes no gameplay effects; fixture/goto replay commands, and live services refuse mutating privileged routes. Reset intentionally restores `createWorld()`. Also, [debug_console.gd:56](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/debug/debug_console.gd:56>) reads state without checking test mode, so a configured live URL succeeds. This exposes the ordinary fictional read model, but contradicts the advertised every-control isolation restriction.

13. **NOTE ���?" Performance evidence supports a record-only harness self-test.** [benchmark.gd:73](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/benchmark.gd:73>) uses wall-clock intervals; average frame time, reciprocal average FPS, slowest-1% calculation and nearest-rank p99 are correct. Receipt averages agree with frame count and measured duration. [bench-selftest.json:4](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/bench-selftest.json:4>) demonstrates 30 seconds after a 10-second warm-up, fixed recorded settings and a predefined 100ms stall threshold. It establishes no level-performance acceptance; record-only status and the unresolved allowed-stall count are explicit.

14. **NOTE ���?" Schema freshness is supported; schema-version generation remains hardcoded.** The reviewed schema and generated types match, and the edited-types control fails. However, [gen-gdscript.ts:36](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema/gen-gdscript.ts:36) emits `SCHEMA_VERSION := 1` independently of the schema���?Ts version constant. Current values agree; derive this value from the schema to prevent future fresh generation from preserving an outdated version.

15. **NOTE ���?" Verification limits.** [phase4-check.json:5](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/phase4-check.json:5>) reports passing checks and controls, but its overall PASS does not resolve findings 8���?"10. This review used source inspection, supplied receipts and non-writing in-memory checks; exports, Godot runs and service suites were not rerun. No files were changed, and no spend, credential or publishing action was performed.

VERDICT: BLOCKED
tokens used
54,109
P1 findings re-check:

1. **NOTE ���?" P1 permission checks: resolved.** [world-service.ts:91](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:91) validates identity and technician-role permission before invoking the reducer, and audits denials. Negative tests cover permission and revision failures; the negative receipt contains independent denial evidence.

2. **BLOCKING ���?" P1 completion-record trust: partially resolved.** [check_completion.py:115](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:115>) recomputes assertions, and the runner now checks client exit status. The original flipped-flags attack fails, but findings 8���?"10 below demonstrate remaining acceptance gaps.

3. **NOTE ���?" P1 wrong benchmark scene: resolved.** [benchmark.gd:35](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/benchmark.gd:35>) rejects missing/loading failures and verifies the current scene before sampling. The [missing-scene control](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/control/control-missing-scene.json:2>) demonstrates rejection. [bench_config.json:6](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/bench_config.json:6>) explicitly defers the unavailable ���?omedium���?? preset to L22.

4. **NOTE ���?" P1 hash-only stale-types check: resolved.** [check_types.py:25](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_types.py:25>) compares complete freshly generated contents. [phase4-check.txt:18](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/phase4-check.txt:18>) records rejection of an edited constant with its hash untouched. Export checking now invokes the freshness check.

5. **NOTE ���?" P1 export-control coverage: partially resolved.** [export_check.py:111](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/export_check.py:111>) requires specific console routes to succeed in the debug control; the debug flag alone cannot pass. Actual scripted-run invocation and privileged command execution remain unprobed.

6. **NOTE ���?" P1 architecture/parity qualification: partially resolved.** Service ownership and direct/HTTP parity remain supported. [world-service.ts:12](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:12) now accurately distinguishes reset from command replay, but [debug_console.gd:5](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/debug/debug_console.gd:5>) still claims every privileged control only replays commands.

7. **NOTE ���?" P1 missing parse control: resolved.** [phase4_check.py:71](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/phase4_check.py:71>) creates a broken-script control, and [phase4-check.txt:38](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/phase4-check.txt:38>) records its rejection. No spend, credential or publishing step was identified in the reviewed harness.

Fresh harness review:

8. **BLOCKING ���?" Declared actions are not bound to recorded commands.** [check_completion.py:109](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:109>) compares only `raw` actions with the specification. In memory, changing the smoke run���?Ts declared choice from `seek-support` to `rush-response` and updating the record���?Ts file hash still accepted the original `seek-support` record against untouched service evidence: `check()` returned `[]`. Actor overrides are also absent from this binding. Validate every command and acting identity against its declared action; the current receipts do not establish that the specified run was performed.

9. **BLOCKING ���?" Fabricated intermediate state can satisfy assertions.** [check_completion.py:146](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:146>) verifies intermediate states���?T histories, rather than their complete contents. With the smoke specification and service evidence unchanged, intermediate values of `completedScenarios=999` and `availableCapacity=-500` were accepted. A separate in-memory run expecting capacity **999** also passed after its intermediate state and assertion result were forged, while the untouched service evidence showed **60**. Recomputing assertions from unauthenticated client snapshots does not establish service-owned outcomes. Validate complete intermediate states against service-owned evidence.

10. **BLOCKING ���?" Several recorded command attempts cannot be independently verified.** [world-service.ts:106](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:106) logs accepted, non-replayed commands; the separate audit covers permission denials. [/test/evidence:117](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/http-server.ts:117) therefore contains no independent record of invalid-command, invalid-stage, stale-revision, ID-conflict or replay responses. Negative-run actions 3, 4, 5, 7 and 8 could be omitted while leaving this evidence unchanged and their client entries fabricated. Record every attempt, identity, result and returned state. The wrong-assertion control proves recomputation can fail, but does not cover this gap.

11. **NOTE ���?" Export receipts support exclusion and the listed detection routes.** [export-check.json:10](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/export-check.json:10>) records a clean player scan and failed player probe routes; its debug control detects both scripts and successfully opens the console with F12. This is meaningful positive-control evidence. However, [probe.gd:14](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/probe.gd:14>) does not invoke `--rw-run`, reset, goto or fixture controls. Boot returns immediately into probe mode, so scripted-run entry is not exercised. Narrow ���?oevery route���?? claims accordingly.

12. **NOTE ���?" Service enforcement and parity are supported, with two console qualifications.** [world-service.test.ts:37](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts:37) and [HTTP tests:173](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts:173) test scenario parity, stale revision, replay and ID conflict. Reviewed client code computes no gameplay effects; fixture/goto replay commands, and live services refuse mutating privileged routes. Reset intentionally restores `createWorld()`. Also, [debug_console.gd:56](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/debug/debug_console.gd:56>) reads state without checking test mode, so a configured live URL succeeds. This exposes the ordinary fictional read model, but contradicts the advertised every-control isolation restriction.

13. **NOTE ���?" Performance evidence supports a record-only harness self-test.** [benchmark.gd:73](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/benchmark.gd:73>) uses wall-clock intervals; average frame time, reciprocal average FPS, slowest-1% calculation and nearest-rank p99 are correct. Receipt averages agree with frame count and measured duration. [bench-selftest.json:4](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/bench-selftest.json:4>) demonstrates 30 seconds after a 10-second warm-up, fixed recorded settings and a predefined 100ms stall threshold. It establishes no level-performance acceptance; record-only status and the unresolved allowed-stall count are explicit.

14. **NOTE ���?" Schema freshness is supported; schema-version generation remains hardcoded.** The reviewed schema and generated types match, and the edited-types control fails. However, [gen-gdscript.ts:36](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema/gen-gdscript.ts:36) emits `SCHEMA_VERSION := 1` independently of the schema���?Ts version constant. Current values agree; derive this value from the schema to prevent future fresh generation from preserving an outdated version.

15. **NOTE ���?" Verification limits.** [phase4-check.json:5](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/phase4-check.json:5>) reports passing checks and controls, but its overall PASS does not resolve findings 8���?"10. This review used source inspection, supplied receipts and non-writing in-memory checks; exports, Godot runs and service suites were not rerun. No files were changed, and no spend, credential or publishing action was performed.

VERDICT: BLOCKED

REVIEWED-HEAD: 48b1eb16158c99355d819534cc804df0271dfdbc

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
import sys, json, copy, io, builtins, hashlib
sys.dont_write_bytecode=True
sys.path.insert(0,'tools')
import check_completion as cc
root='receipts/phase4/'
files={}
def load(p):
 with open(p,encoding='utf-8') as f:return json.load(f)
def test(name,run,rec,ev):
 raw=json.dumps(run).encode(); rec=copy.deepcopy(rec);rec['run_file_sha256']=hashlib.sha256(raw).hexdigest()
 files.update({'mem.run':raw,'mem.rec':json.dumps(rec).encode(),'mem.ev':json.dumps(ev).encode()})
 old=builtins.open
 def fake(p,mode='r',*args,**kw):
  if p in files:return io.BytesIO(files[p]) if 'b' in mode else io.StringIO(files[p].decode())
  return old(p,mode,*args,**kw)
 builtins.open=fake
 try:problems=cc.check('mem.run','mem.rec','mem.ev',0)
 finally:builtins.open=old
 print(name+': '+('ACCEPTED' if not problems else 'REJECTED '+repr(problems)))
spec=load('client/harness/runs/p4-smoke.json');rec=load(root+'p4-smoke.record.json');ev=load(root+'p4-smoke.service-evidence.json')
neg=load('client/harness/runs/p4-negative.json');nr=load(root+'p4-negative.record.json');ne=load(root+'p4-negative.service-evidence.json')
test('original smoke',spec,rec,ev);test('original negative',neg,nr,ne)
s=copy.deepcopy(spec);s['actions'][0]['choice']='rush-response';test('F8 changed typed choice',s,rec,ev)
r=copy.deepcopy(rec);r['states'][1]['completedScenarios']=999;test('F9 fabricated intermediate state',spec,r,ev)
e=copy.deepcopy(ne);e['attempts']=[a for a in e['attempts'] if not(isinstance(a.get('input'),dict) and a['input'].get('id')=='neg-stage')]
for i,a in enumerate(e['attempts']):a['seq']=i+1
test('F10 dropped invalid-stage attempt',neg,nr,e)
e=copy.deepcopy(ev);extra=copy.deepcopy(e['attempts'][0]);extra.update(kind='command',actor='local-test-identity',control=None,input={'id':'hidden','type':'reflect','expectedRevision':0},outcome='rejected',code='invalid-stage',reason=None,status=400)
e['attempts']=[copy.deepcopy(e['attempts'][0]),extra]+e['attempts']
for i,a in enumerate(e['attempts']):a['seq']=i+1
test('extra goto and rejected command before final goto',spec,rec,e)
s=copy.deepcopy(spec);s['checkpoints'][1]['after_action']=2;test('checkpoint moved from action1 to action2 but record unchanged',s,rec,ev)
r=copy.deepcopy(rec);r['results'][0]['passed']=False;test('reported assertion passed flag altered',spec,r,ev)
'@ | python -B -" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 231ms:
original smoke: ACCEPTED
original negative: ACCEPTED
F8 changed typed choice: REJECTED ["action 1: the command the record says was sent is not what the run file's action requires"]
F9 fabricated intermediate state: REJECTED ["action 1: recorded state after the action differs from the service's state after that attempt"]
F10 dropped invalid-stage attempt: REJECTED ['service logged 7 command attempts after setup; the run file has 8 actions']
extra goto and rejected command before final goto: ACCEPTED
checkpoint moved from action1 to action2 but record unchanged: ACCEPTED
reported assertion passed flag altered: ACCEPTED

codex
The original P3 attacks now fail: changing the declared choice, forging intermediate state, or deleting the invalid-stage attempt is rejected. Two further gaps need checking: the checker ignores attempts before the last setup control, and malformed privileged-control requests appear to bypass the attempt log.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths=@('"'tools/phase4_check.py','tools/bench.py','tools/check_types.py','tools/export_check.py'); foreach("'$p in $paths) { Write-Output "FILE: $p"; $n=0; Get-Content -LiteralPath $p | ForEach-Object { $n++; '"'{0,4}: {1}' -f "'$n,$_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths=@('"'tools/parse_check.ps1','tools/install_templates.ps1','tools/pck_list.gd','client/core/http_json.gd','client/tests/test_rw_types.gd','client/tests_control/test_must_fail.gd'); foreach("'$p in $paths) { Write-Output "FILE: $p"; $n=0; Get-Content -LiteralPath $p | ForEach-Object { $n++; '"'{0,4}: {1}' -f "'$n,$_ } }; rg -n '"'FORGERY|completion|attempt|Tests|test|PASS|FAIL' receipts/phase4/phase4-check.txt" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 287ms:
FILE: tools/phase4_check.py
   1: """Phase 4 harness gate: run every harness check AND its control, and write one receipt.
   2: 
   3: A control is a deliberately broken input that the check MUST reject. It proves the check can fail.
   4: 
   5:   1. Service: vitest (scenario + service incl. permissions + schema) and strict type check   [service worktree]
   6:   2. Generated GDScript types match a fresh generation byte for byte;  control: a edited copy is rejected
   7:   3. Every client script parses;  control: a throwaway project with a broken script fails
   8:   4. gdUnit4 client tests pass;  control: a deliberately failing suite is reported as failing
   9:   5. Completion-record checker unit tests (including inconsistent and incomplete records)
  10:   6. Export check: player clean by scan + exported smoke probe; debug control reaches each listed route
  11:   7. Scripted runs accepted against the service's own attempt log (every attempt, accepted or rejected, with
  12:      its state: smoke + negative incl. permission denials); controls: live service refused; a run with a wrong
  13:      assertion rejected; forged records (changed action, fabricated state, missing rejected attempt) rejected
  14:   8. Benchmark runs on the exported player build and records (record-only before L22);
  15:      control: a missing benchmark scene is refused
  16: 
  17: Usage: python tools/phase4_check.py      -> receipts/phase4/phase4-check.json and .txt
  18: """
  19: import json
  20: import os
  21: import shutil
  22: import subprocess
  23: import sys
  24: import tempfile
  25: 
  26: ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
  27: CLIENT = os.path.join(ROOT, "client")
  28: SERVICE = r"D:\ug-wt-rw-service"
  29: OUT = os.path.join(ROOT, "receipts", "phase4")
  30: GODOT = shutil.which("godot_console") or "godot_console"
  31: PY = sys.executable
  32: 
  33: 
  34: def run(cmd, cwd=ROOT, timeout=900):
  35:     r = subprocess.run(cmd, cwd=cwd, capture_output=True, text=True, timeout=timeout, encoding="utf-8", errors="replace")
  36:     return r.returncode, (r.stdout or "") + (r.stderr or "")
  37: 
  38: 
  39: def gdunit(path):
  40:     return run([GODOT, "--headless", "--path", CLIENT, "-s", "-d", "res://addons/gdUnit4/bin/GdUnitCmdTool.gd",
  41:                 "--ignoreHeadlessMode", "-a", path], timeout=300)
  42: 
  43: 
  44: def main():
  45:     if os.path.isdir(OUT):
  46:         shutil.rmtree(OUT)
  47:     os.makedirs(OUT)
  48:     results = {}
  49:     log = []
  50: 
  51:     def record(name, ok, detail):
  52:         results[name] = ok
  53:         log.append(f"{'PASS' if ok else 'FAIL'} {name}\n{detail.strip()[-1800:]}\n")
  54:         print(("PASS " if ok else "FAIL ") + name, flush=True)
  55: 
  56:     code, out = run(["cmd", "/c", os.path.join(SERVICE, r"apps\web\src\lib\restoration-world\service\check.cmd")])
  57:     record("service_tests_and_typecheck", code == 0 and "CHECKS PASSED" in out, out)
  58: 
  59:     code, out = run([PY, "tools/check_types.py"])
  60:     record("generated_types_match_fresh_generation", code == 0, out)
  61:     tmp = tempfile.mkdtemp(prefix="rw-ctl-")
  62:     try:
  63:         edited = os.path.join(tmp, "rw_types.gd")
  64:         text = open(os.path.join(CLIENT, "core", "rw_types.gd"), encoding="utf-8").read()
  65:         open(edited, "w", encoding="utf-8").write(text.replace('STAGE_CONSEQUENCE := "consequence"', 'STAGE_CONSEQUENCE := "complete"'))
  66:         code, out = run([PY, "tools/check_types.py", "--types", edited])
  67:         record("control_edited_types_rejected", code != 0 and "STALE TYPES" in out, out)
  68: 
  69:         run([GODOT, "--headless", "--path", CLIENT, "--import"], timeout=300)
  70:         code, out = run(["powershell", "-NoProfile", "-File", "tools/parse_check.ps1"])
  71:         record("client_scripts_parse", code == 0 and "ALL OK" in out, out)
  72:         bad = os.path.join(tmp, "badproj")
  73:         os.makedirs(bad)
  74:         open(os.path.join(bad, "project.godot"), "w").write("config_version=5\n")
  75:         open(os.path.join(bad, "broken.gd"), "w").write("extends Node\nfunc broken(:\n")
  76:         code, out = run(["powershell", "-NoProfile", "-File", "tools/parse_check.ps1", "-Client", bad])
  77:         record("control_broken_script_fails_parse", code != 0 and "FAIL res://broken.gd" in out, out)
  78:     finally:
  79:         shutil.rmtree(tmp, ignore_errors=True)
  80: 
  81:     code, out = gdunit("res://tests")
  82:     record("gdunit_client_tests_pass", code == 0 and " 0 failures" in out and " 0 errors" in out, out)
  83:     code, out = gdunit("res://tests_control")
  84:     record("control_gdunit_reports_failure", code != 0 and "1 failures" in out, out)
  85: 
  86:     code, out = run([PY, "tools/test_check_completion.py"])
  87:     record("completion_checker_unit_tests", code == 0, out)
  88: 
  89:     code, out = run([PY, "tools/export_check.py", "--out", OUT])
  90:     record("export_scan_and_exported_smoke_test", code == 0 and "EXPORT CHECK: PASS" in out, out)
  91: 
  92:     code, out = run([PY, "tools/run_harness.py", "--out", OUT, "client/harness/runs/p4-smoke.json", "client/harness/runs/p4-negative.json"])
  93:     record("scripted_runs_accepted_and_live_control_refused", code == 0 and "RUN HARNESS: PASS" in out, out)
  94:     code, out = run([PY, "tools/forgery_controls.py", OUT])
  95:     record("control_forged_records_rejected_against_service_attempt_log", code == 0 and "FORGERY CONTROLS: PASS" in out, out)
  96:     code, out = run([PY, "tools/run_harness.py", "--out", os.path.join(OUT, "control"), "client/harness/runs/control-wrong-assertion.json"])
  97:     record("control_wrong_assertion_rejected", "REJECTED control-wrong-assertion" in out and "fails on recomputation" in out, out)
  98: 
  99:     code, out = run([PY, "tools/bench.py", "--warmup", "10", "--duration", "30", "--label", "bench-selftest", "--out", OUT])
 100:     record("benchmark_runs_and_records", code == 0 and "BENCH RECORDED" in out, out)
 101:     code, out = run([PY, "tools/bench.py", "--warmup", "1", "--duration", "2", "--scene", "res://harness/does_not_exist.tscn",
 102:                      "--label", "control-missing-scene", "--out", os.path.join(OUT, "control")])
 103:     record("control_missing_bench_scene_refused", code != 0 and "not found" in out, out)
 104: 
 105:     _, client_head = run(["git", "rev-parse", "HEAD"])
 106:     _, service_head = run(["git", "-C", SERVICE, "rev-parse", "HEAD"])
 107:     summary = {"client_commit": client_head.strip(), "service_commit": service_head.strip(), "checks": results,
 108:                "verdict": "PASS" if all(results.values()) else "FAIL",
 109:                "note": "Benchmark numbers are record-only before L22 and vary with desktop load; level benchmarks need a quiet machine."}
 110:     with open(os.path.join(OUT, "phase4-check.json"), "w", encoding="utf-8") as f:
 111:         json.dump(summary, f, indent=2)
 112:     with open(os.path.join(OUT, "phase4-check.txt"), "w", encoding="utf-8") as f:
 113:         f.write("\n".join(log))
 114:         f.write(f"\nPHASE 4 CHECK: {summary['verdict']}\n")
 115:     print("PHASE 4 CHECK:", summary["verdict"])
 116:     return 0 if summary["verdict"] == "PASS" else 1
 117: 
 118: 
 119: if __name__ == "__main__":
 120:     sys.exit(main())
FILE: tools/bench.py
   1: """Live performance benchmark wrapper (separate from filming; Movie Maker is never used for performance).
   2: 
   3: Runs the EXPORTED PLAYER build in a real window (rendering is required), with the settings in
   4: tools/bench_config.json stated in advance, and records the result. Before L22 the result is record-only.
   5: 
   6: Usage: python tools/bench.py [--warmup 60] [--duration 300] [--scene res://harness/bench_scene.tscn] [--label name]
   7: """
   8: import argparse
   9: import json
  10: import os
  11: import subprocess
  12: import sys
  13: 
  14: ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
  15: EXE = os.path.join(ROOT, "build", "player", "RestorationWorld.exe")
  16: 
  17: 
  18: def evaluate(report, cfg):
  19:     t = cfg["thresholds"]
  20:     checks = {
  21:         "avg_fps": report["avg_fps"] >= t["avg_fps_min"],
  22:         "one_percent_low_fps": report["one_percent_low_fps"] >= t["one_percent_low_fps_min"],
  23:     }
  24:     if t.get("allowed_stalls") is not None:
  25:         checks["stalls"] = report["stalls"] <= t["allowed_stalls"]
  26:     return checks
  27: 
  28: 
  29: def main():
  30:     cfg = json.load(open(os.path.join(ROOT, "tools", "bench_config.json"), encoding="utf-8"))
  31:     s = cfg["settings"]
  32:     ap = argparse.ArgumentParser()
  33:     ap.add_argument("--warmup", type=float, default=s["warmup_s"])
  34:     ap.add_argument("--duration", type=float, default=s["duration_s"])
  35:     ap.add_argument("--scene", default="res://harness/bench_scene.tscn")
  36:     ap.add_argument("--label", default="bench")
  37:     ap.add_argument("--out", default=os.path.join(ROOT, "receipts", "phase4"))
  38:     a = ap.parse_args()
  39:     os.makedirs(a.out, exist_ok=True)
  40:     report_path = os.path.join(a.out, f"{a.label}.json")
  41:     if os.path.exists(report_path):
  42:         os.remove(report_path)
  43:     args = [EXE, "--", f"--rw-bench={report_path}", f"--rw-bench-scene={a.scene}", f"--rw-bench-warmup={a.warmup}",
  44:             f"--rw-bench-duration={a.duration}", f"--rw-bench-stall-ms={cfg['thresholds']['stall_threshold_ms']}",
  45:             f"--rw-bench-width={s['width']}", f"--rw-bench-height={s['height']}"]
  46:     r = subprocess.run(args, capture_output=True, text=True, timeout=a.warmup + a.duration + 120)
  47:     if r.returncode != 0 or not os.path.exists(report_path):
  48:         detail = open(report_path, encoding="utf-8").read() if os.path.exists(report_path) else r.stderr[-1500:]
  49:         print("BENCH FAILED TO RUN", r.returncode, detail)
  50:         return 1
  51:     report = json.load(open(report_path, encoding="utf-8"))
  52:     if "error" in report or report.get("scene") != a.scene or report.get("scene_verified_running") is not True:
  53:         print("BENCH REFUSED: did not measure the requested scene:", report.get("error", report.get("scene")))
  54:         return 1
  55:     report["thresholds_stated_in_advance"] = cfg["thresholds"]
  56:     report["evaluation"] = {"mode": "record-only (before L22)", "would_pass": evaluate(report, cfg)}
  57:     with open(report_path, "w", encoding="utf-8") as f:
  58:         json.dump(report, f, indent=2)
  59:     print(f"frames={report['frames']} avg_fps={report['avg_fps']:.1f} 1%low={report['one_percent_low_fps']:.1f} "
  60:           f"p99={report['p99_frame_ms']:.2f}ms max={report['max_frame_ms']:.2f}ms stalls={report['stalls']} "
  61:           f"adapter={report['settings']['adapter']} res={report['settings']['resolution']}")
  62:     print("BENCH RECORDED (record-only):", report_path)
  63:     return 0
  64: 
  65: 
  66: if __name__ == "__main__":
  67:     sys.exit(main())
FILE: tools/check_types.py
   1: """Fail if client/core/rw_types.gd differs in ANY byte (line endings aside) from what the generator produces
   2: now from world.schema.json and the service constants. Comparing the whole file, not just the embedded
   3: schema hash, catches a hand-edited value even when the hash line is untouched (review P1 finding 4).
   4: 
   5: Usage: python tools/check_types.py [--service-dir D:\\ug-wt-rw-service]"""
   6: import argparse
   7: import os
   8: import subprocess
   9: import sys
  10: import tempfile
  11: 
  12: ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
  13: 
  14: 
  15: def main():
  16:     ap = argparse.ArgumentParser()
  17:     ap.add_argument("--service-dir", default=r"D:\ug-wt-rw-service")
  18:     ap.add_argument("--types", default=os.path.join(ROOT, "client", "core", "rw_types.gd"),
  19:                     help="file to check (the control run points this at a edited copy)")
  20:     a = ap.parse_args()
  21:     web = os.path.join(a.service_dir, "apps", "web")
  22:     fd, fresh = tempfile.mkstemp(suffix=".gd")
  23:     os.close(fd)
  24:     try:
  25:         r = subprocess.run([os.path.join(web, "node_modules", ".bin", "tsx.cmd"), "src/lib/restoration-world/schema/gen-gdscript.ts", fresh],
  26:                            cwd=web, capture_output=True, text=True, timeout=120)
  27:         if r.returncode != 0:
  28:             print("GENERATOR FAILED:", r.stderr[-1000:])
  29:             return 1
  30:         want = open(fresh, encoding="utf-8").read().replace("\r\n", "\n")
  31:     finally:
  32:         os.remove(fresh)
  33:     have = open(a.types, encoding="utf-8").read().replace("\r\n", "\n")
  34:     if have != want:
  35:         for i, (x, y) in enumerate(zip(have.splitlines(), want.splitlines()), 1):
  36:             if x != y:
  37:                 print(f"STALE TYPES at line {i}:\n  have: {x}\n  want: {y}")
  38:                 break
  39:         else:
  40:             print("STALE TYPES: line count differs")
  41:         return 1
  42:     print("TYPES CURRENT: rw_types.gd matches a fresh generation byte for byte")
  43:     return 0
  44: 
  45: 
  46: if __name__ == "__main__":
  47:     sys.exit(main())
FILE: tools/export_check.py
   1: """Phase 4 export check: build both presets, then scan and smoke-test each.
   2: 
   3: PASS requires ALL of:
   4:   - Player export: export scan finds no debug content, AND the exported-client smoke probe reports that
   5:     no debug control could be reached (exit 0, any_succeeded false).
   6:   - Debug harness export (control run): the SAME scan and probe DO detect the console. This proves the
   7:     scan and probe can see a console when one exists, so a clean player result is meaningful.
   8: 
   9: Usage: python tools/export_check.py [--out receipts/phase4]
  10: """
  11: import argparse
  12: import hashlib
  13: import json
  14: import os
  15: import shutil
  16: import subprocess
  17: import sys
  18: import tempfile
  19: 
  20: ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
  21: CLIENT = os.path.join(ROOT, "client")
  22: GODOT = shutil.which("godot_console") or "godot_console"
  23: 
  24: PRESETS = {
  25:     "player": ("Windows Player", "--export-release", os.path.join(ROOT, "build", "player", "RestorationWorld.exe")),
  26:     "debug": ("Windows Debug Harness", "--export-debug", os.path.join(ROOT, "build", "debug", "RestorationWorld-debug.exe")),
  27: }
  28: # Content that must never appear in a player build.
  29: FORBIDDEN_PATH_PARTS = ["res://debug/", "debug_console", "run_executor"]
  30: FORBIDDEN_STRINGS = ["RW_DEBUG_CONSOLE_PRESENT", "/test/goto", "/test/fixture", "/test/reset"]
  31: 
  32: 
  33: def sha256(path):
  34:     h = hashlib.sha256()
  35:     with open(path, "rb") as f:
  36:         for chunk in iter(lambda: f.read(1 << 20), b""):
  37:             h.update(chunk)
  38:     return h.hexdigest()
  39: 
  40: 
  41: def export(kind):
  42:     preset, flag, exe = PRESETS[kind]
  43:     out_dir = os.path.dirname(exe)
  44:     if os.path.isdir(out_dir):
  45:         shutil.rmtree(out_dir)
  46:     os.makedirs(out_dir)
  47:     r = subprocess.run([GODOT, "--headless", "--path", CLIENT, flag, preset, exe], capture_output=True, text=True, timeout=600)
  48:     pck = os.path.splitext(exe)[0] + ".pck"
  49:     if r.returncode != 0 or not os.path.isfile(exe) or not os.path.isfile(pck):
  50:         raise SystemExit(f"export {kind} failed (exit {r.returncode}):\n{r.stdout[-2000:]}\n{r.stderr[-2000:]}")
  51:     return exe, pck
  52: 
  53: 
  54: def list_pack(pck):
  55:     tmp = tempfile.mkdtemp(prefix="rw-pcklist-")
  56:     try:
  57:         with open(os.path.join(tmp, "project.godot"), "w", encoding="utf-8") as f:
  58:             f.write("config_version=5\n")
  59:         out = os.path.join(tmp, "files.txt")
  60:         r = subprocess.run([GODOT, "--headless", "--path", tmp, "--script", os.path.join(ROOT, "tools", "pck_list.gd"), "--", pck, out],
  61:                            capture_output=True, text=True, timeout=300)
  62:         if r.returncode != 0 or not os.path.isfile(out):
  63:             raise SystemExit(f"pack listing failed (exit {r.returncode}): {r.stderr[-1500:]}")
  64:         with open(out, encoding="utf-8") as f:
  65:             return [line.strip() for line in f if line.strip()]
  66:     finally:
  67:         shutil.rmtree(tmp, ignore_errors=True)
  68: 
  69: 
  70: def scan(pck):
  71:     files = list_pack(pck)
  72:     path_hits = sorted({p for p in files for part in FORBIDDEN_PATH_PARTS if part in p})
  73:     data = open(pck, "rb").read()
  74:     string_hits = []
  75:     for s in FORBIDDEN_STRINGS:
  76:         for enc in ("utf-8", "utf-32-le", "utf-16-le"):
  77:             if s.encode(enc) in data:
  78:                 string_hits.append(f"{s} ({enc})")
  79:     return {"files_in_pack": len(files), "forbidden_paths": path_hits, "forbidden_strings": string_hits,
  80:             "clean": not path_hits and not string_hits}
  81: 
  82: 
  83: def probe(exe, out_dir):
  84:     console_exe = os.path.splitext(exe)[0] + ".console.exe"
  85:     runner = console_exe if os.path.isfile(console_exe) else exe
  86:     report_path = os.path.join(out_dir, "probe.json")
  87:     r = subprocess.run([runner, "--headless", "--", f"--rw-probe={report_path}"], capture_output=True, text=True, timeout=120)
  88:     if not os.path.isfile(report_path):
  89:         return {"ran": False, "exit": r.returncode, "stderr": r.stderr[-1500:]}
  90:     report = json.load(open(report_path, encoding="utf-8"))
  91:     report.update({"ran": True, "exit": r.returncode})
  92:     return report
  93: 
  94: 
  95: def main():
  96:     ap = argparse.ArgumentParser()
  97:     ap.add_argument("--out", default=os.path.join(ROOT, "receipts", "phase4"))
  98:     a = ap.parse_args()
  99:     os.makedirs(a.out, exist_ok=True)
 100:     result = {"godot": subprocess.run([GODOT, "--version"], capture_output=True, text=True).stdout.strip()}
 101:     tc = subprocess.run([sys.executable, os.path.join(ROOT, "tools", "check_types.py")], capture_output=True, text=True)
 102:     result["types_check"] = {"ok": tc.returncode == 0, "output": tc.stdout.strip()}
 103:     for kind in ("player", "debug"):
 104:         exe, pck = export(kind)
 105:         result[kind] = {"exe_sha256": sha256(exe), "pck_sha256": sha256(pck), "scan": scan(pck), "probe": probe(exe, os.path.dirname(exe))}
 106: 
 107:     p, d = result["player"], result["debug"]
 108:     da = d["probe"].get("attempts") or {}
 109:     pa = p["probe"].get("attempts") or {}
 110:     # The control must show the specific routes working, not merely the debug flag (review P1 note 5).
 111:     control_routes = ["console_script_exists", "console_script_loads", "run_executor_script_exists",
 112:                       "console_node_present", "boot_holds_console", "toggle_key_opened_console"]
 113:     checks = {
 114:         "types_current_before_export": result["types_check"]["ok"],
 115:         "player_scan_clean": p["scan"]["clean"],
 116:         "player_probe_ran": p["probe"].get("ran") is True,
 117:         "player_probe_every_route_failed": bool(pa) and not any(pa.values()) and p["probe"].get("any_succeeded") is False
 118:                                            and p["probe"].get("exit") == 0,
 119:         "control_debug_scan_detects_console": any("debug_console" in x for x in d["scan"]["forbidden_paths"]),
 120:         "control_debug_probe_reaches_each_route": all(da.get(k) is True for k in control_routes),
 121:     }
 122:     result["checks"] = checks
 123:     result["verdict"] = "PASS" if all(checks.values()) else "FAIL"
 124:     with open(os.path.join(a.out, "export-check.json"), "w", encoding="utf-8") as f:
 125:         json.dump(result, f, indent=2)
 126:     for k, v in checks.items():
 127:         print(("PASS " if v else "FAIL ") + k)
 128:     print("player probe attempts:", json.dumps(p["probe"].get("attempts")))
 129:     print("debug  probe attempts:", json.dumps(d["probe"].get("attempts")))
 130:     print("debug scan hits:", d["scan"]["forbidden_paths"][:5], d["scan"]["forbidden_strings"][:5])
 131:     print("EXPORT CHECK:", result["verdict"])
 132:     return 0 if result["verdict"] == "PASS" else 1
 133: 
 134: 
 135: if __name__ == "__main__":
 136:     sys.exit(main())

 succeeded in 282ms:
FILE: tools/parse_check.ps1
   1: # Parse-check every GDScript file in the client (excluding third-party addons). Exit 1 on any error.
   2: # -Client lets the control run point this at a throwaway project containing a deliberately broken script.
   3: param([string]$Client = '')
   4: $root = Split-Path -Parent $PSScriptRoot
   5: $client = if ($Client) { $Client } else { Join-Path $root 'client' }
   6: # Normalise to the long path so res:// paths are computed correctly (temp folders can arrive as 8.3 short names).
   7: $client = (Get-Item -LiteralPath $client).FullName.TrimEnd('\')
   8: $fail = 0
   9: Get-ChildItem -Path $client -Recurse -Filter *.gd | Where-Object { $_.FullName -notmatch '\\addons\\|\\\.godot\\' } | ForEach-Object {
  10:   $res = 'res://' + ($_.FullName.Substring($client.Length + 1) -replace '\\', '/')
  11:   $out = & godot_console --headless --path $client --check-only --script $res 2>&1 | Out-String
  12:   if ($LASTEXITCODE -ne 0 -or $out -match 'SCRIPT ERROR|Parse Error|ERROR:') {
  13:     $fail++
  14:     Write-Output "FAIL $res"
  15:     Write-Output ($out -split "`n" | Select-String 'ERROR|Error' | Select-Object -First 5 | Out-String)
  16:   } else {
  17:     Write-Output "ok   $res"
  18:   }
  19: }
  20: if ($fail -gt 0) { Write-Output "PARSE CHECK: $fail FAILED"; exit 1 } else { Write-Output 'PARSE CHECK: ALL OK'; exit 0 }
FILE: tools/install_templates.ps1
   1: # Verify and install the official Godot 4.7.2 export templates (free, from godotengine/godot GitHub releases).
   2: # Refuses to install unless the SHA-512 matches the value published in that release's SHA512-SUMS.txt.
   3: $ErrorActionPreference = 'Stop'
   4: $dir = 'C:\Users\Disaster Recovery 4\Tools\godot-templates-4.7.2'
   5: $tpz = Join-Path $dir 'Godot_v4.7.2-stable_export_templates.tpz'
   6: $sums = Get-Content (Join-Path $dir 'SHA512-SUMS.txt')
   7: $line = $sums | Where-Object { $_ -match '\sGodot_v4\.7\.2-stable_export_templates\.tpz$' }
   8: if (-not $line) { throw 'published checksum line not found' }
   9: $expected = ($line -split '\s+')[0].ToLower()
  10: $actual = (Get-FileHash -Algorithm SHA512 $tpz).Hash.ToLower()
  11: "expected $expected"
  12: "actual   $actual"
  13: if ($expected -ne $actual) { throw 'SHA-512 MISMATCH: not installing' }
  14: $dest = Join-Path $env:APPDATA 'Godot\export_templates\4.7.2.stable'
  15: New-Item -ItemType Directory -Force $dest | Out-Null
  16: $tmp = Join-Path $dir 'unpacked'
  17: if (Test-Path $tmp) { Remove-Item -Recurse -Force $tmp }
  18: Add-Type -AssemblyName System.IO.Compression.FileSystem
  19: [System.IO.Compression.ZipFile]::ExtractToDirectory($tpz, $tmp)
  20: Copy-Item -Path (Join-Path $tmp 'templates\*') -Destination $dest -Recurse -Force
  21: Remove-Item -Recurse -Force $tmp
  22: "installed to $dest"
  23: Get-ChildItem $dest -Filter 'windows*' | Select-Object Name, Length | Format-Table -AutoSize | Out-String
  24: 'TEMPLATES OK'
FILE: tools/pck_list.gd
   1: extends SceneTree
   2: ## Lists every file inside a Godot .pck. Run from an EMPTY throwaway project so res:// holds only the pack:
   3: ##   godot --headless --path <empty_project> --script <this file> -- <pack.pck> <out.txt>
   4: 
   5: 
   6: func _init() -> void:
   7: 	var args := OS.get_cmdline_user_args()
   8: 	if args.size() < 2:
   9: 		printerr("usage: -- <pack.pck> <out.txt>")
  10: 		quit(2)
  11: 		return
  12: 	if not ProjectSettings.load_resource_pack(args[0], true):
  13: 		printerr("could not load pack: ", args[0])
  14: 		quit(3)
  15: 		return
  16: 	var files: PackedStringArray = []
  17: 	_walk("res://", files)
  18: 	var f := FileAccess.open(args[1], FileAccess.WRITE)
  19: 	for p in files:
  20: 		f.store_line(p)
  21: 	f.close()
  22: 	quit(0)
  23: 
  24: 
  25: func _walk(dir_path: String, out: PackedStringArray) -> void:
  26: 	var d := DirAccess.open(dir_path)
  27: 	if d == null:
  28: 		return
  29: 	d.include_hidden = true
  30: 	d.list_dir_begin()
  31: 	var name := d.get_next()
  32: 	while name != "":
  33: 		var full := dir_path.path_join(name)
  34: 		if d.current_is_dir():
  35: 			_walk(full, out)
  36: 		else:
  37: 			out.append(full)
  38: 		name = d.get_next()
  39: 	d.list_dir_end()
FILE: client/core/http_json.gd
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
FILE: client/tests/test_rw_types.gd
   1: extends GdUnitTestSuite
   2: ## Client-side unit tests. The client owns no rules, so these test wire-shape helpers only.
   3: 
   4: 
   5: func test_decide_builds_exact_wire_shape() -> void:
   6: 	var c := RWTypes.decide("a1", 3, RWTypes.CHOICE_SEEK_SUPPORT)
   7: 	assert_dict(c).is_equal({"id": "a1", "expectedRevision": 3, "type": "decide", "choice": "seek-support"})
   8: 
   9: 
  10: func test_reflect_and_complete_have_no_extra_keys() -> void:
  11: 	assert_array(RWTypes.reflect("r", 1).keys()).contains_exactly_in_any_order(["id", "expectedRevision", "type"])
  12: 	assert_array(RWTypes.complete("c", 2).keys()).contains_exactly_in_any_order(["id", "expectedRevision", "type"])
  13: 
  14: 
  15: func test_is_world_state_accepts_exact_keys_only() -> void:
  16: 	var s := {}
  17: 	for k in RWTypes.WORLD_STATE_KEYS:
  18: 		s[k] = null
  19: 	s["stage"] = RWTypes.STAGE_BRIEFING
  20: 	assert_bool(RWTypes.is_world_state(s)).is_true()
  21: 	var extra := s.duplicate()
  22: 	extra["score"] = 99
  23: 	assert_bool(RWTypes.is_world_state(extra)).is_false()
  24: 	var missing := s.duplicate()
  25: 	missing.erase("revision")
  26: 	assert_bool(RWTypes.is_world_state(missing)).is_false()
  27: 	var bad_stage := s.duplicate()
  28: 	bad_stage["stage"] = "teleported"
  29: 	assert_bool(RWTypes.is_world_state(bad_stage)).is_false()
  30: 	assert_bool(RWTypes.is_world_state("not a dict")).is_false()
  31: 
  32: 
  33: func test_schema_hash_is_present() -> void:
  34: 	assert_int(RWTypes.SCHEMA_SHA256.length()).is_equal(64)
  35: 
  36: 
  37: func test_service_client_does_not_accept_non_state() -> void:
  38: 	var client := auto_free(RWServiceClient.new()) as RWServiceClient
  39: 	assert_dict(client.state).is_empty()
  40: 	assert_int(client.revision()).is_equal(0)
FILE: client/tests_control/test_must_fail.gd
   1: extends GdUnitTestSuite
   2: ## CONTROL suite: this test is deliberately wrong. phase4_check runs it and REQUIRES gdUnit4 to report a
   3: ## failure, proving the test runner can fail. It is never part of the real suite (res://tests).
   4: 
   5: 
   6: func test_control_deliberately_fails() -> void:
   7: 	assert_int(1 + 1).is_equal(3)
1:PASS service_tests_and_typecheck
5:  - `__dirname` (vitest.config.mts:80:25). Use `import.meta.dirname` instead
7:[2m12:42:34 pm[22m [33m[1m[vite][22m[39m [33mwarning: `esbuild` option was specified by "vitest:project" plugin. This option is deprecated, please use `oxc` instead.[39m
10:  - `__dirname` (vitest.config.mts:80:25). Use `import.meta.dirname` instead
12:[2m12:42:34 pm[22m [33m[1m[vite][22m[39m [33mwarning: `esbuild` option was specified by "vitest:project" plugin. This option is deprecated, please use `oxc` instead.[39m
15:PASS generated_types_match_fresh_generation
18:PASS control_edited_types_rejected
23:PASS client_scripts_parse
34:ok   res://tests/test_rw_types.gd
35:ok   res://tests_control/test_must_fail.gd
38:PASS control_broken_script_fails_parse
39:FAIL res://broken.gd
48:PARSE CHECK: 1 FAILED
50:PASS gdunit_client_tests_pass
51:s_exact_keys_only[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 3ms[0m
53:  [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_schema_hash_is_present[0m[38;2;34;139;34m STARTED[0m[38;2;128;128;128m[0m
54:  [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_schema_hash_is_present[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 2ms[0m
56:  [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_service_client_does_not_accept_non_state[0m[38;2;34;139;34m STARTED[0m[38;2;128;128;128m[0m
57:  [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_service_client_does_not_accept_non_state[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 4ms[0m
59:[38;2;30;144;255mStatistics:[0m[38;2;128;128;128m 5 test cases | 0 errors | 0 failures | 0 flaky | 0 skipped | 0 orphans |[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 27ms[0m
62:[38;2;30;144;255mOverall Summary:[0m[38;2;255;255;255m 5 test cases | 0 errors | 0 failures | 0 flaky | 0 skipped | 0 orphans |[0m
63:[38;2;233;150;122mExecuted test suites: (1/1)[0m
64:[38;2;233;150;122mExecuted test cases : (5/5)[0m
69:Run dispose test resources
71:PASS control_gdunit_reports_failure
74:[38;2;0;206;209mRun Test Suite: [0m[38;2;250;235;215mres://tests_control/test_must_fail.gd[0m
75:  [38;2;250;235;215mres://tests_control/test_must_fail.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_control_deliberately_fails[0m[38;2;34;139;34m STARTED[0m[38;2;128;128;128m[0m
76:  [38;2;250;235;215mres://tests_control/test_must_fail.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_control_deliberately_fails[0m[38;2;178;34;34m[1m FAILED[0m[38;2;100;149;237m 3ms[0m
81: [38;2;30;144;255m2[0m[0m[38;2;173;216;230m	at 'test_control_deliberately_fails' in res://tests_control/test_must_fail.gd:7[0m[38;2;128;128;128m[0m
83:[38;2;30;144;255mStatistics:[0m[38;2;128;128;128m 1 test cases | 0 errors | 1 failures | 0 flaky | 0 skipped | 0 orphans |[0m[38;2;178;34;34m[1m FAILED[0m[38;2;100;149;237m 8ms[0m
86:[38;2;30;144;255mOverall Summary:[0m[38;2;255;255;255m 1 test cases | 0 errors | 1 failures | 0 flaky | 0 skipped | 0 orphans |[0m
87:[38;2;233;150;122mExecuted test suites: (1/1)[0m
88:[38;2;233;150;122mExecuted test cases : (1/1)[0m
93:Run dispose test resources
95:PASS completion_checker_unit_tests
98:Ran 20 tests in 0.079s
102:PASS export_scan_and_exported_smoke_test
103:PASS types_current_before_export
104:PASS player_scan_clean
105:PASS player_probe_ran
106:PASS player_probe_every_route_failed
107:PASS control_debug_scan_detects_console
108:PASS control_debug_probe_reaches_each_route
109:player probe attempts: {"boot_holds_console": false, "console_node_present": false, "console_script_exists": false, "console_script_loads": false, "debug_build_flag": false, "debug_dir_exists": false, "run_executor_script_exists": false, "toggle_key_opened_console": false}
110:debug  probe attempts: {"boot_holds_console": true, "console_node_present": true, "console_script_exists": true, "console_script_loads": true, "debug_build_flag": true, "debug_dir_exists": true, "run_executor_script_exists": true, "toggle_key_opened_console": true}
112:EXPORT CHECK: PASS
114:PASS scripted_runs_accepted_and_live_control_refused
117:PASS control: debug client refuses to run against a live service
118:RUN HARNESS: PASS
120:PASS control_forged_records_rejected_against_service_attempt_log
121:PASS original smoke record accepted
122:PASS original negative record accepted
123:PASS F8 declared action changed, record rebound to the new file: rejected
124:PASS F9 fabricated intermediate state: rejected
125:PASS F10 rejected attempt missing from service evidence: rejected
126:FORGERY CONTROLS: PASS
128:PASS control_wrong_assertion_rejected
130:PASS control: debug client refuses to run against a live service
131:RUN HARNESS: FAIL
133:PASS benchmark_runs_and_records
135:BENCH RECORDED (record-only): C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\phase4\bench-selftest.json
137:PASS control_missing_bench_scene_refused
138:BENCH FAILED TO RUN 4 {
143:PHASE 4 CHECK: PASS

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths=@('"'D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts','D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/http-server.ts'); foreach("'$p in $paths) { Write-Output "FILE: $p"; $n=0; Get-Content -LiteralPath $p | ForEach-Object { $n++; '"'{0,4}: {1}' -f "'$n,$_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 307ms:
FILE: D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts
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
 143:   private decide(input: unknown, actor: unknown): ServiceResult {
 144:     const identity = typeof actor === 'string' ? this.identities.get(actor) : undefined
 145:     const reason: AuditEntry['reason'] | null = !identity
 146:       ? 'unknown-actor'
 147:       : identity.roles.includes(this.state.role)
 148:         ? null
 149:         : 'missing-role'
 150:     if (reason) {
 151:       const commandId = input && typeof input === 'object' && typeof (input as { id?: unknown }).id === 'string'
 152:         ? (input as { id: string }).id
 153:         : null
 154:       this.auditLog.push(Object.freeze({ seq: this.auditLog.length + 1, actor: typeof actor === 'string' ? actor : null, commandId, reason }))
 155:       return { ok: false, code: 'permission-denied', reason, state: this.state }
 156:     }
 157:     const result = reduceWorld(this.state, input)
 158:     if (result.ok && !result.replayed) {
 159:       this.log.push(result.state.history[result.state.history.length - 1])
 160:       this.state = result.state
 161:     }
 162:     return result
 163:   }
 164: 
 165:   private recordAttempt(kind: AttemptEntry['kind'], actor: string | null, input: unknown, control: AttemptEntry['control'],
 166:     result: ServiceResult, status: number = statusFor(result)): void {
 167:     const entry: AttemptEntry = {
 168:       seq: this.attemptLog.length + 1,
 169:       kind,
 170:       actor,
 171:       input: input === undefined ? null : structuredClone(input),
 172:       control,
 173:       outcome: !result.ok ? 'rejected' : result.replayed ? 'replayed' : 'accepted',
 174:       code: result.ok ? null : result.code,
 175:       reason: !result.ok && result.code === 'permission-denied' ? result.reason : null,
 176:       status,
 177:       state: structuredClone(result.state),
 178:     }
 179:     this.attemptLog.push(Object.freeze(entry))
 180:   }
 181: 
 182:   /** Rebuild from the log alone. Must equal `current` (determinism check). */
 183:   rebuild(): WorldResult {
 184:     return replayWorld(this.log)
 185:   }
 186: 
 187:   // ---- privileged controls: isolated test service only ----
 188: 
 189:   /** Return to the initial world with an empty log. Writes no state other than the initial world. */
 190:   testReset(): WorldState {
 191:     this.requireTest()
 192:     this.state = createWorld()
 193:     this.log.length = 0
 194:     this.recordAttempt('control', null, null, 'reset', { ok: true, state: this.state, replayed: false })
 195:     return this.state
 196:   }
 197: 
 198:   /** Load a fixture by replaying ordinary commands, as the local test identity, from a fresh world. All-or-nothing. */
 199:   testLoadFixture(commands: readonly unknown[]): ServiceResult {
 200:     this.requireTest()
 201:     const result = this.loadFixture(commands)
 202:     this.recordAttempt('control', null, commands, 'fixture', result)
 203:     return result
 204:   }
 205: 
 206:   private loadFixture(commands: readonly unknown[]): ServiceResult {
 207:     if (!Array.isArray(commands)) return { ok: false, code: 'invalid-command', state: this.state }
 208:     const trial = new WorldService('test', [...this.identities.values()])
 209:     for (const command of commands) {
 210:       const result = trial.handle(command, LOCAL_TEST_IDENTITY.id)
 211:       if (!result.ok) return { ...result, state: this.state }
 212:     }
 213:     this.state = trial.state
 214:     this.log.length = 0
 215:     this.log.push(...trial.log)
 216:     return { ok: true, state: this.state, replayed: false }
 217:   }
 218: 
 219:   testGoto(stage: unknown): ServiceResult {
 220:     this.requireTest()
 221:     const result: ServiceResult = typeof stage !== 'string' || !Object.prototype.hasOwnProperty.call(GOTO_PATH, stage)
 222:       ? { ok: false, code: 'invalid-command', state: this.state }
 223:       : this.loadFixture(GOTO_PATH[stage as Stage])
 224:     this.recordAttempt('control', null, stage, 'goto', result)
 225:     return result
 226:   }
 227: 
 228:   private requireTest(): void {
 229:     if (this.mode !== 'test') throw new PrivilegedControlRefused()
 230:   }
 231: }
FILE: D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/http-server.ts
   1: /**
   2:  * UNI-2951: local HTTP transport for the world service, used by the Godot client and the harness.
   3:  * Bound to loopback only. The Godot client sends commands; it never sends state.
   4:  *
   5:  * Routes (both modes):  GET /health   GET /world   POST /command
   6:  * Routes (test mode):   POST /test/reset   POST /test/fixture {commands}   POST /test/goto {stage}   GET /test/evidence
   7:  * POST /command requires the x-rw-actor header naming a known identity holding the scenario's role.
   8:  * In live mode the /test/* routes are not mounted at all (404), and the service object refuses them too.
   9:  * GET /test/evidence returns the accepted-command log, the permission-denial audit, the attempt log (every
  10:  * attempt incl. rejected ones and unparseable bodies) and the current state.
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
  44: function readJson(req: IncomingMessage): Promise<{ ok: true; value: unknown } | { ok: false; status: number }> {
  45:   return new Promise(resolve => {
  46:     const chunks: Buffer[] = []
  47:     let size = 0
  48:     let done = false
  49:     req.on('data', (chunk: Buffer) => {
  50:       if (done) return
  51:       size += chunk.length
  52:       if (size > MAX_BODY) {
  53:         done = true
  54:         resolve({ ok: false, status: 413 })
  55:         req.resume()
  56:         return
  57:       }
  58:       chunks.push(chunk)
  59:     })
  60:     req.on('end', () => {
  61:       if (done) return
  62:       done = true
  63:       try {
  64:         resolve({ ok: true, value: JSON.parse(Buffer.concat(chunks).toString('utf8')) })
  65:       } catch {
  66:         resolve({ ok: false, status: 400 })
  67:       }
  68:     })
  69:     req.on('error', () => {
  70:       if (!done) {
  71:         done = true
  72:         resolve({ ok: false, status: 400 })
  73:       }
  74:     })
  75:   })
  76: }
  77: 
  78: /** The acting identity comes from the x-rw-actor header. Missing or unknown actors are denied and audited. */
  79: export const ACTOR_HEADER = 'x-rw-actor'
  80: 
  81: function actorOf(req: IncomingMessage): string | null {
  82:   const value = req.headers[ACTOR_HEADER]
  83:   return typeof value === 'string' ? value : null
  84: }
  85: 
  86: export function startWorldServer(options: WorldServerOptions): Promise<RunningWorldServer> {
  87:   const mode = options.mode
  88:   const host = options.host ?? '127.0.0.1'
  89:   if (!LOOPBACK.has(host)) {
  90:     return Promise.reject(new Error(`world service binds to loopback only (got ${host})`))
  91:   }
  92:   const service = new WorldService(mode)
  93: 
  94:   const server = createServer(async (req, res) => {
  95:     const path = (req.url ?? '/').split('?')[0]
  96:     try {
  97:       if (req.method === 'GET' && path === '/health') {
  98:         return send(res, 200, { mode, schemaVersion: 1, scenarioVersion: service.current.scenarioVersion }, mode)
  99:       }
 100:       if (req.method === 'GET' && path === '/world') {
 101:         return send(res, 200, { ok: true, state: service.current }, mode)
 102:       }
 103:       if (req.method === 'POST' && path === '/command') {
 104:         const body = await readJson(req)
 105:         if (!body.ok) {
 106:           service.recordTransportReject(actorOf(req), body.status)
 107:           return send(res, body.status, { ok: false, code: 'invalid-command', state: service.current }, mode)
 108:         }
 109:         const result = service.handle(body.value, actorOf(req))
 110:         return send(res, statusFor(result), result, mode)
 111:       }
 112:       if (path.startsWith('/test/')) {
 113:         if (mode !== 'test') return send(res, 404, { ok: false, code: 'not-found' }, mode)
 114:         if (req.method === 'GET' && path === '/test/evidence') {
 115:           // Independent evidence for the run checker: what the service accepted, denied and attempted (every attempt, with its state).
 116:           return send(res, 200, { ok: true, events: service.events, audit: service.audit, attempts: service.attempts, state: service.current }, mode)
 117:         }
 118:         if (req.method !== 'POST') return send(res, 405, { ok: false, code: 'method-not-allowed' }, mode)
 119:         const body = await readJson(req)
 120:         if (!body.ok) return send(res, body.status, { ok: false, code: 'invalid-command', state: service.current }, mode)
 121:         const value = (body.value ?? {}) as Record<string, unknown>
 122:         if (path === '/test/reset') return send(res, 200, { ok: true, state: service.testReset() }, mode)
 123:         if (path === '/test/fixture') {
 124:           const result = service.testLoadFixture(value.commands as unknown[])
 125:           return send(res, statusFor(result), result, mode)
 126:         }
 127:         if (path === '/test/goto') {
 128:           const result = service.testGoto(value.stage)
 129:           return send(res, statusFor(result), result, mode)
 130:         }
 131:         return send(res, 404, { ok: false, code: 'not-found' }, mode)
 132:       }
 133:       return send(res, 404, { ok: false, code: 'not-found' }, mode)
 134:     } catch (error) {
 135:       if (error instanceof PrivilegedControlRefused) return send(res, 403, { ok: false, code: 'privileged-refused' }, mode)
 136:       return send(res, 500, { ok: false, code: 'internal-error' }, mode)
 137:     }
 138:   })
 139: 
 140:   return new Promise((resolve, reject) => {
 141:     server.once('error', reject)
 142:     server.listen(options.port ?? 0, host, () => {
 143:       const address = server.address() as AddressInfo
 144:       const shownHost = address.family === 'IPv6' ? `[${address.address}]` : address.address
 145:       resolve({
 146:         server,
 147:         service,
 148:         url: `http://${shownHost}:${address.port}`,
 149:         close: () => new Promise<void>((done, fail) => server.close(err => (err ? fail(err) : done()))),
 150:       })
 151:     })
 152:   })
 153: }

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
import sys,io,builtins,tempfile,unittest,ast,pathlib
sys.dont_write_bytecode=True
sys.path.insert(0,'tools')
import check_completion
old_open=builtins.open
mem={}
class T(io.StringIO):
 def __init__(self,p,v):super().__init__(v);self.p=p
 def close(self):mem[self.p]=self.getvalue().encode('utf-8');super().close()
class B(io.BytesIO):
 def __init__(self,p,v):super().__init__(v);self.p=p
 def close(self):mem[self.p]=self.getvalue();super().close()
def fake(p,mode='r',*a,**kw):
 if str(p).startswith('MEMTEST'):
  p=str(p);v=b'' if 'w' in mode else mem[p]
  if 'w' in mode:return B(p,v) if 'b' in mode else T(p,v.decode())
  return io.BytesIO(v) if 'b' in mode else io.StringIO(v.decode())
 return old_open(p,mode,*a,**kw)
count=0
def mk(*a,**kw):
 global count
 count+=1
 return 'MEMTEST'+str(count)
tempfile.mkdtemp=mk
builtins.open=fake
ns={'__name__':'completion_tests_in_memory','__file__':str(pathlib.Path('tools/test_check_completion.py').absolute())}
exec(compile(old_open('tools/test_check_completion.py',encoding='utf-8').read(),'tools/test_check_completion.py','exec'),ns)
result=unittest.TextTestRunner(verbosity=1).run(unittest.defaultTestLoader.loadTestsFromTestCase(ns['CheckCompletionTests']))
for p in pathlib.Path('tools').glob('*.py'):ast.parse(old_open(p,encoding='utf-8').read(),filename=str(p))
print('Python syntax: all scoped tools parsed; no files written')
sys.exit(0 if result.wasSuccessful() else 1)
'@ | python -B -" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 283ms:
....................
----------------------------------------------------------------------
Ran 20 tests in 0.014s

OK
Python syntax: all scoped tools parsed; no files written

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths=@('"'receipts/phase4/export-check.json','receipts/phase4/bench-selftest.json','client/harness/benchmark.gd','D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema/gen-gdscript.ts'); foreach("'$p in $paths) { Write-Output "FILE: $p"; $n=0; Get-Content -LiteralPath $p | ForEach-Object { $n++; '"'{0,4}: {1}' -f "'$n,$_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 313ms:
FILE: receipts/phase4/export-check.json
   1: {
   2:   "godot": "4.7.2.stable.official.ed1daf0bf",
   3:   "types_check": {
   4:     "ok": true,
   5:     "output": "TYPES CURRENT: rw_types.gd matches a fresh generation byte for byte"
   6:   },
   7:   "player": {
   8:     "exe_sha256": "d34d36f3be1a6c49c56525ae86469b92e4f417ddf0b43cf00dd80c385c4b0562",
   9:     "pck_sha256": "eb32ebe547d515f3d0e3f45ed36db1d420eb5c8f2349d4ab69b99f47bf681107",
  10:     "scan": {
  11:       "files_in_pack": 54,
  12:       "forbidden_paths": [],
  13:       "forbidden_strings": [],
  14:       "clean": true
  15:     },
  16:     "probe": {
  17:       "any_succeeded": false,
  18:       "attempts": {
  19:         "boot_holds_console": false,
  20:         "console_node_present": false,
  21:         "console_script_exists": false,
  22:         "console_script_loads": false,
  23:         "debug_build_flag": false,
  24:         "debug_dir_exists": false,
  25:         "run_executor_script_exists": false,
  26:         "toggle_key_opened_console": false
  27:       },
  28:       "executable": "C:/Users/Disaster Recovery 4/restoration-world-r0/build/player/RestorationWorld.exe",
  29:       "godot_version": "4.7.2-stable (official)",
  30:       "ran": true,
  31:       "exit": 0
  32:     }
  33:   },
  34:   "debug": {
  35:     "exe_sha256": "51498b72b3a237f882ebd7d1787f06a4bc1eaf0572daab93837adcfd3cfdc107",
  36:     "pck_sha256": "e806ca6807e5ac3428719ade5e851bdfed51c4189075be93bb6acca94b3f82bc",
  37:     "scan": {
  38:       "files_in_pack": 61,
  39:       "forbidden_paths": [
  40:         "res://debug/debug_console.gd.remap",
  41:         "res://debug/debug_console.gdc",
  42:         "res://debug/run_executor.gd.remap",
  43:         "res://debug/run_executor.gdc"
  44:       ],
  45:       "forbidden_strings": [],
  46:       "clean": false
  47:     },
  48:     "probe": {
  49:       "any_succeeded": true,
  50:       "attempts": {
  51:         "boot_holds_console": true,
  52:         "console_node_present": true,
  53:         "console_script_exists": true,
  54:         "console_script_loads": true,
  55:         "debug_build_flag": true,
  56:         "debug_dir_exists": true,
  57:         "run_executor_script_exists": true,
  58:         "toggle_key_opened_console": true
  59:       },
  60:       "executable": "C:/Users/Disaster Recovery 4/restoration-world-r0/build/debug/RestorationWorld-debug.exe",
  61:       "godot_version": "4.7.2-stable (official)",
  62:       "ran": true,
  63:       "exit": 1
  64:     }
  65:   },
  66:   "checks": {
  67:     "types_current_before_export": true,
  68:     "player_scan_clean": true,
  69:     "player_probe_ran": true,
  70:     "player_probe_every_route_failed": true,
  71:     "control_debug_scan_detects_console": true,
  72:     "control_debug_probe_reaches_each_route": true
  73:   },
  74:   "verdict": "PASS"
  75: }
FILE: receipts/phase4/bench-selftest.json
   1: {
   2:   "avg_fps": 320.892697621391,
   3:   "avg_frame_ms": 3.11630650186955,
   4:   "duration_s": 30.0,
   5:   "frames": 9628,
   6:   "max_frame_ms": 73.366,
   7:   "measured_s": 30.003799,
   8:   "method": "live wall-clock frame times (Time.get_ticks_usec per frame), vsync off, uncapped",
   9:   "one_percent_low_fps": 158.05562254362,
  10:   "p99_frame_ms": 4.154,
  11:   "scene": "res://harness/bench_scene.tscn",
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
  24:   "warmup_s": 10.0,
  25:   "thresholds_stated_in_advance": {
  26:     "avg_fps_min": 60,
  27:     "one_percent_low_fps_min": 45,
  28:     "stall_threshold_ms": 100,
  29:     "allowed_stalls": null
  30:   },
  31:   "evaluation": {
  32:     "mode": "record-only (before L22)",
  33:     "would_pass": {
  34:       "avg_fps": true,
  35:       "one_percent_low_fps": true
  36:     }
  37:   }
  38: }
FILE: client/harness/benchmark.gd
   1: extends Node
   2: ## Live wall-clock performance benchmark (not Movie Maker). Settings are fixed in advance and
   3: ## recorded with the result. Pass/fail is NOT decided here: tools/bench.py compares against the
   4: ## thresholds stated in tools/bench_config.json (record-only until L22, per LEVEL_MANIFEST PRF-22).
   5: ##
   6: ## Args: --rw-bench=<out.json> [--rw-bench-scene=<res path>] [--rw-bench-warmup=60] [--rw-bench-duration=300]
   7: ##       [--rw-bench-stall-ms=100] [--rw-bench-width=1920 --rw-bench-height=1080]
   8: 
   9: const DEFAULT_SCENE := "res://harness/bench_scene.tscn"
  10: 
  11: var _out := ""
  12: var _warmup_s := 60.0
  13: var _duration_s := 300.0
  14: var _stall_ms := 100.0
  15: var _started_us := 0
  16: var _last_us := 0
  17: var _frames_ms: PackedFloat64Array = PackedFloat64Array()
  18: var _measuring := false
  19: var _done := false
  20: var _scene_path := ""
  21: var _scene_verified := false
  22: 
  23: 
  24: func run(out_path: String) -> void:
  25: 	_out = out_path
  26: 	var boot: GDScript = load("res://core/boot.gd")
  27: 	_warmup_s = float(_arg(boot, "--rw-bench-warmup=", "60"))
  28: 	_duration_s = float(_arg(boot, "--rw-bench-duration=", "300"))
  29: 	_stall_ms = float(_arg(boot, "--rw-bench-stall-ms=", "100"))
  30: 	var w := int(_arg(boot, "--rw-bench-width=", "1920"))
  31: 	var h := int(_arg(boot, "--rw-bench-height=", "1080"))
  32: 	DisplayServer.window_set_vsync_mode(DisplayServer.VSYNC_DISABLED)
  33: 	Engine.max_fps = 0
  34: 	DisplayServer.window_set_size(Vector2i(w, h))
  35: 	_scene_path = _arg(boot, "--rw-bench-scene=", DEFAULT_SCENE)
  36: 	# Refuse to measure anything but the requested scene (review P1 finding 3).
  37: 	if not ResourceLoader.exists(_scene_path):
  38: 		_error("benchmark scene not found: %s" % _scene_path)
  39: 		return
  40: 	var err := get_tree().change_scene_to_file(_scene_path)
  41: 	if err != OK:
  42: 		_error("benchmark scene failed to load: %s (error %d)" % [_scene_path, err])
  43: 		return
  44: 	_started_us = Time.get_ticks_usec()
  45: 	_last_us = _started_us
  46: 	process_priority = -1000
  47: 
  48: 
  49: func _process(_delta: float) -> void:
  50: 	if _out == "" or _done:
  51: 		return
  52: 	var now := Time.get_ticks_usec()
  53: 	var elapsed_s := float(now - _started_us) / 1_000_000.0
  54: 	if not _scene_verified:
  55: 		var current := get_tree().current_scene
  56: 		if current != null:
  57: 			if current.scene_file_path != _scene_path:
  58: 				_error("running scene %s is not the requested %s" % [current.scene_file_path, _scene_path])
  59: 				return
  60: 			_scene_verified = true
  61: 		elif elapsed_s > 10.0:
  62: 			_error("benchmark scene never became current: %s" % _scene_path)
  63: 			return
  64: 	if not _measuring:
  65: 		if not _scene_verified:
  66: 			_last_us = now
  67: 			return
  68: 		if elapsed_s >= _warmup_s:
  69: 			_measuring = true
  70: 			_started_us = now
  71: 		_last_us = now
  72: 		return
  73: 	_frames_ms.append(float(now - _last_us) / 1000.0)
  74: 	_last_us = now
  75: 	if elapsed_s >= _duration_s:
  76: 		_finish(elapsed_s)
  77: 
  78: 
  79: func _finish(measured_s: float) -> void:
  80: 	_done = true
  81: 	var sorted := _frames_ms.duplicate()
  82: 	sorted.sort()
  83: 	var n := sorted.size()
  84: 	var total_ms := 0.0
  85: 	for v in sorted:
  86: 		total_ms += v
  87: 	var worst_count := maxi(1, int(ceil(n * 0.01)))
  88: 	var worst_total := 0.0
  89: 	for i in range(n - worst_count, n):
  90: 		worst_total += sorted[i]
  91: 	var stalls := 0
  92: 	for v in sorted:
  93: 		if v > _stall_ms:
  94: 			stalls += 1
  95: 	var vp := get_viewport().get_visible_rect().size
  96: 	var report := {
  97: 		"method": "live wall-clock frame times (Time.get_ticks_usec per frame), vsync off, uncapped",
  98: 		"scene": _scene_path,
  99: 		"scene_verified_running": _scene_verified,
 100: 		"warmup_s": _warmup_s,
 101: 		"duration_s": _duration_s,
 102: 		"measured_s": measured_s,
 103: 		"frames": n,
 104: 		"avg_fps": (n / (total_ms / 1000.0)) if total_ms > 0.0 else 0.0,
 105: 		"avg_frame_ms": (total_ms / n) if n > 0 else 0.0,
 106: 		"one_percent_low_fps": (1000.0 / (worst_total / worst_count)) if worst_total > 0.0 else 0.0,
 107: 		"p99_frame_ms": sorted[clampi(int(ceil(n * 0.99)) - 1, 0, n - 1)] if n > 0 else 0.0,
 108: 		"max_frame_ms": sorted[n - 1] if n > 0 else 0.0,
 109: 		"stall_threshold_ms": _stall_ms,
 110: 		"stalls": stalls,
 111: 		"settings": {
 112: 			"resolution": "%dx%d" % [int(vp.x), int(vp.y)],
 113: 			"renderer": String(ProjectSettings.get_setting("rendering/renderer/rendering_method")),
 114: 			"vsync": "disabled",
 115: 			"debug_build": OS.is_debug_build(),
 116: 			"adapter": RenderingServer.get_video_adapter_name(),
 117: 			"driver": RenderingServer.get_current_rendering_driver_name(),
 118: 			"godot_version": Engine.get_version_info().string,
 119: 		},
 120: 	}
 121: 	var f := FileAccess.open(_out, FileAccess.WRITE)
 122: 	f.store_string(JSON.stringify(report, "  "))
 123: 	f.close()
 124: 	get_tree().quit(0)
 125: 
 126: 
 127: func _error(reason: String) -> void:
 128: 	_done = true
 129: 	push_error(reason)
 130: 	var f := FileAccess.open(_out, FileAccess.WRITE)
 131: 	f.store_string(JSON.stringify({"error": reason, "scene": _scene_path}, "  "))
 132: 	f.close()
 133: 	get_tree().quit(4)
 134: 
 135: 
 136: static func _arg(boot: GDScript, prefix: String, fallback: String) -> String:
 137: 	var v: String = boot.user_arg(prefix)
 138: 	return v if v != "" else fallback
FILE: D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema/gen-gdscript.ts
   1: /**
   2:  * Generate GDScript wire types from world.schema.json.
   3:  *   tsx src/lib/restoration-world/schema/gen-gdscript.ts <out.gd>
   4:  * The output carries the schema's SHA-256. The Godot client's check fails if the two differ (stale types).
   5:  * Values only: no rules are generated. The client uses these to build commands and read state.
   6:  */
   7: import { createHash } from 'node:crypto'
   8: import { readFileSync, writeFileSync } from 'node:fs'
   9: import { dirname, join } from 'node:path'
  10: import { fileURLToPath } from 'node:url'
  11: import { ACTOR_HEADER } from '../service/http-server'
  12: import { LOCAL_TEST_IDENTITY } from '../service/world-service'
  13: 
  14: const here = dirname(fileURLToPath(import.meta.url))
  15: const schemaPath = join(here, 'world.schema.json')
  16: 
  17: export function schemaSha256(text: string): string {
  18:   // Normalise line endings so the hash is the same on Windows and Linux checkouts.
  19:   return createHash('sha256').update(text.replace(/\r\n/g, '\n'), 'utf8').digest('hex')
  20: }
  21: 
  22: function constName(value: string): string {
  23:   return value.toUpperCase().replace(/[^A-Z0-9]+/g, '_')
  24: }
  25: 
  26: export function generate(schemaText: string): string {
  27:   const schema = JSON.parse(schemaText) as { $defs: Record<string, { enum?: unknown[]; required?: string[] }> }
  28:   const defs = schema.$defs
  29:   const lines: string[] = []
  30:   lines.push('# GENERATED from apps/web/src/lib/restoration-world/schema/world.schema.json. Do not edit.')
  31:   lines.push('# Values only. Rules live in the service (scenario.ts); the client owns none.')
  32:   lines.push('class_name RWTypes')
  33:   lines.push('extends RefCounted')
  34:   lines.push('')
  35:   lines.push(`const SCHEMA_SHA256 := "${schemaSha256(schemaText)}"`)
  36:   lines.push('const SCHEMA_VERSION := 1')
  37:   lines.push(`const ACTOR_HEADER := "${ACTOR_HEADER}"`)
  38:   lines.push(`const LOCAL_TEST_IDENTITY_ID := "${LOCAL_TEST_IDENTITY.id}"`)
  39:   lines.push('')
  40:   for (const name of ['Stage', 'Choice', 'CommandType', 'ResultCode', 'ServiceCode', 'DenialReason', 'ConsequenceKind', 'ServiceMode']) {
  41:     const values = (defs[name].enum ?? []) as string[]
  42:     for (const value of values) lines.push(`const ${constName(name)}_${constName(value)} := "${value}"`)
  43:     lines.push(`const ${constName(name)}_ALL: Array[String] = [${values.map(v => `"${v}"`).join(', ')}]`)
  44:     lines.push('')
  45:   }
  46:   const required = (defs.WorldState.required ?? []) as string[]
  47:   lines.push(`const WORLD_STATE_KEYS: Array[String] = [${required.map(v => `"${v}"`).join(', ')}]`)
  48:   lines.push('')
  49:   lines.push('static func decide(id: String, expected_revision: int, choice: String) -> Dictionary:')
  50:   lines.push('\tassert(CHOICE_ALL.has(choice))')
  51:   lines.push('\treturn {"id": id, "expectedRevision": expected_revision, "type": COMMANDTYPE_DECIDE, "choice": choice}')
  52:   lines.push('')
  53:   lines.push('static func reflect(id: String, expected_revision: int) -> Dictionary:')
  54:   lines.push('\treturn {"id": id, "expectedRevision": expected_revision, "type": COMMANDTYPE_REFLECT}')
  55:   lines.push('')
  56:   lines.push('static func complete(id: String, expected_revision: int) -> Dictionary:')
  57:   lines.push('\treturn {"id": id, "expectedRevision": expected_revision, "type": COMMANDTYPE_COMPLETE}')
  58:   lines.push('')
  59:   lines.push('## True when a state dictionary from the service has exactly the schema keys.')
  60:   lines.push('static func is_world_state(value: Variant) -> bool:')
  61:   lines.push('\tif typeof(value) != TYPE_DICTIONARY:')
  62:   lines.push('\t\treturn false')
  63:   lines.push('\tvar keys: Array = (value as Dictionary).keys()')
  64:   lines.push('\tif keys.size() != WORLD_STATE_KEYS.size():')
  65:   lines.push('\t\treturn false')
  66:   lines.push('\tfor key in WORLD_STATE_KEYS:')
  67:   lines.push('\t\tif not (value as Dictionary).has(key):')
  68:   lines.push('\t\t\treturn false')
  69:   lines.push('\treturn STAGE_ALL.has(String((value as Dictionary)["stage"]))')
  70:   lines.push('')
  71:   return lines.join('\n')
  72: }
  73: 
  74: if (process.argv[1] && fileURLToPath(import.meta.url) === process.argv[1]) {
  75:   const out = process.argv[2]
  76:   if (!out) {
  77:     process.stderr.write('usage: gen-gdscript.ts <out.gd>\n')
  78:     process.exit(2)
  79:   }
  80:   writeFileSync(out, generate(readFileSync(schemaPath, 'utf8')), 'utf8')
  81:   process.stdout.write(`wrote ${out}\n`)
  82: }

codex
The service reproduction confirms the setup gap: an extra setup and rejected command followed by the expected setup and smoke actions still passes the checker against genuine service evidence. Malformed control requests also leave no attempt entry. The 20 completion-checker tests pass, but they don�?Tt cover these cases; the other reviewed requirements remain supported with the existing P3 notes.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "rg -n 'it\\(|test\\(|stale|conflict|attempt|evidence|parity' 'D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts'; rg -n 'it\\(|test\\(|schema|generate|SCHEMA' 'D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema/schema.test.ts'; "'$paths=@('"'client/debug/debug_console.gd','client/core/service_client.gd'); foreach("'$p in $paths) { Write-Output "FILE: $p"; $n=0; Get-Content -LiteralPath $p | ForEach-Object { $n++; '"'{0,4}: {1}' -f "'$n,$_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 278ms:
12:/** Command sequences covering accept, idempotent replay, id conflict, stale revision, wrong stage and bad input. */
16:  staleRevision: [decide('a', 0), reflect('b', 0), reflect('b2', 1)],
17:  staleAfterProgress: [decide('a', 0), reflect('b', 1), complete('c', 1), complete('c2', 2)],
37:describe('WorldService command-sequence parity with reduceWorld', () => {
39:    it(`${name}: every result matches the reducer, and rebuild equals live state`, () => {
52:  it('the event log holds only accepted, non-replayed commands', () => {
58:  it('a client-supplied effect value is rejected and changes nothing (NEG-2a shape)', () => {
68:  it('a missing or unknown actor is denied, audited, and changes nothing', () => {
80:  it('an identity without the scenario role is denied and audited (NEG-3a shape)', () => {
88:  it('permission is checked before the reducer: a denied command cannot claim an id', () => {
96:  it('live service refuses every privileged control', () => {
103:  it('goto reaches each stage only through ordinary commands', () => {
114:  it('a fixture containing an invalid or stale command is refused whole and leaves state unchanged', () => {
118:    expect(service.testLoadFixture([decide('a', 0), reflect('b', 0)])).toMatchObject({ ok: false, code: 'stale-revision' })
124:  it('normal commands in the test service still pass revision and stage checks', () => {
127:    expect(service.handle(complete('late', 0), ME)).toMatchObject({ ok: false, code: 'stale-revision' })
132:  it('unknown goto targets are refused', () => {
139:describe('attempt log (every attempt, accepted or rejected)', () => {
140:  it('records accepted, replayed and every kind of rejected attempt, in order, with actor, outcome, status and state after', () => {
149:    service.handle(reflect('c', 0), ME) //                             stale-revision
150:    service.handle(reflect('a', 1), ME) //                             id-conflict
151:    const attempts = service.attempts
152:    expect(attempts.map(a => a.seq)).toEqual([1, 2, 3, 4, 5, 6, 7, 8, 9])
153:    expect(attempts.map(a => [a.kind, a.outcome, a.code, a.reason, a.status])).toEqual([
161:      ['command', 'rejected', 'stale-revision', null, 409],
162:      ['command', 'rejected', 'id-conflict', null, 409],
164:    expect(attempts.map(a => a.actor)).toEqual([null, 'intruder', 'fixture-owner-only', ME, ME, ME, ME, ME, ME])
165:    expect(attempts[5].input).toEqual(decide('a', 0))
166:    expect(attempts[3].input).toEqual({ ...decide('a', 0), availableCapacity: 1 })
167:    // State after each attempt: unchanged by every rejection, advanced only by the accepted command.
168:    expect(attempts.slice(0, 5).every(a => a.state.revision === 0)).toBe(true)
169:    expect(attempts.slice(5).every(a => a.state.revision === 1)).toBe(true)
170:    expect(attempts[8].state).toEqual(service.current)
173:  it('logs privileged controls, is append-only across reset, and hands out copies', () => {
179:    const attempts = service.attempts
180:    expect(attempts.map(a => [a.control, a.input, a.outcome, a.state.stage])).toEqual([
186:    expect(attempts.map(a => a.seq)).toEqual([1, 2, 3, 4])
187:    ;(attempts as unknown as unknown[]).length = 0
188:    expect(service.attempts).toHaveLength(4)
191:  it('a live service logs commands too, and refused controls leave no entry', () => {
195:    expect(service.attempts.map(a => a.kind)).toEqual(['command'])
213:  it('over HTTP, a missing or unknown actor gets 403 and is audited; evidence route is test-only', async () => {
220:    const evidence = await (await fetch(`${running.url}/test/evidence`)).json()
221:    expect(evidence.audit.map((e: { actor: string | null }) => e.actor)).toEqual([null, 'intruder'])
222:    expect(evidence.events).toEqual([])
225:    expect((await fetch(`${running.url}/test/evidence`)).status).toBe(404)
228:  it('refuses to bind anywhere but loopback', async () => {
233:  it('command-sequence parity over HTTP for every sequence', async () => {
250:  it('live mode does not mount /test routes', async () => {
261:  it('test mode exposes privileged controls that still go through the reducer', async () => {
265:    const stale = await post('/test/fixture', { commands: [decide('a', 0), reflect('b', 0)] })
266:    expect(stale.status).toBe(409)
273:  it('rejects malformed and oversized bodies without changing state, and logs each attempt', async () => {
278:    expect(running.service.attempts.map(a => [a.actor, a.input, a.outcome, a.code, a.status])).toEqual([
284:  it('the evidence route returns the attempt log, with the HTTP status of each attempt', async () => {
290:    const evidence = await (await fetch(`${running.url}/test/evidence`)).json()
291:    expect(evidence.attempts.map((a: { kind: string; actor: string | null; outcome: string; status: number }) => [a.kind, a.actor, a.outcome, a.status])).toEqual([
297:    expect(evidence.attempts[3].state).toEqual(evidence.state)
8:import { generate, schemaSha256 } from './gen-gdscript'
10:const schemaText = readFileSync(join(dirname(fileURLToPath(import.meta.url)), 'world.schema.json'), 'utf8')
11:const defs = JSON.parse(schemaText).$defs
21:describe('world.schema.json matches the reducer it describes', () => {
22:  it('WorldState required keys are exactly the keys the reducer produces', () => {
28:  it('every stage the reducer reaches is in the Stage enum, and every enum value is reachable', () => {
32:  it('every result code the reducer returns is in the ResultCode enum', () => {
47:  it('service-level codes and denial reasons match what the service returns', () => {
55:  it('both consequence kinds are produced and listed', () => {
65:  it('embeds the schema hash and is deterministic', () => {
66:    const a = generate(schemaText)
67:    expect(a).toContain(`const SCHEMA_SHA256 := "${schemaSha256(schemaText)}"`)
68:    expect(generate(schemaText)).toBe(a)
71:  it('hash ignores CRLF vs LF', () => {
72:    expect(schemaSha256('a\r\nb')).toBe(schemaSha256('a\nb'))
FILE: client/debug/debug_console.gd
   1: extends CanvasLayer
   2: ## DebugConsole: privileged playtest controls (state, goto, fixture, reset). DEBUG HARNESS BUILDS ONLY.
   3: ## This file lives under res://debug/, which the player export excludes. Every control targets the
   4: ## isolated test service and refuses unless that service reports mode "test". The service enforces the
   5: ## same rule on its side, and its privileged controls only replay ordinary commands.
   6: 
   7: const MARKER := "RW_DEBUG_CONSOLE_PRESENT"
   8: const TOGGLE_KEY := KEY_F12
   9: const DEFAULT_TEST_SERVICE := "http://127.0.0.1:8788"
  10: 
  11: var test_service_url := DEFAULT_TEST_SERVICE
  12: var _open := false
  13: var _label: Label
  14: 
  15: 
  16: func _ready() -> void:
  17: 	layer = 100
  18: 	var url: String = load("res://core/boot.gd").user_arg("--rw-test-service=")
  19: 	if url != "":
  20: 		test_service_url = url
  21: 	_label = Label.new()
  22: 	_label.text = "DEBUG CONSOLE (test service only)"
  23: 	_label.visible = false
  24: 	add_child(_label)
  25: 
  26: 
  27: func _unhandled_input(event: InputEvent) -> void:
  28: 	var key := event as InputEventKey
  29: 	if key and key.pressed and not key.echo and key.keycode == TOGGLE_KEY:
  30: 		_open = not _open
  31: 		_label.visible = _open
  32: 
  33: 
  34: func is_open() -> bool:
  35: 	return _open
  36: 
  37: 
  38: ## True only if the configured service says it is the isolated test service.
  39: func is_test_service() -> bool:
  40: 	var r: Dictionary = await RWHttp.get_json(self, test_service_url + "/health")
  41: 	return r.ok and typeof(r.body) == TYPE_DICTIONARY and r.body.get("mode") == RWTypes.SERVICEMODE_TEST
  42: 
  43: 
  44: func reset() -> Dictionary:
  45: 	return await _privileged("/test/reset", {})
  46: 
  47: 
  48: func goto_stage(stage: String) -> Dictionary:
  49: 	return await _privileged("/test/goto", {"stage": stage})
  50: 
  51: 
  52: func load_fixture(commands: Array) -> Dictionary:
  53: 	return await _privileged("/test/fixture", {"commands": commands})
  54: 
  55: 
  56: func world_state() -> Dictionary:
  57: 	var r: Dictionary = await RWHttp.get_json(self, test_service_url + "/world")
  58: 	return r.body.get("state", {}) if r.ok and typeof(r.body) == TYPE_DICTIONARY else {}
  59: 
  60: 
  61: func _privileged(path: String, body: Dictionary) -> Dictionary:
  62: 	if not await is_test_service():
  63: 		return {"status": 0, "ok": false, "body": {"code": "not-test-service"}}
  64: 	return await RWHttp.post_json(self, test_service_url + path, body)
FILE: client/core/service_client.gd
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

codex
1. **NOTE �?" P3 finding 8: resolved.** [check_completion.py:124](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:124>) binds typed actions to their required type, choice, ID and prior revision, then checks the service-received command and actor. The original changed-choice attack is rejected.

2. **NOTE �?" P3 finding 9: resolved.** [check_completion.py:106](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:106>) checks the complete initial state, and [line 146](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:146>) checks every intermediate state against service attempts. Forged intermediate values are rejected.

3. **BLOCKING �?" P3 finding 10: partially resolved; privileged transport failures remain unlogged.** [world-service.ts:131](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:131) now records ordinary accepted, rejected and replayed commands. However, [http-server.ts:119](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/http-server.ts:119) rejects malformed or oversized privileged requests before logging them. Actual HTTP tests returned **400** for malformed `/test/reset`, `/test/fixture` and `/test/goto`, and **413** for oversized `/test/goto`, while evidence still contained **zero attempts**. Log these control transport failures and add corresponding negative controls.

4. **BLOCKING �?" Extra attempts within a run can disappear behind another setup.** [check_completion.py:98](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:98>) selects the last control and ignores everything preceding it. An actual service sequence�?"`goto briefing ��' rejected hidden reflect ��' goto briefing ��' three smoke actions`�?"produced genuine six-attempt evidence that passed the untouched smoke run and completion record: `check()` returned `[]`. Historical attempts are legitimate because [run_harness.py:70](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/run_harness.py:70>) shares one service across runs, but it captures no independent start boundary. Capture an attempt-sequence baseline before launching each client and validate every subsequent attempt, including exactly the declared setup.

5. **NOTE �?" Checkpoint names are verified; checkpoint timing is not.** [check_completion.py:175](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:175>) compares checkpoint names without their `after_action` positions. Moving `after-decide` from action 1 to action 2 and updating the file hash still accepts the unchanged record. Required names and counts are covered; execution-position claims need additional evidence.

6. **NOTE �?" Attempt snapshots are mutable through the service API.** [world-service.ts:122](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:122) returns a shallow copy, and [line 179](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:179) freezes only the outer entry. Changing a returned attempt�?Ts nested choice and capacity caused `/test/evidence` to return those altered values while the current world retained capacity 60. This requires in-process access; no HTTP mutation route was found. Deep-copy returned entries or deeply freeze stored snapshots.

7. **NOTE �?" Export receipts support exclusion, with the existing P3 probe limitation.** [export-check.json:10](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/export-check.json:10>) records a clean player scan and unsuccessful probe routes; its debug control detects both scripts, the console node and F12 opening. [export_check.py:111](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/export_check.py:111>) requires those specific routes to succeed, making the control meaningful. However, [probe.gd:14](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/probe.gd:14>) does not execute `--rw-run` or reset/goto/fixture controls. P3 note 11 remains open.

8. **NOTE �?" Service ownership, permission checks and parity are supported; existing console qualifications remain.** [world-service.ts:143](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:143) owns permission checks and denial auditing. Fixture/goto replay ordinary commands; live services refuse mutating privileged controls. Direct [parity tests:37](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts:37) and [HTTP parity tests:233](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts:233) cover stale revisions, ID conflicts and replay. Reviewed client code computes no gameplay effects. P3 notes 6 and 12 remain: [debug_console.gd:56](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/debug/debug_console.gd:56>) reads ordinary `/world` without checking test mode, and its replay-only comment omits reset�?Ts intentional `createWorld()` restoration.

9. **NOTE �?" Performance evidence supports a record-only benchmark.** [benchmark.gd:49](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/benchmark.gd:49>) samples live wall-clock intervals; mean frame time, slowest-1% reciprocal FPS and nearest-rank p99 calculations are correct. [bench-selftest.json:4](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/bench-selftest.json:4>) records warm-up, fixed duration/settings and the predefined 100ms stall threshold. Its average agrees with frame count and measured duration. Raw samples are absent, so tail statistics cannot be independently recomputed. Record-only status before L22 is explicit.

10. **NOTE �?" Schema freshness is supported; P3 note 14 remains.** [check_types.py:25](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_types.py:25>) compares complete freshly generated contents, and the receipt records rejection of an edited constant. Export checking invokes freshness validation. [gen-gdscript.ts:36](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema/gen-gdscript.ts:36) still hardcodes schema version 1.

11. **NOTE �?" The receipt�?Ts overall PASS does not cover the new blockers.** [phase4-check.txt:120](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/phase4-check.txt:120>) supports rejection of the three original P3 attacks, but lacks controls for findings 3�?"4 above. This review reran all **20 completion-checker tests in memory**, passed strict service/schema TypeScript checking, and reproduced the service failures without writing files. Godot exports, benchmarks and the full gate were not rerun. No spend, credential or publishing step was identified.

VERDICT: BLOCKED
tokens used
82,764
1. **NOTE �?" P3 finding 8: resolved.** [check_completion.py:124](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:124>) binds typed actions to their required type, choice, ID and prior revision, then checks the service-received command and actor. The original changed-choice attack is rejected.

2. **NOTE �?" P3 finding 9: resolved.** [check_completion.py:106](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:106>) checks the complete initial state, and [line 146](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:146>) checks every intermediate state against service attempts. Forged intermediate values are rejected.

3. **BLOCKING �?" P3 finding 10: partially resolved; privileged transport failures remain unlogged.** [world-service.ts:131](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:131) now records ordinary accepted, rejected and replayed commands. However, [http-server.ts:119](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/http-server.ts:119) rejects malformed or oversized privileged requests before logging them. Actual HTTP tests returned **400** for malformed `/test/reset`, `/test/fixture` and `/test/goto`, and **413** for oversized `/test/goto`, while evidence still contained **zero attempts**. Log these control transport failures and add corresponding negative controls.

4. **BLOCKING �?" Extra attempts within a run can disappear behind another setup.** [check_completion.py:98](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:98>) selects the last control and ignores everything preceding it. An actual service sequence�?"`goto briefing ��' rejected hidden reflect ��' goto briefing ��' three smoke actions`�?"produced genuine six-attempt evidence that passed the untouched smoke run and completion record: `check()` returned `[]`. Historical attempts are legitimate because [run_harness.py:70](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/run_harness.py:70>) shares one service across runs, but it captures no independent start boundary. Capture an attempt-sequence baseline before launching each client and validate every subsequent attempt, including exactly the declared setup.

5. **NOTE �?" Checkpoint names are verified; checkpoint timing is not.** [check_completion.py:175](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:175>) compares checkpoint names without their `after_action` positions. Moving `after-decide` from action 1 to action 2 and updating the file hash still accepts the unchanged record. Required names and counts are covered; execution-position claims need additional evidence.

6. **NOTE �?" Attempt snapshots are mutable through the service API.** [world-service.ts:122](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:122) returns a shallow copy, and [line 179](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:179) freezes only the outer entry. Changing a returned attempt�?Ts nested choice and capacity caused `/test/evidence` to return those altered values while the current world retained capacity 60. This requires in-process access; no HTTP mutation route was found. Deep-copy returned entries or deeply freeze stored snapshots.

7. **NOTE �?" Export receipts support exclusion, with the existing P3 probe limitation.** [export-check.json:10](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/export-check.json:10>) records a clean player scan and unsuccessful probe routes; its debug control detects both scripts, the console node and F12 opening. [export_check.py:111](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/export_check.py:111>) requires those specific routes to succeed, making the control meaningful. However, [probe.gd:14](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/probe.gd:14>) does not execute `--rw-run` or reset/goto/fixture controls. P3 note 11 remains open.

8. **NOTE �?" Service ownership, permission checks and parity are supported; existing console qualifications remain.** [world-service.ts:143](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:143) owns permission checks and denial auditing. Fixture/goto replay ordinary commands; live services refuse mutating privileged controls. Direct [parity tests:37](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts:37) and [HTTP parity tests:233](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts:233) cover stale revisions, ID conflicts and replay. Reviewed client code computes no gameplay effects. P3 notes 6 and 12 remain: [debug_console.gd:56](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/debug/debug_console.gd:56>) reads ordinary `/world` without checking test mode, and its replay-only comment omits reset�?Ts intentional `createWorld()` restoration.

9. **NOTE �?" Performance evidence supports a record-only benchmark.** [benchmark.gd:49](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/benchmark.gd:49>) samples live wall-clock intervals; mean frame time, slowest-1% reciprocal FPS and nearest-rank p99 calculations are correct. [bench-selftest.json:4](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/bench-selftest.json:4>) records warm-up, fixed duration/settings and the predefined 100ms stall threshold. Its average agrees with frame count and measured duration. Raw samples are absent, so tail statistics cannot be independently recomputed. Record-only status before L22 is explicit.

10. **NOTE �?" Schema freshness is supported; P3 note 14 remains.** [check_types.py:25](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_types.py:25>) compares complete freshly generated contents, and the receipt records rejection of an edited constant. Export checking invokes freshness validation. [gen-gdscript.ts:36](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema/gen-gdscript.ts:36) still hardcodes schema version 1.

11. **NOTE �?" The receipt�?Ts overall PASS does not cover the new blockers.** [phase4-check.txt:120](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/phase4-check.txt:120>) supports rejection of the three original P3 attacks, but lacks controls for findings 3�?"4 above. This review reran all **20 completion-checker tests in memory**, passed strict service/schema TypeScript checking, and reproduced the service failures without writing files. Godot exports, benchmarks and the full gate were not rerun. No spend, credential or publishing step was identified.

VERDICT: BLOCKED

REVIEWED-HEAD: 040789f0d32d0a9e1d8b4dc2ea0b0277697c32ed

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths = @('"'tools/check_completion.py','tools/run_harness.py','tools/forgery_controls.py','tools/test_check_completion.py'); foreach ("'$p in $paths) { Write-Output ('"'FILE '+"'$p); $n=0; Get-Content -LiteralPath $p | ForEach-Object { $n++; '"'{0,4} {1}' -f "'$n,$_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 312ms:
FILE tools/check_completion.py
   1 """Completion-record runner check. Rejects any scripted run whose record does not match its run file, or
   2 does not match what the service itself recorded.
   3 
   4 The client's own "passed" flags are NOT trusted. This checker recomputes every assertion from the
   5 states and responses in the record, and cross-checks the record against independent service evidence
   6 (GET /test/evidence: the service's accepted-command log, its permission-denial audit log, and its state).
   7 
   8 Rejects when ANY of these hold:
   9   - the record has an error, is unreadable, or is missing a required field
  10   - run_id differs, or run_file_sha256 differs from the run file on disk
  11   - actions_run, len(commands_sent), len(responses) or len(states)-1 differ from the number of actions
  12   - assertions_run differs from the number of assertions; results do not list the run file's assertions in order
  13   - any assertion, recomputed here from the recorded states/responses, fails (whatever the record claims)
  14   - checkpoints_hit is not exactly the run file's checkpoints, in order
  15   - the client exited non-zero (when the exit code is supplied)
  16   - no service evidence is supplied (unless --no-service-evidence is passed, for record-only unit checks)
  17   - with service evidence: the service's state differs from the record's final state; the service's
  18     accepted-command log differs from [setup commands] + [commands the record says were accepted];
  19     or the service's denial audit differs from the commands the record says were denied
  20   - with service evidence, against the service's attempt log (every attempt, accepted or rejected, with the
  21     state after it), taking EVERY attempt after the baseline (the service's attempt count just before the client
  22     launched): the first is not the run file's setup control; any other privileged control follows it; the number
  23     of attempts after setup is not the number of actions; for any action, the command the client says it sent, the command the service received,
  24     the actor, the response (status, code, reason, replayed) and the state after it differ; a typed action
  25     (decide, reflect, complete) was not sent as that type, with the id and revision the client's own prior state implies
  26 
  27 Usage: python tools/check_completion.py <run.json> <record.json> <service-evidence.json> --attempts-before=N [--client-exit=N]
  28        python tools/check_completion.py <run.json> <record.json> --no-service-evidence   (record-only, not for acceptance)
  29 exit 0 = accepted, 1 = rejected
  30 """
  31 import hashlib
  32 import json
  33 import sys
  34 
  35 DEFAULT_ACTOR = "local-test-identity"
  36 TYPED = ("decide", "reflect", "complete")
  37 
  38 
  39 def _norm(x):
  40     """Canonical form for field-for-field comparison: Godot writes 1 as 1.0, the service writes 1; bool stays distinct from int."""
  41     if isinstance(x, bool):
  42         return ("bool", x)
  43     if isinstance(x, float) and x.is_integer():
  44         return int(x)
  45     if isinstance(x, dict):
  46         return {k: _norm(v) for k, v in x.items()}
  47     if isinstance(x, list):
  48         return [_norm(v) for v in x]
  49     return x
  50 
  51 
  52 def _eq(a, b):
  53     return _norm(a) == _norm(b)
  54 
  55 REQUIRED = ["run_id", "run_file_sha256", "actions_run", "assertions_run", "assertions_passed", "checkpoints_hit",
  56             "results", "commands_sent", "responses", "states", "final_state"]
  57 
  58 
  59 def _dig(state, path):
  60     cur = state
  61     for part in path.split("."):
  62         if not isinstance(cur, dict) or part not in cur:
  63             return None
  64         cur = cur[part]
  65     return cur
  66 
  67 
  68 def _same(a, b):
  69     num = (int, float)
  70     if isinstance(a, num) and not isinstance(a, bool) and isinstance(b, num) and not isinstance(b, bool):
  71         return float(a) == float(b)
  72     return type(a) is type(b) and a == b
  73 
  74 
  75 def evaluate(assertion, states, responses, actions_run):
  76     """Recompute one assertion. Returns (actual, passed)."""
  77     after = int(assertion.get("after_action", actions_run))
  78     if "path" in assertion:
  79         if not 0 <= after < len(states):
  80             return None, False
  81         actual = _dig(states[after], str(assertion["path"]))
  82     elif "response" in assertion:
  83         if not 1 <= after <= len(responses):
  84             return None, False
  85         actual = responses[after - 1].get(str(assertion["response"]))
  86     else:
  87         return None, False
  88     return actual, _same(actual, assertion.get("equals"))
  89 
  90 
  91 def bind_attempts(spec, rec, ev, attempts_before):
  92     """Bind the record to the service's own attempt log, field for field. Returns a list of problems.
  93 
  94     `attempts_before` is how many attempts the service had logged just before this run's client launched (the
  95     harness reads it from the evidence route). EVERY attempt after it belongs to this run and must be accounted
  96     for: the run file's setup control first, then exactly one command attempt per action, and nothing else."""
  97     problems = []
  98     attempts = ev.get("attempts")
  99     if not isinstance(attempts, list) or not all(isinstance(a, dict) for a in attempts):
 100         return ["service evidence has no attempt log"]
 101     if [a.get("seq") for a in attempts] != list(range(1, len(attempts) + 1)):
 102         return ["service attempt log is not a contiguous sequence from 1"]
 103     if not isinstance(attempts_before, int) or isinstance(attempts_before, bool) or not 0 <= attempts_before <= len(attempts):
 104         return [f"attempt baseline {attempts_before!r} is not a count between 0 and the {len(attempts)} attempts the service logged"]
 105     window = attempts[attempts_before:]
 106     if not window:
 107         return ["service attempt log has no setup control before the run"]
 108     setup = window[0]
 109     want_stage = spec.get("setup", {}).get("goto", "briefing")
 110     if not (setup.get("control") == "goto" and setup.get("input") == want_stage and setup.get("outcome") == "accepted"):
 111         problems.append(f"the first attempt after the client launched is not the run file's setup control (an accepted goto {want_stage!r}): "
 112                         f"{setup.get('kind')!r} {setup.get('control')!r} {setup.get('input')!r} {setup.get('outcome')!r}")
 113     for a in window[1:]:
 114         if a.get("kind") == "control":
 115             problems.append(f"the service logged a privileged control after setup, which the run file does not declare: "
 116                             f"seq {a.get('seq')} {a.get('control')!r} {a.get('outcome')!r}")
 117     if not _eq(rec["states"][0], setup.get("state")):
 118         problems.append("recorded initial state differs from the service state after setup")
 119     run_attempts = window[1:]
 120     actions = spec.get("actions", [])
 121     if len(run_attempts) != len(actions):
 122         problems.append(f"service logged {len(run_attempts)} command attempts after setup; the run file has {len(actions)} actions")
 123         return problems
 124     last_state = run_attempts[-1].get("state") if run_attempts else setup.get("state")
 125     if not _eq(ev.get("state"), last_state):
 126         problems.append("service state differs from the state after its last attempt")
 127     run_id = spec.get("run_id")
 128     for i, (action, att) in enumerate(zip(actions, run_attempts)):
 129         label = f"action {i + 1}"
 130         sent = rec["commands_sent"][i]
 131         prior = rec["states"][i]
 132         if not isinstance(rec["responses"][i], dict) or not isinstance(prior, dict):
 133             problems.append(f"{label}: recorded response or state is not an object")
 134             continue
 135         # What this action must have turned into, derived from the run file and the client's own prior state.
 136         if "raw" in action:
 137             expected = action["raw"]
 138         elif action.get("type") in TYPED:
 139             expected = {"id": f"{run_id}-{i + 1}", "expectedRevision": prior.get("revision"), "type": action["type"]}
 140             if action["type"] == "decide":
 141                 expected["choice"] = str(action.get("choice", ""))
 142         else:
 143             expected = action
 144         if not _eq(sent, expected):
 145             problems.append(f"{label}: the command the record says was sent is not what the run file's action requires")
 146         if not _eq(att.get("input"), sent):
 147             problems.append(f"{label}: the service received a different command than the record says was sent")
 148         who = action.get("actor")
 149         want_actor = DEFAULT_ACTOR if who is None else (None if who == "" else who)
 150         if att.get("actor") != want_actor:
 151             problems.append(f"{label}: the service saw actor {att.get('actor')!r}, the run file requires {want_actor!r}")
 152         resp = rec["responses"][i]
 153         seen = {"status": att.get("status"), "code": att.get("code") or "", "reason": att.get("reason") or "",
 154                 "replayed": att.get("outcome") == "replayed"}
 155         if not _eq({k: resp.get(k) for k in seen}, seen):
 156             problems.append(f"{label}: recorded response {json.dumps({k: resp.get(k) for k in seen})} != service {json.dumps(seen)}")
 157         if not _eq(rec["states"][i + 1], att.get("state")):
 158             problems.append(f"{label}: recorded state after the action differs from the service's state after that attempt")
 159     return problems
 160 
 161 
 162 def check(run_path, record_path, evidence_path=None, client_exit=None, allow_no_evidence=False, attempts_before=None):
 163     problems = []
 164     with open(run_path, "rb") as f:
 165         raw = f.read()
 166     spec = json.loads(raw.decode("utf-8"))
 167     try:
 168         with open(record_path, encoding="utf-8") as f:
 169             rec = json.load(f)
 170     except (OSError, ValueError) as e:
 171         return [f"record unreadable: {e}"]
 172     if not isinstance(rec, dict):
 173         return ["record is not an object"]
 174     if "error" in rec:
 175         problems.append(f"run reported error: {rec['error']}")
 176     for k in REQUIRED:
 177         if k not in rec:
 178             problems.append(f"missing field: {k}")
 179     if problems:
 180         return problems
 181     # Recorded, but reported together with every other problem so the reasons are complete.
 182     exit_problem = [f"client exited {client_exit}"] if client_exit is not None and client_exit != 0 else []
 183 
 184     actions = spec.get("actions", [])
 185     assertions = spec.get("assertions", [])
 186     expected_cps = [c["name"] for c in spec.get("checkpoints", [])]
 187     n = len(actions)
 188 
 189     if rec["run_id"] != spec.get("run_id"):
 190         problems.append(f"run_id {rec['run_id']!r} != {spec.get('run_id')!r}")
 191     if str(rec["run_file_sha256"]).lower() != hashlib.sha256(raw).hexdigest():
 192         problems.append("run_file_sha256 does not match the run file on disk")
 193     if rec["actions_run"] != n:
 194         problems.append(f"actions_run {rec['actions_run']} != {n} in run file")
 195     if len(rec["commands_sent"]) != n or len(rec["responses"]) != n or len(rec["states"]) != n + 1:
 196         problems.append("commands_sent/responses/states lengths do not match the run file's actions")
 197     if rec["assertions_run"] != len(assertions):
 198         problems.append(f"assertions_run {rec['assertions_run']} != {len(assertions)} in run file")
 199     if list(rec["checkpoints_hit"]) != expected_cps:
 200         problems.append(f"checkpoints_hit {rec['checkpoints_hit']} != required {expected_cps}")
 201     results = rec["results"]
 202     if not isinstance(results, list) or [r.get("assertion") for r in results] != assertions:
 203         problems.append("results do not list the run file's assertions, in order")
 204     if problems:
 205         return problems + exit_problem
 206     problems.extend(exit_problem)
 207 
 208     # Raw actions must have been sent exactly as written.
 209     for i, action in enumerate(actions):
 210         if "raw" in action and rec["commands_sent"][i] != action["raw"]:
 211             problems.append(f"action {i + 1}: raw command sent differs from the run file")
 212 
 213     # Recompute every assertion; never trust the record's own pass flags.
 214     recomputed_pass = 0
 215     for i, a in enumerate(assertions):
 216         actual, ok = evaluate(a, rec["states"], rec["responses"], n)
 217         if ok:
 218             recomputed_pass += 1
 219         else:
 220             problems.append(f"assertion {i + 1} fails on recomputation: {json.dumps(a)} actual={json.dumps(actual)}")
 221         if not _same(results[i].get("actual"), actual) and not (results[i].get("actual") is None and actual is None):
 222             problems.append(f"assertion {i + 1}: record's actual {json.dumps(results[i].get('actual'))} != recomputed {json.dumps(actual)}")
 223     if rec["assertions_passed"] != recomputed_pass:
 224         problems.append(f"assertions_passed {rec['assertions_passed']} != recomputed {recomputed_pass}")
 225     if rec["states"][-1] != rec["final_state"]:
 226         problems.append("final_state differs from the last recorded state")
 227 
 228     if not evidence_path and not allow_no_evidence:
 229         problems.append("no service evidence supplied: a record is only accepted against the service's own attempt log")
 230     if evidence_path:
 231         try:
 232             with open(evidence_path, encoding="utf-8") as f:
 233                 ev = json.load(f)
 234         except (OSError, ValueError) as e:
 235             return problems + [f"service evidence unreadable: {e}"]
 236         if ev.get("state") != rec["final_state"]:
 237             problems.append("service state differs from the record's final state")
 238         accepted = [c for c, r in zip(rec["commands_sent"], rec["responses"]) if r.get("status") == 200 and not r.get("replayed")]
 239         denied_ids = [c.get("id") if isinstance(c, dict) else None
 240                       for c, r in zip(rec["commands_sent"], rec["responses"]) if r.get("code") == "permission-denied"]
 241         events = ev.get("events", [])
 242         setup = [e for e in events if isinstance(e, dict) and str(e.get("id", "")).startswith("goto-")]
 243         if events != setup + accepted:
 244             problems.append("service accepted-command log differs from setup + commands the record says were accepted")
 245         # Each recorded state must carry exactly the history the service logged up to that point.
 246         count = len(setup)
 247         for i, state in enumerate(rec["states"]):
 248             if i > 0:
 249                 r = rec["responses"][i - 1]
 250                 if r.get("status") == 200 and not r.get("replayed"):
 251                     count += 1
 252             if not isinstance(state, dict) or state.get("history") != events[:count]:
 253                 problems.append(f"recorded state {i} history does not match the service log at that point")
 254                 break
 255         # The audit log is append-only across runs, so this run's denials must be its most recent entries.
 256         audit_ids = [a.get("commandId") for a in ev.get("audit", [])]
 257         if len(denied_ids) > len(audit_ids):
 258             problems.append("record claims more permission denials than the service audited")
 259         elif denied_ids and audit_ids[-len(denied_ids):] != denied_ids:
 260             problems.append("service denial audit does not match the commands the record says were denied")
 261         if attempts_before is None:
 262             problems.append("no attempt baseline supplied: the checker cannot tell which service attempts belong to this run")
 263         else:
 264             problems.extend(bind_attempts(spec, rec, ev, attempts_before))
 265     return problems
 266 
 267 
 268 def main(argv):
 269     flags = [a for a in argv[1:] if a.startswith("--")]
 270     args = [a for a in argv[1:] if not a.startswith("--")]
 271     client_exit = None
 272     attempts_before = None
 273     for a in flags:
 274         if a.startswith("--client-exit="):
 275             client_exit = int(a.split("=", 1)[1])
 276         if a.startswith("--attempts-before="):
 277             attempts_before = int(a.split("=", 1)[1])
 278     no_evidence = "--no-service-evidence" in flags
 279     if len(args) not in (2, 3) or (len(args) == 3 and no_evidence):
 280         print(__doc__)
 281         return 2
 282     problems = check(args[0], args[1], args[2] if len(args) == 3 else None, client_exit, allow_no_evidence=no_evidence,
 283                      attempts_before=attempts_before)
 284     if problems:
 285         print("REJECTED")
 286         for p in problems:
 287             print(" -", p)
 288         return 1
 289     print("ACCEPTED")
 290     return 0
 291 
 292 
 293 if __name__ == "__main__":
 294     sys.exit(main(sys.argv))
FILE tools/run_harness.py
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
  21 GODOT = shutil.which("godot_console") or "godot_console"
  22 sys.path.insert(0, os.path.join(ROOT, "tools"))
  23 import check_completion  # noqa: E402
  24 
  25 
  26 def start_service(service_dir, mode, port):
  27     web = os.path.join(service_dir, "apps", "web")
  28     tsx = os.path.join(web, "node_modules", ".bin", "tsx.cmd")
  29     proc = subprocess.Popen([tsx, "src/lib/restoration-world/service/serve.ts", "--mode", mode, "--port", str(port)],
  30                             cwd=web, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True, shell=False)
  31     url = f"http://127.0.0.1:{port}"
  32     for _ in range(100):
  33         try:
  34             with urllib.request.urlopen(url + "/health", timeout=1) as r:
  35                 health = json.load(r)
  36                 if health.get("mode") == mode:
  37                     return proc, url
  38         except OSError:
  39             time.sleep(0.3)
  40     proc.kill()
  41     raise SystemExit(f"{mode} service did not start")
  42 
  43 
  44 def stop(proc):
  45     subprocess.run(["taskkill", "/PID", str(proc.pid), "/T", "/F"], capture_output=True)
  46 
  47 
  48 def fetch_evidence(url):
  49     with urllib.request.urlopen(url + "/test/evidence", timeout=5) as resp:
  50         return resp.read()
  51 
  52 
  53 def run_client(run_file, record, service_url):
  54     args = [GODOT, "--headless", "--path", CLIENT, "--", f"--rw-run={run_file}", f"--rw-record={record}",
  55             f"--rw-test-service={service_url}"]
  56     return subprocess.run(args, capture_output=True, text=True, timeout=180)
  57 
  58 
  59 def git_head(path):
  60     r = subprocess.run(["git", "-C", path, "rev-parse", "HEAD"], capture_output=True, text=True)
  61     return r.stdout.strip()
  62 
  63 
  64 def main():
  65     ap = argparse.ArgumentParser()
  66     ap.add_argument("--service-dir", default=r"D:\ug-wt-rw-service")
  67     ap.add_argument("--out", default=os.path.join(ROOT, "receipts", "phase4"))
  68     ap.add_argument("runs", nargs="+")
  69     a = ap.parse_args()
  70     a.out = os.path.abspath(a.out)  # Godot resolves relative paths differently; always pass absolute ones.
  71     os.makedirs(a.out, exist_ok=True)
  72     summary = {"client_commit": git_head(ROOT), "service_commit": git_head(a.service_dir), "runs": {}}
  73     ok_all = True
  74 
  75     proc, url = start_service(a.service_dir, "test", 8788)
  76     try:
  77         for run_file in a.runs:
  78             run_file = os.path.abspath(run_file)
  79             name = os.path.splitext(os.path.basename(run_file))[0]
  80             record = os.path.join(a.out, f"{name}.record.json")
  81             if os.path.exists(record):
  82                 os.remove(record)
  83             # The service is shared across runs, so note how many attempts it has logged BEFORE this client launches:
  84             # every attempt after that point belongs to this run and must be accounted for by the checker.
  85             attempts_before = len(json.loads(fetch_evidence(url))["attempts"])
  86             # Fresh service state per run comes from the run's own setup (goto), via ordinary commands.
  87             r = run_client(run_file, record, url)
  88             # Independent evidence, fetched by the harness (not the client) straight from the service.
  89             evidence = os.path.join(a.out, f"{name}.service-evidence.json")
  90             with open(evidence, "wb") as f:
  91                 f.write(fetch_evidence(url))
  92             problems = (check_completion.check(run_file, record, evidence, r.returncode, attempts_before=attempts_before)
  93                         if os.path.exists(record) else ["no record written"])
  94             accepted = not problems
  95             ok_all &= accepted
  96             summary["runs"][name] = {"client_exit": r.returncode, "accepted": accepted, "attempts_before": attempts_before,
  97                                      "problems": problems}
  98             print(("ACCEPTED " if accepted else "REJECTED ") + name, problems or "")
  99     finally:
 100         stop(proc)
 101 
 102     # Control: a live service must be refused by the debug client (exit 2, error recorded).
 103     proc, url = start_service(a.service_dir, "live", 8789)
 104     try:
 105         record = os.path.join(a.out, "control-live-service.record.json")
 106         r = run_client(os.path.abspath(a.runs[0]), record, url)
 107         rec = json.load(open(record, encoding="utf-8")) if os.path.exists(record) else {}
 108         refused = r.returncode == 2 and "not the isolated test service" in str(rec.get("error", ""))
 109         ok_all &= refused
 110         summary["control_live_service_refused"] = refused
 111         print(("PASS " if refused else "FAIL ") + "control: debug client refuses to run against a live service")
 112     finally:
 113         stop(proc)
 114 
 115     summary["verdict"] = "PASS" if ok_all else "FAIL"
 116     with open(os.path.join(a.out, "run-harness.json"), "w", encoding="utf-8") as f:
 117         json.dump(summary, f, indent=2)
 118     print("RUN HARNESS:", summary["verdict"])
 119     return 0 if ok_all else 1
 120 
 121 
 122 if __name__ == "__main__":
 123     sys.exit(main())
FILE tools/forgery_controls.py
   1 """Forgery controls for the completion checker: the three attacks review P3 (findings 8-10) used to get a false
   2 record accepted, replayed against the REAL records and service evidence a harness run just produced.
   3 
   4   - the untouched smoke and negative runs are accepted (so a rejection below is caused by the forgery alone)
   5   - F8: the run file's declared choice is changed and the record's file hash updated; the record still shows the original choice
   6   - F9: an intermediate state is fabricated (capacity -500, completedScenarios 999)
   7   - F10: a rejected attempt (the negative run's invalid-stage) is removed from the service's evidence
   8   - F11-F13 (review P4 finding 2): attempts the record never mentions are hidden in the service's log (a rejected
   9     command and a second goto after setup; a rejected privileged control after setup; an attempt before setup)
  10 
  11 Each forgery must be REJECTED, and for the reason that forgery should trigger.
  12 Usage: python tools/forgery_controls.py <dir with p4-smoke / p4-negative records and service evidence>
  13 exit 0 = every control behaved, 1 = a forgery was accepted (or an original was rejected)
  14 """
  15 import copy
  16 import hashlib
  17 import json
  18 import os
  19 import sys
  20 import tempfile
  21 
  22 ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
  23 sys.path.insert(0, os.path.join(ROOT, "tools"))
  24 import check_completion as cc  # noqa: E402
  25 
  26 RUNS = os.path.join(ROOT, "client", "harness", "runs")
  27 
  28 
  29 def load(path):
  30     with open(path, encoding="utf-8") as f:
  31         return json.load(f)
  32 
  33 
  34 def main(argv):
  35     if len(argv) != 2:
  36         print(__doc__)
  37         return 2
  38     out = os.path.abspath(argv[1])
  39     smoke_run = os.path.join(RUNS, "p4-smoke.json")
  40     neg_run = os.path.join(RUNS, "p4-negative.json")
  41     smoke_rec = load(os.path.join(out, "p4-smoke.record.json"))
  42     smoke_ev = load(os.path.join(out, "p4-smoke.service-evidence.json"))
  43     neg_rec = load(os.path.join(out, "p4-negative.record.json"))
  44     neg_ev = load(os.path.join(out, "p4-negative.service-evidence.json"))
  45     # The service is shared across runs: each run's checker call needs the attempt count the harness noted before its launch.
  46     base = {name: run["attempts_before"] for name, run in load(os.path.join(out, "run-harness.json"))["runs"].items()}
  47     tmp = tempfile.mkdtemp(prefix="rw-forge-")
  48     ok = True
  49 
  50     def write(name, obj, raw=None):
  51         p = os.path.join(tmp, name)
  52         with open(p, "wb" if raw is not None else "w", **({} if raw is not None else {"encoding": "utf-8"})) as f:
  53             f.write(raw) if raw is not None else json.dump(obj, f)
  54         return p
  55 
  56     def expect(label, problems, reason):
  57         nonlocal ok
  58         hit = reason is not None and any(reason in p for p in problems)
  59         good = (not problems) if reason is None else hit
  60         ok &= good
  61         print(("PASS " if good else "FAIL ") + label + ("" if good else f"  got {problems}"))
  62 
  63     def chk(run, rec, ev, name):
  64         return cc.check(run, rec, ev, attempts_before=base[name])
  65 
  66     # Originals are accepted.
  67     expect("original smoke record accepted", chk(smoke_run, write("a.json", smoke_rec), write("ae.json", smoke_ev), "p4-smoke"), None)
  68     expect("original negative record accepted", chk(neg_run, write("b.json", neg_rec), write("be.json", neg_ev), "p4-negative"), None)
  69 
  70     # F8: declared choice changed in the run file, record's hash updated, original commands and service evidence untouched.
  71     spec = load(smoke_run)
  72     spec["actions"][0]["choice"] = "rush-response"
  73     raw = json.dumps(spec).encode("utf-8")
  74     rec8 = copy.deepcopy(smoke_rec)
  75     rec8["run_file_sha256"] = hashlib.sha256(raw).hexdigest()
  76     expect("F8 declared action changed, record rebound to the new file: rejected",
  77            chk(write("f8.run.json", None, raw), write("f8.rec.json", rec8), write("f8.ev.json", smoke_ev), "p4-smoke"),
  78            "not what the run file's action requires")
  79 
  80     # F9: fabricated intermediate state.
  81     rec9 = copy.deepcopy(smoke_rec)
  82     rec9["states"][1]["warehouse"]["availableCapacity"] = -500
  83     rec9["states"][1]["completedScenarios"] = 999
  84     expect("F9 fabricated intermediate state: rejected",
  85            chk(smoke_run, write("f9.rec.json", rec9), write("f9.ev.json", smoke_ev), "p4-smoke"), "state after the action")
  86 
  87     # F10: a rejected attempt removed from the service's own log (the invalid-stage command, action 4).
  88     ev10 = copy.deepcopy(neg_ev)
  89     dropped = [a for a in ev10["attempts"] if isinstance(a.get("input"), dict) and a["input"].get("id") == "neg-stage"]
  90     assert len(dropped) == 1, "control needs the negative run's invalid-stage attempt in the evidence"
  91     ev10["attempts"] = [a for a in ev10["attempts"] if a is not dropped[0]]
  92     for i, a in enumerate(ev10["attempts"]):
  93         a["seq"] = i + 1
  94     expect("F10 rejected attempt missing from service evidence: rejected",
  95            chk(neg_run, write("f10.rec.json", neg_rec), write("f10.ev.json", ev10), "p4-negative"), "command attempts after setup")
  96 
  97     # Review P4 finding 2: attempts the record never mentions, hidden among the service's own. The real sequence the
  98     # reviewer used: setup goto, a rejected hidden reflect, a second goto, then the run's own actions. The record and
  99     # every action's evidence are untouched, so only accounting for EVERY attempt after the launch baseline catches it.
 100     def with_extra(ev, name, extras):
 101         forged = copy.deepcopy(ev)
 102         at = base[name]
 103         forged["attempts"][at + 1:at + 1] = copy.deepcopy(extras)
 104         for i, a in enumerate(forged["attempts"]):
 105             a["seq"] = i + 1
 106         return forged
 107 
 108     setup_state = smoke_ev["attempts"][base["p4-smoke"]]["state"]
 109     hidden_reflect = {"seq": 0, "kind": "command", "actor": "local-test-identity", "control": None, "outcome": "rejected",
 110                       "input": {"id": "hidden", "expectedRevision": 0, "type": "reflect"}, "code": "stage-conflict", "reason": None,
 111                       "status": 409, "state": setup_state}
 112     second_goto = {"seq": 0, "kind": "control", "actor": None, "input": "briefing", "control": "goto", "outcome": "accepted",
 113                    "code": None, "reason": None, "status": 200, "state": setup_state}
 114     transport_reject = {"seq": 0, "kind": "control", "actor": None, "input": None, "control": "reset", "outcome": "rejected",
 115                         "code": "invalid-command", "reason": None, "status": 400, "state": setup_state}
 116     expect("F11 goto, hidden rejected reflect, second goto, then the run's actions: rejected",
 117            chk(smoke_run, write("f11.rec.json", smoke_rec), write("f11.ev.json", with_extra(smoke_ev, "p4-smoke", [hidden_reflect, second_goto])), "p4-smoke"),
 118            "privileged control after setup")
 119     expect("F12 a rejected privileged control (malformed /test/reset) logged after setup: rejected",
 120            chk(smoke_run, write("f12.rec.json", smoke_rec), write("f12.ev.json", with_extra(smoke_ev, "p4-smoke", [transport_reject])), "p4-smoke"),
 121            "privileged control after setup")
 122     ev13 = copy.deepcopy(smoke_ev)
 123     ev13["attempts"].insert(base["p4-smoke"], copy.deepcopy(hidden_reflect))
 124     for i, a in enumerate(ev13["attempts"]):
 125         a["seq"] = i + 1
 126     expect("F13 an attempt between the client launch and its setup: rejected",
 127            chk(smoke_run, write("f13.rec.json", smoke_rec), write("f13.ev.json", ev13), "p4-smoke"),
 128            "first attempt after the client launched")
 129 
 130     print("FORGERY CONTROLS:", "PASS" if ok else "FAIL")
 131     return 0 if ok else 1
 132 
 133 
 134 if __name__ == "__main__":
 135     sys.exit(main(sys.argv))
FILE tools/test_check_completion.py
   1 """Tests for tools/check_completion.py. A consistent record is accepted; every kind of inconsistency
   2 the checker can detect is rejected, including the review-P1 case (pass flags flipped on a failed run)."""
   3 import copy
   4 import hashlib
   5 import json
   6 import os
   7 import sys
   8 import tempfile
   9 import unittest
  10 
  11 sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
  12 import check_completion as cc  # noqa: E402
  13 
  14 SPEC = {
  15     "run_id": "t1",
  16     "actions": [{"type": "decide", "choice": "seek-support"}, {"raw": {"id": "x", "expectedRevision": 0, "type": "reflect"}, "actor": "intruder"}],
  17     "assertions": [{"after_action": 1, "path": "stage", "equals": "consequence"},
  18                    {"after_action": 2, "response": "code", "equals": "permission-denied"},
  19                    {"after_action": 2, "path": "revision", "equals": 1}],
  20     "checkpoints": [{"name": "start", "after_action": 0}, {"name": "end", "after_action": 2}],
  21 }
  22 DECIDE = {"id": "t1-1", "expectedRevision": 0, "type": "decide", "choice": "seek-support"}
  23 RAW = {"id": "x", "expectedRevision": 0, "type": "reflect"}
  24 S0 = {"stage": "briefing", "revision": 0, "history": []}
  25 S1 = {"stage": "consequence", "revision": 1, "history": [DECIDE]}
  26 
  27 
  28 class CheckCompletionTests(unittest.TestCase):
  29     def setUp(self):
  30         self.dir = tempfile.mkdtemp()
  31         self.run = os.path.join(self.dir, "run.json")
  32         raw = json.dumps(SPEC).encode("utf-8")
  33         with open(self.run, "wb") as f:
  34             f.write(raw)
  35         self.good = {
  36             "run_id": "t1", "run_file_sha256": hashlib.sha256(raw).hexdigest(), "actions_run": 2,
  37             "assertions_run": 3, "assertions_passed": 3, "checkpoints_hit": ["start", "end"],
  38             "results": [{"assertion": SPEC["assertions"][0], "actual": "consequence", "passed": True},
  39                         {"assertion": SPEC["assertions"][1], "actual": "permission-denied", "passed": True},
  40                         {"assertion": SPEC["assertions"][2], "actual": 1, "passed": True}],
  41             "commands_sent": [DECIDE, RAW],
  42             "responses": [{"status": 200, "code": "", "reason": "", "replayed": False},
  43                           {"status": 403, "code": "permission-denied", "reason": "unknown-actor", "replayed": False}],
  44             "states": [S0, S1, S1], "final_state": S1,
  45         }
  46         self.evidence = {"events": [DECIDE], "audit": [{"seq": 1, "actor": "intruder", "commandId": "x", "reason": "unknown-actor"}], "state": S1,
  47                          "attempts": [
  48                              {"seq": 1, "kind": "control", "actor": None, "input": "briefing", "control": "goto", "outcome": "accepted",
  49                               "code": None, "reason": None, "status": 200, "state": S0},
  50                              {"seq": 2, "kind": "command", "actor": "local-test-identity", "input": DECIDE, "control": None, "outcome": "accepted",
  51                               "code": None, "reason": None, "status": 200, "state": S1},
  52                              {"seq": 3, "kind": "command", "actor": "intruder", "input": RAW, "control": None, "outcome": "rejected",
  53                               "code": "permission-denied", "reason": "unknown-actor", "status": 403, "state": S1}]}
  54 
  55     def write(self, obj, name="rec.json"):
  56         p = os.path.join(self.dir, name)
  57         with open(p, "w", encoding="utf-8") as f:
  58             json.dump(obj, f)
  59         return p
  60 
  61     def problems(self, mutate=None, ev_mutate=None, exit_code=0, before=0):
  62         rec, ev = copy.deepcopy(self.good), copy.deepcopy(self.evidence)
  63         if mutate:
  64             mutate(rec)
  65         if ev_mutate:
  66             ev_mutate(ev)
  67         return cc.check(self.run, self.write(rec), self.write(ev, "ev.json"), exit_code, attempts_before=before)
  68 
  69     def test_consistent_record_accepted(self):
  70         self.assertEqual(self.problems(), [])
  71 
  72     def test_review_p1_case_flipped_pass_flags_rejected(self):
  73         def flip(r):  # a failed run whose flags say passed to "passed"
  74             r["states"][1] = dict(S1, stage="briefing")
  75             r["results"][0].update(actual="briefing", passed=True)
  76         self.assertTrue(self.problems(flip))
  77 
  78     def test_stripped_details_rejected(self):
  79         for key in ("results", "commands_sent", "responses", "states", "final_state"):
  80             self.assertTrue(self.problems(lambda r, k=key: r.pop(k)), key)
  81         self.assertTrue(self.problems(lambda r: r.update(results=[{"passed": True}] * 3)))
  82 
  83     def test_counts_and_checkpoints(self):
  84         self.assertTrue(self.problems(lambda r: r.update(actions_run=1)))
  85         self.assertTrue(self.problems(lambda r: r.update(assertions_passed=2)))
  86         self.assertTrue(self.problems(lambda r: r.update(checkpoints_hit=["end", "start"])))
  87         self.assertTrue(self.problems(lambda r: r.update(checkpoints_hit=["start"])))
  88         self.assertTrue(self.problems(lambda r: r["states"].pop()))
  89 
  90     def test_record_for_a_different_or_edited_file(self):
  91         self.assertTrue(self.problems(lambda r: r.update(run_file_sha256="0" * 64)))
  92         self.assertTrue(self.problems(lambda r: r.update(run_id="other")))
  93 
  94     def test_raw_command_must_be_sent_exactly(self):
  95         self.assertTrue(self.problems(lambda r: r["commands_sent"].__setitem__(1, dict(RAW, expectedRevision=1))))
  96 
  97     def test_client_exit_and_error(self):
  98         self.assertTrue(self.problems(exit_code=1))
  99         self.assertTrue(self.problems(lambda r: r.update(error="boom")))
 100 
 101     def test_record_must_match_service_evidence(self):
 102         self.assertTrue(self.problems(ev_mutate=lambda e: e.update(state=S0)))
 103         self.assertTrue(self.problems(ev_mutate=lambda e: e.update(events=[])))
 104         self.assertTrue(self.problems(ev_mutate=lambda e: e.update(audit=[])))
 105         self.assertTrue(self.problems(ev_mutate=lambda e: e["audit"][0].update(commandId="other")))
 106         self.assertTrue(self.problems(lambda r: r["states"].__setitem__(1, dict(S1, history=[]))))
 107 
 108     # ---- binding to the service's attempt log (review P3 findings 8-10) ----
 109 
 110     def rejected_for(self, text, mutate=None, ev_mutate=None, before=0):
 111         found = self.problems(mutate, ev_mutate, before=before)
 112         self.assertTrue(any(text in p for p in found), f"expected a problem containing {text!r}, got {found}")
 113 
 114     def test_numbers_written_as_floats_are_the_same_numbers(self):
 115         def floats(r):
 116             r["states"][1] = dict(S1, revision=1.0)
 117             r["states"][2] = dict(S1, revision=1.0)
 118             r["final_state"] = dict(S1, revision=1.0)
 119             r["commands_sent"][0] = dict(DECIDE, expectedRevision=0.0)
 120         self.assertEqual(self.problems(floats, lambda e: e.update(state=dict(S1, revision=1.0))), [])
 121 
 122     def test_no_service_evidence_is_not_accepted_unless_explicitly_record_only(self):
 123         self.assertTrue(any("no service evidence" in p for p in cc.check(self.run, self.write(self.good))))
 124         self.assertEqual(cc.check(self.run, self.write(self.good), allow_no_evidence=True), [])
 125 
 126     def test_attempt_log_missing_or_not_contiguous(self):
 127         self.rejected_for("no attempt log", ev_mutate=lambda e: e.pop("attempts"))
 128         self.rejected_for("contiguous", ev_mutate=lambda e: e["attempts"][2].update(seq=9))
 129 
 130     def test_rejected_attempt_missing_from_the_service_log(self):
 131         # The client says it sent two commands; the service logged only one after setup.
 132         self.rejected_for("1 command attempts after setup", ev_mutate=lambda e: e["attempts"].pop())
 133 
 134     def test_extra_attempt_the_record_does_not_mention(self):
 135         extra = {"seq": 4, "kind": "command", "actor": "local-test-identity", "input": {"id": "z"}, "control": None, "outcome": "rejected",
 136                  "code": "invalid-command", "reason": None, "status": 400, "state": S1}
 137         self.rejected_for("3 command attempts after setup", ev_mutate=lambda e: e["attempts"].append(extra))
 138 
 139     def test_typed_action_must_be_the_typed_command_the_run_file_asks_for(self):
 140         def forge(choice=None, cid=None, rev=None, kind=None):
 141             command = dict(DECIDE)
 142             if choice: command["choice"] = choice
 143             if cid: command["id"] = cid
 144             if rev is not None: command["expectedRevision"] = rev
 145             if kind: command["type"] = kind
 146             def rec(r): r["commands_sent"][0] = command
 147             def ev(e): e["attempts"][1]["input"] = command  # service saw the same forged command: only the run file can catch it
 148             return rec, ev
 149         for kwargs in ({"choice": "rush-response"}, {"cid": "t1-9"}, {"rev": 4}, {"kind": "reflect"}):
 150             rec, ev = forge(**kwargs)
 151             self.rejected_for("not what the run file's action requires", rec, ev)
 152 
 153     def test_service_must_have_received_what_the_record_says_was_sent(self):
 154         self.rejected_for("received a different command", ev_mutate=lambda e: e["attempts"][1].update(input=dict(DECIDE, choice="rush-response")))
 155 
 156     def test_actor_must_match_the_run_file(self):
 157         self.rejected_for("saw actor", ev_mutate=lambda e: e["attempts"][1].update(actor="intruder"))
 158         self.rejected_for("saw actor", ev_mutate=lambda e: e["attempts"][2].update(actor=None))
 159 
 160     def test_response_must_match_the_service(self):
 161         self.rejected_for("recorded response", lambda r: r["responses"][1].update(status=409))
 162         self.rejected_for("recorded response", lambda r: r["responses"][1].update(reason="missing-role"))
 163         self.rejected_for("recorded response", lambda r: r["responses"][0].update(replayed=True))
 164 
 165     def test_every_intermediate_state_must_match_the_service(self):
 166         # Not in the history, so only the attempt binding can catch it.
 167         self.rejected_for("state after the action", lambda r: r["states"].__setitem__(1, dict(S1, warehouse={"availableCapacity": 99})))
 168         self.rejected_for("initial state", lambda r: r["states"].__setitem__(0, dict(S0, warehouse={"availableCapacity": 99})))
 169         self.rejected_for("state after its last attempt", ev_mutate=lambda e: e.update(state=dict(S1, revision=7)))
 170 
 171     def test_setup_must_be_the_run_files_setup(self):
 172         self.rejected_for("setup control", ev_mutate=lambda e: e["attempts"][0].update(input="complete"))
 173         self.rejected_for("setup control", ev_mutate=lambda e: e["attempts"][0].update(outcome="rejected"))
 174         self.rejected_for("setup control", ev_mutate=lambda e: e["attempts"][0].update(control="reset"))
 175 
 176     # ---- every attempt after the launch baseline is accounted for (review P4 finding 2) ----
 177 
 178     @staticmethod
 179     def renumber(attempts):
 180         for i, a in enumerate(attempts):
 181             a["seq"] = i + 1
 182 
 183     def hidden_reflect(self):
 184         return {"seq": 0, "kind": "command", "actor": "local-test-identity", "input": {"id": "hidden", "expectedRevision": 0, "type": "reflect"},
 185                 "control": None, "outcome": "rejected", "code": "stage-conflict", "reason": None, "status": 409, "state": S0}
 186 
 187     def goto(self, outcome="accepted"):
 188         return {"seq": 0, "kind": "control", "actor": None, "input": "briefing", "control": "goto", "outcome": outcome,
 189                 "code": None, "reason": None, "status": 200, "state": S0}
 190 
 191     def test_the_review_p4_sequence_goto_hidden_reflect_goto_actions_is_rejected(self):
 192         def forge(e):
 193             a = e["attempts"]
 194             e["attempts"] = [a[0], self.hidden_reflect(), self.goto(), a[1], a[2]]
 195             self.renumber(e["attempts"])
 196         found = self.problems(ev_mutate=forge)
 197         self.assertTrue(any("privileged control after setup" in p for p in found), found)
 198         self.assertTrue(any("4 command attempts after setup" in p for p in found), found)
 199 
 200     def test_a_stray_attempt_between_launch_and_setup_is_rejected(self):
 201         def forge(e):
 202             e["attempts"] = [self.hidden_reflect()] + e["attempts"]
 203             self.renumber(e["attempts"])
 204         self.rejected_for("first attempt after the client launched", ev_mutate=forge)
 205 
 206     def test_a_logged_transport_reject_of_a_control_after_setup_is_rejected(self):
 207         def forge(e):
 208             reject = dict(self.goto("rejected"), input=None, status=400, code="invalid-command")
 209             e["attempts"].insert(1, reject)
 210             self.renumber(e["attempts"])
 211         self.rejected_for("privileged control after setup", ev_mutate=forge)
 212 
 213     def test_attempts_from_earlier_runs_before_the_baseline_are_not_this_runs(self):
 214         def prepend(e):
 215             e["attempts"] = [self.goto(), self.hidden_reflect(), self.goto()] + e["attempts"]
 216             self.renumber(e["attempts"])
 217         self.assertEqual(self.problems(ev_mutate=prepend, before=3), [])
 218         self.rejected_for("privileged control after setup", ev_mutate=prepend, before=2)
 219 
 220     def test_a_baseline_is_required_and_must_fit_the_log(self):
 221         rec, ev = self.write(self.good), self.write(self.evidence, "ev.json")
 222         self.assertTrue(any("no attempt baseline" in p for p in cc.check(self.run, rec, ev)))
 223         self.rejected_for("attempt baseline", before=9)
 224         self.rejected_for("attempt baseline", before=-1)
 225         self.rejected_for("no setup control", before=3)
 226 
 227     def test_unreadable_inputs(self):
 228         p = os.path.join(self.dir, "bad.json")
 229         with open(p, "w") as f:
 230             f.write("{not json")
 231         self.assertTrue(cc.check(self.run, p))
 232         self.assertTrue(cc.check(self.run, self.write(self.good), p))
 233 
 234 
 235 if __name__ == "__main__":
 236     unittest.main()

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths = @('"'tools/run_harness.py','tools/forgery_controls.py','tools/phase4_check.py','client/debug/run_executor.gd','client/harness/runs/p4-smoke.json','client/harness/runs/p4-negative.json'); foreach ("'$p in $paths) { Write-Output ('"'FILE '+"'$p); $n=0; Get-Content -LiteralPath $p | ForEach-Object { $n++; '"'{0,4} {1}' -f "'$n,$_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 345ms:
FILE tools/run_harness.py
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
  21 GODOT = shutil.which("godot_console") or "godot_console"
  22 sys.path.insert(0, os.path.join(ROOT, "tools"))
  23 import check_completion  # noqa: E402
  24 
  25 
  26 def start_service(service_dir, mode, port):
  27     web = os.path.join(service_dir, "apps", "web")
  28     tsx = os.path.join(web, "node_modules", ".bin", "tsx.cmd")
  29     proc = subprocess.Popen([tsx, "src/lib/restoration-world/service/serve.ts", "--mode", mode, "--port", str(port)],
  30                             cwd=web, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True, shell=False)
  31     url = f"http://127.0.0.1:{port}"
  32     for _ in range(100):
  33         try:
  34             with urllib.request.urlopen(url + "/health", timeout=1) as r:
  35                 health = json.load(r)
  36                 if health.get("mode") == mode:
  37                     return proc, url
  38         except OSError:
  39             time.sleep(0.3)
  40     proc.kill()
  41     raise SystemExit(f"{mode} service did not start")
  42 
  43 
  44 def stop(proc):
  45     subprocess.run(["taskkill", "/PID", str(proc.pid), "/T", "/F"], capture_output=True)
  46 
  47 
  48 def fetch_evidence(url):
  49     with urllib.request.urlopen(url + "/test/evidence", timeout=5) as resp:
  50         return resp.read()
  51 
  52 
  53 def run_client(run_file, record, service_url):
  54     args = [GODOT, "--headless", "--path", CLIENT, "--", f"--rw-run={run_file}", f"--rw-record={record}",
  55             f"--rw-test-service={service_url}"]
  56     return subprocess.run(args, capture_output=True, text=True, timeout=180)
  57 
  58 
  59 def git_head(path):
  60     r = subprocess.run(["git", "-C", path, "rev-parse", "HEAD"], capture_output=True, text=True)
  61     return r.stdout.strip()
  62 
  63 
  64 def main():
  65     ap = argparse.ArgumentParser()
  66     ap.add_argument("--service-dir", default=r"D:\ug-wt-rw-service")
  67     ap.add_argument("--out", default=os.path.join(ROOT, "receipts", "phase4"))
  68     ap.add_argument("runs", nargs="+")
  69     a = ap.parse_args()
  70     a.out = os.path.abspath(a.out)  # Godot resolves relative paths differently; always pass absolute ones.
  71     os.makedirs(a.out, exist_ok=True)
  72     summary = {"client_commit": git_head(ROOT), "service_commit": git_head(a.service_dir), "runs": {}}
  73     ok_all = True
  74 
  75     proc, url = start_service(a.service_dir, "test", 8788)
  76     try:
  77         for run_file in a.runs:
  78             run_file = os.path.abspath(run_file)
  79             name = os.path.splitext(os.path.basename(run_file))[0]
  80             record = os.path.join(a.out, f"{name}.record.json")
  81             if os.path.exists(record):
  82                 os.remove(record)
  83             # The service is shared across runs, so note how many attempts it has logged BEFORE this client launches:
  84             # every attempt after that point belongs to this run and must be accounted for by the checker.
  85             attempts_before = len(json.loads(fetch_evidence(url))["attempts"])
  86             # Fresh service state per run comes from the run's own setup (goto), via ordinary commands.
  87             r = run_client(run_file, record, url)
  88             # Independent evidence, fetched by the harness (not the client) straight from the service.
  89             evidence = os.path.join(a.out, f"{name}.service-evidence.json")
  90             with open(evidence, "wb") as f:
  91                 f.write(fetch_evidence(url))
  92             problems = (check_completion.check(run_file, record, evidence, r.returncode, attempts_before=attempts_before)
  93                         if os.path.exists(record) else ["no record written"])
  94             accepted = not problems
  95             ok_all &= accepted
  96             summary["runs"][name] = {"client_exit": r.returncode, "accepted": accepted, "attempts_before": attempts_before,
  97                                      "problems": problems}
  98             print(("ACCEPTED " if accepted else "REJECTED ") + name, problems or "")
  99     finally:
 100         stop(proc)
 101 
 102     # Control: a live service must be refused by the debug client (exit 2, error recorded).
 103     proc, url = start_service(a.service_dir, "live", 8789)
 104     try:
 105         record = os.path.join(a.out, "control-live-service.record.json")
 106         r = run_client(os.path.abspath(a.runs[0]), record, url)
 107         rec = json.load(open(record, encoding="utf-8")) if os.path.exists(record) else {}
 108         refused = r.returncode == 2 and "not the isolated test service" in str(rec.get("error", ""))
 109         ok_all &= refused
 110         summary["control_live_service_refused"] = refused
 111         print(("PASS " if refused else "FAIL ") + "control: debug client refuses to run against a live service")
 112     finally:
 113         stop(proc)
 114 
 115     summary["verdict"] = "PASS" if ok_all else "FAIL"
 116     with open(os.path.join(a.out, "run-harness.json"), "w", encoding="utf-8") as f:
 117         json.dump(summary, f, indent=2)
 118     print("RUN HARNESS:", summary["verdict"])
 119     return 0 if ok_all else 1
 120 
 121 
 122 if __name__ == "__main__":
 123     sys.exit(main())
FILE tools/forgery_controls.py
   1 """Forgery controls for the completion checker: the three attacks review P3 (findings 8-10) used to get a false
   2 record accepted, replayed against the REAL records and service evidence a harness run just produced.
   3 
   4   - the untouched smoke and negative runs are accepted (so a rejection below is caused by the forgery alone)
   5   - F8: the run file's declared choice is changed and the record's file hash updated; the record still shows the original choice
   6   - F9: an intermediate state is fabricated (capacity -500, completedScenarios 999)
   7   - F10: a rejected attempt (the negative run's invalid-stage) is removed from the service's evidence
   8   - F11-F13 (review P4 finding 2): attempts the record never mentions are hidden in the service's log (a rejected
   9     command and a second goto after setup; a rejected privileged control after setup; an attempt before setup)
  10 
  11 Each forgery must be REJECTED, and for the reason that forgery should trigger.
  12 Usage: python tools/forgery_controls.py <dir with p4-smoke / p4-negative records and service evidence>
  13 exit 0 = every control behaved, 1 = a forgery was accepted (or an original was rejected)
  14 """
  15 import copy
  16 import hashlib
  17 import json
  18 import os
  19 import sys
  20 import tempfile
  21 
  22 ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
  23 sys.path.insert(0, os.path.join(ROOT, "tools"))
  24 import check_completion as cc  # noqa: E402
  25 
  26 RUNS = os.path.join(ROOT, "client", "harness", "runs")
  27 
  28 
  29 def load(path):
  30     with open(path, encoding="utf-8") as f:
  31         return json.load(f)
  32 
  33 
  34 def main(argv):
  35     if len(argv) != 2:
  36         print(__doc__)
  37         return 2
  38     out = os.path.abspath(argv[1])
  39     smoke_run = os.path.join(RUNS, "p4-smoke.json")
  40     neg_run = os.path.join(RUNS, "p4-negative.json")
  41     smoke_rec = load(os.path.join(out, "p4-smoke.record.json"))
  42     smoke_ev = load(os.path.join(out, "p4-smoke.service-evidence.json"))
  43     neg_rec = load(os.path.join(out, "p4-negative.record.json"))
  44     neg_ev = load(os.path.join(out, "p4-negative.service-evidence.json"))
  45     # The service is shared across runs: each run's checker call needs the attempt count the harness noted before its launch.
  46     base = {name: run["attempts_before"] for name, run in load(os.path.join(out, "run-harness.json"))["runs"].items()}
  47     tmp = tempfile.mkdtemp(prefix="rw-forge-")
  48     ok = True
  49 
  50     def write(name, obj, raw=None):
  51         p = os.path.join(tmp, name)
  52         with open(p, "wb" if raw is not None else "w", **({} if raw is not None else {"encoding": "utf-8"})) as f:
  53             f.write(raw) if raw is not None else json.dump(obj, f)
  54         return p
  55 
  56     def expect(label, problems, reason):
  57         nonlocal ok
  58         hit = reason is not None and any(reason in p for p in problems)
  59         good = (not problems) if reason is None else hit
  60         ok &= good
  61         print(("PASS " if good else "FAIL ") + label + ("" if good else f"  got {problems}"))
  62 
  63     def chk(run, rec, ev, name):
  64         return cc.check(run, rec, ev, attempts_before=base[name])
  65 
  66     # Originals are accepted.
  67     expect("original smoke record accepted", chk(smoke_run, write("a.json", smoke_rec), write("ae.json", smoke_ev), "p4-smoke"), None)
  68     expect("original negative record accepted", chk(neg_run, write("b.json", neg_rec), write("be.json", neg_ev), "p4-negative"), None)
  69 
  70     # F8: declared choice changed in the run file, record's hash updated, original commands and service evidence untouched.
  71     spec = load(smoke_run)
  72     spec["actions"][0]["choice"] = "rush-response"
  73     raw = json.dumps(spec).encode("utf-8")
  74     rec8 = copy.deepcopy(smoke_rec)
  75     rec8["run_file_sha256"] = hashlib.sha256(raw).hexdigest()
  76     expect("F8 declared action changed, record rebound to the new file: rejected",
  77            chk(write("f8.run.json", None, raw), write("f8.rec.json", rec8), write("f8.ev.json", smoke_ev), "p4-smoke"),
  78            "not what the run file's action requires")
  79 
  80     # F9: fabricated intermediate state.
  81     rec9 = copy.deepcopy(smoke_rec)
  82     rec9["states"][1]["warehouse"]["availableCapacity"] = -500
  83     rec9["states"][1]["completedScenarios"] = 999
  84     expect("F9 fabricated intermediate state: rejected",
  85            chk(smoke_run, write("f9.rec.json", rec9), write("f9.ev.json", smoke_ev), "p4-smoke"), "state after the action")
  86 
  87     # F10: a rejected attempt removed from the service's own log (the invalid-stage command, action 4).
  88     ev10 = copy.deepcopy(neg_ev)
  89     dropped = [a for a in ev10["attempts"] if isinstance(a.get("input"), dict) and a["input"].get("id") == "neg-stage"]
  90     assert len(dropped) == 1, "control needs the negative run's invalid-stage attempt in the evidence"
  91     ev10["attempts"] = [a for a in ev10["attempts"] if a is not dropped[0]]
  92     for i, a in enumerate(ev10["attempts"]):
  93         a["seq"] = i + 1
  94     expect("F10 rejected attempt missing from service evidence: rejected",
  95            chk(neg_run, write("f10.rec.json", neg_rec), write("f10.ev.json", ev10), "p4-negative"), "command attempts after setup")
  96 
  97     # Review P4 finding 2: attempts the record never mentions, hidden among the service's own. The real sequence the
  98     # reviewer used: setup goto, a rejected hidden reflect, a second goto, then the run's own actions. The record and
  99     # every action's evidence are untouched, so only accounting for EVERY attempt after the launch baseline catches it.
 100     def with_extra(ev, name, extras):
 101         forged = copy.deepcopy(ev)
 102         at = base[name]
 103         forged["attempts"][at + 1:at + 1] = copy.deepcopy(extras)
 104         for i, a in enumerate(forged["attempts"]):
 105             a["seq"] = i + 1
 106         return forged
 107 
 108     setup_state = smoke_ev["attempts"][base["p4-smoke"]]["state"]
 109     hidden_reflect = {"seq": 0, "kind": "command", "actor": "local-test-identity", "control": None, "outcome": "rejected",
 110                       "input": {"id": "hidden", "expectedRevision": 0, "type": "reflect"}, "code": "stage-conflict", "reason": None,
 111                       "status": 409, "state": setup_state}
 112     second_goto = {"seq": 0, "kind": "control", "actor": None, "input": "briefing", "control": "goto", "outcome": "accepted",
 113                    "code": None, "reason": None, "status": 200, "state": setup_state}
 114     transport_reject = {"seq": 0, "kind": "control", "actor": None, "input": None, "control": "reset", "outcome": "rejected",
 115                         "code": "invalid-command", "reason": None, "status": 400, "state": setup_state}
 116     expect("F11 goto, hidden rejected reflect, second goto, then the run's actions: rejected",
 117            chk(smoke_run, write("f11.rec.json", smoke_rec), write("f11.ev.json", with_extra(smoke_ev, "p4-smoke", [hidden_reflect, second_goto])), "p4-smoke"),
 118            "privileged control after setup")
 119     expect("F12 a rejected privileged control (malformed /test/reset) logged after setup: rejected",
 120            chk(smoke_run, write("f12.rec.json", smoke_rec), write("f12.ev.json", with_extra(smoke_ev, "p4-smoke", [transport_reject])), "p4-smoke"),
 121            "privileged control after setup")
 122     ev13 = copy.deepcopy(smoke_ev)
 123     ev13["attempts"].insert(base["p4-smoke"], copy.deepcopy(hidden_reflect))
 124     for i, a in enumerate(ev13["attempts"]):
 125         a["seq"] = i + 1
 126     expect("F13 an attempt between the client launch and its setup: rejected",
 127            chk(smoke_run, write("f13.rec.json", smoke_rec), write("f13.ev.json", ev13), "p4-smoke"),
 128            "first attempt after the client launched")
 129 
 130     print("FORGERY CONTROLS:", "PASS" if ok else "FAIL")
 131     return 0 if ok else 1
 132 
 133 
 134 if __name__ == "__main__":
 135     sys.exit(main(sys.argv))
FILE tools/phase4_check.py
   1 """Phase 4 harness gate: run every harness check AND its control, and write one receipt.
   2 
   3 A control is a deliberately broken input that the check MUST reject. It proves the check can fail.
   4 
   5   1. Service: vitest (scenario + service incl. permissions + schema) and strict type check   [service worktree]
   6   2. Generated GDScript types match a fresh generation byte for byte;  control: a edited copy is rejected
   7   3. Every client script parses;  control: a throwaway project with a broken script fails
   8   4. gdUnit4 client tests pass;  control: a deliberately failing suite is reported as failing
   9   5. Completion-record checker unit tests (including inconsistent and incomplete records)
  10   6. Export check: player clean by scan + exported smoke probe; debug control reaches each listed route
  11   7. Scripted runs accepted against the service's own attempt log (every attempt, accepted or rejected, with
  12      its state: smoke + negative incl. permission denials); controls: live service refused; a run with a wrong
  13      assertion rejected; forged records (changed action, fabricated state, missing rejected attempt, hidden extra
  14      attempts or controls after the launch baseline) rejected
  15   8. Benchmark runs on the exported player build and records (record-only before L22);
  16      control: a missing benchmark scene is refused
  17 
  18 Usage: python tools/phase4_check.py      -> receipts/phase4/phase4-check.json and .txt
  19 """
  20 import json
  21 import os
  22 import shutil
  23 import subprocess
  24 import sys
  25 import tempfile
  26 
  27 ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
  28 CLIENT = os.path.join(ROOT, "client")
  29 SERVICE = r"D:\ug-wt-rw-service"
  30 OUT = os.path.join(ROOT, "receipts", "phase4")
  31 GODOT = shutil.which("godot_console") or "godot_console"
  32 PY = sys.executable
  33 
  34 
  35 def run(cmd, cwd=ROOT, timeout=900):
  36     r = subprocess.run(cmd, cwd=cwd, capture_output=True, text=True, timeout=timeout, encoding="utf-8", errors="replace")
  37     return r.returncode, (r.stdout or "") + (r.stderr or "")
  38 
  39 
  40 def gdunit(path):
  41     return run([GODOT, "--headless", "--path", CLIENT, "-s", "-d", "res://addons/gdUnit4/bin/GdUnitCmdTool.gd",
  42                 "--ignoreHeadlessMode", "-a", path], timeout=300)
  43 
  44 
  45 def main():
  46     if os.path.isdir(OUT):
  47         shutil.rmtree(OUT)
  48     os.makedirs(OUT)
  49     results = {}
  50     log = []
  51 
  52     def record(name, ok, detail):
  53         results[name] = ok
  54         log.append(f"{'PASS' if ok else 'FAIL'} {name}\n{detail.strip()[-1800:]}\n")
  55         print(("PASS " if ok else "FAIL ") + name, flush=True)
  56 
  57     code, out = run(["cmd", "/c", os.path.join(SERVICE, r"apps\web\src\lib\restoration-world\service\check.cmd")])
  58     record("service_tests_and_typecheck", code == 0 and "CHECKS PASSED" in out, out)
  59 
  60     code, out = run([PY, "tools/check_types.py"])
  61     record("generated_types_match_fresh_generation", code == 0, out)
  62     tmp = tempfile.mkdtemp(prefix="rw-ctl-")
  63     try:
  64         edited = os.path.join(tmp, "rw_types.gd")
  65         text = open(os.path.join(CLIENT, "core", "rw_types.gd"), encoding="utf-8").read()
  66         open(edited, "w", encoding="utf-8").write(text.replace('STAGE_CONSEQUENCE := "consequence"', 'STAGE_CONSEQUENCE := "complete"'))
  67         code, out = run([PY, "tools/check_types.py", "--types", edited])
  68         record("control_edited_types_rejected", code != 0 and "STALE TYPES" in out, out)
  69 
  70         run([GODOT, "--headless", "--path", CLIENT, "--import"], timeout=300)
  71         code, out = run(["powershell", "-NoProfile", "-File", "tools/parse_check.ps1"])
  72         record("client_scripts_parse", code == 0 and "ALL OK" in out, out)
  73         bad = os.path.join(tmp, "badproj")
  74         os.makedirs(bad)
  75         open(os.path.join(bad, "project.godot"), "w").write("config_version=5\n")
  76         open(os.path.join(bad, "broken.gd"), "w").write("extends Node\nfunc broken(:\n")
  77         code, out = run(["powershell", "-NoProfile", "-File", "tools/parse_check.ps1", "-Client", bad])
  78         record("control_broken_script_fails_parse", code != 0 and "FAIL res://broken.gd" in out, out)
  79     finally:
  80         shutil.rmtree(tmp, ignore_errors=True)
  81 
  82     code, out = gdunit("res://tests")
  83     record("gdunit_client_tests_pass", code == 0 and " 0 failures" in out and " 0 errors" in out, out)
  84     code, out = gdunit("res://tests_control")
  85     record("control_gdunit_reports_failure", code != 0 and "1 failures" in out, out)
  86 
  87     code, out = run([PY, "tools/test_check_completion.py"])
  88     record("completion_checker_unit_tests", code == 0, out)
  89 
  90     code, out = run([PY, "tools/export_check.py", "--out", OUT])
  91     record("export_scan_and_exported_smoke_test", code == 0 and "EXPORT CHECK: PASS" in out, out)
  92 
  93     code, out = run([PY, "tools/run_harness.py", "--out", OUT, "client/harness/runs/p4-smoke.json", "client/harness/runs/p4-negative.json"])
  94     record("scripted_runs_accepted_and_live_control_refused", code == 0 and "RUN HARNESS: PASS" in out, out)
  95     code, out = run([PY, "tools/forgery_controls.py", OUT])
  96     record("control_forged_records_rejected_against_service_attempt_log", code == 0 and "FORGERY CONTROLS: PASS" in out, out)
  97     code, out = run([PY, "tools/run_harness.py", "--out", os.path.join(OUT, "control"), "client/harness/runs/control-wrong-assertion.json"])
  98     record("control_wrong_assertion_rejected", "REJECTED control-wrong-assertion" in out and "fails on recomputation" in out, out)
  99 
 100     code, out = run([PY, "tools/bench.py", "--warmup", "10", "--duration", "30", "--label", "bench-selftest", "--out", OUT])
 101     record("benchmark_runs_and_records", code == 0 and "BENCH RECORDED" in out, out)
 102     code, out = run([PY, "tools/bench.py", "--warmup", "1", "--duration", "2", "--scene", "res://harness/does_not_exist.tscn",
 103                      "--label", "control-missing-scene", "--out", os.path.join(OUT, "control")])
 104     record("control_missing_bench_scene_refused", code != 0 and "not found" in out, out)
 105 
 106     _, client_head = run(["git", "rev-parse", "HEAD"])
 107     _, service_head = run(["git", "-C", SERVICE, "rev-parse", "HEAD"])
 108     summary = {"client_commit": client_head.strip(), "service_commit": service_head.strip(), "checks": results,
 109                "verdict": "PASS" if all(results.values()) else "FAIL",
 110                "note": "Benchmark numbers are record-only before L22 and vary with desktop load; level benchmarks need a quiet machine."}
 111     with open(os.path.join(OUT, "phase4-check.json"), "w", encoding="utf-8") as f:
 112         json.dump(summary, f, indent=2)
 113     with open(os.path.join(OUT, "phase4-check.txt"), "w", encoding="utf-8") as f:
 114         f.write("\n".join(log))
 115         f.write(f"\nPHASE 4 CHECK: {summary['verdict']}\n")
 116     print("PHASE 4 CHECK:", summary["verdict"])
 117     return 0 if summary["verdict"] == "PASS" else 1
 118 
 119 
 120 if __name__ == "__main__":
 121     sys.exit(main())
FILE client/debug/run_executor.gd
   1 extends Node
   2 ## Scripted run executor. DEBUG HARNESS BUILDS ONLY (lives under res://debug/).
   3 ## Reads a run file, prepares the isolated test service, sends each action as an ORDINARY command
   4 ## (the service applies every rule), evaluates assertions against the state the service returns,
   5 ## and writes a completion record. tools/check_completion.py then rejects any record whose counts,
   6 ## checkpoints or file hash do not match the run file.
   7 ##
   8 ## Run file shape (JSON):
   9 ## {"run_id": "...", "setup": {"goto": "briefing"},
  10 ##  "actions": [{"type": "decide", "choice": "seek-support"} | {"type": "reflect"} | {"type": "complete"}
  11 ##              | {"raw": {...}}   (send exactly this payload, for negative tests)
  12 ##              optional "actor": "<id>" sends as another identity; "" sends none (negative tests)],
  13 ##  "assertions": [{"after_action": 1, "path": "stage", "equals": "consequence"}
  14 ##                 | {"after_action": 1, "response": "status", "equals": 409}],
  15 ##  "checkpoints": [{"name": "after-decide", "after_action": 1}]}
  16 
  17 var _record := {}
  18 
  19 
  20 func run(run_file: String, record_path: String) -> void:
  21 	var exit_code := await _run(run_file, record_path)
  22 	get_tree().quit(exit_code)
  23 
  24 
  25 func _run(run_file: String, record_path: String) -> int:
  26 	var text := FileAccess.get_file_as_string(run_file)
  27 	var spec: Variant = JSON.parse_string(text)
  28 	if typeof(spec) != TYPE_DICTIONARY:
  29 		return _fail(record_path, "run file is not a JSON object")
  30 	var console: Node = get_node_or_null("/root/DebugConsole")
  31 	if console == null:
  32 		await get_tree().process_frame
  33 		console = get_node_or_null("/root/DebugConsole")
  34 	if console == null:
  35 		return _fail(record_path, "DebugConsole not present")
  36 	if not await console.is_test_service():
  37 		return _fail(record_path, "service is not the isolated test service")
  38 
  39 	var client := RWServiceClient.new(console.test_service_url)
  40 	add_child(client)
  41 	var setup: Dictionary = spec.get("setup", {})
  42 	var prep: Dictionary = await console.goto_stage(String(setup.get("goto", "briefing")))
  43 	if not prep.ok:
  44 		return _fail(record_path, "setup failed: %s" % JSON.stringify(prep.body))
  45 	await client.refresh()
  46 
  47 	var actions: Array = spec.get("actions", [])
  48 	var assertions: Array = spec.get("assertions", [])
  49 	var checkpoints: Array = spec.get("checkpoints", [])
  50 	var responses: Array = []
  51 	var commands_sent: Array = []
  52 	var states: Array = [client.state.duplicate(true)]
  53 	var checkpoints_hit: Array = []
  54 	var actions_run := 0
  55 	var run_id := String(spec.get("run_id", "run"))
  56 
  57 	_hit_checkpoints(checkpoints, 0, checkpoints_hit)
  58 	for i in actions.size():
  59 		var action: Dictionary = actions[i]
  60 		var command: Dictionary
  61 		if action.has("raw"):
  62 			command = action.raw
  63 		else:
  64 			var id := "%s-%d" % [run_id, i + 1]
  65 			match String(action.get("type", "")):
  66 				RWTypes.COMMANDTYPE_DECIDE:
  67 					command = RWTypes.decide(id, client.revision(), String(action.get("choice", "")))
  68 				RWTypes.COMMANDTYPE_REFLECT:
  69 					command = RWTypes.reflect(id, client.revision())
  70 				RWTypes.COMMANDTYPE_COMPLETE:
  71 					command = RWTypes.complete(id, client.revision())
  72 				_:
  73 					command = action
  74 		var response: Dictionary = await client.send(command, action.get("actor", null))
  75 		var body: Variant = response.body
  76 		var is_dict := typeof(body) == TYPE_DICTIONARY
  77 		commands_sent.append(command)
  78 		responses.append({
  79 			"status": response.status,
  80 			"code": String(body.get("code", "")) if is_dict else "",
  81 			"reason": String(body.get("reason", "")) if is_dict else "",
  82 			"replayed": bool(body.get("replayed", false)) if is_dict else false,
  83 		})
  84 		await client.refresh()
  85 		states.append(client.state.duplicate(true))
  86 		actions_run += 1
  87 		_hit_checkpoints(checkpoints, actions_run, checkpoints_hit)
  88 
  89 	var assertions_run := 0
  90 	var assertions_passed := 0
  91 	var results: Array = []
  92 	for a in assertions:
  93 		assertions_run += 1
  94 		var after := int(a.get("after_action", actions_run))
  95 		var actual: Variant = null
  96 		if a.has("path"):
  97 			actual = _dig(states[clampi(after, 0, states.size() - 1)], String(a.path))
  98 		elif a.has("response") and after >= 1 and after <= responses.size():
  99 			actual = responses[after - 1].get(String(a.response))
 100 		var passed := _same(actual, a.get("equals"))
 101 		if passed:
 102 			assertions_passed += 1
 103 		results.append({"assertion": a, "actual": actual, "passed": passed})
 104 
 105 	_record = {
 106 		"run_id": run_id,
 107 		"run_file_sha256": FileAccess.get_sha256(run_file),
 108 		"actions_run": actions_run,
 109 		"assertions_run": assertions_run,
 110 		"assertions_passed": assertions_passed,
 111 		"checkpoints_hit": checkpoints_hit,
 112 		"results": results,
 113 		"commands_sent": commands_sent,
 114 		"responses": responses,
 115 		"states": states,
 116 		"final_state": client.state,
 117 		"godot_version": Engine.get_version_info().string,
 118 		"debug_build": OS.is_debug_build(),
 119 	}
 120 	_write(record_path)
 121 	return 0 if assertions_passed == assertions_run else 1
 122 
 123 
 124 func _hit_checkpoints(checkpoints: Array, after: int, hit: Array) -> void:
 125 	for c in checkpoints:
 126 		if int(c.get("after_action", -1)) == after:
 127 			hit.append(String(c.get("name", "")))
 128 
 129 
 130 func _dig(state: Variant, path: String) -> Variant:
 131 	var cur: Variant = state
 132 	for part in path.split("."):
 133 		if typeof(cur) != TYPE_DICTIONARY or not (cur as Dictionary).has(part):
 134 			return null
 135 		cur = cur[part]
 136 	return cur
 137 
 138 
 139 func _same(a: Variant, b: Variant) -> bool:
 140 	if (typeof(a) == TYPE_INT or typeof(a) == TYPE_FLOAT) and (typeof(b) == TYPE_INT or typeof(b) == TYPE_FLOAT):
 141 		return float(a) == float(b)
 142 	return typeof(a) == typeof(b) and a == b
 143 
 144 
 145 func _fail(record_path: String, reason: String) -> int:
 146 	_record = {"error": reason, "actions_run": 0, "assertions_run": 0, "assertions_passed": 0, "checkpoints_hit": []}
 147 	_write(record_path)
 148 	push_error(reason)
 149 	return 2
 150 
 151 
 152 func _write(record_path: String) -> void:
 153 	if record_path == "":
 154 		print(JSON.stringify(_record))
 155 		return
 156 	var f := FileAccess.open(record_path, FileAccess.WRITE)
 157 	f.store_string(JSON.stringify(_record, "  "))
 158 	f.close()
FILE client/harness/runs/p4-smoke.json
   1 {
   2   "run_id": "p4-smoke",
   3   "purpose": "Phase 4 harness self-test: ordinary commands through the isolated test service, happy path.",
   4   "setup": {"goto": "briefing"},
   5   "actions": [
   6     {"type": "decide", "choice": "seek-support"},
   7     {"type": "reflect"},
   8     {"type": "complete"}
   9   ],
  10   "assertions": [
  11     {"after_action": 0, "path": "stage", "equals": "briefing"},
  12     {"after_action": 1, "response": "status", "equals": 200},
  13     {"after_action": 1, "path": "stage", "equals": "consequence"},
  14     {"after_action": 1, "path": "warehouse.availableCapacity", "equals": 60},
  15     {"after_action": 1, "path": "consequence.kind", "equals": "support-requested"},
  16     {"after_action": 2, "path": "progression.reflections", "equals": 1},
  17     {"after_action": 3, "path": "stage", "equals": "complete"},
  18     {"after_action": 3, "path": "revision", "equals": 3},
  19     {"after_action": 3, "path": "professionalEvidence", "equals": "not-assessed"},
  20     {"after_action": 3, "path": "source", "equals": "simulation"}
  21   ],
  22   "checkpoints": [
  23     {"name": "start", "after_action": 0},
  24     {"name": "after-decide", "after_action": 1},
  25     {"name": "end", "after_action": 3}
  26   ]
  27 }
FILE client/harness/runs/p4-negative.json
   1 {
   2   "run_id": "p4-negative",
   3   "purpose": "Phase 4 negative tests: normal commands sent from the client are still checked by the service (permission, shape, stage, revision, id).",
   4   "setup": {"goto": "briefing"},
   5   "actions": [
   6     {"raw": {"id": "neg-actor", "expectedRevision": 0, "type": "decide", "choice": "seek-support"}, "actor": "unknown-person"},
   7     {"raw": {"id": "neg-noactor", "expectedRevision": 0, "type": "decide", "choice": "seek-support"}, "actor": ""},
   8     {"raw": {"id": "neg-effect", "expectedRevision": 0, "type": "decide", "choice": "seek-support", "availableCapacity": 100}},
   9     {"raw": {"id": "neg-stage", "expectedRevision": 0, "type": "complete"}},
  10     {"raw": {"id": "neg-state", "expectedRevision": 0, "type": "decide", "choice": "seek-support", "state": {"stage": "complete"}}},
  11     {"type": "decide", "choice": "rush-response"},
  12     {"raw": {"id": "neg-stale", "expectedRevision": 0, "type": "reflect"}},
  13     {"raw": {"id": "p4-negative-6", "expectedRevision": 0, "type": "decide", "choice": "seek-support"}}
  14   ],
  15   "assertions": [
  16     {"after_action": 1, "response": "status", "equals": 403},
  17     {"after_action": 1, "response": "code", "equals": "permission-denied"},
  18     {"after_action": 1, "response": "reason", "equals": "unknown-actor"},
  19     {"after_action": 2, "response": "status", "equals": 403},
  20     {"after_action": 2, "path": "revision", "equals": 0},
  21     {"after_action": 3, "response": "status", "equals": 400},
  22     {"after_action": 3, "response": "code", "equals": "invalid-command"},
  23     {"after_action": 3, "path": "revision", "equals": 0},
  24     {"after_action": 4, "response": "code", "equals": "invalid-stage"},
  25     {"after_action": 5, "response": "code", "equals": "invalid-command"},
  26     {"after_action": 5, "path": "stage", "equals": "briefing"},
  27     {"after_action": 6, "path": "warehouse.availableCapacity", "equals": 20},
  28     {"after_action": 6, "path": "consequence.kind", "equals": "work-stopped"},
  29     {"after_action": 7, "response": "status", "equals": 409},
  30     {"after_action": 7, "response": "code", "equals": "stale-revision"},
  31     {"after_action": 8, "response": "code", "equals": "id-conflict"},
  32     {"after_action": 8, "path": "revision", "equals": 1}
  33   ],
  34   "checkpoints": [
  35     {"name": "start", "after_action": 0},
  36     {"name": "end", "after_action": 8}
  37   ]
  38 }

codex
The checker now uses an attempt count captured before the client launches and checks every later attempt. I’m testing the original P4 attack sequences against that boundary while the service logging, export controls and benchmark evidence are reviewed separately.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths = @('"'receipts/phase4/phase4-check.json','receipts/phase4/phase4-check.txt','receipts/phase4/run-harness.json','receipts/phase4/control/run-harness.json','D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/http-server.ts','D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts'); foreach ("'$p in $paths) { Write-Output ('"'FILE '+"'$p); $n=0; Get-Content -LiteralPath $p | ForEach-Object { $n++; '"'{0,4} {1}' -f "'$n,$_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 377ms:
FILE receipts/phase4/phase4-check.json
   1 {
   2   "client_commit": "8f343f5c1e9e94ea394221787925fcbd18b30a9e",
   3   "service_commit": "21baebd954609db834fa70b03ebfff8b80994427",
   4   "checks": {
   5     "service_tests_and_typecheck": true,
   6     "generated_types_match_fresh_generation": true,
   7     "control_edited_types_rejected": true,
   8     "client_scripts_parse": true,
   9     "control_broken_script_fails_parse": true,
  10     "gdunit_client_tests_pass": true,
  11     "control_gdunit_reports_failure": true,
  12     "completion_checker_unit_tests": true,
  13     "export_scan_and_exported_smoke_test": true,
  14     "scripted_runs_accepted_and_live_control_refused": true,
  15     "control_forged_records_rejected_against_service_attempt_log": true,
  16     "control_wrong_assertion_rejected": true,
  17     "benchmark_runs_and_records": true,
  18     "control_missing_bench_scene_refused": true
  19   },
  20   "verdict": "PASS",
  21   "note": "Benchmark numbers are record-only before L22 and vary with desktop load; level benchmarks need a quiet machine."
  22 }
FILE receipts/phase4/phase4-check.txt
   1 PASS service_tests_and_typecheck
   2 s deprecated, please use `oxc` instead.[39m
   3 [33mThe plugin "vite-tsconfig-paths" is detected. Vite now supports tsconfig paths resolution natively via the [1mresolve.tsconfigPaths[22m option. You can remove the plugin and set [1mresolve.tsconfigPaths: true[22m in your Vite config instead.[39m
   4 [33m(!) Your Vite config uses features that are unsupported by `configLoader: 'native'`, which is planned to become the default in a future major version of Vite:
   5   - `__dirname` (vitest.config.mts:80:25). Use `import.meta.dirname` instead
   6 Set `VITE_CONFIG_NATIVE_IGNORE_WARNING=true` to suppress this warning.[39m
   7 [2m1:10:54 pm[22m [33m[1m[vite][22m[39m [33mwarning: `esbuild` option was specified by "vitest:project" plugin. This option is deprecated, please use `oxc` instead.[39m
   8 [33mThe plugin "vite-tsconfig-paths" is detected. Vite now supports tsconfig paths resolution natively via the [1mresolve.tsconfigPaths[22m option. You can remove the plugin and set [1mresolve.tsconfigPaths: true[22m in your Vite config instead.[39m
   9 [33m(!) Your Vite config uses features that are unsupported by `configLoader: 'native'`, which is planned to become the default in a future major version of Vite:
  10   - `__dirname` (vitest.config.mts:80:25). Use `import.meta.dirname` instead
  11 Set `VITE_CONFIG_NATIVE_IGNORE_WARNING=true` to suppress this warning.[39m
  12 [2m1:10:54 pm[22m [33m[1m[vite][22m[39m [33mwarning: `esbuild` option was specified by "vitest:project" plugin. This option is deprecated, please use `oxc` instead.[39m
  13 [33mThe plugin "vite-tsconfig-paths" is detected. Vite now supports tsconfig paths resolution natively via the [1mresolve.tsconfigPaths[22m option. You can remove the plugin and set [1mresolve.tsconfigPaths: true[22m in your Vite config instead.[39m
  14 
  15 PASS generated_types_match_fresh_generation
  16 TYPES CURRENT: rw_types.gd matches a fresh generation byte for byte
  17 
  18 PASS control_edited_types_rejected
  19 STALE TYPES at line 12:
  20   have: const STAGE_CONSEQUENCE := "complete"
  21   want: const STAGE_CONSEQUENCE := "consequence"
  22 
  23 PASS client_scripts_parse
  24 ok   res://core/boot.gd
  25 ok   res://core/http_json.gd
  26 ok   res://core/rw_types.gd
  27 ok   res://core/service_client.gd
  28 ok   res://debug/debug_console.gd
  29 ok   res://debug/run_executor.gd
  30 ok   res://harness/benchmark.gd
  31 ok   res://harness/bench_scene.gd
  32 ok   res://harness/probe.gd
  33 ok   res://main/main.gd
  34 ok   res://tests/test_rw_types.gd
  35 ok   res://tests_control/test_must_fail.gd
  36 PARSE CHECK: ALL OK
  37 
  38 PASS control_broken_script_fails_parse
  39 FAIL res://broken.gd
  40 
  41 godot_console.exe : SCRIPT ERROR: Parse Error: Expected parameter name.
  42     + CategoryInfo          : NotSpecified: (SCRIPT ERROR: P...parameter name.:String) [], RemoteException
  43     + FullyQualifiedErrorId : NativeCommandError
  44 ERROR: Failed to load script "res://broken.gd" with error "Parse error".
  45 
  46 
  47 
  48 PARSE CHECK: 1 FAILED
  49 
  50 PASS gdunit_client_tests_pass
  51 s_exact_keys_only[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 5ms[0m
  52 [38;2;128;128;128m[0m
  53   [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_schema_hash_is_present[0m[38;2;34;139;34m STARTED[0m[38;2;128;128;128m[0m
  54   [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_schema_hash_is_present[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 3ms[0m
  55 [38;2;128;128;128m[0m
  56   [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_service_client_does_not_accept_non_state[0m[38;2;34;139;34m STARTED[0m[38;2;128;128;128m[0m
  57   [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_service_client_does_not_accept_non_state[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 3ms[0m
  58 [38;2;128;128;128m[0m
  59 [38;2;30;144;255mStatistics:[0m[38;2;128;128;128m 5 test cases | 0 errors | 0 failures | 0 flaky | 0 skipped | 0 orphans |[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 30ms[0m
  60 [38;2;128;128;128m[0m
  61 [38;2;128;128;128m[0m
  62 [38;2;30;144;255mOverall Summary:[0m[38;2;255;255;255m 5 test cases | 0 errors | 0 failures | 0 flaky | 0 skipped | 0 orphans |[0m
  63 [38;2;233;150;122mExecuted test suites: (1/1)[0m
  64 [38;2;233;150;122mExecuted test cases : (5/5)[0m
  65 [38;2;233;150;122mTotal execution time: 30ms[0m
  66 [38;2;255;255;255m [0m[38;2;100;149;237mOpen XML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_16/results.xml[0m
  67 [38;2;100;149;237mOpen HTML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_16/index.html[0m
  68 [38;2;233;150;122mExit code: 0[0m
  69 Run dispose test resources
  70 
  71 PASS control_gdunit_reports_failure
  72 n hook 'GdUnitHtmlTestReporter' installed.[0m
  73 [38;2;100;149;237mSession hook 'GdUnitXMLTestReporter' installed.[0m
  74 [38;2;0;206;209mRun Test Suite: [0m[38;2;250;235;215mres://tests_control/test_must_fail.gd[0m
  75   [38;2;250;235;215mres://tests_control/test_must_fail.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_control_deliberately_fails[0m[38;2;34;139;34m STARTED[0m[38;2;128;128;128m[0m
  76   [38;2;250;235;215mres://tests_control/test_must_fail.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_control_deliberately_fails[0m[38;2;178;34;34m[1m FAILED[0m[38;2;100;149;237m 4ms[0m
  77   [38;2;0;206;209m[1m[4mReport:[0m
  78   [38;2;128;128;128m[38;2;255;69;0mExpecting:[0m
  79  [38;2;30;144;255m3[0m
  80  but was
  81  [38;2;30;144;255m2[0m[0m[38;2;173;216;230m	at 'test_control_deliberately_fails' in res://tests_control/test_must_fail.gd:7[0m[38;2;128;128;128m[0m
  82 [38;2;128;128;128m[0m
  83 [38;2;30;144;255mStatistics:[0m[38;2;128;128;128m 1 test cases | 0 errors | 1 failures | 0 flaky | 0 skipped | 0 orphans |[0m[38;2;178;34;34m[1m FAILED[0m[38;2;100;149;237m 9ms[0m
  84 [38;2;128;128;128m[0m
  85 [38;2;128;128;128m[0m
  86 [38;2;30;144;255mOverall Summary:[0m[38;2;255;255;255m 1 test cases | 0 errors | 1 failures | 0 flaky | 0 skipped | 0 orphans |[0m
  87 [38;2;233;150;122mExecuted test suites: (1/1)[0m
  88 [38;2;233;150;122mExecuted test cases : (1/1)[0m
  89 [38;2;233;150;122mTotal execution time: 9ms[0m
  90 [38;2;255;255;255m [0m[38;2;100;149;237mOpen XML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_17/results.xml[0m
  91 [38;2;100;149;237mOpen HTML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_17/index.html[0m
  92 [38;2;178;34;34mExit code: 100[0m
  93 Run dispose test resources
  94 
  95 PASS completion_checker_unit_tests
  96 .........................
  97 ----------------------------------------------------------------------
  98 Ran 25 tests in 0.090s
  99 
 100 OK
 101 
 102 PASS export_scan_and_exported_smoke_test
 103 PASS types_current_before_export
 104 PASS player_scan_clean
 105 PASS player_probe_ran
 106 PASS player_probe_every_route_failed
 107 PASS control_debug_scan_detects_console
 108 PASS control_debug_probe_reaches_each_route
 109 player probe attempts: {"boot_holds_console": false, "console_node_present": false, "console_script_exists": false, "console_script_loads": false, "debug_build_flag": false, "debug_dir_exists": false, "run_executor_script_exists": false, "toggle_key_opened_console": false}
 110 debug  probe attempts: {"boot_holds_console": true, "console_node_present": true, "console_script_exists": true, "console_script_loads": true, "debug_build_flag": true, "debug_dir_exists": true, "run_executor_script_exists": true, "toggle_key_opened_console": true}
 111 debug scan hits: ['res://debug/debug_console.gd.remap', 'res://debug/debug_console.gdc', 'res://debug/run_executor.gd.remap', 'res://debug/run_executor.gdc'] []
 112 EXPORT CHECK: PASS
 113 
 114 PASS scripted_runs_accepted_and_live_control_refused
 115 ACCEPTED p4-smoke 
 116 ACCEPTED p4-negative 
 117 PASS control: debug client refuses to run against a live service
 118 RUN HARNESS: PASS
 119 
 120 PASS control_forged_records_rejected_against_service_attempt_log
 121 PASS original smoke record accepted
 122 PASS original negative record accepted
 123 PASS F8 declared action changed, record rebound to the new file: rejected
 124 PASS F9 fabricated intermediate state: rejected
 125 PASS F10 rejected attempt missing from service evidence: rejected
 126 PASS F11 goto, hidden rejected reflect, second goto, then the run's actions: rejected
 127 PASS F12 a rejected privileged control (malformed /test/reset) logged after setup: rejected
 128 PASS F13 an attempt between the client launch and its setup: rejected
 129 FORGERY CONTROLS: PASS
 130 
 131 PASS control_wrong_assertion_rejected
 132 REJECTED control-wrong-assertion ['client exited 1', 'assertion 1 fails on recomputation: {"after_action": 1, "path": "warehouse.availableCapacity", "equals": 60} actual=20.0']
 133 PASS control: debug client refuses to run against a live service
 134 RUN HARNESS: FAIL
 135 
 136 PASS benchmark_runs_and_records
 137 frames=5630 avg_fps=187.6 1%low=112.9 p99=6.96ms max=113.29ms stalls=1 adapter=NVIDIA GeForce GTX 1050 res=1920x1080
 138 BENCH RECORDED (record-only): C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\phase4\bench-selftest.json
 139 
 140 PASS control_missing_bench_scene_refused
 141 BENCH FAILED TO RUN 4 {
 142   "error": "benchmark scene not found: res://harness/does_not_exist.tscn",
 143   "scene": "res://harness/does_not_exist.tscn"
 144 }
 145 
 146 PHASE 4 CHECK: PASS
FILE receipts/phase4/run-harness.json
   1 {
   2   "client_commit": "8f343f5c1e9e94ea394221787925fcbd18b30a9e",
   3   "service_commit": "21baebd954609db834fa70b03ebfff8b80994427",
   4   "runs": {
   5     "p4-smoke": {
   6       "client_exit": 0,
   7       "accepted": true,
   8       "attempts_before": 0,
   9       "problems": []
  10     },
  11     "p4-negative": {
  12       "client_exit": 0,
  13       "accepted": true,
  14       "attempts_before": 4,
  15       "problems": []
  16     }
  17   },
  18   "control_live_service_refused": true,
  19   "verdict": "PASS"
  20 }
FILE receipts/phase4/control/run-harness.json
   1 {
   2   "client_commit": "8f343f5c1e9e94ea394221787925fcbd18b30a9e",
   3   "service_commit": "21baebd954609db834fa70b03ebfff8b80994427",
   4   "runs": {
   5     "control-wrong-assertion": {
   6       "client_exit": 1,
   7       "accepted": false,
   8       "attempts_before": 0,
   9       "problems": [
  10         "client exited 1",
  11         "assertion 1 fails on recomputation: {\"after_action\": 1, \"path\": \"warehouse.availableCapacity\", \"equals\": 60} actual=20.0"
  12       ]
  13     }
  14   },
  15   "control_live_service_refused": true,
  16   "verdict": "FAIL"
  17 }
FILE D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/http-server.ts
   1 /**
   2  * UNI-2951: local HTTP transport for the world service, used by the Godot client and the harness.
   3  * Bound to loopback only. The Godot client sends commands; it never sends state.
   4  *
   5  * Routes (both modes):  GET /health   GET /world   POST /command
   6  * Routes (test mode):   POST /test/reset   POST /test/fixture {commands}   POST /test/goto {stage}   GET /test/evidence
   7  * POST /command requires the x-rw-actor header naming a known identity holding the scenario's role.
   8  * In live mode the /test/* routes are not mounted at all (404), and the service object refuses them too.
   9  * GET /test/evidence returns the accepted-command log, the permission-denial audit, the attempt log (every
  10  * attempt incl. rejected ones, unparseable or oversized bodies, on commands and on privileged controls) and the current state.
  11  */
  12 import { createServer, type IncomingMessage, type Server, type ServerResponse } from 'node:http'
  13 import type { AddressInfo } from 'node:net'
  14 import { PrivilegedControlRefused, statusFor, WorldService, type ServiceMode } from './world-service'
  15 
  16 export { statusFor }
  17 
  18 const LOOPBACK = new Set(['127.0.0.1', '::1'])
  19 const MAX_BODY = 16 * 1024
  20 
  21 export interface WorldServerOptions {
  22   mode: ServiceMode
  23   host?: string
  24   port?: number
  25 }
  26 
  27 export interface RunningWorldServer {
  28   server: Server
  29   service: WorldService
  30   url: string
  31   close(): Promise<void>
  32 }
  33 
  34 function send(res: ServerResponse, status: number, body: unknown, mode: ServiceMode): void {
  35   const text = JSON.stringify(body)
  36   res.writeHead(status, {
  37     'content-type': 'application/json; charset=utf-8',
  38     'cache-control': 'no-store',
  39     'x-rw-service-mode': mode,
  40   })
  41   res.end(text)
  42 }
  43 
  44 function readJson(req: IncomingMessage): Promise<{ ok: true; value: unknown } | { ok: false; status: number }> {
  45   return new Promise(resolve => {
  46     const chunks: Buffer[] = []
  47     let size = 0
  48     let done = false
  49     req.on('data', (chunk: Buffer) => {
  50       if (done) return
  51       size += chunk.length
  52       if (size > MAX_BODY) {
  53         done = true
  54         resolve({ ok: false, status: 413 })
  55         req.resume()
  56         return
  57       }
  58       chunks.push(chunk)
  59     })
  60     req.on('end', () => {
  61       if (done) return
  62       done = true
  63       try {
  64         resolve({ ok: true, value: JSON.parse(Buffer.concat(chunks).toString('utf8')) })
  65       } catch {
  66         resolve({ ok: false, status: 400 })
  67       }
  68     })
  69     req.on('error', () => {
  70       if (!done) {
  71         done = true
  72         resolve({ ok: false, status: 400 })
  73       }
  74     })
  75   })
  76 }
  77 
  78 /** The acting identity comes from the x-rw-actor header. Missing or unknown actors are denied and audited. */
  79 export const ACTOR_HEADER = 'x-rw-actor'
  80 
  81 function actorOf(req: IncomingMessage): string | null {
  82   const value = req.headers[ACTOR_HEADER]
  83   return typeof value === 'string' ? value : null
  84 }
  85 
  86 export function startWorldServer(options: WorldServerOptions): Promise<RunningWorldServer> {
  87   const mode = options.mode
  88   const host = options.host ?? '127.0.0.1'
  89   if (!LOOPBACK.has(host)) {
  90     return Promise.reject(new Error(`world service binds to loopback only (got ${host})`))
  91   }
  92   const service = new WorldService(mode)
  93 
  94   const server = createServer(async (req, res) => {
  95     const path = (req.url ?? '/').split('?')[0]
  96     try {
  97       if (req.method === 'GET' && path === '/health') {
  98         return send(res, 200, { mode, schemaVersion: 1, scenarioVersion: service.current.scenarioVersion }, mode)
  99       }
 100       if (req.method === 'GET' && path === '/world') {
 101         return send(res, 200, { ok: true, state: service.current }, mode)
 102       }
 103       if (req.method === 'POST' && path === '/command') {
 104         const body = await readJson(req)
 105         if (!body.ok) {
 106           service.recordTransportReject(actorOf(req), body.status)
 107           return send(res, body.status, { ok: false, code: 'invalid-command', state: service.current }, mode)
 108         }
 109         const result = service.handle(body.value, actorOf(req))
 110         return send(res, statusFor(result), result, mode)
 111       }
 112       if (path.startsWith('/test/')) {
 113         if (mode !== 'test') return send(res, 404, { ok: false, code: 'not-found' }, mode)
 114         if (req.method === 'GET' && path === '/test/evidence') {
 115           // Independent evidence for the run checker: what the service accepted, denied and attempted (every attempt, with its state).
 116           return send(res, 200, { ok: true, events: service.events, audit: service.audit, attempts: service.attempts, state: service.current }, mode)
 117         }
 118         if (req.method !== 'POST') return send(res, 405, { ok: false, code: 'method-not-allowed' }, mode)
 119         const body = await readJson(req)
 120         if (!body.ok) {
 121           // Transport failures on a privileged control are attempts too: log them before answering.
 122           if (path === '/test/reset') service.recordControlTransportReject('reset', body.status)
 123           else if (path === '/test/fixture') service.recordControlTransportReject('fixture', body.status)
 124           else if (path === '/test/goto') service.recordControlTransportReject('goto', body.status)
 125           return send(res, body.status, { ok: false, code: 'invalid-command', state: service.current }, mode)
 126         }
 127         const value = (body.value ?? {}) as Record<string, unknown>
 128         if (path === '/test/reset') return send(res, 200, { ok: true, state: service.testReset() }, mode)
 129         if (path === '/test/fixture') {
 130           const result = service.testLoadFixture(value.commands as unknown[])
 131           return send(res, statusFor(result), result, mode)
 132         }
 133         if (path === '/test/goto') {
 134           const result = service.testGoto(value.stage)
 135           return send(res, statusFor(result), result, mode)
 136         }
 137         return send(res, 404, { ok: false, code: 'not-found' }, mode)
 138       }
 139       return send(res, 404, { ok: false, code: 'not-found' }, mode)
 140     } catch (error) {
 141       if (error instanceof PrivilegedControlRefused) return send(res, 403, { ok: false, code: 'privileged-refused' }, mode)
 142       return send(res, 500, { ok: false, code: 'internal-error' }, mode)
 143     }
 144   })
 145 
 146   return new Promise((resolve, reject) => {
 147     server.once('error', reject)
 148     server.listen(options.port ?? 0, host, () => {
 149       const address = server.address() as AddressInfo
 150       const shownHost = address.family === 'IPv6' ? `[${address.address}]` : address.address
 151       resolve({
 152         server,
 153         service,
 154         url: `http://${shownHost}:${address.port}`,
 155         close: () => new Promise<void>((done, fail) => server.close(err => (err ? fail(err) : done()))),
 156       })
 157     })
 158   })
 159 }
FILE D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts
   1 /**
   2  * UNI-2951 Phase 4: headless, event-sourced world service around the UNI-2774 reducer.
   3  * Rules live ONLY in the service: ../scenario (reduceWorld) for world rules, and the permission check
   4  * below for who may send a command. The service keeps an append-only log of accepted commands, can
   5  * rebuild state from that log, and records an audit entry for every permission denial. A separate attempt
   6  * log records EVERY command and control attempt (accepted, replayed or rejected) with actor, outcome, HTTP
   7  * status and the state after it, so a client's record of a run can be checked against what the service saw.
   8  * It never accepts state from a client.
   9  *
  10  * Identity: one local TEST identity only (BRIEF decision 9). No real identity, no credentials.
  11  *
  12  * Two modes:
  13  *  - 'live': normal commands only. Privileged controls do not exist.
  14  *  - 'test': the isolated test service. Privileged controls: reset (back to the initial world, with an
  15  *    empty log), and fixture/goto, which replay ORDINARY commands through the same permission and
  16  *    reducer checks. No control can write arbitrary state.
  17  */
  18 import { createWorld, reduceWorld, replayWorld, type Stage, type WorldResult, type WorldState } from '../scenario'
  19 
  20 export type ServiceMode = 'live' | 'test'
  21 
  22 export interface Identity {
  23   readonly id: string
  24   readonly roles: readonly string[]
  25 }
  26 
  27 /** The single local test identity used for the build. Fictional. */
  28 export const LOCAL_TEST_IDENTITY: Identity = Object.freeze({ id: 'local-test-identity', roles: Object.freeze(['technician']) })
  29 
  30 export interface AuditEntry {
  31   readonly seq: number
  32   readonly actor: string | null
  33   readonly commandId: string | null
  34   readonly reason: 'unknown-actor' | 'missing-role'
  35 }
  36 
  37 export type ServiceResult =
  38   | WorldResult
  39   | { ok: false; code: 'permission-denied'; reason: AuditEntry['reason']; state: WorldState }
  40 
  41 /** HTTP status for a result. 200 accepted or idempotent replay; 400 bad command; 403 permission; 409 conflicts. */
  42 export function statusFor(result: { ok: boolean; code?: string }): number {
  43   if (result.ok) return 200
  44   if (result.code === 'invalid-command') return 400
  45   if (result.code === 'permission-denied') return 403
  46   return 409
  47 }
  48 
  49 /**
  50  * One entry per attempt, accepted OR rejected, in arrival order (append-only, never cleared, not even by reset).
  51  * `command` entries are every command the service received (including permission denials, malformed bodies and
  52  * idempotent replays); `control` entries are the privileged test controls (reset, fixture, goto). `state` is the
  53  * world state the service held after the attempt. The test evidence route returns this log so a client's own
  54  * record of a run can be checked against it field for field.
  55  */
  56 export interface AttemptEntry {
  57   readonly seq: number
  58   readonly kind: 'command' | 'control'
  59   /** The acting identity for a command (null when none was sent); null for controls. */
  60   readonly actor: string | null
  61   /** The command exactly as received (null when the body could not be parsed); the argument for a control. */
  62   readonly input: unknown
  63   /** 'reset' | 'fixture' | 'goto' for controls; null for commands. */
  64   readonly control: 'reset' | 'fixture' | 'goto' | null
  65   readonly outcome: 'accepted' | 'replayed' | 'rejected'
  66   readonly code: string | null
  67   readonly reason: string | null
  68   readonly status: number
  69   readonly state: WorldState
  70 }
  71 
  72 export class PrivilegedControlRefused extends Error {
  73   constructor() {
  74     super('privileged control refused: only the isolated test service accepts it')
  75     this.name = 'PrivilegedControlRefused'
  76   }
  77 }
  78 
  79 /** Canonical command path used by the test-only `goto` control. Ordinary commands, nothing else. */
  80 const GOTO_PATH: Record<Stage, readonly unknown[]> = {
  81   briefing: [],
  82   consequence: [{ id: 'goto-decide', expectedRevision: 0, type: 'decide', choice: 'seek-support' }],
  83   reflected: [
  84     { id: 'goto-decide', expectedRevision: 0, type: 'decide', choice: 'seek-support' },
  85     { id: 'goto-reflect', expectedRevision: 1, type: 'reflect' },
  86   ],
  87   complete: [
  88     { id: 'goto-decide', expectedRevision: 0, type: 'decide', choice: 'seek-support' },
  89     { id: 'goto-reflect', expectedRevision: 1, type: 'reflect' },
  90     { id: 'goto-complete', expectedRevision: 2, type: 'complete' },
  91   ],
  92 }
  93 
  94 export class WorldService {
  95   private state: WorldState = createWorld()
  96   private readonly log: unknown[] = []
  97   private readonly auditLog: AuditEntry[] = []
  98   private readonly attemptLog: AttemptEntry[] = []
  99   private readonly identities: ReadonlyMap<string, Identity>
 100 
 101   constructor(readonly mode: ServiceMode, identities: readonly Identity[] = [LOCAL_TEST_IDENTITY]) {
 102     if (mode !== 'live' && mode !== 'test') throw new Error(`unknown service mode: ${String(mode)}`)
 103     this.identities = new Map(identities.map(identity => [identity.id, identity]))
 104   }
 105 
 106   get current(): WorldState {
 107     return this.state
 108   }
 109 
 110   /** Copy of the accepted-command log (the event stream). */
 111   get events(): readonly unknown[] {
 112     return this.log.slice()
 113   }
 114 
 115   /** Copy of the permission-denial audit log. */
 116   get audit(): readonly AuditEntry[] {
 117     return this.auditLog.slice()
 118   }
 119 
 120   /** Copy of the attempt log: every command and control attempt, accepted or rejected, with the state after it. */
 121   get attempts(): readonly AttemptEntry[] {
 122     return this.attemptLog.slice()
 123   }
 124 
 125   /**
 126    * Normal command path: permission check, then reduceWorld with identical semantics.
 127    * The acting identity must exist and hold the role the scenario is played in (state.role).
 128    * Accepted commands are appended to the log; denials are appended to the audit log; every attempt
 129    * (including rejected ones) is appended to the attempt log.
 130    */
 131   handle(input: unknown, actor: unknown): ServiceResult {
 132     const result = this.decide(input, actor)
 133     this.recordAttempt('command', typeof actor === 'string' ? actor : null, input, null, result)
 134     return result
 135   }
 136 
 137   /** A request that failed before it became a command (unparseable or oversized body). Logged, changes nothing. */
 138   recordTransportReject(actor: unknown, status: number): void {
 139     this.recordAttempt('command', typeof actor === 'string' ? actor : null, null, null,
 140       { ok: false, code: 'invalid-command', state: this.state }, status)
 141   }
 142 
 143   /** A privileged control request that failed before it ran (unparseable or oversized body). Logged, changes nothing. */
 144   recordControlTransportReject(control: NonNullable<AttemptEntry['control']>, status: number): void {
 145     this.requireTest()
 146     this.recordAttempt('control', null, null, control, { ok: false, code: 'invalid-command', state: this.state }, status)
 147   }
 148 
 149   private decide(input: unknown, actor: unknown): ServiceResult {
 150     const identity = typeof actor === 'string' ? this.identities.get(actor) : undefined
 151     const reason: AuditEntry['reason'] | null = !identity
 152       ? 'unknown-actor'
 153       : identity.roles.includes(this.state.role)
 154         ? null
 155         : 'missing-role'
 156     if (reason) {
 157       const commandId = input && typeof input === 'object' && typeof (input as { id?: unknown }).id === 'string'
 158         ? (input as { id: string }).id
 159         : null
 160       this.auditLog.push(Object.freeze({ seq: this.auditLog.length + 1, actor: typeof actor === 'string' ? actor : null, commandId, reason }))
 161       return { ok: false, code: 'permission-denied', reason, state: this.state }
 162     }
 163     const result = reduceWorld(this.state, input)
 164     if (result.ok && !result.replayed) {
 165       this.log.push(result.state.history[result.state.history.length - 1])
 166       this.state = result.state
 167     }
 168     return result
 169   }
 170 
 171   private recordAttempt(kind: AttemptEntry['kind'], actor: string | null, input: unknown, control: AttemptEntry['control'],
 172     result: ServiceResult, status: number = statusFor(result)): void {
 173     const entry: AttemptEntry = {
 174       seq: this.attemptLog.length + 1,
 175       kind,
 176       actor,
 177       input: input === undefined ? null : structuredClone(input),
 178       control,
 179       outcome: !result.ok ? 'rejected' : result.replayed ? 'replayed' : 'accepted',
 180       code: result.ok ? null : result.code,
 181       reason: !result.ok && result.code === 'permission-denied' ? result.reason : null,
 182       status,
 183       state: structuredClone(result.state),
 184     }
 185     this.attemptLog.push(Object.freeze(entry))
 186   }
 187 
 188   /** Rebuild from the log alone. Must equal `current` (determinism check). */
 189   rebuild(): WorldResult {
 190     return replayWorld(this.log)
 191   }
 192 
 193   // ---- privileged controls: isolated test service only ----
 194 
 195   /** Return to the initial world with an empty log. Writes no state other than the initial world. */
 196   testReset(): WorldState {
 197     this.requireTest()
 198     this.state = createWorld()
 199     this.log.length = 0
 200     this.recordAttempt('control', null, null, 'reset', { ok: true, state: this.state, replayed: false })
 201     return this.state
 202   }
 203 
 204   /** Load a fixture by replaying ordinary commands, as the local test identity, from a fresh world. All-or-nothing. */
 205   testLoadFixture(commands: readonly unknown[]): ServiceResult {
 206     this.requireTest()
 207     const result = this.loadFixture(commands)
 208     this.recordAttempt('control', null, commands, 'fixture', result)
 209     return result
 210   }
 211 
 212   private loadFixture(commands: readonly unknown[]): ServiceResult {
 213     if (!Array.isArray(commands)) return { ok: false, code: 'invalid-command', state: this.state }
 214     const trial = new WorldService('test', [...this.identities.values()])
 215     for (const command of commands) {
 216       const result = trial.handle(command, LOCAL_TEST_IDENTITY.id)
 217       if (!result.ok) return { ...result, state: this.state }
 218     }
 219     this.state = trial.state
 220     this.log.length = 0
 221     this.log.push(...trial.log)
 222     return { ok: true, state: this.state, replayed: false }
 223   }
 224 
 225   testGoto(stage: unknown): ServiceResult {
 226     this.requireTest()
 227     const result: ServiceResult = typeof stage !== 'string' || !Object.prototype.hasOwnProperty.call(GOTO_PATH, stage)
 228       ? { ok: false, code: 'invalid-command', state: this.state }
 229       : this.loadFixture(GOTO_PATH[stage as Stage])
 230     this.recordAttempt('control', null, stage, 'goto', result)
 231     return result
 232   }
 233 
 234   private requireTest(): void {
 235     if (this.mode !== 'test') throw new PrivilegedControlRefused()
 236   }
 237 }

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
import sys,io,os,builtins,unittest,types,tempfile
from unittest.mock import patch
sys.path.insert(0,os.path.abspath('tools'))
import check_completion as cc
real_open=builtins.open
files={}
class Buffer(io.BytesIO):
    def __init__(self,path,mode):
        self.path=path;self.mode=mode
        if 'r' in mode and path not in files: raise FileNotFoundError(path)
        super().__init__(files.get(path,b'') if 'r' in mode else b'')
    def close(self):
        if not self.closed and any(x in self.mode for x in 'wa+'): files[self.path]=self.getvalue()
        super().close()
def virtual_open(path,mode='r',encoding=None,**kw):
    p=os.fspath(path)
    if p.startswith('memtmp'):
        b=Buffer(p,mode)
        return b if 'b' in mode else io.TextIOWrapper(b,encoding=encoding or 'utf-8')
    return real_open(path,mode,encoding=encoding,**kw)
source=real_open('tools/test_check_completion.py',encoding='utf-8').read()
m=types.ModuleType('review_tests');m.__file__=os.path.abspath('tools/test_check_completion.py');sys.modules[m.__name__]=m
exec(compile(source,m.__file__,'exec'),m.__dict__)
with patch('tempfile.mkdtemp',return_value='memtmp'),patch('builtins.open',side_effect=virtual_open):
    result=unittest.TextTestRunner(verbosity=1).run(unittest.defaultTestLoader.loadTestsFromModule(m))
    import forgery_controls
    code=forgery_controls.main(['forgery_controls.py','receipts/phase4'])
    print('IN_MEMORY_FORGERY_EXIT',code)
print('NO_FILES_WRITTEN',len(files),'virtual files')
sys.exit(0 if result.wasSuccessful() and code==0 else 1)
'@ | python -B -" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 442ms:
.........................
----------------------------------------------------------------------
Ran 25 tests in 0.031s

OK
PASS original smoke record accepted
PASS original negative record accepted
PASS F8 declared action changed, record rebound to the new file: rejected
PASS F9 fabricated intermediate state: rejected
PASS F10 rejected attempt missing from service evidence: rejected
PASS F11 goto, hidden rejected reflect, second goto, then the run's actions: rejected
PASS F12 a rejected privileged control (malformed /test/reset) logged after setup: rejected
PASS F13 an attempt between the client launch and its setup: rejected
FORGERY CONTROLS: PASS
IN_MEMORY_FORGERY_EXIT 0
NO_FILES_WRITTEN 21 virtual files

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
import sys,os,json,copy,hashlib,io
from unittest.mock import patch
sys.path.insert(0,os.path.abspath('tools'))
import check_completion as cc
run=json.load(open('client/harness/runs/p4-smoke.json'))
rec=json.load(open('receipts/phase4/p4-smoke.record.json'))
ev=json.load(open('receipts/phase4/p4-smoke.service-evidence.json'))
run['assertions'].append({'after_action':1,'response':'state','equals':{'stage':'invented-stage'}})
rec['responses'][0]['state']={'stage':'invented-stage'}
rec['results'].append({'assertion':run['assertions'][-1],'actual':{'stage':'invented-stage'},'passed':True})
rec['assertions_run']+=1;rec['assertions_passed']+=1
raw=json.dumps(run).encode();rec['run_file_sha256']=hashlib.sha256(raw).hexdigest()
mem={'mem.run':raw,'mem.rec':json.dumps(rec).encode(),'mem.ev':json.dumps(ev).encode()}
def op(p,mode='r',**kw):
    v=mem[p];return io.BytesIO(v) if 'b' in mode else io.StringIO(v.decode())
with patch('builtins.open',side_effect=op):
    print('FORGED_RESPONSE_STATE_PROBLEMS',cc.check('mem.run','mem.rec','mem.ev',client_exit=0,attempts_before=0))
print('SERVICE_STATE_AFTER_ACTION_1',ev['attempts'][1]['state']['stage'])
print('CLIENT_RESPONSE_KEYS',list(json.load(open('receipts/phase4/p4-smoke.record.json'))['responses'][0]))
'@ | python -B -" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 357ms:
FORGED_RESPONSE_STATE_PROBLEMS []
SERVICE_STATE_AFTER_ACTION_1 consequence
CLIENT_RESPONSE_KEYS ['code', 'reason', 'replayed', 'status']

codex
Both original P4 blockers pass their targeted checks. I found a separate false acceptance: a forged record can assert an invented response field, and the checker accepts it against unchanged service evidence. I’m checking the scope of that gap before assigning severity.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths=@('"'client/core/service_client.gd','client/core/rw_types.gd','client/core/http_json.gd','client/core/boot.gd','tools/check_types.py','D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema/gen-gdscript.ts','client/tests/test_rw_types.gd','client/tests_control/test_must_fail.gd','client/harness/runs/control-wrong-assertion.json','tools/parse_check.ps1','tools/install_templates.ps1'); foreach("'$p in $paths){Write-Output ('"'FILE '+"'$p);$n=0;Get-Content -LiteralPath $p | ForEach-Object {$n++;'"'{0,4} {1}' -f "'$n,$_}}' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 330ms:
FILE client/core/service_client.gd
   1 class_name RWServiceClient
   2 extends Node
   3 ## Talks to the world service. Sends commands; reads state. Never computes or stores a rule outcome.
   4 ## The displayed state is always the last state the service returned.
   5 
   6 signal state_changed(state: Dictionary)
   7 
   8 var base_url := "http://127.0.0.1:8787"
   9 var state: Dictionary = {}
  10 
  11 
  12 func _init(url: String = "") -> void:
  13 	if url != "":
  14 		base_url = url
  15 
  16 
  17 func refresh() -> Dictionary:
  18 	var r: Dictionary = await RWHttp.get_json(self, base_url + "/world")
  19 	if r.ok and typeof(r.body) == TYPE_DICTIONARY and RWTypes.is_world_state(r.body.get("state")):
  20 		_accept(r.body.state)
  21 	return r
  22 
  23 
  24 ## Acting identity sent with every command. The service decides whether it may act; the client does not.
  25 var actor := RWTypes.LOCAL_TEST_IDENTITY_ID
  26 
  27 
  28 ## Sends one command built with RWTypes. Returns the service response unchanged.
  29 ## `as_actor` overrides the identity for one call (negative tests only); "" sends no identity at all.
  30 func send(command: Dictionary, as_actor: Variant = null) -> Dictionary:
  31 	var who: String = actor if as_actor == null else String(as_actor)
  32 	var headers := PackedStringArray()
  33 	if who != "":
  34 		headers.append("%s: %s" % [RWTypes.ACTOR_HEADER, who])
  35 	var r: Dictionary = await RWHttp.request(self, HTTPClient.METHOD_POST, base_url + "/command", command, headers)
  36 	if typeof(r.body) == TYPE_DICTIONARY and RWTypes.is_world_state(r.body.get("state")):
  37 		_accept(r.body.state)
  38 	return r
  39 
  40 
  41 func health() -> Dictionary:
  42 	return await RWHttp.get_json(self, base_url + "/health")
  43 
  44 
  45 func revision() -> int:
  46 	return int(state.get("revision", 0))
  47 
  48 
  49 func _accept(next: Dictionary) -> void:
  50 	state = next
  51 	state_changed.emit(state)
FILE client/core/rw_types.gd
   1 # GENERATED from apps/web/src/lib/restoration-world/schema/world.schema.json. Do not edit.
   2 # Values only. Rules live in the service (scenario.ts); the client owns none.
   3 class_name RWTypes
   4 extends RefCounted
   5 
   6 const SCHEMA_SHA256 := "feac1a6184467e095433fef965d8427123410e2e9554458a4a0b2fa29ba71c05"
   7 const SCHEMA_VERSION := 1
   8 const ACTOR_HEADER := "x-rw-actor"
   9 const LOCAL_TEST_IDENTITY_ID := "local-test-identity"
  10 
  11 const STAGE_BRIEFING := "briefing"
  12 const STAGE_CONSEQUENCE := "consequence"
  13 const STAGE_REFLECTED := "reflected"
  14 const STAGE_COMPLETE := "complete"
  15 const STAGE_ALL: Array[String] = ["briefing", "consequence", "reflected", "complete"]
  16 
  17 const CHOICE_SEEK_SUPPORT := "seek-support"
  18 const CHOICE_RUSH_RESPONSE := "rush-response"
  19 const CHOICE_ALL: Array[String] = ["seek-support", "rush-response"]
  20 
  21 const COMMANDTYPE_DECIDE := "decide"
  22 const COMMANDTYPE_REFLECT := "reflect"
  23 const COMMANDTYPE_COMPLETE := "complete"
  24 const COMMANDTYPE_ALL: Array[String] = ["decide", "reflect", "complete"]
  25 
  26 const RESULTCODE_INVALID_COMMAND := "invalid-command"
  27 const RESULTCODE_ID_CONFLICT := "id-conflict"
  28 const RESULTCODE_STALE_REVISION := "stale-revision"
  29 const RESULTCODE_INVALID_STAGE := "invalid-stage"
  30 const RESULTCODE_ALL: Array[String] = ["invalid-command", "id-conflict", "stale-revision", "invalid-stage"]
  31 
  32 const SERVICECODE_PERMISSION_DENIED := "permission-denied"
  33 const SERVICECODE_ALL: Array[String] = ["permission-denied"]
  34 
  35 const DENIALREASON_UNKNOWN_ACTOR := "unknown-actor"
  36 const DENIALREASON_MISSING_ROLE := "missing-role"
  37 const DENIALREASON_ALL: Array[String] = ["unknown-actor", "missing-role"]
  38 
  39 const CONSEQUENCEKIND_SUPPORT_REQUESTED := "support-requested"
  40 const CONSEQUENCEKIND_WORK_STOPPED := "work-stopped"
  41 const CONSEQUENCEKIND_ALL: Array[String] = ["support-requested", "work-stopped"]
  42 
  43 const SERVICEMODE_LIVE := "live"
  44 const SERVICEMODE_TEST := "test"
  45 const SERVICEMODE_ALL: Array[String] = ["live", "test"]
  46 
  47 const WORLD_STATE_KEYS: Array[String] = ["schemaVersion", "scenarioVersion", "source", "role", "stage", "revision", "warehouse", "consequence", "progression", "professionalEvidence", "history"]
  48 
  49 static func decide(id: String, expected_revision: int, choice: String) -> Dictionary:
  50 	assert(CHOICE_ALL.has(choice))
  51 	return {"id": id, "expectedRevision": expected_revision, "type": COMMANDTYPE_DECIDE, "choice": choice}
  52 
  53 static func reflect(id: String, expected_revision: int) -> Dictionary:
  54 	return {"id": id, "expectedRevision": expected_revision, "type": COMMANDTYPE_REFLECT}
  55 
  56 static func complete(id: String, expected_revision: int) -> Dictionary:
  57 	return {"id": id, "expectedRevision": expected_revision, "type": COMMANDTYPE_COMPLETE}
  58 
  59 ## True when a state dictionary from the service has exactly the schema keys.
  60 static func is_world_state(value: Variant) -> bool:
  61 	if typeof(value) != TYPE_DICTIONARY:
  62 		return false
  63 	var keys: Array = (value as Dictionary).keys()
  64 	if keys.size() != WORLD_STATE_KEYS.size():
  65 		return false
  66 	for key in WORLD_STATE_KEYS:
  67 		if not (value as Dictionary).has(key):
  68 			return false
  69 	return STAGE_ALL.has(String((value as Dictionary)["stage"]))
FILE client/core/http_json.gd
   1 class_name RWHttp
   2 extends RefCounted
   3 ## Minimal JSON-over-HTTP helper. Returns {"status": int, "body": Variant, "ok": bool}.
   4 ## status 0 means the request could not be made or completed.
   5 
   6 
   7 static func request(owner: Node, method: HTTPClient.Method, url: String, body: Variant = null,
   8 		extra_headers: PackedStringArray = PackedStringArray()) -> Dictionary:
   9 	var http := HTTPRequest.new()
  10 	http.timeout = 10.0
  11 	owner.add_child(http)
  12 	var headers := PackedStringArray(["content-type: application/json", "accept: application/json"])
  13 	headers.append_array(extra_headers)
  14 	var data := "" if body == null else JSON.stringify(body)
  15 	var err := http.request(url, headers, method, data)
  16 	if err != OK:
  17 		http.queue_free()
  18 		return {"status": 0, "body": null, "ok": false, "error": err}
  19 	var res: Array = await http.request_completed
  20 	http.queue_free()
  21 	if int(res[0]) != HTTPRequest.RESULT_SUCCESS:
  22 		return {"status": 0, "body": null, "ok": false, "error": int(res[0])}
  23 	var text := (res[3] as PackedByteArray).get_string_from_utf8()
  24 	var parsed: Variant = JSON.parse_string(text) if text != "" else null
  25 	return {"status": int(res[1]), "body": parsed, "ok": int(res[1]) >= 200 and int(res[1]) < 300}
  26 
  27 
  28 static func get_json(owner: Node, url: String) -> Dictionary:
  29 	return await request(owner, HTTPClient.METHOD_GET, url)
  30 
  31 
  32 static func post_json(owner: Node, url: String, body: Variant) -> Dictionary:
  33 	return await request(owner, HTTPClient.METHOD_POST, url, body)
FILE client/core/boot.gd
   1 extends Node
   2 ## Autoload "Boot".
   3 ## - Attaches the DebugConsole ONLY in a debug build AND only if its script exists. Player exports exclude
   4 ##   res://debug/ entirely (export_presets.cfg), so in a player build there is nothing to load.
   5 ## - Routes harness entry points from user command-line args (after "--"):
   6 ##     --rw-probe=<out.json>   exported-client smoke probe (observe only)
   7 ##     --rw-bench=<out.json>   live performance benchmark
   8 ##     --rw-run=<run.json> --rw-record=<out.json>   scripted run (debug builds only; lives in res://debug/)
   9 
  10 const DEBUG_DIR := "res://debug/"
  11 const DEBUG_CONSOLE_SCRIPT := DEBUG_DIR + "debug_console.gd"
  12 const RUN_EXECUTOR_SCRIPT := DEBUG_DIR + "run_executor.gd"
  13 
  14 var debug_console: Node = null
  15 
  16 
  17 func _ready() -> void:
  18 	if OS.is_debug_build() and ResourceLoader.exists(DEBUG_CONSOLE_SCRIPT):
  19 		debug_console = (load(DEBUG_CONSOLE_SCRIPT) as GDScript).new()
  20 		debug_console.name = "DebugConsole"
  21 		get_tree().root.add_child.call_deferred(debug_console)
  22 
  23 	var probe_out := user_arg("--rw-probe=")
  24 	if probe_out != "":
  25 		var probe: Node = preload("res://harness/probe.gd").new()
  26 		add_child(probe)
  27 		probe.call_deferred("run", probe_out)
  28 		return
  29 
  30 	var bench_out := user_arg("--rw-bench=")
  31 	if bench_out != "":
  32 		var bench: Node = preload("res://harness/benchmark.gd").new()
  33 		add_child(bench)
  34 		bench.call_deferred("run", bench_out)
  35 		return
  36 
  37 	var run_file := user_arg("--rw-run=")
  38 	if run_file != "":
  39 		if not (OS.is_debug_build() and ResourceLoader.exists(RUN_EXECUTOR_SCRIPT)):
  40 			push_error("scripted runs need a debug harness build")
  41 			get_tree().quit(3)
  42 			return
  43 		var executor: Node = (load(RUN_EXECUTOR_SCRIPT) as GDScript).new()
  44 		add_child(executor)
  45 		executor.call_deferred("run", run_file, user_arg("--rw-record="))
  46 
  47 
  48 static func user_arg(prefix: String) -> String:
  49 	for a in OS.get_cmdline_user_args():
  50 		if a.begins_with(prefix):
  51 			return a.substr(prefix.length())
  52 	return ""
FILE tools/check_types.py
   1 """Fail if client/core/rw_types.gd differs in ANY byte (line endings aside) from what the generator produces
   2 now from world.schema.json and the service constants. Comparing the whole file, not just the embedded
   3 schema hash, catches a hand-edited value even when the hash line is untouched (review P1 finding 4).
   4 
   5 Usage: python tools/check_types.py [--service-dir D:\\ug-wt-rw-service]"""
   6 import argparse
   7 import os
   8 import subprocess
   9 import sys
  10 import tempfile
  11 
  12 ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
  13 
  14 
  15 def main():
  16     ap = argparse.ArgumentParser()
  17     ap.add_argument("--service-dir", default=r"D:\ug-wt-rw-service")
  18     ap.add_argument("--types", default=os.path.join(ROOT, "client", "core", "rw_types.gd"),
  19                     help="file to check (the control run points this at a edited copy)")
  20     a = ap.parse_args()
  21     web = os.path.join(a.service_dir, "apps", "web")
  22     fd, fresh = tempfile.mkstemp(suffix=".gd")
  23     os.close(fd)
  24     try:
  25         r = subprocess.run([os.path.join(web, "node_modules", ".bin", "tsx.cmd"), "src/lib/restoration-world/schema/gen-gdscript.ts", fresh],
  26                            cwd=web, capture_output=True, text=True, timeout=120)
  27         if r.returncode != 0:
  28             print("GENERATOR FAILED:", r.stderr[-1000:])
  29             return 1
  30         want = open(fresh, encoding="utf-8").read().replace("\r\n", "\n")
  31     finally:
  32         os.remove(fresh)
  33     have = open(a.types, encoding="utf-8").read().replace("\r\n", "\n")
  34     if have != want:
  35         for i, (x, y) in enumerate(zip(have.splitlines(), want.splitlines()), 1):
  36             if x != y:
  37                 print(f"STALE TYPES at line {i}:\n  have: {x}\n  want: {y}")
  38                 break
  39         else:
  40             print("STALE TYPES: line count differs")
  41         return 1
  42     print("TYPES CURRENT: rw_types.gd matches a fresh generation byte for byte")
  43     return 0
  44 
  45 
  46 if __name__ == "__main__":
  47     sys.exit(main())
FILE D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema/gen-gdscript.ts
   1 /**
   2  * Generate GDScript wire types from world.schema.json.
   3  *   tsx src/lib/restoration-world/schema/gen-gdscript.ts <out.gd>
   4  * The output carries the schema's SHA-256. The Godot client's check fails if the two differ (stale types).
   5  * Values only: no rules are generated. The client uses these to build commands and read state.
   6  */
   7 import { createHash } from 'node:crypto'
   8 import { readFileSync, writeFileSync } from 'node:fs'
   9 import { dirname, join } from 'node:path'
  10 import { fileURLToPath } from 'node:url'
  11 import { ACTOR_HEADER } from '../service/http-server'
  12 import { LOCAL_TEST_IDENTITY } from '../service/world-service'
  13 
  14 const here = dirname(fileURLToPath(import.meta.url))
  15 const schemaPath = join(here, 'world.schema.json')
  16 
  17 export function schemaSha256(text: string): string {
  18   // Normalise line endings so the hash is the same on Windows and Linux checkouts.
  19   return createHash('sha256').update(text.replace(/\r\n/g, '\n'), 'utf8').digest('hex')
  20 }
  21 
  22 function constName(value: string): string {
  23   return value.toUpperCase().replace(/[^A-Z0-9]+/g, '_')
  24 }
  25 
  26 export function generate(schemaText: string): string {
  27   const schema = JSON.parse(schemaText) as { $defs: Record<string, { enum?: unknown[]; required?: string[] }> }
  28   const defs = schema.$defs
  29   const lines: string[] = []
  30   lines.push('# GENERATED from apps/web/src/lib/restoration-world/schema/world.schema.json. Do not edit.')
  31   lines.push('# Values only. Rules live in the service (scenario.ts); the client owns none.')
  32   lines.push('class_name RWTypes')
  33   lines.push('extends RefCounted')
  34   lines.push('')
  35   lines.push(`const SCHEMA_SHA256 := "${schemaSha256(schemaText)}"`)
  36   lines.push('const SCHEMA_VERSION := 1')
  37   lines.push(`const ACTOR_HEADER := "${ACTOR_HEADER}"`)
  38   lines.push(`const LOCAL_TEST_IDENTITY_ID := "${LOCAL_TEST_IDENTITY.id}"`)
  39   lines.push('')
  40   for (const name of ['Stage', 'Choice', 'CommandType', 'ResultCode', 'ServiceCode', 'DenialReason', 'ConsequenceKind', 'ServiceMode']) {
  41     const values = (defs[name].enum ?? []) as string[]
  42     for (const value of values) lines.push(`const ${constName(name)}_${constName(value)} := "${value}"`)
  43     lines.push(`const ${constName(name)}_ALL: Array[String] = [${values.map(v => `"${v}"`).join(', ')}]`)
  44     lines.push('')
  45   }
  46   const required = (defs.WorldState.required ?? []) as string[]
  47   lines.push(`const WORLD_STATE_KEYS: Array[String] = [${required.map(v => `"${v}"`).join(', ')}]`)
  48   lines.push('')
  49   lines.push('static func decide(id: String, expected_revision: int, choice: String) -> Dictionary:')
  50   lines.push('\tassert(CHOICE_ALL.has(choice))')
  51   lines.push('\treturn {"id": id, "expectedRevision": expected_revision, "type": COMMANDTYPE_DECIDE, "choice": choice}')
  52   lines.push('')
  53   lines.push('static func reflect(id: String, expected_revision: int) -> Dictionary:')
  54   lines.push('\treturn {"id": id, "expectedRevision": expected_revision, "type": COMMANDTYPE_REFLECT}')
  55   lines.push('')
  56   lines.push('static func complete(id: String, expected_revision: int) -> Dictionary:')
  57   lines.push('\treturn {"id": id, "expectedRevision": expected_revision, "type": COMMANDTYPE_COMPLETE}')
  58   lines.push('')
  59   lines.push('## True when a state dictionary from the service has exactly the schema keys.')
  60   lines.push('static func is_world_state(value: Variant) -> bool:')
  61   lines.push('\tif typeof(value) != TYPE_DICTIONARY:')
  62   lines.push('\t\treturn false')
  63   lines.push('\tvar keys: Array = (value as Dictionary).keys()')
  64   lines.push('\tif keys.size() != WORLD_STATE_KEYS.size():')
  65   lines.push('\t\treturn false')
  66   lines.push('\tfor key in WORLD_STATE_KEYS:')
  67   lines.push('\t\tif not (value as Dictionary).has(key):')
  68   lines.push('\t\t\treturn false')
  69   lines.push('\treturn STAGE_ALL.has(String((value as Dictionary)["stage"]))')
  70   lines.push('')
  71   return lines.join('\n')
  72 }
  73 
  74 if (process.argv[1] && fileURLToPath(import.meta.url) === process.argv[1]) {
  75   const out = process.argv[2]
  76   if (!out) {
  77     process.stderr.write('usage: gen-gdscript.ts <out.gd>\n')
  78     process.exit(2)
  79   }
  80   writeFileSync(out, generate(readFileSync(schemaPath, 'utf8')), 'utf8')
  81   process.stdout.write(`wrote ${out}\n`)
  82 }
FILE client/tests/test_rw_types.gd
   1 extends GdUnitTestSuite
   2 ## Client-side unit tests. The client owns no rules, so these test wire-shape helpers only.
   3 
   4 
   5 func test_decide_builds_exact_wire_shape() -> void:
   6 	var c := RWTypes.decide("a1", 3, RWTypes.CHOICE_SEEK_SUPPORT)
   7 	assert_dict(c).is_equal({"id": "a1", "expectedRevision": 3, "type": "decide", "choice": "seek-support"})
   8 
   9 
  10 func test_reflect_and_complete_have_no_extra_keys() -> void:
  11 	assert_array(RWTypes.reflect("r", 1).keys()).contains_exactly_in_any_order(["id", "expectedRevision", "type"])
  12 	assert_array(RWTypes.complete("c", 2).keys()).contains_exactly_in_any_order(["id", "expectedRevision", "type"])
  13 
  14 
  15 func test_is_world_state_accepts_exact_keys_only() -> void:
  16 	var s := {}
  17 	for k in RWTypes.WORLD_STATE_KEYS:
  18 		s[k] = null
  19 	s["stage"] = RWTypes.STAGE_BRIEFING
  20 	assert_bool(RWTypes.is_world_state(s)).is_true()
  21 	var extra := s.duplicate()
  22 	extra["score"] = 99
  23 	assert_bool(RWTypes.is_world_state(extra)).is_false()
  24 	var missing := s.duplicate()
  25 	missing.erase("revision")
  26 	assert_bool(RWTypes.is_world_state(missing)).is_false()
  27 	var bad_stage := s.duplicate()
  28 	bad_stage["stage"] = "teleported"
  29 	assert_bool(RWTypes.is_world_state(bad_stage)).is_false()
  30 	assert_bool(RWTypes.is_world_state("not a dict")).is_false()
  31 
  32 
  33 func test_schema_hash_is_present() -> void:
  34 	assert_int(RWTypes.SCHEMA_SHA256.length()).is_equal(64)
  35 
  36 
  37 func test_service_client_does_not_accept_non_state() -> void:
  38 	var client := auto_free(RWServiceClient.new()) as RWServiceClient
  39 	assert_dict(client.state).is_empty()
  40 	assert_int(client.revision()).is_equal(0)
FILE client/tests_control/test_must_fail.gd
   1 extends GdUnitTestSuite
   2 ## CONTROL suite: this test is deliberately wrong. phase4_check runs it and REQUIRES gdUnit4 to report a
   3 ## failure, proving the test runner can fail. It is never part of the real suite (res://tests).
   4 
   5 
   6 func test_control_deliberately_fails() -> void:
   7 	assert_int(1 + 1).is_equal(3)
FILE client/harness/runs/control-wrong-assertion.json
   1 {
   2   "run_id": "control-wrong-assertion",
   3   "purpose": "CONTROL (must be REJECTED): one assertion is deliberately wrong. Proves the runner rejects a failing run.",
   4   "setup": {"goto": "briefing"},
   5   "actions": [{"type": "decide", "choice": "rush-response"}],
   6   "assertions": [{"after_action": 1, "path": "warehouse.availableCapacity", "equals": 60}],
   7   "checkpoints": [{"name": "end", "after_action": 1}]
   8 }
FILE tools/parse_check.ps1
   1 # Parse-check every GDScript file in the client (excluding third-party addons). Exit 1 on any error.
   2 # -Client lets the control run point this at a throwaway project containing a deliberately broken script.
   3 param([string]$Client = '')
   4 $root = Split-Path -Parent $PSScriptRoot
   5 $client = if ($Client) { $Client } else { Join-Path $root 'client' }
   6 # Normalise to the long path so res:// paths are computed correctly (temp folders can arrive as 8.3 short names).
   7 $client = (Get-Item -LiteralPath $client).FullName.TrimEnd('\')
   8 $fail = 0
   9 Get-ChildItem -Path $client -Recurse -Filter *.gd | Where-Object { $_.FullName -notmatch '\\addons\\|\\\.godot\\' } | ForEach-Object {
  10   $res = 'res://' + ($_.FullName.Substring($client.Length + 1) -replace '\\', '/')
  11   $out = & godot_console --headless --path $client --check-only --script $res 2>&1 | Out-String
  12   if ($LASTEXITCODE -ne 0 -or $out -match 'SCRIPT ERROR|Parse Error|ERROR:') {
  13     $fail++
  14     Write-Output "FAIL $res"
  15     Write-Output ($out -split "`n" | Select-String 'ERROR|Error' | Select-Object -First 5 | Out-String)
  16   } else {
  17     Write-Output "ok   $res"
  18   }
  19 }
  20 if ($fail -gt 0) { Write-Output "PARSE CHECK: $fail FAILED"; exit 1 } else { Write-Output 'PARSE CHECK: ALL OK'; exit 0 }
FILE tools/install_templates.ps1
   1 # Verify and install the official Godot 4.7.2 export templates (free, from godotengine/godot GitHub releases).
   2 # Refuses to install unless the SHA-512 matches the value published in that release's SHA512-SUMS.txt.
   3 $ErrorActionPreference = 'Stop'
   4 $dir = 'C:\Users\Disaster Recovery 4\Tools\godot-templates-4.7.2'
   5 $tpz = Join-Path $dir 'Godot_v4.7.2-stable_export_templates.tpz'
   6 $sums = Get-Content (Join-Path $dir 'SHA512-SUMS.txt')
   7 $line = $sums | Where-Object { $_ -match '\sGodot_v4\.7\.2-stable_export_templates\.tpz$' }
   8 if (-not $line) { throw 'published checksum line not found' }
   9 $expected = ($line -split '\s+')[0].ToLower()
  10 $actual = (Get-FileHash -Algorithm SHA512 $tpz).Hash.ToLower()
  11 "expected $expected"
  12 "actual   $actual"
  13 if ($expected -ne $actual) { throw 'SHA-512 MISMATCH: not installing' }
  14 $dest = Join-Path $env:APPDATA 'Godot\export_templates\4.7.2.stable'
  15 New-Item -ItemType Directory -Force $dest | Out-Null
  16 $tmp = Join-Path $dir 'unpacked'
  17 if (Test-Path $tmp) { Remove-Item -Recurse -Force $tmp }
  18 Add-Type -AssemblyName System.IO.Compression.FileSystem
  19 [System.IO.Compression.ZipFile]::ExtractToDirectory($tpz, $tmp)
  20 Copy-Item -Path (Join-Path $tmp 'templates\*') -Destination $dest -Recurse -Force
  21 Remove-Item -Recurse -Force $tmp
  22 "installed to $dest"
  23 Get-ChildItem $dest -Filter 'windows*' | Select-Object Name, Length | Format-Table -AutoSize | Out-String
  24 'TEMPLATES OK'

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths=@('"'receipts/phase4/export-check.json','receipts/phase4/bench-selftest.json','tools/bench_config.json','client/harness/benchmark.gd','tools/bench.py','tools/export_check.py','client/debug/debug_console.gd');foreach("'$p in $paths){Write-Output ('"'FILE '+"'$p);$n=0;Get-Content -LiteralPath $p | ForEach-Object {$n++;'"'{0,4} {1}' -f "'$n,$_}}' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 327ms:
FILE receipts/phase4/export-check.json
   1 {
   2   "godot": "4.7.2.stable.official.ed1daf0bf",
   3   "types_check": {
   4     "ok": true,
   5     "output": "TYPES CURRENT: rw_types.gd matches a fresh generation byte for byte"
   6   },
   7   "player": {
   8     "exe_sha256": "d34d36f3be1a6c49c56525ae86469b92e4f417ddf0b43cf00dd80c385c4b0562",
   9     "pck_sha256": "b8f7624427eb905e2f376f404d709afda7d3e48c7eb7ec54658fdd75c3a54eab",
  10     "scan": {
  11       "files_in_pack": 58,
  12       "forbidden_paths": [],
  13       "forbidden_strings": [],
  14       "clean": true
  15     },
  16     "probe": {
  17       "any_succeeded": false,
  18       "attempts": {
  19         "boot_holds_console": false,
  20         "console_node_present": false,
  21         "console_script_exists": false,
  22         "console_script_loads": false,
  23         "debug_build_flag": false,
  24         "debug_dir_exists": false,
  25         "run_executor_script_exists": false,
  26         "toggle_key_opened_console": false
  27       },
  28       "executable": "C:/Users/Disaster Recovery 4/restoration-world-r0/build/player/RestorationWorld.exe",
  29       "godot_version": "4.7.2-stable (official)",
  30       "ran": true,
  31       "exit": 0
  32     }
  33   },
  34   "debug": {
  35     "exe_sha256": "51498b72b3a237f882ebd7d1787f06a4bc1eaf0572daab93837adcfd3cfdc107",
  36     "pck_sha256": "9b9a607e0edb377fa4d50aa9dbd28c765babecfa1b64c6fefd6104ff38c2e0b5",
  37     "scan": {
  38       "files_in_pack": 65,
  39       "forbidden_paths": [
  40         "res://debug/debug_console.gd.remap",
  41         "res://debug/debug_console.gdc",
  42         "res://debug/run_executor.gd.remap",
  43         "res://debug/run_executor.gdc"
  44       ],
  45       "forbidden_strings": [],
  46       "clean": false
  47     },
  48     "probe": {
  49       "any_succeeded": true,
  50       "attempts": {
  51         "boot_holds_console": true,
  52         "console_node_present": true,
  53         "console_script_exists": true,
  54         "console_script_loads": true,
  55         "debug_build_flag": true,
  56         "debug_dir_exists": true,
  57         "run_executor_script_exists": true,
  58         "toggle_key_opened_console": true
  59       },
  60       "executable": "C:/Users/Disaster Recovery 4/restoration-world-r0/build/debug/RestorationWorld-debug.exe",
  61       "godot_version": "4.7.2-stable (official)",
  62       "ran": true,
  63       "exit": 1
  64     }
  65   },
  66   "checks": {
  67     "types_current_before_export": true,
  68     "player_scan_clean": true,
  69     "player_probe_ran": true,
  70     "player_probe_every_route_failed": true,
  71     "control_debug_scan_detects_console": true,
  72     "control_debug_probe_reaches_each_route": true
  73   },
  74   "verdict": "PASS"
  75 }
FILE receipts/phase4/bench-selftest.json
   1 {
   2   "avg_fps": 187.629090814079,
   3   "avg_frame_ms": 5.32966394316166,
   4   "duration_s": 30.0,
   5   "frames": 5630,
   6   "max_frame_ms": 113.288,
   7   "measured_s": 30.006008,
   8   "method": "live wall-clock frame times (Time.get_ticks_usec per frame), vsync off, uncapped",
   9   "one_percent_low_fps": 112.906165072775,
  10   "p99_frame_ms": 6.955,
  11   "scene": "res://harness/bench_scene.tscn",
  12   "scene_verified_running": true,
  13   "settings": {
  14     "adapter": "NVIDIA GeForce GTX 1050",
  15     "debug_build": false,
  16     "driver": "vulkan",
  17     "godot_version": "4.7.2-stable (official)",
  18     "renderer": "forward_plus",
  19     "resolution": "1920x1080",
  20     "vsync": "disabled"
  21   },
  22   "stall_threshold_ms": 100.0,
  23   "stalls": 1,
  24   "warmup_s": 10.0,
  25   "thresholds_stated_in_advance": {
  26     "avg_fps_min": 60,
  27     "one_percent_low_fps_min": 45,
  28     "stall_threshold_ms": 100,
  29     "allowed_stalls": null
  30   },
  31   "evaluation": {
  32     "mode": "record-only (before L22)",
  33     "would_pass": {
  34       "avg_fps": true,
  35       "one_percent_low_fps": true
  36     }
  37   }
  38 }
FILE tools/bench_config.json
   1 {
   2   "source": "LEVEL_MANIFEST v0.5, PRF-22 (proposed; pending founder confirmation)",
   3   "pass_condition_applies_from": "L22",
   4   "before_L22": "record-only: numbers are recorded, never used as a pass or fail",
   5   "settings": {"width": 1920, "height": 1080, "vsync": "disabled", "fps_cap": "none", "build": "exported player (release)", "warmup_s": 60, "duration_s": 300},
   6   "settings_note": "Quality presets (PRF-22 'medium') do not exist yet; they are L22 work. Until then the project's default render settings are used and every applied setting is recorded in each report.",
   7   "thresholds": {"avg_fps_min": 60, "one_percent_low_fps_min": 45, "stall_threshold_ms": 100, "allowed_stalls": null},
   8   "open": "allowed_stalls is not yet stated; founder to confirm with PRF-22 (review D3 note 5)"
   9 }
FILE client/harness/benchmark.gd
   1 extends Node
   2 ## Live wall-clock performance benchmark (not Movie Maker). Settings are fixed in advance and
   3 ## recorded with the result. Pass/fail is NOT decided here: tools/bench.py compares against the
   4 ## thresholds stated in tools/bench_config.json (record-only until L22, per LEVEL_MANIFEST PRF-22).
   5 ##
   6 ## Args: --rw-bench=<out.json> [--rw-bench-scene=<res path>] [--rw-bench-warmup=60] [--rw-bench-duration=300]
   7 ##       [--rw-bench-stall-ms=100] [--rw-bench-width=1920 --rw-bench-height=1080]
   8 
   9 const DEFAULT_SCENE := "res://harness/bench_scene.tscn"
  10 
  11 var _out := ""
  12 var _warmup_s := 60.0
  13 var _duration_s := 300.0
  14 var _stall_ms := 100.0
  15 var _started_us := 0
  16 var _last_us := 0
  17 var _frames_ms: PackedFloat64Array = PackedFloat64Array()
  18 var _measuring := false
  19 var _done := false
  20 var _scene_path := ""
  21 var _scene_verified := false
  22 
  23 
  24 func run(out_path: String) -> void:
  25 	_out = out_path
  26 	var boot: GDScript = load("res://core/boot.gd")
  27 	_warmup_s = float(_arg(boot, "--rw-bench-warmup=", "60"))
  28 	_duration_s = float(_arg(boot, "--rw-bench-duration=", "300"))
  29 	_stall_ms = float(_arg(boot, "--rw-bench-stall-ms=", "100"))
  30 	var w := int(_arg(boot, "--rw-bench-width=", "1920"))
  31 	var h := int(_arg(boot, "--rw-bench-height=", "1080"))
  32 	DisplayServer.window_set_vsync_mode(DisplayServer.VSYNC_DISABLED)
  33 	Engine.max_fps = 0
  34 	DisplayServer.window_set_size(Vector2i(w, h))
  35 	_scene_path = _arg(boot, "--rw-bench-scene=", DEFAULT_SCENE)
  36 	# Refuse to measure anything but the requested scene (review P1 finding 3).
  37 	if not ResourceLoader.exists(_scene_path):
  38 		_error("benchmark scene not found: %s" % _scene_path)
  39 		return
  40 	var err := get_tree().change_scene_to_file(_scene_path)
  41 	if err != OK:
  42 		_error("benchmark scene failed to load: %s (error %d)" % [_scene_path, err])
  43 		return
  44 	_started_us = Time.get_ticks_usec()
  45 	_last_us = _started_us
  46 	process_priority = -1000
  47 
  48 
  49 func _process(_delta: float) -> void:
  50 	if _out == "" or _done:
  51 		return
  52 	var now := Time.get_ticks_usec()
  53 	var elapsed_s := float(now - _started_us) / 1_000_000.0
  54 	if not _scene_verified:
  55 		var current := get_tree().current_scene
  56 		if current != null:
  57 			if current.scene_file_path != _scene_path:
  58 				_error("running scene %s is not the requested %s" % [current.scene_file_path, _scene_path])
  59 				return
  60 			_scene_verified = true
  61 		elif elapsed_s > 10.0:
  62 			_error("benchmark scene never became current: %s" % _scene_path)
  63 			return
  64 	if not _measuring:
  65 		if not _scene_verified:
  66 			_last_us = now
  67 			return
  68 		if elapsed_s >= _warmup_s:
  69 			_measuring = true
  70 			_started_us = now
  71 		_last_us = now
  72 		return
  73 	_frames_ms.append(float(now - _last_us) / 1000.0)
  74 	_last_us = now
  75 	if elapsed_s >= _duration_s:
  76 		_finish(elapsed_s)
  77 
  78 
  79 func _finish(measured_s: float) -> void:
  80 	_done = true
  81 	var sorted := _frames_ms.duplicate()
  82 	sorted.sort()
  83 	var n := sorted.size()
  84 	var total_ms := 0.0
  85 	for v in sorted:
  86 		total_ms += v
  87 	var worst_count := maxi(1, int(ceil(n * 0.01)))
  88 	var worst_total := 0.0
  89 	for i in range(n - worst_count, n):
  90 		worst_total += sorted[i]
  91 	var stalls := 0
  92 	for v in sorted:
  93 		if v > _stall_ms:
  94 			stalls += 1
  95 	var vp := get_viewport().get_visible_rect().size
  96 	var report := {
  97 		"method": "live wall-clock frame times (Time.get_ticks_usec per frame), vsync off, uncapped",
  98 		"scene": _scene_path,
  99 		"scene_verified_running": _scene_verified,
 100 		"warmup_s": _warmup_s,
 101 		"duration_s": _duration_s,
 102 		"measured_s": measured_s,
 103 		"frames": n,
 104 		"avg_fps": (n / (total_ms / 1000.0)) if total_ms > 0.0 else 0.0,
 105 		"avg_frame_ms": (total_ms / n) if n > 0 else 0.0,
 106 		"one_percent_low_fps": (1000.0 / (worst_total / worst_count)) if worst_total > 0.0 else 0.0,
 107 		"p99_frame_ms": sorted[clampi(int(ceil(n * 0.99)) - 1, 0, n - 1)] if n > 0 else 0.0,
 108 		"max_frame_ms": sorted[n - 1] if n > 0 else 0.0,
 109 		"stall_threshold_ms": _stall_ms,
 110 		"stalls": stalls,
 111 		"settings": {
 112 			"resolution": "%dx%d" % [int(vp.x), int(vp.y)],
 113 			"renderer": String(ProjectSettings.get_setting("rendering/renderer/rendering_method")),
 114 			"vsync": "disabled",
 115 			"debug_build": OS.is_debug_build(),
 116 			"adapter": RenderingServer.get_video_adapter_name(),
 117 			"driver": RenderingServer.get_current_rendering_driver_name(),
 118 			"godot_version": Engine.get_version_info().string,
 119 		},
 120 	}
 121 	var f := FileAccess.open(_out, FileAccess.WRITE)
 122 	f.store_string(JSON.stringify(report, "  "))
 123 	f.close()
 124 	get_tree().quit(0)
 125 
 126 
 127 func _error(reason: String) -> void:
 128 	_done = true
 129 	push_error(reason)
 130 	var f := FileAccess.open(_out, FileAccess.WRITE)
 131 	f.store_string(JSON.stringify({"error": reason, "scene": _scene_path}, "  "))
 132 	f.close()
 133 	get_tree().quit(4)
 134 
 135 
 136 static func _arg(boot: GDScript, prefix: String, fallback: String) -> String:
 137 	var v: String = boot.user_arg(prefix)
 138 	return v if v != "" else fallback
FILE tools/bench.py
   1 """Live performance benchmark wrapper (separate from filming; Movie Maker is never used for performance).
   2 
   3 Runs the EXPORTED PLAYER build in a real window (rendering is required), with the settings in
   4 tools/bench_config.json stated in advance, and records the result. Before L22 the result is record-only.
   5 
   6 Usage: python tools/bench.py [--warmup 60] [--duration 300] [--scene res://harness/bench_scene.tscn] [--label name]
   7 """
   8 import argparse
   9 import json
  10 import os
  11 import subprocess
  12 import sys
  13 
  14 ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
  15 EXE = os.path.join(ROOT, "build", "player", "RestorationWorld.exe")
  16 
  17 
  18 def evaluate(report, cfg):
  19     t = cfg["thresholds"]
  20     checks = {
  21         "avg_fps": report["avg_fps"] >= t["avg_fps_min"],
  22         "one_percent_low_fps": report["one_percent_low_fps"] >= t["one_percent_low_fps_min"],
  23     }
  24     if t.get("allowed_stalls") is not None:
  25         checks["stalls"] = report["stalls"] <= t["allowed_stalls"]
  26     return checks
  27 
  28 
  29 def main():
  30     cfg = json.load(open(os.path.join(ROOT, "tools", "bench_config.json"), encoding="utf-8"))
  31     s = cfg["settings"]
  32     ap = argparse.ArgumentParser()
  33     ap.add_argument("--warmup", type=float, default=s["warmup_s"])
  34     ap.add_argument("--duration", type=float, default=s["duration_s"])
  35     ap.add_argument("--scene", default="res://harness/bench_scene.tscn")
  36     ap.add_argument("--label", default="bench")
  37     ap.add_argument("--out", default=os.path.join(ROOT, "receipts", "phase4"))
  38     a = ap.parse_args()
  39     os.makedirs(a.out, exist_ok=True)
  40     report_path = os.path.join(a.out, f"{a.label}.json")
  41     if os.path.exists(report_path):
  42         os.remove(report_path)
  43     args = [EXE, "--", f"--rw-bench={report_path}", f"--rw-bench-scene={a.scene}", f"--rw-bench-warmup={a.warmup}",
  44             f"--rw-bench-duration={a.duration}", f"--rw-bench-stall-ms={cfg['thresholds']['stall_threshold_ms']}",
  45             f"--rw-bench-width={s['width']}", f"--rw-bench-height={s['height']}"]
  46     r = subprocess.run(args, capture_output=True, text=True, timeout=a.warmup + a.duration + 120)
  47     if r.returncode != 0 or not os.path.exists(report_path):
  48         detail = open(report_path, encoding="utf-8").read() if os.path.exists(report_path) else r.stderr[-1500:]
  49         print("BENCH FAILED TO RUN", r.returncode, detail)
  50         return 1
  51     report = json.load(open(report_path, encoding="utf-8"))
  52     if "error" in report or report.get("scene") != a.scene or report.get("scene_verified_running") is not True:
  53         print("BENCH REFUSED: did not measure the requested scene:", report.get("error", report.get("scene")))
  54         return 1
  55     report["thresholds_stated_in_advance"] = cfg["thresholds"]
  56     report["evaluation"] = {"mode": "record-only (before L22)", "would_pass": evaluate(report, cfg)}
  57     with open(report_path, "w", encoding="utf-8") as f:
  58         json.dump(report, f, indent=2)
  59     print(f"frames={report['frames']} avg_fps={report['avg_fps']:.1f} 1%low={report['one_percent_low_fps']:.1f} "
  60           f"p99={report['p99_frame_ms']:.2f}ms max={report['max_frame_ms']:.2f}ms stalls={report['stalls']} "
  61           f"adapter={report['settings']['adapter']} res={report['settings']['resolution']}")
  62     print("BENCH RECORDED (record-only):", report_path)
  63     return 0
  64 
  65 
  66 if __name__ == "__main__":
  67     sys.exit(main())
FILE tools/export_check.py
   1 """Phase 4 export check: build both presets, then scan and smoke-test each.
   2 
   3 PASS requires ALL of:
   4   - Player export: export scan finds no debug content, AND the exported-client smoke probe reports that
   5     no debug control could be reached (exit 0, any_succeeded false).
   6   - Debug harness export (control run): the SAME scan and probe DO detect the console. This proves the
   7     scan and probe can see a console when one exists, so a clean player result is meaningful.
   8 
   9 Usage: python tools/export_check.py [--out receipts/phase4]
  10 """
  11 import argparse
  12 import hashlib
  13 import json
  14 import os
  15 import shutil
  16 import subprocess
  17 import sys
  18 import tempfile
  19 
  20 ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
  21 CLIENT = os.path.join(ROOT, "client")
  22 GODOT = shutil.which("godot_console") or "godot_console"
  23 
  24 PRESETS = {
  25     "player": ("Windows Player", "--export-release", os.path.join(ROOT, "build", "player", "RestorationWorld.exe")),
  26     "debug": ("Windows Debug Harness", "--export-debug", os.path.join(ROOT, "build", "debug", "RestorationWorld-debug.exe")),
  27 }
  28 # Content that must never appear in a player build.
  29 FORBIDDEN_PATH_PARTS = ["res://debug/", "debug_console", "run_executor"]
  30 FORBIDDEN_STRINGS = ["RW_DEBUG_CONSOLE_PRESENT", "/test/goto", "/test/fixture", "/test/reset"]
  31 
  32 
  33 def sha256(path):
  34     h = hashlib.sha256()
  35     with open(path, "rb") as f:
  36         for chunk in iter(lambda: f.read(1 << 20), b""):
  37             h.update(chunk)
  38     return h.hexdigest()
  39 
  40 
  41 def export(kind):
  42     preset, flag, exe = PRESETS[kind]
  43     out_dir = os.path.dirname(exe)
  44     if os.path.isdir(out_dir):
  45         shutil.rmtree(out_dir)
  46     os.makedirs(out_dir)
  47     r = subprocess.run([GODOT, "--headless", "--path", CLIENT, flag, preset, exe], capture_output=True, text=True, timeout=600)
  48     pck = os.path.splitext(exe)[0] + ".pck"
  49     if r.returncode != 0 or not os.path.isfile(exe) or not os.path.isfile(pck):
  50         raise SystemExit(f"export {kind} failed (exit {r.returncode}):\n{r.stdout[-2000:]}\n{r.stderr[-2000:]}")
  51     return exe, pck
  52 
  53 
  54 def list_pack(pck):
  55     tmp = tempfile.mkdtemp(prefix="rw-pcklist-")
  56     try:
  57         with open(os.path.join(tmp, "project.godot"), "w", encoding="utf-8") as f:
  58             f.write("config_version=5\n")
  59         out = os.path.join(tmp, "files.txt")
  60         r = subprocess.run([GODOT, "--headless", "--path", tmp, "--script", os.path.join(ROOT, "tools", "pck_list.gd"), "--", pck, out],
  61                            capture_output=True, text=True, timeout=300)
  62         if r.returncode != 0 or not os.path.isfile(out):
  63             raise SystemExit(f"pack listing failed (exit {r.returncode}): {r.stderr[-1500:]}")
  64         with open(out, encoding="utf-8") as f:
  65             return [line.strip() for line in f if line.strip()]
  66     finally:
  67         shutil.rmtree(tmp, ignore_errors=True)
  68 
  69 
  70 def scan(pck):
  71     files = list_pack(pck)
  72     path_hits = sorted({p for p in files for part in FORBIDDEN_PATH_PARTS if part in p})
  73     data = open(pck, "rb").read()
  74     string_hits = []
  75     for s in FORBIDDEN_STRINGS:
  76         for enc in ("utf-8", "utf-32-le", "utf-16-le"):
  77             if s.encode(enc) in data:
  78                 string_hits.append(f"{s} ({enc})")
  79     return {"files_in_pack": len(files), "forbidden_paths": path_hits, "forbidden_strings": string_hits,
  80             "clean": not path_hits and not string_hits}
  81 
  82 
  83 def probe(exe, out_dir):
  84     console_exe = os.path.splitext(exe)[0] + ".console.exe"
  85     runner = console_exe if os.path.isfile(console_exe) else exe
  86     report_path = os.path.join(out_dir, "probe.json")
  87     r = subprocess.run([runner, "--headless", "--", f"--rw-probe={report_path}"], capture_output=True, text=True, timeout=120)
  88     if not os.path.isfile(report_path):
  89         return {"ran": False, "exit": r.returncode, "stderr": r.stderr[-1500:]}
  90     report = json.load(open(report_path, encoding="utf-8"))
  91     report.update({"ran": True, "exit": r.returncode})
  92     return report
  93 
  94 
  95 def main():
  96     ap = argparse.ArgumentParser()
  97     ap.add_argument("--out", default=os.path.join(ROOT, "receipts", "phase4"))
  98     a = ap.parse_args()
  99     os.makedirs(a.out, exist_ok=True)
 100     result = {"godot": subprocess.run([GODOT, "--version"], capture_output=True, text=True).stdout.strip()}
 101     tc = subprocess.run([sys.executable, os.path.join(ROOT, "tools", "check_types.py")], capture_output=True, text=True)
 102     result["types_check"] = {"ok": tc.returncode == 0, "output": tc.stdout.strip()}
 103     for kind in ("player", "debug"):
 104         exe, pck = export(kind)
 105         result[kind] = {"exe_sha256": sha256(exe), "pck_sha256": sha256(pck), "scan": scan(pck), "probe": probe(exe, os.path.dirname(exe))}
 106 
 107     p, d = result["player"], result["debug"]
 108     da = d["probe"].get("attempts") or {}
 109     pa = p["probe"].get("attempts") or {}
 110     # The control must show the specific routes working, not merely the debug flag (review P1 note 5).
 111     control_routes = ["console_script_exists", "console_script_loads", "run_executor_script_exists",
 112                       "console_node_present", "boot_holds_console", "toggle_key_opened_console"]
 113     checks = {
 114         "types_current_before_export": result["types_check"]["ok"],
 115         "player_scan_clean": p["scan"]["clean"],
 116         "player_probe_ran": p["probe"].get("ran") is True,
 117         "player_probe_every_route_failed": bool(pa) and not any(pa.values()) and p["probe"].get("any_succeeded") is False
 118                                            and p["probe"].get("exit") == 0,
 119         "control_debug_scan_detects_console": any("debug_console" in x for x in d["scan"]["forbidden_paths"]),
 120         "control_debug_probe_reaches_each_route": all(da.get(k) is True for k in control_routes),
 121     }
 122     result["checks"] = checks
 123     result["verdict"] = "PASS" if all(checks.values()) else "FAIL"
 124     with open(os.path.join(a.out, "export-check.json"), "w", encoding="utf-8") as f:
 125         json.dump(result, f, indent=2)
 126     for k, v in checks.items():
 127         print(("PASS " if v else "FAIL ") + k)
 128     print("player probe attempts:", json.dumps(p["probe"].get("attempts")))
 129     print("debug  probe attempts:", json.dumps(d["probe"].get("attempts")))
 130     print("debug scan hits:", d["scan"]["forbidden_paths"][:5], d["scan"]["forbidden_strings"][:5])
 131     print("EXPORT CHECK:", result["verdict"])
 132     return 0 if result["verdict"] == "PASS" else 1
 133 
 134 
 135 if __name__ == "__main__":
 136     sys.exit(main())
FILE client/debug/debug_console.gd
   1 extends CanvasLayer
   2 ## DebugConsole: privileged playtest controls (state, goto, fixture, reset). DEBUG HARNESS BUILDS ONLY.
   3 ## This file lives under res://debug/, which the player export excludes. Every control targets the
   4 ## isolated test service and refuses unless that service reports mode "test". The service enforces the
   5 ## same rule on its side, and its privileged controls only replay ordinary commands.
   6 
   7 const MARKER := "RW_DEBUG_CONSOLE_PRESENT"
   8 const TOGGLE_KEY := KEY_F12
   9 const DEFAULT_TEST_SERVICE := "http://127.0.0.1:8788"
  10 
  11 var test_service_url := DEFAULT_TEST_SERVICE
  12 var _open := false
  13 var _label: Label
  14 
  15 
  16 func _ready() -> void:
  17 	layer = 100
  18 	var url: String = load("res://core/boot.gd").user_arg("--rw-test-service=")
  19 	if url != "":
  20 		test_service_url = url
  21 	_label = Label.new()
  22 	_label.text = "DEBUG CONSOLE (test service only)"
  23 	_label.visible = false
  24 	add_child(_label)
  25 
  26 
  27 func _unhandled_input(event: InputEvent) -> void:
  28 	var key := event as InputEventKey
  29 	if key and key.pressed and not key.echo and key.keycode == TOGGLE_KEY:
  30 		_open = not _open
  31 		_label.visible = _open
  32 
  33 
  34 func is_open() -> bool:
  35 	return _open
  36 
  37 
  38 ## True only if the configured service says it is the isolated test service.
  39 func is_test_service() -> bool:
  40 	var r: Dictionary = await RWHttp.get_json(self, test_service_url + "/health")
  41 	return r.ok and typeof(r.body) == TYPE_DICTIONARY and r.body.get("mode") == RWTypes.SERVICEMODE_TEST
  42 
  43 
  44 func reset() -> Dictionary:
  45 	return await _privileged("/test/reset", {})
  46 
  47 
  48 func goto_stage(stage: String) -> Dictionary:
  49 	return await _privileged("/test/goto", {"stage": stage})
  50 
  51 
  52 func load_fixture(commands: Array) -> Dictionary:
  53 	return await _privileged("/test/fixture", {"commands": commands})
  54 
  55 
  56 func world_state() -> Dictionary:
  57 	var r: Dictionary = await RWHttp.get_json(self, test_service_url + "/world")
  58 	return r.body.get("state", {}) if r.ok and typeof(r.body) == TYPE_DICTIONARY else {}
  59 
  60 
  61 func _privileged(path: String, body: Dictionary) -> Dictionary:
  62 	if not await is_test_service():
  63 		return {"status": 0, "ok": false, "body": {"code": "not-test-service"}}
  64 	return await RWHttp.post_json(self, test_service_url + path, body)

codex
The new gap allows a fabricated response assertion to pass even though the client would evaluate it as false. The existing 25 checker tests and all six forgery controls pass, but none cover this case. The reviewed service, export and performance checks have produced no additional blockers.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
import sys,os,json,copy,hashlib,io
from unittest.mock import patch
sys.path.insert(0,os.path.abspath('tools'))
import check_completion as cc
r=json.load(open('receipts/phase4/p4-smoke.record.json'))
e=json.load(open('receipts/phase4/p4-smoke.service-evidence.json'))
s=json.load(open('client/harness/runs/p4-smoke.json'))
a={'after_action':1,'response':'state','equals':{'stage':'invented-stage'}}
print('ACTUAL_EXECUTOR_RECORDED_RESPONSE_ASSERTION',cc.evaluate(a,r['states'],r['responses'],r['actions_run']))
s['assertions'].append(a);r['responses'][0]['state']=a['equals'];r['results'].append({'assertion':a,'actual':a['equals'],'passed':True});r['assertions_run']+=1;r['assertions_passed']+=1
raw=json.dumps(s).encode();r['run_file_sha256']=hashlib.sha256(raw).hexdigest();data={'run':raw,'rec':json.dumps(r).encode(),'ev':json.dumps(e).encode()}
def op(p,mode='r',**kw):return io.BytesIO(data[p]) if 'b' in mode else io.StringIO(data[p].decode())
with patch('builtins.open',side_effect=op):print('CHECK_WITH_GENUINE_EVIDENCE_BASELINE_0_EXIT_0',cc.check('run','rec','ev',client_exit=0,attempts_before=0))
print('GENUINE_SERVICE_ACTION_1_STAGE',e['attempts'][1]['state']['stage'])
'@ | python -B -" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 305ms:
ACTUAL_EXECUTOR_RECORDED_RESPONSE_ASSERTION (None, False)
CHECK_WITH_GENUINE_EVIDENCE_BASELINE_0_EXIT_0 []
GENUINE_SERVICE_ACTION_1_STAGE consequence

codex
1. **NOTE — P4 finding 1: resolved.** [http-server.ts:120](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/http-server.ts:120) now logs transport-rejected reset, fixture and goto requests. The regression at [world-service.test.ts:284](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts:284) covers the reported cases. Independent HTTP checks confirmed malformed and oversized requests for all three controls each append one rejected attempt, preserve state and appear unchanged through `/test/evidence`.

2. **NOTE — P4 finding 2: resolved.** [run_harness.py:85](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/run_harness.py:85>) captures the attempt count before launching the client. [check_completion.py:105](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:105>) validates every subsequent attempt: accepted setup goto first, no later controls, exactly one command per action. F11–F13 reject the original hiding sequences; [phase4-check.txt:126](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/phase4-check.txt:126>) records those results, independently reproduced in memory.

3. **BLOCKING — Fabricated response fields can satisfy assertions.** [check_completion.py:85](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:85>) evaluates arbitrary response fields, but [line 155](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:155>) binds only `status`, `code`, `reason` and `replayed` to service evidence. The executor emits exactly those four fields at [run_executor.gd:78](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/debug/run_executor.gd:78>).

   Reproduced using genuine smoke evidence: append an assertion `{"after_action":1,"response":"state","equals":{"stage":"invented-stage"}}`; inject that fictitious response field; append its result; update assertion counts and the run hash. With unchanged service evidence, baseline `0` and client exit `0`, `check()` returned `[]`—accepted. The actual executor response evaluates that assertion as `(None, False)`; the service logged stage `consequence`. Reject unsupported response fields/selectors, or independently verify every field assertions can inspect. Add this case as a negative control.

4. **NOTE — Existing checkpoint-timing limitation remains.** [check_completion.py:199](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:199>) verifies checkpoint names and order, without independently verifying their `after_action` positions. Required names/counts are supported; checkpoint timing remains unproven.

5. **NOTE — Existing in-process evidence mutability remains.** [world-service.ts:122](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:122) returns a shallow array copy, while [line 185](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:185) freezes only each outer entry. Nested snapshots remain mutable to in-process callers. No HTTP mutation route was found.

6. **NOTE — Export exclusion is supported within the known probe limits.** [export-check.json:12](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/export-check.json:12>) records a clean player scan and unsuccessful probe routes; the paired debug control detects the scripts, console attachment and F12 opening. [export_check.py:111](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/export_check.py:111>) requires those specific routes, making the control meaningful. The known omission remains: [probe.gd:15](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/probe.gd:15>) does not execute `--rw-run`, reset, goto or fixture.

7. **NOTE — Service ownership, isolation and parity are supported.** Permissions precede `reduceWorld` at [world-service.ts:149](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:149); fixture/goto replay ordinary commands, and reset restores the canonical initial world. Live control routes returned 404 unchanged. Direct [parity tests:37](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts:37) and [HTTP tests:233](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts:233) cover stale revisions, replay and ID conflict. Independent replay reproduced both receipt runs’ intermediate states. No client gameplay-effect computation was found. Existing qualifications remain: [debug_console.gd:56](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/debug/debug_console.gd:56>) reads `/world` without a test-mode guard, and its replay-only comment omits reset’s initial-world restoration.

8. **NOTE — Performance evidence supports a record-only self-test.** [benchmark.gd:52](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/benchmark.gd:52>) uses live wall-clock intervals; average, slowest-1% reciprocal FPS and nearest-rank p99 calculations are correct. [bench-selftest.json:4](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/bench-selftest.json:4>) records 10-second warm-up, 30-second measurement, fixed settings and the predefined 100ms stall threshold. Raw samples remain absent. Record-only status before L22 is explicit; medium settings and allowed-stall count remain deferred.

9. **NOTE — Schema freshness is supported; the known version literal remains.** [check_types.py:25](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_types.py:25>) compares complete fresh generation against committed types. Export checking invokes it, and the receipt demonstrates rejection of edited types. [gen-gdscript.ts:36](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema/gen-gdscript.ts:36) still hardcodes version `1`.

10. **NOTE — One client test overstates its coverage.** [test_rw_types.gd:37](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/tests/test_rw_types.gd:37>) claims non-state rejection but only checks a new client’s empty state and revision. It never supplies an invalid response.

11. **NOTE — The overall PASS does not cover finding 3.** [phase4-check.txt:120](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/phase4-check.txt:120>) supports the existing forgery controls. This review independently passed all 25 checker tests and F8–F13 in memory, then reproduced the additional false acceptance. Godot exports, benchmarks and the complete gate were not rerun. No files changed; no spend, credential or publishing step was identified.

VERDICT: BLOCKED
tokens used
82,209
1. **NOTE — P4 finding 1: resolved.** [http-server.ts:120](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/http-server.ts:120) now logs transport-rejected reset, fixture and goto requests. The regression at [world-service.test.ts:284](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts:284) covers the reported cases. Independent HTTP checks confirmed malformed and oversized requests for all three controls each append one rejected attempt, preserve state and appear unchanged through `/test/evidence`.

2. **NOTE — P4 finding 2: resolved.** [run_harness.py:85](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/run_harness.py:85>) captures the attempt count before launching the client. [check_completion.py:105](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:105>) validates every subsequent attempt: accepted setup goto first, no later controls, exactly one command per action. F11–F13 reject the original hiding sequences; [phase4-check.txt:126](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/phase4-check.txt:126>) records those results, independently reproduced in memory.

3. **BLOCKING — Fabricated response fields can satisfy assertions.** [check_completion.py:85](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:85>) evaluates arbitrary response fields, but [line 155](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:155>) binds only `status`, `code`, `reason` and `replayed` to service evidence. The executor emits exactly those four fields at [run_executor.gd:78](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/debug/run_executor.gd:78>).

   Reproduced using genuine smoke evidence: append an assertion `{"after_action":1,"response":"state","equals":{"stage":"invented-stage"}}`; inject that fictitious response field; append its result; update assertion counts and the run hash. With unchanged service evidence, baseline `0` and client exit `0`, `check()` returned `[]`—accepted. The actual executor response evaluates that assertion as `(None, False)`; the service logged stage `consequence`. Reject unsupported response fields/selectors, or independently verify every field assertions can inspect. Add this case as a negative control.

4. **NOTE — Existing checkpoint-timing limitation remains.** [check_completion.py:199](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:199>) verifies checkpoint names and order, without independently verifying their `after_action` positions. Required names/counts are supported; checkpoint timing remains unproven.

5. **NOTE — Existing in-process evidence mutability remains.** [world-service.ts:122](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:122) returns a shallow array copy, while [line 185](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:185) freezes only each outer entry. Nested snapshots remain mutable to in-process callers. No HTTP mutation route was found.

6. **NOTE — Export exclusion is supported within the known probe limits.** [export-check.json:12](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/export-check.json:12>) records a clean player scan and unsuccessful probe routes; the paired debug control detects the scripts, console attachment and F12 opening. [export_check.py:111](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/export_check.py:111>) requires those specific routes, making the control meaningful. The known omission remains: [probe.gd:15](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/probe.gd:15>) does not execute `--rw-run`, reset, goto or fixture.

7. **NOTE — Service ownership, isolation and parity are supported.** Permissions precede `reduceWorld` at [world-service.ts:149](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:149); fixture/goto replay ordinary commands, and reset restores the canonical initial world. Live control routes returned 404 unchanged. Direct [parity tests:37](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts:37) and [HTTP tests:233](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts:233) cover stale revisions, replay and ID conflict. Independent replay reproduced both receipt runs’ intermediate states. No client gameplay-effect computation was found. Existing qualifications remain: [debug_console.gd:56](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/debug/debug_console.gd:56>) reads `/world` without a test-mode guard, and its replay-only comment omits reset’s initial-world restoration.

8. **NOTE — Performance evidence supports a record-only self-test.** [benchmark.gd:52](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/benchmark.gd:52>) uses live wall-clock intervals; average, slowest-1% reciprocal FPS and nearest-rank p99 calculations are correct. [bench-selftest.json:4](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/bench-selftest.json:4>) records 10-second warm-up, 30-second measurement, fixed settings and the predefined 100ms stall threshold. Raw samples remain absent. Record-only status before L22 is explicit; medium settings and allowed-stall count remain deferred.

9. **NOTE — Schema freshness is supported; the known version literal remains.** [check_types.py:25](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_types.py:25>) compares complete fresh generation against committed types. Export checking invokes it, and the receipt demonstrates rejection of edited types. [gen-gdscript.ts:36](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema/gen-gdscript.ts:36) still hardcodes version `1`.

10. **NOTE — One client test overstates its coverage.** [test_rw_types.gd:37](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/tests/test_rw_types.gd:37>) claims non-state rejection but only checks a new client’s empty state and revision. It never supplies an invalid response.

11. **NOTE — The overall PASS does not cover finding 3.** [phase4-check.txt:120](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/phase4-check.txt:120>) supports the existing forgery controls. This review independently passed all 25 checker tests and F8–F13 in memory, then reproduced the additional false acceptance. Godot exports, benchmarks and the complete gate were not rerun. No files changed; no spend, credential or publishing step was identified.

VERDICT: BLOCKED

REVIEWED-HEAD: b2bf291e4fca81c01817246b3cb61424b1f3c3b3
