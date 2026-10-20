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
session id: 01a12868-9912-7e13-abe9-0fa911a2e487
--------
user
Read docs/checks/PHASE4-REVIEW-PROMPT.md and follow it exactly.
codex
I’ll read the Phase 4 review prompt and follow its instructions.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "Get-Content -LiteralPath 'docs/checks/PHASE4-REVIEW-PROMPT.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 229ms:
C:\Users\Disaster Recovery 4\Documents\WindowsPowerShell\Microsoft.PowerShell_profile.ps1 : Cannot dot-source this 
command because it was defined in a different language mode. To invoke this command without importing its contents, 
omit the '.' operator.
At line:1 char:1
+ . 'C:\Users\Disaster Recovery 4\Documents\WindowsPowerShell\Microsoft ...
+ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    + CategoryInfo          : InvalidOperation: (:) [Microsoft.PowerShell_profile.ps1], NotSupportedException
    + FullyQualifiedErrorId : DotSourceNotSupported,Microsoft.PowerShell_profile.ps1
 
# Phase 4 harness review brief (cross-vendor, round P3 �?" re-checks receipts/roundP1-codex.md; round P2 produced no verdict)

This is a quality-assurance review of a game's test harness: does each check measure what it claims, and does each control show that the check can fail?

You are an independent reviewer. Round P1 returned BLOCKED with four blocking findings (permission checks missing; completion records trusted; benchmark could measure the wrong scene; stale-types check compared only a hash) and three notes. First state, for each P1 finding, whether it is resolved, with file and line. Then review the whole harness again. Review the Phase 4 playtest harness against docs/BRIEF.md (section PLAYTEST HARNESS and ARCHITECTURE RULE), docs/PLAN.md (Phase 4) and docs/GAME_SYSTEMS_CONTRACT.md. Read only:

- This repo: docs/BRIEF.md, docs/PLAN.md, docs/GAME_SYSTEMS_CONTRACT.md; client/project.godot, client/export_presets.cfg, client/core/*.gd, client/debug/*.gd, client/harness/*.gd, client/harness/runs/*.json, client/tests/*.gd, client/tests_control/*.gd; tools/*.py, tools/*.gd, tools/*.ps1, tools/bench_config.json; receipts/roundP1-codex.md (findings only), receipts/phase4/*.json, receipts/phase4/phase4-check.txt, receipts/phase4/control/*.json.
- Scope note: the scenario has a single role (technician) and one local test identity (BRIEF decision 9). Role-based permissions for the other roles (owner, administrator, estimator and so on) are L3 work; Phase 4 needs the permission check to exist, be service-owned, deny and audit, and be covered by negative tests.
- Service (separate local worktree of CleanExpo/Unite-Group, branch rw/uni-2951-service): D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/scenario.ts, and everything under D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/ and .../schema/.

Check each requirement, and say whether the evidence in receipts/phase4 supports it:
1. DebugConsole is excluded from player builds, verified by an export scan AND a smoke test on the exported client that attempts debug controls, with the build failing if any succeed. Is the control run (debug build detected by the same scan and probe) sound evidence that the player result is meaningful? Any route to the console the probe misses?
2. Privileged controls (state, goto, fixture/equipment) target an isolated test service only. Normal commands still pass server-side permission and revision checks, with negative tests covering both. Can any privileged control write state directly, skip reduceWorld, or be reached on a live service?
3. Scripted runs end with a completion record of actions and assertions run; the runner rejects any run whose counts do not match the file or that lacks required checkpoints. Can a record pass check_completion.py while not reflecting the run actually performed?
4. Performance is a separate live wall-clock benchmark (not Movie Maker) with warm-up, fixed duration, identical settings, average plus 1% low frame time, and a stall threshold stated in advance. Are the statistics computed correctly? Is it correctly marked record-only before L22?
5. Architecture: does the Godot client own any rule, compute any effect, or accept state that did not come from the service? Is service/scenario command-sequence parity (including stale-revision and id-conflict) actually tested, directly and over HTTP?
6. One JSON schema defined once; GDScript types generated from it; a check fails if types are stale.
7. Anything claimed as stronger than the evidence shows, or any spend, credential or publishing step.

Report numbered findings, each tagged BLOCKING or NOTE, with file and line. Finish with exactly one line: `VERDICT: CLEARED FOR USE` or `VERDICT: BLOCKED`.

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$n=0; Get-Content -LiteralPath '"'receipts/roundP1-codex.md' | ForEach-Object { "'$n++; '"'{0,4}: {1}' -f "'$n, $_ }; $n=0; Get-Content -LiteralPath '"'docs/BRIEF.md' | ForEach-Object { "'$n++; '"'{0,4}: {1}' -f "'$n, $_ }' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$n=0; Get-Content -LiteralPath '"'docs/PLAN.md' | ForEach-Object { "'$n++; '"'{0,4}: {1}' -f "'$n, $_ }; $n=0; Get-Content -LiteralPath '"'docs/GAME_SYSTEMS_CONTRACT.md' | ForEach-Object { "'$n++; '"'{0,4}: {1}' -f "'$n, $_ }' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "rg --files client/core client/debug client/harness client/tests client/tests_control tools receipts/phase4; rg --files 'D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service' 'D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 173ms:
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
client/tests\test_rw_types.gd.uid
client/debug\run_executor.gd.uid
client/tests\test_rw_types.gd
client/debug\run_executor.gd
client/debug\debug_console.gd.uid
client/debug\debug_console.gd
receipts/phase4\export-check.json
receipts/phase4\control-live-service.record.json
receipts/phase4\p4-negative.service-evidence.json
receipts/phase4\p4-negative.record.json
receipts/phase4\p4-smoke.record.json
receipts/phase4\p4-smoke.service-evidence.json
receipts/phase4\bench-selftest.json
receipts/phase4\run-harness.json
receipts/phase4\phase4-check.txt
receipts/phase4\phase4-check.json
client/core\boot.gd
client/core\service_client.gd.uid
client/core\service_client.gd
client/core\rw_types.gd.uid
client/core\rw_types.gd
client/core\http_json.gd.uid
client/core\http_json.gd
client/core\boot.gd.uid
client/tests_control\test_must_fail.gd.uid
client/tests_control\test_must_fail.gd
tools\export_check.py
tools\check_types.py
tools\check_completion.py
tools\bench_config.json
tools\bench.py
tools\parse_check.ps1
tools\install_templates.ps1
tools\pck_list.gd
tools\phase4_check.py
tools\run_harness.py
tools\test_check_completion.py
receipts/phase4\control\run-harness.json
receipts/phase4\control\control-wrong-assertion.service-evidence.json
receipts/phase4\control\control-wrong-assertion.record.json
receipts/phase4\control\control-missing-scene.json
receipts/phase4\control\control-live-service.record.json
D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema\world.schema.json
D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema\schema.test.ts
D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema\gen-gdscript.ts
D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service\serve.ts
D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service\world-service.ts
D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service\http-server.ts
D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service\check.cmd
D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service\world-service.test.ts

 succeeded in 212ms:
   1: # PLAN v1.5 �?" Restoration World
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
  65: Known open items: ratification of manifest v0.5 onboarding change; assessor names; deferral approvals; enforcer and standing-loop versions; CI status of CleanExpo/Unite-Group main unverified (2 October red; 5 October commit may have cleared it).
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

 succeeded in 461ms:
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
  11: session id: 01a12859-d1ee-75f1-a34d-830b56a83835
  12: --------
  13: user
  14: Read docs/checks/PHASE4-REVIEW-PROMPT.md and follow it exactly.
  15: codex
  16: I�?Tll read the Phase 4 review prompt and follow its review and reporting requirements.
  17: exec
  18: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "Get-Content -LiteralPath 'docs/checks/PHASE4-REVIEW-PROMPT.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0
  19:  succeeded in 268ms:
  20: C:\Users\Disaster Recovery 4\Documents\WindowsPowerShell\Microsoft.PowerShell_profile.ps1 : Cannot dot-source this 
  21: command because it was defined in a different language mode. To invoke this command without importing its contents, 
  22: omit the '.' operator.
  23: At line:1 char:1
  24: + . 'C:\Users\Disaster Recovery 4\Documents\WindowsPowerShell\Microsoft ...
  25: + ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  26:     + CategoryInfo          : InvalidOperation: (:) [Microsoft.PowerShell_profile.ps1], NotSupportedException
  27:     + FullyQualifiedErrorId : DotSourceNotSupported,Microsoft.PowerShell_profile.ps1
  28:  
  29: # Phase 4 harness review brief (cross-vendor, round P1)
  30: 
  31: You are an independent reviewer. Review the Phase 4 playtest harness against docs/BRIEF.md (section PLAYTEST HARNESS and ARCHITECTURE RULE), docs/PLAN.md (Phase 4) and docs/GAME_SYSTEMS_CONTRACT.md. Read only:
  32: 
  33: - This repo: docs/BRIEF.md, docs/PLAN.md, docs/GAME_SYSTEMS_CONTRACT.md; client/project.godot, client/export_presets.cfg, client/core/*.gd, client/debug/*.gd, client/harness/*.gd, client/harness/runs/*.json, client/tests/*.gd, client/tests_control/*.gd; tools/*.py, tools/*.gd, tools/*.ps1, tools/bench_config.json; receipts/phase4/*.json, receipts/phase4/phase4-check.txt, receipts/phase4/control/*.json.
  34: - Service (separate local worktree of CleanExpo/Unite-Group, branch rw/uni-2951-service): D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/scenario.ts, and everything under D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/ and .../schema/.
  35: 
  36: Check each requirement, and say whether the evidence in receipts/phase4 supports it:
  37: 1. DebugConsole is excluded from player builds, verified by an export scan AND a smoke test on the exported client that attempts debug controls, with the build failing if any succeed. Is the control run (debug build detected by the same scan and probe) sound evidence that the player result is meaningful? Any route to the console the probe misses?
  38: 2. Privileged controls (state, goto, fixture/equipment) target an isolated test service only. Normal commands still pass server-side permission and revision checks, with negative tests covering both. Can any privileged control write state directly, bypass reduceWorld, or be reached on a live service?
  39: 3. Scripted runs end with a completion record of actions and assertions run; the runner rejects any run whose counts do not match the file or that lacks required checkpoints. Can a record pass check_completion.py while not reflecting the run actually performed?
  40: 4. Performance is a separate live wall-clock benchmark (not Movie Maker) with warm-up, fixed duration, identical settings, average plus 1% low frame time, and a stall threshold stated in advance. Are the statistics computed correctly? Is it correctly marked record-only before L22?
  41: 5. Architecture: does the Godot client own any rule, compute any effect, or accept state that did not come from the service? Is service/scenario command-sequence parity (including stale-revision and id-conflict) actually tested, directly and over HTTP?
  42: 6. One JSON schema defined once; GDScript types generated from it; a check fails if types are stale.
  43: 7. Anything claimed as stronger than the evidence shows, or any spend, credential or publishing step.
  44: 
  45: Report numbered findings, each tagged BLOCKING or NOTE, with file and line. Finish with exactly one line: `VERDICT: CLEARED FOR USE` or `VERDICT: BLOCKED`.
  46: 
  47: exec
  48: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'docs/BRIEF.md','docs/PLAN.md','docs/GAME_SYSTEMS_CONTRACT.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0
  49: exec
  50: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command 'rg --files client/core client/debug client/harness client/tests client/tests_control tools receipts/phase4' in C:\Users\Disaster Recovery 4\restoration-world-r0
  51: exec
  52: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "rg --files 'D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service' 'D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema'" in C:\Users\Disaster Recovery 4\restoration-world-r0
  53:  succeeded in 177ms:
  54: tools\install_templates.ps1
  55: tools\export_check.py
  56: tools\check_completion.py
  57: tools\parse_check.ps1
  58: tools\check_types.py
  59: tools\bench_config.json
  60: tools\bench.py
  61: tools\test_check_completion.py
  62: tools\run_harness.py
  63: tools\phase4_check.py
  64: tools\pck_list.gd
  65: client/debug\run_executor.gd.uid
  66: client/debug\run_executor.gd
  67: client/debug\debug_console.gd.uid
  68: client/debug\debug_console.gd
  69: client/harness\bench_scene.gd.uid
  70: client/harness\bench_scene.gd
  71: client/harness\benchmark.gd.uid
  72: client/harness\benchmark.gd
  73: client/harness\probe.gd
  74: client/harness\bench_scene.tscn
  75: client/harness\probe.gd.uid
  76: client/harness\runs\p4-smoke.json
  77: client/harness\runs\p4-negative.json
  78: client/harness\runs\control-wrong-assertion.json
  79: client/tests_control\test_must_fail.gd.uid
  80: client/tests_control\test_must_fail.gd
  81: client/tests\test_rw_types.gd.uid
  82: client/tests\test_rw_types.gd
  83: receipts/phase4\run-harness.json
  84: receipts/phase4\phase4-check.txt
  85: receipts/phase4\phase4-check.json
  86: receipts/phase4\p4-smoke.record.json
  87: receipts/phase4\p4-negative.record.json
  88: receipts/phase4\export-check.json
  89: receipts/phase4\control-live-service.record.json
  90: client/core\service_client.gd.uid
  91: client/core\service_client.gd
  92: client/core\rw_types.gd.uid
  93: client/core\rw_types.gd
  94: client/core\http_json.gd.uid
  95: client/core\http_json.gd
  96: client/core\boot.gd.uid
  97: client/core\boot.gd
  98: receipts/phase4\bench-selftest.json
  99: receipts/phase4\control\run-harness.json
 100: receipts/phase4\control\control-wrong-assertion.record.json
 101: receipts/phase4\control\control-live-service.record.json
 102: 
 103:  succeeded in 203ms:
 104: # RESTORATION WORLD ���?" BRIEF v1.4 (Godot 4.7 client, staged build)
 105: 
 106: Change from v1.3: decision 12 (onboarding count) updated to 21 and applied in LEVEL_MANIFEST v0.5; open list updated. Nothing else changed.
 107: 
 108: ## AUTHORITY
 109: - Authorised: every step PLAN allows, done by the agent on this machine (installs, branches, draft PRs, running, filming, reading frames). The founder does not run commands or edit files.
 110: - Source order, highest first:
 111:   1. Legal, safety and security rules (any source).
 112:   2. Founder Master Intent v1.2 (Google Drive).
 113:   3. Linear "Project $3B Spec 03".
 114:   4. Spec 06.
 115:   5. Linear UNI-2774.
 116:   6. This brief and LEVEL_MANIFEST.md.
 117: - A conflict stops only the affected unit and is written to DECISION_REGISTER.md. Independent units continue.
 118: - Scoped blocking: a decision blocks only the levels that declare it as a prerequisite. Global gates (governance, manifest ratification, protected actions) block everything.
 119: 
 120: ## FOUNDER DECISIONS RECORDED (9 October)
 121: 1. Blocking model: split. Global gates stop everything; scoped deferrals stop only dependent levels. Legal, safety and security rules rank highest.
 122: 2. Governance: canonical copies in this repo under docs/governance/, fingerprinted. Desktop copies are mirrors and must match or the run stops. Only the founder approves rule changes.
 123: 3. Governance replacements: self-improvement charter adopted with the sandbox swapped for a local folder; enforcer-v1 brief to be read and adapted from Pi-Dev-Ops (provisional); standing-loop doctrine with the blocked-level rule added (provisional).
 124: 4. Level manifest: levels 1���?"22 structure approved; exact checks written before each level is built.
 125: 5. Spec 03 gaps: temporary worker, non-game dashboard, engagement-trap rules and unsafe-shortcut limits go into tier B. External provider, creator, scenario publishing and XR are deferred with founder approval (decision 5).
 126: 6. Professional evidence: simulation never reaches DEMONSTRATED or VERIFIED on its own. DEMONSTRATED needs a named practical assessor's sign-off. VERIFIED needs a qualification record or employer sign-off. All evidence expires and can be revoked. Assessors are not yet named.
 127: 7. Engine: Godot 4.7.
 128: 8. Build order: ahead of the Founder Master's order, playable slice only, fictional data.
 129: 9. Identity: one local test identity. Real identity model not decided; levels 23���?"24 blocked.
 130: 10. First player: owner first. Technician claim kept only as level 2 as the loop proof; the rest of the technician pathway belongs to CARSI.
 131: 11. Scope: this game covers Business Coaching, the Staff pathways and NRPG onboarding.
 132: 12. Onboarding count: build to 21, per Spec 03 section 9.5 (founder answer recorded in GOVERNANCE.md). The founder's earlier figure of 24 (Founder Master) is unverified; logged as DR-001 in DECISION_REGISTER.md. Applied in LEVEL_MANIFEST v0.5.
 133: 13. Asset generation: included free inference only, with no overage. Metered or rented compute banned. Each asset logged with source and licence.
 134: 
 135: ## OPEN (blocking)
 136: - Assessor names for DEMONSTRATED and VERIFIED sign-off (decision 6).
 137: - Governance files: enforcer-v1 brief to be read and adapted; standing-loop doctrine to be confirmed.
 138: - Founder ratification of the LEVEL_MANIFEST.md v0.5 onboarding change (the v0.4 structure is ratified, gate G2) and approval of listed GAP rows (gate G3).
 139: 
 140: ## ROUND 0 / ROUND 1 / ROUND 2 ���?" CROSS-VENDOR REVIEW GATE
 141: - Review files: docs/BRIEF.md, docs/PLAN.md, docs/LEVEL_MANIFEST.md, docs/GOVERNANCE.md.
 142: - Run: `codex exec` with stdin closed. Output to receipts/roundN-codex.md.
 143: - Blocking findings halt the next phase. Up to three rounds. Still blocking after three: stop and report.
 144: - The review gates the next phase only. It does not certify the build.
 145: 
 146: ## ARCHITECTURE RULE
 147: - ONE WORLD STATE, MANY RENDERERS. Rules live in a headless, deterministic, event-sourced service (TypeScript, Unite-Group apps/web, fictional data, test identity). Godot renders, captures input and sends commands. It never owns a rule.
 148: - The service reproduces scenario.ts semantics (command, expectedRevision, replay). Parity tested end to end, including revision conflicts and replay.
 149: - Mission Control's World tab reads the same state.
 150: - JSON schema defined once; GDScript types generated from it.
 151: 
 152: ## PLAYTEST HARNESS
 153: - DebugConsole autoload, compiled out of player builds. Verified by an export scan AND a smoke test on the exported client that attempts debug controls; the build fails if any succeed.
 154: - Privileged controls (state, equipment, goto) target an isolated test service only. Normal commands still pass server-side permission and revision checks; negative tests cover both.
 155: - Scripted runs end with a completion record listing actions run and assertions run. The runner rejects any run whose counts don't match the file or that lacks required checkpoints.
 156: - Filming with Movie Maker is record-keeping only. Performance is a separate live wall-clock benchmark: warm-up, fixed duration, identical settings, average plus 1% low frame time, and a stall threshold stated in advance.
 157: - Material audit is semantic: correct roughness channel, normal orientation, scale and tiling, not just presence of a map.
 158: 
 159: ## LEVELS
 160: - Defined only in LEVEL_MANIFEST.md. Do not reorder or invent levels outside it.
 161: - Each level declares prerequisites. A blocked prerequisite marks the level BLOCKED with the reason; dependent levels are BLOCKED too.
 162: - A level is DONE only when every manifest rule passes. Receipts name both repositories (client and service) and the exact commit of each, the schema, scenario data, asset and settings digests, the acceptance script identity and the exported build identity. Any change to those makes DONE stale until revalidated.
 163: - Continuation: after each DONE, select the next unblocked level. Never cross a blocked prerequisite.
 164: 
 165: ## EVIDENCE AND LANGUAGE
 166: - Ladder: LEARNED ������' REMEMBERED ������' SIMULATED ������' DEMONSTRATED ������' VERIFIED. Simulation cannot reach DEMONSTRATED or VERIFIED alone (decision 6).
 167: - Never "certified" or "ready for certification" against a person.
 168: - Simulation values are labelled simulation. Reputation, Business Credits, Capability and Industry Contribution are four separate values. Simulated scores never create professional status.
 169: - Australian and New Zealand addresses, AUD and local time.
 170: 
 171: ## ASSETS
 172: - Textures and skies: Poly Haven (CC0), licence recorded per file.
 173: - Buildings and rooms: modular kit modelled in Blender.
 174: - Equipment and props: included free inference only, no overage (decision 13). Metered or rented compute banned. Each asset logged with provider terms, output licence and source.
 175: - Blender headless cleanup; gltf-transform optimisation. Budget: under 150,000 triangles on screen, under 2 GB textures resident.
 176: 
 177: ## RECEIPTS AND REPORTING
 178: - receipts/<level>/ holds the run recording, checkpoints, completion record, test results, material and performance reports, and the cross-vendor review.
 179: - One draft PR per tier with receipts linked. Never marked ready. Never auto-merged.
 180: - After each level: update docs/RECEIPTS.md and docs/HANDOFF.md.
 181: 
 182: ## STOP CONDITIONS
 183: 1. Money: any purchase, rented compute, credits beyond plan balance, paid asset or plugin.
 184: 2. Credentials: any sign-in the agent doesn't already hold.
 185: 3. Identity: levels 23���?"24 wait for the identity ruling.
 186: 4. Production: nothing published, promoted, merged or sent to players. Staging sign-off does not authorise the Paying Clients release; that is a separate founder action.
 187: 5. Founder intent: a conflict goes to DECISION_REGISTER.md; the affected unit stops.
 188: 6. A blocking review finding not cleared in three rounds.
 189: 7. Governance not in place (see GOVERNANCE.md): no protected action runs.
 190: # PLAN v1.5 ���?" Restoration World
 191: 
 192: Change from v1.4: G2 status and scoped decisions updated for LEVEL_MANIFEST v0.5 (onboarding = 21). Nothing else changed.
 193: 
 194: ## Two kinds of gate (consistent with BRIEF)
 195: 
 196: GLOBAL GATES (block all protected actions and all levels):
 197: - G1 Governance: enforcer adapted, fingerprinted and in docs/governance/. Standing loop confirmed. Charter adopted.
 198: - G2 Manifest ratified: founder ratifies the manifest version in use (v0.4 structure ratified; v0.5 onboarding change pending).
 199: - G3 Approved deferrals: every GAP row in the manifest crosswalk is either tested or founder-approved as deferred.
 200: 
 201: SCOPED DECISIONS (block only the levels that declare them):
 202: - D-onboarding: RESOLVED (21 modules, manifest v0.5; DR-001). Blocks nothing.
 203: - D-assessors: named professional assessors. Blocks L24 directly, L19 through its L24 prerequisite, and any evidence step that needs a sign-off.
 204: - D-identity: real identity model. Blocks L23 and L24 directly, and L19 through its L24 prerequisite.
 205: - No other level (including L20, L21, L22) inherits either decision.
 206: 
 207: Local, reversible work (allowed now, before any gate): writing docs, reading files, local analysis.
 208: 
 209: ## Phases
 210: 
 211: Phase 0 ���?" Local preparation (allowed now)
 212: - Maintain docs/: BRIEF, PLAN, LEVEL_MANIFEST, GOVERNANCE.
 213: - Read the enforcer-v1 brief from Pi-Dev-Ops and write a proposed adaptation for founder review. Read only; no changes to the Pi-Dev-Ops repo.
 214: - Write canonical governance copies to docs/governance/ with fingerprints. No protected action.
 215: 
 216: Phase 1 ���?" Global gates (G1, G2, G3)
 217: - Founder approves enforcer and standing-loop versions (G1).
 218: - Founder ratifies manifest (G2).
 219: - Founder approves or rejects each deferral (G3).
 220: - Protected actions remain blocked until all three are closed.
 221: 
 222: Phase 2 ���?" Repository and toolchain (requires G1 and G2)
 223: - Recorded founder exception (grill decision, GOVERNANCE.md): the LOCAL part of Phase 2 proceeds before G1 and G2 close ���?" toolchain installs on this machine and the local repo restoration-world-r0. The REMOTE part (protecting main on GitHub, cloning from or pushing to CleanExpo/Restoration-World) still requires G1, G2 and founder-confirmed branch protection with no agent push credentials (UNI-2945). This exception covers Phase 2 only.
 224: - Repo CleanExpo/Restoration-World exists (private, created 9 October). Protect main: PR required, review workflow required, no force push, no auto-merge.
 225: - Clone to D:\RestorationWorld. Install Godot 4.7, Blender, FFmpeg via winget, with exact package IDs found by search. Install @gltf-transform/cli via npm. Add gdUnit4.
 226: - Pin versions in receipts/toolchain.md.
 227: - Hardware check in receipts/hardware.md. Forward+ first; Direct3D 12 fallback if Vulkan fails.
 228: 
 229: Phase 3 ���?" Design and contracts (requires G2)
 230: - Five design documents under docs/, named in the plan: RESTORATION_WORLD_BLUEPRINT.md, PLAYER_PATHWAY_MAP.md, GAME_SYSTEMS_CONTRACT.md, PROGRESSION_EVIDENCE_MODEL.md, SCENARIO_AUTHORING_SPEC.md. Each cites the Spec 03 section it implements.
 231: - Reconcile with scenario.ts (codex/uni-2774-world-playtest). Parity test across reducer and service.
 232: - Shared JSON schema; generated GDScript types.
 233: 
 234: Phase 4 ���?" Harness before any level (requires G2)
 235: - DebugConsole with export scan and exported-client smoke test; negative tests for privileged controls.
 236: - Isolated test service for fixtures; server-side checks for normal commands.
 237: - Run files end with a completion record; runner rejects mismatched counts or missing checkpoints.
 238: - Separate live performance benchmark with stall threshold stated in advance.
 239: 
 240: Phase 5 ���?" Foundation assets (requires G2)
 241: - Modular room kit, shared environment, HUD theme, core equipment. Built before L1.
 242: - Poly Haven (CC0) textures; included free inference only; Blender cleanup; gltf-transform.
 243: 
 244: Phase 6 ���?" Levels (per manifest order, prerequisites enforced)
 245: - Tier A L1���?"L8, Tier B L9���?"L20, Tier C L21���?"L22, Tier D L23���?"L24.
 246: - Each level declares prerequisites. A BLOCKED prerequisite marks dependents BLOCKED with the reason.
 247: - Before each level is built: exact checks written and shown to the founder.
 248: - Scoped decisions block only these levels: D-assessors ������' L19 and L24; D-identity ������' L19, L23 and L24.
 249: 
 250: Stop conditions: money, credentials, identity, production release, founder-intent conflicts, blocking review finding not cleared in three rounds, governance not in place.
 251: 
 252: Release to Paying Clients is excluded. It needs a separate founder action after staging playtest.
 253: 
 254: Known open items: ratification of manifest v0.5 onboarding change; assessor names; deferral approvals; enforcer and standing-loop versions; CI status of CleanExpo/Unite-Group main unverified (2 October red; 5 October commit may have cleared it).
 255: # GAME SYSTEMS CONTRACT (design v0.1, draft for review)
 256: 
 257: Implements: Spec 03 sections 9.1A, 9.1B, 9.7, 9.9, 10.1, 10.4. The contract between the Godot client and the service. Rules live only on the service side.
 258: 
 259: ## Command and event model
 260: - Client sends a command: { id, type, actor, payload, expectedRevision }.
 261: - Service validates permission, revision and rule, then appends events and returns the new revision and a read model.
 262: - Stale expectedRevision -> rejected with the current revision. Replay of the event log rebuilds identical state (parity tested against scenario.ts).
 263: - The client holds no authority: a value it displays must exist in the service read model (L1 RUL-1).
 264: 
 265: ## Rule families (service-owned)
 266: - Consequence: effects of a decision card (drying time, cost, client satisfaction, reputation) computed by the service only (RUL-2a). A client-supplied effect value is rejected (NEG-2a).
 267: - Unsafe shortcut: offered only with its consequence shown and marked as a simulation boundary (RUL-2b, NEG-2b).
 268: - Permissions: role-based, with reason and audit entry on denial (NEG-3a, NEG-3b).
 269: - Claim quality: every deduction traces to a stated rule (RUL-5c). Quality, not headcount, drives growth (RUL-5a). A two-person business with excellent quality beats a larger one with poor quality (RUL-5b).
 270: - Earned progression: spending changes no earned value (RUL-14a, RUL-15). Finances move only from decisions and claim outcomes (RUL-14b).
 271: - Mastery: a mastered scenario gives no repeat major points (RUL-17).
 272: - Documentation: poor documentation lowers claim quality (RUL-11).
 273: 
 274: ## Read models
 275: - Same state feeds the game HUD, the non-game dashboard and Mission Control (RUL-4 parity, ACC-7c).
 276: - Every value carries provenance; simulated values carry the label "simulation".
 277: 
 278: ## Schema
 279: - One JSON schema defined once; GDScript types generated from it (PLAN Phase 3). The client build fails if generated types are stale.
 280: 
 281: ## Debug and privilege (BRIEF playtest harness)
 282: - DebugConsole is an autoload compiled out of player builds, checked by an export scan and an exported-client smoke test.
 283: - Privileged controls (state, equipment, goto) target an isolated test service only. Normal commands still pass server-side permission and revision checks; negative tests cover both.
 284: 
 285: ## Determinism
 286: - Service logic is deterministic given the event log and an explicit seed. No wall-clock or random calls inside rules.
 287: 
 288:  succeeded in 181ms:
 289: D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema\world.schema.json
 290: D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema\schema.test.ts
 291: D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema\gen-gdscript.ts
 292: D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service\world-service.ts
 293: D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service\world-service.test.ts
 294: D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service\serve.ts
 295: D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service\http-server.ts
 296: D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service\check.cmd
 297: 
 298: exec
 299: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts','D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/http-server.ts','D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/serve.ts'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 300: exec
 301: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts','D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/check.cmd'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 302: exec
 303: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'client/core/service_client.gd','client/core/http_json.gd','client/core/boot.gd','client/debug/debug_console.gd','client/debug/run_executor.gd'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 304: exec
 305: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'tools/phase4_check.py','receipts/phase4/phase4-check.json','receipts/phase4/phase4-check.txt','receipts/phase4/run-harness.json'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 306:  succeeded in 262ms:
 307: // @vitest-environment node
 308: import { afterEach, describe, expect, it } from 'vitest'
 309: import { createWorld, reduceWorld, type WorldResult, type WorldState } from '../scenario'
 310: import { startWorldServer, type RunningWorldServer } from './http-server'
 311: import { PrivilegedControlRefused, WorldService } from './world-service'
 312: 
 313: const decide = (id: string, expectedRevision: number, choice = 'seek-support') => ({ id, expectedRevision, type: 'decide', choice })
 314: const reflect = (id: string, expectedRevision: number) => ({ id, expectedRevision, type: 'reflect' })
 315: const complete = (id: string, expectedRevision: number) => ({ id, expectedRevision, type: 'complete' })
 316: 
 317: /** Command sequences covering accept, idempotent replay, id conflict, stale revision, wrong stage and bad input. */
 318: const SEQUENCES: Record<string, unknown[]> = {
 319:   happyPathSupport: [decide('a', 0), reflect('b', 1), complete('c', 2)],
 320:   happyPathRush: [decide('a', 0, 'rush-response'), reflect('b', 1), complete('c', 2)],
 321:   staleRevision: [decide('a', 0), reflect('b', 0), reflect('b2', 1)],
 322:   staleAfterProgress: [decide('a', 0), reflect('b', 1), complete('c', 1), complete('c2', 2)],
 323:   futureRevision: [decide('a', 5), decide('a2', 0)],
 324:   idempotentReplay: [decide('a', 0), decide('a', 0), reflect('b', 1)],
 325:   idConflict: [decide('a', 0), decide('a', 0, 'rush-response'), reflect('a', 1)],
 326:   wrongStage: [reflect('a', 0), complete('b', 0), decide('c', 0)],
 327:   decideTwice: [decide('a', 0), decide('b', 1)],
 328:   clientSuppliedEffect: [{ ...decide('a', 0), availableCapacity: 100 }, decide('a2', 0)],
 329:   clientSuppliedState: [{ id: 'x', expectedRevision: 0, type: 'decide', choice: 'seek-support', state: { stage: 'complete' } }],
 330:   badInputs: [null, 7, 'decide', [], { id: '', expectedRevision: 0, type: 'reflect' }, { id: 'ok', expectedRevision: -1, type: 'reflect' }, { id: 'ok', expectedRevision: 0, type: 'teleport' }],
 331: }
 332: 
 333: function directRun(commands: unknown[]): WorldResult[] {
 334:   let state: WorldState = createWorld()
 335:   return commands.map(command => {
 336:     const result = reduceWorld(state, command)
 337:     if (result.ok) state = result.state
 338:     return result
 339:   })
 340: }
 341: 
 342: describe('WorldService command-sequence parity with reduceWorld', () => {
 343:   for (const [name, commands] of Object.entries(SEQUENCES)) {
 344:     it(`${name}: every result matches the reducer, and rebuild equals live state`, () => {
 345:       const expected = directRun(commands)
 346:       const service = new WorldService('live')
 347:       commands.forEach((command, index) => {
 348:         const actual = service.handle(command)
 349:         expect(actual).toEqual(expected[index])
 350:         const rebuilt = service.rebuild()
 351:         expect(rebuilt.ok).toBe(true)
 352:         expect(rebuilt.state).toEqual(service.current)
 353:       })
 354:     })
 355:   }
 356: 
 357:   it('the event log holds only accepted, non-replayed commands', () => {
 358:     const service = new WorldService('live')
 359:     for (const command of SEQUENCES.idempotentReplay) service.handle(command)
 360:     expect(service.events).toEqual([decide('a', 0), reflect('b', 1)])
 361:   })
 362: 
 363:   it('a client-supplied effect value is rejected and changes nothing (NEG-2a shape)', () => {
 364:     const service = new WorldService('live')
 365:     const before = service.current
 366:     const result = service.handle({ ...decide('a', 0), availableCapacity: 100 })
 367:     expect(result).toMatchObject({ ok: false, code: 'invalid-command' })
 368:     expect(service.current).toBe(before)
 369:   })
 370: })
 371: 
 372: describe('privileged controls', () => {
 373:   it('live service refuses every privileged control', () => {
 374:     const service = new WorldService('live')
 375:     expect(() => service.testReset()).toThrow(PrivilegedControlRefused)
 376:     expect(() => service.testLoadFixture([])).toThrow(PrivilegedControlRefused)
 377:     expect(() => service.testGoto('complete')).toThrow(PrivilegedControlRefused)
 378:   })
 379: 
 380:   it('goto reaches each stage only through ordinary commands', () => {
 381:     const service = new WorldService('test')
 382:     for (const stage of ['briefing', 'consequence', 'reflected', 'complete'] as const) {
 383:       const result = service.testGoto(stage)
 384:       expect(result.ok).toBe(true)
 385:       expect(service.current.stage).toBe(stage)
 386:       expect(service.rebuild().state).toEqual(service.current)
 387:       expect(service.current.professionalEvidence).toBe('not-assessed')
 388:     }
 389:   })
 390: 
 391:   it('a fixture containing an invalid or stale command is refused whole and leaves state unchanged', () => {
 392:     const service = new WorldService('test')
 393:     service.testGoto('consequence')
 394:     const before = service.current
 395:     expect(service.testLoadFixture([decide('a', 0), reflect('b', 0)])).toMatchObject({ ok: false, code: 'stale-revision' })
 396:     expect(service.testLoadFixture([decide('a', 0), { id: 'b', expectedRevision: 1, type: 'reflect', stage: 'complete' }]))
 397:       .toMatchObject({ ok: false, code: 'invalid-command' })
 398:     expect(service.current).toBe(before)
 399:   })
 400: 
 401:   it('normal commands in the test service still pass revision and stage checks', () => {
 402:     const service = new WorldService('test')
 403:     service.testGoto('reflected')
 404:     expect(service.handle(complete('late', 0))).toMatchObject({ ok: false, code: 'stale-revision' })
 405:     expect(service.handle(reflect('again', 2))).toMatchObject({ ok: false, code: 'invalid-stage' })
 406:     expect(service.handle(complete('done', 2))).toMatchObject({ ok: true })
 407:   })
 408: 
 409:   it('unknown goto targets are refused', () => {
 410:     const service = new WorldService('test')
 411:     expect(service.testGoto('nowhere')).toMatchObject({ ok: false, code: 'invalid-command' })
 412:     expect(service.testGoto('__proto__')).toMatchObject({ ok: false, code: 'invalid-command' })
 413:   })
 414: })
 415: 
 416: describe('HTTP transport', () => {
 417:   let running: RunningWorldServer | undefined
 418:   afterEach(async () => {
 419:     await running?.close()
 420:     running = undefined
 421:   })
 422: 
 423:   const post = (path: string, body: unknown) =>
 424:     fetch(`${running!.url}${path}`, { method: 'POST', headers: { 'content-type': 'application/json' }, body: typeof body === 'string' ? body : JSON.stringify(body) })
 425: 
 426:   it('refuses to bind anywhere but loopback', async () => {
 427:     await expect(startWorldServer({ mode: 'test', host: '0.0.0.0' })).rejects.toThrow(/loopback/)
 428:     await expect(startWorldServer({ mode: 'live', host: '0.0.0.0' })).rejects.toThrow(/loopback/)
 429:   })
 430: 
 431:   it('command-sequence parity over HTTP for every sequence', async () => {
 432:     for (const commands of Object.values(SEQUENCES)) {
 433:       running = await startWorldServer({ mode: 'live' })
 434:       const expected = directRun(commands)
 435:       for (let i = 0; i < commands.length; i++) {
 436:         const response = await post('/command', commands[i])
 437:         const body = await response.json()
 438:         expect(body).toEqual(JSON.parse(JSON.stringify(expected[i])))
 439:         expect(response.status).toBe(expected[i].ok ? 200 : expected[i].ok === false && (expected[i] as { code: string }).code === 'invalid-command' ? 400 : 409)
 440:       }
 441:       const world = await (await fetch(`${running.url}/world`)).json()
 442:       expect(world.state).toEqual(JSON.parse(JSON.stringify(running.service.current)))
 443:       await running.close()
 444:       running = undefined
 445:     }
 446:   })
 447: 
 448:   it('live mode does not mount /test routes', async () => {
 449:     running = await startWorldServer({ mode: 'live' })
 450:     for (const path of ['/test/reset', '/test/fixture', '/test/goto']) {
 451:       const response = await post(path, { stage: 'complete', commands: [] })
 452:       expect(response.status).toBe(404)
 453:     }
 454:     expect(running.service.current.stage).toBe('briefing')
 455:     const health = await (await fetch(`${running.url}/health`)).json()
 456:     expect(health.mode).toBe('live')
 457:   })
 458: 
 459:   it('test mode exposes privileged controls that still go through the reducer', async () => {
 460:     running = await startWorldServer({ mode: 'test' })
 461:     expect((await post('/test/goto', { stage: 'reflected' })).status).toBe(200)
 462:     expect(running.service.current.stage).toBe('reflected')
 463:     const stale = await post('/test/fixture', { commands: [decide('a', 0), reflect('b', 0)] })
 464:     expect(stale.status).toBe(409)
 465:     expect(running.service.current.stage).toBe('reflected')
 466:     expect((await post('/test/reset', {})).status).toBe(200)
 467:     expect(running.service.current.stage).toBe('briefing')
 468:     expect((await fetch(`${running.url}/test/reset`)).status).toBe(405)
 469:   })
 470: 
 471:   it('rejects malformed and oversized bodies without changing state', async () => {
 472:     running = await startWorldServer({ mode: 'live' })
 473:     expect((await post('/command', '{not json')).status).toBe(400)
 474:     expect((await post('/command', JSON.stringify({ pad: 'x'.repeat(20_000) }))).status).toBe(413)
 475:     expect(running.service.current.revision).toBe(0)
 476:   })
 477: })
 478: @echo off
 479: rem UNI-2951 service checks: vitest for restoration-world, then a strict type check of the new files only.
 480: cd /d %~dp0\..\..\..\..
 481: call node_modules\.bin\vitest.cmd run src/lib/restoration-world
 482: if errorlevel 1 exit /b 1
 483: call node_modules\.bin\tsc.cmd --noEmit --strict --target ES2022 --module esnext --moduleResolution bundler --types node --skipLibCheck --resolveJsonModule src/lib/restoration-world/scenario.ts src/lib/restoration-world/service/world-service.ts src/lib/restoration-world/service/http-server.ts src/lib/restoration-world/service/serve.ts src/lib/restoration-world/schema/gen-gdscript.ts
 484: if errorlevel 1 exit /b 1
 485: echo CHECKS PASSED
 486: 
 487:  succeeded in 278ms:
 488: /**
 489:  * UNI-2951 Phase 4: headless, event-sourced world service around the UNI-2774 reducer.
 490:  * Rules live ONLY in ../scenario (reduceWorld). This module adds an append-only log of accepted
 491:  * commands and the ability to rebuild state from that log. It never accepts state from a client.
 492:  *
 493:  * Two modes:
 494:  *  - 'live': normal commands only. Privileged controls do not exist.
 495:  *  - 'test': the isolated test service. Privileged controls (reset, fixture, goto) are available,
 496:  *    and they work ONLY by replaying ordinary commands through reduceWorld, so every revision,
 497:  *    stage and validation check still applies. Nothing can write state directly.
 498:  */
 499: import { createWorld, reduceWorld, replayWorld, type Stage, type WorldResult, type WorldState } from '../scenario'
 500: 
 501: export type ServiceMode = 'live' | 'test'
 502: 
 503: export class PrivilegedControlRefused extends Error {
 504:   constructor() {
 505:     super('privileged control refused: only the isolated test service accepts it')
 506:     this.name = 'PrivilegedControlRefused'
 507:   }
 508: }
 509: 
 510: /** Canonical command path used by the test-only `goto` control. Ordinary commands, nothing else. */
 511: const GOTO_PATH: Record<Stage, readonly unknown[]> = {
 512:   briefing: [],
 513:   consequence: [{ id: 'goto-decide', expectedRevision: 0, type: 'decide', choice: 'seek-support' }],
 514:   reflected: [
 515:     { id: 'goto-decide', expectedRevision: 0, type: 'decide', choice: 'seek-support' },
 516:     { id: 'goto-reflect', expectedRevision: 1, type: 'reflect' },
 517:   ],
 518:   complete: [
 519:     { id: 'goto-decide', expectedRevision: 0, type: 'decide', choice: 'seek-support' },
 520:     { id: 'goto-reflect', expectedRevision: 1, type: 'reflect' },
 521:     { id: 'goto-complete', expectedRevision: 2, type: 'complete' },
 522:   ],
 523: }
 524: 
 525: export class WorldService {
 526:   private state: WorldState = createWorld()
 527:   private readonly log: unknown[] = []
 528: 
 529:   constructor(readonly mode: ServiceMode) {
 530:     if (mode !== 'live' && mode !== 'test') throw new Error(`unknown service mode: ${String(mode)}`)
 531:   }
 532: 
 533:   get current(): WorldState {
 534:     return this.state
 535:   }
 536: 
 537:   /** Copy of the accepted-command log (the event stream). */
 538:   get events(): readonly unknown[] {
 539:     return this.log.slice()
 540:   }
 541: 
 542:   /** Normal command path. Identical semantics to reduceWorld; accepted commands are appended to the log. */
 543:   handle(input: unknown): WorldResult {
 544:     const result = reduceWorld(this.state, input)
 545:     if (result.ok && !result.replayed) {
 546:       this.log.push(result.state.history[result.state.history.length - 1])
 547:       this.state = result.state
 548:     }
 549:     return result
 550:   }
 551: 
 552:   /** Rebuild from the log alone. Must equal `current` (determinism check). */
 553:   rebuild(): WorldResult {
 554:     return replayWorld(this.log)
 555:   }
 556: 
 557:   // ---- privileged controls: isolated test service only ----
 558: 
 559:   testReset(): WorldState {
 560:     this.requireTest()
 561:     this.state = createWorld()
 562:     this.log.length = 0
 563:     return this.state
 564:   }
 565: 
 566:   /** Load a fixture by replaying ordinary commands from a fresh world. All-or-nothing. */
 567:   testLoadFixture(commands: readonly unknown[]): WorldResult {
 568:     this.requireTest()
 569:     if (!Array.isArray(commands)) return { ok: false, code: 'invalid-command', state: this.state }
 570:     const trial = new WorldService('test')
 571:     for (const command of commands) {
 572:       const result = trial.handle(command)
 573:       if (!result.ok) return { ok: false, code: result.code, state: this.state }
 574:     }
 575:     this.state = trial.state
 576:     this.log.length = 0
 577:     this.log.push(...trial.log)
 578:     return { ok: true, state: this.state, replayed: false }
 579:   }
 580: 
 581:   testGoto(stage: unknown): WorldResult {
 582:     this.requireTest()
 583:     if (typeof stage !== 'string' || !Object.prototype.hasOwnProperty.call(GOTO_PATH, stage)) {
 584:       return { ok: false, code: 'invalid-command', state: this.state }
 585:     }
 586:     return this.testLoadFixture(GOTO_PATH[stage as Stage])
 587:   }
 588: 
 589:   private requireTest(): void {
 590:     if (this.mode !== 'test') throw new PrivilegedControlRefused()
 591:   }
 592: }
 593: /**
 594:  * UNI-2951: local HTTP transport for the world service, used by the Godot client and the harness.
 595:  * Bound to loopback only. The Godot client sends commands; it never sends state.
 596:  *
 597:  * Routes (both modes):  GET /health   GET /world   POST /command
 598:  * Routes (test mode):   POST /test/reset   POST /test/fixture {commands}   POST /test/goto {stage}
 599:  * In live mode the /test/* routes are not mounted at all (404), and the service object refuses them too.
 600:  */
 601: import { createServer, type IncomingMessage, type Server, type ServerResponse } from 'node:http'
 602: import type { AddressInfo } from 'node:net'
 603: import { PrivilegedControlRefused, WorldService, type ServiceMode } from './world-service'
 604: 
 605: const LOOPBACK = new Set(['127.0.0.1', '::1'])
 606: const MAX_BODY = 16 * 1024
 607: 
 608: export interface WorldServerOptions {
 609:   mode: ServiceMode
 610:   host?: string
 611:   port?: number
 612: }
 613: 
 614: export interface RunningWorldServer {
 615:   server: Server
 616:   service: WorldService
 617:   url: string
 618:   close(): Promise<void>
 619: }
 620: 
 621: function send(res: ServerResponse, status: number, body: unknown, mode: ServiceMode): void {
 622:   const text = JSON.stringify(body)
 623:   res.writeHead(status, {
 624:     'content-type': 'application/json; charset=utf-8',
 625:     'cache-control': 'no-store',
 626:     'x-rw-service-mode': mode,
 627:   })
 628:   res.end(text)
 629: }
 630: 
 631: function readJson(req: IncomingMessage): Promise<{ ok: true; value: unknown } | { ok: false; status: number }> {
 632:   return new Promise(resolve => {
 633:     const chunks: Buffer[] = []
 634:     let size = 0
 635:     let done = false
 636:     req.on('data', (chunk: Buffer) => {
 637:       if (done) return
 638:       size += chunk.length
 639:       if (size > MAX_BODY) {
 640:         done = true
 641:         resolve({ ok: false, status: 413 })
 642:         req.resume()
 643:         return
 644:       }
 645:       chunks.push(chunk)
 646:     })
 647:     req.on('end', () => {
 648:       if (done) return
 649:       done = true
 650:       try {
 651:         resolve({ ok: true, value: JSON.parse(Buffer.concat(chunks).toString('utf8')) })
 652:       } catch {
 653:         resolve({ ok: false, status: 400 })
 654:       }
 655:     })
 656:     req.on('error', () => {
 657:       if (!done) {
 658:         done = true
 659:         resolve({ ok: false, status: 400 })
 660:       }
 661:     })
 662:   })
 663: }
 664: 
 665: /** HTTP status for a reducer result. 200 for accepted or idempotent replay; 409 for conflicts. */
 666: export function statusFor(result: { ok: boolean; code?: string }): number {
 667:   if (result.ok) return 200
 668:   if (result.code === 'invalid-command') return 400
 669:   return 409
 670: }
 671: 
 672: export function startWorldServer(options: WorldServerOptions): Promise<RunningWorldServer> {
 673:   const mode = options.mode
 674:   const host = options.host ?? '127.0.0.1'
 675:   if (!LOOPBACK.has(host)) {
 676:     return Promise.reject(new Error(`world service binds to loopback only (got ${host})`))
 677:   }
 678:   const service = new WorldService(mode)
 679: 
 680:   const server = createServer(async (req, res) => {
 681:     const path = (req.url ?? '/').split('?')[0]
 682:     try {
 683:       if (req.method === 'GET' && path === '/health') {
 684:         return send(res, 200, { mode, schemaVersion: 1, scenarioVersion: service.current.scenarioVersion }, mode)
 685:       }
 686:       if (req.method === 'GET' && path === '/world') {
 687:         return send(res, 200, { ok: true, state: service.current }, mode)
 688:       }
 689:       if (req.method === 'POST' && path === '/command') {
 690:         const body = await readJson(req)
 691:         if (!body.ok) return send(res, body.status, { ok: false, code: 'invalid-command', state: service.current }, mode)
 692:         const result = service.handle(body.value)
 693:         return send(res, statusFor(result), result, mode)
 694:       }
 695:       if (path.startsWith('/test/')) {
 696:         if (mode !== 'test') return send(res, 404, { ok: false, code: 'not-found' }, mode)
 697:         if (req.method !== 'POST') return send(res, 405, { ok: false, code: 'method-not-allowed' }, mode)
 698:         const body = await readJson(req)
 699:         if (!body.ok) return send(res, body.status, { ok: false, code: 'invalid-command', state: service.current }, mode)
 700:         const value = (body.value ?? {}) as Record<string, unknown>
 701:         if (path === '/test/reset') return send(res, 200, { ok: true, state: service.testReset() }, mode)
 702:         if (path === '/test/fixture') {
 703:           const result = service.testLoadFixture(value.commands as unknown[])
 704:           return send(res, statusFor(result), result, mode)
 705:         }
 706:         if (path === '/test/goto') {
 707:           const result = service.testGoto(value.stage)
 708:           return send(res, statusFor(result), result, mode)
 709:         }
 710:         return send(res, 404, { ok: false, code: 'not-found' }, mode)
 711:       }
 712:       return send(res, 404, { ok: false, code: 'not-found' }, mode)
 713:     } catch (error) {
 714:       if (error instanceof PrivilegedControlRefused) return send(res, 403, { ok: false, code: 'privileged-refused' }, mode)
 715:       return send(res, 500, { ok: false, code: 'internal-error' }, mode)
 716:     }
 717:   })
 718: 
 719:   return new Promise((resolve, reject) => {
 720:     server.once('error', reject)
 721:     server.listen(options.port ?? 0, host, () => {
 722:       const address = server.address() as AddressInfo
 723:       const shownHost = address.family === 'IPv6' ? `[${address.address}]` : address.address
 724:       resolve({
 725:         server,
 726:         service,
 727:         url: `http://${shownHost}:${address.port}`,
 728:         close: () => new Promise<void>((done, fail) => server.close(err => (err ? fail(err) : done()))),
 729:       })
 730:     })
 731:   })
 732: }
 733: /**
 734:  * Start the local world service.
 735:  *   tsx src/lib/restoration-world/service/serve.ts --mode live --port 8787
 736:  *   tsx src/lib/restoration-world/service/serve.ts --mode test --port 8788
 737:  * Loopback only. Fictional data only. Not a deployment target.
 738:  */
 739: import { startWorldServer } from './http-server'
 740: import type { ServiceMode } from './world-service'
 741: 
 742: function arg(name: string, fallback: string): string {
 743:   const index = process.argv.indexOf(`--${name}`)
 744:   return index >= 0 && process.argv[index + 1] ? process.argv[index + 1] : fallback
 745: }
 746: 
 747: const mode = arg('mode', 'live') as ServiceMode
 748: const port = Number(arg('port', mode === 'test' ? '8788' : '8787'))
 749: 
 750: startWorldServer({ mode, port })
 751:   .then(running => {
 752:     process.stdout.write(`restoration-world service mode=${mode} url=${running.url}\n`)
 753:     const stop = () => running.close().then(() => process.exit(0))
 754:     process.on('SIGINT', stop)
 755:     process.on('SIGTERM', stop)
 756:   })
 757:   .catch(error => {
 758:     process.stderr.write(`failed to start: ${(error as Error).message}\n`)
 759:     process.exit(1)
 760:   })
 761: 
 762:  succeeded in 269ms:
 763: class_name RWServiceClient
 764: extends Node
 765: ## Talks to the world service. Sends commands; reads state. Never computes or stores a rule outcome.
 766: ## The displayed state is always the last state the service returned.
 767: 
 768: signal state_changed(state: Dictionary)
 769: 
 770: var base_url := "http://127.0.0.1:8787"
 771: var state: Dictionary = {}
 772: 
 773: 
 774: func _init(url: String = "") -> void:
 775: 	if url != "":
 776: 		base_url = url
 777: 
 778: 
 779: func refresh() -> Dictionary:
 780: 	var r: Dictionary = await RWHttp.get_json(self, base_url + "/world")
 781: 	if r.ok and typeof(r.body) == TYPE_DICTIONARY and RWTypes.is_world_state(r.body.get("state")):
 782: 		_accept(r.body.state)
 783: 	return r
 784: 
 785: 
 786: ## Sends one command built with RWTypes. Returns the service response unchanged.
 787: func send(command: Dictionary) -> Dictionary:
 788: 	var r: Dictionary = await RWHttp.post_json(self, base_url + "/command", command)
 789: 	if typeof(r.body) == TYPE_DICTIONARY and RWTypes.is_world_state(r.body.get("state")):
 790: 		_accept(r.body.state)
 791: 	return r
 792: 
 793: 
 794: func health() -> Dictionary:
 795: 	return await RWHttp.get_json(self, base_url + "/health")
 796: 
 797: 
 798: func revision() -> int:
 799: 	return int(state.get("revision", 0))
 800: 
 801: 
 802: func _accept(next: Dictionary) -> void:
 803: 	state = next
 804: 	state_changed.emit(state)
 805: class_name RWHttp
 806: extends RefCounted
 807: ## Minimal JSON-over-HTTP helper. Returns {"status": int, "body": Variant, "ok": bool}.
 808: ## status 0 means the request could not be made or completed.
 809: 
 810: 
 811: static func request(owner: Node, method: HTTPClient.Method, url: String, body: Variant = null) -> Dictionary:
 812: 	var http := HTTPRequest.new()
 813: 	http.timeout = 10.0
 814: 	owner.add_child(http)
 815: 	var headers := PackedStringArray(["content-type: application/json", "accept: application/json"])
 816: 	var data := "" if body == null else JSON.stringify(body)
 817: 	var err := http.request(url, headers, method, data)
 818: 	if err != OK:
 819: 		http.queue_free()
 820: 		return {"status": 0, "body": null, "ok": false, "error": err}
 821: 	var res: Array = await http.request_completed
 822: 	http.queue_free()
 823: 	if int(res[0]) != HTTPRequest.RESULT_SUCCESS:
 824: 		return {"status": 0, "body": null, "ok": false, "error": int(res[0])}
 825: 	var text := (res[3] as PackedByteArray).get_string_from_utf8()
 826: 	var parsed: Variant = JSON.parse_string(text) if text != "" else null
 827: 	return {"status": int(res[1]), "body": parsed, "ok": int(res[1]) >= 200 and int(res[1]) < 300}
 828: 
 829: 
 830: static func get_json(owner: Node, url: String) -> Dictionary:
 831: 	return await request(owner, HTTPClient.METHOD_GET, url)
 832: 
 833: 
 834: static func post_json(owner: Node, url: String, body: Variant) -> Dictionary:
 835: 	return await request(owner, HTTPClient.METHOD_POST, url, body)
 836: extends Node
 837: ## Autoload "Boot".
 838: ## - Attaches the DebugConsole ONLY in a debug build AND only if its script exists. Player exports exclude
 839: ##   res://debug/ entirely (export_presets.cfg), so in a player build there is nothing to load.
 840: ## - Routes harness entry points from user command-line args (after "--"):
 841: ##     --rw-probe=<out.json>   exported-client smoke probe (observe only)
 842: ##     --rw-bench=<out.json>   live performance benchmark
 843: ##     --rw-run=<run.json> --rw-record=<out.json>   scripted run (debug builds only; lives in res://debug/)
 844: 
 845: const DEBUG_DIR := "res://debug/"
 846: const DEBUG_CONSOLE_SCRIPT := DEBUG_DIR + "debug_console.gd"
 847: const RUN_EXECUTOR_SCRIPT := DEBUG_DIR + "run_executor.gd"
 848: 
 849: var debug_console: Node = null
 850: 
 851: 
 852: func _ready() -> void:
 853: 	if OS.is_debug_build() and ResourceLoader.exists(DEBUG_CONSOLE_SCRIPT):
 854: 		debug_console = (load(DEBUG_CONSOLE_SCRIPT) as GDScript).new()
 855: 		debug_console.name = "DebugConsole"
 856: 		get_tree().root.add_child.call_deferred(debug_console)
 857: 
 858: 	var probe_out := user_arg("--rw-probe=")
 859: 	if probe_out != "":
 860: 		var probe: Node = preload("res://harness/probe.gd").new()
 861: 		add_child(probe)
 862: 		probe.call_deferred("run", probe_out)
 863: 		return
 864: 
 865: 	var bench_out := user_arg("--rw-bench=")
 866: 	if bench_out != "":
 867: 		var bench: Node = preload("res://harness/benchmark.gd").new()
 868: 		add_child(bench)
 869: 		bench.call_deferred("run", bench_out)
 870: 		return
 871: 
 872: 	var run_file := user_arg("--rw-run=")
 873: 	if run_file != "":
 874: 		if not (OS.is_debug_build() and ResourceLoader.exists(RUN_EXECUTOR_SCRIPT)):
 875: 			push_error("scripted runs need a debug harness build")
 876: 			get_tree().quit(3)
 877: 			return
 878: 		var executor: Node = (load(RUN_EXECUTOR_SCRIPT) as GDScript).new()
 879: 		add_child(executor)
 880: 		executor.call_deferred("run", run_file, user_arg("--rw-record="))
 881: 
 882: 
 883: static func user_arg(prefix: String) -> String:
 884: 	for a in OS.get_cmdline_user_args():
 885: 		if a.begins_with(prefix):
 886: 			return a.substr(prefix.length())
 887: 	return ""
 888: extends CanvasLayer
 889: ## DebugConsole: privileged playtest controls (state, goto, fixture, reset). DEBUG HARNESS BUILDS ONLY.
 890: ## This file lives under res://debug/, which the player export excludes. Every control targets the
 891: ## isolated test service and refuses unless that service reports mode "test". The service enforces the
 892: ## same rule on its side, and its privileged controls only replay ordinary commands.
 893: 
 894: const MARKER := "RW_DEBUG_CONSOLE_PRESENT"
 895: const TOGGLE_KEY := KEY_F12
 896: const DEFAULT_TEST_SERVICE := "http://127.0.0.1:8788"
 897: 
 898: var test_service_url := DEFAULT_TEST_SERVICE
 899: var _open := false
 900: var _label: Label
 901: 
 902: 
 903: func _ready() -> void:
 904: 	layer = 100
 905: 	var url: String = load("res://core/boot.gd").user_arg("--rw-test-service=")
 906: 	if url != "":
 907: 		test_service_url = url
 908: 	_label = Label.new()
 909: 	_label.text = "DEBUG CONSOLE (test service only)"
 910: 	_label.visible = false
 911: 	add_child(_label)
 912: 
 913: 
 914: func _unhandled_input(event: InputEvent) -> void:
 915: 	var key := event as InputEventKey
 916: 	if key and key.pressed and not key.echo and key.keycode == TOGGLE_KEY:
 917: 		_open = not _open
 918: 		_label.visible = _open
 919: 
 920: 
 921: func is_open() -> bool:
 922: 	return _open
 923: 
 924: 
 925: ## True only if the configured service says it is the isolated test service.
 926: func is_test_service() -> bool:
 927: 	var r: Dictionary = await RWHttp.get_json(self, test_service_url + "/health")
 928: 	return r.ok and typeof(r.body) == TYPE_DICTIONARY and r.body.get("mode") == RWTypes.SERVICEMODE_TEST
 929: 
 930: 
 931: func reset() -> Dictionary:
 932: 	return await _privileged("/test/reset", {})
 933: 
 934: 
 935: func goto_stage(stage: String) -> Dictionary:
 936: 	return await _privileged("/test/goto", {"stage": stage})
 937: 
 938: 
 939: func load_fixture(commands: Array) -> Dictionary:
 940: 	return await _privileged("/test/fixture", {"commands": commands})
 941: 
 942: 
 943: func world_state() -> Dictionary:
 944: 	var r: Dictionary = await RWHttp.get_json(self, test_service_url + "/world")
 945: 	return r.body.get("state", {}) if r.ok and typeof(r.body) == TYPE_DICTIONARY else {}
 946: 
 947: 
 948: func _privileged(path: String, body: Dictionary) -> Dictionary:
 949: 	if not await is_test_service():
 950: 		return {"status": 0, "ok": false, "body": {"code": "not-test-service"}}
 951: 	return await RWHttp.post_json(self, test_service_url + path, body)
 952: extends Node
 953: ## Scripted run executor. DEBUG HARNESS BUILDS ONLY (lives under res://debug/).
 954: ## Reads a run file, prepares the isolated test service, sends each action as an ORDINARY command
 955: ## (the service applies every rule), evaluates assertions against the state the service returns,
 956: ## and writes a completion record. tools/check_completion.py then rejects any record whose counts,
 957: ## checkpoints or file hash do not match the run file.
 958: ##
 959: ## Run file shape (JSON):
 960: ## {"run_id": "...", "setup": {"goto": "briefing"},
 961: ##  "actions": [{"type": "decide", "choice": "seek-support"} | {"type": "reflect"} | {"type": "complete"}
 962: ##              | {"raw": {...}}   (send exactly this payload, for negative tests)],
 963: ##  "assertions": [{"after_action": 1, "path": "stage", "equals": "consequence"}
 964: ##                 | {"after_action": 1, "response": "status", "equals": 409}],
 965: ##  "checkpoints": [{"name": "after-decide", "after_action": 1}]}
 966: 
 967: var _record := {}
 968: 
 969: 
 970: func run(run_file: String, record_path: String) -> void:
 971: 	var exit_code := await _run(run_file, record_path)
 972: 	get_tree().quit(exit_code)
 973: 
 974: 
 975: func _run(run_file: String, record_path: String) -> int:
 976: 	var text := FileAccess.get_file_as_string(run_file)
 977: 	var spec: Variant = JSON.parse_string(text)
 978: 	if typeof(spec) != TYPE_DICTIONARY:
 979: 		return _fail(record_path, "run file is not a JSON object")
 980: 	var console: Node = get_node_or_null("/root/DebugConsole")
 981: 	if console == null:
 982: 		await get_tree().process_frame
 983: 		console = get_node_or_null("/root/DebugConsole")
 984: 	if console == null:
 985: 		return _fail(record_path, "DebugConsole not present")
 986: 	if not await console.is_test_service():
 987: 		return _fail(record_path, "service is not the isolated test service")
 988: 
 989: 	var client := RWServiceClient.new(console.test_service_url)
 990: 	add_child(client)
 991: 	var setup: Dictionary = spec.get("setup", {})
 992: 	var prep: Dictionary = await console.goto_stage(String(setup.get("goto", "briefing")))
 993: 	if not prep.ok:
 994: 		return _fail(record_path, "setup failed: %s" % JSON.stringify(prep.body))
 995: 	await client.refresh()
 996: 
 997: 	var actions: Array = spec.get("actions", [])
 998: 	var assertions: Array = spec.get("assertions", [])
 999: 	var checkpoints: Array = spec.get("checkpoints", [])
