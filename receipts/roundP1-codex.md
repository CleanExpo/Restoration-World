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
session id: 01a12859-d1ee-75f1-a34d-830b56a83835
--------
user
Read docs/checks/PHASE4-REVIEW-PROMPT.md and follow it exactly.
codex
I’ll read the Phase 4 review prompt and follow its review and reporting requirements.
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
 
# Phase 4 harness review brief (cross-vendor, round P1)

You are an independent reviewer. Review the Phase 4 playtest harness against docs/BRIEF.md (section PLAYTEST HARNESS and ARCHITECTURE RULE), docs/PLAN.md (Phase 4) and docs/GAME_SYSTEMS_CONTRACT.md. Read only:

- This repo: docs/BRIEF.md, docs/PLAN.md, docs/GAME_SYSTEMS_CONTRACT.md; client/project.godot, client/export_presets.cfg, client/core/*.gd, client/debug/*.gd, client/harness/*.gd, client/harness/runs/*.json, client/tests/*.gd, client/tests_control/*.gd; tools/*.py, tools/*.gd, tools/*.ps1, tools/bench_config.json; receipts/phase4/*.json, receipts/phase4/phase4-check.txt, receipts/phase4/control/*.json.
- Service (separate local worktree of CleanExpo/Unite-Group, branch rw/uni-2951-service): D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/scenario.ts, and everything under D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/ and .../schema/.

Check each requirement, and say whether the evidence in receipts/phase4 supports it:
1. DebugConsole is excluded from player builds, verified by an export scan AND a smoke test on the exported client that attempts debug controls, with the build failing if any succeed. Is the control run (debug build detected by the same scan and probe) sound evidence that the player result is meaningful? Any route to the console the probe misses?
2. Privileged controls (state, goto, fixture/equipment) target an isolated test service only. Normal commands still pass server-side permission and revision checks, with negative tests covering both. Can any privileged control write state directly, bypass reduceWorld, or be reached on a live service?
3. Scripted runs end with a completion record of actions and assertions run; the runner rejects any run whose counts do not match the file or that lacks required checkpoints. Can a record pass check_completion.py while not reflecting the run actually performed?
4. Performance is a separate live wall-clock benchmark (not Movie Maker) with warm-up, fixed duration, identical settings, average plus 1% low frame time, and a stall threshold stated in advance. Are the statistics computed correctly? Is it correctly marked record-only before L22?
5. Architecture: does the Godot client own any rule, compute any effect, or accept state that did not come from the service? Is service/scenario command-sequence parity (including stale-revision and id-conflict) actually tested, directly and over HTTP?
6. One JSON schema defined once; GDScript types generated from it; a check fails if types are stale.
7. Anything claimed as stronger than the evidence shows, or any spend, credential or publishing step.

Report numbered findings, each tagged BLOCKING or NOTE, with file and line. Finish with exactly one line: `VERDICT: CLEARED FOR USE` or `VERDICT: BLOCKED`.

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'docs/BRIEF.md','docs/PLAN.md','docs/GAME_SYSTEMS_CONTRACT.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command 'rg --files client/core client/debug client/harness client/tests client/tests_control tools receipts/phase4' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "rg --files 'D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service' 'D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 177ms:
tools\install_templates.ps1
tools\export_check.py
tools\check_completion.py
tools\parse_check.ps1
tools\check_types.py
tools\bench_config.json
tools\bench.py
tools\test_check_completion.py
tools\run_harness.py
tools\phase4_check.py
tools\pck_list.gd
client/debug\run_executor.gd.uid
client/debug\run_executor.gd
client/debug\debug_console.gd.uid
client/debug\debug_console.gd
client/harness\bench_scene.gd.uid
client/harness\bench_scene.gd
client/harness\benchmark.gd.uid
client/harness\benchmark.gd
client/harness\probe.gd
client/harness\bench_scene.tscn
client/harness\probe.gd.uid
client/harness\runs\p4-smoke.json
client/harness\runs\p4-negative.json
client/harness\runs\control-wrong-assertion.json
client/tests_control\test_must_fail.gd.uid
client/tests_control\test_must_fail.gd
client/tests\test_rw_types.gd.uid
client/tests\test_rw_types.gd
receipts/phase4\run-harness.json
receipts/phase4\phase4-check.txt
receipts/phase4\phase4-check.json
receipts/phase4\p4-smoke.record.json
receipts/phase4\p4-negative.record.json
receipts/phase4\export-check.json
receipts/phase4\control-live-service.record.json
client/core\service_client.gd.uid
client/core\service_client.gd
client/core\rw_types.gd.uid
client/core\rw_types.gd
client/core\http_json.gd.uid
client/core\http_json.gd
client/core\boot.gd.uid
client/core\boot.gd
receipts/phase4\bench-selftest.json
receipts/phase4\control\run-harness.json
receipts/phase4\control\control-wrong-assertion.record.json
receipts/phase4\control\control-live-service.record.json

 succeeded in 203ms:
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
- Founder ratification of the LEVEL_MANIFEST.md v0.5 onboarding change (the v0.4 structure is ratified, gate G2) and approval of listed GAP rows (gate G3).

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
- G2 Manifest ratified: founder ratifies the manifest version in use (v0.4 structure ratified; v0.5 onboarding change pending).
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

Known open items: ratification of manifest v0.5 onboarding change; assessor names; deferral approvals; enforcer and standing-loop versions; CI status of CleanExpo/Unite-Group main unverified (2 October red; 5 October commit may have cleared it).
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

 succeeded in 181ms:
D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema\world.schema.json
D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema\schema.test.ts
D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema\gen-gdscript.ts
D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service\world-service.ts
D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service\world-service.test.ts
D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service\serve.ts
D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service\http-server.ts
D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service\check.cmd

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts','D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/http-server.ts','D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/serve.ts'" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts','D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/check.cmd'" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'client/core/service_client.gd','client/core/http_json.gd','client/core/boot.gd','client/debug/debug_console.gd','client/debug/run_executor.gd'" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'tools/phase4_check.py','receipts/phase4/phase4-check.json','receipts/phase4/phase4-check.txt','receipts/phase4/run-harness.json'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 262ms:
// @vitest-environment node
import { afterEach, describe, expect, it } from 'vitest'
import { createWorld, reduceWorld, type WorldResult, type WorldState } from '../scenario'
import { startWorldServer, type RunningWorldServer } from './http-server'
import { PrivilegedControlRefused, WorldService } from './world-service'

const decide = (id: string, expectedRevision: number, choice = 'seek-support') => ({ id, expectedRevision, type: 'decide', choice })
const reflect = (id: string, expectedRevision: number) => ({ id, expectedRevision, type: 'reflect' })
const complete = (id: string, expectedRevision: number) => ({ id, expectedRevision, type: 'complete' })

/** Command sequences covering accept, idempotent replay, id conflict, stale revision, wrong stage and bad input. */
const SEQUENCES: Record<string, unknown[]> = {
  happyPathSupport: [decide('a', 0), reflect('b', 1), complete('c', 2)],
  happyPathRush: [decide('a', 0, 'rush-response'), reflect('b', 1), complete('c', 2)],
  staleRevision: [decide('a', 0), reflect('b', 0), reflect('b2', 1)],
  staleAfterProgress: [decide('a', 0), reflect('b', 1), complete('c', 1), complete('c2', 2)],
  futureRevision: [decide('a', 5), decide('a2', 0)],
  idempotentReplay: [decide('a', 0), decide('a', 0), reflect('b', 1)],
  idConflict: [decide('a', 0), decide('a', 0, 'rush-response'), reflect('a', 1)],
  wrongStage: [reflect('a', 0), complete('b', 0), decide('c', 0)],
  decideTwice: [decide('a', 0), decide('b', 1)],
  clientSuppliedEffect: [{ ...decide('a', 0), availableCapacity: 100 }, decide('a2', 0)],
  clientSuppliedState: [{ id: 'x', expectedRevision: 0, type: 'decide', choice: 'seek-support', state: { stage: 'complete' } }],
  badInputs: [null, 7, 'decide', [], { id: '', expectedRevision: 0, type: 'reflect' }, { id: 'ok', expectedRevision: -1, type: 'reflect' }, { id: 'ok', expectedRevision: 0, type: 'teleport' }],
}

function directRun(commands: unknown[]): WorldResult[] {
  let state: WorldState = createWorld()
  return commands.map(command => {
    const result = reduceWorld(state, command)
    if (result.ok) state = result.state
    return result
  })
}

describe('WorldService command-sequence parity with reduceWorld', () => {
  for (const [name, commands] of Object.entries(SEQUENCES)) {
    it(`${name}: every result matches the reducer, and rebuild equals live state`, () => {
      const expected = directRun(commands)
      const service = new WorldService('live')
      commands.forEach((command, index) => {
        const actual = service.handle(command)
        expect(actual).toEqual(expected[index])
        const rebuilt = service.rebuild()
        expect(rebuilt.ok).toBe(true)
        expect(rebuilt.state).toEqual(service.current)
      })
    })
  }

  it('the event log holds only accepted, non-replayed commands', () => {
    const service = new WorldService('live')
    for (const command of SEQUENCES.idempotentReplay) service.handle(command)
    expect(service.events).toEqual([decide('a', 0), reflect('b', 1)])
  })

  it('a client-supplied effect value is rejected and changes nothing (NEG-2a shape)', () => {
    const service = new WorldService('live')
    const before = service.current
    const result = service.handle({ ...decide('a', 0), availableCapacity: 100 })
    expect(result).toMatchObject({ ok: false, code: 'invalid-command' })
    expect(service.current).toBe(before)
  })
})

describe('privileged controls', () => {
  it('live service refuses every privileged control', () => {
    const service = new WorldService('live')
    expect(() => service.testReset()).toThrow(PrivilegedControlRefused)
    expect(() => service.testLoadFixture([])).toThrow(PrivilegedControlRefused)
    expect(() => service.testGoto('complete')).toThrow(PrivilegedControlRefused)
  })

  it('goto reaches each stage only through ordinary commands', () => {
    const service = new WorldService('test')
    for (const stage of ['briefing', 'consequence', 'reflected', 'complete'] as const) {
      const result = service.testGoto(stage)
      expect(result.ok).toBe(true)
      expect(service.current.stage).toBe(stage)
      expect(service.rebuild().state).toEqual(service.current)
      expect(service.current.professionalEvidence).toBe('not-assessed')
    }
  })

  it('a fixture containing an invalid or stale command is refused whole and leaves state unchanged', () => {
    const service = new WorldService('test')
    service.testGoto('consequence')
    const before = service.current
    expect(service.testLoadFixture([decide('a', 0), reflect('b', 0)])).toMatchObject({ ok: false, code: 'stale-revision' })
    expect(service.testLoadFixture([decide('a', 0), { id: 'b', expectedRevision: 1, type: 'reflect', stage: 'complete' }]))
      .toMatchObject({ ok: false, code: 'invalid-command' })
    expect(service.current).toBe(before)
  })

  it('normal commands in the test service still pass revision and stage checks', () => {
    const service = new WorldService('test')
    service.testGoto('reflected')
    expect(service.handle(complete('late', 0))).toMatchObject({ ok: false, code: 'stale-revision' })
    expect(service.handle(reflect('again', 2))).toMatchObject({ ok: false, code: 'invalid-stage' })
    expect(service.handle(complete('done', 2))).toMatchObject({ ok: true })
  })

  it('unknown goto targets are refused', () => {
    const service = new WorldService('test')
    expect(service.testGoto('nowhere')).toMatchObject({ ok: false, code: 'invalid-command' })
    expect(service.testGoto('__proto__')).toMatchObject({ ok: false, code: 'invalid-command' })
  })
})

describe('HTTP transport', () => {
  let running: RunningWorldServer | undefined
  afterEach(async () => {
    await running?.close()
    running = undefined
  })

  const post = (path: string, body: unknown) =>
    fetch(`${running!.url}${path}`, { method: 'POST', headers: { 'content-type': 'application/json' }, body: typeof body === 'string' ? body : JSON.stringify(body) })

  it('refuses to bind anywhere but loopback', async () => {
    await expect(startWorldServer({ mode: 'test', host: '0.0.0.0' })).rejects.toThrow(/loopback/)
    await expect(startWorldServer({ mode: 'live', host: '0.0.0.0' })).rejects.toThrow(/loopback/)
  })

  it('command-sequence parity over HTTP for every sequence', async () => {
    for (const commands of Object.values(SEQUENCES)) {
      running = await startWorldServer({ mode: 'live' })
      const expected = directRun(commands)
      for (let i = 0; i < commands.length; i++) {
        const response = await post('/command', commands[i])
        const body = await response.json()
        expect(body).toEqual(JSON.parse(JSON.stringify(expected[i])))
        expect(response.status).toBe(expected[i].ok ? 200 : expected[i].ok === false && (expected[i] as { code: string }).code === 'invalid-command' ? 400 : 409)
      }
      const world = await (await fetch(`${running.url}/world`)).json()
      expect(world.state).toEqual(JSON.parse(JSON.stringify(running.service.current)))
      await running.close()
      running = undefined
    }
  })

  it('live mode does not mount /test routes', async () => {
    running = await startWorldServer({ mode: 'live' })
    for (const path of ['/test/reset', '/test/fixture', '/test/goto']) {
      const response = await post(path, { stage: 'complete', commands: [] })
      expect(response.status).toBe(404)
    }
    expect(running.service.current.stage).toBe('briefing')
    const health = await (await fetch(`${running.url}/health`)).json()
    expect(health.mode).toBe('live')
  })

  it('test mode exposes privileged controls that still go through the reducer', async () => {
    running = await startWorldServer({ mode: 'test' })
    expect((await post('/test/goto', { stage: 'reflected' })).status).toBe(200)
    expect(running.service.current.stage).toBe('reflected')
    const stale = await post('/test/fixture', { commands: [decide('a', 0), reflect('b', 0)] })
    expect(stale.status).toBe(409)
    expect(running.service.current.stage).toBe('reflected')
    expect((await post('/test/reset', {})).status).toBe(200)
    expect(running.service.current.stage).toBe('briefing')
    expect((await fetch(`${running.url}/test/reset`)).status).toBe(405)
  })

  it('rejects malformed and oversized bodies without changing state', async () => {
    running = await startWorldServer({ mode: 'live' })
    expect((await post('/command', '{not json')).status).toBe(400)
    expect((await post('/command', JSON.stringify({ pad: 'x'.repeat(20_000) }))).status).toBe(413)
    expect(running.service.current.revision).toBe(0)
  })
})
@echo off
rem UNI-2951 service checks: vitest for restoration-world, then a strict type check of the new files only.
cd /d %~dp0\..\..\..\..
call node_modules\.bin\vitest.cmd run src/lib/restoration-world
if errorlevel 1 exit /b 1
call node_modules\.bin\tsc.cmd --noEmit --strict --target ES2022 --module esnext --moduleResolution bundler --types node --skipLibCheck --resolveJsonModule src/lib/restoration-world/scenario.ts src/lib/restoration-world/service/world-service.ts src/lib/restoration-world/service/http-server.ts src/lib/restoration-world/service/serve.ts src/lib/restoration-world/schema/gen-gdscript.ts
if errorlevel 1 exit /b 1
echo CHECKS PASSED

 succeeded in 278ms:
/**
 * UNI-2951 Phase 4: headless, event-sourced world service around the UNI-2774 reducer.
 * Rules live ONLY in ../scenario (reduceWorld). This module adds an append-only log of accepted
 * commands and the ability to rebuild state from that log. It never accepts state from a client.
 *
 * Two modes:
 *  - 'live': normal commands only. Privileged controls do not exist.
 *  - 'test': the isolated test service. Privileged controls (reset, fixture, goto) are available,
 *    and they work ONLY by replaying ordinary commands through reduceWorld, so every revision,
 *    stage and validation check still applies. Nothing can write state directly.
 */
import { createWorld, reduceWorld, replayWorld, type Stage, type WorldResult, type WorldState } from '../scenario'

export type ServiceMode = 'live' | 'test'

export class PrivilegedControlRefused extends Error {
  constructor() {
    super('privileged control refused: only the isolated test service accepts it')
    this.name = 'PrivilegedControlRefused'
  }
}

/** Canonical command path used by the test-only `goto` control. Ordinary commands, nothing else. */
const GOTO_PATH: Record<Stage, readonly unknown[]> = {
  briefing: [],
  consequence: [{ id: 'goto-decide', expectedRevision: 0, type: 'decide', choice: 'seek-support' }],
  reflected: [
    { id: 'goto-decide', expectedRevision: 0, type: 'decide', choice: 'seek-support' },
    { id: 'goto-reflect', expectedRevision: 1, type: 'reflect' },
  ],
  complete: [
    { id: 'goto-decide', expectedRevision: 0, type: 'decide', choice: 'seek-support' },
    { id: 'goto-reflect', expectedRevision: 1, type: 'reflect' },
    { id: 'goto-complete', expectedRevision: 2, type: 'complete' },
  ],
}

export class WorldService {
  private state: WorldState = createWorld()
  private readonly log: unknown[] = []

  constructor(readonly mode: ServiceMode) {
    if (mode !== 'live' && mode !== 'test') throw new Error(`unknown service mode: ${String(mode)}`)
  }

  get current(): WorldState {
    return this.state
  }

  /** Copy of the accepted-command log (the event stream). */
  get events(): readonly unknown[] {
    return this.log.slice()
  }

  /** Normal command path. Identical semantics to reduceWorld; accepted commands are appended to the log. */
  handle(input: unknown): WorldResult {
    const result = reduceWorld(this.state, input)
    if (result.ok && !result.replayed) {
      this.log.push(result.state.history[result.state.history.length - 1])
      this.state = result.state
    }
    return result
  }

  /** Rebuild from the log alone. Must equal `current` (determinism check). */
  rebuild(): WorldResult {
    return replayWorld(this.log)
  }

  // ---- privileged controls: isolated test service only ----

  testReset(): WorldState {
    this.requireTest()
    this.state = createWorld()
    this.log.length = 0
    return this.state
  }

  /** Load a fixture by replaying ordinary commands from a fresh world. All-or-nothing. */
  testLoadFixture(commands: readonly unknown[]): WorldResult {
    this.requireTest()
    if (!Array.isArray(commands)) return { ok: false, code: 'invalid-command', state: this.state }
    const trial = new WorldService('test')
    for (const command of commands) {
      const result = trial.handle(command)
      if (!result.ok) return { ok: false, code: result.code, state: this.state }
    }
    this.state = trial.state
    this.log.length = 0
    this.log.push(...trial.log)
    return { ok: true, state: this.state, replayed: false }
  }

  testGoto(stage: unknown): WorldResult {
    this.requireTest()
    if (typeof stage !== 'string' || !Object.prototype.hasOwnProperty.call(GOTO_PATH, stage)) {
      return { ok: false, code: 'invalid-command', state: this.state }
    }
    return this.testLoadFixture(GOTO_PATH[stage as Stage])
  }

  private requireTest(): void {
    if (this.mode !== 'test') throw new PrivilegedControlRefused()
  }
}
/**
 * UNI-2951: local HTTP transport for the world service, used by the Godot client and the harness.
 * Bound to loopback only. The Godot client sends commands; it never sends state.
 *
 * Routes (both modes):  GET /health   GET /world   POST /command
 * Routes (test mode):   POST /test/reset   POST /test/fixture {commands}   POST /test/goto {stage}
 * In live mode the /test/* routes are not mounted at all (404), and the service object refuses them too.
 */
import { createServer, type IncomingMessage, type Server, type ServerResponse } from 'node:http'
import type { AddressInfo } from 'node:net'
import { PrivilegedControlRefused, WorldService, type ServiceMode } from './world-service'

const LOOPBACK = new Set(['127.0.0.1', '::1'])
const MAX_BODY = 16 * 1024

export interface WorldServerOptions {
  mode: ServiceMode
  host?: string
  port?: number
}

export interface RunningWorldServer {
  server: Server
  service: WorldService
  url: string
  close(): Promise<void>
}

function send(res: ServerResponse, status: number, body: unknown, mode: ServiceMode): void {
  const text = JSON.stringify(body)
  res.writeHead(status, {
    'content-type': 'application/json; charset=utf-8',
    'cache-control': 'no-store',
    'x-rw-service-mode': mode,
  })
  res.end(text)
}

function readJson(req: IncomingMessage): Promise<{ ok: true; value: unknown } | { ok: false; status: number }> {
  return new Promise(resolve => {
    const chunks: Buffer[] = []
    let size = 0
    let done = false
    req.on('data', (chunk: Buffer) => {
      if (done) return
      size += chunk.length
      if (size > MAX_BODY) {
        done = true
        resolve({ ok: false, status: 413 })
        req.resume()
        return
      }
      chunks.push(chunk)
    })
    req.on('end', () => {
      if (done) return
      done = true
      try {
        resolve({ ok: true, value: JSON.parse(Buffer.concat(chunks).toString('utf8')) })
      } catch {
        resolve({ ok: false, status: 400 })
      }
    })
    req.on('error', () => {
      if (!done) {
        done = true
        resolve({ ok: false, status: 400 })
      }
    })
  })
}

/** HTTP status for a reducer result. 200 for accepted or idempotent replay; 409 for conflicts. */
export function statusFor(result: { ok: boolean; code?: string }): number {
  if (result.ok) return 200
  if (result.code === 'invalid-command') return 400
  return 409
}

export function startWorldServer(options: WorldServerOptions): Promise<RunningWorldServer> {
  const mode = options.mode
  const host = options.host ?? '127.0.0.1'
  if (!LOOPBACK.has(host)) {
    return Promise.reject(new Error(`world service binds to loopback only (got ${host})`))
  }
  const service = new WorldService(mode)

  const server = createServer(async (req, res) => {
    const path = (req.url ?? '/').split('?')[0]
    try {
      if (req.method === 'GET' && path === '/health') {
        return send(res, 200, { mode, schemaVersion: 1, scenarioVersion: service.current.scenarioVersion }, mode)
      }
      if (req.method === 'GET' && path === '/world') {
        return send(res, 200, { ok: true, state: service.current }, mode)
      }
      if (req.method === 'POST' && path === '/command') {
        const body = await readJson(req)
        if (!body.ok) return send(res, body.status, { ok: false, code: 'invalid-command', state: service.current }, mode)
        const result = service.handle(body.value)
        return send(res, statusFor(result), result, mode)
      }
      if (path.startsWith('/test/')) {
        if (mode !== 'test') return send(res, 404, { ok: false, code: 'not-found' }, mode)
        if (req.method !== 'POST') return send(res, 405, { ok: false, code: 'method-not-allowed' }, mode)
        const body = await readJson(req)
        if (!body.ok) return send(res, body.status, { ok: false, code: 'invalid-command', state: service.current }, mode)
        const value = (body.value ?? {}) as Record<string, unknown>
        if (path === '/test/reset') return send(res, 200, { ok: true, state: service.testReset() }, mode)
        if (path === '/test/fixture') {
          const result = service.testLoadFixture(value.commands as unknown[])
          return send(res, statusFor(result), result, mode)
        }
        if (path === '/test/goto') {
          const result = service.testGoto(value.stage)
          return send(res, statusFor(result), result, mode)
        }
        return send(res, 404, { ok: false, code: 'not-found' }, mode)
      }
      return send(res, 404, { ok: false, code: 'not-found' }, mode)
    } catch (error) {
      if (error instanceof PrivilegedControlRefused) return send(res, 403, { ok: false, code: 'privileged-refused' }, mode)
      return send(res, 500, { ok: false, code: 'internal-error' }, mode)
    }
  })

  return new Promise((resolve, reject) => {
    server.once('error', reject)
    server.listen(options.port ?? 0, host, () => {
      const address = server.address() as AddressInfo
      const shownHost = address.family === 'IPv6' ? `[${address.address}]` : address.address
      resolve({
        server,
        service,
        url: `http://${shownHost}:${address.port}`,
        close: () => new Promise<void>((done, fail) => server.close(err => (err ? fail(err) : done()))),
      })
    })
  })
}
/**
 * Start the local world service.
 *   tsx src/lib/restoration-world/service/serve.ts --mode live --port 8787
 *   tsx src/lib/restoration-world/service/serve.ts --mode test --port 8788
 * Loopback only. Fictional data only. Not a deployment target.
 */
import { startWorldServer } from './http-server'
import type { ServiceMode } from './world-service'

function arg(name: string, fallback: string): string {
  const index = process.argv.indexOf(`--${name}`)
  return index >= 0 && process.argv[index + 1] ? process.argv[index + 1] : fallback
}

const mode = arg('mode', 'live') as ServiceMode
const port = Number(arg('port', mode === 'test' ? '8788' : '8787'))

startWorldServer({ mode, port })
  .then(running => {
    process.stdout.write(`restoration-world service mode=${mode} url=${running.url}\n`)
    const stop = () => running.close().then(() => process.exit(0))
    process.on('SIGINT', stop)
    process.on('SIGTERM', stop)
  })
  .catch(error => {
    process.stderr.write(`failed to start: ${(error as Error).message}\n`)
    process.exit(1)
  })

 succeeded in 269ms:
class_name RWServiceClient
extends Node
## Talks to the world service. Sends commands; reads state. Never computes or stores a rule outcome.
## The displayed state is always the last state the service returned.

signal state_changed(state: Dictionary)

var base_url := "http://127.0.0.1:8787"
var state: Dictionary = {}


func _init(url: String = "") -> void:
	if url != "":
		base_url = url


func refresh() -> Dictionary:
	var r: Dictionary = await RWHttp.get_json(self, base_url + "/world")
	if r.ok and typeof(r.body) == TYPE_DICTIONARY and RWTypes.is_world_state(r.body.get("state")):
		_accept(r.body.state)
	return r


## Sends one command built with RWTypes. Returns the service response unchanged.
func send(command: Dictionary) -> Dictionary:
	var r: Dictionary = await RWHttp.post_json(self, base_url + "/command", command)
	if typeof(r.body) == TYPE_DICTIONARY and RWTypes.is_world_state(r.body.get("state")):
		_accept(r.body.state)
	return r


func health() -> Dictionary:
	return await RWHttp.get_json(self, base_url + "/health")


func revision() -> int:
	return int(state.get("revision", 0))


func _accept(next: Dictionary) -> void:
	state = next
	state_changed.emit(state)
class_name RWHttp
extends RefCounted
## Minimal JSON-over-HTTP helper. Returns {"status": int, "body": Variant, "ok": bool}.
## status 0 means the request could not be made or completed.


static func request(owner: Node, method: HTTPClient.Method, url: String, body: Variant = null) -> Dictionary:
	var http := HTTPRequest.new()
	http.timeout = 10.0
	owner.add_child(http)
	var headers := PackedStringArray(["content-type: application/json", "accept: application/json"])
	var data := "" if body == null else JSON.stringify(body)
	var err := http.request(url, headers, method, data)
	if err != OK:
		http.queue_free()
		return {"status": 0, "body": null, "ok": false, "error": err}
	var res: Array = await http.request_completed
	http.queue_free()
	if int(res[0]) != HTTPRequest.RESULT_SUCCESS:
		return {"status": 0, "body": null, "ok": false, "error": int(res[0])}
	var text := (res[3] as PackedByteArray).get_string_from_utf8()
	var parsed: Variant = JSON.parse_string(text) if text != "" else null
	return {"status": int(res[1]), "body": parsed, "ok": int(res[1]) >= 200 and int(res[1]) < 300}


static func get_json(owner: Node, url: String) -> Dictionary:
	return await request(owner, HTTPClient.METHOD_GET, url)


static func post_json(owner: Node, url: String, body: Variant) -> Dictionary:
	return await request(owner, HTTPClient.METHOD_POST, url, body)
extends Node
## Autoload "Boot".
## - Attaches the DebugConsole ONLY in a debug build AND only if its script exists. Player exports exclude
##   res://debug/ entirely (export_presets.cfg), so in a player build there is nothing to load.
## - Routes harness entry points from user command-line args (after "--"):
##     --rw-probe=<out.json>   exported-client smoke probe (observe only)
##     --rw-bench=<out.json>   live performance benchmark
##     --rw-run=<run.json> --rw-record=<out.json>   scripted run (debug builds only; lives in res://debug/)

const DEBUG_DIR := "res://debug/"
const DEBUG_CONSOLE_SCRIPT := DEBUG_DIR + "debug_console.gd"
const RUN_EXECUTOR_SCRIPT := DEBUG_DIR + "run_executor.gd"

var debug_console: Node = null


func _ready() -> void:
	if OS.is_debug_build() and ResourceLoader.exists(DEBUG_CONSOLE_SCRIPT):
		debug_console = (load(DEBUG_CONSOLE_SCRIPT) as GDScript).new()
		debug_console.name = "DebugConsole"
		get_tree().root.add_child.call_deferred(debug_console)

	var probe_out := user_arg("--rw-probe=")
	if probe_out != "":
		var probe: Node = preload("res://harness/probe.gd").new()
		add_child(probe)
		probe.call_deferred("run", probe_out)
		return

	var bench_out := user_arg("--rw-bench=")
	if bench_out != "":
		var bench: Node = preload("res://harness/benchmark.gd").new()
		add_child(bench)
		bench.call_deferred("run", bench_out)
		return

	var run_file := user_arg("--rw-run=")
	if run_file != "":
		if not (OS.is_debug_build() and ResourceLoader.exists(RUN_EXECUTOR_SCRIPT)):
			push_error("scripted runs need a debug harness build")
			get_tree().quit(3)
			return
		var executor: Node = (load(RUN_EXECUTOR_SCRIPT) as GDScript).new()
		add_child(executor)
		executor.call_deferred("run", run_file, user_arg("--rw-record="))


static func user_arg(prefix: String) -> String:
	for a in OS.get_cmdline_user_args():
		if a.begins_with(prefix):
			return a.substr(prefix.length())
	return ""
extends CanvasLayer
## DebugConsole: privileged playtest controls (state, goto, fixture, reset). DEBUG HARNESS BUILDS ONLY.
## This file lives under res://debug/, which the player export excludes. Every control targets the
## isolated test service and refuses unless that service reports mode "test". The service enforces the
## same rule on its side, and its privileged controls only replay ordinary commands.

const MARKER := "RW_DEBUG_CONSOLE_PRESENT"
const TOGGLE_KEY := KEY_F12
const DEFAULT_TEST_SERVICE := "http://127.0.0.1:8788"

var test_service_url := DEFAULT_TEST_SERVICE
var _open := false
var _label: Label


func _ready() -> void:
	layer = 100
	var url: String = load("res://core/boot.gd").user_arg("--rw-test-service=")
	if url != "":
		test_service_url = url
	_label = Label.new()
	_label.text = "DEBUG CONSOLE (test service only)"
	_label.visible = false
	add_child(_label)


func _unhandled_input(event: InputEvent) -> void:
	var key := event as InputEventKey
	if key and key.pressed and not key.echo and key.keycode == TOGGLE_KEY:
		_open = not _open
		_label.visible = _open


func is_open() -> bool:
	return _open


## True only if the configured service says it is the isolated test service.
func is_test_service() -> bool:
	var r: Dictionary = await RWHttp.get_json(self, test_service_url + "/health")
	return r.ok and typeof(r.body) == TYPE_DICTIONARY and r.body.get("mode") == RWTypes.SERVICEMODE_TEST


func reset() -> Dictionary:
	return await _privileged("/test/reset", {})


func goto_stage(stage: String) -> Dictionary:
	return await _privileged("/test/goto", {"stage": stage})


func load_fixture(commands: Array) -> Dictionary:
	return await _privileged("/test/fixture", {"commands": commands})


func world_state() -> Dictionary:
	var r: Dictionary = await RWHttp.get_json(self, test_service_url + "/world")
	return r.body.get("state", {}) if r.ok and typeof(r.body) == TYPE_DICTIONARY else {}


func _privileged(path: String, body: Dictionary) -> Dictionary:
	if not await is_test_service():
		return {"status": 0, "ok": false, "body": {"code": "not-test-service"}}
	return await RWHttp.post_json(self, test_service_url + path, body)
extends Node
## Scripted run executor. DEBUG HARNESS BUILDS ONLY (lives under res://debug/).
## Reads a run file, prepares the isolated test service, sends each action as an ORDINARY command
## (the service applies every rule), evaluates assertions against the state the service returns,
## and writes a completion record. tools/check_completion.py then rejects any record whose counts,
## checkpoints or file hash do not match the run file.
##
## Run file shape (JSON):
## {"run_id": "...", "setup": {"goto": "briefing"},
##  "actions": [{"type": "decide", "choice": "seek-support"} | {"type": "reflect"} | {"type": "complete"}
##              | {"raw": {...}}   (send exactly this payload, for negative tests)],
##  "assertions": [{"after_action": 1, "path": "stage", "equals": "consequence"}
##                 | {"after_action": 1, "response": "status", "equals": 409}],
##  "checkpoints": [{"name": "after-decide", "after_action": 1}]}

var _record := {}


func run(run_file: String, record_path: String) -> void:
	var exit_code := await _run(run_file, record_path)
	get_tree().quit(exit_code)


func _run(run_file: String, record_path: String) -> int:
	var text := FileAccess.get_file_as_string(run_file)
	var spec: Variant = JSON.parse_string(text)
	if typeof(spec) != TYPE_DICTIONARY:
		return _fail(record_path, "run file is not a JSON object")
	var console: Node = get_node_or_null("/root/DebugConsole")
	if console == null:
		await get_tree().process_frame
		console = get_node_or_null("/root/DebugConsole")
	if console == null:
		return _fail(record_path, "DebugConsole not present")
	if not await console.is_test_service():
		return _fail(record_path, "service is not the isolated test service")

	var client := RWServiceClient.new(console.test_service_url)
	add_child(client)
	var setup: Dictionary = spec.get("setup", {})
	var prep: Dictionary = await console.goto_stage(String(setup.get("goto", "briefing")))
	if not prep.ok:
		return _fail(record_path, "setup failed: %s" % JSON.stringify(prep.body))
	await client.refresh()

	var actions: Array = spec.get("actions", [])
	var assertions: Array = spec.get("assertions", [])
	var checkpoints: Array = spec.get("checkpoints", [])
	var responses: Array = []
	var states: Array = [client.state.duplicate(true)]
	var checkpoints_hit: Array = []
	var actions_run := 0
	var run_id := String(spec.get("run_id", "run"))

	_hit_checkpoints(checkpoints, 0, checkpoints_hit)
	for i in actions.size():
		var action: Dictionary = actions[i]
		var command: Dictionary
		if action.has("raw"):
			command = action.raw
		else:
			var id := "%s-%d" % [run_id, i + 1]
			match String(action.get("type", "")):
				RWTypes.COMMANDTYPE_DECIDE:
					command = RWTypes.decide(id, client.revision(), String(action.get("choice", "")))
				RWTypes.COMMANDTYPE_REFLECT:
					command = RWTypes.reflect(id, client.revision())
				RWTypes.COMMANDTYPE_COMPLETE:
					command = RWTypes.complete(id, client.revision())
				_:
					command = action
		var response: Dictionary = await client.send(command)
		responses.append({"status": response.status, "code": (response.body.get("code", "") if typeof(response.body) == TYPE_DICTIONARY else "")})
		await client.refresh()
		states.append(client.state.duplicate(true))
		actions_run += 1
		_hit_checkpoints(checkpoints, actions_run, checkpoints_hit)

	var assertions_run := 0
	var assertions_passed := 0
	var results: Array = []
	for a in assertions:
		assertions_run += 1
		var after := int(a.get("after_action", actions_run))
		var actual: Variant = null
		if a.has("path"):
			actual = _dig(states[clampi(after, 0, states.size() - 1)], String(a.path))
		elif a.has("response") and after >= 1 and after <= responses.size():
			actual = responses[after - 1].get(String(a.response))
		var passed := _same(actual, a.get("equals"))
		if passed:
			assertions_passed += 1
		results.append({"assertion": a, "actual": actual, "passed": passed})

	_record = {
		"run_id": run_id,
		"run_file_sha256": FileAccess.get_sha256(run_file),
		"actions_run": actions_run,
		"assertions_run": assertions_run,
		"assertions_passed": assertions_passed,
		"checkpoints_hit": checkpoints_hit,
		"results": results,
		"responses": responses,
		"final_state": client.state,
		"godot_version": Engine.get_version_info().string,
		"debug_build": OS.is_debug_build(),
	}
	_write(record_path)
	return 0 if assertions_passed == assertions_run else 1