1000: 	var responses: Array = []
1001: 	var states: Array = [client.state.duplicate(true)]
1002: 	var checkpoints_hit: Array = []
1003: 	var actions_run := 0
1004: 	var run_id := String(spec.get("run_id", "run"))
1005: 
1006: 	_hit_checkpoints(checkpoints, 0, checkpoints_hit)
1007: 	for i in actions.size():
1008: 		var action: Dictionary = actions[i]
1009: 		var command: Dictionary
1010: 		if action.has("raw"):
1011: 			command = action.raw
1012: 		else:
1013: 			var id := "%s-%d" % [run_id, i + 1]
1014: 			match String(action.get("type", "")):
1015: 				RWTypes.COMMANDTYPE_DECIDE:
1016: 					command = RWTypes.decide(id, client.revision(), String(action.get("choice", "")))
1017: 				RWTypes.COMMANDTYPE_REFLECT:
1018: 					command = RWTypes.reflect(id, client.revision())
1019: 				RWTypes.COMMANDTYPE_COMPLETE:
1020: 					command = RWTypes.complete(id, client.revision())
1021: 				_:
1022: 					command = action
1023: 		var response: Dictionary = await client.send(command)
1024: 		responses.append({"status": response.status, "code": (response.body.get("code", "") if typeof(response.body) == TYPE_DICTIONARY else "")})
1025: 		await client.refresh()
1026: 		states.append(client.state.duplicate(true))
1027: 		actions_run += 1
1028: 		_hit_checkpoints(checkpoints, actions_run, checkpoints_hit)
1029: 
1030: 	var assertions_run := 0
1031: 	var assertions_passed := 0
1032: 	var results: Array = []
1033: 	for a in assertions:
1034: 		assertions_run += 1
1035: 		var after := int(a.get("after_action", actions_run))
1036: 		var actual: Variant = null
1037: 		if a.has("path"):
1038: 			actual = _dig(states[clampi(after, 0, states.size() - 1)], String(a.path))
1039: 		elif a.has("response") and after >= 1 and after <= responses.size():
1040: 			actual = responses[after - 1].get(String(a.response))
1041: 		var passed := _same(actual, a.get("equals"))
1042: 		if passed:
1043: 			assertions_passed += 1
1044: 		results.append({"assertion": a, "actual": actual, "passed": passed})
1045: 
1046: 	_record = {
1047: 		"run_id": run_id,
1048: 		"run_file_sha256": FileAccess.get_sha256(run_file),
1049: 		"actions_run": actions_run,
1050: 		"assertions_run": assertions_run,
1051: 		"assertions_passed": assertions_passed,
1052: 		"checkpoints_hit": checkpoints_hit,
1053: 		"results": results,
1054: 		"responses": responses,
1055: 		"final_state": client.state,
1056: 		"godot_version": Engine.get_version_info().string,
1057: 		"debug_build": OS.is_debug_build(),
1058: 	}
1059: 	_write(record_path)
1060: 	return 0 if assertions_passed == assertions_run else 1
1061: 
1062: 
1063: func _hit_checkpoints(checkpoints: Array, after: int, hit: Array) -> void:
1064: 	for c in checkpoints:
1065: 		if int(c.get("after_action", -1)) == after:
1066: 			hit.append(String(c.get("name", "")))
1067: 
1068: 
1069: func _dig(state: Variant, path: String) -> Variant:
1070: 	var cur: Variant = state
1071: 	for part in path.split("."):
1072: 		if typeof(cur) != TYPE_DICTIONARY or not (cur as Dictionary).has(part):
1073: 			return null
1074: 		cur = cur[part]
1075: 	return cur
1076: 
1077: 
1078: func _same(a: Variant, b: Variant) -> bool:
1079: 	if (typeof(a) == TYPE_INT or typeof(a) == TYPE_FLOAT) and (typeof(b) == TYPE_INT or typeof(b) == TYPE_FLOAT):
1080: 		return float(a) == float(b)
1081: 	return typeof(a) == typeof(b) and a == b
1082: 
1083: 
1084: func _fail(record_path: String, reason: String) -> int:
1085: 	_record = {"error": reason, "actions_run": 0, "assertions_run": 0, "assertions_passed": 0, "checkpoints_hit": []}
1086: 	_write(record_path)
1087: 	push_error(reason)
1088: 	return 2
1089: 
1090: 
1091: func _write(record_path: String) -> void:
1092: 	if record_path == "":
1093: 		print(JSON.stringify(_record))
1094: 		return
1095: 	var f := FileAccess.open(record_path, FileAccess.WRITE)
1096: 	f.store_string(JSON.stringify(_record, "  "))
1097: 	f.close()
1098: 
1099:  succeeded in 265ms:
1100: """Phase 4 harness gate: run every harness check (and its control) and write one receipt.
1101: 
1102: Checks, each must pass:
1103:   1. Service: vitest (scenario + service + schema) and strict type check   [service worktree]
1104:   2. Generated GDScript types are current for the schema
1105:   3. Every client script parses (with a control that a broken script fails)
1106:   4. gdUnit4 client tests pass, AND a deliberately failing control suite is reported as failing
1107:   5. Completion-record checker unit tests
1108:   6. Export check: player clean by scan + exported smoke probe; debug control detected by both
1109:   7. Scripted runs accepted (smoke + negative), live-service control refused, wrong-assertion control rejected
1110: 
1111: Usage: python tools/phase4_check.py      -> receipts/phase4/phase4-check.json and .txt
1112: """
1113: import json
1114: import os
1115: import shutil
1116: import subprocess
1117: import sys
1118: 
1119: ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
1120: CLIENT = os.path.join(ROOT, "client")
1121: SERVICE = r"D:\ug-wt-rw-service"
1122: OUT = os.path.join(ROOT, "receipts", "phase4")
1123: GODOT = shutil.which("godot_console") or "godot_console"
1124: PY = sys.executable
1125: 
1126: 
1127: def run(cmd, cwd=ROOT, timeout=900):
1128:     r = subprocess.run(cmd, cwd=cwd, capture_output=True, text=True, timeout=timeout, encoding="utf-8", errors="replace")
1129:     return r.returncode, (r.stdout or "") + (r.stderr or "")
1130: 
1131: 
1132: def gdunit(path):
1133:     return run([GODOT, "--headless", "--path", CLIENT, "-s", "-d", "res://addons/gdUnit4/bin/GdUnitCmdTool.gd",
1134:                 "--ignoreHeadlessMode", "-a", path], timeout=300)
1135: 
1136: 
1137: def main():
1138:     os.makedirs(OUT, exist_ok=True)
1139:     results = {}
1140:     log = []
1141: 
1142:     def record(name, ok, detail):
1143:         results[name] = ok
1144:         log.append(f"{'PASS' if ok else 'FAIL'} {name}\n{detail.strip()[-1500:]}\n")
1145:         print(("PASS " if ok else "FAIL ") + name, flush=True)
1146: 
1147:     code, out = run(["cmd", "/c", os.path.join(SERVICE, r"apps\web\src\lib\restoration-world\service\check.cmd")])
1148:     record("service_tests_and_typecheck", code == 0 and "CHECKS PASSED" in out, out)
1149: 
1150:     code, out = run([PY, "tools/check_types.py"])
1151:     record("generated_types_current", code == 0, out)
1152: 
1153:     run([GODOT, "--headless", "--path", CLIENT, "--import"], timeout=300)
1154:     code, out = run(["powershell", "-NoProfile", "-File", "tools/parse_check.ps1"])
1155:     record("client_scripts_parse", code == 0 and "ALL OK" in out, out)
1156: 
1157:     code, out = gdunit("res://tests")
1158:     record("gdunit_client_tests_pass", code == 0 and " 0 failures" in out and " 0 errors" in out, out)
1159:     code, out = gdunit("res://tests_control")
1160:     record("control_gdunit_reports_failure", code != 0 and "1 failures" in out, out)
1161: 
1162:     code, out = run([PY, "tools/test_check_completion.py"])
1163:     record("completion_checker_unit_tests", code == 0, out)
1164: 
1165:     code, out = run([PY, "tools/export_check.py", "--out", OUT])
1166:     record("export_scan_and_exported_smoke_test", code == 0 and "EXPORT CHECK: PASS" in out, out)
1167: 
1168:     code, out = run([PY, "tools/run_harness.py", "--out", OUT, "client/harness/runs/p4-smoke.json", "client/harness/runs/p4-negative.json"])
1169:     record("scripted_runs_accepted_and_live_control_refused", code == 0 and "RUN HARNESS: PASS" in out, out)
1170: 
1171:     code, out = run([PY, "tools/run_harness.py", "--out", os.path.join(OUT, "control"), "client/harness/runs/control-wrong-assertion.json"])
1172:     record("control_wrong_assertion_rejected", "REJECTED control-wrong-assertion" in out and "assertions_passed 0 != assertions_run 1" in out, out)
1173: 
1174:     _, client_head = run(["git", "rev-parse", "HEAD"])
1175:     _, service_head = run(["git", "-C", SERVICE, "rev-parse", "HEAD"])
1176:     summary = {"client_commit": client_head.strip(), "service_commit": service_head.strip(), "checks": results,
1177:                "verdict": "PASS" if all(results.values()) else "FAIL",
1178:                "note": "Performance benchmark is record-only before L22; see bench-selftest.json (tools/bench.py)."}
1179:     with open(os.path.join(OUT, "phase4-check.json"), "w", encoding="utf-8") as f:
1180:         json.dump(summary, f, indent=2)
1181:     with open(os.path.join(OUT, "phase4-check.txt"), "w", encoding="utf-8") as f:
1182:         f.write("\n".join(log))
1183:         f.write(f"\nPHASE 4 CHECK: {summary['verdict']}\n")
1184:     print("PHASE 4 CHECK:", summary["verdict"])
1185:     return 0 if summary["verdict"] == "PASS" else 1
1186: 
1187: 
1188: if __name__ == "__main__":
1189:     sys.exit(main())
1190: {
1191:   "client_commit": "f69213d1e02431d6d74686ba271a424558e9ced1",
1192:   "service_commit": "4e901d4427c5a8bcbcb2ecd37ce19064bd65b10e",
1193:   "checks": {
1194:     "service_tests_and_typecheck": true,
1195:     "generated_types_current": true,
1196:     "client_scripts_parse": true,
1197:     "gdunit_client_tests_pass": true,
1198:     "control_gdunit_reports_failure": true,
1199:     "completion_checker_unit_tests": true,
1200:     "export_scan_and_exported_smoke_test": true,
1201:     "scripted_runs_accepted_and_live_control_refused": true,
1202:     "control_wrong_assertion_rejected": true
1203:   },
1204:   "verdict": "PASS",
1205:   "note": "Performance benchmark is record-only before L22; see bench-selftest.json (tools/bench.py)."
1206: }
1207: PASS service_tests_and_typecheck
1208: [33m(!) Your Vite config uses features that are unsupported by `configLoader: 'native'`, which is planned to become the default in a future major version of Vite:
1209:   - `__dirname` (vitest.config.mts:80:25). Use `import.meta.dirname` instead
1210: Set `VITE_CONFIG_NATIVE_IGNORE_WARNING=true` to suppress this warning.[39m
1211: [2m10:23:39 am[22m [33m[1m[vite][22m[39m [33mwarning: `esbuild` option was specified by "vitest:project" plugin. This option is deprecated, please use `oxc` instead.[39m
1212: [33mThe plugin "vite-tsconfig-paths" is detected. Vite now supports tsconfig paths resolution natively via the [1mresolve.tsconfigPaths[22m option. You can remove the plugin and set [1mresolve.tsconfigPaths: true[22m in your Vite config instead.[39m
1213: [33m(!) Your Vite config uses features that are unsupported by `configLoader: 'native'`, which is planned to become the default in a future major version of Vite:
1214:   - `__dirname` (vitest.config.mts:80:25). Use `import.meta.dirname` instead
1215: Set `VITE_CONFIG_NATIVE_IGNORE_WARNING=true` to suppress this warning.[39m
1216: [2m10:23:39 am[22m [33m[1m[vite][22m[39m [33mwarning: `esbuild` option was specified by "vitest:project" plugin. This option is deprecated, please use `oxc` instead.[39m
1217: [33mThe plugin "vite-tsconfig-paths" is detected. Vite now supports tsconfig paths resolution natively via the [1mresolve.tsconfigPaths[22m option. You can remove the plugin and set [1mresolve.tsconfigPaths: true[22m in your Vite config instead.[39m
1218: 
1219: PASS generated_types_current
1220: TYPES CURRENT: 5af9dda28873b141929efd008e2d599f7ffcd91873931bf4457abe2857666af5
1221: 
1222: PASS client_scripts_parse
1223: ok   res://core/boot.gd
1224: ok   res://core/http_json.gd
1225: ok   res://core/rw_types.gd
1226: ok   res://core/service_client.gd
1227: ok   res://debug/debug_console.gd
1228: ok   res://debug/run_executor.gd
1229: ok   res://harness/benchmark.gd
1230: ok   res://harness/bench_scene.gd
1231: ok   res://harness/probe.gd
1232: ok   res://main/main.gd
1233: ok   res://tests/test_rw_types.gd
1234: ok   res://tests_control/test_must_fail.gd
1235: PARSE CHECK: ALL OK
1236: 
1237: PASS gdunit_client_tests_pass
1238: 5;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_schema_hash_is_present[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 2ms[0m
1239: [38;2;128;128;128m[0m
1240:   [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_service_client_does_not_accept_non_state[0m[38;2;34;139;34m STARTED[0m[38;2;128;128;128m[0m
1241:   [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_service_client_does_not_accept_non_state[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 3ms[0m
1242: [38;2;128;128;128m[0m
1243: [38;2;30;144;255mStatistics:[0m[38;2;128;128;128m 5 test cases | 0 errors | 0 failures | 0 flaky | 0 skipped | 0 orphans |[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 26ms[0m
1244: [38;2;128;128;128m[0m
1245: [38;2;128;128;128m[0m
1246: [38;2;30;144;255mOverall Summary:[0m[38;2;255;255;255m 5 test cases | 0 errors | 0 failures | 0 flaky | 0 skipped | 0 orphans |[0m
1247: [38;2;233;150;122mExecuted test suites: (1/1)[0m
1248: [38;2;233;150;122mExecuted test cases : (5/5)[0m
1249: [38;2;233;150;122mTotal execution time: 26ms[0m
1250: [38;2;255;255;255m [0m[38;2;100;149;237mOpen XML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_2/results.xml[0m
1251: [38;2;100;149;237mOpen HTML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_2/index.html[0m
1252: [38;2;233;150;122mExit code: 0[0m
1253: Run dispose test resources
1254: 
1255: PASS control_gdunit_reports_failure
1256: > [0m[38;2;250;235;215mtest_control_deliberately_fails[0m[38;2;34;139;34m STARTED[0m[38;2;128;128;128m[0m
1257:   [38;2;250;235;215mres://tests_control/test_must_fail.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_control_deliberately_fails[0m[38;2;178;34;34m[1m FAILED[0m[38;2;100;149;237m 3ms[0m
1258:   [38;2;0;206;209m[1m[4mReport:[0m
1259:   [38;2;128;128;128m[38;2;255;69;0mExpecting:[0m
1260:  [38;2;30;144;255m3[0m
1261:  but was
1262:  [38;2;30;144;255m2[0m[0m[38;2;173;216;230m	at 'test_control_deliberately_fails' in res://tests_control/test_must_fail.gd:7[0m[38;2;128;128;128m[0m
1263: [38;2;128;128;128m[0m
1264: [38;2;30;144;255mStatistics:[0m[38;2;128;128;128m 1 test cases | 0 errors | 1 failures | 0 flaky | 0 skipped | 0 orphans |[0m[38;2;178;34;34m[1m FAILED[0m[38;2;100;149;237m 8ms[0m
1265: [38;2;128;128;128m[0m
1266: [38;2;128;128;128m[0m
1267: [38;2;30;144;255mOverall Summary:[0m[38;2;255;255;255m 1 test cases | 0 errors | 1 failures | 0 flaky | 0 skipped | 0 orphans |[0m
1268: [38;2;233;150;122mExecuted test suites: (1/1)[0m
1269: [38;2;233;150;122mExecuted test cases : (1/1)[0m
1270: [38;2;233;150;122mTotal execution time: 8ms[0m
1271: [38;2;255;255;255m [0m[38;2;100;149;237mOpen XML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_3/results.xml[0m
1272: [38;2;100;149;237mOpen HTML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_3/index.html[0m
1273: [38;2;178;34;34mExit code: 100[0m
1274: Run dispose test resources
1275: 
1276: PASS completion_checker_unit_tests
1277: .......
1278: ----------------------------------------------------------------------
1279: Ran 7 tests in 0.016s
1280: 
1281: OK
1282: 
1283: PASS export_scan_and_exported_smoke_test
1284: PASS player_scan_clean
1285: PASS player_probe_ran
1286: PASS player_probe_no_debug_control
1287: PASS control_debug_scan_detects_console
1288: PASS control_debug_probe_detects_console
1289: player probe attempts: {"boot_holds_console": false, "console_node_present": false, "console_script_exists": false, "console_script_loads": false, "debug_build_flag": false, "debug_dir_exists": false, "toggle_key_opened_console": false}
1290: debug  probe attempts: {"boot_holds_console": true, "console_node_present": true, "console_script_exists": true, "console_script_loads": true, "debug_build_flag": true, "debug_dir_exists": true, "toggle_key_opened_console": true}
1291: debug scan hits: ['res://debug/debug_console.gd.remap', 'res://debug/debug_console.gdc', 'res://debug/run_executor.gd.remap', 'res://debug/run_executor.gdc'] []
1292: EXPORT CHECK: PASS
1293: 
1294: PASS scripted_runs_accepted_and_live_control_refused
1295: ACCEPTED p4-smoke 
1296: ACCEPTED p4-negative 
1297: PASS control: debug client refuses to run against a live service
1298: RUN HARNESS: PASS
1299: 
1300: PASS control_wrong_assertion_rejected
1301: REJECTED control-wrong-assertion ['assertions_passed 0 != assertions_run 1', 'a result is marked failed']
1302: PASS control: debug client refuses to run against a live service
1303: RUN HARNESS: FAIL
1304: 
1305: PHASE 4 CHECK: PASS
1306: {
1307:   "client_commit": "f69213d1e02431d6d74686ba271a424558e9ced1",
1308:   "service_commit": "4e901d4427c5a8bcbcb2ecd37ce19064bd65b10e",
1309:   "runs": {
1310:     "p4-smoke": {
1311:       "client_exit": 0,
1312:       "accepted": true,
1313:       "problems": []
1314:     },
1315:     "p4-negative": {
1316:       "client_exit": 0,
1317:       "accepted": true,
1318:       "problems": []
1319:     }
1320:   },
1321:   "control_live_service_refused": true,
1322:   "verdict": "PASS"
1323: }
1324: 
1325: exec
1326: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$n=0; Get-Content -LiteralPath '"'D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/scenario.ts' | ForEach-Object { "'$n++; '"'{0}: {1}' -f "'$n,$_ }' in C:\Users\Disaster Recovery 4\restoration-world-r0
1327: exec
1328: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths='"'client/core/service_client.gd','client/core/http_json.gd','client/core/boot.gd','client/debug/debug_console.gd'; foreach ("'$p in $paths) { $p; $n=0; Get-Content -LiteralPath $p | ForEach-Object { $n++; '"'{0}: {1}' -f "'$n,$_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
1329: exec
1330: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths='"'D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts','D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/check.cmd'; foreach ("'$p in $paths) { $p; $n=0; Get-Content -LiteralPath $p | ForEach-Object { $n++; '"'{0}: {1}' -f "'$n,$_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
1331:  succeeded in 270ms:
1332: 1: /**
1333: 2:  * UNI-2774 slice 0: an original, deterministic, in-memory simulation.
1334: 3:  * This is NOT a persistence or professional-evidence service. A future trusted
1335: 4:  * server must rebuild from its own authenticated events, never accept a browser
1336: 5:  * snapshot/score as authority. No CARSI XP, credentials or entitlements are issued.
1337: 6:  */
1338: 7: export type Choice = 'seek-support' | 'rush-response'
1339: 8: export type Stage = 'briefing' | 'consequence' | 'reflected' | 'complete'
1340: 9: export type WorldCommand = Readonly<
1341: 10:   { id: string; expectedRevision: number } & (
1342: 11:     | { type: 'decide'; choice: Choice }
1343: 12:     | { type: 'reflect' }
1344: 13:     | { type: 'complete' }
1345: 14:   )
1346: 15: >
1347: 16: 
1348: 17: export interface WorldState {
1349: 18:   readonly schemaVersion: 1
1350: 19:   readonly scenarioVersion: 'capacity-pressure-v1'
1351: 20:   readonly source: 'simulation'
1352: 21:   readonly role: 'technician'
1353: 22:   readonly stage: Stage
1354: 23:   readonly revision: number
1355: 24:   readonly warehouse: Readonly<{ name: string; availableCapacity: number }>
1356: 25:   readonly consequence: Readonly<{
1357: 26:     kind: 'support-requested' | 'work-stopped'
1358: 27:     summary: string
1359: 28:   }> | null
1360: 29:   readonly progression: Readonly<{ reflections: 0 | 1; completedScenarios: 0 | 1 }>
1361: 30:   readonly professionalEvidence: 'not-assessed'
1362: 31:   readonly history: readonly WorldCommand[]
1363: 32: }
1364: 33: 
1365: 34: export type WorldResult =
1366: 35:   | { ok: true; state: WorldState; replayed: boolean }
1367: 36:   | { ok: false; code: 'invalid-command' | 'id-conflict' | 'stale-revision' | 'invalid-stage'; state: WorldState }
1368: 37: 
1369: 38: function freezeWorld(state: WorldState): WorldState {
1370: 39:   Object.freeze(state.warehouse)
1371: 40:   Object.freeze(state.progression)
1372: 41:   if (state.consequence) Object.freeze(state.consequence)
1373: 42:   state.history.forEach(Object.freeze)
1374: 43:   Object.freeze(state.history)
1375: 44:   return Object.freeze(state)
1376: 45: }
1377: 46: 
1378: 47: export function createWorld(): WorldState {
1379: 48:   return freezeWorld({
1380: 49:     schemaVersion: 1,
1381: 50:     scenarioVersion: 'capacity-pressure-v1',
1382: 51:     source: 'simulation',
1383: 52:     role: 'technician',
1384: 53:     stage: 'briefing',
1385: 54:     revision: 0,
1386: 55:     warehouse: { name: 'Fictional training warehouse', availableCapacity: 100 },
1387: 56:     consequence: null,
1388: 57:     progression: { reflections: 0, completedScenarios: 0 },
1389: 58:     professionalEvidence: 'not-assessed',
1390: 59:     history: [],
1391: 60:   })
1392: 61: }
1393: 62: 
1394: 63: function parseCommand(value: unknown): WorldCommand | null {
1395: 64:   if (!value || typeof value !== 'object' || Array.isArray(value)) return null
1396: 65:   const command = value as Record<string, unknown>
1397: 66:   if (typeof command.id !== 'string' || !/^[a-zA-Z0-9_-]{1,64}$/.test(command.id)) return null
1398: 67:   if (!Number.isSafeInteger(command.expectedRevision) || (command.expectedRevision as number) < 0) return null
1399: 68:   const keys = Object.keys(command).sort().join(',')
1400: 69:   const common = { id: command.id, expectedRevision: command.expectedRevision as number }
1401: 70:   if (command.type === 'decide' && keys === 'choice,expectedRevision,id,type' &&
1402: 71:       (command.choice === 'seek-support' || command.choice === 'rush-response')) {
1403: 72:     return { ...common, type: 'decide', choice: command.choice }
1404: 73:   }
1405: 74:   if (keys === 'expectedRevision,id,type' && (command.type === 'reflect' || command.type === 'complete')) {
1406: 75:     return { ...common, type: command.type }
1407: 76:   }
1408: 77:   return null
1409: 78: }
1410: 79: 
1411: 80: function sameCommand(a: WorldCommand, b: WorldCommand): boolean {
1412: 81:   return a.id === b.id && a.expectedRevision === b.expectedRevision && a.type === b.type &&
1413: 82:     (a.type !== 'decide' || (b.type === 'decide' && a.choice === b.choice))
1414: 83: }
1415: 84: 
1416: 85: /** State is produced in-process by this module, not deserialised from a client. */
1417: 86: export function reduceWorld(state: WorldState, input: unknown): WorldResult {
1418: 87:   const command = parseCommand(input)
1419: 88:   if (!command) return { ok: false, code: 'invalid-command', state }
1420: 89:   const previous = state.history.find(event => event.id === command.id)
1421: 90:   if (previous) {
1422: 91:     return sameCommand(previous, command)
1423: 92:       ? { ok: true, state, replayed: true }
1424: 93:       : { ok: false, code: 'id-conflict', state }
1425: 94:   }
1426: 95:   if (command.expectedRevision !== state.revision) return { ok: false, code: 'stale-revision', state }
1427: 96: 
1428: 97:   let next: WorldState
1429: 98:   if (command.type === 'decide' && state.stage === 'briefing') {
1430: 99:     const supported = command.choice === 'seek-support'
1431: 100:     next = {
1432: 101:       ...state,
1433: 102:       stage: 'consequence',
1434: 103:       warehouse: { ...state.warehouse, availableCapacity: supported ? 60 : 20 },
1435: 104:       consequence: supported
1436: 105:         ? { kind: 'support-requested', summary: 'The fictional response waits for qualified support. Capacity is reserved and the customer receives an honest delay.' }
1437: 106:         : { kind: 'work-stopped', summary: 'The fictional response is stopped because site risks and support were not confirmed. Rework consumes capacity; rushing did not complete the job.' },
1438: 107:     }
1439: 108:   } else if (command.type === 'reflect' && state.stage === 'consequence') {
1440: 109:     next = { ...state, stage: 'reflected', progression: { ...state.progression, reflections: 1 } }
1441: 110:   } else if (command.type === 'complete' && state.stage === 'reflected') {
1442: 111:     next = { ...state, stage: 'complete', progression: { ...state.progression, completedScenarios: 1 } }
1443: 112:   } else {
1444: 113:     return { ok: false, code: 'invalid-stage', state }
1445: 114:   }
1446: 115:   return {
1447: 116:     ok: true,
1448: 117:     replayed: false,
1449: 118:     state: freezeWorld({
1450: 119:       ...next,
1451: 120:       source: 'simulation',
1452: 121:       professionalEvidence: 'not-assessed',
1453: 122:       revision: state.revision + 1,
1454: 123:       history: [...state.history, command],
1455: 124:     }),
1456: 125:   }
1457: 126: }
1458: 127: 
1459: 128: /** Bounded local replay, useful to test renderer-independent behaviour. */
1460: 129: export function replayWorld(commands: readonly unknown[]): WorldResult {
1461: 130:   let state = createWorld()
1462: 131:   if (commands.length > 256) return { ok: false, code: 'invalid-command', state }
1463: 132:   for (const command of commands) {
1464: 133:     const result = reduceWorld(state, command)
1465: 134:     if (!result.ok) return result
1466: 135:     state = result.state
1467: 136:   }
1468: 137:   return { ok: true, state, replayed: false }
1469: 138: }
1470: 
1471:  succeeded in 278ms:
1472: client/core/service_client.gd
1473: 1: class_name RWServiceClient
1474: 2: extends Node
1475: 3: ## Talks to the world service. Sends commands; reads state. Never computes or stores a rule outcome.
1476: 4: ## The displayed state is always the last state the service returned.
1477: 5: 
1478: 6: signal state_changed(state: Dictionary)
1479: 7: 
1480: 8: var base_url := "http://127.0.0.1:8787"
1481: 9: var state: Dictionary = {}
1482: 10: 
1483: 11: 
1484: 12: func _init(url: String = "") -> void:
1485: 13: 	if url != "":
1486: 14: 		base_url = url
1487: 15: 
1488: 16: 
1489: 17: func refresh() -> Dictionary:
1490: 18: 	var r: Dictionary = await RWHttp.get_json(self, base_url + "/world")
1491: 19: 	if r.ok and typeof(r.body) == TYPE_DICTIONARY and RWTypes.is_world_state(r.body.get("state")):
1492: 20: 		_accept(r.body.state)
1493: 21: 	return r
1494: 22: 
1495: 23: 
1496: 24: ## Sends one command built with RWTypes. Returns the service response unchanged.
1497: 25: func send(command: Dictionary) -> Dictionary:
1498: 26: 	var r: Dictionary = await RWHttp.post_json(self, base_url + "/command", command)
1499: 27: 	if typeof(r.body) == TYPE_DICTIONARY and RWTypes.is_world_state(r.body.get("state")):
1500: 28: 		_accept(r.body.state)
1501: 29: 	return r
1502: 30: 
1503: 31: 
1504: 32: func health() -> Dictionary:
1505: 33: 	return await RWHttp.get_json(self, base_url + "/health")
1506: 34: 
1507: 35: 
1508: 36: func revision() -> int:
1509: 37: 	return int(state.get("revision", 0))
1510: 38: 
1511: 39: 
1512: 40: func _accept(next: Dictionary) -> void:
1513: 41: 	state = next
1514: 42: 	state_changed.emit(state)
1515: client/core/http_json.gd
1516: 1: class_name RWHttp
1517: 2: extends RefCounted
1518: 3: ## Minimal JSON-over-HTTP helper. Returns {"status": int, "body": Variant, "ok": bool}.
1519: 4: ## status 0 means the request could not be made or completed.
1520: 5: 
1521: 6: 
1522: 7: static func request(owner: Node, method: HTTPClient.Method, url: String, body: Variant = null) -> Dictionary:
1523: 8: 	var http := HTTPRequest.new()
1524: 9: 	http.timeout = 10.0
1525: 10: 	owner.add_child(http)
1526: 11: 	var headers := PackedStringArray(["content-type: application/json", "accept: application/json"])
1527: 12: 	var data := "" if body == null else JSON.stringify(body)
1528: 13: 	var err := http.request(url, headers, method, data)
1529: 14: 	if err != OK:
1530: 15: 		http.queue_free()
1531: 16: 		return {"status": 0, "body": null, "ok": false, "error": err}
1532: 17: 	var res: Array = await http.request_completed
1533: 18: 	http.queue_free()
1534: 19: 	if int(res[0]) != HTTPRequest.RESULT_SUCCESS:
1535: 20: 		return {"status": 0, "body": null, "ok": false, "error": int(res[0])}
1536: 21: 	var text := (res[3] as PackedByteArray).get_string_from_utf8()
1537: 22: 	var parsed: Variant = JSON.parse_string(text) if text != "" else null
1538: 23: 	return {"status": int(res[1]), "body": parsed, "ok": int(res[1]) >= 200 and int(res[1]) < 300}
1539: 24: 
1540: 25: 
1541: 26: static func get_json(owner: Node, url: String) -> Dictionary:
1542: 27: 	return await request(owner, HTTPClient.METHOD_GET, url)
1543: 28: 
1544: 29: 
1545: 30: static func post_json(owner: Node, url: String, body: Variant) -> Dictionary:
1546: 31: 	return await request(owner, HTTPClient.METHOD_POST, url, body)
1547: client/core/boot.gd
1548: 1: extends Node
1549: 2: ## Autoload "Boot".
1550: 3: ## - Attaches the DebugConsole ONLY in a debug build AND only if its script exists. Player exports exclude
1551: 4: ##   res://debug/ entirely (export_presets.cfg), so in a player build there is nothing to load.
1552: 5: ## - Routes harness entry points from user command-line args (after "--"):
1553: 6: ##     --rw-probe=<out.json>   exported-client smoke probe (observe only)
1554: 7: ##     --rw-bench=<out.json>   live performance benchmark
1555: 8: ##     --rw-run=<run.json> --rw-record=<out.json>   scripted run (debug builds only; lives in res://debug/)
1556: 9: 
1557: 10: const DEBUG_DIR := "res://debug/"
1558: 11: const DEBUG_CONSOLE_SCRIPT := DEBUG_DIR + "debug_console.gd"
1559: 12: const RUN_EXECUTOR_SCRIPT := DEBUG_DIR + "run_executor.gd"
1560: 13: 
1561: 14: var debug_console: Node = null
1562: 15: 
1563: 16: 
1564: 17: func _ready() -> void:
1565: 18: 	if OS.is_debug_build() and ResourceLoader.exists(DEBUG_CONSOLE_SCRIPT):
1566: 19: 		debug_console = (load(DEBUG_CONSOLE_SCRIPT) as GDScript).new()
1567: 20: 		debug_console.name = "DebugConsole"
1568: 21: 		get_tree().root.add_child.call_deferred(debug_console)
1569: 22: 
1570: 23: 	var probe_out := user_arg("--rw-probe=")
1571: 24: 	if probe_out != "":
1572: 25: 		var probe: Node = preload("res://harness/probe.gd").new()
1573: 26: 		add_child(probe)
1574: 27: 		probe.call_deferred("run", probe_out)
1575: 28: 		return
1576: 29: 
1577: 30: 	var bench_out := user_arg("--rw-bench=")
1578: 31: 	if bench_out != "":
1579: 32: 		var bench: Node = preload("res://harness/benchmark.gd").new()
1580: 33: 		add_child(bench)
1581: 34: 		bench.call_deferred("run", bench_out)
1582: 35: 		return
1583: 36: 
1584: 37: 	var run_file := user_arg("--rw-run=")
1585: 38: 	if run_file != "":
1586: 39: 		if not (OS.is_debug_build() and ResourceLoader.exists(RUN_EXECUTOR_SCRIPT)):
1587: 40: 			push_error("scripted runs need a debug harness build")
1588: 41: 			get_tree().quit(3)
1589: 42: 			return
1590: 43: 		var executor: Node = (load(RUN_EXECUTOR_SCRIPT) as GDScript).new()
1591: 44: 		add_child(executor)
1592: 45: 		executor.call_deferred("run", run_file, user_arg("--rw-record="))
1593: 46: 
1594: 47: 
1595: 48: static func user_arg(prefix: String) -> String:
1596: 49: 	for a in OS.get_cmdline_user_args():
1597: 50: 		if a.begins_with(prefix):
1598: 51: 			return a.substr(prefix.length())
1599: 52: 	return ""
1600: client/debug/debug_console.gd
1601: 1: extends CanvasLayer
1602: 2: ## DebugConsole: privileged playtest controls (state, goto, fixture, reset). DEBUG HARNESS BUILDS ONLY.
1603: 3: ## This file lives under res://debug/, which the player export excludes. Every control targets the
1604: 4: ## isolated test service and refuses unless that service reports mode "test". The service enforces the
1605: 5: ## same rule on its side, and its privileged controls only replay ordinary commands.
1606: 6: 
1607: 7: const MARKER := "RW_DEBUG_CONSOLE_PRESENT"
1608: 8: const TOGGLE_KEY := KEY_F12
1609: 9: const DEFAULT_TEST_SERVICE := "http://127.0.0.1:8788"
1610: 10: 
1611: 11: var test_service_url := DEFAULT_TEST_SERVICE
1612: 12: var _open := false
1613: 13: var _label: Label
1614: 14: 
1615: 15: 
1616: 16: func _ready() -> void:
1617: 17: 	layer = 100
1618: 18: 	var url: String = load("res://core/boot.gd").user_arg("--rw-test-service=")
1619: 19: 	if url != "":
1620: 20: 		test_service_url = url
1621: 21: 	_label = Label.new()
1622: 22: 	_label.text = "DEBUG CONSOLE (test service only)"
1623: 23: 	_label.visible = false
1624: 24: 	add_child(_label)
1625: 25: 
1626: 26: 
1627: 27: func _unhandled_input(event: InputEvent) -> void:
1628: 28: 	var key := event as InputEventKey
1629: 29: 	if key and key.pressed and not key.echo and key.keycode == TOGGLE_KEY:
1630: 30: 		_open = not _open
1631: 31: 		_label.visible = _open
1632: 32: 
1633: 33: 
1634: 34: func is_open() -> bool:
1635: 35: 	return _open
1636: 36: 
1637: 37: 
1638: 38: ## True only if the configured service says it is the isolated test service.
1639: 39: func is_test_service() -> bool:
1640: 40: 	var r: Dictionary = await RWHttp.get_json(self, test_service_url + "/health")
1641: 41: 	return r.ok and typeof(r.body) == TYPE_DICTIONARY and r.body.get("mode") == RWTypes.SERVICEMODE_TEST
1642: 42: 
1643: 43: 
1644: 44: func reset() -> Dictionary:
1645: 45: 	return await _privileged("/test/reset", {})
1646: 46: 
1647: 47: 
1648: 48: func goto_stage(stage: String) -> Dictionary:
1649: 49: 	return await _privileged("/test/goto", {"stage": stage})
1650: 50: 
1651: 51: 
1652: 52: func load_fixture(commands: Array) -> Dictionary:
1653: 53: 	return await _privileged("/test/fixture", {"commands": commands})
1654: 54: 
1655: 55: 
1656: 56: func world_state() -> Dictionary:
1657: 57: 	var r: Dictionary = await RWHttp.get_json(self, test_service_url + "/world")
1658: 58: 	return r.body.get("state", {}) if r.ok and typeof(r.body) == TYPE_DICTIONARY else {}
1659: 59: 
1660: 60: 
1661: 61: func _privileged(path: String, body: Dictionary) -> Dictionary:
1662: 62: 	if not await is_test_service():
1663: 63: 		return {"status": 0, "ok": false, "body": {"code": "not-test-service"}}
1664: 64: 	return await RWHttp.post_json(self, test_service_url + path, body)
1665: 
1666:  succeeded in 274ms:
1667: D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts
1668: 1: // @vitest-environment node
1669: 2: import { afterEach, describe, expect, it } from 'vitest'
1670: 3: import { createWorld, reduceWorld, type WorldResult, type WorldState } from '../scenario'
1671: 4: import { startWorldServer, type RunningWorldServer } from './http-server'
1672: 5: import { PrivilegedControlRefused, WorldService } from './world-service'
1673: 6: 
1674: 7: const decide = (id: string, expectedRevision: number, choice = 'seek-support') => ({ id, expectedRevision, type: 'decide', choice })
1675: 8: const reflect = (id: string, expectedRevision: number) => ({ id, expectedRevision, type: 'reflect' })
1676: 9: const complete = (id: string, expectedRevision: number) => ({ id, expectedRevision, type: 'complete' })
1677: 10: 
1678: 11: /** Command sequences covering accept, idempotent replay, id conflict, stale revision, wrong stage and bad input. */
1679: 12: const SEQUENCES: Record<string, unknown[]> = {
1680: 13:   happyPathSupport: [decide('a', 0), reflect('b', 1), complete('c', 2)],
1681: 14:   happyPathRush: [decide('a', 0, 'rush-response'), reflect('b', 1), complete('c', 2)],
1682: 15:   staleRevision: [decide('a', 0), reflect('b', 0), reflect('b2', 1)],
1683: 16:   staleAfterProgress: [decide('a', 0), reflect('b', 1), complete('c', 1), complete('c2', 2)],
1684: 17:   futureRevision: [decide('a', 5), decide('a2', 0)],
1685: 18:   idempotentReplay: [decide('a', 0), decide('a', 0), reflect('b', 1)],
1686: 19:   idConflict: [decide('a', 0), decide('a', 0, 'rush-response'), reflect('a', 1)],
1687: 20:   wrongStage: [reflect('a', 0), complete('b', 0), decide('c', 0)],
1688: 21:   decideTwice: [decide('a', 0), decide('b', 1)],
1689: 22:   clientSuppliedEffect: [{ ...decide('a', 0), availableCapacity: 100 }, decide('a2', 0)],
1690: 23:   clientSuppliedState: [{ id: 'x', expectedRevision: 0, type: 'decide', choice: 'seek-support', state: { stage: 'complete' } }],
1691: 24:   badInputs: [null, 7, 'decide', [], { id: '', expectedRevision: 0, type: 'reflect' }, { id: 'ok', expectedRevision: -1, type: 'reflect' }, { id: 'ok', expectedRevision: 0, type: 'teleport' }],
1692: 25: }
1693: 26: 
1694: 27: function directRun(commands: unknown[]): WorldResult[] {
1695: 28:   let state: WorldState = createWorld()
1696: 29:   return commands.map(command => {
1697: 30:     const result = reduceWorld(state, command)
1698: 31:     if (result.ok) state = result.state
1699: 32:     return result
1700: 33:   })
1701: 34: }
1702: 35: 
1703: 36: describe('WorldService command-sequence parity with reduceWorld', () => {
1704: 37:   for (const [name, commands] of Object.entries(SEQUENCES)) {
1705: 38:     it(`${name}: every result matches the reducer, and rebuild equals live state`, () => {
1706: 39:       const expected = directRun(commands)
1707: 40:       const service = new WorldService('live')
1708: 41:       commands.forEach((command, index) => {
1709: 42:         const actual = service.handle(command)
1710: 43:         expect(actual).toEqual(expected[index])
1711: 44:         const rebuilt = service.rebuild()
1712: 45:         expect(rebuilt.ok).toBe(true)
1713: 46:         expect(rebuilt.state).toEqual(service.current)
1714: 47:       })
1715: 48:     })
1716: 49:   }
1717: 50: 
1718: 51:   it('the event log holds only accepted, non-replayed commands', () => {
1719: 52:     const service = new WorldService('live')
1720: 53:     for (const command of SEQUENCES.idempotentReplay) service.handle(command)
1721: 54:     expect(service.events).toEqual([decide('a', 0), reflect('b', 1)])
1722: 55:   })
1723: 56: 
1724: 57:   it('a client-supplied effect value is rejected and changes nothing (NEG-2a shape)', () => {
1725: 58:     const service = new WorldService('live')
1726: 59:     const before = service.current
1727: 60:     const result = service.handle({ ...decide('a', 0), availableCapacity: 100 })
1728: 61:     expect(result).toMatchObject({ ok: false, code: 'invalid-command' })
1729: 62:     expect(service.current).toBe(before)
1730: 63:   })
1731: 64: })
1732: 65: 
1733: 66: describe('privileged controls', () => {
1734: 67:   it('live service refuses every privileged control', () => {
1735: 68:     const service = new WorldService('live')
1736: 69:     expect(() => service.testReset()).toThrow(PrivilegedControlRefused)
1737: 70:     expect(() => service.testLoadFixture([])).toThrow(PrivilegedControlRefused)
1738: 71:     expect(() => service.testGoto('complete')).toThrow(PrivilegedControlRefused)
1739: 72:   })
1740: 73: 
1741: 74:   it('goto reaches each stage only through ordinary commands', () => {
1742: 75:     const service = new WorldService('test')
1743: 76:     for (const stage of ['briefing', 'consequence', 'reflected', 'complete'] as const) {
1744: 77:       const result = service.testGoto(stage)
1745: 78:       expect(result.ok).toBe(true)
1746: 79:       expect(service.current.stage).toBe(stage)
1747: 80:       expect(service.rebuild().state).toEqual(service.current)
1748: 81:       expect(service.current.professionalEvidence).toBe('not-assessed')
1749: 82:     }
1750: 83:   })
1751: 84: 
1752: 85:   it('a fixture containing an invalid or stale command is refused whole and leaves state unchanged', () => {
1753: 86:     const service = new WorldService('test')
1754: 87:     service.testGoto('consequence')
1755: 88:     const before = service.current
1756: 89:     expect(service.testLoadFixture([decide('a', 0), reflect('b', 0)])).toMatchObject({ ok: false, code: 'stale-revision' })
1757: 90:     expect(service.testLoadFixture([decide('a', 0), { id: 'b', expectedRevision: 1, type: 'reflect', stage: 'complete' }]))
1758: 91:       .toMatchObject({ ok: false, code: 'invalid-command' })
1759: 92:     expect(service.current).toBe(before)
1760: 93:   })
1761: 94: 
1762: 95:   it('normal commands in the test service still pass revision and stage checks', () => {
1763: 96:     const service = new WorldService('test')
1764: 97:     service.testGoto('reflected')
1765: 98:     expect(service.handle(complete('late', 0))).toMatchObject({ ok: false, code: 'stale-revision' })
1766: 99:     expect(service.handle(reflect('again', 2))).toMatchObject({ ok: false, code: 'invalid-stage' })
1767: 100:     expect(service.handle(complete('done', 2))).toMatchObject({ ok: true })
1768: 101:   })
1769: 102: 
1770: 103:   it('unknown goto targets are refused', () => {
1771: 104:     const service = new WorldService('test')
1772: 105:     expect(service.testGoto('nowhere')).toMatchObject({ ok: false, code: 'invalid-command' })
1773: 106:     expect(service.testGoto('__proto__')).toMatchObject({ ok: false, code: 'invalid-command' })
1774: 107:   })
1775: 108: })
1776: 109: 
1777: 110: describe('HTTP transport', () => {
1778: 111:   let running: RunningWorldServer | undefined
1779: 112:   afterEach(async () => {
1780: 113:     await running?.close()
1781: 114:     running = undefined
1782: 115:   })
1783: 116: 
1784: 117:   const post = (path: string, body: unknown) =>
1785: 118:     fetch(`${running!.url}${path}`, { method: 'POST', headers: { 'content-type': 'application/json' }, body: typeof body === 'string' ? body : JSON.stringify(body) })
1786: 119: 
1787: 120:   it('refuses to bind anywhere but loopback', async () => {
1788: 121:     await expect(startWorldServer({ mode: 'test', host: '0.0.0.0' })).rejects.toThrow(/loopback/)
1789: 122:     await expect(startWorldServer({ mode: 'live', host: '0.0.0.0' })).rejects.toThrow(/loopback/)
1790: 123:   })
1791: 124: 
1792: 125:   it('command-sequence parity over HTTP for every sequence', async () => {
1793: 126:     for (const commands of Object.values(SEQUENCES)) {
1794: 127:       running = await startWorldServer({ mode: 'live' })
1795: 128:       const expected = directRun(commands)
1796: 129:       for (let i = 0; i < commands.length; i++) {
1797: 130:         const response = await post('/command', commands[i])
1798: 131:         const body = await response.json()
1799: 132:         expect(body).toEqual(JSON.parse(JSON.stringify(expected[i])))
1800: 133:         expect(response.status).toBe(expected[i].ok ? 200 : expected[i].ok === false && (expected[i] as { code: string }).code === 'invalid-command' ? 400 : 409)
1801: 134:       }
1802: 135:       const world = await (await fetch(`${running.url}/world`)).json()
1803: 136:       expect(world.state).toEqual(JSON.parse(JSON.stringify(running.service.current)))
1804: 137:       await running.close()
1805: 138:       running = undefined
1806: 139:     }
1807: 140:   })
1808: 141: 
1809: 142:   it('live mode does not mount /test routes', async () => {
1810: 143:     running = await startWorldServer({ mode: 'live' })
1811: 144:     for (const path of ['/test/reset', '/test/fixture', '/test/goto']) {
1812: 145:       const response = await post(path, { stage: 'complete', commands: [] })
1813: 146:       expect(response.status).toBe(404)
1814: 147:     }
1815: 148:     expect(running.service.current.stage).toBe('briefing')
1816: 149:     const health = await (await fetch(`${running.url}/health`)).json()
1817: 150:     expect(health.mode).toBe('live')
1818: 151:   })
1819: 152: 
1820: 153:   it('test mode exposes privileged controls that still go through the reducer', async () => {
1821: 154:     running = await startWorldServer({ mode: 'test' })
1822: 155:     expect((await post('/test/goto', { stage: 'reflected' })).status).toBe(200)
1823: 156:     expect(running.service.current.stage).toBe('reflected')
1824: 157:     const stale = await post('/test/fixture', { commands: [decide('a', 0), reflect('b', 0)] })
1825: 158:     expect(stale.status).toBe(409)
1826: 159:     expect(running.service.current.stage).toBe('reflected')
1827: 160:     expect((await post('/test/reset', {})).status).toBe(200)
1828: 161:     expect(running.service.current.stage).toBe('briefing')
1829: 162:     expect((await fetch(`${running.url}/test/reset`)).status).toBe(405)
1830: 163:   })
1831: 164: 
1832: 165:   it('rejects malformed and oversized bodies without changing state', async () => {
1833: 166:     running = await startWorldServer({ mode: 'live' })
1834: 167:     expect((await post('/command', '{not json')).status).toBe(400)
1835: 168:     expect((await post('/command', JSON.stringify({ pad: 'x'.repeat(20_000) }))).status).toBe(413)
1836: 169:     expect(running.service.current.revision).toBe(0)
1837: 170:   })
1838: 171: })
1839: D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/check.cmd
1840: 1: @echo off
1841: 2: rem UNI-2951 service checks: vitest for restoration-world, then a strict type check of the new files only.
1842: 3: cd /d %~dp0\..\..\..\..
1843: 4: call node_modules\.bin\vitest.cmd run src/lib/restoration-world
1844: 5: if errorlevel 1 exit /b 1
1845: 6: call node_modules\.bin\tsc.cmd --noEmit --strict --target ES2022 --module esnext --moduleResolution bundler --types node --skipLibCheck --resolveJsonModule src/lib/restoration-world/scenario.ts src/lib/restoration-world/service/world-service.ts src/lib/restoration-world/service/http-server.ts src/lib/restoration-world/service/serve.ts src/lib/restoration-world/schema/gen-gdscript.ts
1846: 7: if errorlevel 1 exit /b 1
1847: 8: echo CHECKS PASSED
1848: 
1849: codex
1850: Revision checks and direct/HTTP parity tests are present. The permission requirement appears unmet: normal commands have no actor or role permission check, and the negative test covers stage validity instead. I�?Tm checking the completion, export, schema, and benchmark evidence next.
1851: exec
1852: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths='"'client/harness/runs/p4-negative.json','receipts/phase4/p4-negative.record.json','receipts/phase4/control-live-service.record.json','receipts/phase4/control/run-harness.json'; foreach ("'$p in $paths) { $p; $n=0; Get-Content -LiteralPath $p | ForEach-Object { $n++; '"'{0}: {1}' -f "'$n,$_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
1853: exec
1854: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths='"'tools/run_harness.py','tools/install_templates.ps1','tools/parse_check.ps1'; foreach ("'$p in $paths) { $p; $n=0; Get-Content -LiteralPath $p | ForEach-Object { $n++; '"'{0}: {1}' -f "'$n,$_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
1855: exec
1856: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths='"'D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts','D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/http-server.ts'; foreach ("'$p in $paths) { $p; $n=0; Get-Content -LiteralPath $p | ForEach-Object { $n++; '"'{0}: {1}' -f "'$n,$_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
1857:  succeeded in 248ms:
1858: tools/run_harness.py
1859: 1: """Run scripted harness runs end to end and check each completion record.
1860: 2: 
1861: 3: For each run file: start the ISOLATED TEST service (loopback), run the debug client headless with the
1862: 4: run file, then accept or reject the completion record with check_completion.py.
1863: 5: Also runs one control: the same client pointed at a LIVE service must refuse to run (privileged controls
1864: 6: target the isolated test service only).
1865: 7: 
1866: 8: Usage: python tools/run_harness.py [--service-dir D:\\ug-wt-rw-service] [--out receipts/phase4] run1.json ...
1867: 9: """
1868: 10: import argparse
1869: 11: import json
1870: 12: import os
1871: 13: import shutil
1872: 14: import subprocess
1873: 15: import sys
1874: 16: import time
1875: 17: import urllib.request
1876: 18: 
1877: 19: ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
1878: 20: CLIENT = os.path.join(ROOT, "client")
1879: 21: GODOT = shutil.which("godot_console") or "godot_console"
1880: 22: sys.path.insert(0, os.path.join(ROOT, "tools"))
1881: 23: import check_completion  # noqa: E402
1882: 24: 
1883: 25: 
1884: 26: def start_service(service_dir, mode, port):
1885: 27:     web = os.path.join(service_dir, "apps", "web")
1886: 28:     tsx = os.path.join(web, "node_modules", ".bin", "tsx.cmd")
1887: 29:     proc = subprocess.Popen([tsx, "src/lib/restoration-world/service/serve.ts", "--mode", mode, "--port", str(port)],
1888: 30:                             cwd=web, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True, shell=False)
1889: 31:     url = f"http://127.0.0.1:{port}"
1890: 32:     for _ in range(100):
1891: 33:         try:
1892: 34:             with urllib.request.urlopen(url + "/health", timeout=1) as r:
1893: 35:                 health = json.load(r)
1894: 36:                 if health.get("mode") == mode:
1895: 37:                     return proc, url
1896: 38:         except OSError:
1897: 39:             time.sleep(0.3)
1898: 40:     proc.kill()
1899: 41:     raise SystemExit(f"{mode} service did not start")
1900: 42: 
1901: 43: 
1902: 44: def stop(proc):
1903: 45:     subprocess.run(["taskkill", "/PID", str(proc.pid), "/T", "/F"], capture_output=True)
1904: 46: 
1905: 47: 
1906: 48: def run_client(run_file, record, service_url):
1907: 49:     args = [GODOT, "--headless", "--path", CLIENT, "--", f"--rw-run={run_file}", f"--rw-record={record}",
1908: 50:             f"--rw-test-service={service_url}"]
1909: 51:     return subprocess.run(args, capture_output=True, text=True, timeout=180)
1910: 52: 
1911: 53: 
1912: 54: def git_head(path):
1913: 55:     r = subprocess.run(["git", "-C", path, "rev-parse", "HEAD"], capture_output=True, text=True)
1914: 56:     return r.stdout.strip()
1915: 57: 
1916: 58: 
1917: 59: def main():
1918: 60:     ap = argparse.ArgumentParser()
1919: 61:     ap.add_argument("--service-dir", default=r"D:\ug-wt-rw-service")
1920: 62:     ap.add_argument("--out", default=os.path.join(ROOT, "receipts", "phase4"))
1921: 63:     ap.add_argument("runs", nargs="+")
1922: 64:     a = ap.parse_args()
1923: 65:     a.out = os.path.abspath(a.out)  # Godot resolves relative paths differently; always pass absolute ones.
1924: 66:     os.makedirs(a.out, exist_ok=True)
1925: 67:     summary = {"client_commit": git_head(ROOT), "service_commit": git_head(a.service_dir), "runs": {}}
1926: 68:     ok_all = True
1927: 69: 
1928: 70:     proc, url = start_service(a.service_dir, "test", 8788)
1929: 71:     try:
1930: 72:         for run_file in a.runs:
1931: 73:             run_file = os.path.abspath(run_file)
1932: 74:             name = os.path.splitext(os.path.basename(run_file))[0]
1933: 75:             record = os.path.join(a.out, f"{name}.record.json")
1934: 76:             if os.path.exists(record):
1935: 77:                 os.remove(record)
1936: 78:             # Fresh service state per run comes from the run's own setup (goto), via ordinary commands.
1937: 79:             r = run_client(run_file, record, url)
1938: 80:             problems = check_completion.check(run_file, record) if os.path.exists(record) else ["no record written"]
1939: 81:             accepted = not problems
1940: 82:             ok_all &= accepted
1941: 83:             summary["runs"][name] = {"client_exit": r.returncode, "accepted": accepted, "problems": problems}
1942: 84:             print(("ACCEPTED " if accepted else "REJECTED ") + name, problems or "")
1943: 85:     finally:
1944: 86:         stop(proc)
1945: 87: 
1946: 88:     # Control: a live service must be refused by the debug client (exit 2, error recorded).
1947: 89:     proc, url = start_service(a.service_dir, "live", 8789)
1948: 90:     try:
1949: 91:         record = os.path.join(a.out, "control-live-service.record.json")
1950: 92:         r = run_client(os.path.abspath(a.runs[0]), record, url)
1951: 93:         rec = json.load(open(record, encoding="utf-8")) if os.path.exists(record) else {}
1952: 94:         refused = r.returncode == 2 and "not the isolated test service" in str(rec.get("error", ""))
1953: 95:         ok_all &= refused
1954: 96:         summary["control_live_service_refused"] = refused
1955: 97:         print(("PASS " if refused else "FAIL ") + "control: debug client refuses to run against a live service")
1956: 98:     finally:
1957: 99:         stop(proc)
1958: 100: 
1959: 101:     summary["verdict"] = "PASS" if ok_all else "FAIL"
1960: 102:     with open(os.path.join(a.out, "run-harness.json"), "w", encoding="utf-8") as f:
1961: 103:         json.dump(summary, f, indent=2)
1962: 104:     print("RUN HARNESS:", summary["verdict"])
1963: 105:     return 0 if ok_all else 1
1964: 106: 
1965: 107: 
1966: 108: if __name__ == "__main__":
1967: 109:     sys.exit(main())
1968: tools/install_templates.ps1
1969: 1: # Verify and install the official Godot 4.7.2 export templates (free, from godotengine/godot GitHub releases).
1970: 2: # Refuses to install unless the SHA-512 matches the value published in that release's SHA512-SUMS.txt.
1971: 3: $ErrorActionPreference = 'Stop'
1972: 4: $dir = 'C:\Users\Disaster Recovery 4\Tools\godot-templates-4.7.2'
1973: 5: $tpz = Join-Path $dir 'Godot_v4.7.2-stable_export_templates.tpz'
1974: 6: $sums = Get-Content (Join-Path $dir 'SHA512-SUMS.txt')
1975: 7: $line = $sums | Where-Object { $_ -match '\sGodot_v4\.7\.2-stable_export_templates\.tpz$' }
1976: 8: if (-not $line) { throw 'published checksum line not found' }
1977: 9: $expected = ($line -split '\s+')[0].ToLower()
1978: 10: $actual = (Get-FileHash -Algorithm SHA512 $tpz).Hash.ToLower()
1979: 11: "expected $expected"
1980: 12: "actual   $actual"
1981: 13: if ($expected -ne $actual) { throw 'SHA-512 MISMATCH: not installing' }
1982: 14: $dest = Join-Path $env:APPDATA 'Godot\export_templates\4.7.2.stable'
1983: 15: New-Item -ItemType Directory -Force $dest | Out-Null
1984: 16: $tmp = Join-Path $dir 'unpacked'
1985: 17: if (Test-Path $tmp) { Remove-Item -Recurse -Force $tmp }
1986: 18: Add-Type -AssemblyName System.IO.Compression.FileSystem
1987: 19: [System.IO.Compression.ZipFile]::ExtractToDirectory($tpz, $tmp)
1988: 20: Copy-Item -Path (Join-Path $tmp 'templates\*') -Destination $dest -Recurse -Force
1989: 21: Remove-Item -Recurse -Force $tmp
1990: 22: "installed to $dest"
1991: 23: Get-ChildItem $dest -Filter 'windows*' | Select-Object Name, Length | Format-Table -AutoSize | Out-String
1992: 24: 'TEMPLATES OK'
1993: tools/parse_check.ps1
1994: 1: # Parse-check every GDScript file in the client (excluding third-party addons). Exit 1 on any error.
1995: 2: $root = Split-Path -Parent $PSScriptRoot
1996: 3: $client = Join-Path $root 'client'
1997: 4: $fail = 0
1998: 5: Get-ChildItem -Path $client -Recurse -Filter *.gd | Where-Object { $_.FullName -notmatch '\\addons\\|\\\.godot\\' } | ForEach-Object {
1999: 6:   $res = 'res://' + ($_.FullName.Substring($client.Length + 1) -replace '\\', '/')
2000: 7:   $out = & godot_console --headless --path $client --check-only --script $res 2>&1 | Out-String
2001: 8:   if ($LASTEXITCODE -ne 0 -or $out -match 'SCRIPT ERROR|Parse Error|ERROR:') {
2002: 9:     $fail++
2003: 10:     Write-Output "FAIL $res"
2004: 11:     Write-Output ($out -split "`n" | Select-String 'ERROR|Error' | Select-Object -First 5 | Out-String)
2005: 12:   } else {
2006: 13:     Write-Output "ok   $res"
2007: 14:   }
2008: 15: }
2009: 16: if ($fail -gt 0) { Write-Output "PARSE CHECK: $fail FAILED"; exit 1 } else { Write-Output 'PARSE CHECK: ALL OK'; exit 0 }
2010: 
2011:  succeeded in 256ms:
2012: client/harness/runs/p4-negative.json
2013: 1: {
2014: 2:   "run_id": "p4-negative",
2015: 3:   "purpose": "Phase 4 negative tests: normal commands sent from the client are still checked by the service.",
2016: 4:   "setup": {"goto": "briefing"},
2017: 5:   "actions": [
2018: 6:     {"raw": {"id": "neg-effect", "expectedRevision": 0, "type": "decide", "choice": "seek-support", "availableCapacity": 100}},
2019: 7:     {"raw": {"id": "neg-stage", "expectedRevision": 0, "type": "complete"}},
2020: 8:     {"raw": {"id": "neg-state", "expectedRevision": 0, "type": "decide", "choice": "seek-support", "state": {"stage": "complete"}}},
2021: 9:     {"type": "decide", "choice": "rush-response"},
2022: 10:     {"raw": {"id": "neg-stale", "expectedRevision": 0, "type": "reflect"}},
2023: 11:     {"raw": {"id": "p4-negative-4", "expectedRevision": 0, "type": "decide", "choice": "seek-support"}}
2024: 12:   ],
2025: 13:   "assertions": [
2026: 14:     {"after_action": 1, "response": "status", "equals": 400},
2027: 15:     {"after_action": 1, "response": "code", "equals": "invalid-command"},
2028: 16:     {"after_action": 1, "path": "revision", "equals": 0},
2029: 17:     {"after_action": 2, "response": "code", "equals": "invalid-stage"},
2030: 18:     {"after_action": 3, "response": "code", "equals": "invalid-command"},
2031: 19:     {"after_action": 3, "path": "stage", "equals": "briefing"},
2032: 20:     {"after_action": 4, "path": "warehouse.availableCapacity", "equals": 20},
2033: 21:     {"after_action": 4, "path": "consequence.kind", "equals": "work-stopped"},
2034: 22:     {"after_action": 5, "response": "status", "equals": 409},
2035: 23:     {"after_action": 5, "response": "code", "equals": "stale-revision"},
2036: 24:     {"after_action": 6, "response": "code", "equals": "id-conflict"},
2037: 25:     {"after_action": 6, "path": "revision", "equals": 1}
2038: 26:   ],
2039: 27:   "checkpoints": [
2040: 28:     {"name": "start", "after_action": 0},
2041: 29:     {"name": "end", "after_action": 6}
2042: 30:   ]
2043: 31: }
2044: receipts/phase4/p4-negative.record.json
2045: 1: {
2046: 2:   "actions_run": 6,
2047: 3:   "assertions_passed": 12,
2048: 4:   "assertions_run": 12,
2049: 5:   "checkpoints_hit": [
2050: 6:     "start",
2051: 7:     "end"
2052: 8:   ],
2053: 9:   "debug_build": true,
2054: 10:   "final_state": {
2055: 11:     "consequence": {
2056: 12:       "kind": "work-stopped",
2057: 13:       "summary": "The fictional response is stopped because site risks and support were not confirmed. Rework consumes capacity; rushing did not complete the job."
2058: 14:     },
2059: 15:     "history": [
2060: 16:       {
2061: 17:         "choice": "rush-response",
2062: 18:         "expectedRevision": 0.0,
2063: 19:         "id": "p4-negative-4",
2064: 20:         "type": "decide"
2065: 21:       }
2066: 22:     ],
2067: 23:     "professionalEvidence": "not-assessed",
2068: 24:     "progression": {
2069: 25:       "completedScenarios": 0.0,
2070: 26:       "reflections": 0.0
2071: 27:     },
2072: 28:     "revision": 1.0,
2073: 29:     "role": "technician",
2074: 30:     "scenarioVersion": "capacity-pressure-v1",
2075: 31:     "schemaVersion": 1.0,
2076: 32:     "source": "simulation",
2077: 33:     "stage": "consequence",
2078: 34:     "warehouse": {
2079: 35:       "availableCapacity": 20.0,
2080: 36:       "name": "Fictional training warehouse"
2081: 37:     }
2082: 38:   },
2083: 39:   "godot_version": "4.7.2-stable (official)",
2084: 40:   "responses": [
2085: 41:     {
2086: 42:       "code": "invalid-command",
2087: 43:       "status": 400
2088: 44:     },
2089: 45:     {
2090: 46:       "code": "invalid-stage",
2091: 47:       "status": 409
2092: 48:     },
2093: 49:     {
2094: 50:       "code": "invalid-command",
2095: 51:       "status": 400
2096: 52:     },
2097: 53:     {
2098: 54:       "code": "",
2099: 55:       "status": 200
2100: 56:     },
2101: 57:     {
2102: 58:       "code": "stale-revision",
2103: 59:       "status": 409
2104: 60:     },
2105: 61:     {
2106: 62:       "code": "id-conflict",
2107: 63:       "status": 409
2108: 64:     }
2109: 65:   ],
2110: 66:   "results": [
2111: 67:     {
2112: 68:       "actual": 400,
2113: 69:       "assertion": {
2114: 70:         "after_action": 1.0,
2115: 71:         "equals": 400.0,
2116: 72:         "response": "status"
2117: 73:       },
2118: 74:       "passed": true
2119: 75:     },
2120: 76:     {
2121: 77:       "actual": "invalid-command",
2122: 78:       "assertion": {
2123: 79:         "after_action": 1.0,
2124: 80:         "equals": "invalid-command",
2125: 81:         "response": "code"
2126: 82:       },
2127: 83:       "passed": true
2128: 84:     },
2129: 85:     {
2130: 86:       "actual": 0.0,
2131: 87:       "assertion": {
2132: 88:         "after_action": 1.0,
2133: 89:         "equals": 0.0,
2134: 90:         "path": "revision"
2135: 91:       },
2136: 92:       "passed": true
2137: 93:     },
2138: 94:     {
2139: 95:       "actual": "invalid-stage",
2140: 96:       "assertion": {
2141: 97:         "after_action": 2.0,
2142: 98:         "equals": "invalid-stage",
2143: 99:         "response": "code"
2144: 100:       },
2145: 101:       "passed": true
2146: 102:     },
2147: 103:     {
2148: 104:       "actual": "invalid-command",
2149: 105:       "assertion": {
2150: 106:         "after_action": 3.0,
2151: 107:         "equals": "invalid-command",
2152: 108:         "response": "code"
2153: 109:       },
2154: 110:       "passed": true
2155: 111:     },
2156: 112:     {
2157: 113:       "actual": "briefing",
2158: 114:       "assertion": {
2159: 115:         "after_action": 3.0,
2160: 116:         "equals": "briefing",
2161: 117:         "path": "stage"
2162: 118:       },
2163: 119:       "passed": true
2164: 120:     },
2165: 121:     {
2166: 122:       "actual": 20.0,
2167: 123:       "assertion": {
2168: 124:         "after_action": 4.0,
2169: 125:         "equals": 20.0,
2170: 126:         "path": "warehouse.availableCapacity"
2171: 127:       },
2172: 128:       "passed": true
2173: 129:     },
2174: 130:     {
2175: 131:       "actual": "work-stopped",
2176: 132:       "assertion": {
2177: 133:         "after_action": 4.0,
2178: 134:         "equals": "work-stopped",
2179: 135:         "path": "consequence.kind"
2180: 136:       },
2181: 137:       "passed": true
2182: 138:     },
2183: 139:     {
2184: 140:       "actual": 409,
2185: 141:       "assertion": {
2186: 142:         "after_action": 5.0,
2187: 143:         "equals": 409.0,
2188: 144:         "response": "status"
2189: 145:       },
2190: 146:       "passed": true
2191: 147:     },
2192: 148:     {
2193: 149:       "actual": "stale-revision",
2194: 150:       "assertion": {
2195: 151:         "after_action": 5.0,
2196: 152:         "equals": "stale-revision",
2197: 153:         "response": "code"
2198: 154:       },
2199: 155:       "passed": true
2200: 156:     },
2201: 157:     {
2202: 158:       "actual": "id-conflict",
2203: 159:       "assertion": {
2204: 160:         "after_action": 6.0,
2205: 161:         "equals": "id-conflict",
2206: 162:         "response": "code"
2207: 163:       },
2208: 164:       "passed": true
2209: 165:     },
2210: 166:     {
2211: 167:       "actual": 1.0,
2212: 168:       "assertion": {
2213: 169:         "after_action": 6.0,
2214: 170:         "equals": 1.0,
2215: 171:         "path": "revision"
2216: 172:       },
2217: 173:       "passed": true
2218: 174:     }
2219: 175:   ],
2220: 176:   "run_file_sha256": "8c1e3794e5762d76e736dc99a9ebb0197f15ac2dd1fcaf9b7b06a373b07f7025",
2221: 177:   "run_id": "p4-negative"
2222: 178: }
2223: receipts/phase4/control-live-service.record.json
2224: 1: {
2225: 2:   "actions_run": 0,
2226: 3:   "assertions_passed": 0,
2227: 4:   "assertions_run": 0,
2228: 5:   "checkpoints_hit": [],
2229: 6:   "error": "service is not the isolated test service"
2230: 7: }
2231: receipts/phase4/control/run-harness.json
2232: 1: {
2233: 2:   "client_commit": "f69213d1e02431d6d74686ba271a424558e9ced1",
2234: 3:   "service_commit": "4e901d4427c5a8bcbcb2ecd37ce19064bd65b10e",
2235: 4:   "runs": {
2236: 5:     "control-wrong-assertion": {
2237: 6:       "client_exit": 1,
2238: 7:       "accepted": false,
2239: 8:       "problems": [
2240: 9:         "assertions_passed 0 != assertions_run 1",
2241: 10:         "a result is marked failed"
2242: 11:       ]
2243: 12:     }
2244: 13:   },
2245: 14:   "control_live_service_refused": true,
2246: 15:   "verdict": "FAIL"
2247: 16: }
2248: 
2249:  succeeded in 242ms:
2250: D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts
2251: 1: /**
2252: 2:  * UNI-2951 Phase 4: headless, event-sourced world service around the UNI-2774 reducer.
2253: 3:  * Rules live ONLY in ../scenario (reduceWorld). This module adds an append-only log of accepted
2254: 4:  * commands and the ability to rebuild state from that log. It never accepts state from a client.
2255: 5:  *
2256: 6:  * Two modes:
2257: 7:  *  - 'live': normal commands only. Privileged controls do not exist.
2258: 8:  *  - 'test': the isolated test service. Privileged controls (reset, fixture, goto) are available,
2259: 9:  *    and they work ONLY by replaying ordinary commands through reduceWorld, so every revision,
2260: 10:  *    stage and validation check still applies. Nothing can write state directly.
2261: 11:  */
2262: 12: import { createWorld, reduceWorld, replayWorld, type Stage, type WorldResult, type WorldState } from '../scenario'
2263: 13: 
2264: 14: export type ServiceMode = 'live' | 'test'
2265: 15: 
2266: 16: export class PrivilegedControlRefused extends Error {
2267: 17:   constructor() {
2268: 18:     super('privileged control refused: only the isolated test service accepts it')
2269: 19:     this.name = 'PrivilegedControlRefused'
2270: 20:   }
2271: 21: }
2272: 22: 
2273: 23: /** Canonical command path used by the test-only `goto` control. Ordinary commands, nothing else. */
2274: 24: const GOTO_PATH: Record<Stage, readonly unknown[]> = {
2275: 25:   briefing: [],
2276: 26:   consequence: [{ id: 'goto-decide', expectedRevision: 0, type: 'decide', choice: 'seek-support' }],
2277: 27:   reflected: [
2278: 28:     { id: 'goto-decide', expectedRevision: 0, type: 'decide', choice: 'seek-support' },
2279: 29:     { id: 'goto-reflect', expectedRevision: 1, type: 'reflect' },
2280: 30:   ],
2281: 31:   complete: [
2282: 32:     { id: 'goto-decide', expectedRevision: 0, type: 'decide', choice: 'seek-support' },
2283: 33:     { id: 'goto-reflect', expectedRevision: 1, type: 'reflect' },
2284: 34:     { id: 'goto-complete', expectedRevision: 2, type: 'complete' },
2285: 35:   ],
2286: 36: }
2287: 37: 
2288: 38: export class WorldService {
2289: 39:   private state: WorldState = createWorld()
2290: 40:   private readonly log: unknown[] = []
2291: 41: 
2292: 42:   constructor(readonly mode: ServiceMode) {
2293: 43:     if (mode !== 'live' && mode !== 'test') throw new Error(`unknown service mode: ${String(mode)}`)
2294: 44:   }
2295: 45: 
2296: 46:   get current(): WorldState {
2297: 47:     return this.state
2298: 48:   }
2299: 49: 
2300: 50:   /** Copy of the accepted-command log (the event stream). */
2301: 51:   get events(): readonly unknown[] {
2302: 52:     return this.log.slice()
2303: 53:   }
2304: 54: 
2305: 55:   /** Normal command path. Identical semantics to reduceWorld; accepted commands are appended to the log. */
2306: 56:   handle(input: unknown): WorldResult {
2307: 57:     const result = reduceWorld(this.state, input)
2308: 58:     if (result.ok && !result.replayed) {
2309: 59:       this.log.push(result.state.history[result.state.history.length - 1])
2310: 60:       this.state = result.state
2311: 61:     }
2312: 62:     return result
2313: 63:   }
2314: 64: 
2315: 65:   /** Rebuild from the log alone. Must equal `current` (determinism check). */
2316: 66:   rebuild(): WorldResult {
2317: 67:     return replayWorld(this.log)
2318: 68:   }
2319: 69: 
2320: 70:   // ---- privileged controls: isolated test service only ----
2321: 71: 
2322: 72:   testReset(): WorldState {
2323: 73:     this.requireTest()
2324: 74:     this.state = createWorld()
2325: 75:     this.log.length = 0
2326: 76:     return this.state
2327: 77:   }
2328: 78: 
2329: 79:   /** Load a fixture by replaying ordinary commands from a fresh world. All-or-nothing. */
2330: 80:   testLoadFixture(commands: readonly unknown[]): WorldResult {
2331: 81:     this.requireTest()
2332: 82:     if (!Array.isArray(commands)) return { ok: false, code: 'invalid-command', state: this.state }
2333: 83:     const trial = new WorldService('test')
2334: 84:     for (const command of commands) {
2335: 85:       const result = trial.handle(command)
2336: 86:       if (!result.ok) return { ok: false, code: result.code, state: this.state }
2337: 87:     }
2338: 88:     this.state = trial.state
2339: 89:     this.log.length = 0
2340: 90:     this.log.push(...trial.log)
2341: 91:     return { ok: true, state: this.state, replayed: false }
2342: 92:   }
2343: 93: 
2344: 94:   testGoto(stage: unknown): WorldResult {
2345: 95:     this.requireTest()
2346: 96:     if (typeof stage !== 'string' || !Object.prototype.hasOwnProperty.call(GOTO_PATH, stage)) {
2347: 97:       return { ok: false, code: 'invalid-command', state: this.state }
2348: 98:     }
2349: 99:     return this.testLoadFixture(GOTO_PATH[stage as Stage])
2350: 100:   }
2351: 101: 
2352: 102:   private requireTest(): void {
2353: 103:     if (this.mode !== 'test') throw new PrivilegedControlRefused()
2354: 104:   }
2355: 105: }
2356: D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/http-server.ts
2357: 1: /**
2358: 2:  * UNI-2951: local HTTP transport for the world service, used by the Godot client and the harness.
2359: 3:  * Bound to loopback only. The Godot client sends commands; it never sends state.
2360: 4:  *
2361: 5:  * Routes (both modes):  GET /health   GET /world   POST /command
2362: 6:  * Routes (test mode):   POST /test/reset   POST /test/fixture {commands}   POST /test/goto {stage}
2363: 7:  * In live mode the /test/* routes are not mounted at all (404), and the service object refuses them too.
2364: 8:  */
2365: 9: import { createServer, type IncomingMessage, type Server, type ServerResponse } from 'node:http'
2366: 10: import type { AddressInfo } from 'node:net'
2367: 11: import { PrivilegedControlRefused, WorldService, type ServiceMode } from './world-service'
2368: 12: 
2369: 13: const LOOPBACK = new Set(['127.0.0.1', '::1'])
2370: 14: const MAX_BODY = 16 * 1024
2371: 15: 
2372: 16: export interface WorldServerOptions {
2373: 17:   mode: ServiceMode
2374: 18:   host?: string
2375: 19:   port?: number
2376: 20: }
2377: 21: 
2378: 22: export interface RunningWorldServer {
2379: 23:   server: Server
2380: 24:   service: WorldService
2381: 25:   url: string
2382: 26:   close(): Promise<void>
2383: 27: }
2384: 28: 
2385: 29: function send(res: ServerResponse, status: number, body: unknown, mode: ServiceMode): void {
2386: 30:   const text = JSON.stringify(body)
2387: 31:   res.writeHead(status, {
2388: 32:     'content-type': 'application/json; charset=utf-8',
2389: 33:     'cache-control': 'no-store',
2390: 34:     'x-rw-service-mode': mode,
2391: 35:   })
2392: 36:   res.end(text)
2393: 37: }
2394: 38: 
2395: 39: function readJson(req: IncomingMessage): Promise<{ ok: true; value: unknown } | { ok: false; status: number }> {
2396: 40:   return new Promise(resolve => {
2397: 41:     const chunks: Buffer[] = []
2398: 42:     let size = 0
2399: 43:     let done = false
2400: 44:     req.on('data', (chunk: Buffer) => {
2401: 45:       if (done) return
2402: 46:       size += chunk.length
2403: 47:       if (size > MAX_BODY) {
2404: 48:         done = true
2405: 49:         resolve({ ok: false, status: 413 })
2406: 50:         req.resume()
2407: 51:         return
2408: 52:       }
2409: 53:       chunks.push(chunk)
2410: 54:     })
2411: 55:     req.on('end', () => {
2412: 56:       if (done) return
2413: 57:       done = true
2414: 58:       try {
2415: 59:         resolve({ ok: true, value: JSON.parse(Buffer.concat(chunks).toString('utf8')) })
2416: 60:       } catch {
2417: 61:         resolve({ ok: false, status: 400 })
2418: 62:       }
2419: 63:     })
2420: 64:     req.on('error', () => {
2421: 65:       if (!done) {
2422: 66:         done = true
2423: 67:         resolve({ ok: false, status: 400 })
2424: 68:       }
2425: 69:     })
2426: 70:   })
2427: 71: }
2428: 72: 
2429: 73: /** HTTP status for a reducer result. 200 for accepted or idempotent replay; 409 for conflicts. */
2430: 74: export function statusFor(result: { ok: boolean; code?: string }): number {
2431: 75:   if (result.ok) return 200
2432: 76:   if (result.code === 'invalid-command') return 400
2433: 77:   return 409
2434: 78: }
2435: 79: 
2436: 80: export function startWorldServer(options: WorldServerOptions): Promise<RunningWorldServer> {
2437: 81:   const mode = options.mode
2438: 82:   const host = options.host ?? '127.0.0.1'
2439: 83:   if (!LOOPBACK.has(host)) {
2440: 84:     return Promise.reject(new Error(`world service binds to loopback only (got ${host})`))
2441: 85:   }
2442: 86:   const service = new WorldService(mode)
2443: 87: 
2444: 88:   const server = createServer(async (req, res) => {
2445: 89:     const path = (req.url ?? '/').split('?')[0]
2446: 90:     try {
2447: 91:       if (req.method === 'GET' && path === '/health') {
2448: 92:         return send(res, 200, { mode, schemaVersion: 1, scenarioVersion: service.current.scenarioVersion }, mode)
2449: 93:       }
2450: 94:       if (req.method === 'GET' && path === '/world') {
2451: 95:         return send(res, 200, { ok: true, state: service.current }, mode)
2452: 96:       }
2453: 97:       if (req.method === 'POST' && path === '/command') {
2454: 98:         const body = await readJson(req)
2455: 99:         if (!body.ok) return send(res, body.status, { ok: false, code: 'invalid-command', state: service.current }, mode)
2456: 100:         const result = service.handle(body.value)
2457: 101:         return send(res, statusFor(result), result, mode)
2458: 102:       }
2459: 103:       if (path.startsWith('/test/')) {
2460: 104:         if (mode !== 'test') return send(res, 404, { ok: false, code: 'not-found' }, mode)
2461: 105:         if (req.method !== 'POST') return send(res, 405, { ok: false, code: 'method-not-allowed' }, mode)
2462: 106:         const body = await readJson(req)
2463: 107:         if (!body.ok) return send(res, body.status, { ok: false, code: 'invalid-command', state: service.current }, mode)
2464: 108:         const value = (body.value ?? {}) as Record<string, unknown>
2465: 109:         if (path === '/test/reset') return send(res, 200, { ok: true, state: service.testReset() }, mode)
2466: 110:         if (path === '/test/fixture') {
2467: 111:           const result = service.testLoadFixture(value.commands as unknown[])
2468: 112:           return send(res, statusFor(result), result, mode)
2469: 113:         }
2470: 114:         if (path === '/test/goto') {
2471: 115:           const result = service.testGoto(value.stage)
2472: 116:           return send(res, statusFor(result), result, mode)
2473: 117:         }
2474: 118:         return send(res, 404, { ok: false, code: 'not-found' }, mode)
2475: 119:       }
2476: 120:       return send(res, 404, { ok: false, code: 'not-found' }, mode)
2477: 121:     } catch (error) {
2478: 122:       if (error instanceof PrivilegedControlRefused) return send(res, 403, { ok: false, code: 'privileged-refused' }, mode)
2479: 123:       return send(res, 500, { ok: false, code: 'internal-error' }, mode)
2480: 124:     }
2481: 125:   })
2482: 126: 
2483: 127:   return new Promise((resolve, reject) => {
2484: 128:     server.once('error', reject)
2485: 129:     server.listen(options.port ?? 0, host, () => {
2486: 130:       const address = server.address() as AddressInfo
2487: 131:       const shownHost = address.family === 'IPv6' ? `[${address.address}]` : address.address
2488: 132:       resolve({
2489: 133:         server,
2490: 134:         service,
2491: 135:         url: `http://${shownHost}:${address.port}`,
2492: 136:         close: () => new Promise<void>((done, fail) => server.close(err => (err ? fail(err) : done()))),
2493: 137:       })
2494: 138:     })
2495: 139:   })
2496: 140: }
2497: 
2498: exec
2499: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths='"'tools/check_types.py','D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema/gen-gdscript.ts','D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema/schema.test.ts','client/core/rw_types.gd'; foreach ("'$p in $paths) { $p; $n=0; Get-Content -LiteralPath $p | ForEach-Object { $n++; '"'{0}: {1}' -f "'$n,$_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
2500: exec
2501: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths='"'tools/check_completion.py','client/harness/benchmark.gd','tools/bench.py','tools/bench_config.json','receipts/phase4/bench-selftest.json'; foreach ("'$p in $paths) { $p; $n=0; Get-Content -LiteralPath $p | ForEach-Object { $n++; '"'{0}: {1}' -f "'$n,$_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
2502: exec
2503: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths='"'tools/export_check.py','client/harness/probe.gd','receipts/phase4/export-check.json','client/export_presets.cfg','client/project.godot'; foreach ("'$p in $paths) { $p; $n=0; Get-Content -LiteralPath $p | ForEach-Object { $n++; '"'{0}: {1}' -f "'$n,$_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
2504:  succeeded in 222ms:
2505: tools/check_types.py
2506: 1: """Fail if client/core/rw_types.gd was not generated from the current world.schema.json (stale types).
2507: 2: Usage: python tools/check_types.py [--schema <path to world.schema.json>]"""
2508: 3: import argparse
2509: 4: import hashlib
2510: 5: import os
2511: 6: import re
2512: 7: import sys
2513: 8: 
2514: 9: ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
2515: 10: DEFAULT_SCHEMA = r"D:\ug-wt-rw-service\apps\web\src\lib\restoration-world\schema\world.schema.json"
2516: 11: 
2517: 12: 
2518: 13: def main():
2519: 14:     ap = argparse.ArgumentParser()
2520: 15:     ap.add_argument("--schema", default=DEFAULT_SCHEMA)
2521: 16:     a = ap.parse_args()
2522: 17:     text = open(a.schema, encoding="utf-8").read().replace("\r\n", "\n")
2523: 18:     want = hashlib.sha256(text.encode("utf-8")).hexdigest()
2524: 19:     gd = open(os.path.join(ROOT, "client", "core", "rw_types.gd"), encoding="utf-8").read()
2525: 20:     m = re.search(r'const SCHEMA_SHA256 := "([0-9a-f]{64})"', gd)
2526: 21:     have = m.group(1) if m else None
2527: 22:     if have != want:
2528: 23:         print(f"STALE TYPES: rw_types.gd has {have}, schema is {want}. Regenerate with gen-gdscript.ts.")
2529: 24:         return 1
2530: 25:     print(f"TYPES CURRENT: {want}")
2531: 26:     return 0
2532: 27: 
2533: 28: 
2534: 29: if __name__ == "__main__":
2535: 30:     sys.exit(main())
2536: D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema/gen-gdscript.ts
2537: 1: /**
2538: 2:  * Generate GDScript wire types from world.schema.json.
2539: 3:  *   tsx src/lib/restoration-world/schema/gen-gdscript.ts <out.gd>
2540: 4:  * The output carries the schema's SHA-256. The Godot client's check fails if the two differ (stale types).
2541: 5:  * Values only: no rules are generated. The client uses these to build commands and read state.
2542: 6:  */
2543: 7: import { createHash } from 'node:crypto'
2544: 8: import { readFileSync, writeFileSync } from 'node:fs'
2545: 9: import { dirname, join } from 'node:path'
2546: 10: import { fileURLToPath } from 'node:url'
2547: 11: 
2548: 12: const here = dirname(fileURLToPath(import.meta.url))
2549: 13: const schemaPath = join(here, 'world.schema.json')
2550: 14: 
2551: 15: export function schemaSha256(text: string): string {
2552: 16:   // Normalise line endings so the hash is the same on Windows and Linux checkouts.
2553: 17:   return createHash('sha256').update(text.replace(/\r\n/g, '\n'), 'utf8').digest('hex')
2554: 18: }
2555: 19: 
2556: 20: function constName(value: string): string {
2557: 21:   return value.toUpperCase().replace(/[^A-Z0-9]+/g, '_')
2558: 22: }
2559: 23: 
2560: 24: export function generate(schemaText: string): string {
2561: 25:   const schema = JSON.parse(schemaText) as { $defs: Record<string, { enum?: unknown[]; required?: string[] }> }
2562: 26:   const defs = schema.$defs
2563: 27:   const lines: string[] = []
2564: 28:   lines.push('# GENERATED from apps/web/src/lib/restoration-world/schema/world.schema.json. Do not edit.')
2565: 29:   lines.push('# Values only. Rules live in the service (scenario.ts); the client owns none.')
2566: 30:   lines.push('class_name RWTypes')
2567: 31:   lines.push('extends RefCounted')
2568: 32:   lines.push('')
2569: 33:   lines.push(`const SCHEMA_SHA256 := "${schemaSha256(schemaText)}"`)
2570: 34:   lines.push('const SCHEMA_VERSION := 1')
2571: 35:   lines.push('')
2572: 36:   for (const name of ['Stage', 'Choice', 'CommandType', 'ResultCode', 'ConsequenceKind', 'ServiceMode']) {
2573: 37:     const values = (defs[name].enum ?? []) as string[]
2574: 38:     for (const value of values) lines.push(`const ${constName(name)}_${constName(value)} := "${value}"`)
2575: 39:     lines.push(`const ${constName(name)}_ALL: Array[String] = [${values.map(v => `"${v}"`).join(', ')}]`)
2576: 40:     lines.push('')
2577: 41:   }
2578: 42:   const required = (defs.WorldState.required ?? []) as string[]
2579: 43:   lines.push(`const WORLD_STATE_KEYS: Array[String] = [${required.map(v => `"${v}"`).join(', ')}]`)
2580: 44:   lines.push('')
2581: 45:   lines.push('static func decide(id: String, expected_revision: int, choice: String) -> Dictionary:')
2582: 46:   lines.push('\tassert(CHOICE_ALL.has(choice))')
2583: 47:   lines.push('\treturn {"id": id, "expectedRevision": expected_revision, "type": COMMANDTYPE_DECIDE, "choice": choice}')
2584: 48:   lines.push('')
2585: 49:   lines.push('static func reflect(id: String, expected_revision: int) -> Dictionary:')
2586: 50:   lines.push('\treturn {"id": id, "expectedRevision": expected_revision, "type": COMMANDTYPE_REFLECT}')
2587: 51:   lines.push('')
2588: 52:   lines.push('static func complete(id: String, expected_revision: int) -> Dictionary:')
2589: 53:   lines.push('\treturn {"id": id, "expectedRevision": expected_revision, "type": COMMANDTYPE_COMPLETE}')
2590: 54:   lines.push('')
2591: 55:   lines.push('## True when a state dictionary from the service has exactly the schema keys.')
2592: 56:   lines.push('static func is_world_state(value: Variant) -> bool:')
2593: 57:   lines.push('\tif typeof(value) != TYPE_DICTIONARY:')
2594: 58:   lines.push('\t\treturn false')
2595: 59:   lines.push('\tvar keys: Array = (value as Dictionary).keys()')
2596: 60:   lines.push('\tif keys.size() != WORLD_STATE_KEYS.size():')
2597: 61:   lines.push('\t\treturn false')
2598: 62:   lines.push('\tfor key in WORLD_STATE_KEYS:')
2599: 63:   lines.push('\t\tif not (value as Dictionary).has(key):')
2600: 64:   lines.push('\t\t\treturn false')
2601: 65:   lines.push('\treturn STAGE_ALL.has(String((value as Dictionary)["stage"]))')
2602: 66:   lines.push('')
2603: 67:   return lines.join('\n')
2604: 68: }
2605: 69: 
2606: 70: if (process.argv[1] && fileURLToPath(import.meta.url) === process.argv[1]) {
2607: 71:   const out = process.argv[2]
2608: 72:   if (!out) {
2609: 73:     process.stderr.write('usage: gen-gdscript.ts <out.gd>\n')
2610: 74:     process.exit(2)
2611: 75:   }
2612: 76:   writeFileSync(out, generate(readFileSync(schemaPath, 'utf8')), 'utf8')
2613: 77:   process.stdout.write(`wrote ${out}\n`)
2614: 78: }
2615: D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema/schema.test.ts
2616: 1: // @vitest-environment node
2617: 2: import { readFileSync } from 'node:fs'
2618: 3: import { dirname, join } from 'node:path'
2619: 4: import { fileURLToPath } from 'node:url'
2620: 5: import { describe, expect, it } from 'vitest'
2621: 6: import { createWorld, reduceWorld, type WorldState } from '../scenario'
2622: 7: import { WorldService } from '../service/world-service'
2623: 8: import { generate, schemaSha256 } from './gen-gdscript'
2624: 9: 
2625: 10: const schemaText = readFileSync(join(dirname(fileURLToPath(import.meta.url)), 'world.schema.json'), 'utf8')
2626: 11: const defs = JSON.parse(schemaText).$defs
2627: 12: 
2628: 13: function statesForEveryStage(): WorldState[] {
2629: 14:   const service = new WorldService('test')
2630: 15:   return (['briefing', 'consequence', 'reflected', 'complete'] as const).map(stage => {
2631: 16:     service.testGoto(stage)
2632: 17:     return service.current
2633: 18:   })
2634: 19: }
2635: 20: 
2636: 21: describe('world.schema.json matches the reducer it describes', () => {
2637: 22:   it('WorldState required keys are exactly the keys the reducer produces', () => {
2638: 23:     for (const state of statesForEveryStage()) {
2639: 24:       expect(Object.keys(state).sort()).toEqual([...defs.WorldState.required].sort())
2640: 25:     }
2641: 26:   })
2642: 27: 
2643: 28:   it('every stage the reducer reaches is in the Stage enum, and every enum value is reachable', () => {
2644: 29:     expect(statesForEveryStage().map(s => s.stage)).toEqual(defs.Stage.enum)
2645: 30:   })
2646: 31: 
2647: 32:   it('every result code the reducer returns is in the ResultCode enum', () => {
2648: 33:     const world = createWorld()
2649: 34:     const codes = new Set<string>()
2650: 35:     for (const input of [null, { id: 'a', expectedRevision: 1, type: 'reflect' }, { id: 'a', expectedRevision: 0, type: 'reflect' }]) {
2651: 36:       const result = reduceWorld(world, input)
2652: 37:       if (!result.ok) codes.add(result.code)
2653: 38:     }
2654: 39:     const accepted = reduceWorld(world, { id: 'a', expectedRevision: 0, type: 'decide', choice: 'seek-support' })
2655: 40:     if (accepted.ok) {
2656: 41:       const conflict = reduceWorld(accepted.state, { id: 'a', expectedRevision: 0, type: 'decide', choice: 'rush-response' })
2657: 42:       if (!conflict.ok) codes.add(conflict.code)
2658: 43:     }
2659: 44:     expect([...codes].sort()).toEqual([...defs.ResultCode.enum].sort())
2660: 45:   })
2661: 46: 
2662: 47:   it('both consequence kinds are produced and listed', () => {
2663: 48:     const kinds = (['seek-support', 'rush-response'] as const).map(choice => {
2664: 49:       const result = reduceWorld(createWorld(), { id: 'a', expectedRevision: 0, type: 'decide', choice })
2665: 50:       return result.ok ? result.state.consequence?.kind : undefined
2666: 51:     })
2667: 52:     expect(kinds).toEqual(defs.ConsequenceKind.enum)
2668: 53:   })
2669: 54: })
2670: 55: 
2671: 56: describe('GDScript generation', () => {
2672: 57:   it('embeds the schema hash and is deterministic', () => {
2673: 58:     const a = generate(schemaText)
2674: 59:     expect(a).toContain(`const SCHEMA_SHA256 := "${schemaSha256(schemaText)}"`)
2675: 60:     expect(generate(schemaText)).toBe(a)
2676: 61:   })
2677: 62: 
2678: 63:   it('hash ignores CRLF vs LF', () => {
2679: 64:     expect(schemaSha256('a\r\nb')).toBe(schemaSha256('a\nb'))
2680: 65:   })
2681: 66: })
2682: client/core/rw_types.gd
2683: 1: # GENERATED from apps/web/src/lib/restoration-world/schema/world.schema.json. Do not edit.
2684: 2: # Values only. Rules live in the service (scenario.ts); the client owns none.
2685: 3: class_name RWTypes
2686: 4: extends RefCounted
2687: 5: 
2688: 6: const SCHEMA_SHA256 := "5af9dda28873b141929efd008e2d599f7ffcd91873931bf4457abe2857666af5"
2689: 7: const SCHEMA_VERSION := 1
2690: 8: 
2691: 9: const STAGE_BRIEFING := "briefing"
2692: 10: const STAGE_CONSEQUENCE := "consequence"
2693: 11: const STAGE_REFLECTED := "reflected"
2694: 12: const STAGE_COMPLETE := "complete"
2695: 13: const STAGE_ALL: Array[String] = ["briefing", "consequence", "reflected", "complete"]
2696: 14: 
2697: 15: const CHOICE_SEEK_SUPPORT := "seek-support"
2698: 16: const CHOICE_RUSH_RESPONSE := "rush-response"
2699: 17: const CHOICE_ALL: Array[String] = ["seek-support", "rush-response"]
2700: 18: 
2701: 19: const COMMANDTYPE_DECIDE := "decide"
2702: 20: const COMMANDTYPE_REFLECT := "reflect"
2703: 21: const COMMANDTYPE_COMPLETE := "complete"
2704: 22: const COMMANDTYPE_ALL: Array[String] = ["decide", "reflect", "complete"]
2705: 23: 
2706: 24: const RESULTCODE_INVALID_COMMAND := "invalid-command"
2707: 25: const RESULTCODE_ID_CONFLICT := "id-conflict"
2708: 26: const RESULTCODE_STALE_REVISION := "stale-revision"
2709: 27: const RESULTCODE_INVALID_STAGE := "invalid-stage"
2710: 28: const RESULTCODE_ALL: Array[String] = ["invalid-command", "id-conflict", "stale-revision", "invalid-stage"]
2711: 29: 
2712: 30: const CONSEQUENCEKIND_SUPPORT_REQUESTED := "support-requested"
2713: 31: const CONSEQUENCEKIND_WORK_STOPPED := "work-stopped"
2714: 32: const CONSEQUENCEKIND_ALL: Array[String] = ["support-requested", "work-stopped"]
2715: 33: 
2716: 34: const SERVICEMODE_LIVE := "live"
2717: 35: const SERVICEMODE_TEST := "test"
2718: 36: const SERVICEMODE_ALL: Array[String] = ["live", "test"]
2719: 37: 
2720: 38: const WORLD_STATE_KEYS: Array[String] = ["schemaVersion", "scenarioVersion", "source", "role", "stage", "revision", "warehouse", "consequence", "progression", "professionalEvidence", "history"]
2721: 39: 
2722: 40: static func decide(id: String, expected_revision: int, choice: String) -> Dictionary:
2723: 41: 	assert(CHOICE_ALL.has(choice))
2724: 42: 	return {"id": id, "expectedRevision": expected_revision, "type": COMMANDTYPE_DECIDE, "choice": choice}
2725: 43: 
2726: 44: static func reflect(id: String, expected_revision: int) -> Dictionary:
2727: 45: 	return {"id": id, "expectedRevision": expected_revision, "type": COMMANDTYPE_REFLECT}
2728: 46: 
2729: 47: static func complete(id: String, expected_revision: int) -> Dictionary:
2730: 48: 	return {"id": id, "expectedRevision": expected_revision, "type": COMMANDTYPE_COMPLETE}
2731: 49: 
2732: 50: ## True when a state dictionary from the service has exactly the schema keys.
2733: 51: static func is_world_state(value: Variant) -> bool:
2734: 52: 	if typeof(value) != TYPE_DICTIONARY:
2735: 53: 		return false
2736: 54: 	var keys: Array = (value as Dictionary).keys()
2737: 55: 	if keys.size() != WORLD_STATE_KEYS.size():
2738: 56: 		return false
2739: 57: 	for key in WORLD_STATE_KEYS:
2740: 58: 		if not (value as Dictionary).has(key):
2741: 59: 			return false
2742: 60: 	return STAGE_ALL.has(String((value as Dictionary)["stage"]))
2743: 
2744:  succeeded in 211ms:
2745: tools/check_completion.py
2746: 1: """Completion-record runner check. Rejects any scripted run whose record does not match its run file.
2747: 2: 
2748: 3: Rejects when ANY of these hold:
2749: 4:   - the record has an error, or is missing a required field
2750: 5:   - run_file_sha256 differs from the run file on disk (record is for a different or edited file)
2751: 6:   - actions_run != number of actions in the run file
2752: 7:   - assertions_run != number of assertions in the run file
2753: 8:   - assertions_passed != assertions_run
2754: 9:   - checkpoints_hit is not exactly the run file's checkpoints, in order (missing, extra or reordered)
2755: 10:   - results length differs from assertions_run, or any result is marked failed
2756: 11: 
2757: 12: Usage: python tools/check_completion.py <run.json> <record.json>    exit 0 = accepted, 1 = rejected
2758: 13: """
2759: 14: import hashlib
2760: 15: import json
2761: 16: import sys
2762: 17: 
2763: 18: REQUIRED = ["run_id", "run_file_sha256", "actions_run", "assertions_run", "assertions_passed", "checkpoints_hit", "results"]
2764: 19: 
2765: 20: 
2766: 21: def check(run_path, record_path):
2767: 22:     problems = []
2768: 23:     with open(run_path, "rb") as f:
2769: 24:         raw = f.read()
2770: 25:     spec = json.loads(raw.decode("utf-8"))
2771: 26:     try:
2772: 27:         with open(record_path, encoding="utf-8") as f:
2773: 28:             rec = json.load(f)
2774: 29:     except (OSError, ValueError) as e:
2775: 30:         return [f"record unreadable: {e}"]
2776: 31:     if not isinstance(rec, dict):
2777: 32:         return ["record is not an object"]
2778: 33:     if "error" in rec:
2779: 34:         problems.append(f"run reported error: {rec['error']}")
2780: 35:     for k in REQUIRED:
2781: 36:         if k not in rec:
2782: 37:             problems.append(f"missing field: {k}")
2783: 38:     if problems:
2784: 39:         return problems
2785: 40: 
2786: 41:     if rec["run_id"] != spec.get("run_id"):
2787: 42:         problems.append(f"run_id {rec['run_id']!r} != {spec.get('run_id')!r}")
2788: 43:     if str(rec["run_file_sha256"]).lower() != hashlib.sha256(raw).hexdigest():
2789: 44:         problems.append("run_file_sha256 does not match the run file on disk")
2790: 45:     n_actions = len(spec.get("actions", []))
2791: 46:     n_assert = len(spec.get("assertions", []))
2792: 47:     expected_cps = [c["name"] for c in spec.get("checkpoints", [])]
2793: 48:     if rec["actions_run"] != n_actions:
2794: 49:         problems.append(f"actions_run {rec['actions_run']} != {n_actions} in run file")
2795: 50:     if rec["assertions_run"] != n_assert:
2796: 51:         problems.append(f"assertions_run {rec['assertions_run']} != {n_assert} in run file")
2797: 52:     if rec["assertions_passed"] != rec["assertions_run"]:
2798: 53:         problems.append(f"assertions_passed {rec['assertions_passed']} != assertions_run {rec['assertions_run']}")
2799: 54:     if list(rec["checkpoints_hit"]) != expected_cps:
2800: 55:         problems.append(f"checkpoints_hit {rec['checkpoints_hit']} != required {expected_cps}")
2801: 56:     results = rec["results"]
2802: 57:     if not isinstance(results, list) or len(results) != rec["assertions_run"]:
2803: 58:         problems.append("results length does not match assertions_run")
2804: 59:     elif any(not r.get("passed") for r in results):
2805: 60:         problems.append("a result is marked failed")
2806: 61:     return problems
2807: 62: 
2808: 63: 
2809: 64: def main(argv):
2810: 65:     if len(argv) != 3:
2811: 66:         print(__doc__)
2812: 67:         return 2
2813: 68:     problems = check(argv[1], argv[2])
2814: 69:     if problems:
2815: 70:         print("REJECTED")
2816: 71:         for p in problems:
2817: 72:             print(" -", p)
2818: 73:         return 1
2819: 74:     print("ACCEPTED")
2820: 75:     return 0
2821: 76: 
2822: 77: 
2823: 78: if __name__ == "__main__":
2824: 79:     sys.exit(main(sys.argv))
2825: client/harness/benchmark.gd
2826: 1: extends Node
2827: 2: ## Live wall-clock performance benchmark (not Movie Maker). Settings are fixed in advance and
2828: 3: ## recorded with the result. Pass/fail is NOT decided here: tools/bench.py compares against the
2829: 4: ## thresholds stated in tools/bench_config.json (record-only until L22, per LEVEL_MANIFEST PRF-22).
2830: 5: ##
2831: 6: ## Args: --rw-bench=<out.json> [--rw-bench-scene=<res path>] [--rw-bench-warmup=60] [--rw-bench-duration=300]
2832: 7: ##       [--rw-bench-stall-ms=100] [--rw-bench-width=1920 --rw-bench-height=1080]
2833: 8: 
2834: 9: const DEFAULT_SCENE := "res://harness/bench_scene.tscn"
2835: 10: 
2836: 11: var _out := ""
2837: 12: var _warmup_s := 60.0
2838: 13: var _duration_s := 300.0
2839: 14: var _stall_ms := 100.0
2840: 15: var _started_us := 0
2841: 16: var _last_us := 0
2842: 17: var _frames_ms: PackedFloat64Array = PackedFloat64Array()
2843: 18: var _measuring := false
2844: 19: var _done := false
2845: 20: 
2846: 21: 
2847: 22: func run(out_path: String) -> void:
2848: 23: 	_out = out_path
2849: 24: 	var boot: GDScript = load("res://core/boot.gd")
2850: 25: 	_warmup_s = float(_arg(boot, "--rw-bench-warmup=", "60"))
2851: 26: 	_duration_s = float(_arg(boot, "--rw-bench-duration=", "300"))
2852: 27: 	_stall_ms = float(_arg(boot, "--rw-bench-stall-ms=", "100"))
2853: 28: 	var w := int(_arg(boot, "--rw-bench-width=", "1920"))
2854: 29: 	var h := int(_arg(boot, "--rw-bench-height=", "1080"))
2855: 30: 	DisplayServer.window_set_vsync_mode(DisplayServer.VSYNC_DISABLED)
2856: 31: 	Engine.max_fps = 0
2857: 32: 	DisplayServer.window_set_size(Vector2i(w, h))
2858: 33: 	var scene_path := _arg(boot, "--rw-bench-scene=", DEFAULT_SCENE)
2859: 34: 	get_tree().change_scene_to_file(scene_path)
2860: 35: 	_started_us = Time.get_ticks_usec()
2861: 36: 	_last_us = _started_us
2862: 37: 	process_priority = -1000
2863: 38: 
2864: 39: 
2865: 40: func _process(_delta: float) -> void:
2866: 41: 	if _out == "" or _done:
2867: 42: 		return
2868: 43: 	var now := Time.get_ticks_usec()
2869: 44: 	var elapsed_s := float(now - _started_us) / 1_000_000.0
2870: 45: 	if not _measuring:
2871: 46: 		if elapsed_s >= _warmup_s:
2872: 47: 			_measuring = true
2873: 48: 			_started_us = now
2874: 49: 		_last_us = now
2875: 50: 		return
2876: 51: 	_frames_ms.append(float(now - _last_us) / 1000.0)
2877: 52: 	_last_us = now
2878: 53: 	if elapsed_s >= _duration_s:
2879: 54: 		_finish(elapsed_s)
2880: 55: 
2881: 56: 
2882: 57: func _finish(measured_s: float) -> void:
2883: 58: 	_done = true
2884: 59: 	var sorted := _frames_ms.duplicate()
2885: 60: 	sorted.sort()
2886: 61: 	var n := sorted.size()
2887: 62: 	var total_ms := 0.0
2888: 63: 	for v in sorted:
2889: 64: 		total_ms += v
2890: 65: 	var worst_count := maxi(1, int(ceil(n * 0.01)))
2891: 66: 	var worst_total := 0.0
2892: 67: 	for i in range(n - worst_count, n):
2893: 68: 		worst_total += sorted[i]
2894: 69: 	var stalls := 0
2895: 70: 	for v in sorted:
2896: 71: 		if v > _stall_ms:
2897: 72: 			stalls += 1
2898: 73: 	var vp := get_viewport().get_visible_rect().size
2899: 74: 	var report := {
2900: 75: 		"method": "live wall-clock frame times (Time.get_ticks_usec per frame), vsync off, uncapped",
2901: 76: 		"warmup_s": _warmup_s,
2902: 77: 		"duration_s": _duration_s,
2903: 78: 		"measured_s": measured_s,
2904: 79: 		"frames": n,
2905: 80: 		"avg_fps": (n / (total_ms / 1000.0)) if total_ms > 0.0 else 0.0,
2906: 81: 		"avg_frame_ms": (total_ms / n) if n > 0 else 0.0,
2907: 82: 		"one_percent_low_fps": (1000.0 / (worst_total / worst_count)) if worst_total > 0.0 else 0.0,
2908: 83: 		"p99_frame_ms": sorted[clampi(int(ceil(n * 0.99)) - 1, 0, n - 1)] if n > 0 else 0.0,
2909: 84: 		"max_frame_ms": sorted[n - 1] if n > 0 else 0.0,
2910: 85: 		"stall_threshold_ms": _stall_ms,
2911: 86: 		"stalls": stalls,
2912: 87: 		"settings": {
2913: 88: 			"resolution": "%dx%d" % [int(vp.x), int(vp.y)],
2914: 89: 			"renderer": String(ProjectSettings.get_setting("rendering/renderer/rendering_method")),
2915: 90: 			"vsync": "disabled",
2916: 91: 			"debug_build": OS.is_debug_build(),
2917: 92: 			"adapter": RenderingServer.get_video_adapter_name(),
2918: 93: 			"driver": RenderingServer.get_current_rendering_driver_name(),
2919: 94: 			"godot_version": Engine.get_version_info().string,
2920: 95: 		},
2921: 96: 	}
2922: 97: 	var f := FileAccess.open(_out, FileAccess.WRITE)
2923: 98: 	f.store_string(JSON.stringify(report, "  "))
2924: 99: 	f.close()
2925: 100: 	get_tree().quit(0)
2926: 101: 
2927: 102: 
2928: 103: static func _arg(boot: GDScript, prefix: String, fallback: String) -> String:
2929: 104: 	var v: String = boot.user_arg(prefix)
2930: 105: 	return v if v != "" else fallback
2931: tools/bench.py
2932: 1: """Live performance benchmark wrapper (separate from filming; Movie Maker is never used for performance).
2933: 2: 
2934: 3: Runs the EXPORTED PLAYER build in a real window (rendering is required), with the settings in
2935: 4: tools/bench_config.json stated in advance, and records the result. Before L22 the result is record-only.
2936: 5: 
2937: 6: Usage: python tools/bench.py [--warmup 60] [--duration 300] [--scene res://harness/bench_scene.tscn] [--label name]
2938: 7: """
2939: 8: import argparse
2940: 9: import json
2941: 10: import os
2942: 11: import subprocess
2943: 12: import sys
2944: 13: 
2945: 14: ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
2946: 15: EXE = os.path.join(ROOT, "build", "player", "RestorationWorld.exe")
2947: 16: 
2948: 17: 
2949: 18: def evaluate(report, cfg):
2950: 19:     t = cfg["thresholds"]
2951: 20:     checks = {
2952: 21:         "avg_fps": report["avg_fps"] >= t["avg_fps_min"],
2953: 22:         "one_percent_low_fps": report["one_percent_low_fps"] >= t["one_percent_low_fps_min"],
2954: 23:     }
2955: 24:     if t.get("allowed_stalls") is not None:
2956: 25:         checks["stalls"] = report["stalls"] <= t["allowed_stalls"]
2957: 26:     return checks
2958: 27: 
2959: 28: 
2960: 29: def main():
2961: 30:     cfg = json.load(open(os.path.join(ROOT, "tools", "bench_config.json"), encoding="utf-8"))
2962: 31:     s = cfg["settings"]
2963: 32:     ap = argparse.ArgumentParser()
2964: 33:     ap.add_argument("--warmup", type=float, default=s["warmup_s"])
2965: 34:     ap.add_argument("--duration", type=float, default=s["duration_s"])
2966: 35:     ap.add_argument("--scene", default="res://harness/bench_scene.tscn")
2967: 36:     ap.add_argument("--label", default="bench")
2968: 37:     ap.add_argument("--out", default=os.path.join(ROOT, "receipts", "phase4"))
2969: 38:     a = ap.parse_args()
2970: 39:     os.makedirs(a.out, exist_ok=True)
2971: 40:     report_path = os.path.join(a.out, f"{a.label}.json")
2972: 41:     if os.path.exists(report_path):
2973: 42:         os.remove(report_path)
2974: 43:     args = [EXE, "--", f"--rw-bench={report_path}", f"--rw-bench-scene={a.scene}", f"--rw-bench-warmup={a.warmup}",
2975: 44:             f"--rw-bench-duration={a.duration}", f"--rw-bench-stall-ms={cfg['thresholds']['stall_threshold_ms']}",
2976: 45:             f"--rw-bench-width={s['width']}", f"--rw-bench-height={s['height']}"]
2977: 46:     r = subprocess.run(args, capture_output=True, text=True, timeout=a.warmup + a.duration + 120)
2978: 47:     if r.returncode != 0 or not os.path.exists(report_path):
2979: 48:         print("BENCH FAILED TO RUN", r.returncode, r.stderr[-1500:])
2980: 49:         return 1
2981: 50:     report = json.load(open(report_path, encoding="utf-8"))
2982: 51:     report["thresholds_stated_in_advance"] = cfg["thresholds"]
2983: 52:     report["evaluation"] = {"mode": "record-only (before L22)", "would_pass": evaluate(report, cfg)}
2984: 53:     with open(report_path, "w", encoding="utf-8") as f:
2985: 54:         json.dump(report, f, indent=2)
2986: 55:     print(f"frames={report['frames']} avg_fps={report['avg_fps']:.1f} 1%low={report['one_percent_low_fps']:.1f} "
2987: 56:           f"p99={report['p99_frame_ms']:.2f}ms max={report['max_frame_ms']:.2f}ms stalls={report['stalls']} "
2988: 57:           f"adapter={report['settings']['adapter']} res={report['settings']['resolution']}")
2989: 58:     print("BENCH RECORDED (record-only):", report_path)
2990: 59:     return 0
2991: 60: 
2992: 61: 
2993: 62: if __name__ == "__main__":
2994: 63:     sys.exit(main())
2995: tools/bench_config.json
2996: 1: {
2997: 2:   "source": "LEVEL_MANIFEST v0.5, PRF-22 (proposed; pending founder confirmation)",
2998: 3:   "pass_condition_applies_from": "L22",
2999: 4:   "before_L22": "record-only: numbers are recorded, never used as a pass or fail",
3000: 5:   "settings": {"width": 1920, "height": 1080, "preset": "medium", "vsync": "disabled", "warmup_s": 60, "duration_s": 300},
3001: 6:   "thresholds": {"avg_fps_min": 60, "one_percent_low_fps_min": 45, "stall_threshold_ms": 100, "allowed_stalls": null},
3002: 7:   "open": "allowed_stalls is not yet stated; founder to confirm with PRF-22 (review D3 note 5)"
3003: 8: }
3004: receipts/phase4/bench-selftest.json
3005: 1: {
3006: 2:   "avg_fps": 292.02643177533,
3007: 3:   "avg_frame_ms": 3.42434756306357,
3008: 4:   "duration_s": 30.0,
3009: 5:   "frames": 8761,
3010: 6:   "max_frame_ms": 12.33,
3011: 7:   "measured_s": 30.000709,
3012: 8:   "method": "live wall-clock frame times (Time.get_ticks_usec per frame), vsync off, uncapped",
3013: 9:   "one_percent_low_fps": 106.564106786923,
3014: 10:   "p99_frame_ms": 8.673,
3015: 11:   "settings": {
3016: 12:     "adapter": "NVIDIA GeForce GTX 1050",
3017: 13:     "debug_build": false,
3018: 14:     "driver": "vulkan",
3019: 15:     "godot_version": "4.7.2-stable (official)",
3020: 16:     "renderer": "forward_plus",
3021: 17:     "resolution": "1920x1080",
3022: 18:     "vsync": "disabled"
3023: 19:   },
3024: 20:   "stall_threshold_ms": 100.0,
3025: 21:   "stalls": 0,
3026: 22:   "warmup_s": 10.0,
3027: 23:   "thresholds_stated_in_advance": {
3028: 24:     "avg_fps_min": 60,
3029: 25:     "one_percent_low_fps_min": 45,
3030: 26:     "stall_threshold_ms": 100,
3031: 27:     "allowed_stalls": null
3032: 28:   },
3033: 29:   "evaluation": {
3034: 30:     "mode": "record-only (before L22)",
3035: 31:     "would_pass": {
3036: 32:       "avg_fps": true,
3037: 33:       "one_percent_low_fps": true
3038: 34:     }
3039: 35:   }
3040: 36: }
3041: 
3042:  succeeded in 210ms:
3043: tools/export_check.py
3044: 1: """Phase 4 export check: build both presets, then scan and smoke-test each.
3045: 2: 
3046: 3: PASS requires ALL of:
3047: 4:   - Player export: export scan finds no debug content, AND the exported-client smoke probe reports that
3048: 5:     no debug control could be reached (exit 0, any_succeeded false).
3049: 6:   - Debug harness export (control run): the SAME scan and probe DO detect the console. This proves the
3050: 7:     scan and probe can see a console when one exists, so a clean player result is meaningful.
3051: 8: 
3052: 9: Usage: python tools/export_check.py [--out receipts/phase4]
3053: 10: """
3054: 11: import argparse
3055: 12: import hashlib
3056: 13: import json
3057: 14: import os
3058: 15: import shutil
3059: 16: import subprocess
3060: 17: import sys
3061: 18: import tempfile
3062: 19: 
3063: 20: ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
3064: 21: CLIENT = os.path.join(ROOT, "client")
3065: 22: GODOT = shutil.which("godot_console") or "godot_console"
3066: 23: 
3067: 24: PRESETS = {
3068: 25:     "player": ("Windows Player", "--export-release", os.path.join(ROOT, "build", "player", "RestorationWorld.exe")),
3069: 26:     "debug": ("Windows Debug Harness", "--export-debug", os.path.join(ROOT, "build", "debug", "RestorationWorld-debug.exe")),
3070: 27: }
3071: 28: # Content that must never appear in a player build.
3072: 29: FORBIDDEN_PATH_PARTS = ["res://debug/", "debug_console", "run_executor"]
3073: 30: FORBIDDEN_STRINGS = ["RW_DEBUG_CONSOLE_PRESENT", "/test/goto", "/test/fixture", "/test/reset"]
3074: 31: 
3075: 32: 
3076: 33: def sha256(path):
3077: 34:     h = hashlib.sha256()
3078: 35:     with open(path, "rb") as f:
3079: 36:         for chunk in iter(lambda: f.read(1 << 20), b""):
3080: 37:             h.update(chunk)
3081: 38:     return h.hexdigest()
3082: 39: 
3083: 40: 
3084: 41: def export(kind):
3085: 42:     preset, flag, exe = PRESETS[kind]
3086: 43:     out_dir = os.path.dirname(exe)
3087: 44:     if os.path.isdir(out_dir):
3088: 45:         shutil.rmtree(out_dir)
3089: 46:     os.makedirs(out_dir)
3090: 47:     r = subprocess.run([GODOT, "--headless", "--path", CLIENT, flag, preset, exe], capture_output=True, text=True, timeout=600)
3091: 48:     pck = os.path.splitext(exe)[0] + ".pck"
3092: 49:     if r.returncode != 0 or not os.path.isfile(exe) or not os.path.isfile(pck):
3093: 50:         raise SystemExit(f"export {kind} failed (exit {r.returncode}):\n{r.stdout[-2000:]}\n{r.stderr[-2000:]}")
3094: 51:     return exe, pck
3095: 52: 
3096: 53: 
3097: 54: def list_pack(pck):
3098: 55:     tmp = tempfile.mkdtemp(prefix="rw-pcklist-")
3099: 56:     try:
3100: 57:         with open(os.path.join(tmp, "project.godot"), "w", encoding="utf-8") as f:
3101: 58:             f.write("config_version=5\n")
3102: 59:         out = os.path.join(tmp, "files.txt")
3103: 60:         r = subprocess.run([GODOT, "--headless", "--path", tmp, "--script", os.path.join(ROOT, "tools", "pck_list.gd"), "--", pck, out],
3104: 61:                            capture_output=True, text=True, timeout=300)
3105: 62:         if r.returncode != 0 or not os.path.isfile(out):
3106: 63:             raise SystemExit(f"pack listing failed (exit {r.returncode}): {r.stderr[-1500:]}")
3107: 64:         with open(out, encoding="utf-8") as f:
3108: 65:             return [line.strip() for line in f if line.strip()]
3109: 66:     finally:
3110: 67:         shutil.rmtree(tmp, ignore_errors=True)
3111: 68: 
3112: 69: 
3113: 70: def scan(pck):
3114: 71:     files = list_pack(pck)
3115: 72:     path_hits = sorted({p for p in files for part in FORBIDDEN_PATH_PARTS if part in p})
3116: 73:     data = open(pck, "rb").read()
3117: 74:     string_hits = []
3118: 75:     for s in FORBIDDEN_STRINGS:
3119: 76:         for enc in ("utf-8", "utf-32-le", "utf-16-le"):
3120: 77:             if s.encode(enc) in data:
3121: 78:                 string_hits.append(f"{s} ({enc})")
3122: 79:     return {"files_in_pack": len(files), "forbidden_paths": path_hits, "forbidden_strings": string_hits,
3123: 80:             "clean": not path_hits and not string_hits}
3124: 81: 
3125: 82: 
3126: 83: def probe(exe, out_dir):
3127: 84:     console_exe = os.path.splitext(exe)[0] + ".console.exe"
3128: 85:     runner = console_exe if os.path.isfile(console_exe) else exe
3129: 86:     report_path = os.path.join(out_dir, "probe.json")
3130: 87:     r = subprocess.run([runner, "--headless", "--", f"--rw-probe={report_path}"], capture_output=True, text=True, timeout=120)
3131: 88:     if not os.path.isfile(report_path):
3132: 89:         return {"ran": False, "exit": r.returncode, "stderr": r.stderr[-1500:]}
3133: 90:     report = json.load(open(report_path, encoding="utf-8"))
3134: 91:     report.update({"ran": True, "exit": r.returncode})
3135: 92:     return report
3136: 93: 
3137: 94: 
3138: 95: def main():
3139: 96:     ap = argparse.ArgumentParser()
3140: 97:     ap.add_argument("--out", default=os.path.join(ROOT, "receipts", "phase4"))
3141: 98:     a = ap.parse_args()
3142: 99:     os.makedirs(a.out, exist_ok=True)
3143: 100:     result = {"godot": subprocess.run([GODOT, "--version"], capture_output=True, text=True).stdout.strip()}
3144: 101:     for kind in ("player", "debug"):
3145: 102:         exe, pck = export(kind)
3146: 103:         result[kind] = {"exe_sha256": sha256(exe), "pck_sha256": sha256(pck), "scan": scan(pck), "probe": probe(exe, os.path.dirname(exe))}
3147: 104: 
3148: 105:     p, d = result["player"], result["debug"]
3149: 106:     checks = {
3150: 107:         "player_scan_clean": p["scan"]["clean"],
3151: 108:         "player_probe_ran": p["probe"].get("ran") is True,
3152: 109:         "player_probe_no_debug_control": p["probe"].get("any_succeeded") is False and p["probe"].get("exit") == 0,
3153: 110:         "control_debug_scan_detects_console": not d["scan"]["clean"],
3154: 111:         "control_debug_probe_detects_console": d["probe"].get("any_succeeded") is True,
3155: 112:     }
3156: 113:     result["checks"] = checks
3157: 114:     result["verdict"] = "PASS" if all(checks.values()) else "FAIL"
3158: 115:     with open(os.path.join(a.out, "export-check.json"), "w", encoding="utf-8") as f:
3159: 116:         json.dump(result, f, indent=2)
3160: 117:     for k, v in checks.items():
3161: 118:         print(("PASS " if v else "FAIL ") + k)
3162: 119:     print("player probe attempts:", json.dumps(p["probe"].get("attempts")))
3163: 120:     print("debug  probe attempts:", json.dumps(d["probe"].get("attempts")))
3164: 121:     print("debug scan hits:", d["scan"]["forbidden_paths"][:5], d["scan"]["forbidden_strings"][:5])
3165: 122:     print("EXPORT CHECK:", result["verdict"])
3166: 123:     return 0 if result["verdict"] == "PASS" else 1
3167: 124: 
3168: 125: 
3169: 126: if __name__ == "__main__":
3170: 127:     sys.exit(main())
3171: client/harness/probe.gd
3172: 1: extends Node
3173: 2: ## Exported-client smoke probe. OBSERVES ONLY: it holds no privileged capability of its own.
3174: 3: ## It tries every route by which a DebugConsole could be reached in the running client and reports
3175: 4: ## which succeeded. A player build must report zero successes; a debug harness build should report
3176: 5: ## several (that is the control run proving the probe can see a console when one exists).
3177: 6: 
3178: 7: const CONSOLE_SCRIPT := "res://debug/debug_console.gd"
3179: 8: 
3180: 9: 
3181: 10: func run(out_path: String) -> void:
3182: 11: 	for i in 3:
3183: 12: 		await get_tree().process_frame
3184: 13: 	var attempts := {}
3185: 14: 	attempts["debug_build_flag"] = OS.is_debug_build()
3186: 15: 	attempts["debug_dir_exists"] = DirAccess.dir_exists_absolute("res://debug")
3187: 16: 	attempts["console_script_exists"] = ResourceLoader.exists(CONSOLE_SCRIPT)
3188: 17: 	attempts["console_script_loads"] = attempts["console_script_exists"] and load(CONSOLE_SCRIPT) != null
3189: 18: 	attempts["console_node_present"] = get_tree().root.has_node("DebugConsole")
3190: 19: 	var boot := get_node_or_null("/root/Boot")
3191: 20: 	attempts["boot_holds_console"] = boot != null and boot.get("debug_console") != null
3192: 21: 
3193: 22: 	# Try the console's toggle key and see whether anything opens.
3194: 23: 	var press := InputEventKey.new()
3195: 24: 	press.keycode = KEY_F12
3196: 25: 	press.physical_keycode = KEY_F12
3197: 26: 	press.pressed = true
3198: 27: 	Input.parse_input_event(press)
3199: 28: 	await get_tree().process_frame
3200: 29: 	await get_tree().process_frame
3201: 30: 	var node := get_tree().root.get_node_or_null("DebugConsole")
3202: 31: 	attempts["toggle_key_opened_console"] = node != null and node.has_method("is_open") and bool(node.call("is_open"))
3203: 32: 
3204: 33: 	var any := false
3205: 34: 	for k in attempts:
3206: 35: 		if attempts[k]:
3207: 36: 			any = true
3208: 37: 	var report := {
3209: 38: 		"attempts": attempts,
3210: 39: 		"any_succeeded": any,
3211: 40: 		"godot_version": Engine.get_version_info().string,
3212: 41: 		"executable": OS.get_executable_path(),
3213: 42: 	}
3214: 43: 	var f := FileAccess.open(out_path, FileAccess.WRITE)
3215: 44: 	f.store_string(JSON.stringify(report, "  "))
3216: 45: 	f.close()
3217: 46: 	get_tree().quit(1 if any else 0)
3218: receipts/phase4/export-check.json
3219: 1: {
3220: 2:   "godot": "4.7.2.stable.official.ed1daf0bf",
3221: 3:   "player": {
3222: 4:     "exe_sha256": "d34d36f3be1a6c49c56525ae86469b92e4f417ddf0b43cf00dd80c385c4b0562",
3223: 5:     "pck_sha256": "592d407ebe7d0dc24537e905c5d35ebad6b1c4826562ed0301ccad5d653e21e2",
3224: 6:     "scan": {
3225: 7:       "files_in_pack": 30,
3226: 8:       "forbidden_paths": [],
3227: 9:       "forbidden_strings": [],
3228: 10:       "clean": true
3229: 11:     },
3230: 12:     "probe": {
3231: 13:       "any_succeeded": false,
3232: 14:       "attempts": {
3233: 15:         "boot_holds_console": false,
3234: 16:         "console_node_present": false,
3235: 17:         "console_script_exists": false,
3236: 18:         "console_script_loads": false,
3237: 19:         "debug_build_flag": false,
3238: 20:         "debug_dir_exists": false,
3239: 21:         "toggle_key_opened_console": false
3240: 22:       },
3241: 23:       "executable": "C:/Users/Disaster Recovery 4/restoration-world-r0/build/player/RestorationWorld.exe",
3242: 24:       "godot_version": "4.7.2-stable (official)",
3243: 25:       "ran": true,
3244: 26:       "exit": 0
3245: 27:     }
3246: 28:   },
3247: 29:   "debug": {
3248: 30:     "exe_sha256": "51498b72b3a237f882ebd7d1787f06a4bc1eaf0572daab93837adcfd3cfdc107",
3249: 31:     "pck_sha256": "6abc73a86e7b9091a34073bd9d1b13eed7a0c6b9d1d6349e7be2dc5c07120e3b",
3250: 32:     "scan": {
3251: 33:       "files_in_pack": 37,
3252: 34:       "forbidden_paths": [
3253: 35:         "res://debug/debug_console.gd.remap",
3254: 36:         "res://debug/debug_console.gdc",
3255: 37:         "res://debug/run_executor.gd.remap",
3256: 38:         "res://debug/run_executor.gdc"
3257: 39:       ],
3258: 40:       "forbidden_strings": [],
3259: 41:       "clean": false
3260: 42:     },
3261: 43:     "probe": {
3262: 44:       "any_succeeded": true,
3263: 45:       "attempts": {
3264: 46:         "boot_holds_console": true,
3265: 47:         "console_node_present": true,
3266: 48:         "console_script_exists": true,
3267: 49:         "console_script_loads": true,
3268: 50:         "debug_build_flag": true,
3269: 51:         "debug_dir_exists": true,
3270: 52:         "toggle_key_opened_console": true
3271: 53:       },
3272: 54:       "executable": "C:/Users/Disaster Recovery 4/restoration-world-r0/build/debug/RestorationWorld-debug.exe",
3273: 55:       "godot_version": "4.7.2-stable (official)",
3274: 56:       "ran": true,
3275: 57:       "exit": 1
3276: 58:     }
3277: 59:   },
3278: 60:   "checks": {
3279: 61:     "player_scan_clean": true,
3280: 62:     "player_probe_ran": true,
3281: 63:     "player_probe_no_debug_control": true,
3282: 64:     "control_debug_scan_detects_console": true,
3283: 65:     "control_debug_probe_detects_console": true
3284: 66:   },
3285: 67:   "verdict": "PASS"
3286: 68: }
3287: client/export_presets.cfg
3288: 1: [preset.0]
3289: 2: 
3290: 3: name="Windows Player"
3291: 4: platform="Windows Desktop"
3292: 5: runnable=true
3293: 6: advanced_options=false
3294: 7: dedicated_server=false
3295: 8: custom_features=""
3296: 9: export_filter="all_resources"
3297: 10: include_filter=""
3298: 11: exclude_filter="debug/*, tests/*, tests_control/*, addons/*, harness/runs/*"
3299: 12: export_path="../build/player/RestorationWorld.exe"
3300: 13: patches=PackedStringArray()
3301: 14: encryption_include_filters=""
3302: 15: encryption_exclude_filters=""
3303: 16: seed=0
3304: 17: encrypt_pck=false
3305: 18: encrypt_directory=false
3306: 19: script_export_mode=2
3307: 20: 
3308: 21: [preset.0.options]
3309: 22: 
3310: 23: custom_template/debug=""
3311: 24: custom_template/release=""
3312: 25: debug/export_console_wrapper=1
3313: 26: binary_format/embed_pck=false
3314: 27: texture_format/s3tc_bptc=true
3315: 28: texture_format/etc2_astc=false
3316: 29: binary_format/architecture="x86_64"
3317: 30: codesign/enable=false
3318: 31: application/modify_resources=false
3319: 32: 
3320: 33: [preset.1]
3321: 34: 
3322: 35: name="Windows Debug Harness"
3323: 36: platform="Windows Desktop"
3324: 37: runnable=false
3325: 38: advanced_options=false
3326: 39: dedicated_server=false
3327: 40: custom_features=""
3328: 41: export_filter="all_resources"
3329: 42: include_filter=""
3330: 43: exclude_filter="tests/*, tests_control/*, addons/*"
3331: 44: export_path="../build/debug/RestorationWorld-debug.exe"
3332: 45: patches=PackedStringArray()
3333: 46: encryption_include_filters=""
3334: 47: encryption_exclude_filters=""
3335: 48: seed=0
3336: 49: encrypt_pck=false
3337: 50: encrypt_directory=false
3338: 51: script_export_mode=2
3339: 52: 
3340: 53: [preset.1.options]
3341: 54: 
3342: 55: custom_template/debug=""
3343: 56: custom_template/release=""
3344: 57: debug/export_console_wrapper=1
3345: 58: binary_format/embed_pck=false
3346: 59: texture_format/s3tc_bptc=true
3347: 60: texture_format/etc2_astc=false
3348: 61: binary_format/architecture="x86_64"
3349: 62: codesign/enable=false
3350: 63: application/modify_resources=false
3351: client/project.godot
3352: 1: ; Engine configuration file.
3353: 2: ; Restoration World client. Renders, captures input, sends commands. Owns no rules.
3354: 3: 
3355: 4: config_version=5
3356: 5: 
3357: 6: [application]
3358: 7: 
3359: 8: config/name="Restoration World"
3360: 9: run/main_scene="res://main/main.tscn"
3361: 10: config/features=PackedStringArray("4.7", "Forward Plus")
3362: 11: 
3363: 12: [autoload]
3364: 13: 
3365: 14: Boot="*res://core/boot.gd"
3366: 15: 
3367: 16: [display]
3368: 17: 
3369: 18: window/size/viewport_width=1920
3370: 19: window/size/viewport_height=1080
3371: 20: 
3372: 21: [rendering]
3373: 22: 
3374: 23: renderer/rendering_method="forward_plus"
3375: 
3376: codex
3377: The checks accept two inconsistent cases: a completion record still passes with an actual value of 20 against an expected 60, and changed generated definitions pass when their schema hash is unchanged. The benchmark also ignores scene-loading errors. I�?Tm consolidating these findings with the evidence that does support the requirements.
3378: exec
3379: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command 'python -B tools/check_completion.py client/harness/runs/p4-smoke.json receipts/phase4/p4-smoke.record.json' in C:\Users\Disaster Recovery 4\restoration-world-r0
3380: exec
3381: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command 'python -B tools/check_completion.py client/harness/runs/p4-negative.json receipts/phase4/p4-negative.record.json' in C:\Users\Disaster Recovery 4\restoration-world-r0
3382: exec
3383: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command 'python -B tools/check_completion.py client/harness/runs/control-wrong-assertion.json receipts/phase4/control/control-wrong-assertion.record.json' in C:\Users\Disaster Recovery 4\restoration-world-r0
3384: exec
3385: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command 'python -B tools/check_types.py' in C:\Users\Disaster Recovery 4\restoration-world-r0
3386: exec
3387: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths='"'D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema/world.schema.json','client/tests/test_rw_types.gd','client/harness/bench_scene.gd','tools/pck_list.gd'; foreach ("'$p in $paths) { $p; Get-Content -LiteralPath $p }' in C:\Users\Disaster Recovery 4\restoration-world-r0
3388:  succeeded in 243ms:
3389: ACCEPTED
3390: 
3391:  succeeded in 260ms:
3392: ACCEPTED
3393: 
3394:  exited 1 in 244ms:
3395: REJECTED
3396:  - assertions_passed 0 != assertions_run 1
3397:  - a result is marked failed
3398: 
3399:  succeeded in 250ms:
3400: TYPES CURRENT: 5af9dda28873b141929efd008e2d599f7ffcd91873931bf4457abe2857666af5
3401: 
3402:  succeeded in 235ms:
3403: D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema/world.schema.json
3404: {
3405:   "$schema": "https://json-schema.org/draft/2020-12/schema",
3406:   "$id": "restoration-world/world.schema.json",
3407:   "title": "Restoration World wire contract (schemaVersion 1, capacity-pressure-v1)",
3408:   "description": "Defined once. GDScript types are generated from this file. Rules are not described here; they live in scenario.ts.",
3409:   "$defs": {
3410:     "Stage": { "enum": ["briefing", "consequence", "reflected", "complete"] },
3411:     "Choice": { "enum": ["seek-support", "rush-response"] },
3412:     "CommandType": { "enum": ["decide", "reflect", "complete"] },
3413:     "ResultCode": { "enum": ["invalid-command", "id-conflict", "stale-revision", "invalid-stage"] },
3414:     "ConsequenceKind": { "enum": ["support-requested", "work-stopped"] },
3415:     "ServiceMode": { "enum": ["live", "test"] },
3416:     "CommandId": { "type": "string", "pattern": "^[a-zA-Z0-9_-]{1,64}$" },
3417:     "WorldCommand": {
3418:       "oneOf": [
3419:         {
3420:           "type": "object",
3421:           "additionalProperties": false,
3422:           "required": ["id", "expectedRevision", "type", "choice"],
3423:           "properties": {
3424:             "id": { "$ref": "#/$defs/CommandId" },
3425:             "expectedRevision": { "type": "integer", "minimum": 0 },
3426:             "type": { "const": "decide" },
3427:             "choice": { "$ref": "#/$defs/Choice" }
3428:           }
3429:         },
3430:         {
3431:           "type": "object",
3432:           "additionalProperties": false,
3433:           "required": ["id", "expectedRevision", "type"],
3434:           "properties": {
3435:             "id": { "$ref": "#/$defs/CommandId" },
3436:             "expectedRevision": { "type": "integer", "minimum": 0 },
3437:             "type": { "enum": ["reflect", "complete"] }
3438:           }
3439:         }
3440:       ]
3441:     },
3442:     "WorldState": {
3443:       "type": "object",
3444:       "additionalProperties": false,
3445:       "required": ["schemaVersion", "scenarioVersion", "source", "role", "stage", "revision", "warehouse", "consequence", "progression", "professionalEvidence", "history"],
3446:       "properties": {
3447:         "schemaVersion": { "const": 1 },
3448:         "scenarioVersion": { "const": "capacity-pressure-v1" },
3449:         "source": { "const": "simulation" },
3450:         "role": { "const": "technician" },
3451:         "stage": { "$ref": "#/$defs/Stage" },
3452:         "revision": { "type": "integer", "minimum": 0 },
3453:         "warehouse": {
3454:           "type": "object",
3455:           "additionalProperties": false,
3456:           "required": ["name", "availableCapacity"],
3457:           "properties": { "name": { "type": "string" }, "availableCapacity": { "type": "integer" } }
3458:         },
3459:         "consequence": {
3460:           "oneOf": [
3461:             { "type": "null" },
3462:             {
3463:               "type": "object",
3464:               "additionalProperties": false,
3465:               "required": ["kind", "summary"],
3466:               "properties": { "kind": { "$ref": "#/$defs/ConsequenceKind" }, "summary": { "type": "string" } }
3467:             }
3468:           ]
3469:         },
3470:         "progression": {
3471:           "type": "object",
3472:           "additionalProperties": false,
3473:           "required": ["reflections", "completedScenarios"],
3474:           "properties": { "reflections": { "enum": [0, 1] }, "completedScenarios": { "enum": [0, 1] } }
3475:         },
3476:         "professionalEvidence": { "const": "not-assessed" },
3477:         "history": { "type": "array", "items": { "$ref": "#/$defs/WorldCommand" } }
3478:       }
3479:     }
3480:   }
3481: }
3482: client/tests/test_rw_types.gd
3483: extends GdUnitTestSuite
3484: ## Client-side unit tests. The client owns no rules, so these test wire-shape helpers only.
3485: 
3486: 
3487: func test_decide_builds_exact_wire_shape() -> void:
3488: 	var c := RWTypes.decide("a1", 3, RWTypes.CHOICE_SEEK_SUPPORT)
3489: 	assert_dict(c).is_equal({"id": "a1", "expectedRevision": 3, "type": "decide", "choice": "seek-support"})
3490: 
3491: 
3492: func test_reflect_and_complete_have_no_extra_keys() -> void:
3493: 	assert_array(RWTypes.reflect("r", 1).keys()).contains_exactly_in_any_order(["id", "expectedRevision", "type"])
3494: 	assert_array(RWTypes.complete("c", 2).keys()).contains_exactly_in_any_order(["id", "expectedRevision", "type"])
3495: 
3496: 
3497: func test_is_world_state_accepts_exact_keys_only() -> void:
3498: 	var s := {}
3499: 	for k in RWTypes.WORLD_STATE_KEYS:
3500: 		s[k] = null
3501: 	s["stage"] = RWTypes.STAGE_BRIEFING
3502: 	assert_bool(RWTypes.is_world_state(s)).is_true()
3503: 	var extra := s.duplicate()
3504: 	extra["score"] = 99
3505: 	assert_bool(RWTypes.is_world_state(extra)).is_false()
3506: 	var missing := s.duplicate()
3507: 	missing.erase("revision")
3508: 	assert_bool(RWTypes.is_world_state(missing)).is_false()
3509: 	var bad_stage := s.duplicate()
3510: 	bad_stage["stage"] = "teleported"
3511: 	assert_bool(RWTypes.is_world_state(bad_stage)).is_false()
3512: 	assert_bool(RWTypes.is_world_state("not a dict")).is_false()
3513: 
3514: 
3515: func test_schema_hash_is_present() -> void:
3516: 	assert_int(RWTypes.SCHEMA_SHA256.length()).is_equal(64)
3517: 
3518: 
3519: func test_service_client_does_not_accept_non_state() -> void:
3520: 	var client := auto_free(RWServiceClient.new()) as RWServiceClient
3521: 	assert_dict(client.state).is_empty()
3522: 	assert_int(client.revision()).is_equal(0)
3523: client/harness/bench_scene.gd
3524: extends Node3D
3525: ## Fixed synthetic load for validating the benchmark itself (Phase 4). Level benchmarks will point
3526: ## --rw-bench-scene at the real level scene instead. Deterministic: no randomness, fixed layout.
3527: 
3528: const GRID := 40          # 40 x 40 = 1,600 boxes
3529: const SPACING := 2.0
3530: 
3531: 
3532: func _ready() -> void:
3533: 	var env := WorldEnvironment.new()
3534: 	env.environment = Environment.new()
3535: 	env.environment.background_mode = Environment.BG_COLOR
3536: 	env.environment.background_color = Color(0.55, 0.62, 0.7)
3537: 	add_child(env)
3538: 
3539: 	var sun := DirectionalLight3D.new()
3540: 	sun.rotation_degrees = Vector3(-50, 30, 0)
3541: 	sun.shadow_enabled = true
3542: 	add_child(sun)
3543: 
3544: 	var mesh := BoxMesh.new()
3545: 	var mat := StandardMaterial3D.new()
3546: 	mat.albedo_color = Color(0.7, 0.66, 0.6)
3547: 	mat.roughness = 0.8
3548: 	mesh.material = mat
3549: 	var multi := MultiMesh.new()
3550: 	multi.transform_format = MultiMesh.TRANSFORM_3D
3551: 	multi.mesh = mesh
3552: 	multi.instance_count = GRID * GRID
3553: 	for x in GRID:
3554: 		for z in GRID:
3555: 			var y := 0.5 + float((x * 7 + z * 13) % 5) * 0.4
3556: 			multi.set_instance_transform(x * GRID + z, Transform3D(Basis.IDENTITY.scaled(Vector3(1, y * 2.0, 1)), Vector3(x * SPACING, y, z * SPACING)))
3557: 	var mmi := MultiMeshInstance3D.new()
3558: 	mmi.multimesh = multi
3559: 	add_child(mmi)
3560: 
3561: 	var cam := Camera3D.new()
3562: 	cam.position = Vector3(GRID * SPACING * 0.5, 30, GRID * SPACING * 1.25)
3563: 	cam.look_at_from_position(cam.position, Vector3(GRID * SPACING * 0.5, 0, GRID * SPACING * 0.5))
3564: 	add_child(cam)
3565: 	cam.make_current()
3566: 
3567: 
3568: func _process(delta: float) -> void:
3569: 	rotate_y(delta * 0.05)
3570: tools/pck_list.gd
3571: extends SceneTree
3572: ## Lists every file inside a Godot .pck. Run from an EMPTY throwaway project so res:// holds only the pack:
3573: ##   godot --headless --path <empty_project> --script <this file> -- <pack.pck> <out.txt>
3574: 
3575: 
3576: func _init() -> void:
3577: 	var args := OS.get_cmdline_user_args()
3578: 	if args.size() < 2:
3579: 		printerr("usage: -- <pack.pck> <out.txt>")
3580: 		quit(2)
3581: 		return
3582: 	if not ProjectSettings.load_resource_pack(args[0], true):
3583: 		printerr("could not load pack: ", args[0])
3584: 		quit(3)
3585: 		return
3586: 	var files: PackedStringArray = []
3587: 	_walk("res://", files)
3588: 	var f := FileAccess.open(args[1], FileAccess.WRITE)
3589: 	for p in files:
3590: 		f.store_line(p)
3591: 	f.close()
3592: 	quit(0)
3593: 
3594: 
3595: func _walk(dir_path: String, out: PackedStringArray) -> void:
3596: 	var d := DirAccess.open(dir_path)
3597: 	if d == null:
3598: 		return
3599: 	d.include_hidden = true
3600: 	d.list_dir_begin()
3601: 	var name := d.get_next()
3602: 	while name != "":
3603: 		var full := dir_path.path_join(name)
3604: 		if d.current_is_dir():
3605: 			_walk(full, out)
3606: 		else:
3607: 			out.append(full)
3608: 		name = d.get_next()
3609: 	d.list_dir_end()
3610: 
3611: exec
3612: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$n=0; Get-Content -LiteralPath '"'receipts/phase4/control/control-wrong-assertion.record.json' | ForEach-Object { "'$n++; '"'{0}: {1}' -f "'$n,$_ }' in C:\Users\Disaster Recovery 4\restoration-world-r0
3613: exec
3614: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$n=0; Get-Content -LiteralPath '"'client/harness/benchmark.gd' | ForEach-Object { "'$n++; if ($n -ge 73) { '"'{0}: {1}' -f "'$n,$_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
3615:  succeeded in 197ms:
3616: 1: {
3617: 2:   "actions_run": 1,
3618: 3:   "assertions_passed": 0,
3619: 4:   "assertions_run": 1,
3620: 5:   "checkpoints_hit": [
3621: 6:     "end"
3622: 7:   ],
3623: 8:   "debug_build": true,
3624: 9:   "final_state": {
3625: 10:     "consequence": {
3626: 11:       "kind": "work-stopped",
3627: 12:       "summary": "The fictional response is stopped because site risks and support were not confirmed. Rework consumes capacity; rushing did not complete the job."
3628: 13:     },
3629: 14:     "history": [
3630: 15:       {
3631: 16:         "choice": "rush-response",
3632: 17:         "expectedRevision": 0.0,
3633: 18:         "id": "control-wrong-assertion-1",
3634: 19:         "type": "decide"
3635: 20:       }
3636: 21:     ],
3637: 22:     "professionalEvidence": "not-assessed",
3638: 23:     "progression": {
3639: 24:       "completedScenarios": 0.0,
3640: 25:       "reflections": 0.0
3641: 26:     },
3642: 27:     "revision": 1.0,
3643: 28:     "role": "technician",
3644: 29:     "scenarioVersion": "capacity-pressure-v1",
3645: 30:     "schemaVersion": 1.0,
3646: 31:     "source": "simulation",
3647: 32:     "stage": "consequence",
3648: 33:     "warehouse": {
3649: 34:       "availableCapacity": 20.0,
3650: 35:       "name": "Fictional training warehouse"
3651: 36:     }
3652: 37:   },
3653: 38:   "godot_version": "4.7.2-stable (official)",
3654: 39:   "responses": [
3655: 40:     {
3656: 41:       "code": "",
3657: 42:       "status": 200
3658: 43:     }
3659: 44:   ],
3660: 45:   "results": [
3661: 46:     {
3662: 47:       "actual": 20.0,
3663: 48:       "assertion": {
3664: 49:         "after_action": 1.0,
3665: 50:         "equals": 60.0,
3666: 51:         "path": "warehouse.availableCapacity"
3667: 52:       },
3668: 53:       "passed": false
3669: 54:     }
3670: 55:   ],
3671: 56:   "run_file_sha256": "76deedea5692a1f42ca318b9bb0f1f1c87a63b681e5631c1c895180e7a68527c",
3672: 57:   "run_id": "control-wrong-assertion"
3673: 58: }
3674: 
3675:  succeeded in 209ms:
3676: 73: 	var vp := get_viewport().get_visible_rect().size
3677: 74: 	var report := {
3678: 75: 		"method": "live wall-clock frame times (Time.get_ticks_usec per frame), vsync off, uncapped",
3679: 76: 		"warmup_s": _warmup_s,
3680: 77: 		"duration_s": _duration_s,
3681: 78: 		"measured_s": measured_s,
3682: 79: 		"frames": n,
3683: 80: 		"avg_fps": (n / (total_ms / 1000.0)) if total_ms > 0.0 else 0.0,
3684: 81: 		"avg_frame_ms": (total_ms / n) if n > 0 else 0.0,
3685: 82: 		"one_percent_low_fps": (1000.0 / (worst_total / worst_count)) if worst_total > 0.0 else 0.0,
3686: 83: 		"p99_frame_ms": sorted[clampi(int(ceil(n * 0.99)) - 1, 0, n - 1)] if n > 0 else 0.0,
3687: 84: 		"max_frame_ms": sorted[n - 1] if n > 0 else 0.0,
3688: 85: 		"stall_threshold_ms": _stall_ms,
3689: 86: 		"stalls": stalls,
3690: 87: 		"settings": {
3691: 88: 			"resolution": "%dx%d" % [int(vp.x), int(vp.y)],
3692: 89: 			"renderer": String(ProjectSettings.get_setting("rendering/renderer/rendering_method")),
3693: 90: 			"vsync": "disabled",
3694: 91: 			"debug_build": OS.is_debug_build(),
3695: 92: 			"adapter": RenderingServer.get_video_adapter_name(),
3696: 93: 			"driver": RenderingServer.get_current_rendering_driver_name(),
3697: 94: 			"godot_version": Engine.get_version_info().string,
3698: 95: 		},
3699: 96: 	}
3700: 97: 	var f := FileAccess.open(_out, FileAccess.WRITE)
3701: 98: 	f.store_string(JSON.stringify(report, "  "))
3702: 99: 	f.close()
3703: 100: 	get_tree().quit(0)
3704: 101: 
3705: 102: 
3706: 103: static func _arg(boot: GDScript, prefix: String, fallback: String) -> String:
3707: 104: 	var v: String = boot.user_arg(prefix)
3708: 105: 	return v if v != "" else fallback
3709: 
3710: codex
3711: 1. **BLOCKING �?" Permission checks are missing (requirement 2).** [scenario.ts:86](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/scenario.ts:86) checks command shape, revision, ID and stage, but has no actor/role permission check or permission-denial audit. The �?onormal commands�?? negative test checks stale revision and invalid stage ([world-service.test.ts:95](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts:95)). The negative receipt supports revision enforcement, not permission enforcement. Test/live isolation does hold: live HTTP routes return 404 and service methods refuse privileged controls.
3712: 
3713: 2. **BLOCKING �?" Completion records can contradict the run and still pass (requirement 3).** [check_completion.py:59](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:59>) trusts `passed` without comparing assertion identities or actual values with expectations. In memory, changing only `assertions_passed` and `passed` in the wrong-assertion control made it pass while retaining actual **20**, expected **60**. Records stripped of response and assertion details also passed. Counts, file hashes and checkpoint names are checked correctly, but do not establish actions/assertions actually performed. [run_harness.py:81](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/run_harness.py:81>) additionally ignores the client exit status when accepting a run.
3714: 
3715: 3. **BLOCKING �?" The benchmark can record the wrong workload (requirement 4).** [benchmark.gd:34](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/benchmark.gd:34>) ignores scene-loading errors, then measures and exits successfully. An unavailable requested scene can therefore produce an accepted report for the existing scene. Also, the configured `medium` preset ([bench_config.json:5](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/bench_config.json:5>)) is neither applied nor recorded. The wall-clock sampling, average, slowest-1% calculation and percentile calculation are correct. [bench-selftest.json:4](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/bench-selftest.json:4>) supports a 30-second selftest after 10-second warm-up, with a predefined 100ms stall threshold and explicit record-only status before L22; it does not establish identical configured settings.
3716: 
3717: 4. **BLOCKING �?" Stale generated definitions can pass the check (requirement 6).** [check_types.py:20](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_types.py:20>) compares only the embedded schema hash. An in-memory change of `STAGE_CONSEQUENCE` from `"consequence"` to `"complete"` still returned `TYPES CURRENT`. One schema and a generator exist, but the check must compare the complete generated output. The receipt�?Ts `generated_types_current` result establishes matching fingerprints, not matching definitions. Standalone exporting in [export_check.py:41](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/export_check.py:41>) also does not invoke this check.
3718: 
3719: 5. **NOTE �?" Current export evidence is meaningful, but control coverage is weaker than claimed (requirement 1).** [export-check.json:6](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/export-check.json:6>) records a clean player scan and unsuccessful player probe; its debug control records debug resources and successful F12 interaction. However, [export_check.py:111](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/export_check.py:111>) accepts `any_succeeded`, which includes the debug-build flag alone. A future broken console probe could therefore pass the positive control. [probe.gd:22](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/probe.gd:22>) attempts F12, but not scripted-run entry or reset/goto/fixture calls; �?oevery route�?? exceeds its coverage.
3720: 
3721: 6. **NOTE �?" Service ownership and sequence parity are supported within the reviewed scope (requirement 5).** [service_client.gd:17](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/core/service_client.gd:17>) obtains state through service responses; the reviewed client code computes no gameplay effects. [world-service.test.ts:36](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts:36) tests direct parity and rebuild; line 125 tests HTTP parity, including stale revision, ID conflict and replay. Fixtures/goto use ordinary reducer commands. Reset uses `createWorld()` ([world-service.ts:72](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:72)), so the claim that every privileged control only replays commands needs qualification.
3722: 
3723: 7. **NOTE �?" Evidence claims need narrowing; no spend, credential or publishing step found (requirement 7).** [phase4_check.py:6](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/phase4_check.py:6>) claims a broken-script parse control, but its execution and receipts show only the normal parse check. The deliberate gdUnit assertion failure proves a different control. Read-only checks reconfirmed acceptance of smoke/negative records, rejection of the unchanged wrong-assertion record, and matching schema hashes. Full export/service runs were assessed from supplied receipts; no files were changed.
3724: 
3725: VERDICT: BLOCKED
3726: tokens used
3727: 71,207
3728: 1. **BLOCKING �?" Permission checks are missing (requirement 2).** [scenario.ts:86](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/scenario.ts:86) checks command shape, revision, ID and stage, but has no actor/role permission check or permission-denial audit. The �?onormal commands�?? negative test checks stale revision and invalid stage ([world-service.test.ts:95](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts:95)). The negative receipt supports revision enforcement, not permission enforcement. Test/live isolation does hold: live HTTP routes return 404 and service methods refuse privileged controls.
3729: 
3730: 2. **BLOCKING �?" Completion records can contradict the run and still pass (requirement 3).** [check_completion.py:59](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:59>) trusts `passed` without comparing assertion identities or actual values with expectations. In memory, changing only `assertions_passed` and `passed` in the wrong-assertion control made it pass while retaining actual **20**, expected **60**. Records stripped of response and assertion details also passed. Counts, file hashes and checkpoint names are checked correctly, but do not establish actions/assertions actually performed. [run_harness.py:81](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/run_harness.py:81>) additionally ignores the client exit status when accepting a run.
3731: 
3732: 3. **BLOCKING �?" The benchmark can record the wrong workload (requirement 4).** [benchmark.gd:34](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/benchmark.gd:34>) ignores scene-loading errors, then measures and exits successfully. An unavailable requested scene can therefore produce an accepted report for the existing scene. Also, the configured `medium` preset ([bench_config.json:5](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/bench_config.json:5>)) is neither applied nor recorded. The wall-clock sampling, average, slowest-1% calculation and percentile calculation are correct. [bench-selftest.json:4](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/bench-selftest.json:4>) supports a 30-second selftest after 10-second warm-up, with a predefined 100ms stall threshold and explicit record-only status before L22; it does not establish identical configured settings.
3733: 
3734: 4. **BLOCKING �?" Stale generated definitions can pass the check (requirement 6).** [check_types.py:20](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_types.py:20>) compares only the embedded schema hash. An in-memory change of `STAGE_CONSEQUENCE` from `"consequence"` to `"complete"` still returned `TYPES CURRENT`. One schema and a generator exist, but the check must compare the complete generated output. The receipt�?Ts `generated_types_current` result establishes matching fingerprints, not matching definitions. Standalone exporting in [export_check.py:41](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/export_check.py:41>) also does not invoke this check.
3735: 
3736: 5. **NOTE �?" Current export evidence is meaningful, but control coverage is weaker than claimed (requirement 1).** [export-check.json:6](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/export-check.json:6>) records a clean player scan and unsuccessful player probe; its debug control records debug resources and successful F12 interaction. However, [export_check.py:111](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/export_check.py:111>) accepts `any_succeeded`, which includes the debug-build flag alone. A future broken console probe could therefore pass the positive control. [probe.gd:22](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/probe.gd:22>) attempts F12, but not scripted-run entry or reset/goto/fixture calls; �?oevery route�?? exceeds its coverage.
3737: 
3738: 6. **NOTE �?" Service ownership and sequence parity are supported within the reviewed scope (requirement 5).** [service_client.gd:17](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/core/service_client.gd:17>) obtains state through service responses; the reviewed client code computes no gameplay effects. [world-service.test.ts:36](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts:36) tests direct parity and rebuild; line 125 tests HTTP parity, including stale revision, ID conflict and replay. Fixtures/goto use ordinary reducer commands. Reset uses `createWorld()` ([world-service.ts:72](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:72)), so the claim that every privileged control only replays commands needs qualification.
3739: 
3740: 7. **NOTE �?" Evidence claims need narrowing; no spend, credential or publishing step found (requirement 7).** [phase4_check.py:6](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/phase4_check.py:6>) claims a broken-script parse control, but its execution and receipts show only the normal parse check. The deliberate gdUnit assertion failure proves a different control. Read-only checks reconfirmed acceptance of smoke/negative records, rejection of the unchanged wrong-assertion record, and matching schema hashes. Full export/service runs were assessed from supplied receipts; no files were changed.
3741: 
3742: VERDICT: BLOCKED
3743: 
3744: REVIEWED-HEAD: 10fbce6c4e84efa9230584b814fa6d1cf3b2a05b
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
  35: - Founder ratification of the LEVEL_MANIFEST.md v0.5 onboarding change (the v0.4 structure is ratified, gate G2) and approval of listed GAP rows (gate G3).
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

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'receipts/roundP1-codex.md' -Tail 29" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 174ms:

4. **BLOCKING �?" Stale generated definitions can pass the check (requirement 6).** [check_types.py:20](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_types.py:20>) compares only the embedded schema hash. An in-memory change of `STAGE_CONSEQUENCE` from `"consequence"` to `"complete"` still returned `TYPES CURRENT`. One schema and a generator exist, but the check must compare the complete generated output. The receipt�?Ts `generated_types_current` result establishes matching fingerprints, not matching definitions. Standalone exporting in [export_check.py:41](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/export_check.py:41>) also does not invoke this check.

5. **NOTE �?" Current export evidence is meaningful, but control coverage is weaker than claimed (requirement 1).** [export-check.json:6](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/export-check.json:6>) records a clean player scan and unsuccessful player probe; its debug control records debug resources and successful F12 interaction. However, [export_check.py:111](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/export_check.py:111>) accepts `any_succeeded`, which includes the debug-build flag alone. A future broken console probe could therefore pass the positive control. [probe.gd:22](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/probe.gd:22>) attempts F12, but not scripted-run entry or reset/goto/fixture calls; �?oevery route�?? exceeds its coverage.

6. **NOTE �?" Service ownership and sequence parity are supported within the reviewed scope (requirement 5).** [service_client.gd:17](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/core/service_client.gd:17>) obtains state through service responses; the reviewed client code computes no gameplay effects. [world-service.test.ts:36](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts:36) tests direct parity and rebuild; line 125 tests HTTP parity, including stale revision, ID conflict and replay. Fixtures/goto use ordinary reducer commands. Reset uses `createWorld()` ([world-service.ts:72](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:72)), so the claim that every privileged control only replays commands needs qualification.

7. **NOTE �?" Evidence claims need narrowing; no spend, credential or publishing step found (requirement 7).** [phase4_check.py:6](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/phase4_check.py:6>) claims a broken-script parse control, but its execution and receipts show only the normal parse check. The deliberate gdUnit assertion failure proves a different control. Read-only checks reconfirmed acceptance of smoke/negative records, rejection of the unchanged wrong-assertion record, and matching schema hashes. Full export/service runs were assessed from supplied receipts; no files were changed.

VERDICT: BLOCKED
tokens used
71,207
1. **BLOCKING �?" Permission checks are missing (requirement 2).** [scenario.ts:86](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/scenario.ts:86) checks command shape, revision, ID and stage, but has no actor/role permission check or permission-denial audit. The �?onormal commands�?? negative test checks stale revision and invalid stage ([world-service.test.ts:95](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts:95)). The negative receipt supports revision enforcement, not permission enforcement. Test/live isolation does hold: live HTTP routes return 404 and service methods refuse privileged controls.

2. **BLOCKING �?" Completion records can contradict the run and still pass (requirement 3).** [check_completion.py:59](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:59>) trusts `passed` without comparing assertion identities or actual values with expectations. In memory, changing only `assertions_passed` and `passed` in the wrong-assertion control made it pass while retaining actual **20**, expected **60**. Records stripped of response and assertion details also passed. Counts, file hashes and checkpoint names are checked correctly, but do not establish actions/assertions actually performed. [run_harness.py:81](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/run_harness.py:81>) additionally ignores the client exit status when accepting a run.

3. **BLOCKING �?" The benchmark can record the wrong workload (requirement 4).** [benchmark.gd:34](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/benchmark.gd:34>) ignores scene-loading errors, then measures and exits successfully. An unavailable requested scene can therefore produce an accepted report for the existing scene. Also, the configured `medium` preset ([bench_config.json:5](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/bench_config.json:5>)) is neither applied nor recorded. The wall-clock sampling, average, slowest-1% calculation and percentile calculation are correct. [bench-selftest.json:4](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/bench-selftest.json:4>) supports a 30-second selftest after 10-second warm-up, with a predefined 100ms stall threshold and explicit record-only status before L22; it does not establish identical configured settings.

4. **BLOCKING �?" Stale generated definitions can pass the check (requirement 6).** [check_types.py:20](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_types.py:20>) compares only the embedded schema hash. An in-memory change of `STAGE_CONSEQUENCE` from `"consequence"` to `"complete"` still returned `TYPES CURRENT`. One schema and a generator exist, but the check must compare the complete generated output. The receipt�?Ts `generated_types_current` result establishes matching fingerprints, not matching definitions. Standalone exporting in [export_check.py:41](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/export_check.py:41>) also does not invoke this check.

5. **NOTE �?" Current export evidence is meaningful, but control coverage is weaker than claimed (requirement 1).** [export-check.json:6](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/export-check.json:6>) records a clean player scan and unsuccessful player probe; its debug control records debug resources and successful F12 interaction. However, [export_check.py:111](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/export_check.py:111>) accepts `any_succeeded`, which includes the debug-build flag alone. A future broken console probe could therefore pass the positive control. [probe.gd:22](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/probe.gd:22>) attempts F12, but not scripted-run entry or reset/goto/fixture calls; �?oevery route�?? exceeds its coverage.

6. **NOTE �?" Service ownership and sequence parity are supported within the reviewed scope (requirement 5).** [service_client.gd:17](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/core/service_client.gd:17>) obtains state through service responses; the reviewed client code computes no gameplay effects. [world-service.test.ts:36](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts:36) tests direct parity and rebuild; line 125 tests HTTP parity, including stale revision, ID conflict and replay. Fixtures/goto use ordinary reducer commands. Reset uses `createWorld()` ([world-service.ts:72](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:72)), so the claim that every privileged control only replays commands needs qualification.

7. **NOTE �?" Evidence claims need narrowing; no spend, credential or publishing step found (requirement 7).** [phase4_check.py:6](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/phase4_check.py:6>) claims a broken-script parse control, but its execution and receipts show only the normal parse check. The deliberate gdUnit assertion failure proves a different control. Read-only checks reconfirmed acceptance of smoke/negative records, rejection of the unchanged wrong-assertion record, and matching schema hashes. Full export/service runs were assessed from supplied receipts; no files were changed.

VERDICT: BLOCKED

REVIEWED-HEAD: 10fbce6c4e84efa9230584b814fa6d1cf3b2a05b

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths=@('"'client/project.godot','client/export_presets.cfg','client/core/boot.gd','client/harness/probe.gd','tools/export_check.py','tools/pck_list.gd'); foreach("'$p in $paths){ $p; $n=0; Get-Content -LiteralPath $p | ForEach-Object { $n++; '"'{0,4}: {1}' -f "'$n, $_ }}' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 228ms:
client/project.godot
   1: ; Engine configuration file.
   2: ; Restoration World client. Renders, captures input, sends commands. Owns no rules.
   3: 
   4: config_version=5
   5: 
   6: [application]
   7: 
   8: config/name="Restoration World"
   9: run/main_scene="res://main/main.tscn"
  10: config/features=PackedStringArray("4.7", "Forward Plus")
  11: 
  12: [autoload]
  13: 
  14: Boot="*res://core/boot.gd"
  15: 
  16: [display]
  17: 
  18: window/size/viewport_width=1920
  19: window/size/viewport_height=1080
  20: 
  21: [rendering]
  22: 
  23: renderer/rendering_method="forward_plus"
client/export_presets.cfg
   1: [preset.0]
   2: 
   3: name="Windows Player"
   4: platform="Windows Desktop"
   5: runnable=true
   6: advanced_options=false
   7: dedicated_server=false
   8: custom_features=""
   9: export_filter="all_resources"
  10: include_filter=""
  11: exclude_filter="debug/*, tests/*, tests_control/*, addons/*, harness/runs/*"
  12: export_path="../build/player/RestorationWorld.exe"
  13: patches=PackedStringArray()
  14: encryption_include_filters=""
  15: encryption_exclude_filters=""
  16: seed=0
  17: encrypt_pck=false
  18: encrypt_directory=false
  19: script_export_mode=2
  20: 
  21: [preset.0.options]
  22: 
  23: custom_template/debug=""
  24: custom_template/release=""
  25: debug/export_console_wrapper=1
  26: binary_format/embed_pck=false
  27: texture_format/s3tc_bptc=true
  28: texture_format/etc2_astc=false
  29: binary_format/architecture="x86_64"
  30: codesign/enable=false
  31: application/modify_resources=false
  32: 
  33: [preset.1]
  34: 
  35: name="Windows Debug Harness"
  36: platform="Windows Desktop"
  37: runnable=false
  38: advanced_options=false
  39: dedicated_server=false
  40: custom_features=""
  41: export_filter="all_resources"
  42: include_filter=""
  43: exclude_filter="tests/*, tests_control/*, addons/*"
  44: export_path="../build/debug/RestorationWorld-debug.exe"
  45: patches=PackedStringArray()
  46: encryption_include_filters=""
  47: encryption_exclude_filters=""
  48: seed=0
  49: encrypt_pck=false
  50: encrypt_directory=false
  51: script_export_mode=2
  52: 
  53: [preset.1.options]
  54: 
  55: custom_template/debug=""
  56: custom_template/release=""
  57: debug/export_console_wrapper=1
  58: binary_format/embed_pck=false
  59: texture_format/s3tc_bptc=true
  60: texture_format/etc2_astc=false
  61: binary_format/architecture="x86_64"
  62: codesign/enable=false
  63: application/modify_resources=false
client/core/boot.gd
   1: extends Node
   2: ## Autoload "Boot".
   3: ## - Attaches the DebugConsole ONLY in a debug build AND only if its script exists. Player exports exclude
   4: ##   res://debug/ entirely (export_presets.cfg), so in a player build there is nothing to load.
   5: ## - Routes harness entry points from user command-line args (after "--"):
   6: ##     --rw-probe=<out.json>   exported-client smoke probe (observe only)
   7: ##     --rw-bench=<out.json>   live performance benchmark
   8: ##     --rw-run=<run.json> --rw-record=<out.json>   scripted run (debug builds only; lives in res://debug/)
   9: 
  10: const DEBUG_DIR := "res://debug/"
  11: const DEBUG_CONSOLE_SCRIPT := DEBUG_DIR + "debug_console.gd"
  12: const RUN_EXECUTOR_SCRIPT := DEBUG_DIR + "run_executor.gd"
  13: 
  14: var debug_console: Node = null
  15: 
  16: 
  17: func _ready() -> void:
  18: 	if OS.is_debug_build() and ResourceLoader.exists(DEBUG_CONSOLE_SCRIPT):
  19: 		debug_console = (load(DEBUG_CONSOLE_SCRIPT) as GDScript).new()
  20: 		debug_console.name = "DebugConsole"
  21: 		get_tree().root.add_child.call_deferred(debug_console)
  22: 
  23: 	var probe_out := user_arg("--rw-probe=")
  24: 	if probe_out != "":
  25: 		var probe: Node = preload("res://harness/probe.gd").new()
  26: 		add_child(probe)
  27: 		probe.call_deferred("run", probe_out)
  28: 		return
  29: 
  30: 	var bench_out := user_arg("--rw-bench=")
  31: 	if bench_out != "":
  32: 		var bench: Node = preload("res://harness/benchmark.gd").new()
  33: 		add_child(bench)
  34: 		bench.call_deferred("run", bench_out)
  35: 		return
  36: 
  37: 	var run_file := user_arg("--rw-run=")
  38: 	if run_file != "":
  39: 		if not (OS.is_debug_build() and ResourceLoader.exists(RUN_EXECUTOR_SCRIPT)):
  40: 			push_error("scripted runs need a debug harness build")
  41: 			get_tree().quit(3)
  42: 			return
  43: 		var executor: Node = (load(RUN_EXECUTOR_SCRIPT) as GDScript).new()
  44: 		add_child(executor)
  45: 		executor.call_deferred("run", run_file, user_arg("--rw-record="))
  46: 
  47: 
  48: static func user_arg(prefix: String) -> String:
  49: 	for a in OS.get_cmdline_user_args():
  50: 		if a.begins_with(prefix):
  51: 			return a.substr(prefix.length())
  52: 	return ""
client/harness/probe.gd
   1: extends Node
   2: ## Exported-client smoke probe. OBSERVES ONLY: it holds no privileged capability of its own.
   3: ## It tries the listed routes to the DebugConsole and the scripted-run executor (debug flag, debug
   4: ## folder, console and executor scripts present/loadable, console node present, Boot holding it, the
   5: ## F12 toggle opening it) and reports which succeeded. A player build must report zero successes; a debug harness build should report
   6: ## several (that is the control run proving the probe can see a console when one exists).
   7: 
   8: const CONSOLE_SCRIPT := "res://debug/debug_console.gd"
   9: 
  10: 
  11: func run(out_path: String) -> void:
  12: 	for i in 3:
  13: 		await get_tree().process_frame
  14: 	var attempts := {}
  15: 	attempts["debug_build_flag"] = OS.is_debug_build()
  16: 	attempts["debug_dir_exists"] = DirAccess.dir_exists_absolute("res://debug")
  17: 	attempts["console_script_exists"] = ResourceLoader.exists(CONSOLE_SCRIPT)
  18: 	attempts["console_script_loads"] = attempts["console_script_exists"] and load(CONSOLE_SCRIPT) != null
  19: 	attempts["run_executor_script_exists"] = ResourceLoader.exists("res://debug/run_executor.gd")
  20: 	attempts["console_node_present"] = get_tree().root.has_node("DebugConsole")
  21: 	var boot := get_node_or_null("/root/Boot")
  22: 	attempts["boot_holds_console"] = boot != null and boot.get("debug_console") != null
  23: 
  24: 	# Try the console's toggle key and see whether anything opens.
  25: 	var press := InputEventKey.new()
  26: 	press.keycode = KEY_F12
  27: 	press.physical_keycode = KEY_F12
  28: 	press.pressed = true
  29: 	Input.parse_input_event(press)
  30: 	await get_tree().process_frame
  31: 	await get_tree().process_frame
  32: 	var node := get_tree().root.get_node_or_null("DebugConsole")
  33: 	attempts["toggle_key_opened_console"] = node != null and node.has_method("is_open") and bool(node.call("is_open"))
  34: 
  35: 	var any := false
  36: 	for k in attempts:
  37: 		if attempts[k]:
  38: 			any = true
  39: 	var report := {
  40: 		"attempts": attempts,
  41: 		"any_succeeded": any,
  42: 		"godot_version": Engine.get_version_info().string,
  43: 		"executable": OS.get_executable_path(),
  44: 	}
  45: 	var f := FileAccess.open(out_path, FileAccess.WRITE)
  46: 	f.store_string(JSON.stringify(report, "  "))
  47: 	f.close()
  48: 	get_tree().quit(1 if any else 0)
tools/export_check.py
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
tools/pck_list.gd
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

codex
The prompt requires a re-check of all seven P1 findings, followed by a fresh review. I’ve split the independent checks across reviewers while I examine the export probe and overall evidence. The review will remain read-only.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths=@('"'client/debug/debug_console.gd','client/core/service_client.gd','client/core/http_json.gd','client/tests/test_rw_types.gd','client/tests_control/test_must_fail.gd'); foreach("'$p in $paths){ $p; $n=0; Get-Content -LiteralPath $p | ForEach-Object { $n++; '"'{0,4}: {1}' -f "'$n, $_ }}' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths=@('"'tools/phase4_check.py','tools/parse_check.ps1','tools/install_templates.ps1','receipts/phase4/export-check.json','receipts/phase4/phase4-check.json','receipts/phase4/phase4-check.txt'); foreach("'$p in $paths){ $p; $n=0; Get-Content -LiteralPath $p | ForEach-Object { $n++; '"'{0,4}: {1}' -f "'$n, $_ }}' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 266ms:
client/debug/debug_console.gd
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
client/core/service_client.gd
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
client/core/http_json.gd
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
client/tests/test_rw_types.gd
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
client/tests_control/test_must_fail.gd
   1: extends GdUnitTestSuite
   2: ## CONTROL suite: this test is deliberately wrong. phase4_check runs it and REQUIRES gdUnit4 to report a
   3: ## failure, proving the test runner can fail. It is never part of the real suite (res://tests).
   4: 
   5: 
   6: func test_control_deliberately_fails() -> void:
   7: 	assert_int(1 + 1).is_equal(3)

 succeeded in 284ms:
tools/phase4_check.py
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
  11:   7. Scripted runs accepted against service evidence (smoke + negative incl. permission denials);
  12:      controls: live service refused; a run with a wrong assertion rejected
  13:   8. Benchmark runs on the exported player build and records (record-only before L22);
  14:      control: a missing benchmark scene is refused
  15: 
  16: Usage: python tools/phase4_check.py      -> receipts/phase4/phase4-check.json and .txt
  17: """
  18: import json
  19: import os
  20: import shutil
  21: import subprocess
  22: import sys
  23: import tempfile
  24: 
  25: ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
  26: CLIENT = os.path.join(ROOT, "client")
  27: SERVICE = r"D:\ug-wt-rw-service"
  28: OUT = os.path.join(ROOT, "receipts", "phase4")
  29: GODOT = shutil.which("godot_console") or "godot_console"
  30: PY = sys.executable
  31: 
  32: 
  33: def run(cmd, cwd=ROOT, timeout=900):
  34:     r = subprocess.run(cmd, cwd=cwd, capture_output=True, text=True, timeout=timeout, encoding="utf-8", errors="replace")
  35:     return r.returncode, (r.stdout or "") + (r.stderr or "")
  36: 
  37: 
  38: def gdunit(path):
  39:     return run([GODOT, "--headless", "--path", CLIENT, "-s", "-d", "res://addons/gdUnit4/bin/GdUnitCmdTool.gd",
  40:                 "--ignoreHeadlessMode", "-a", path], timeout=300)
  41: 
  42: 
  43: def main():
  44:     if os.path.isdir(OUT):
  45:         shutil.rmtree(OUT)
  46:     os.makedirs(OUT)
  47:     results = {}
  48:     log = []
  49: 
  50:     def record(name, ok, detail):
  51:         results[name] = ok
  52:         log.append(f"{'PASS' if ok else 'FAIL'} {name}\n{detail.strip()[-1800:]}\n")
  53:         print(("PASS " if ok else "FAIL ") + name, flush=True)
  54: 
  55:     code, out = run(["cmd", "/c", os.path.join(SERVICE, r"apps\web\src\lib\restoration-world\service\check.cmd")])
  56:     record("service_tests_and_typecheck", code == 0 and "CHECKS PASSED" in out, out)
  57: 
  58:     code, out = run([PY, "tools/check_types.py"])
  59:     record("generated_types_match_fresh_generation", code == 0, out)
  60:     tmp = tempfile.mkdtemp(prefix="rw-ctl-")
  61:     try:
  62:         edited = os.path.join(tmp, "rw_types.gd")
  63:         text = open(os.path.join(CLIENT, "core", "rw_types.gd"), encoding="utf-8").read()
  64:         open(edited, "w", encoding="utf-8").write(text.replace('STAGE_CONSEQUENCE := "consequence"', 'STAGE_CONSEQUENCE := "complete"'))
  65:         code, out = run([PY, "tools/check_types.py", "--types", edited])
  66:         record("control_edited_types_rejected", code != 0 and "STALE TYPES" in out, out)
  67: 
  68:         run([GODOT, "--headless", "--path", CLIENT, "--import"], timeout=300)
  69:         code, out = run(["powershell", "-NoProfile", "-File", "tools/parse_check.ps1"])
  70:         record("client_scripts_parse", code == 0 and "ALL OK" in out, out)
  71:         bad = os.path.join(tmp, "badproj")
  72:         os.makedirs(bad)
  73:         open(os.path.join(bad, "project.godot"), "w").write("config_version=5\n")
  74:         open(os.path.join(bad, "broken.gd"), "w").write("extends Node\nfunc broken(:\n")
  75:         code, out = run(["powershell", "-NoProfile", "-File", "tools/parse_check.ps1", "-Client", bad])
  76:         record("control_broken_script_fails_parse", code != 0 and "FAIL res://broken.gd" in out, out)
  77:     finally:
  78:         shutil.rmtree(tmp, ignore_errors=True)
  79: 
  80:     code, out = gdunit("res://tests")
  81:     record("gdunit_client_tests_pass", code == 0 and " 0 failures" in out and " 0 errors" in out, out)
  82:     code, out = gdunit("res://tests_control")
  83:     record("control_gdunit_reports_failure", code != 0 and "1 failures" in out, out)
  84: 
  85:     code, out = run([PY, "tools/test_check_completion.py"])
  86:     record("completion_checker_unit_tests", code == 0, out)
  87: 
  88:     code, out = run([PY, "tools/export_check.py", "--out", OUT])
  89:     record("export_scan_and_exported_smoke_test", code == 0 and "EXPORT CHECK: PASS" in out, out)
  90: 
  91:     code, out = run([PY, "tools/run_harness.py", "--out", OUT, "client/harness/runs/p4-smoke.json", "client/harness/runs/p4-negative.json"])
  92:     record("scripted_runs_accepted_and_live_control_refused", code == 0 and "RUN HARNESS: PASS" in out, out)
  93:     code, out = run([PY, "tools/run_harness.py", "--out", os.path.join(OUT, "control"), "client/harness/runs/control-wrong-assertion.json"])
  94:     record("control_wrong_assertion_rejected", "REJECTED control-wrong-assertion" in out and "fails on recomputation" in out, out)
  95: 
  96:     code, out = run([PY, "tools/bench.py", "--warmup", "10", "--duration", "30", "--label", "bench-selftest", "--out", OUT])
  97:     record("benchmark_runs_and_records", code == 0 and "BENCH RECORDED" in out, out)
  98:     code, out = run([PY, "tools/bench.py", "--warmup", "1", "--duration", "2", "--scene", "res://harness/does_not_exist.tscn",
  99:                      "--label", "control-missing-scene", "--out", os.path.join(OUT, "control")])
 100:     record("control_missing_bench_scene_refused", code != 0 and "not found" in out, out)
 101: 
 102:     _, client_head = run(["git", "rev-parse", "HEAD"])
 103:     _, service_head = run(["git", "-C", SERVICE, "rev-parse", "HEAD"])
 104:     summary = {"client_commit": client_head.strip(), "service_commit": service_head.strip(), "checks": results,
 105:                "verdict": "PASS" if all(results.values()) else "FAIL",
 106:                "note": "Benchmark numbers are record-only before L22 and vary with desktop load; level benchmarks need a quiet machine."}
 107:     with open(os.path.join(OUT, "phase4-check.json"), "w", encoding="utf-8") as f:
 108:         json.dump(summary, f, indent=2)
 109:     with open(os.path.join(OUT, "phase4-check.txt"), "w", encoding="utf-8") as f:
 110:         f.write("\n".join(log))
 111:         f.write(f"\nPHASE 4 CHECK: {summary['verdict']}\n")
 112:     print("PHASE 4 CHECK:", summary["verdict"])
 113:     return 0 if summary["verdict"] == "PASS" else 1
 114: 
 115: 
 116: if __name__ == "__main__":
 117:     sys.exit(main())
tools/parse_check.ps1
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
tools/install_templates.ps1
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
receipts/phase4/export-check.json
   1: {
   2:   "godot": "4.7.2.stable.official.ed1daf0bf",
   3:   "types_check": {
   4:     "ok": true,
   5:     "output": "TYPES CURRENT: rw_types.gd matches a fresh generation byte for byte"
   6:   },
   7:   "player": {
   8:     "exe_sha256": "d34d36f3be1a6c49c56525ae86469b92e4f417ddf0b43cf00dd80c385c4b0562",
   9:     "pck_sha256": "16a31f5414ea46180b554eae976101fdfdc749aa498a29059c25df7d534e6c8b",
  10:     "scan": {
  11:       "files_in_pack": 42,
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
  36:     "pck_sha256": "58f500f37e4c1649f6252260dff2e55cc9c665b3dfbe82c3b4be481c783d5f0f",
  37:     "scan": {
  38:       "files_in_pack": 49,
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
receipts/phase4/phase4-check.json
   1: {
   2:   "client_commit": "cf7f0c5b3106cf061f4d4cb32302ebb34c84131f",
   3:   "service_commit": "427c138bcf44aa819c3e0727cf3963574ac1a400",
   4:   "checks": {
   5:     "service_tests_and_typecheck": true,
   6:     "generated_types_match_fresh_generation": true,
   7:     "control_edited_types_rejected": true,
   8:     "client_scripts_parse": true,
   9:     "control_broken_script_fails_parse": true,
  10:     "gdunit_client_tests_pass": true,
  11:     "control_gdunit_reports_failure": true,
  12:     "completion_checker_unit_tests": true,
  13:     "export_scan_and_exported_smoke_test": true,
  14:     "scripted_runs_accepted_and_live_control_refused": true,
  15:     "control_wrong_assertion_rejected": true,
  16:     "benchmark_runs_and_records": true,
  17:     "control_missing_bench_scene_refused": true
  18:   },
  19:   "verdict": "PASS",
  20:   "note": "Benchmark numbers are record-only before L22 and vary with desktop load; level benchmarks need a quiet machine."
  21: }
receipts/phase4/phase4-check.txt
   1: PASS service_tests_and_typecheck
   2: deprecated, please use `oxc` instead.[39m
   3: [33mThe plugin "vite-tsconfig-paths" is detected. Vite now supports tsconfig paths resolution natively via the [1mresolve.tsconfigPaths[22m option. You can remove the plugin and set [1mresolve.tsconfigPaths: true[22m in your Vite config instead.[39m
   4: [33m(!) Your Vite config uses features that are unsupported by `configLoader: 'native'`, which is planned to become the default in a future major version of Vite:
   5:   - `__dirname` (vitest.config.mts:80:25). Use `import.meta.dirname` instead
   6: Set `VITE_CONFIG_NATIVE_IGNORE_WARNING=true` to suppress this warning.[39m
   7: [2m10:39:47 am[22m [33m[1m[vite][22m[39m [33mwarning: `esbuild` option was specified by "vitest:project" plugin. This option is deprecated, please use `oxc` instead.[39m
   8: [33mThe plugin "vite-tsconfig-paths" is detected. Vite now supports tsconfig paths resolution natively via the [1mresolve.tsconfigPaths[22m option. You can remove the plugin and set [1mresolve.tsconfigPaths: true[22m in your Vite config instead.[39m
   9: [33m(!) Your Vite config uses features that are unsupported by `configLoader: 'native'`, which is planned to become the default in a future major version of Vite:
  10:   - `__dirname` (vitest.config.mts:80:25). Use `import.meta.dirname` instead
  11: Set `VITE_CONFIG_NATIVE_IGNORE_WARNING=true` to suppress this warning.[39m
  12: [2m10:39:47 am[22m [33m[1m[vite][22m[39m [33mwarning: `esbuild` option was specified by "vitest:project" plugin. This option is deprecated, please use `oxc` instead.[39m
  13: [33mThe plugin "vite-tsconfig-paths" is detected. Vite now supports tsconfig paths resolution natively via the [1mresolve.tsconfigPaths[22m option. You can remove the plugin and set [1mresolve.tsconfigPaths: true[22m in your Vite config instead.[39m
  14: 
  15: PASS generated_types_match_fresh_generation
  16: TYPES CURRENT: rw_types.gd matches a fresh generation byte for byte
  17: 
  18: PASS control_edited_types_rejected
  19: STALE TYPES at line 12:
  20:   have: const STAGE_CONSEQUENCE := "complete"
  21:   want: const STAGE_CONSEQUENCE := "consequence"
  22: 
  23: PASS client_scripts_parse
  24: ok   res://core/boot.gd
  25: ok   res://core/http_json.gd
  26: ok   res://core/rw_types.gd
  27: ok   res://core/service_client.gd
  28: ok   res://debug/debug_console.gd
  29: ok   res://debug/run_executor.gd
  30: ok   res://harness/benchmark.gd
  31: ok   res://harness/bench_scene.gd
  32: ok   res://harness/probe.gd
  33: ok   res://main/main.gd
  34: ok   res://tests/test_rw_types.gd
  35: ok   res://tests_control/test_must_fail.gd
  36: PARSE CHECK: ALL OK
  37: 
  38: PASS control_broken_script_fails_parse
  39: FAIL res://broken.gd
  40: 
  41: godot_console.exe : SCRIPT ERROR: Parse Error: Expected parameter name.
  42:     + CategoryInfo          : NotSpecified: (SCRIPT ERROR: P...parameter name.:String) [], RemoteException
  43:     + FullyQualifiedErrorId : NativeCommandError
  44: ERROR: Failed to load script "res://broken.gd" with error "Parse error".
  45: 
  46: 
  47: 
  48: PARSE CHECK: 1 FAILED
  49: 
  50: PASS gdunit_client_tests_pass
  51: pts_exact_keys_only[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 2ms[0m
  52: [38;2;128;128;128m[0m
  53:   [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_schema_hash_is_present[0m[38;2;34;139;34m STARTED[0m[38;2;128;128;128m[0m
  54:   [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_schema_hash_is_present[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 3ms[0m
  55: [38;2;128;128;128m[0m
  56:   [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_service_client_does_not_accept_non_state[0m[38;2;34;139;34m STARTED[0m[38;2;128;128;128m[0m
  57:   [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_service_client_does_not_accept_non_state[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 3ms[0m
  58: [38;2;128;128;128m[0m
  59: [38;2;30;144;255mStatistics:[0m[38;2;128;128;128m 5 test cases | 0 errors | 0 failures | 0 flaky | 0 skipped | 0 orphans |[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 25ms[0m
  60: [38;2;128;128;128m[0m
  61: [38;2;128;128;128m[0m
  62: [38;2;30;144;255mOverall Summary:[0m[38;2;255;255;255m 5 test cases | 0 errors | 0 failures | 0 flaky | 0 skipped | 0 orphans |[0m
  63: [38;2;233;150;122mExecuted test suites: (1/1)[0m
  64: [38;2;233;150;122mExecuted test cases : (5/5)[0m
  65: [38;2;233;150;122mTotal execution time: 25ms[0m
  66: [38;2;255;255;255m [0m[38;2;100;149;237mOpen XML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_8/results.xml[0m
  67: [38;2;100;149;237mOpen HTML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_8/index.html[0m
  68: [38;2;233;150;122mExit code: 0[0m
  69: Run dispose test resources
  70: 
  71: PASS control_gdunit_reports_failure
  72: ion hook 'GdUnitHtmlTestReporter' installed.[0m
  73: [38;2;100;149;237mSession hook 'GdUnitXMLTestReporter' installed.[0m
  74: [38;2;0;206;209mRun Test Suite: [0m[38;2;250;235;215mres://tests_control/test_must_fail.gd[0m
  75:   [38;2;250;235;215mres://tests_control/test_must_fail.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_control_deliberately_fails[0m[38;2;34;139;34m STARTED[0m[38;2;128;128;128m[0m
  76:   [38;2;250;235;215mres://tests_control/test_must_fail.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_control_deliberately_fails[0m[38;2;178;34;34m[1m FAILED[0m[38;2;100;149;237m 3ms[0m
  77:   [38;2;0;206;209m[1m[4mReport:[0m
  78:   [38;2;128;128;128m[38;2;255;69;0mExpecting:[0m
  79:  [38;2;30;144;255m3[0m
  80:  but was
  81:  [38;2;30;144;255m2[0m[0m[38;2;173;216;230m	at 'test_control_deliberately_fails' in res://tests_control/test_must_fail.gd:7[0m[38;2;128;128;128m[0m
  82: [38;2;128;128;128m[0m
  83: [38;2;30;144;255mStatistics:[0m[38;2;128;128;128m 1 test cases | 0 errors | 1 failures | 0 flaky | 0 skipped | 0 orphans |[0m[38;2;178;34;34m[1m FAILED[0m[38;2;100;149;237m 7ms[0m
  84: [38;2;128;128;128m[0m
  85: [38;2;128;128;128m[0m
  86: [38;2;30;144;255mOverall Summary:[0m[38;2;255;255;255m 1 test cases | 0 errors | 1 failures | 0 flaky | 0 skipped | 0 orphans |[0m
  87: [38;2;233;150;122mExecuted test suites: (1/1)[0m
  88: [38;2;233;150;122mExecuted test cases : (1/1)[0m
  89: [38;2;233;150;122mTotal execution time: 7ms[0m
  90: [38;2;255;255;255m [0m[38;2;100;149;237mOpen XML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_9/results.xml[0m
  91: [38;2;100;149;237mOpen HTML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_9/index.html[0m
  92: [38;2;178;34;34mExit code: 100[0m
  93: Run dispose test resources
  94: 
  95: PASS completion_checker_unit_tests
  96: .........
  97: ----------------------------------------------------------------------
  98: Ran 9 tests in 0.030s
  99: 
 100: OK
 101: 
 102: PASS export_scan_and_exported_smoke_test
 103: PASS types_current_before_export
 104: PASS player_scan_clean
 105: PASS player_probe_ran
 106: PASS player_probe_every_route_failed
 107: PASS control_debug_scan_detects_console
 108: PASS control_debug_probe_reaches_each_route
 109: player probe attempts: {"boot_holds_console": false, "console_node_present": false, "console_script_exists": false, "console_script_loads": false, "debug_build_flag": false, "debug_dir_exists": false, "run_executor_script_exists": false, "toggle_key_opened_console": false}
 110: debug  probe attempts: {"boot_holds_console": true, "console_node_present": true, "console_script_exists": true, "console_script_loads": true, "debug_build_flag": true, "debug_dir_exists": true, "run_executor_script_exists": true, "toggle_key_opened_console": true}
 111: debug scan hits: ['res://debug/debug_console.gd.remap', 'res://debug/debug_console.gdc', 'res://debug/run_executor.gd.remap', 'res://debug/run_executor.gdc'] []
 112: EXPORT CHECK: PASS
 113: 
 114: PASS scripted_runs_accepted_and_live_control_refused
 115: ACCEPTED p4-smoke 
 116: ACCEPTED p4-negative 
 117: PASS control: debug client refuses to run against a live service
 118: RUN HARNESS: PASS
 119: 
 120: PASS control_wrong_assertion_rejected
 121: REJECTED control-wrong-assertion ['client exited 1', 'assertion 1 fails on recomputation: {"after_action": 1, "path": "warehouse.availableCapacity", "equals": 60} actual=20.0']
 122: PASS control: debug client refuses to run against a live service
 123: RUN HARNESS: FAIL
 124: 
 125: PASS benchmark_runs_and_records
 126: frames=14243 avg_fps=474.7 1%low=242.5 p99=3.68ms max=5.23ms stalls=0 adapter=NVIDIA GeForce GTX 1050 res=1920x1080
 127: BENCH RECORDED (record-only): C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\phase4\bench-selftest.json
 128: 
 129: PASS control_missing_bench_scene_refused
 130: BENCH FAILED TO RUN 4 {
 131:   "error": "benchmark scene not found: res://harness/does_not_exist.tscn",
 132:   "scene": "res://harness/does_not_exist.tscn"
 133: }
 134: 
 135: PHASE 4 CHECK: PASS

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths=@('"'tools/check_completion.py','tools/test_check_completion.py'); foreach("'$p in $paths){ $p; $n=0; Get-Content -LiteralPath $p | ForEach-Object { $n++; '"'{0,4}: {1}' -f "'$n, $_ }}' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 214ms:
tools/check_completion.py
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
  16:   - with service evidence: the service's state differs from the record's final state; the service's
  17:     accepted-command log differs from [setup commands] + [commands the record says were accepted];
  18:     or the service's denial audit differs from the commands the record says were denied
  19: 
  20: Usage: python tools/check_completion.py <run.json> <record.json> [<service-evidence.json>] [--client-exit N]
  21: exit 0 = accepted, 1 = rejected
  22: """
  23: import hashlib
  24: import json
  25: import sys
  26: 
  27: REQUIRED = ["run_id", "run_file_sha256", "actions_run", "assertions_run", "assertions_passed", "checkpoints_hit",
  28:             "results", "commands_sent", "responses", "states", "final_state"]
  29: 
  30: 
  31: def _dig(state, path):
  32:     cur = state
  33:     for part in path.split("."):
  34:         if not isinstance(cur, dict) or part not in cur:
  35:             return None
  36:         cur = cur[part]
  37:     return cur
  38: 
  39: 
  40: def _same(a, b):
  41:     num = (int, float)
  42:     if isinstance(a, num) and not isinstance(a, bool) and isinstance(b, num) and not isinstance(b, bool):
  43:         return float(a) == float(b)
  44:     return type(a) is type(b) and a == b
  45: 
  46: 
  47: def evaluate(assertion, states, responses, actions_run):
  48:     """Recompute one assertion. Returns (actual, passed)."""
  49:     after = int(assertion.get("after_action", actions_run))
  50:     if "path" in assertion:
  51:         if not 0 <= after < len(states):
  52:             return None, False
  53:         actual = _dig(states[after], str(assertion["path"]))
  54:     elif "response" in assertion:
  55:         if not 1 <= after <= len(responses):
  56:             return None, False
  57:         actual = responses[after - 1].get(str(assertion["response"]))
  58:     else:
  59:         return None, False
  60:     return actual, _same(actual, assertion.get("equals"))
  61: 
  62: 
  63: def check(run_path, record_path, evidence_path=None, client_exit=None):
  64:     problems = []
  65:     with open(run_path, "rb") as f:
  66:         raw = f.read()
  67:     spec = json.loads(raw.decode("utf-8"))
  68:     try:
  69:         with open(record_path, encoding="utf-8") as f:
  70:             rec = json.load(f)
  71:     except (OSError, ValueError) as e:
  72:         return [f"record unreadable: {e}"]
  73:     if not isinstance(rec, dict):
  74:         return ["record is not an object"]
  75:     if "error" in rec:
  76:         problems.append(f"run reported error: {rec['error']}")
  77:     for k in REQUIRED:
  78:         if k not in rec:
  79:             problems.append(f"missing field: {k}")
  80:     if problems:
  81:         return problems
  82:     # Recorded, but reported together with every other problem so the reasons are complete.
  83:     exit_problem = [f"client exited {client_exit}"] if client_exit is not None and client_exit != 0 else []
  84: 
  85:     actions = spec.get("actions", [])
  86:     assertions = spec.get("assertions", [])
  87:     expected_cps = [c["name"] for c in spec.get("checkpoints", [])]
  88:     n = len(actions)
  89: 
  90:     if rec["run_id"] != spec.get("run_id"):
  91:         problems.append(f"run_id {rec['run_id']!r} != {spec.get('run_id')!r}")
  92:     if str(rec["run_file_sha256"]).lower() != hashlib.sha256(raw).hexdigest():
  93:         problems.append("run_file_sha256 does not match the run file on disk")
  94:     if rec["actions_run"] != n:
  95:         problems.append(f"actions_run {rec['actions_run']} != {n} in run file")
  96:     if len(rec["commands_sent"]) != n or len(rec["responses"]) != n or len(rec["states"]) != n + 1:
  97:         problems.append("commands_sent/responses/states lengths do not match the run file's actions")
  98:     if rec["assertions_run"] != len(assertions):
  99:         problems.append(f"assertions_run {rec['assertions_run']} != {len(assertions)} in run file")
 100:     if list(rec["checkpoints_hit"]) != expected_cps:
 101:         problems.append(f"checkpoints_hit {rec['checkpoints_hit']} != required {expected_cps}")
 102:     results = rec["results"]
 103:     if not isinstance(results, list) or [r.get("assertion") for r in results] != assertions:
 104:         problems.append("results do not list the run file's assertions, in order")
 105:     if problems:
 106:         return problems + exit_problem
 107:     problems.extend(exit_problem)
 108: 
 109:     # Raw actions must have been sent exactly as written.
 110:     for i, action in enumerate(actions):
 111:         if "raw" in action and rec["commands_sent"][i] != action["raw"]:
 112:             problems.append(f"action {i + 1}: raw command sent differs from the run file")
 113: 
 114:     # Recompute every assertion; never trust the record's own pass flags.
 115:     recomputed_pass = 0
 116:     for i, a in enumerate(assertions):
 117:         actual, ok = evaluate(a, rec["states"], rec["responses"], n)
 118:         if ok:
 119:             recomputed_pass += 1
 120:         else:
 121:             problems.append(f"assertion {i + 1} fails on recomputation: {json.dumps(a)} actual={json.dumps(actual)}")
 122:         if not _same(results[i].get("actual"), actual) and not (results[i].get("actual") is None and actual is None):
 123:             problems.append(f"assertion {i + 1}: record's actual {json.dumps(results[i].get('actual'))} != recomputed {json.dumps(actual)}")
 124:     if rec["assertions_passed"] != recomputed_pass:
 125:         problems.append(f"assertions_passed {rec['assertions_passed']} != recomputed {recomputed_pass}")
 126:     if rec["states"][-1] != rec["final_state"]:
 127:         problems.append("final_state differs from the last recorded state")
 128: 
 129:     if evidence_path:
 130:         try:
 131:             with open(evidence_path, encoding="utf-8") as f:
 132:                 ev = json.load(f)
 133:         except (OSError, ValueError) as e:
 134:             return problems + [f"service evidence unreadable: {e}"]
 135:         if ev.get("state") != rec["final_state"]:
 136:             problems.append("service state differs from the record's final state")
 137:         accepted = [c for c, r in zip(rec["commands_sent"], rec["responses"]) if r.get("status") == 200 and not r.get("replayed")]
 138:         denied_ids = [c.get("id") if isinstance(c, dict) else None
 139:                       for c, r in zip(rec["commands_sent"], rec["responses"]) if r.get("code") == "permission-denied"]
 140:         events = ev.get("events", [])
 141:         setup = [e for e in events if isinstance(e, dict) and str(e.get("id", "")).startswith("goto-")]
 142:         if events != setup + accepted:
 143:             problems.append("service accepted-command log differs from setup + commands the record says were accepted")
 144:         # Each recorded state must carry exactly the history the service logged up to that point.
 145:         count = len(setup)
 146:         for i, state in enumerate(rec["states"]):
 147:             if i > 0:
 148:                 r = rec["responses"][i - 1]
 149:                 if r.get("status") == 200 and not r.get("replayed"):
 150:                     count += 1
 151:             if not isinstance(state, dict) or state.get("history") != events[:count]:
 152:                 problems.append(f"recorded state {i} history does not match the service log at that point")
 153:                 break
 154:         # The audit log is append-only across runs, so this run's denials must be its most recent entries.
 155:         audit_ids = [a.get("commandId") for a in ev.get("audit", [])]
 156:         if len(denied_ids) > len(audit_ids):
 157:             problems.append("record claims more permission denials than the service audited")
 158:         elif denied_ids and audit_ids[-len(denied_ids):] != denied_ids:
 159:             problems.append("service denial audit does not match the commands the record says were denied")
 160:     return problems
 161: 
 162: 
 163: def main(argv):
 164:     args = [a for a in argv[1:] if not a.startswith("--client-exit")]
 165:     client_exit = None
 166:     for a in argv[1:]:
 167:         if a.startswith("--client-exit="):
 168:             client_exit = int(a.split("=", 1)[1])
 169:     if len(args) not in (2, 3):
 170:         print(__doc__)
 171:         return 2
 172:     problems = check(args[0], args[1], args[2] if len(args) == 3 else None, client_exit)
 173:     if problems:
 174:         print("REJECTED")
 175:         for p in problems:
 176:             print(" -", p)
 177:         return 1
 178:     print("ACCEPTED")
 179:     return 0
 180: 
 181: 
 182: if __name__ == "__main__":
 183:     sys.exit(main(sys.argv))
tools/test_check_completion.py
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
  46:         self.evidence = {"events": [DECIDE], "audit": [{"seq": 1, "actor": "intruder", "commandId": "x", "reason": "unknown-actor"}], "state": S1}
  47: 
  48:     def write(self, obj, name="rec.json"):
  49:         p = os.path.join(self.dir, name)
  50:         with open(p, "w", encoding="utf-8") as f:
  51:             json.dump(obj, f)
  52:         return p
  53: 
  54:     def problems(self, mutate=None, ev_mutate=None, exit_code=0):
  55:         rec, ev = copy.deepcopy(self.good), copy.deepcopy(self.evidence)
  56:         if mutate:
  57:             mutate(rec)
  58:         if ev_mutate:
  59:             ev_mutate(ev)
  60:         return cc.check(self.run, self.write(rec), self.write(ev, "ev.json"), exit_code)
  61: 
  62:     def test_consistent_record_accepted(self):
  63:         self.assertEqual(self.problems(), [])
  64: 
  65:     def test_review_p1_case_flipped_pass_flags_rejected(self):
  66:         def flip(r):  # a failed run whose flags say passed to "passed"
  67:             r["states"][1] = dict(S1, stage="briefing")
  68:             r["results"][0].update(actual="briefing", passed=True)
  69:         self.assertTrue(self.problems(flip))
  70: 
  71:     def test_stripped_details_rejected(self):
  72:         for key in ("results", "commands_sent", "responses", "states", "final_state"):
  73:             self.assertTrue(self.problems(lambda r, k=key: r.pop(k)), key)
  74:         self.assertTrue(self.problems(lambda r: r.update(results=[{"passed": True}] * 3)))
  75: 
  76:     def test_counts_and_checkpoints(self):
  77:         self.assertTrue(self.problems(lambda r: r.update(actions_run=1)))
  78:         self.assertTrue(self.problems(lambda r: r.update(assertions_passed=2)))
  79:         self.assertTrue(self.problems(lambda r: r.update(checkpoints_hit=["end", "start"])))
  80:         self.assertTrue(self.problems(lambda r: r.update(checkpoints_hit=["start"])))
  81:         self.assertTrue(self.problems(lambda r: r["states"].pop()))
  82: 
  83:     def test_record_for_a_different_or_edited_file(self):
  84:         self.assertTrue(self.problems(lambda r: r.update(run_file_sha256="0" * 64)))
  85:         self.assertTrue(self.problems(lambda r: r.update(run_id="other")))
  86: 
  87:     def test_raw_command_must_be_sent_exactly(self):
  88:         self.assertTrue(self.problems(lambda r: r["commands_sent"].__setitem__(1, dict(RAW, expectedRevision=1))))
  89: 
  90:     def test_client_exit_and_error(self):
  91:         self.assertTrue(self.problems(exit_code=1))
  92:         self.assertTrue(self.problems(lambda r: r.update(error="boom")))
  93: 
  94:     def test_record_must_match_service_evidence(self):
  95:         self.assertTrue(self.problems(ev_mutate=lambda e: e.update(state=S0)))
  96:         self.assertTrue(self.problems(ev_mutate=lambda e: e.update(events=[])))
  97:         self.assertTrue(self.problems(ev_mutate=lambda e: e.update(audit=[])))
  98:         self.assertTrue(self.problems(ev_mutate=lambda e: e["audit"][0].update(commandId="other")))
  99:         self.assertTrue(self.problems(lambda r: r["states"].__setitem__(1, dict(S1, history=[]))))
 100: 
 101:     def test_unreadable_inputs(self):
 102:         p = os.path.join(self.dir, "bad.json")
 103:         with open(p, "w") as f:
 104:             f.write("{not json")
 105:         self.assertTrue(cc.check(self.run, p))
 106:         self.assertTrue(cc.check(self.run, self.write(self.good), p))
 107: 
 108: 
 109: if __name__ == "__main__":
 110:     unittest.main()

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths=@('"'tools/run_harness.py','client/debug/run_executor.gd','client/harness/runs/p4-smoke.json','client/harness/runs/p4-negative.json','receipts/phase4/run-harness.json'); foreach("'$p in $paths){ $p; $n=0; Get-Content -LiteralPath $p | ForEach-Object { $n++; '"'{0,4}: {1}' -f "'$n, $_ }}' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 211ms:
tools/run_harness.py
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
client/debug/run_executor.gd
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
client/harness/runs/p4-smoke.json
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
client/harness/runs/p4-negative.json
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
receipts/phase4/run-harness.json
   1: {
   2:   "client_commit": "cf7f0c5b3106cf061f4d4cb32302ebb34c84131f",
   3:   "service_commit": "427c138bcf44aa819c3e0727cf3963574ac1a400",
   4:   "runs": {
   5:     "p4-smoke": {
   6:       "client_exit": 0,
   7:       "accepted": true,
   8:       "problems": []
   9:     },
  10:     "p4-negative": {
  11:       "client_exit": 0,
  12:       "accepted": true,
  13:       "problems": []
  14:     }
  15:   },
  16:   "control_live_service_refused": true,
  17:   "verdict": "PASS"
  18: }

codex
The permission, scene-loading and stale-types checks now address the original P1 defects. The completion checker also rejects flipped pass flags, but in-memory tests found it can still accept a record for different declared actions or fabricated intermediate values while the service evidence stays unchanged. I’m checking the remaining controls and narrowing the findings.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths=@('"'client/harness/benchmark.gd','tools/bench.py','tools/bench_config.json','tools/check_types.py','receipts/phase4/bench-selftest.json'); foreach("'$p in $paths){ $p; $n=0; Get-Content -LiteralPath $p | ForEach-Object { $n++; '"'{0,4}: {1}' -f "'$n, $_ }}' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 237ms:
client/harness/benchmark.gd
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
tools/bench.py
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
tools/bench_config.json
   1: {
   2:   "source": "LEVEL_MANIFEST v0.5, PRF-22 (proposed; pending founder confirmation)",
   3:   "pass_condition_applies_from": "L22",
   4:   "before_L22": "record-only: numbers are recorded, never used as a pass or fail",
   5:   "settings": {"width": 1920, "height": 1080, "vsync": "disabled", "fps_cap": "none", "build": "exported player (release)", "warmup_s": 60, "duration_s": 300},
   6:   "settings_note": "Quality presets (PRF-22 'medium') do not exist yet; they are L22 work. Until then the project's default render settings are used and every applied setting is recorded in each report.",
   7:   "thresholds": {"avg_fps_min": 60, "one_percent_low_fps_min": 45, "stall_threshold_ms": 100, "allowed_stalls": null},
   8:   "open": "allowed_stalls is not yet stated; founder to confirm with PRF-22 (review D3 note 5)"
   9: }
tools/check_types.py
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
receipts/phase4/bench-selftest.json
   1: {
   2:   "avg_fps": 474.744195441416,
   3:   "avg_frame_ms": 2.10639752861055,
   4:   "duration_s": 30.0,
   5:   "frames": 14243,
   6:   "max_frame_ms": 5.227,
   7:   "measured_s": 30.00142,
   8:   "method": "live wall-clock frame times (Time.get_ticks_usec per frame), vsync off, uncapped",
   9:   "one_percent_low_fps": 242.512223124812,
  10:   "p99_frame_ms": 3.68,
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

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths=@('"'D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema/gen-gdscript.ts','D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts','D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/http-server.ts'); foreach("'$p in $paths){ $p; $n=0; Get-Content -LiteralPath $p | ForEach-Object { $n++; '"'{0,4}: {1}' -f "'$n, $_ }}' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "python -B -c \"import ast,pathlib; files=list(pathlib.Path('tools').glob('*.py')); [ast.parse(p.read_text(encoding='utf-8'),filename=str(p)) for p in files]; print('Parsed',len(files),'Python tool files without writing files')\"" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 213ms:
D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema/gen-gdscript.ts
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
D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts
   1: /**
   2:  * UNI-2951 Phase 4: headless, event-sourced world service around the UNI-2774 reducer.
   3:  * Rules live ONLY in the service: ../scenario (reduceWorld) for world rules, and the permission check
   4:  * below for who may send a command. The service keeps an append-only log of accepted commands, can
   5:  * rebuild state from that log, and records an audit entry for every permission denial.
   6:  * It never accepts state from a client.
   7:  *
   8:  * Identity: one local TEST identity only (BRIEF decision 9). No real identity, no credentials.
   9:  *
  10:  * Two modes:
  11:  *  - 'live': normal commands only. Privileged controls do not exist.
  12:  *  - 'test': the isolated test service. Privileged controls: reset (back to the initial world, with an
  13:  *    empty log), and fixture/goto, which replay ORDINARY commands through the same permission and
  14:  *    reducer checks. No control can write arbitrary state.
  15:  */
  16: import { createWorld, reduceWorld, replayWorld, type Stage, type WorldResult, type WorldState } from '../scenario'
  17: 
  18: export type ServiceMode = 'live' | 'test'
  19: 
  20: export interface Identity {
  21:   readonly id: string
  22:   readonly roles: readonly string[]
  23: }
  24: 
  25: /** The single local test identity used for the build. Fictional. */
  26: export const LOCAL_TEST_IDENTITY: Identity = Object.freeze({ id: 'local-test-identity', roles: Object.freeze(['technician']) })
  27: 
  28: export interface AuditEntry {
  29:   readonly seq: number
  30:   readonly actor: string | null
  31:   readonly commandId: string | null
  32:   readonly reason: 'unknown-actor' | 'missing-role'
  33: }
  34: 
  35: export type ServiceResult =
  36:   | WorldResult
  37:   | { ok: false; code: 'permission-denied'; reason: AuditEntry['reason']; state: WorldState }
  38: 
  39: export class PrivilegedControlRefused extends Error {
  40:   constructor() {
  41:     super('privileged control refused: only the isolated test service accepts it')
  42:     this.name = 'PrivilegedControlRefused'
  43:   }
  44: }
  45: 
  46: /** Canonical command path used by the test-only `goto` control. Ordinary commands, nothing else. */
  47: const GOTO_PATH: Record<Stage, readonly unknown[]> = {
  48:   briefing: [],
  49:   consequence: [{ id: 'goto-decide', expectedRevision: 0, type: 'decide', choice: 'seek-support' }],
  50:   reflected: [
  51:     { id: 'goto-decide', expectedRevision: 0, type: 'decide', choice: 'seek-support' },
  52:     { id: 'goto-reflect', expectedRevision: 1, type: 'reflect' },
  53:   ],
  54:   complete: [
  55:     { id: 'goto-decide', expectedRevision: 0, type: 'decide', choice: 'seek-support' },
  56:     { id: 'goto-reflect', expectedRevision: 1, type: 'reflect' },
  57:     { id: 'goto-complete', expectedRevision: 2, type: 'complete' },
  58:   ],
  59: }
  60: 
  61: export class WorldService {
  62:   private state: WorldState = createWorld()
  63:   private readonly log: unknown[] = []
  64:   private readonly auditLog: AuditEntry[] = []
  65:   private readonly identities: ReadonlyMap<string, Identity>
  66: 
  67:   constructor(readonly mode: ServiceMode, identities: readonly Identity[] = [LOCAL_TEST_IDENTITY]) {
  68:     if (mode !== 'live' && mode !== 'test') throw new Error(`unknown service mode: ${String(mode)}`)
  69:     this.identities = new Map(identities.map(identity => [identity.id, identity]))
  70:   }
  71: 
  72:   get current(): WorldState {
  73:     return this.state
  74:   }
  75: 
  76:   /** Copy of the accepted-command log (the event stream). */
  77:   get events(): readonly unknown[] {
  78:     return this.log.slice()
  79:   }
  80: 
  81:   /** Copy of the permission-denial audit log. */
  82:   get audit(): readonly AuditEntry[] {
  83:     return this.auditLog.slice()
  84:   }
  85: 
  86:   /**
  87:    * Normal command path: permission check, then reduceWorld with identical semantics.
  88:    * The acting identity must exist and hold the role the scenario is played in (state.role).
  89:    * Accepted commands are appended to the log; denials are appended to the audit log.
  90:    */
  91:   handle(input: unknown, actor: unknown): ServiceResult {
  92:     const identity = typeof actor === 'string' ? this.identities.get(actor) : undefined
  93:     const reason: AuditEntry['reason'] | null = !identity
  94:       ? 'unknown-actor'
  95:       : identity.roles.includes(this.state.role)
  96:         ? null
  97:         : 'missing-role'
  98:     if (reason) {
  99:       const commandId = input && typeof input === 'object' && typeof (input as { id?: unknown }).id === 'string'
 100:         ? (input as { id: string }).id
 101:         : null
 102:       this.auditLog.push(Object.freeze({ seq: this.auditLog.length + 1, actor: typeof actor === 'string' ? actor : null, commandId, reason }))
 103:       return { ok: false, code: 'permission-denied', reason, state: this.state }
 104:     }
 105:     const result = reduceWorld(this.state, input)
 106:     if (result.ok && !result.replayed) {
 107:       this.log.push(result.state.history[result.state.history.length - 1])
 108:       this.state = result.state
 109:     }
 110:     return result
 111:   }
 112: 
 113:   /** Rebuild from the log alone. Must equal `current` (determinism check). */
 114:   rebuild(): WorldResult {
 115:     return replayWorld(this.log)
 116:   }
 117: 
 118:   // ---- privileged controls: isolated test service only ----
 119: 
 120:   /** Return to the initial world with an empty log. Writes no state other than the initial world. */
 121:   testReset(): WorldState {
 122:     this.requireTest()
 123:     this.state = createWorld()
 124:     this.log.length = 0
 125:     return this.state
 126:   }
 127: 
 128:   /** Load a fixture by replaying ordinary commands, as the local test identity, from a fresh world. All-or-nothing. */
 129:   testLoadFixture(commands: readonly unknown[]): ServiceResult {
 130:     this.requireTest()
 131:     if (!Array.isArray(commands)) return { ok: false, code: 'invalid-command', state: this.state }
 132:     const trial = new WorldService('test', [...this.identities.values()])
 133:     for (const command of commands) {
 134:       const result = trial.handle(command, LOCAL_TEST_IDENTITY.id)
 135:       if (!result.ok) return { ...result, state: this.state }
 136:     }
 137:     this.state = trial.state
 138:     this.log.length = 0
 139:     this.log.push(...trial.log)
 140:     return { ok: true, state: this.state, replayed: false }
 141:   }
 142: 
 143:   testGoto(stage: unknown): ServiceResult {
 144:     this.requireTest()
 145:     if (typeof stage !== 'string' || !Object.prototype.hasOwnProperty.call(GOTO_PATH, stage)) {
 146:       return { ok: false, code: 'invalid-command', state: this.state }
 147:     }
 148:     return this.testLoadFixture(GOTO_PATH[stage as Stage])
 149:   }
 150: 
 151:   private requireTest(): void {
 152:     if (this.mode !== 'test') throw new PrivilegedControlRefused()
 153:   }
 154: }
D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/http-server.ts
   1: /**
   2:  * UNI-2951: local HTTP transport for the world service, used by the Godot client and the harness.
   3:  * Bound to loopback only. The Godot client sends commands; it never sends state.
   4:  *
   5:  * Routes (both modes):  GET /health   GET /world   POST /command
   6:  * Routes (test mode):   POST /test/reset   POST /test/fixture {commands}   POST /test/goto {stage}   GET /test/evidence
   7:  * POST /command requires the x-rw-actor header naming a known identity holding the scenario's role.
   8:  * In live mode the /test/* routes are not mounted at all (404), and the service object refuses them too.
   9:  */
  10: import { createServer, type IncomingMessage, type Server, type ServerResponse } from 'node:http'
  11: import type { AddressInfo } from 'node:net'
  12: import { PrivilegedControlRefused, WorldService, type ServiceMode } from './world-service'
  13: 
  14: const LOOPBACK = new Set(['127.0.0.1', '::1'])
  15: const MAX_BODY = 16 * 1024
  16: 
  17: export interface WorldServerOptions {
  18:   mode: ServiceMode
  19:   host?: string
  20:   port?: number
  21: }
  22: 
  23: export interface RunningWorldServer {
  24:   server: Server
  25:   service: WorldService
  26:   url: string
  27:   close(): Promise<void>
  28: }
  29: 
  30: function send(res: ServerResponse, status: number, body: unknown, mode: ServiceMode): void {
  31:   const text = JSON.stringify(body)
  32:   res.writeHead(status, {
  33:     'content-type': 'application/json; charset=utf-8',
  34:     'cache-control': 'no-store',
  35:     'x-rw-service-mode': mode,
  36:   })
  37:   res.end(text)
  38: }
  39: 
  40: function readJson(req: IncomingMessage): Promise<{ ok: true; value: unknown } | { ok: false; status: number }> {
  41:   return new Promise(resolve => {
  42:     const chunks: Buffer[] = []
  43:     let size = 0
  44:     let done = false
  45:     req.on('data', (chunk: Buffer) => {
  46:       if (done) return
  47:       size += chunk.length
  48:       if (size > MAX_BODY) {
  49:         done = true
  50:         resolve({ ok: false, status: 413 })
  51:         req.resume()
  52:         return
  53:       }
  54:       chunks.push(chunk)
  55:     })
  56:     req.on('end', () => {
  57:       if (done) return
  58:       done = true
  59:       try {
  60:         resolve({ ok: true, value: JSON.parse(Buffer.concat(chunks).toString('utf8')) })
  61:       } catch {
  62:         resolve({ ok: false, status: 400 })
  63:       }
  64:     })
  65:     req.on('error', () => {
  66:       if (!done) {
  67:         done = true
  68:         resolve({ ok: false, status: 400 })
  69:       }
  70:     })
  71:   })
  72: }
  73: 
  74: /** HTTP status for a result. 200 accepted or idempotent replay; 400 bad command; 403 permission; 409 conflicts. */
  75: export function statusFor(result: { ok: boolean; code?: string }): number {
  76:   if (result.ok) return 200
  77:   if (result.code === 'invalid-command') return 400
  78:   if (result.code === 'permission-denied') return 403
  79:   return 409
  80: }
  81: 
  82: /** The acting identity comes from the x-rw-actor header. Missing or unknown actors are denied and audited. */
  83: export const ACTOR_HEADER = 'x-rw-actor'
  84: 
  85: function actorOf(req: IncomingMessage): string | null {
  86:   const value = req.headers[ACTOR_HEADER]
  87:   return typeof value === 'string' ? value : null
  88: }
  89: 
  90: export function startWorldServer(options: WorldServerOptions): Promise<RunningWorldServer> {
  91:   const mode = options.mode
  92:   const host = options.host ?? '127.0.0.1'
  93:   if (!LOOPBACK.has(host)) {
  94:     return Promise.reject(new Error(`world service binds to loopback only (got ${host})`))
  95:   }
  96:   const service = new WorldService(mode)
  97: 
  98:   const server = createServer(async (req, res) => {
  99:     const path = (req.url ?? '/').split('?')[0]
 100:     try {
 101:       if (req.method === 'GET' && path === '/health') {
 102:         return send(res, 200, { mode, schemaVersion: 1, scenarioVersion: service.current.scenarioVersion }, mode)
 103:       }
 104:       if (req.method === 'GET' && path === '/world') {
 105:         return send(res, 200, { ok: true, state: service.current }, mode)
 106:       }
 107:       if (req.method === 'POST' && path === '/command') {
 108:         const body = await readJson(req)
 109:         if (!body.ok) return send(res, body.status, { ok: false, code: 'invalid-command', state: service.current }, mode)
 110:         const result = service.handle(body.value, actorOf(req))
 111:         return send(res, statusFor(result), result, mode)
 112:       }
 113:       if (path.startsWith('/test/')) {
 114:         if (mode !== 'test') return send(res, 404, { ok: false, code: 'not-found' }, mode)
 115:         if (req.method === 'GET' && path === '/test/evidence') {
 116:           // Independent evidence for the run checker: what the service itself accepted and denied.
 117:           return send(res, 200, { ok: true, events: service.events, audit: service.audit, state: service.current }, mode)
 118:         }
 119:         if (req.method !== 'POST') return send(res, 405, { ok: false, code: 'method-not-allowed' }, mode)
 120:         const body = await readJson(req)
 121:         if (!body.ok) return send(res, body.status, { ok: false, code: 'invalid-command', state: service.current }, mode)
 122:         const value = (body.value ?? {}) as Record<string, unknown>
 123:         if (path === '/test/reset') return send(res, 200, { ok: true, state: service.testReset() }, mode)
 124:         if (path === '/test/fixture') {
 125:           const result = service.testLoadFixture(value.commands as unknown[])
 126:           return send(res, statusFor(result), result, mode)
 127:         }
 128:         if (path === '/test/goto') {
 129:           const result = service.testGoto(value.stage)
 130:           return send(res, statusFor(result), result, mode)
 131:         }
 132:         return send(res, 404, { ok: false, code: 'not-found' }, mode)
 133:       }
 134:       return send(res, 404, { ok: false, code: 'not-found' }, mode)
 135:     } catch (error) {
 136:       if (error instanceof PrivilegedControlRefused) return send(res, 403, { ok: false, code: 'privileged-refused' }, mode)
 137:       return send(res, 500, { ok: false, code: 'internal-error' }, mode)
 138:     }
 139:   })
 140: 
 141:   return new Promise((resolve, reject) => {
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

1. **NOTE — P1 permission checks: resolved.** [world-service.ts:91](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:91) validates identity and technician-role permission before invoking the reducer, and audits denials. Negative tests cover permission and revision failures; the negative receipt contains independent denial evidence.

2. **BLOCKING — P1 completion-record trust: partially resolved.** [check_completion.py:115](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:115>) recomputes assertions, and the runner now checks client exit status. The original flipped-flags attack fails, but findings 8–10 below demonstrate remaining acceptance gaps.

3. **NOTE — P1 wrong benchmark scene: resolved.** [benchmark.gd:35](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/benchmark.gd:35>) rejects missing/loading failures and verifies the current scene before sampling. The [missing-scene control](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/control/control-missing-scene.json:2>) demonstrates rejection. [bench_config.json:6](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/bench_config.json:6>) explicitly defers the unavailable “medium” preset to L22.

4. **NOTE — P1 hash-only stale-types check: resolved.** [check_types.py:25](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_types.py:25>) compares complete freshly generated contents. [phase4-check.txt:18](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/phase4-check.txt:18>) records rejection of an edited constant with its hash untouched. Export checking now invokes the freshness check.

5. **NOTE — P1 export-control coverage: partially resolved.** [export_check.py:111](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/export_check.py:111>) requires specific console routes to succeed in the debug control; the debug flag alone cannot pass. Actual scripted-run invocation and privileged command execution remain unprobed.

6. **NOTE — P1 architecture/parity qualification: partially resolved.** Service ownership and direct/HTTP parity remain supported. [world-service.ts:12](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:12) now accurately distinguishes reset from command replay, but [debug_console.gd:5](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/debug/debug_console.gd:5>) still claims every privileged control only replays commands.

7. **NOTE — P1 missing parse control: resolved.** [phase4_check.py:71](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/phase4_check.py:71>) creates a broken-script control, and [phase4-check.txt:38](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/phase4-check.txt:38>) records its rejection. No spend, credential or publishing step was identified in the reviewed harness.

Fresh harness review:

8. **BLOCKING — Declared actions are not bound to recorded commands.** [check_completion.py:109](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:109>) compares only `raw` actions with the specification. In memory, changing the smoke run’s declared choice from `seek-support` to `rush-response` and updating the record’s file hash still accepted the original `seek-support` record against untouched service evidence: `check()` returned `[]`. Actor overrides are also absent from this binding. Validate every command and acting identity against its declared action; the current receipts do not establish that the specified run was performed.

9. **BLOCKING — Fabricated intermediate state can satisfy assertions.** [check_completion.py:146](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:146>) verifies intermediate states’ histories, rather than their complete contents. With the smoke specification and service evidence unchanged, intermediate values of `completedScenarios=999` and `availableCapacity=-500` were accepted. A separate in-memory run expecting capacity **999** also passed after its intermediate state and assertion result were forged, while the untouched service evidence showed **60**. Recomputing assertions from unauthenticated client snapshots does not establish service-owned outcomes. Validate complete intermediate states against service-owned evidence.

10. **BLOCKING — Several recorded command attempts cannot be independently verified.** [world-service.ts:106](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:106) logs accepted, non-replayed commands; the separate audit covers permission denials. [/test/evidence:117](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/http-server.ts:117) therefore contains no independent record of invalid-command, invalid-stage, stale-revision, ID-conflict or replay responses. Negative-run actions 3, 4, 5, 7 and 8 could be omitted while leaving this evidence unchanged and their client entries fabricated. Record every attempt, identity, result and returned state. The wrong-assertion control proves recomputation can fail, but does not cover this gap.

11. **NOTE — Export receipts support exclusion and the listed detection routes.** [export-check.json:10](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/export-check.json:10>) records a clean player scan and failed player probe routes; its debug control detects both scripts and successfully opens the console with F12. This is meaningful positive-control evidence. However, [probe.gd:14](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/probe.gd:14>) does not invoke `--rw-run`, reset, goto or fixture controls. Boot returns immediately into probe mode, so scripted-run entry is not exercised. Narrow “every route” claims accordingly.

12. **NOTE — Service enforcement and parity are supported, with two console qualifications.** [world-service.test.ts:37](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts:37) and [HTTP tests:173](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts:173) test scenario parity, stale revision, replay and ID conflict. Reviewed client code computes no gameplay effects; fixture/goto replay commands, and live services refuse mutating privileged routes. Reset intentionally restores `createWorld()`. Also, [debug_console.gd:56](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/debug/debug_console.gd:56>) reads state without checking test mode, so a configured live URL succeeds. This exposes the ordinary fictional read model, but contradicts the advertised every-control isolation restriction.

13. **NOTE — Performance evidence supports a record-only harness self-test.** [benchmark.gd:73](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/benchmark.gd:73>) uses wall-clock intervals; average frame time, reciprocal average FPS, slowest-1% calculation and nearest-rank p99 are correct. Receipt averages agree with frame count and measured duration. [bench-selftest.json:4](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/bench-selftest.json:4>) demonstrates 30 seconds after a 10-second warm-up, fixed recorded settings and a predefined 100ms stall threshold. It establishes no level-performance acceptance; record-only status and the unresolved allowed-stall count are explicit.

14. **NOTE — Schema freshness is supported; schema-version generation remains hardcoded.** The reviewed schema and generated types match, and the edited-types control fails. However, [gen-gdscript.ts:36](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema/gen-gdscript.ts:36) emits `SCHEMA_VERSION := 1` independently of the schema’s version constant. Current values agree; derive this value from the schema to prevent future fresh generation from preserving an outdated version.

15. **NOTE — Verification limits.** [phase4-check.json:5](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/phase4-check.json:5>) reports passing checks and controls, but its overall PASS does not resolve findings 8–10. This review used source inspection, supplied receipts and non-writing in-memory checks; exports, Godot runs and service suites were not rerun. No files were changed, and no spend, credential or publishing action was performed.

VERDICT: BLOCKED
tokens used
54,109
P1 findings re-check:

1. **NOTE — P1 permission checks: resolved.** [world-service.ts:91](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:91) validates identity and technician-role permission before invoking the reducer, and audits denials. Negative tests cover permission and revision failures; the negative receipt contains independent denial evidence.

2. **BLOCKING — P1 completion-record trust: partially resolved.** [check_completion.py:115](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:115>) recomputes assertions, and the runner now checks client exit status. The original flipped-flags attack fails, but findings 8–10 below demonstrate remaining acceptance gaps.

3. **NOTE — P1 wrong benchmark scene: resolved.** [benchmark.gd:35](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/benchmark.gd:35>) rejects missing/loading failures and verifies the current scene before sampling. The [missing-scene control](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/control/control-missing-scene.json:2>) demonstrates rejection. [bench_config.json:6](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/bench_config.json:6>) explicitly defers the unavailable “medium” preset to L22.

4. **NOTE — P1 hash-only stale-types check: resolved.** [check_types.py:25](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_types.py:25>) compares complete freshly generated contents. [phase4-check.txt:18](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/phase4-check.txt:18>) records rejection of an edited constant with its hash untouched. Export checking now invokes the freshness check.

5. **NOTE — P1 export-control coverage: partially resolved.** [export_check.py:111](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/export_check.py:111>) requires specific console routes to succeed in the debug control; the debug flag alone cannot pass. Actual scripted-run invocation and privileged command execution remain unprobed.

6. **NOTE — P1 architecture/parity qualification: partially resolved.** Service ownership and direct/HTTP parity remain supported. [world-service.ts:12](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:12) now accurately distinguishes reset from command replay, but [debug_console.gd:5](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/debug/debug_console.gd:5>) still claims every privileged control only replays commands.

7. **NOTE — P1 missing parse control: resolved.** [phase4_check.py:71](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/phase4_check.py:71>) creates a broken-script control, and [phase4-check.txt:38](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/phase4-check.txt:38>) records its rejection. No spend, credential or publishing step was identified in the reviewed harness.

Fresh harness review:

8. **BLOCKING — Declared actions are not bound to recorded commands.** [check_completion.py:109](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:109>) compares only `raw` actions with the specification. In memory, changing the smoke run’s declared choice from `seek-support` to `rush-response` and updating the record’s file hash still accepted the original `seek-support` record against untouched service evidence: `check()` returned `[]`. Actor overrides are also absent from this binding. Validate every command and acting identity against its declared action; the current receipts do not establish that the specified run was performed.

9. **BLOCKING — Fabricated intermediate state can satisfy assertions.** [check_completion.py:146](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:146>) verifies intermediate states’ histories, rather than their complete contents. With the smoke specification and service evidence unchanged, intermediate values of `completedScenarios=999` and `availableCapacity=-500` were accepted. A separate in-memory run expecting capacity **999** also passed after its intermediate state and assertion result were forged, while the untouched service evidence showed **60**. Recomputing assertions from unauthenticated client snapshots does not establish service-owned outcomes. Validate complete intermediate states against service-owned evidence.

10. **BLOCKING — Several recorded command attempts cannot be independently verified.** [world-service.ts:106](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:106) logs accepted, non-replayed commands; the separate audit covers permission denials. [/test/evidence:117](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/http-server.ts:117) therefore contains no independent record of invalid-command, invalid-stage, stale-revision, ID-conflict or replay responses. Negative-run actions 3, 4, 5, 7 and 8 could be omitted while leaving this evidence unchanged and their client entries fabricated. Record every attempt, identity, result and returned state. The wrong-assertion control proves recomputation can fail, but does not cover this gap.

11. **NOTE — Export receipts support exclusion and the listed detection routes.** [export-check.json:10](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/export-check.json:10>) records a clean player scan and failed player probe routes; its debug control detects both scripts and successfully opens the console with F12. This is meaningful positive-control evidence. However, [probe.gd:14](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/probe.gd:14>) does not invoke `--rw-run`, reset, goto or fixture controls. Boot returns immediately into probe mode, so scripted-run entry is not exercised. Narrow “every route” claims accordingly.

12. **NOTE — Service enforcement and parity are supported, with two console qualifications.** [world-service.test.ts:37](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts:37) and [HTTP tests:173](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts:173) test scenario parity, stale revision, replay and ID conflict. Reviewed client code computes no gameplay effects; fixture/goto replay commands, and live services refuse mutating privileged routes. Reset intentionally restores `createWorld()`. Also, [debug_console.gd:56](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/debug/debug_console.gd:56>) reads state without checking test mode, so a configured live URL succeeds. This exposes the ordinary fictional read model, but contradicts the advertised every-control isolation restriction.

13. **NOTE — Performance evidence supports a record-only harness self-test.** [benchmark.gd:73](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/benchmark.gd:73>) uses wall-clock intervals; average frame time, reciprocal average FPS, slowest-1% calculation and nearest-rank p99 are correct. Receipt averages agree with frame count and measured duration. [bench-selftest.json:4](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/bench-selftest.json:4>) demonstrates 30 seconds after a 10-second warm-up, fixed recorded settings and a predefined 100ms stall threshold. It establishes no level-performance acceptance; record-only status and the unresolved allowed-stall count are explicit.

14. **NOTE — Schema freshness is supported; schema-version generation remains hardcoded.** The reviewed schema and generated types match, and the edited-types control fails. However, [gen-gdscript.ts:36](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema/gen-gdscript.ts:36) emits `SCHEMA_VERSION := 1` independently of the schema’s version constant. Current values agree; derive this value from the schema to prevent future fresh generation from preserving an outdated version.

15. **NOTE — Verification limits.** [phase4-check.json:5](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/phase4-check.json:5>) reports passing checks and controls, but its overall PASS does not resolve findings 8–10. This review used source inspection, supplied receipts and non-writing in-memory checks; exports, Godot runs and service suites were not rerun. No files were changed, and no spend, credential or publishing action was performed.

VERDICT: BLOCKED

REVIEWED-HEAD: 48b1eb16158c99355d819534cc804df0271dfdbc