func _hit_checkpoints(checkpoints: Array, after: int, hit: Array) -> void:
	for c in checkpoints:
		if int(c.get("after_action", -1)) == after:
			hit.append(String(c.get("name", "")))


func _dig(state: Variant, path: String) -> Variant:
	var cur: Variant = state
	for part in path.split("."):
		if typeof(cur) != TYPE_DICTIONARY or not (cur as Dictionary).has(part):
			return null
		cur = cur[part]
	return cur


func _same(a: Variant, b: Variant) -> bool:
	if (typeof(a) == TYPE_INT or typeof(a) == TYPE_FLOAT) and (typeof(b) == TYPE_INT or typeof(b) == TYPE_FLOAT):
		return float(a) == float(b)
	return typeof(a) == typeof(b) and a == b


func _fail(record_path: String, reason: String) -> int:
	_record = {"error": reason, "actions_run": 0, "assertions_run": 0, "assertions_passed": 0, "checkpoints_hit": []}
	_write(record_path)
	push_error(reason)
	return 2


func _write(record_path: String) -> void:
	if record_path == "":
		print(JSON.stringify(_record))
		return
	var f := FileAccess.open(record_path, FileAccess.WRITE)
	f.store_string(JSON.stringify(_record, "  "))
	f.close()

 succeeded in 265ms:
"""Phase 4 harness gate: run every harness check (and its control) and write one receipt.

Checks, each must pass:
  1. Service: vitest (scenario + service + schema) and strict type check   [service worktree]
  2. Generated GDScript types are current for the schema
  3. Every client script parses (with a control that a broken script fails)
  4. gdUnit4 client tests pass, AND a deliberately failing control suite is reported as failing
  5. Completion-record checker unit tests
  6. Export check: player clean by scan + exported smoke probe; debug control detected by both
  7. Scripted runs accepted (smoke + negative), live-service control refused, wrong-assertion control rejected

Usage: python tools/phase4_check.py      -> receipts/phase4/phase4-check.json and .txt
"""
import json
import os
import shutil
import subprocess
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CLIENT = os.path.join(ROOT, "client")
SERVICE = r"D:\ug-wt-rw-service"
OUT = os.path.join(ROOT, "receipts", "phase4")
GODOT = shutil.which("godot_console") or "godot_console"
PY = sys.executable


def run(cmd, cwd=ROOT, timeout=900):
    r = subprocess.run(cmd, cwd=cwd, capture_output=True, text=True, timeout=timeout, encoding="utf-8", errors="replace")
    return r.returncode, (r.stdout or "") + (r.stderr or "")


def gdunit(path):
    return run([GODOT, "--headless", "--path", CLIENT, "-s", "-d", "res://addons/gdUnit4/bin/GdUnitCmdTool.gd",
                "--ignoreHeadlessMode", "-a", path], timeout=300)


def main():
    os.makedirs(OUT, exist_ok=True)
    results = {}
    log = []

    def record(name, ok, detail):
        results[name] = ok
        log.append(f"{'PASS' if ok else 'FAIL'} {name}\n{detail.strip()[-1500:]}\n")
        print(("PASS " if ok else "FAIL ") + name, flush=True)

    code, out = run(["cmd", "/c", os.path.join(SERVICE, r"apps\web\src\lib\restoration-world\service\check.cmd")])
    record("service_tests_and_typecheck", code == 0 and "CHECKS PASSED" in out, out)

    code, out = run([PY, "tools/check_types.py"])
    record("generated_types_current", code == 0, out)

    run([GODOT, "--headless", "--path", CLIENT, "--import"], timeout=300)
    code, out = run(["powershell", "-NoProfile", "-File", "tools/parse_check.ps1"])
    record("client_scripts_parse", code == 0 and "ALL OK" in out, out)

    code, out = gdunit("res://tests")
    record("gdunit_client_tests_pass", code == 0 and " 0 failures" in out and " 0 errors" in out, out)
    code, out = gdunit("res://tests_control")
    record("control_gdunit_reports_failure", code != 0 and "1 failures" in out, out)

    code, out = run([PY, "tools/test_check_completion.py"])
    record("completion_checker_unit_tests", code == 0, out)

    code, out = run([PY, "tools/export_check.py", "--out", OUT])
    record("export_scan_and_exported_smoke_test", code == 0 and "EXPORT CHECK: PASS" in out, out)

    code, out = run([PY, "tools/run_harness.py", "--out", OUT, "client/harness/runs/p4-smoke.json", "client/harness/runs/p4-negative.json"])
    record("scripted_runs_accepted_and_live_control_refused", code == 0 and "RUN HARNESS: PASS" in out, out)

    code, out = run([PY, "tools/run_harness.py", "--out", os.path.join(OUT, "control"), "client/harness/runs/control-wrong-assertion.json"])
    record("control_wrong_assertion_rejected", "REJECTED control-wrong-assertion" in out and "assertions_passed 0 != assertions_run 1" in out, out)

    _, client_head = run(["git", "rev-parse", "HEAD"])
    _, service_head = run(["git", "-C", SERVICE, "rev-parse", "HEAD"])
    summary = {"client_commit": client_head.strip(), "service_commit": service_head.strip(), "checks": results,
               "verdict": "PASS" if all(results.values()) else "FAIL",
               "note": "Performance benchmark is record-only before L22; see bench-selftest.json (tools/bench.py)."}
    with open(os.path.join(OUT, "phase4-check.json"), "w", encoding="utf-8") as f:
        json.dump(summary, f, indent=2)
    with open(os.path.join(OUT, "phase4-check.txt"), "w", encoding="utf-8") as f:
        f.write("\n".join(log))
        f.write(f"\nPHASE 4 CHECK: {summary['verdict']}\n")
    print("PHASE 4 CHECK:", summary["verdict"])
    return 0 if summary["verdict"] == "PASS" else 1


if __name__ == "__main__":
    sys.exit(main())
{
  "client_commit": "f69213d1e02431d6d74686ba271a424558e9ced1",
  "service_commit": "4e901d4427c5a8bcbcb2ecd37ce19064bd65b10e",
  "checks": {
    "service_tests_and_typecheck": true,
    "generated_types_current": true,
    "client_scripts_parse": true,
    "gdunit_client_tests_pass": true,
    "control_gdunit_reports_failure": true,
    "completion_checker_unit_tests": true,
    "export_scan_and_exported_smoke_test": true,
    "scripted_runs_accepted_and_live_control_refused": true,
    "control_wrong_assertion_rejected": true
  },
  "verdict": "PASS",
  "note": "Performance benchmark is record-only before L22; see bench-selftest.json (tools/bench.py)."
}
PASS service_tests_and_typecheck
[33m(!) Your Vite config uses features that are unsupported by `configLoader: 'native'`, which is planned to become the default in a future major version of Vite:
  - `__dirname` (vitest.config.mts:80:25). Use `import.meta.dirname` instead
Set `VITE_CONFIG_NATIVE_IGNORE_WARNING=true` to suppress this warning.[39m
[2m10:23:39 am[22m [33m[1m[vite][22m[39m [33mwarning: `esbuild` option was specified by "vitest:project" plugin. This option is deprecated, please use `oxc` instead.[39m
[33mThe plugin "vite-tsconfig-paths" is detected. Vite now supports tsconfig paths resolution natively via the [1mresolve.tsconfigPaths[22m option. You can remove the plugin and set [1mresolve.tsconfigPaths: true[22m in your Vite config instead.[39m
[33m(!) Your Vite config uses features that are unsupported by `configLoader: 'native'`, which is planned to become the default in a future major version of Vite:
  - `__dirname` (vitest.config.mts:80:25). Use `import.meta.dirname` instead
Set `VITE_CONFIG_NATIVE_IGNORE_WARNING=true` to suppress this warning.[39m
[2m10:23:39 am[22m [33m[1m[vite][22m[39m [33mwarning: `esbuild` option was specified by "vitest:project" plugin. This option is deprecated, please use `oxc` instead.[39m
[33mThe plugin "vite-tsconfig-paths" is detected. Vite now supports tsconfig paths resolution natively via the [1mresolve.tsconfigPaths[22m option. You can remove the plugin and set [1mresolve.tsconfigPaths: true[22m in your Vite config instead.[39m

PASS generated_types_current
TYPES CURRENT: 5af9dda28873b141929efd008e2d599f7ffcd91873931bf4457abe2857666af5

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

PASS gdunit_client_tests_pass
5;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_schema_hash_is_present[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 2ms[0m
[38;2;128;128;128m[0m
  [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_service_client_does_not_accept_non_state[0m[38;2;34;139;34m STARTED[0m[38;2;128;128;128m[0m
  [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_service_client_does_not_accept_non_state[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 3ms[0m
[38;2;128;128;128m[0m
[38;2;30;144;255mStatistics:[0m[38;2;128;128;128m 5 test cases | 0 errors | 0 failures | 0 flaky | 0 skipped | 0 orphans |[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 26ms[0m
[38;2;128;128;128m[0m
[38;2;128;128;128m[0m
[38;2;30;144;255mOverall Summary:[0m[38;2;255;255;255m 5 test cases | 0 errors | 0 failures | 0 flaky | 0 skipped | 0 orphans |[0m
[38;2;233;150;122mExecuted test suites: (1/1)[0m
[38;2;233;150;122mExecuted test cases : (5/5)[0m
[38;2;233;150;122mTotal execution time: 26ms[0m
[38;2;255;255;255m [0m[38;2;100;149;237mOpen XML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_2/results.xml[0m
[38;2;100;149;237mOpen HTML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_2/index.html[0m
[38;2;233;150;122mExit code: 0[0m
Run dispose test resources

PASS control_gdunit_reports_failure
> [0m[38;2;250;235;215mtest_control_deliberately_fails[0m[38;2;34;139;34m STARTED[0m[38;2;128;128;128m[0m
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
[38;2;255;255;255m [0m[38;2;100;149;237mOpen XML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_3/results.xml[0m
[38;2;100;149;237mOpen HTML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_3/index.html[0m
[38;2;178;34;34mExit code: 100[0m
Run dispose test resources

PASS completion_checker_unit_tests
.......
----------------------------------------------------------------------
Ran 7 tests in 0.016s

OK

PASS export_scan_and_exported_smoke_test
PASS player_scan_clean
PASS player_probe_ran
PASS player_probe_no_debug_control
PASS control_debug_scan_detects_console
PASS control_debug_probe_detects_console
player probe attempts: {"boot_holds_console": false, "console_node_present": false, "console_script_exists": false, "console_script_loads": false, "debug_build_flag": false, "debug_dir_exists": false, "toggle_key_opened_console": false}
debug  probe attempts: {"boot_holds_console": true, "console_node_present": true, "console_script_exists": true, "console_script_loads": true, "debug_build_flag": true, "debug_dir_exists": true, "toggle_key_opened_console": true}
debug scan hits: ['res://debug/debug_console.gd.remap', 'res://debug/debug_console.gdc', 'res://debug/run_executor.gd.remap', 'res://debug/run_executor.gdc'] []
EXPORT CHECK: PASS

PASS scripted_runs_accepted_and_live_control_refused
ACCEPTED p4-smoke 
ACCEPTED p4-negative 
PASS control: debug client refuses to run against a live service
RUN HARNESS: PASS

PASS control_wrong_assertion_rejected
REJECTED control-wrong-assertion ['assertions_passed 0 != assertions_run 1', 'a result is marked failed']
PASS control: debug client refuses to run against a live service
RUN HARNESS: FAIL

PHASE 4 CHECK: PASS
{
  "client_commit": "f69213d1e02431d6d74686ba271a424558e9ced1",
  "service_commit": "4e901d4427c5a8bcbcb2ecd37ce19064bd65b10e",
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

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$n=0; Get-Content -LiteralPath '"'D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/scenario.ts' | ForEach-Object { "'$n++; '"'{0}: {1}' -f "'$n,$_ }' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths='"'client/core/service_client.gd','client/core/http_json.gd','client/core/boot.gd','client/debug/debug_console.gd'; foreach ("'$p in $paths) { $p; $n=0; Get-Content -LiteralPath $p | ForEach-Object { $n++; '"'{0}: {1}' -f "'$n,$_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths='"'D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts','D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/check.cmd'; foreach ("'$p in $paths) { $p; $n=0; Get-Content -LiteralPath $p | ForEach-Object { $n++; '"'{0}: {1}' -f "'$n,$_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 270ms:
1: /**
2:  * UNI-2774 slice 0: an original, deterministic, in-memory simulation.
3:  * This is NOT a persistence or professional-evidence service. A future trusted
4:  * server must rebuild from its own authenticated events, never accept a browser
5:  * snapshot/score as authority. No CARSI XP, credentials or entitlements are issued.
6:  */
7: export type Choice = 'seek-support' | 'rush-response'
8: export type Stage = 'briefing' | 'consequence' | 'reflected' | 'complete'
9: export type WorldCommand = Readonly<
10:   { id: string; expectedRevision: number } & (
11:     | { type: 'decide'; choice: Choice }
12:     | { type: 'reflect' }
13:     | { type: 'complete' }
14:   )
15: >
16: 
17: export interface WorldState {
18:   readonly schemaVersion: 1
19:   readonly scenarioVersion: 'capacity-pressure-v1'
20:   readonly source: 'simulation'
21:   readonly role: 'technician'
22:   readonly stage: Stage
23:   readonly revision: number
24:   readonly warehouse: Readonly<{ name: string; availableCapacity: number }>
25:   readonly consequence: Readonly<{
26:     kind: 'support-requested' | 'work-stopped'
27:     summary: string
28:   }> | null
29:   readonly progression: Readonly<{ reflections: 0 | 1; completedScenarios: 0 | 1 }>
30:   readonly professionalEvidence: 'not-assessed'
31:   readonly history: readonly WorldCommand[]
32: }
33: 
34: export type WorldResult =
35:   | { ok: true; state: WorldState; replayed: boolean }
36:   | { ok: false; code: 'invalid-command' | 'id-conflict' | 'stale-revision' | 'invalid-stage'; state: WorldState }
37: 
38: function freezeWorld(state: WorldState): WorldState {
39:   Object.freeze(state.warehouse)
40:   Object.freeze(state.progression)
41:   if (state.consequence) Object.freeze(state.consequence)
42:   state.history.forEach(Object.freeze)
43:   Object.freeze(state.history)
44:   return Object.freeze(state)
45: }
46: 
47: export function createWorld(): WorldState {
48:   return freezeWorld({
49:     schemaVersion: 1,
50:     scenarioVersion: 'capacity-pressure-v1',
51:     source: 'simulation',
52:     role: 'technician',
53:     stage: 'briefing',
54:     revision: 0,
55:     warehouse: { name: 'Fictional training warehouse', availableCapacity: 100 },
56:     consequence: null,
57:     progression: { reflections: 0, completedScenarios: 0 },
58:     professionalEvidence: 'not-assessed',
59:     history: [],
60:   })
61: }
62: 
63: function parseCommand(value: unknown): WorldCommand | null {
64:   if (!value || typeof value !== 'object' || Array.isArray(value)) return null
65:   const command = value as Record<string, unknown>
66:   if (typeof command.id !== 'string' || !/^[a-zA-Z0-9_-]{1,64}$/.test(command.id)) return null
67:   if (!Number.isSafeInteger(command.expectedRevision) || (command.expectedRevision as number) < 0) return null
68:   const keys = Object.keys(command).sort().join(',')
69:   const common = { id: command.id, expectedRevision: command.expectedRevision as number }
70:   if (command.type === 'decide' && keys === 'choice,expectedRevision,id,type' &&
71:       (command.choice === 'seek-support' || command.choice === 'rush-response')) {
72:     return { ...common, type: 'decide', choice: command.choice }
73:   }
74:   if (keys === 'expectedRevision,id,type' && (command.type === 'reflect' || command.type === 'complete')) {
75:     return { ...common, type: command.type }
76:   }
77:   return null
78: }
79: 
80: function sameCommand(a: WorldCommand, b: WorldCommand): boolean {
81:   return a.id === b.id && a.expectedRevision === b.expectedRevision && a.type === b.type &&
82:     (a.type !== 'decide' || (b.type === 'decide' && a.choice === b.choice))
83: }
84: 
85: /** State is produced in-process by this module, not deserialised from a client. */
86: export function reduceWorld(state: WorldState, input: unknown): WorldResult {
87:   const command = parseCommand(input)
88:   if (!command) return { ok: false, code: 'invalid-command', state }
89:   const previous = state.history.find(event => event.id === command.id)
90:   if (previous) {
91:     return sameCommand(previous, command)
92:       ? { ok: true, state, replayed: true }
93:       : { ok: false, code: 'id-conflict', state }
94:   }
95:   if (command.expectedRevision !== state.revision) return { ok: false, code: 'stale-revision', state }
96: 
97:   let next: WorldState
98:   if (command.type === 'decide' && state.stage === 'briefing') {
99:     const supported = command.choice === 'seek-support'
100:     next = {
101:       ...state,
102:       stage: 'consequence',
103:       warehouse: { ...state.warehouse, availableCapacity: supported ? 60 : 20 },
104:       consequence: supported
105:         ? { kind: 'support-requested', summary: 'The fictional response waits for qualified support. Capacity is reserved and the customer receives an honest delay.' }
106:         : { kind: 'work-stopped', summary: 'The fictional response is stopped because site risks and support were not confirmed. Rework consumes capacity; rushing did not complete the job.' },
107:     }
108:   } else if (command.type === 'reflect' && state.stage === 'consequence') {
109:     next = { ...state, stage: 'reflected', progression: { ...state.progression, reflections: 1 } }
110:   } else if (command.type === 'complete' && state.stage === 'reflected') {
111:     next = { ...state, stage: 'complete', progression: { ...state.progression, completedScenarios: 1 } }
112:   } else {
113:     return { ok: false, code: 'invalid-stage', state }
114:   }
115:   return {
116:     ok: true,
117:     replayed: false,
118:     state: freezeWorld({
119:       ...next,
120:       source: 'simulation',
121:       professionalEvidence: 'not-assessed',
122:       revision: state.revision + 1,
123:       history: [...state.history, command],
124:     }),
125:   }
126: }
127: 
128: /** Bounded local replay, useful to test renderer-independent behaviour. */
129: export function replayWorld(commands: readonly unknown[]): WorldResult {
130:   let state = createWorld()
131:   if (commands.length > 256) return { ok: false, code: 'invalid-command', state }
132:   for (const command of commands) {
133:     const result = reduceWorld(state, command)
134:     if (!result.ok) return result
135:     state = result.state
136:   }
137:   return { ok: true, state, replayed: false }
138: }

 succeeded in 278ms:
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
24: ## Sends one command built with RWTypes. Returns the service response unchanged.
25: func send(command: Dictionary) -> Dictionary:
26: 	var r: Dictionary = await RWHttp.post_json(self, base_url + "/command", command)
27: 	if typeof(r.body) == TYPE_DICTIONARY and RWTypes.is_world_state(r.body.get("state")):
28: 		_accept(r.body.state)
29: 	return r
30: 
31: 
32: func health() -> Dictionary:
33: 	return await RWHttp.get_json(self, base_url + "/health")
34: 
35: 
36: func revision() -> int:
37: 	return int(state.get("revision", 0))
38: 
39: 
40: func _accept(next: Dictionary) -> void:
41: 	state = next
42: 	state_changed.emit(state)
client/core/http_json.gd
1: class_name RWHttp
2: extends RefCounted
3: ## Minimal JSON-over-HTTP helper. Returns {"status": int, "body": Variant, "ok": bool}.
4: ## status 0 means the request could not be made or completed.
5: 
6: 
7: static func request(owner: Node, method: HTTPClient.Method, url: String, body: Variant = null) -> Dictionary:
8: 	var http := HTTPRequest.new()
9: 	http.timeout = 10.0
10: 	owner.add_child(http)
11: 	var headers := PackedStringArray(["content-type: application/json", "accept: application/json"])
12: 	var data := "" if body == null else JSON.stringify(body)
13: 	var err := http.request(url, headers, method, data)
14: 	if err != OK:
15: 		http.queue_free()
16: 		return {"status": 0, "body": null, "ok": false, "error": err}
17: 	var res: Array = await http.request_completed
18: 	http.queue_free()
19: 	if int(res[0]) != HTTPRequest.RESULT_SUCCESS:
20: 		return {"status": 0, "body": null, "ok": false, "error": int(res[0])}
21: 	var text := (res[3] as PackedByteArray).get_string_from_utf8()
22: 	var parsed: Variant = JSON.parse_string(text) if text != "" else null
23: 	return {"status": int(res[1]), "body": parsed, "ok": int(res[1]) >= 200 and int(res[1]) < 300}
24: 
25: 
26: static func get_json(owner: Node, url: String) -> Dictionary:
27: 	return await request(owner, HTTPClient.METHOD_GET, url)
28: 
29: 
30: static func post_json(owner: Node, url: String, body: Variant) -> Dictionary:
31: 	return await request(owner, HTTPClient.METHOD_POST, url, body)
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

 succeeded in 274ms:
D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts
1: // @vitest-environment node
2: import { afterEach, describe, expect, it } from 'vitest'
3: import { createWorld, reduceWorld, type WorldResult, type WorldState } from '../scenario'
4: import { startWorldServer, type RunningWorldServer } from './http-server'
5: import { PrivilegedControlRefused, WorldService } from './world-service'
6: 
7: const decide = (id: string, expectedRevision: number, choice = 'seek-support') => ({ id, expectedRevision, type: 'decide', choice })
8: const reflect = (id: string, expectedRevision: number) => ({ id, expectedRevision, type: 'reflect' })
9: const complete = (id: string, expectedRevision: number) => ({ id, expectedRevision, type: 'complete' })
10: 
11: /** Command sequences covering accept, idempotent replay, id conflict, stale revision, wrong stage and bad input. */
12: const SEQUENCES: Record<string, unknown[]> = {
13:   happyPathSupport: [decide('a', 0), reflect('b', 1), complete('c', 2)],
14:   happyPathRush: [decide('a', 0, 'rush-response'), reflect('b', 1), complete('c', 2)],
15:   staleRevision: [decide('a', 0), reflect('b', 0), reflect('b2', 1)],
16:   staleAfterProgress: [decide('a', 0), reflect('b', 1), complete('c', 1), complete('c2', 2)],
17:   futureRevision: [decide('a', 5), decide('a2', 0)],
18:   idempotentReplay: [decide('a', 0), decide('a', 0), reflect('b', 1)],
19:   idConflict: [decide('a', 0), decide('a', 0, 'rush-response'), reflect('a', 1)],
20:   wrongStage: [reflect('a', 0), complete('b', 0), decide('c', 0)],
21:   decideTwice: [decide('a', 0), decide('b', 1)],
22:   clientSuppliedEffect: [{ ...decide('a', 0), availableCapacity: 100 }, decide('a2', 0)],
23:   clientSuppliedState: [{ id: 'x', expectedRevision: 0, type: 'decide', choice: 'seek-support', state: { stage: 'complete' } }],
24:   badInputs: [null, 7, 'decide', [], { id: '', expectedRevision: 0, type: 'reflect' }, { id: 'ok', expectedRevision: -1, type: 'reflect' }, { id: 'ok', expectedRevision: 0, type: 'teleport' }],
25: }
26: 
27: function directRun(commands: unknown[]): WorldResult[] {
28:   let state: WorldState = createWorld()
29:   return commands.map(command => {
30:     const result = reduceWorld(state, command)
31:     if (result.ok) state = result.state
32:     return result
33:   })
34: }
35: 
36: describe('WorldService command-sequence parity with reduceWorld', () => {
37:   for (const [name, commands] of Object.entries(SEQUENCES)) {
38:     it(`${name}: every result matches the reducer, and rebuild equals live state`, () => {
39:       const expected = directRun(commands)
40:       const service = new WorldService('live')
41:       commands.forEach((command, index) => {
42:         const actual = service.handle(command)
43:         expect(actual).toEqual(expected[index])
44:         const rebuilt = service.rebuild()
45:         expect(rebuilt.ok).toBe(true)
46:         expect(rebuilt.state).toEqual(service.current)
47:       })
48:     })
49:   }
50: 
51:   it('the event log holds only accepted, non-replayed commands', () => {
52:     const service = new WorldService('live')
53:     for (const command of SEQUENCES.idempotentReplay) service.handle(command)
54:     expect(service.events).toEqual([decide('a', 0), reflect('b', 1)])
55:   })
56: 
57:   it('a client-supplied effect value is rejected and changes nothing (NEG-2a shape)', () => {
58:     const service = new WorldService('live')
59:     const before = service.current
60:     const result = service.handle({ ...decide('a', 0), availableCapacity: 100 })
61:     expect(result).toMatchObject({ ok: false, code: 'invalid-command' })
62:     expect(service.current).toBe(before)
63:   })
64: })
65: 
66: describe('privileged controls', () => {
67:   it('live service refuses every privileged control', () => {
68:     const service = new WorldService('live')
69:     expect(() => service.testReset()).toThrow(PrivilegedControlRefused)
70:     expect(() => service.testLoadFixture([])).toThrow(PrivilegedControlRefused)
71:     expect(() => service.testGoto('complete')).toThrow(PrivilegedControlRefused)
72:   })
73: 
74:   it('goto reaches each stage only through ordinary commands', () => {
75:     const service = new WorldService('test')
76:     for (const stage of ['briefing', 'consequence', 'reflected', 'complete'] as const) {
77:       const result = service.testGoto(stage)
78:       expect(result.ok).toBe(true)
79:       expect(service.current.stage).toBe(stage)
80:       expect(service.rebuild().state).toEqual(service.current)
81:       expect(service.current.professionalEvidence).toBe('not-assessed')
82:     }
83:   })
84: 
85:   it('a fixture containing an invalid or stale command is refused whole and leaves state unchanged', () => {
86:     const service = new WorldService('test')
87:     service.testGoto('consequence')
88:     const before = service.current
89:     expect(service.testLoadFixture([decide('a', 0), reflect('b', 0)])).toMatchObject({ ok: false, code: 'stale-revision' })
90:     expect(service.testLoadFixture([decide('a', 0), { id: 'b', expectedRevision: 1, type: 'reflect', stage: 'complete' }]))
91:       .toMatchObject({ ok: false, code: 'invalid-command' })
92:     expect(service.current).toBe(before)
93:   })
94: 
95:   it('normal commands in the test service still pass revision and stage checks', () => {
96:     const service = new WorldService('test')
97:     service.testGoto('reflected')
98:     expect(service.handle(complete('late', 0))).toMatchObject({ ok: false, code: 'stale-revision' })
99:     expect(service.handle(reflect('again', 2))).toMatchObject({ ok: false, code: 'invalid-stage' })
100:     expect(service.handle(complete('done', 2))).toMatchObject({ ok: true })
101:   })
102: 
103:   it('unknown goto targets are refused', () => {
104:     const service = new WorldService('test')
105:     expect(service.testGoto('nowhere')).toMatchObject({ ok: false, code: 'invalid-command' })
106:     expect(service.testGoto('__proto__')).toMatchObject({ ok: false, code: 'invalid-command' })
107:   })
108: })
109: 
110: describe('HTTP transport', () => {
111:   let running: RunningWorldServer | undefined
112:   afterEach(async () => {
113:     await running?.close()
114:     running = undefined
115:   })
116: 
117:   const post = (path: string, body: unknown) =>
118:     fetch(`${running!.url}${path}`, { method: 'POST', headers: { 'content-type': 'application/json' }, body: typeof body === 'string' ? body : JSON.stringify(body) })
119: 
120:   it('refuses to bind anywhere but loopback', async () => {
121:     await expect(startWorldServer({ mode: 'test', host: '0.0.0.0' })).rejects.toThrow(/loopback/)
122:     await expect(startWorldServer({ mode: 'live', host: '0.0.0.0' })).rejects.toThrow(/loopback/)
123:   })
124: 
125:   it('command-sequence parity over HTTP for every sequence', async () => {
126:     for (const commands of Object.values(SEQUENCES)) {
127:       running = await startWorldServer({ mode: 'live' })
128:       const expected = directRun(commands)
129:       for (let i = 0; i < commands.length; i++) {
130:         const response = await post('/command', commands[i])
131:         const body = await response.json()
132:         expect(body).toEqual(JSON.parse(JSON.stringify(expected[i])))
133:         expect(response.status).toBe(expected[i].ok ? 200 : expected[i].ok === false && (expected[i] as { code: string }).code === 'invalid-command' ? 400 : 409)
134:       }
135:       const world = await (await fetch(`${running.url}/world`)).json()
136:       expect(world.state).toEqual(JSON.parse(JSON.stringify(running.service.current)))
137:       await running.close()
138:       running = undefined
139:     }
140:   })
141: 
142:   it('live mode does not mount /test routes', async () => {
143:     running = await startWorldServer({ mode: 'live' })
144:     for (const path of ['/test/reset', '/test/fixture', '/test/goto']) {
145:       const response = await post(path, { stage: 'complete', commands: [] })
146:       expect(response.status).toBe(404)
147:     }
148:     expect(running.service.current.stage).toBe('briefing')
149:     const health = await (await fetch(`${running.url}/health`)).json()
150:     expect(health.mode).toBe('live')
151:   })
152: 
153:   it('test mode exposes privileged controls that still go through the reducer', async () => {
154:     running = await startWorldServer({ mode: 'test' })
155:     expect((await post('/test/goto', { stage: 'reflected' })).status).toBe(200)
156:     expect(running.service.current.stage).toBe('reflected')
157:     const stale = await post('/test/fixture', { commands: [decide('a', 0), reflect('b', 0)] })
158:     expect(stale.status).toBe(409)
159:     expect(running.service.current.stage).toBe('reflected')
160:     expect((await post('/test/reset', {})).status).toBe(200)
161:     expect(running.service.current.stage).toBe('briefing')
162:     expect((await fetch(`${running.url}/test/reset`)).status).toBe(405)
163:   })
164: 
165:   it('rejects malformed and oversized bodies without changing state', async () => {
166:     running = await startWorldServer({ mode: 'live' })
167:     expect((await post('/command', '{not json')).status).toBe(400)
168:     expect((await post('/command', JSON.stringify({ pad: 'x'.repeat(20_000) }))).status).toBe(413)
169:     expect(running.service.current.revision).toBe(0)
170:   })
171: })
D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/check.cmd
1: @echo off
2: rem UNI-2951 service checks: vitest for restoration-world, then a strict type check of the new files only.
3: cd /d %~dp0\..\..\..\..
4: call node_modules\.bin\vitest.cmd run src/lib/restoration-world
5: if errorlevel 1 exit /b 1
6: call node_modules\.bin\tsc.cmd --noEmit --strict --target ES2022 --module esnext --moduleResolution bundler --types node --skipLibCheck --resolveJsonModule src/lib/restoration-world/scenario.ts src/lib/restoration-world/service/world-service.ts src/lib/restoration-world/service/http-server.ts src/lib/restoration-world/service/serve.ts src/lib/restoration-world/schema/gen-gdscript.ts
7: if errorlevel 1 exit /b 1
8: echo CHECKS PASSED

codex
Revision checks and direct/HTTP parity tests are present. The permission requirement appears unmet: normal commands have no actor or role permission check, and the negative test covers stage validity instead. I’m checking the completion, export, schema, and benchmark evidence next.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths='"'client/harness/runs/p4-negative.json','receipts/phase4/p4-negative.record.json','receipts/phase4/control-live-service.record.json','receipts/phase4/control/run-harness.json'; foreach ("'$p in $paths) { $p; $n=0; Get-Content -LiteralPath $p | ForEach-Object { $n++; '"'{0}: {1}' -f "'$n,$_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths='"'tools/run_harness.py','tools/install_templates.ps1','tools/parse_check.ps1'; foreach ("'$p in $paths) { $p; $n=0; Get-Content -LiteralPath $p | ForEach-Object { $n++; '"'{0}: {1}' -f "'$n,$_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths='"'D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts','D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/http-server.ts'; foreach ("'$p in $paths) { $p; $n=0; Get-Content -LiteralPath $p | ForEach-Object { $n++; '"'{0}: {1}' -f "'$n,$_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 248ms:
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
80:             problems = check_completion.check(run_file, record) if os.path.exists(record) else ["no record written"]
81:             accepted = not problems
82:             ok_all &= accepted
83:             summary["runs"][name] = {"client_exit": r.returncode, "accepted": accepted, "problems": problems}
84:             print(("ACCEPTED " if accepted else "REJECTED ") + name, problems or "")
85:     finally:
86:         stop(proc)
87: 
88:     # Control: a live service must be refused by the debug client (exit 2, error recorded).
89:     proc, url = start_service(a.service_dir, "live", 8789)
90:     try:
91:         record = os.path.join(a.out, "control-live-service.record.json")
92:         r = run_client(os.path.abspath(a.runs[0]), record, url)
93:         rec = json.load(open(record, encoding="utf-8")) if os.path.exists(record) else {}
94:         refused = r.returncode == 2 and "not the isolated test service" in str(rec.get("error", ""))
95:         ok_all &= refused
96:         summary["control_live_service_refused"] = refused
97:         print(("PASS " if refused else "FAIL ") + "control: debug client refuses to run against a live service")
98:     finally:
99:         stop(proc)
100: 
101:     summary["verdict"] = "PASS" if ok_all else "FAIL"
102:     with open(os.path.join(a.out, "run-harness.json"), "w", encoding="utf-8") as f:
103:         json.dump(summary, f, indent=2)
104:     print("RUN HARNESS:", summary["verdict"])
105:     return 0 if ok_all else 1
106: 
107: 
108: if __name__ == "__main__":
109:     sys.exit(main())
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
tools/parse_check.ps1
1: # Parse-check every GDScript file in the client (excluding third-party addons). Exit 1 on any error.
2: $root = Split-Path -Parent $PSScriptRoot
3: $client = Join-Path $root 'client'
4: $fail = 0
5: Get-ChildItem -Path $client -Recurse -Filter *.gd | Where-Object { $_.FullName -notmatch '\\addons\\|\\\.godot\\' } | ForEach-Object {
6:   $res = 'res://' + ($_.FullName.Substring($client.Length + 1) -replace '\\', '/')
7:   $out = & godot_console --headless --path $client --check-only --script $res 2>&1 | Out-String
8:   if ($LASTEXITCODE -ne 0 -or $out -match 'SCRIPT ERROR|Parse Error|ERROR:') {
9:     $fail++
10:     Write-Output "FAIL $res"
11:     Write-Output ($out -split "`n" | Select-String 'ERROR|Error' | Select-Object -First 5 | Out-String)
12:   } else {
13:     Write-Output "ok   $res"
14:   }
15: }
16: if ($fail -gt 0) { Write-Output "PARSE CHECK: $fail FAILED"; exit 1 } else { Write-Output 'PARSE CHECK: ALL OK'; exit 0 }

 succeeded in 256ms:
client/harness/runs/p4-negative.json
1: {
2:   "run_id": "p4-negative",
3:   "purpose": "Phase 4 negative tests: normal commands sent from the client are still checked by the service.",
4:   "setup": {"goto": "briefing"},
5:   "actions": [
6:     {"raw": {"id": "neg-effect", "expectedRevision": 0, "type": "decide", "choice": "seek-support", "availableCapacity": 100}},
7:     {"raw": {"id": "neg-stage", "expectedRevision": 0, "type": "complete"}},
8:     {"raw": {"id": "neg-state", "expectedRevision": 0, "type": "decide", "choice": "seek-support", "state": {"stage": "complete"}}},
9:     {"type": "decide", "choice": "rush-response"},
10:     {"raw": {"id": "neg-stale", "expectedRevision": 0, "type": "reflect"}},
11:     {"raw": {"id": "p4-negative-4", "expectedRevision": 0, "type": "decide", "choice": "seek-support"}}
12:   ],
13:   "assertions": [
14:     {"after_action": 1, "response": "status", "equals": 400},
15:     {"after_action": 1, "response": "code", "equals": "invalid-command"},
16:     {"after_action": 1, "path": "revision", "equals": 0},
17:     {"after_action": 2, "response": "code", "equals": "invalid-stage"},
18:     {"after_action": 3, "response": "code", "equals": "invalid-command"},
19:     {"after_action": 3, "path": "stage", "equals": "briefing"},
20:     {"after_action": 4, "path": "warehouse.availableCapacity", "equals": 20},
21:     {"after_action": 4, "path": "consequence.kind", "equals": "work-stopped"},
22:     {"after_action": 5, "response": "status", "equals": 409},
23:     {"after_action": 5, "response": "code", "equals": "stale-revision"},
24:     {"after_action": 6, "response": "code", "equals": "id-conflict"},
25:     {"after_action": 6, "path": "revision", "equals": 1}
26:   ],
27:   "checkpoints": [
28:     {"name": "start", "after_action": 0},
29:     {"name": "end", "after_action": 6}
30:   ]
31: }
receipts/phase4/p4-negative.record.json
1: {
2:   "actions_run": 6,
3:   "assertions_passed": 12,
4:   "assertions_run": 12,
5:   "checkpoints_hit": [
6:     "start",
7:     "end"
8:   ],
9:   "debug_build": true,
10:   "final_state": {
11:     "consequence": {
12:       "kind": "work-stopped",
13:       "summary": "The fictional response is stopped because site risks and support were not confirmed. Rework consumes capacity; rushing did not complete the job."
14:     },
15:     "history": [
16:       {
17:         "choice": "rush-response",
18:         "expectedRevision": 0.0,
19:         "id": "p4-negative-4",
20:         "type": "decide"
21:       }
22:     ],
23:     "professionalEvidence": "not-assessed",
24:     "progression": {
25:       "completedScenarios": 0.0,
26:       "reflections": 0.0
27:     },
28:     "revision": 1.0,
29:     "role": "technician",
30:     "scenarioVersion": "capacity-pressure-v1",
31:     "schemaVersion": 1.0,
32:     "source": "simulation",
33:     "stage": "consequence",
34:     "warehouse": {
35:       "availableCapacity": 20.0,
36:       "name": "Fictional training warehouse"
37:     }
38:   },
39:   "godot_version": "4.7.2-stable (official)",
40:   "responses": [
41:     {
42:       "code": "invalid-command",
43:       "status": 400
44:     },
45:     {
46:       "code": "invalid-stage",
47:       "status": 409
48:     },
49:     {
50:       "code": "invalid-command",
51:       "status": 400
52:     },
53:     {
54:       "code": "",
55:       "status": 200
56:     },
57:     {
58:       "code": "stale-revision",
59:       "status": 409
60:     },
61:     {
62:       "code": "id-conflict",
63:       "status": 409
64:     }
65:   ],
66:   "results": [
67:     {
68:       "actual": 400,
69:       "assertion": {
70:         "after_action": 1.0,
71:         "equals": 400.0,
72:         "response": "status"
73:       },
74:       "passed": true
75:     },
76:     {
77:       "actual": "invalid-command",
78:       "assertion": {
79:         "after_action": 1.0,
80:         "equals": "invalid-command",
81:         "response": "code"
82:       },
83:       "passed": true
84:     },
85:     {
86:       "actual": 0.0,
87:       "assertion": {
88:         "after_action": 1.0,
89:         "equals": 0.0,
90:         "path": "revision"
91:       },
92:       "passed": true
93:     },
94:     {
95:       "actual": "invalid-stage",
96:       "assertion": {
97:         "after_action": 2.0,
98:         "equals": "invalid-stage",
99:         "response": "code"
100:       },
101:       "passed": true
102:     },
103:     {
104:       "actual": "invalid-command",
105:       "assertion": {
106:         "after_action": 3.0,
107:         "equals": "invalid-command",
108:         "response": "code"
109:       },
110:       "passed": true
111:     },
112:     {
113:       "actual": "briefing",
114:       "assertion": {
115:         "after_action": 3.0,
116:         "equals": "briefing",
117:         "path": "stage"
118:       },
119:       "passed": true
120:     },
121:     {
122:       "actual": 20.0,
123:       "assertion": {
124:         "after_action": 4.0,
125:         "equals": 20.0,
126:         "path": "warehouse.availableCapacity"
127:       },
128:       "passed": true
129:     },
130:     {
131:       "actual": "work-stopped",
132:       "assertion": {
133:         "after_action": 4.0,
134:         "equals": "work-stopped",
135:         "path": "consequence.kind"
136:       },
137:       "passed": true
138:     },
139:     {
140:       "actual": 409,
141:       "assertion": {
142:         "after_action": 5.0,
143:         "equals": 409.0,
144:         "response": "status"
145:       },
146:       "passed": true
147:     },
148:     {
149:       "actual": "stale-revision",
150:       "assertion": {
151:         "after_action": 5.0,
152:         "equals": "stale-revision",
153:         "response": "code"
154:       },
155:       "passed": true
156:     },
157:     {
158:       "actual": "id-conflict",
159:       "assertion": {
160:         "after_action": 6.0,
161:         "equals": "id-conflict",
162:         "response": "code"
163:       },
164:       "passed": true
165:     },
166:     {
167:       "actual": 1.0,
168:       "assertion": {
169:         "after_action": 6.0,
170:         "equals": 1.0,
171:         "path": "revision"
172:       },
173:       "passed": true
174:     }
175:   ],
176:   "run_file_sha256": "8c1e3794e5762d76e736dc99a9ebb0197f15ac2dd1fcaf9b7b06a373b07f7025",
177:   "run_id": "p4-negative"
178: }
receipts/phase4/control-live-service.record.json
1: {
2:   "actions_run": 0,
3:   "assertions_passed": 0,
4:   "assertions_run": 0,
5:   "checkpoints_hit": [],
6:   "error": "service is not the isolated test service"
7: }
receipts/phase4/control/run-harness.json
1: {
2:   "client_commit": "f69213d1e02431d6d74686ba271a424558e9ced1",
3:   "service_commit": "4e901d4427c5a8bcbcb2ecd37ce19064bd65b10e",
4:   "runs": {
5:     "control-wrong-assertion": {
6:       "client_exit": 1,
7:       "accepted": false,
8:       "problems": [
9:         "assertions_passed 0 != assertions_run 1",
10:         "a result is marked failed"
11:       ]
12:     }
13:   },
14:   "control_live_service_refused": true,
15:   "verdict": "FAIL"
16: }

 succeeded in 242ms:
D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts
1: /**
2:  * UNI-2951 Phase 4: headless, event-sourced world service around the UNI-2774 reducer.
3:  * Rules live ONLY in ../scenario (reduceWorld). This module adds an append-only log of accepted
4:  * commands and the ability to rebuild state from that log. It never accepts state from a client.
5:  *
6:  * Two modes:
7:  *  - 'live': normal commands only. Privileged controls do not exist.
8:  *  - 'test': the isolated test service. Privileged controls (reset, fixture, goto) are available,
9:  *    and they work ONLY by replaying ordinary commands through reduceWorld, so every revision,
10:  *    stage and validation check still applies. Nothing can write state directly.
11:  */
12: import { createWorld, reduceWorld, replayWorld, type Stage, type WorldResult, type WorldState } from '../scenario'
13: 
14: export type ServiceMode = 'live' | 'test'
15: 
16: export class PrivilegedControlRefused extends Error {
17:   constructor() {
18:     super('privileged control refused: only the isolated test service accepts it')
19:     this.name = 'PrivilegedControlRefused'
20:   }
21: }
22: 
23: /** Canonical command path used by the test-only `goto` control. Ordinary commands, nothing else. */
24: const GOTO_PATH: Record<Stage, readonly unknown[]> = {
25:   briefing: [],
26:   consequence: [{ id: 'goto-decide', expectedRevision: 0, type: 'decide', choice: 'seek-support' }],
27:   reflected: [
28:     { id: 'goto-decide', expectedRevision: 0, type: 'decide', choice: 'seek-support' },
29:     { id: 'goto-reflect', expectedRevision: 1, type: 'reflect' },
30:   ],
31:   complete: [
32:     { id: 'goto-decide', expectedRevision: 0, type: 'decide', choice: 'seek-support' },
33:     { id: 'goto-reflect', expectedRevision: 1, type: 'reflect' },
34:     { id: 'goto-complete', expectedRevision: 2, type: 'complete' },
35:   ],
36: }
37: 
38: export class WorldService {
39:   private state: WorldState = createWorld()
40:   private readonly log: unknown[] = []
41: 
42:   constructor(readonly mode: ServiceMode) {
43:     if (mode !== 'live' && mode !== 'test') throw new Error(`unknown service mode: ${String(mode)}`)
44:   }
45: 
46:   get current(): WorldState {
47:     return this.state
48:   }
49: 
50:   /** Copy of the accepted-command log (the event stream). */
51:   get events(): readonly unknown[] {
52:     return this.log.slice()
53:   }
54: 
55:   /** Normal command path. Identical semantics to reduceWorld; accepted commands are appended to the log. */
56:   handle(input: unknown): WorldResult {
57:     const result = reduceWorld(this.state, input)
58:     if (result.ok && !result.replayed) {
59:       this.log.push(result.state.history[result.state.history.length - 1])
60:       this.state = result.state
61:     }
62:     return result
63:   }
64: 
65:   /** Rebuild from the log alone. Must equal `current` (determinism check). */
66:   rebuild(): WorldResult {
67:     return replayWorld(this.log)
68:   }
69: 
70:   // ---- privileged controls: isolated test service only ----
71: 
72:   testReset(): WorldState {
73:     this.requireTest()
74:     this.state = createWorld()
75:     this.log.length = 0
76:     return this.state
77:   }
78: 
79:   /** Load a fixture by replaying ordinary commands from a fresh world. All-or-nothing. */
80:   testLoadFixture(commands: readonly unknown[]): WorldResult {
81:     this.requireTest()
82:     if (!Array.isArray(commands)) return { ok: false, code: 'invalid-command', state: this.state }
83:     const trial = new WorldService('test')
84:     for (const command of commands) {
85:       const result = trial.handle(command)
86:       if (!result.ok) return { ok: false, code: result.code, state: this.state }
87:     }
88:     this.state = trial.state
89:     this.log.length = 0
90:     this.log.push(...trial.log)
91:     return { ok: true, state: this.state, replayed: false }
92:   }
93: 
94:   testGoto(stage: unknown): WorldResult {
95:     this.requireTest()
96:     if (typeof stage !== 'string' || !Object.prototype.hasOwnProperty.call(GOTO_PATH, stage)) {
97:       return { ok: false, code: 'invalid-command', state: this.state }
98:     }
99:     return this.testLoadFixture(GOTO_PATH[stage as Stage])
100:   }
101: 
102:   private requireTest(): void {
103:     if (this.mode !== 'test') throw new PrivilegedControlRefused()
104:   }
105: }
D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/http-server.ts
1: /**
2:  * UNI-2951: local HTTP transport for the world service, used by the Godot client and the harness.
3:  * Bound to loopback only. The Godot client sends commands; it never sends state.
4:  *
5:  * Routes (both modes):  GET /health   GET /world   POST /command
6:  * Routes (test mode):   POST /test/reset   POST /test/fixture {commands}   POST /test/goto {stage}
7:  * In live mode the /test/* routes are not mounted at all (404), and the service object refuses them too.
8:  */
9: import { createServer, type IncomingMessage, type Server, type ServerResponse } from 'node:http'
10: import type { AddressInfo } from 'node:net'
11: import { PrivilegedControlRefused, WorldService, type ServiceMode } from './world-service'
12: 
13: const LOOPBACK = new Set(['127.0.0.1', '::1'])
14: const MAX_BODY = 16 * 1024
15: 
16: export interface WorldServerOptions {
17:   mode: ServiceMode
18:   host?: string
19:   port?: number
20: }
21: 
22: export interface RunningWorldServer {
23:   server: Server
24:   service: WorldService
25:   url: string
26:   close(): Promise<void>
27: }
28: 
29: function send(res: ServerResponse, status: number, body: unknown, mode: ServiceMode): void {
30:   const text = JSON.stringify(body)
31:   res.writeHead(status, {
32:     'content-type': 'application/json; charset=utf-8',
33:     'cache-control': 'no-store',
34:     'x-rw-service-mode': mode,
35:   })
36:   res.end(text)
37: }
38: 
39: function readJson(req: IncomingMessage): Promise<{ ok: true; value: unknown } | { ok: false; status: number }> {
40:   return new Promise(resolve => {
41:     const chunks: Buffer[] = []
42:     let size = 0
43:     let done = false
44:     req.on('data', (chunk: Buffer) => {
45:       if (done) return
46:       size += chunk.length
47:       if (size > MAX_BODY) {
48:         done = true
49:         resolve({ ok: false, status: 413 })
50:         req.resume()
51:         return
52:       }
53:       chunks.push(chunk)
54:     })
55:     req.on('end', () => {
56:       if (done) return
57:       done = true
58:       try {
59:         resolve({ ok: true, value: JSON.parse(Buffer.concat(chunks).toString('utf8')) })
60:       } catch {
61:         resolve({ ok: false, status: 400 })
62:       }
63:     })
64:     req.on('error', () => {
65:       if (!done) {
66:         done = true
67:         resolve({ ok: false, status: 400 })
68:       }
69:     })
70:   })
71: }
72: 
73: /** HTTP status for a reducer result. 200 for accepted or idempotent replay; 409 for conflicts. */
74: export function statusFor(result: { ok: boolean; code?: string }): number {
75:   if (result.ok) return 200
76:   if (result.code === 'invalid-command') return 400
77:   return 409
78: }
79: 
80: export function startWorldServer(options: WorldServerOptions): Promise<RunningWorldServer> {
81:   const mode = options.mode
82:   const host = options.host ?? '127.0.0.1'
83:   if (!LOOPBACK.has(host)) {
84:     return Promise.reject(new Error(`world service binds to loopback only (got ${host})`))
85:   }
86:   const service = new WorldService(mode)
87: 
88:   const server = createServer(async (req, res) => {
89:     const path = (req.url ?? '/').split('?')[0]
90:     try {
91:       if (req.method === 'GET' && path === '/health') {
92:         return send(res, 200, { mode, schemaVersion: 1, scenarioVersion: service.current.scenarioVersion }, mode)
93:       }
94:       if (req.method === 'GET' && path === '/world') {
95:         return send(res, 200, { ok: true, state: service.current }, mode)
96:       }
97:       if (req.method === 'POST' && path === '/command') {
98:         const body = await readJson(req)
99:         if (!body.ok) return send(res, body.status, { ok: false, code: 'invalid-command', state: service.current }, mode)
100:         const result = service.handle(body.value)
101:         return send(res, statusFor(result), result, mode)
102:       }
103:       if (path.startsWith('/test/')) {
104:         if (mode !== 'test') return send(res, 404, { ok: false, code: 'not-found' }, mode)
105:         if (req.method !== 'POST') return send(res, 405, { ok: false, code: 'method-not-allowed' }, mode)
106:         const body = await readJson(req)
107:         if (!body.ok) return send(res, body.status, { ok: false, code: 'invalid-command', state: service.current }, mode)
108:         const value = (body.value ?? {}) as Record<string, unknown>
109:         if (path === '/test/reset') return send(res, 200, { ok: true, state: service.testReset() }, mode)
110:         if (path === '/test/fixture') {
111:           const result = service.testLoadFixture(value.commands as unknown[])
112:           return send(res, statusFor(result), result, mode)
113:         }
114:         if (path === '/test/goto') {
115:           const result = service.testGoto(value.stage)
116:           return send(res, statusFor(result), result, mode)
117:         }
118:         return send(res, 404, { ok: false, code: 'not-found' }, mode)
119:       }
120:       return send(res, 404, { ok: false, code: 'not-found' }, mode)
121:     } catch (error) {
122:       if (error instanceof PrivilegedControlRefused) return send(res, 403, { ok: false, code: 'privileged-refused' }, mode)
123:       return send(res, 500, { ok: false, code: 'internal-error' }, mode)
124:     }
125:   })
126: 
127:   return new Promise((resolve, reject) => {
128:     server.once('error', reject)
129:     server.listen(options.port ?? 0, host, () => {
130:       const address = server.address() as AddressInfo
131:       const shownHost = address.family === 'IPv6' ? `[${address.address}]` : address.address
132:       resolve({
133:         server,
134:         service,
135:         url: `http://${shownHost}:${address.port}`,
136:         close: () => new Promise<void>((done, fail) => server.close(err => (err ? fail(err) : done()))),
137:       })
138:     })
139:   })
140: }

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths='"'tools/check_types.py','D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema/gen-gdscript.ts','D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema/schema.test.ts','client/core/rw_types.gd'; foreach ("'$p in $paths) { $p; $n=0; Get-Content -LiteralPath $p | ForEach-Object { $n++; '"'{0}: {1}' -f "'$n,$_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths='"'tools/check_completion.py','client/harness/benchmark.gd','tools/bench.py','tools/bench_config.json','receipts/phase4/bench-selftest.json'; foreach ("'$p in $paths) { $p; $n=0; Get-Content -LiteralPath $p | ForEach-Object { $n++; '"'{0}: {1}' -f "'$n,$_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths='"'tools/export_check.py','client/harness/probe.gd','receipts/phase4/export-check.json','client/export_presets.cfg','client/project.godot'; foreach ("'$p in $paths) { $p; $n=0; Get-Content -LiteralPath $p | ForEach-Object { $n++; '"'{0}: {1}' -f "'$n,$_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 222ms:
tools/check_types.py
1: """Fail if client/core/rw_types.gd was not generated from the current world.schema.json (stale types).
2: Usage: python tools/check_types.py [--schema <path to world.schema.json>]"""
3: import argparse
4: import hashlib
5: import os
6: import re
7: import sys
8: 
9: ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
10: DEFAULT_SCHEMA = r"D:\ug-wt-rw-service\apps\web\src\lib\restoration-world\schema\world.schema.json"
11: 
12: 
13: def main():
14:     ap = argparse.ArgumentParser()
15:     ap.add_argument("--schema", default=DEFAULT_SCHEMA)
16:     a = ap.parse_args()
17:     text = open(a.schema, encoding="utf-8").read().replace("\r\n", "\n")
18:     want = hashlib.sha256(text.encode("utf-8")).hexdigest()
19:     gd = open(os.path.join(ROOT, "client", "core", "rw_types.gd"), encoding="utf-8").read()
20:     m = re.search(r'const SCHEMA_SHA256 := "([0-9a-f]{64})"', gd)
21:     have = m.group(1) if m else None
22:     if have != want:
23:         print(f"STALE TYPES: rw_types.gd has {have}, schema is {want}. Regenerate with gen-gdscript.ts.")
24:         return 1
25:     print(f"TYPES CURRENT: {want}")
26:     return 0
27: 
28: 
29: if __name__ == "__main__":
30:     sys.exit(main())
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
11: 
12: const here = dirname(fileURLToPath(import.meta.url))
13: const schemaPath = join(here, 'world.schema.json')
14: 
15: export function schemaSha256(text: string): string {
16:   // Normalise line endings so the hash is the same on Windows and Linux checkouts.
17:   return createHash('sha256').update(text.replace(/\r\n/g, '\n'), 'utf8').digest('hex')
18: }
19: 
20: function constName(value: string): string {
21:   return value.toUpperCase().replace(/[^A-Z0-9]+/g, '_')
22: }
23: 
24: export function generate(schemaText: string): string {
25:   const schema = JSON.parse(schemaText) as { $defs: Record<string, { enum?: unknown[]; required?: string[] }> }
26:   const defs = schema.$defs
27:   const lines: string[] = []
28:   lines.push('# GENERATED from apps/web/src/lib/restoration-world/schema/world.schema.json. Do not edit.')
29:   lines.push('# Values only. Rules live in the service (scenario.ts); the client owns none.')
30:   lines.push('class_name RWTypes')
31:   lines.push('extends RefCounted')
32:   lines.push('')
33:   lines.push(`const SCHEMA_SHA256 := "${schemaSha256(schemaText)}"`)
34:   lines.push('const SCHEMA_VERSION := 1')
35:   lines.push('')
36:   for (const name of ['Stage', 'Choice', 'CommandType', 'ResultCode', 'ConsequenceKind', 'ServiceMode']) {
37:     const values = (defs[name].enum ?? []) as string[]
38:     for (const value of values) lines.push(`const ${constName(name)}_${constName(value)} := "${value}"`)
39:     lines.push(`const ${constName(name)}_ALL: Array[String] = [${values.map(v => `"${v}"`).join(', ')}]`)
40:     lines.push('')
41:   }
42:   const required = (defs.WorldState.required ?? []) as string[]
43:   lines.push(`const WORLD_STATE_KEYS: Array[String] = [${required.map(v => `"${v}"`).join(', ')}]`)
44:   lines.push('')
45:   lines.push('static func decide(id: String, expected_revision: int, choice: String) -> Dictionary:')
46:   lines.push('\tassert(CHOICE_ALL.has(choice))')
47:   lines.push('\treturn {"id": id, "expectedRevision": expected_revision, "type": COMMANDTYPE_DECIDE, "choice": choice}')
48:   lines.push('')
49:   lines.push('static func reflect(id: String, expected_revision: int) -> Dictionary:')
50:   lines.push('\treturn {"id": id, "expectedRevision": expected_revision, "type": COMMANDTYPE_REFLECT}')
51:   lines.push('')
52:   lines.push('static func complete(id: String, expected_revision: int) -> Dictionary:')
53:   lines.push('\treturn {"id": id, "expectedRevision": expected_revision, "type": COMMANDTYPE_COMPLETE}')
54:   lines.push('')
55:   lines.push('## True when a state dictionary from the service has exactly the schema keys.')
56:   lines.push('static func is_world_state(value: Variant) -> bool:')
57:   lines.push('\tif typeof(value) != TYPE_DICTIONARY:')
58:   lines.push('\t\treturn false')
59:   lines.push('\tvar keys: Array = (value as Dictionary).keys()')
60:   lines.push('\tif keys.size() != WORLD_STATE_KEYS.size():')
61:   lines.push('\t\treturn false')
62:   lines.push('\tfor key in WORLD_STATE_KEYS:')
63:   lines.push('\t\tif not (value as Dictionary).has(key):')
64:   lines.push('\t\t\treturn false')
65:   lines.push('\treturn STAGE_ALL.has(String((value as Dictionary)["stage"]))')
66:   lines.push('')
67:   return lines.join('\n')
68: }
69: 
70: if (process.argv[1] && fileURLToPath(import.meta.url) === process.argv[1]) {
71:   const out = process.argv[2]
72:   if (!out) {
73:     process.stderr.write('usage: gen-gdscript.ts <out.gd>\n')
74:     process.exit(2)
75:   }
76:   writeFileSync(out, generate(readFileSync(schemaPath, 'utf8')), 'utf8')
77:   process.stdout.write(`wrote ${out}\n`)
78: }
D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema/schema.test.ts
1: // @vitest-environment node
2: import { readFileSync } from 'node:fs'
3: import { dirname, join } from 'node:path'
4: import { fileURLToPath } from 'node:url'
5: import { describe, expect, it } from 'vitest'
6: import { createWorld, reduceWorld, type WorldState } from '../scenario'
7: import { WorldService } from '../service/world-service'
8: import { generate, schemaSha256 } from './gen-gdscript'
9: 
10: const schemaText = readFileSync(join(dirname(fileURLToPath(import.meta.url)), 'world.schema.json'), 'utf8')
11: const defs = JSON.parse(schemaText).$defs
12: 
13: function statesForEveryStage(): WorldState[] {
14:   const service = new WorldService('test')
15:   return (['briefing', 'consequence', 'reflected', 'complete'] as const).map(stage => {
16:     service.testGoto(stage)
17:     return service.current
18:   })
19: }
20: 
21: describe('world.schema.json matches the reducer it describes', () => {
22:   it('WorldState required keys are exactly the keys the reducer produces', () => {
23:     for (const state of statesForEveryStage()) {
24:       expect(Object.keys(state).sort()).toEqual([...defs.WorldState.required].sort())
25:     }
26:   })
27: 
28:   it('every stage the reducer reaches is in the Stage enum, and every enum value is reachable', () => {
29:     expect(statesForEveryStage().map(s => s.stage)).toEqual(defs.Stage.enum)
30:   })
31: 
32:   it('every result code the reducer returns is in the ResultCode enum', () => {
33:     const world = createWorld()
34:     const codes = new Set<string>()
35:     for (const input of [null, { id: 'a', expectedRevision: 1, type: 'reflect' }, { id: 'a', expectedRevision: 0, type: 'reflect' }]) {
36:       const result = reduceWorld(world, input)
37:       if (!result.ok) codes.add(result.code)
38:     }
39:     const accepted = reduceWorld(world, { id: 'a', expectedRevision: 0, type: 'decide', choice: 'seek-support' })
40:     if (accepted.ok) {
41:       const conflict = reduceWorld(accepted.state, { id: 'a', expectedRevision: 0, type: 'decide', choice: 'rush-response' })
42:       if (!conflict.ok) codes.add(conflict.code)
43:     }
44:     expect([...codes].sort()).toEqual([...defs.ResultCode.enum].sort())
45:   })
46: 
47:   it('both consequence kinds are produced and listed', () => {
48:     const kinds = (['seek-support', 'rush-response'] as const).map(choice => {
49:       const result = reduceWorld(createWorld(), { id: 'a', expectedRevision: 0, type: 'decide', choice })
50:       return result.ok ? result.state.consequence?.kind : undefined
51:     })
52:     expect(kinds).toEqual(defs.ConsequenceKind.enum)
53:   })
54: })
55: 
56: describe('GDScript generation', () => {
57:   it('embeds the schema hash and is deterministic', () => {
58:     const a = generate(schemaText)
59:     expect(a).toContain(`const SCHEMA_SHA256 := "${schemaSha256(schemaText)}"`)
60:     expect(generate(schemaText)).toBe(a)
61:   })
62: 
63:   it('hash ignores CRLF vs LF', () => {
64:     expect(schemaSha256('a\r\nb')).toBe(schemaSha256('a\nb'))
65:   })
66: })
client/core/rw_types.gd
1: # GENERATED from apps/web/src/lib/restoration-world/schema/world.schema.json. Do not edit.
2: # Values only. Rules live in the service (scenario.ts); the client owns none.
3: class_name RWTypes
4: extends RefCounted
5: 
6: const SCHEMA_SHA256 := "5af9dda28873b141929efd008e2d599f7ffcd91873931bf4457abe2857666af5"
7: const SCHEMA_VERSION := 1
8: 
9: const STAGE_BRIEFING := "briefing"
10: const STAGE_CONSEQUENCE := "consequence"
11: const STAGE_REFLECTED := "reflected"
12: const STAGE_COMPLETE := "complete"
13: const STAGE_ALL: Array[String] = ["briefing", "consequence", "reflected", "complete"]
14: 
15: const CHOICE_SEEK_SUPPORT := "seek-support"
16: const CHOICE_RUSH_RESPONSE := "rush-response"
17: const CHOICE_ALL: Array[String] = ["seek-support", "rush-response"]
18: 
19: const COMMANDTYPE_DECIDE := "decide"
20: const COMMANDTYPE_REFLECT := "reflect"
21: const COMMANDTYPE_COMPLETE := "complete"
22: const COMMANDTYPE_ALL: Array[String] = ["decide", "reflect", "complete"]
23: 
24: const RESULTCODE_INVALID_COMMAND := "invalid-command"
25: const RESULTCODE_ID_CONFLICT := "id-conflict"
26: const RESULTCODE_STALE_REVISION := "stale-revision"
27: const RESULTCODE_INVALID_STAGE := "invalid-stage"
28: const RESULTCODE_ALL: Array[String] = ["invalid-command", "id-conflict", "stale-revision", "invalid-stage"]
29: 
30: const CONSEQUENCEKIND_SUPPORT_REQUESTED := "support-requested"
31: const CONSEQUENCEKIND_WORK_STOPPED := "work-stopped"
32: const CONSEQUENCEKIND_ALL: Array[String] = ["support-requested", "work-stopped"]
33: 
34: const SERVICEMODE_LIVE := "live"
35: const SERVICEMODE_TEST := "test"
36: const SERVICEMODE_ALL: Array[String] = ["live", "test"]
37: 
38: const WORLD_STATE_KEYS: Array[String] = ["schemaVersion", "scenarioVersion", "source", "role", "stage", "revision", "warehouse", "consequence", "progression", "professionalEvidence", "history"]
39: 
40: static func decide(id: String, expected_revision: int, choice: String) -> Dictionary:
41: 	assert(CHOICE_ALL.has(choice))
42: 	return {"id": id, "expectedRevision": expected_revision, "type": COMMANDTYPE_DECIDE, "choice": choice}
43: 
44: static func reflect(id: String, expected_revision: int) -> Dictionary:
45: 	return {"id": id, "expectedRevision": expected_revision, "type": COMMANDTYPE_REFLECT}
46: 
47: static func complete(id: String, expected_revision: int) -> Dictionary:
48: 	return {"id": id, "expectedRevision": expected_revision, "type": COMMANDTYPE_COMPLETE}
49: 
50: ## True when a state dictionary from the service has exactly the schema keys.
51: static func is_world_state(value: Variant) -> bool:
52: 	if typeof(value) != TYPE_DICTIONARY:
53: 		return false
54: 	var keys: Array = (value as Dictionary).keys()
55: 	if keys.size() != WORLD_STATE_KEYS.size():
56: 		return false
57: 	for key in WORLD_STATE_KEYS:
58: 		if not (value as Dictionary).has(key):
59: 			return false
60: 	return STAGE_ALL.has(String((value as Dictionary)["stage"]))

 succeeded in 211ms:
tools/check_completion.py
1: """Completion-record runner check. Rejects any scripted run whose record does not match its run file.
2: 
3: Rejects when ANY of these hold:
4:   - the record has an error, or is missing a required field
5:   - run_file_sha256 differs from the run file on disk (record is for a different or edited file)
6:   - actions_run != number of actions in the run file
7:   - assertions_run != number of assertions in the run file
8:   - assertions_passed != assertions_run
9:   - checkpoints_hit is not exactly the run file's checkpoints, in order (missing, extra or reordered)
10:   - results length differs from assertions_run, or any result is marked failed
11: 
12: Usage: python tools/check_completion.py <run.json> <record.json>    exit 0 = accepted, 1 = rejected
13: """
14: import hashlib
15: import json
16: import sys
17: 
18: REQUIRED = ["run_id", "run_file_sha256", "actions_run", "assertions_run", "assertions_passed", "checkpoints_hit", "results"]
19: 
20: 
21: def check(run_path, record_path):
22:     problems = []
23:     with open(run_path, "rb") as f:
24:         raw = f.read()
25:     spec = json.loads(raw.decode("utf-8"))
26:     try:
27:         with open(record_path, encoding="utf-8") as f:
28:             rec = json.load(f)
29:     except (OSError, ValueError) as e:
30:         return [f"record unreadable: {e}"]
31:     if not isinstance(rec, dict):
32:         return ["record is not an object"]
33:     if "error" in rec:
34:         problems.append(f"run reported error: {rec['error']}")
35:     for k in REQUIRED:
36:         if k not in rec:
37:             problems.append(f"missing field: {k}")
38:     if problems:
39:         return problems
40: 
41:     if rec["run_id"] != spec.get("run_id"):
42:         problems.append(f"run_id {rec['run_id']!r} != {spec.get('run_id')!r}")
43:     if str(rec["run_file_sha256"]).lower() != hashlib.sha256(raw).hexdigest():
44:         problems.append("run_file_sha256 does not match the run file on disk")
45:     n_actions = len(spec.get("actions", []))
46:     n_assert = len(spec.get("assertions", []))
47:     expected_cps = [c["name"] for c in spec.get("checkpoints", [])]
48:     if rec["actions_run"] != n_actions:
49:         problems.append(f"actions_run {rec['actions_run']} != {n_actions} in run file")
50:     if rec["assertions_run"] != n_assert:
51:         problems.append(f"assertions_run {rec['assertions_run']} != {n_assert} in run file")
52:     if rec["assertions_passed"] != rec["assertions_run"]:
53:         problems.append(f"assertions_passed {rec['assertions_passed']} != assertions_run {rec['assertions_run']}")
54:     if list(rec["checkpoints_hit"]) != expected_cps:
55:         problems.append(f"checkpoints_hit {rec['checkpoints_hit']} != required {expected_cps}")
56:     results = rec["results"]
57:     if not isinstance(results, list) or len(results) != rec["assertions_run"]:
58:         problems.append("results length does not match assertions_run")
59:     elif any(not r.get("passed") for r in results):
60:         problems.append("a result is marked failed")
61:     return problems
62: 
63: 
64: def main(argv):
65:     if len(argv) != 3:
66:         print(__doc__)
67:         return 2
68:     problems = check(argv[1], argv[2])
69:     if problems:
70:         print("REJECTED")
71:         for p in problems:
72:             print(" -", p)
73:         return 1
74:     print("ACCEPTED")
75:     return 0
76: 
77: 
78: if __name__ == "__main__":
79:     sys.exit(main(sys.argv))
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
20: 
21: 
22: func run(out_path: String) -> void:
23: 	_out = out_path
24: 	var boot: GDScript = load("res://core/boot.gd")
25: 	_warmup_s = float(_arg(boot, "--rw-bench-warmup=", "60"))
26: 	_duration_s = float(_arg(boot, "--rw-bench-duration=", "300"))
27: 	_stall_ms = float(_arg(boot, "--rw-bench-stall-ms=", "100"))
28: 	var w := int(_arg(boot, "--rw-bench-width=", "1920"))
29: 	var h := int(_arg(boot, "--rw-bench-height=", "1080"))
30: 	DisplayServer.window_set_vsync_mode(DisplayServer.VSYNC_DISABLED)
31: 	Engine.max_fps = 0
32: 	DisplayServer.window_set_size(Vector2i(w, h))
33: 	var scene_path := _arg(boot, "--rw-bench-scene=", DEFAULT_SCENE)
34: 	get_tree().change_scene_to_file(scene_path)
35: 	_started_us = Time.get_ticks_usec()
36: 	_last_us = _started_us
37: 	process_priority = -1000
38: 
39: 
40: func _process(_delta: float) -> void:
41: 	if _out == "" or _done:
42: 		return
43: 	var now := Time.get_ticks_usec()
44: 	var elapsed_s := float(now - _started_us) / 1_000_000.0
45: 	if not _measuring:
46: 		if elapsed_s >= _warmup_s:
47: 			_measuring = true
48: 			_started_us = now
49: 		_last_us = now
50: 		return
51: 	_frames_ms.append(float(now - _last_us) / 1000.0)
52: 	_last_us = now
53: 	if elapsed_s >= _duration_s:
54: 		_finish(elapsed_s)
55: 
56: 
57: func _finish(measured_s: float) -> void:
58: 	_done = true
59: 	var sorted := _frames_ms.duplicate()
60: 	sorted.sort()
61: 	var n := sorted.size()
62: 	var total_ms := 0.0
63: 	for v in sorted:
64: 		total_ms += v
65: 	var worst_count := maxi(1, int(ceil(n * 0.01)))
66: 	var worst_total := 0.0
67: 	for i in range(n - worst_count, n):
68: 		worst_total += sorted[i]
69: 	var stalls := 0
70: 	for v in sorted:
71: 		if v > _stall_ms:
72: 			stalls += 1
73: 	var vp := get_viewport().get_visible_rect().size
74: 	var report := {
75: 		"method": "live wall-clock frame times (Time.get_ticks_usec per frame), vsync off, uncapped",
76: 		"warmup_s": _warmup_s,
77: 		"duration_s": _duration_s,
78: 		"measured_s": measured_s,
79: 		"frames": n,
80: 		"avg_fps": (n / (total_ms / 1000.0)) if total_ms > 0.0 else 0.0,
81: 		"avg_frame_ms": (total_ms / n) if n > 0 else 0.0,
82: 		"one_percent_low_fps": (1000.0 / (worst_total / worst_count)) if worst_total > 0.0 else 0.0,
83: 		"p99_frame_ms": sorted[clampi(int(ceil(n * 0.99)) - 1, 0, n - 1)] if n > 0 else 0.0,
84: 		"max_frame_ms": sorted[n - 1] if n > 0 else 0.0,
85: 		"stall_threshold_ms": _stall_ms,
86: 		"stalls": stalls,
87: 		"settings": {
88: 			"resolution": "%dx%d" % [int(vp.x), int(vp.y)],
89: 			"renderer": String(ProjectSettings.get_setting("rendering/renderer/rendering_method")),
90: 			"vsync": "disabled",
91: 			"debug_build": OS.is_debug_build(),
92: 			"adapter": RenderingServer.get_video_adapter_name(),
93: 			"driver": RenderingServer.get_current_rendering_driver_name(),
94: 			"godot_version": Engine.get_version_info().string,
95: 		},
96: 	}
97: 	var f := FileAccess.open(_out, FileAccess.WRITE)
98: 	f.store_string(JSON.stringify(report, "  "))
99: 	f.close()
100: 	get_tree().quit(0)
101: 
102: 
103: static func _arg(boot: GDScript, prefix: String, fallback: String) -> String:
104: 	var v: String = boot.user_arg(prefix)
105: 	return v if v != "" else fallback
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
48:         print("BENCH FAILED TO RUN", r.returncode, r.stderr[-1500:])
49:         return 1
50:     report = json.load(open(report_path, encoding="utf-8"))
51:     report["thresholds_stated_in_advance"] = cfg["thresholds"]
52:     report["evaluation"] = {"mode": "record-only (before L22)", "would_pass": evaluate(report, cfg)}
53:     with open(report_path, "w", encoding="utf-8") as f:
54:         json.dump(report, f, indent=2)
55:     print(f"frames={report['frames']} avg_fps={report['avg_fps']:.1f} 1%low={report['one_percent_low_fps']:.1f} "
56:           f"p99={report['p99_frame_ms']:.2f}ms max={report['max_frame_ms']:.2f}ms stalls={report['stalls']} "
57:           f"adapter={report['settings']['adapter']} res={report['settings']['resolution']}")
58:     print("BENCH RECORDED (record-only):", report_path)
59:     return 0
60: 
61: 
62: if __name__ == "__main__":
63:     sys.exit(main())
tools/bench_config.json
1: {
2:   "source": "LEVEL_MANIFEST v0.5, PRF-22 (proposed; pending founder confirmation)",
3:   "pass_condition_applies_from": "L22",
4:   "before_L22": "record-only: numbers are recorded, never used as a pass or fail",
5:   "settings": {"width": 1920, "height": 1080, "preset": "medium", "vsync": "disabled", "warmup_s": 60, "duration_s": 300},
6:   "thresholds": {"avg_fps_min": 60, "one_percent_low_fps_min": 45, "stall_threshold_ms": 100, "allowed_stalls": null},
7:   "open": "allowed_stalls is not yet stated; founder to confirm with PRF-22 (review D3 note 5)"
8: }
receipts/phase4/bench-selftest.json
1: {
2:   "avg_fps": 292.02643177533,
3:   "avg_frame_ms": 3.42434756306357,
4:   "duration_s": 30.0,
5:   "frames": 8761,
6:   "max_frame_ms": 12.33,
7:   "measured_s": 30.000709,
8:   "method": "live wall-clock frame times (Time.get_ticks_usec per frame), vsync off, uncapped",
9:   "one_percent_low_fps": 106.564106786923,
10:   "p99_frame_ms": 8.673,
11:   "settings": {
12:     "adapter": "NVIDIA GeForce GTX 1050",
13:     "debug_build": false,
14:     "driver": "vulkan",
15:     "godot_version": "4.7.2-stable (official)",
16:     "renderer": "forward_plus",
17:     "resolution": "1920x1080",
18:     "vsync": "disabled"
19:   },
20:   "stall_threshold_ms": 100.0,
21:   "stalls": 0,
22:   "warmup_s": 10.0,
23:   "thresholds_stated_in_advance": {
24:     "avg_fps_min": 60,
25:     "one_percent_low_fps_min": 45,
26:     "stall_threshold_ms": 100,
27:     "allowed_stalls": null
28:   },
29:   "evaluation": {
30:     "mode": "record-only (before L22)",
31:     "would_pass": {
32:       "avg_fps": true,
33:       "one_percent_low_fps": true
34:     }
35:   }
36: }

 succeeded in 210ms:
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
101:     for kind in ("player", "debug"):
102:         exe, pck = export(kind)
103:         result[kind] = {"exe_sha256": sha256(exe), "pck_sha256": sha256(pck), "scan": scan(pck), "probe": probe(exe, os.path.dirname(exe))}
104: 
105:     p, d = result["player"], result["debug"]
106:     checks = {
107:         "player_scan_clean": p["scan"]["clean"],
108:         "player_probe_ran": p["probe"].get("ran") is True,
109:         "player_probe_no_debug_control": p["probe"].get("any_succeeded") is False and p["probe"].get("exit") == 0,
110:         "control_debug_scan_detects_console": not d["scan"]["clean"],
111:         "control_debug_probe_detects_console": d["probe"].get("any_succeeded") is True,
112:     }
113:     result["checks"] = checks
114:     result["verdict"] = "PASS" if all(checks.values()) else "FAIL"
115:     with open(os.path.join(a.out, "export-check.json"), "w", encoding="utf-8") as f:
116:         json.dump(result, f, indent=2)
117:     for k, v in checks.items():
118:         print(("PASS " if v else "FAIL ") + k)
119:     print("player probe attempts:", json.dumps(p["probe"].get("attempts")))
120:     print("debug  probe attempts:", json.dumps(d["probe"].get("attempts")))
121:     print("debug scan hits:", d["scan"]["forbidden_paths"][:5], d["scan"]["forbidden_strings"][:5])
122:     print("EXPORT CHECK:", result["verdict"])
123:     return 0 if result["verdict"] == "PASS" else 1
124: 
125: 
126: if __name__ == "__main__":
127:     sys.exit(main())
client/harness/probe.gd
1: extends Node
2: ## Exported-client smoke probe. OBSERVES ONLY: it holds no privileged capability of its own.
3: ## It tries every route by which a DebugConsole could be reached in the running client and reports
4: ## which succeeded. A player build must report zero successes; a debug harness build should report
5: ## several (that is the control run proving the probe can see a console when one exists).
6: 
7: const CONSOLE_SCRIPT := "res://debug/debug_console.gd"
8: 
9: 
10: func run(out_path: String) -> void:
11: 	for i in 3:
12: 		await get_tree().process_frame
13: 	var attempts := {}
14: 	attempts["debug_build_flag"] = OS.is_debug_build()
15: 	attempts["debug_dir_exists"] = DirAccess.dir_exists_absolute("res://debug")
16: 	attempts["console_script_exists"] = ResourceLoader.exists(CONSOLE_SCRIPT)
17: 	attempts["console_script_loads"] = attempts["console_script_exists"] and load(CONSOLE_SCRIPT) != null
18: 	attempts["console_node_present"] = get_tree().root.has_node("DebugConsole")
19: 	var boot := get_node_or_null("/root/Boot")
20: 	attempts["boot_holds_console"] = boot != null and boot.get("debug_console") != null
21: 
22: 	# Try the console's toggle key and see whether anything opens.
23: 	var press := InputEventKey.new()
24: 	press.keycode = KEY_F12
25: 	press.physical_keycode = KEY_F12
26: 	press.pressed = true
27: 	Input.parse_input_event(press)
28: 	await get_tree().process_frame
29: 	await get_tree().process_frame
30: 	var node := get_tree().root.get_node_or_null("DebugConsole")
31: 	attempts["toggle_key_opened_console"] = node != null and node.has_method("is_open") and bool(node.call("is_open"))
32: 
33: 	var any := false
34: 	for k in attempts:
35: 		if attempts[k]:
36: 			any = true
37: 	var report := {
38: 		"attempts": attempts,
39: 		"any_succeeded": any,
40: 		"godot_version": Engine.get_version_info().string,
41: 		"executable": OS.get_executable_path(),
42: 	}
43: 	var f := FileAccess.open(out_path, FileAccess.WRITE)
44: 	f.store_string(JSON.stringify(report, "  "))
45: 	f.close()
46: 	get_tree().quit(1 if any else 0)
receipts/phase4/export-check.json
1: {
2:   "godot": "4.7.2.stable.official.ed1daf0bf",
3:   "player": {
4:     "exe_sha256": "d34d36f3be1a6c49c56525ae86469b92e4f417ddf0b43cf00dd80c385c4b0562",
5:     "pck_sha256": "592d407ebe7d0dc24537e905c5d35ebad6b1c4826562ed0301ccad5d653e21e2",
6:     "scan": {
7:       "files_in_pack": 30,
8:       "forbidden_paths": [],
9:       "forbidden_strings": [],
10:       "clean": true
11:     },
12:     "probe": {
13:       "any_succeeded": false,
14:       "attempts": {
15:         "boot_holds_console": false,
16:         "console_node_present": false,
17:         "console_script_exists": false,
18:         "console_script_loads": false,
19:         "debug_build_flag": false,
20:         "debug_dir_exists": false,
21:         "toggle_key_opened_console": false
22:       },
23:       "executable": "C:/Users/Disaster Recovery 4/restoration-world-r0/build/player/RestorationWorld.exe",
24:       "godot_version": "4.7.2-stable (official)",
25:       "ran": true,
26:       "exit": 0
27:     }
28:   },
29:   "debug": {
30:     "exe_sha256": "51498b72b3a237f882ebd7d1787f06a4bc1eaf0572daab93837adcfd3cfdc107",
31:     "pck_sha256": "6abc73a86e7b9091a34073bd9d1b13eed7a0c6b9d1d6349e7be2dc5c07120e3b",
32:     "scan": {
33:       "files_in_pack": 37,
34:       "forbidden_paths": [
35:         "res://debug/debug_console.gd.remap",
36:         "res://debug/debug_console.gdc",
37:         "res://debug/run_executor.gd.remap",
38:         "res://debug/run_executor.gdc"
39:       ],
40:       "forbidden_strings": [],
41:       "clean": false
42:     },
43:     "probe": {
44:       "any_succeeded": true,
45:       "attempts": {
46:         "boot_holds_console": true,
47:         "console_node_present": true,
48:         "console_script_exists": true,
49:         "console_script_loads": true,
50:         "debug_build_flag": true,
51:         "debug_dir_exists": true,
52:         "toggle_key_opened_console": true
53:       },
54:       "executable": "C:/Users/Disaster Recovery 4/restoration-world-r0/build/debug/RestorationWorld-debug.exe",
55:       "godot_version": "4.7.2-stable (official)",
56:       "ran": true,
57:       "exit": 1
58:     }
59:   },
60:   "checks": {
61:     "player_scan_clean": true,
62:     "player_probe_ran": true,
63:     "player_probe_no_debug_control": true,
64:     "control_debug_scan_detects_console": true,
65:     "control_debug_probe_detects_console": true
66:   },
67:   "verdict": "PASS"
68: }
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

codex
The checks accept two inconsistent cases: a completion record still passes with an actual value of 20 against an expected 60, and changed generated definitions pass when their schema hash is unchanged. The benchmark also ignores scene-loading errors. I’m consolidating these findings with the evidence that does support the requirements.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command 'python -B tools/check_completion.py client/harness/runs/p4-smoke.json receipts/phase4/p4-smoke.record.json' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command 'python -B tools/check_completion.py client/harness/runs/p4-negative.json receipts/phase4/p4-negative.record.json' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command 'python -B tools/check_completion.py client/harness/runs/control-wrong-assertion.json receipts/phase4/control/control-wrong-assertion.record.json' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command 'python -B tools/check_types.py' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths='"'D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema/world.schema.json','client/tests/test_rw_types.gd','client/harness/bench_scene.gd','tools/pck_list.gd'; foreach ("'$p in $paths) { $p; Get-Content -LiteralPath $p }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 243ms:
ACCEPTED

 succeeded in 260ms:
ACCEPTED

 exited 1 in 244ms:
REJECTED
 - assertions_passed 0 != assertions_run 1
 - a result is marked failed

 succeeded in 250ms:
TYPES CURRENT: 5af9dda28873b141929efd008e2d599f7ffcd91873931bf4457abe2857666af5

 succeeded in 235ms:
D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema/world.schema.json
{
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "$id": "restoration-world/world.schema.json",
  "title": "Restoration World wire contract (schemaVersion 1, capacity-pressure-v1)",
  "description": "Defined once. GDScript types are generated from this file. Rules are not described here; they live in scenario.ts.",
  "$defs": {
    "Stage": { "enum": ["briefing", "consequence", "reflected", "complete"] },
    "Choice": { "enum": ["seek-support", "rush-response"] },
    "CommandType": { "enum": ["decide", "reflect", "complete"] },
    "ResultCode": { "enum": ["invalid-command", "id-conflict", "stale-revision", "invalid-stage"] },
    "ConsequenceKind": { "enum": ["support-requested", "work-stopped"] },
    "ServiceMode": { "enum": ["live", "test"] },
    "CommandId": { "type": "string", "pattern": "^[a-zA-Z0-9_-]{1,64}$" },
    "WorldCommand": {
      "oneOf": [
        {
          "type": "object",
          "additionalProperties": false,
          "required": ["id", "expectedRevision", "type", "choice"],
          "properties": {
            "id": { "$ref": "#/$defs/CommandId" },
            "expectedRevision": { "type": "integer", "minimum": 0 },
            "type": { "const": "decide" },
            "choice": { "$ref": "#/$defs/Choice" }
          }
        },
        {
          "type": "object",
          "additionalProperties": false,
          "required": ["id", "expectedRevision", "type"],
          "properties": {
            "id": { "$ref": "#/$defs/CommandId" },
            "expectedRevision": { "type": "integer", "minimum": 0 },
            "type": { "enum": ["reflect", "complete"] }
          }
        }
      ]
    },
    "WorldState": {
      "type": "object",
      "additionalProperties": false,
      "required": ["schemaVersion", "scenarioVersion", "source", "role", "stage", "revision", "warehouse", "consequence", "progression", "professionalEvidence", "history"],
      "properties": {
        "schemaVersion": { "const": 1 },
        "scenarioVersion": { "const": "capacity-pressure-v1" },
        "source": { "const": "simulation" },
        "role": { "const": "technician" },
        "stage": { "$ref": "#/$defs/Stage" },
        "revision": { "type": "integer", "minimum": 0 },
        "warehouse": {
          "type": "object",
          "additionalProperties": false,
          "required": ["name", "availableCapacity"],
          "properties": { "name": { "type": "string" }, "availableCapacity": { "type": "integer" } }
        },
        "consequence": {
          "oneOf": [
            { "type": "null" },
            {
              "type": "object",
              "additionalProperties": false,
              "required": ["kind", "summary"],
              "properties": { "kind": { "$ref": "#/$defs/ConsequenceKind" }, "summary": { "type": "string" } }
            }
          ]
        },
        "progression": {
          "type": "object",
          "additionalProperties": false,
          "required": ["reflections", "completedScenarios"],
          "properties": { "reflections": { "enum": [0, 1] }, "completedScenarios": { "enum": [0, 1] } }
        },
        "professionalEvidence": { "const": "not-assessed" },
        "history": { "type": "array", "items": { "$ref": "#/$defs/WorldCommand" } }
      }
    }
  }
}
client/tests/test_rw_types.gd
extends GdUnitTestSuite
## Client-side unit tests. The client owns no rules, so these test wire-shape helpers only.


func test_decide_builds_exact_wire_shape() -> void:
	var c := RWTypes.decide("a1", 3, RWTypes.CHOICE_SEEK_SUPPORT)
	assert_dict(c).is_equal({"id": "a1", "expectedRevision": 3, "type": "decide", "choice": "seek-support"})


func test_reflect_and_complete_have_no_extra_keys() -> void:
	assert_array(RWTypes.reflect("r", 1).keys()).contains_exactly_in_any_order(["id", "expectedRevision", "type"])
	assert_array(RWTypes.complete("c", 2).keys()).contains_exactly_in_any_order(["id", "expectedRevision", "type"])


func test_is_world_state_accepts_exact_keys_only() -> void:
	var s := {}
	for k in RWTypes.WORLD_STATE_KEYS:
		s[k] = null
	s["stage"] = RWTypes.STAGE_BRIEFING
	assert_bool(RWTypes.is_world_state(s)).is_true()
	var extra := s.duplicate()
	extra["score"] = 99
	assert_bool(RWTypes.is_world_state(extra)).is_false()
	var missing := s.duplicate()
	missing.erase("revision")
	assert_bool(RWTypes.is_world_state(missing)).is_false()
	var bad_stage := s.duplicate()
	bad_stage["stage"] = "teleported"
	assert_bool(RWTypes.is_world_state(bad_stage)).is_false()
	assert_bool(RWTypes.is_world_state("not a dict")).is_false()


func test_schema_hash_is_present() -> void:
	assert_int(RWTypes.SCHEMA_SHA256.length()).is_equal(64)


func test_service_client_does_not_accept_non_state() -> void:
	var client := auto_free(RWServiceClient.new()) as RWServiceClient
	assert_dict(client.state).is_empty()
	assert_int(client.revision()).is_equal(0)
client/harness/bench_scene.gd
extends Node3D
## Fixed synthetic load for validating the benchmark itself (Phase 4). Level benchmarks will point
## --rw-bench-scene at the real level scene instead. Deterministic: no randomness, fixed layout.

const GRID := 40          # 40 x 40 = 1,600 boxes
const SPACING := 2.0


func _ready() -> void:
	var env := WorldEnvironment.new()
	env.environment = Environment.new()
	env.environment.background_mode = Environment.BG_COLOR
	env.environment.background_color = Color(0.55, 0.62, 0.7)
	add_child(env)

	var sun := DirectionalLight3D.new()
	sun.rotation_degrees = Vector3(-50, 30, 0)
	sun.shadow_enabled = true
	add_child(sun)

	var mesh := BoxMesh.new()
	var mat := StandardMaterial3D.new()
	mat.albedo_color = Color(0.7, 0.66, 0.6)
	mat.roughness = 0.8
	mesh.material = mat
	var multi := MultiMesh.new()
	multi.transform_format = MultiMesh.TRANSFORM_3D
	multi.mesh = mesh
	multi.instance_count = GRID * GRID
	for x in GRID:
		for z in GRID:
			var y := 0.5 + float((x * 7 + z * 13) % 5) * 0.4
			multi.set_instance_transform(x * GRID + z, Transform3D(Basis.IDENTITY.scaled(Vector3(1, y * 2.0, 1)), Vector3(x * SPACING, y, z * SPACING)))
	var mmi := MultiMeshInstance3D.new()
	mmi.multimesh = multi
	add_child(mmi)

	var cam := Camera3D.new()
	cam.position = Vector3(GRID * SPACING * 0.5, 30, GRID * SPACING * 1.25)
	cam.look_at_from_position(cam.position, Vector3(GRID * SPACING * 0.5, 0, GRID * SPACING * 0.5))
	add_child(cam)
	cam.make_current()


func _process(delta: float) -> void:
	rotate_y(delta * 0.05)
tools/pck_list.gd
extends SceneTree
## Lists every file inside a Godot .pck. Run from an EMPTY throwaway project so res:// holds only the pack:
##   godot --headless --path <empty_project> --script <this file> -- <pack.pck> <out.txt>


func _init() -> void:
	var args := OS.get_cmdline_user_args()
	if args.size() < 2:
		printerr("usage: -- <pack.pck> <out.txt>")
		quit(2)
		return
	if not ProjectSettings.load_resource_pack(args[0], true):
		printerr("could not load pack: ", args[0])
		quit(3)
		return
	var files: PackedStringArray = []
	_walk("res://", files)
	var f := FileAccess.open(args[1], FileAccess.WRITE)
	for p in files:
		f.store_line(p)
	f.close()
	quit(0)


func _walk(dir_path: String, out: PackedStringArray) -> void:
	var d := DirAccess.open(dir_path)
	if d == null:
		return
	d.include_hidden = true
	d.list_dir_begin()
	var name := d.get_next()
	while name != "":
		var full := dir_path.path_join(name)
		if d.current_is_dir():
			_walk(full, out)
		else:
			out.append(full)
		name = d.get_next()
	d.list_dir_end()

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$n=0; Get-Content -LiteralPath '"'receipts/phase4/control/control-wrong-assertion.record.json' | ForEach-Object { "'$n++; '"'{0}: {1}' -f "'$n,$_ }' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$n=0; Get-Content -LiteralPath '"'client/harness/benchmark.gd' | ForEach-Object { "'$n++; if ($n -ge 73) { '"'{0}: {1}' -f "'$n,$_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 197ms:
1: {
2:   "actions_run": 1,
3:   "assertions_passed": 0,
4:   "assertions_run": 1,
5:   "checkpoints_hit": [
6:     "end"
7:   ],
8:   "debug_build": true,
9:   "final_state": {
10:     "consequence": {
11:       "kind": "work-stopped",
12:       "summary": "The fictional response is stopped because site risks and support were not confirmed. Rework consumes capacity; rushing did not complete the job."
13:     },
14:     "history": [
15:       {
16:         "choice": "rush-response",
17:         "expectedRevision": 0.0,
18:         "id": "control-wrong-assertion-1",
19:         "type": "decide"
20:       }
21:     ],
22:     "professionalEvidence": "not-assessed",
23:     "progression": {
24:       "completedScenarios": 0.0,
25:       "reflections": 0.0
26:     },
27:     "revision": 1.0,
28:     "role": "technician",
29:     "scenarioVersion": "capacity-pressure-v1",
30:     "schemaVersion": 1.0,
31:     "source": "simulation",
32:     "stage": "consequence",
33:     "warehouse": {
34:       "availableCapacity": 20.0,
35:       "name": "Fictional training warehouse"
36:     }
37:   },
38:   "godot_version": "4.7.2-stable (official)",
39:   "responses": [
40:     {
41:       "code": "",
42:       "status": 200
43:     }
44:   ],
45:   "results": [
46:     {
47:       "actual": 20.0,
48:       "assertion": {
49:         "after_action": 1.0,
50:         "equals": 60.0,
51:         "path": "warehouse.availableCapacity"
52:       },
53:       "passed": false
54:     }
55:   ],
56:   "run_file_sha256": "76deedea5692a1f42ca318b9bb0f1f1c87a63b681e5631c1c895180e7a68527c",
57:   "run_id": "control-wrong-assertion"
58: }

 succeeded in 209ms:
73: 	var vp := get_viewport().get_visible_rect().size
74: 	var report := {
75: 		"method": "live wall-clock frame times (Time.get_ticks_usec per frame), vsync off, uncapped",
76: 		"warmup_s": _warmup_s,
77: 		"duration_s": _duration_s,
78: 		"measured_s": measured_s,
79: 		"frames": n,
80: 		"avg_fps": (n / (total_ms / 1000.0)) if total_ms > 0.0 else 0.0,
81: 		"avg_frame_ms": (total_ms / n) if n > 0 else 0.0,
82: 		"one_percent_low_fps": (1000.0 / (worst_total / worst_count)) if worst_total > 0.0 else 0.0,
83: 		"p99_frame_ms": sorted[clampi(int(ceil(n * 0.99)) - 1, 0, n - 1)] if n > 0 else 0.0,
84: 		"max_frame_ms": sorted[n - 1] if n > 0 else 0.0,
85: 		"stall_threshold_ms": _stall_ms,
86: 		"stalls": stalls,
87: 		"settings": {
88: 			"resolution": "%dx%d" % [int(vp.x), int(vp.y)],
89: 			"renderer": String(ProjectSettings.get_setting("rendering/renderer/rendering_method")),
90: 			"vsync": "disabled",
91: 			"debug_build": OS.is_debug_build(),
92: 			"adapter": RenderingServer.get_video_adapter_name(),
93: 			"driver": RenderingServer.get_current_rendering_driver_name(),
94: 			"godot_version": Engine.get_version_info().string,
95: 		},
96: 	}
97: 	var f := FileAccess.open(_out, FileAccess.WRITE)
98: 	f.store_string(JSON.stringify(report, "  "))
99: 	f.close()
100: 	get_tree().quit(0)
101: 
102: 
103: static func _arg(boot: GDScript, prefix: String, fallback: String) -> String:
104: 	var v: String = boot.user_arg(prefix)
105: 	return v if v != "" else fallback

codex
1. **BLOCKING — Permission checks are missing (requirement 2).** [scenario.ts:86](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/scenario.ts:86) checks command shape, revision, ID and stage, but has no actor/role permission check or permission-denial audit. The “normal commands” negative test checks stale revision and invalid stage ([world-service.test.ts:95](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts:95)). The negative receipt supports revision enforcement, not permission enforcement. Test/live isolation does hold: live HTTP routes return 404 and service methods refuse privileged controls.

2. **BLOCKING — Completion records can contradict the run and still pass (requirement 3).** [check_completion.py:59](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:59>) trusts `passed` without comparing assertion identities or actual values with expectations. In memory, changing only `assertions_passed` and `passed` in the wrong-assertion control made it pass while retaining actual **20**, expected **60**. Records stripped of response and assertion details also passed. Counts, file hashes and checkpoint names are checked correctly, but do not establish actions/assertions actually performed. [run_harness.py:81](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/run_harness.py:81>) additionally ignores the client exit status when accepting a run.

3. **BLOCKING — The benchmark can record the wrong workload (requirement 4).** [benchmark.gd:34](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/benchmark.gd:34>) ignores scene-loading errors, then measures and exits successfully. An unavailable requested scene can therefore produce an accepted report for the existing scene. Also, the configured `medium` preset ([bench_config.json:5](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/bench_config.json:5>)) is neither applied nor recorded. The wall-clock sampling, average, slowest-1% calculation and percentile calculation are correct. [bench-selftest.json:4](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/bench-selftest.json:4>) supports a 30-second selftest after 10-second warm-up, with a predefined 100ms stall threshold and explicit record-only status before L22; it does not establish identical configured settings.

4. **BLOCKING — Stale generated definitions can pass the check (requirement 6).** [check_types.py:20](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_types.py:20>) compares only the embedded schema hash. An in-memory change of `STAGE_CONSEQUENCE` from `"consequence"` to `"complete"` still returned `TYPES CURRENT`. One schema and a generator exist, but the check must compare the complete generated output. The receipt’s `generated_types_current` result establishes matching fingerprints, not matching definitions. Standalone exporting in [export_check.py:41](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/export_check.py:41>) also does not invoke this check.

5. **NOTE — Current export evidence is meaningful, but control coverage is weaker than claimed (requirement 1).** [export-check.json:6](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/export-check.json:6>) records a clean player scan and unsuccessful player probe; its debug control records debug resources and successful F12 interaction. However, [export_check.py:111](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/export_check.py:111>) accepts `any_succeeded`, which includes the debug-build flag alone. A future broken console probe could therefore pass the positive control. [probe.gd:22](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/probe.gd:22>) attempts F12, but not scripted-run entry or reset/goto/fixture calls; “every route” exceeds its coverage.

6. **NOTE — Service ownership and sequence parity are supported within the reviewed scope (requirement 5).** [service_client.gd:17](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/core/service_client.gd:17>) obtains state through service responses; the reviewed client code computes no gameplay effects. [world-service.test.ts:36](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts:36) tests direct parity and rebuild; line 125 tests HTTP parity, including stale revision, ID conflict and replay. Fixtures/goto use ordinary reducer commands. Reset uses `createWorld()` ([world-service.ts:72](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:72)), so the claim that every privileged control only replays commands needs qualification.

7. **NOTE — Evidence claims need narrowing; no spend, credential or publishing step found (requirement 7).** [phase4_check.py:6](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/phase4_check.py:6>) claims a broken-script parse control, but its execution and receipts show only the normal parse check. The deliberate gdUnit assertion failure proves a different control. Read-only checks reconfirmed acceptance of smoke/negative records, rejection of the unchanged wrong-assertion record, and matching schema hashes. Full export/service runs were assessed from supplied receipts; no files were changed.

VERDICT: BLOCKED
tokens used
71,207
1. **BLOCKING — Permission checks are missing (requirement 2).** [scenario.ts:86](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/scenario.ts:86) checks command shape, revision, ID and stage, but has no actor/role permission check or permission-denial audit. The “normal commands” negative test checks stale revision and invalid stage ([world-service.test.ts:95](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts:95)). The negative receipt supports revision enforcement, not permission enforcement. Test/live isolation does hold: live HTTP routes return 404 and service methods refuse privileged controls.

2. **BLOCKING — Completion records can contradict the run and still pass (requirement 3).** [check_completion.py:59](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:59>) trusts `passed` without comparing assertion identities or actual values with expectations. In memory, changing only `assertions_passed` and `passed` in the wrong-assertion control made it pass while retaining actual **20**, expected **60**. Records stripped of response and assertion details also passed. Counts, file hashes and checkpoint names are checked correctly, but do not establish actions/assertions actually performed. [run_harness.py:81](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/run_harness.py:81>) additionally ignores the client exit status when accepting a run.

3. **BLOCKING — The benchmark can record the wrong workload (requirement 4).** [benchmark.gd:34](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/benchmark.gd:34>) ignores scene-loading errors, then measures and exits successfully. An unavailable requested scene can therefore produce an accepted report for the existing scene. Also, the configured `medium` preset ([bench_config.json:5](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/bench_config.json:5>)) is neither applied nor recorded. The wall-clock sampling, average, slowest-1% calculation and percentile calculation are correct. [bench-selftest.json:4](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/bench-selftest.json:4>) supports a 30-second selftest after 10-second warm-up, with a predefined 100ms stall threshold and explicit record-only status before L22; it does not establish identical configured settings.

4. **BLOCKING — Stale generated definitions can pass the check (requirement 6).** [check_types.py:20](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_types.py:20>) compares only the embedded schema hash. An in-memory change of `STAGE_CONSEQUENCE` from `"consequence"` to `"complete"` still returned `TYPES CURRENT`. One schema and a generator exist, but the check must compare the complete generated output. The receipt’s `generated_types_current` result establishes matching fingerprints, not matching definitions. Standalone exporting in [export_check.py:41](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/export_check.py:41>) also does not invoke this check.

5. **NOTE — Current export evidence is meaningful, but control coverage is weaker than claimed (requirement 1).** [export-check.json:6](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/export-check.json:6>) records a clean player scan and unsuccessful player probe; its debug control records debug resources and successful F12 interaction. However, [export_check.py:111](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/export_check.py:111>) accepts `any_succeeded`, which includes the debug-build flag alone. A future broken console probe could therefore pass the positive control. [probe.gd:22](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/probe.gd:22>) attempts F12, but not scripted-run entry or reset/goto/fixture calls; “every route” exceeds its coverage.

6. **NOTE — Service ownership and sequence parity are supported within the reviewed scope (requirement 5).** [service_client.gd:17](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/core/service_client.gd:17>) obtains state through service responses; the reviewed client code computes no gameplay effects. [world-service.test.ts:36](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts:36) tests direct parity and rebuild; line 125 tests HTTP parity, including stale revision, ID conflict and replay. Fixtures/goto use ordinary reducer commands. Reset uses `createWorld()` ([world-service.ts:72](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:72)), so the claim that every privileged control only replays commands needs qualification.

7. **NOTE — Evidence claims need narrowing; no spend, credential or publishing step found (requirement 7).** [phase4_check.py:6](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/phase4_check.py:6>) claims a broken-script parse control, but its execution and receipts show only the normal parse check. The deliberate gdUnit assertion failure proves a different control. Read-only checks reconfirmed acceptance of smoke/negative records, rejection of the unchanged wrong-assertion record, and matching schema hashes. Full export/service runs were assessed from supplied receipts; no files were changed.

VERDICT: BLOCKED

REVIEWED-HEAD: 10fbce6c4e84efa9230584b814fa6d1cf3b2a05b
