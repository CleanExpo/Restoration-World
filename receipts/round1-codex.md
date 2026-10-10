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
session id: 01a11fd7-311c-7b53-8f27-bb0f792ea59d
--------
user
Review docs/BRIEF.md, docs/PLAN.md, docs/LEVEL_MANIFEST.md and docs/GOVERNANCE.md as an adversarial senior game-engineering reviewer. Previous round 0 blocking findings were: unresolved authority contradictions; governance skills not located; no authoritative level manifest; Spec 03 coverage gaps; a truncated acceptance run can pass; debug exclusion unproven; receipts not bound to code; evidence wording undefined; asset cost boundary unclear; continuation crossing blocked dependencies. Check whether each is now fixed. List remaining blocking findings and non-blocking findings. Note any that depend on founder decisions.
codex
I’ll review the four documents against each round 0 finding, check their supporting references, and separate remaining blockers from advisory issues and founder decisions.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "Get-Location; rg --files --hidden -g AGENTS.md -g SKILL.md -g BRIEF.md -g PLAN.md -g LEVEL_MANIFEST.md -g GOVERNANCE.md -g '*03*' -g '"'!node_modules'"' -g '"'!.git'"'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 282ms:

docs\PLAN.md
docs\LEVEL_MANIFEST.md
docs\GOVERNANCE.md
docs\BRIEF.md
Path                                             
----                                             
C:\Users\Disaster Recovery 4\restoration-world-r0



exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command 'Get-Content docs/BRIEF.md; Get-Content docs/PLAN.md; Get-Content docs/LEVEL_MANIFEST.md; Get-Content docs/GOVERNANCE.md' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 278ms:
# RESTORATION WORLD â€” BRIEF v1.1 (Godot 4.7 client, staged build)

## AUTHORITY
- Authorised: every step the PLAN allows, done by the agent on this machine (winget, npm, branches, draft PRs, running, filming, reading frames). The founder does not run commands or edit files.
- Governance BEFORE any protected action: enforcer, self-improvement-charter and standing-loop must be located and their paths written to docs/GOVERNANCE.md. Until then, only PLAN Phase 0 runs. A denied gated action is terminal.
- Routing: subscription lanes only. No paid API keys. No spend.
- Source order: Founder Master Intent v1.2 (Google Drive) > Linear "Project $3B Spec 03" > Spec 06 > Linear UNI-2774 > this brief and its manifest. A conflict stops the affected unit and is written to DECISION_REGISTER.md.
- Founder rulings are NOT made by this brief. The five open decisions and the manifest are founder-owned. Any work depending on an unruled decision stays blocked.

## ROUND 0 / ROUND 1 â€” CROSS-VENDOR REVIEW GATE
- Review files: docs/BRIEF.md, docs/PLAN.md, docs/LEVEL_MANIFEST.md, docs/GOVERNANCE.md.
- Run: `codex exec` with stdin closed, reviewing as an adversarial senior game-engineering reviewer. Output to receipts/roundN-codex.md.
- Blocking findings halt the build. Up to three rounds. Still blocking after three: stop and report.
- The review does not certify the build. It gates the next phase only.

## FOUNDER RULINGS OPEN (blocking)
1. Engine ceiling: Godot 4.7 (recommended) vs Unreal with a 16 GB card.
2. Build-order jump on fictional data: recommended yes, playable slice only.
3. Identity model for proofs 1 and 10: recommended one local fictional identity. Level 23 stays blocked.
4. Technician-first order: recommended yes.
5. Module count: 21-module NRPG onboarding (Spec 03 9.5) vs 24 build levels (manifest). Recommended: treat as two different things; confirm.
6. Ratify LEVEL_MANIFEST.md and assign or defer each GAP row.

## ARCHITECTURE RULE
- ONE WORLD STATE, MANY RENDERERS. Rules live in a headless, deterministic, event-sourced service (TypeScript, Unite-Group apps/web, fictional data, test identity). Godot renders, captures input and sends commands. It never owns a rule.
- The service reproduces the scenario.ts reducer semantics (command, expectedRevision, replay). Parity is tested end to end: one command list gives identical state in the reducer and the service, including revision-conflict and replay cases.
- Mission Control's World tab reads the same state.
- JSON schema defined once in a shared package; GDScript types generated from it.

## PLAYTEST HARNESS (before any level)
- DebugConsole autoload, compiled out of player builds. Verified by a release-export scan: the exported client must contain no debug commands or symbols, or the build fails.
- Privileged controls (state, equipment, goto injection) target an isolated test service only. Normal commands still pass server-side permission and revision checks. Negative tests cover both.
- Scripted runs end with a terminal completion record stating actions run and assertions run. The runner rejects any run whose counts do not match the file, and any missing required checkpoint. A run that ends early cannot pass.
- Filming with Movie Maker is record-keeping only. Performance is a separate live wall-clock benchmark with warm-up, fixed duration, identical settings and frame-time percentiles (1% lows as well as average).
- Material audit checks textures semantically: correct roughness channel, normal orientation, scale and tiling, not just presence.

## LEVELS
- Levels, tests and coverage are defined only in docs/LEVEL_MANIFEST.md. Do not reorder. Do not invent levels.
- Tier D (23â€“24) blocked on founder rulings 3 and 5.
- A level is DONE only when every manifest rule for it passes, with receipts bound to commit SHA. Receipts are invalidated by any change to client code, service code, schema, scenario data, assets or settings.
- Continuation: after a DONE, select the next level whose prerequisites are DONE and not blocked. Never cross a blocked dependency. Mark blocked levels as BLOCKED with the reason.

## QUALITY BAR
- The reviewer grades the frames for each level against: physical sun and sky with soft shadows and haze; PBR surfaces with real roughness and normal maps; one shared environment (volumetric fog, reflections, glow, AO, AgX); recognisable restoration equipment and Unite-Group branding; staffed activity and sound; owner wide camera and technician first-person camera; one HUD theme from the Experience Platform tokens.
- Language: Australian and New Zealand addresses, AUD, local time. Never "certified" or "ready for certification" against a person. Use learned / remembered / simulated / demonstrated / verified only with the evidence rule in manifest and Spec 03 9.12.
- Simulation values are labelled simulation. Reputation, Business Credits, Capability and Industry Contribution are four separate values.
- Simulated scores never create professional status. Technical review of hazard content is required before any content level is DONE; the reviewer records who checked which source and version.

## ASSETS
- Textures and skies: Poly Haven (CC0), licence recorded per file.
- Buildings and rooms: modular kit modelled in Blender.
- Equipment and props: Higgsfield generate_3d only within the confirmed plan balance with no overage (money rule); otherwise stop. TRELLIS.2-4B or Hunyuan3D 2.1 on a Hugging Face Space second. Each asset's provider terms and output licence recorded. Free is not a licence.
- Clean and reduce in Blender headless; gltf-transform optimisation. Budget: under 150,000 triangles on screen, under 2 GB textures resident.

## RECEIPTS AND REPORTING
- receipts/<level>/ holds the run recording, checkpoint PNGs, completion record, test results, material and performance reports, and the cross-vendor review. Each receipt names the commit SHA it certifies.
- One draft PR per tier with receipts linked. Never marked ready. Never auto-merged.
- After each level: update docs/RECEIPTS.md and docs/HANDOFF.md; post on Linear UNI-2774 if the Linear tool is connected.

## STOP CONDITIONS
1. Money: any purchase, cloud GPU, credits beyond plan balance, paid asset or plugin.
2. Credentials: any sign-in the agent does not already hold.
3. Identity: level 23 waits for ruling 3.
4. Production: nothing published, promoted, merged or sent to players. Staging sign-off does not authorise the Paying Clients release; that is a separate founder action.
5. Founder intent: a conflict or a rule Spec 03 does not state goes to DECISION_REGISTER.md. The affected unit stops; independent units continue.
6. A blocking review finding not cleared in three rounds: stop that level, file it, continue only on levels that do not depend on it.
7. Governance not located (see GOVERNANCE.md): no protected action.
# PLAN v1.1 â€” Round 1 execution plan (for review)

Scope: Restoration World as a Godot 4.7 desktop client, fictional data and test identity only, built to LEVEL_MANIFEST.md (draft, pending founder ratification).

Status gates (in order; a later phase may not start until the earlier one is closed):

Phase 0 â€” Local preparation (allowed now; local and reversible)
- Create docs/ files (this plan, brief, manifest, governance status).
- Record governance status in docs/GOVERNANCE.md. Locate enforcer, self-improvement-charter, standing-loop; or founder confirms replacements.
- Install nothing. No spending. No network writes.

Phase 1 â€” Authority closure (blocks everything after it)
- Founder ratifies LEVEL_MANIFEST.md (decision 6) and assigns or defers every GAP row.
- Founder rules the five open decisions: engine ceiling (Godot vs Unreal), build-order jump, identity model, technician-first order, module count (21 vs 24).
- Any decision not ruled stays blocked. Dependent levels stay blocked.

Phase 2 â€” Repository and toolchain (after Phase 1 and governance closed)
- Repo CleanExpo/Restoration-World exists (created 9 October, private). Protect main: PR required, review workflow required, no force push, no auto-merge.
- Clone to D:\RestorationWorld. Install Godot 4.7, Blender, FFmpeg via winget (exact IDs by search). Install @gltf-transform/cli via npm. Add gdUnit4.
- Pin versions in receipts/toolchain.md: engine patch, template SHA, addon version, CLI versions. No "latest" defaults.
- Hardware check in receipts/hardware.md. Forward+ first; Direct3D 12 fallback if Vulkan fails.

Phase 3 â€” Design and contracts
- Five design documents under docs/, each citing the Spec 03 section it implements.
- Reconcile with scenario.ts (codex/uni-2774-world-playtest) command, revision and replay model. Parity test: the same command list yields the same state in the reducer and in the new service.
- Shared JSON schema; generated GDScript types.

Phase 4 â€” Harness before any level
- DebugConsole compiled out of player builds. Release-export verification: export a client, scan for debug symbols and commands, fail if found. Negative tests for privileged controls.
- Fixture injection targets an isolated test service only. Normal commands still pass server-side permission and revision checks.
- Run files must end with a terminal completion record listing actions run and assertions run. The runner rejects a run where the count does not match the file. Required checkpoints must exist.
- Filming uses Movie Maker for the record only. Performance uses a separate live benchmark: warm-up, fixed duration, identical settings, frame-time percentiles.

Phase 5 â€” Levels
- Levels in LEVEL_MANIFEST.md order. Level 23 and 24 stay blocked until founder identity ruling.
- A level is DONE only per the manifest rules. Receipts are bound to commit SHA and invalidated when the client code, service code, schema, scenario data, assets or settings change.
- Draft PR per tier. Never marked ready. Never auto-merged.

Phase 6 â€” Assets
- Textures and skies: Poly Haven (CC0), recorded with licence per file.
- Image-to-3D: Higgsfield generate_3d only if the plan balance covers it and the call is confirmed free of overage. Otherwise stop (money rule). Hugging Face Spaces second; record each provider's terms and output licence per asset. "Free" is not a redistribution licence.
- Clean and reduce meshes in Blender headless; glTF optimisation via gltf-transform.

Stop conditions
- Money, credentials, identity, production release, founder-intent conflicts, blocking review finding not cleared in three rounds.
- Staging sign-off does NOT authorise release to Paying Clients. That is a separate founder action.

Known gaps this plan does not resolve (and must not be silently closed):
- Founder decisions 1â€“6 (see brief).
- Manifest GAP rows (9.1B, 9.1C partial, 9.4 roles, 9.5 pathways, 9.8, 9.9 boundary, 9.11, 9.15 publish governance).
- Governance skill locations.
- CI status of CleanExpo/Unite-Group main unverified (2 October red; 5 October commit may have cleared it).
# LEVEL MANIFEST â€” Restoration World (DRAFT v0.1, pending founder ratification)

Status: DRAFT. Built from the Game build plan in the Restoration World brief and checked against Spec 03 sections 9.1â€“9.15, 9A and 10â€“11. Not yet ratified by the founder. Until ratified, every level is "draft" and no level may be marked DONE. Ratifying this file is founder decision 6.

Rules for every level:
- DONE requires all of: acceptance run passes on film with a completion record; material, performance and rules tests pass; cross-vendor review of code and frames returns no blocking finding; receipts bound to commit SHA (see BRIEF Step 7).
- A level's acceptance run fails if it ends before its final assertion (expected action count and assertion count must match).
- Every Spec 03 requirement a level claims must appear in its "Covers" line with a test ID. Requirements no level covers are listed in the coverage table at the end and are blocked, not silently dropped.
- Fictional data and test identity only, until founder ruling on identity (level 23).

## Test IDs
- ACC-n: scripted acceptance assertion for level n.
- RUL-n: rules test in the world service (headless, deterministic).
- MAT: material audit (base colour, normal, roughness maps on every mesh).
- PRF: performance (live wall-clock benchmark, warm-up, frame-time percentiles, not Movie Maker footage).
- FIL: film checkpoints (PNG frames read by the reviewer).

---

## TIER A â€” Vertical slice (levels 1â€“8)

### Level 1 â€” Home base starter
- Pathway: business owner (Business Owner Path step: business / warehouse created). Covers: 9.3A, 9.6A (business owner first session), 9.2 one world state.
- Acceptance: ACC-1 owner spawns in a home base with office, dispatch, equipment bay, vehicle area, drying storage. ACC-1b the owner camera shows high wide shot tilting to the building. ACC-1c the HUD shows the six-item top nav and four-stat header.
- Rules: RUL-1 home base state is created from the service, not hard-coded in the client.
- Film: FIL-1 three checkpoints (wide, office, equipment bay).

### Level 2 â€” Claim site: residential water loss
- Pathway: technician (New Technician Path: supervised claims, water fundamentals). Covers: 9.1C water, 9.2 claim site, 9.14 instanced claim site.
- Acceptance: ACC-2 technician enters the instanced claim site from home base; ACC-2b a wet room is shown with moisture zones; ACC-2c the first decision card has four options with stated drying-time, cost, client-satisfaction and reputation effects; ACC-2d choosing an option changes world state and the consequence is visible.
- Rules: RUL-2 decision effects are computed by the service; the client shows them, does not compute them.

### Level 3 â€” Equipment placement
- Covers: 9.1C drying, 9.9 consequence (wrong equipment â†’ slower drying / higher cost), 9A equipment recognition.
- Acceptance: ACC-3 the player places a dehumidifier and an air mover; ACC-3b a wrong placement produces a slower drying curve and a cost consequence; ACC-3c the correct placement is shown as a consequence, not a right/wrong screen.
- Rules: RUL-3 drying progress is a function of placement and state, deterministic under replay.

### Level 4 â€” Documentation and evidence
- Covers: 9.1C documentation, 9.12 simulation vs professional evidence, 10.4 claim quality (documentation weight).
- Acceptance: ACC-4 the player records moisture readings and photos into the claim file; ACC-4b missing documentation lowers claim quality and creates admin rework; ACC-4c the UI labels the score "simulation" and shows no professional status.
- Rules: RUL-4 claim quality is explainable (each deduction traced to a rule).

### Level 5 â€” CARSI Campus, one room
- Covers: 9.3B CARSI Campus, 9.6A learning from the scenario that exposed the gap, 10.3 learning weighting.
- Acceptance: ACC-5 a microlearning prompt is reachable from the claim without leaving context; ACC-5b completing it records LEARNED, not DEMONSTRATED; ACC-5c attendance alone earns less than demonstrated learning (RUL-5).
- Rules: RUL-5 evidence ladder transitions are enforced: LEARNED â†’ REMEMBERED â†’ SIMULATED â†’ DEMONSTRATED â†’ VERIFIED; no skipping.

### Level 6 â€” Regional map, Queensland
- Covers: 9.3I regional map, 9.3 navigation grammar (WORLD â†’ REGION).
- Acceptance: ACC-6 the map zooms from Australia to Queensland; ACC-6b a claim cluster shows as a live operational marker; ACC-6c no decorative-only geography (every region shows operational data or is labelled as reference).
- Rules: RUL-6 map markers come from service state.

### Level 7 â€” Mission Control twin
- Covers: 9.13 business digital twin (distinguishes verified, self-declared, simulated, inferred), 9.2 "ONE WORLD STATE â†’ MANY RENDERERS".
- Acceptance: ACC-7 the owner view shows staff, equipment and capability with a provenance label on every value; ACC-7b the simulated values are visibly marked "simulation"; ACC-7c the twin reads the same state as the Mission Control World tab (parity test).
- Rules: RUL-7 provenance is required on every twin value; a value without provenance fails.

### Level 8 â€” First session technician
- Covers: 9.6A first-session (new technician), 9.8 low friction, 9.4 role classes.
- Acceptance: ACC-8 within one session: identity confirmed, role identified, one realistic scenario, one meaningful decision, a visible consequence, a targeted learning prompt, visible progression, and a stated next step. The run must complete all eight steps; a missing step fails.
- Rules: RUL-8 progressive profiling: no registration wall before the world is visible.

---

## TIER B â€” Content complete (levels 9â€“20)

### Level 9 â€” Home base established
- Covers: 9.3A evolution from capability and claims; 9.3A "do not make visual upgrades merely cosmetic".
- Acceptance: ACC-9 a capability milestone unlocks a real facility (e.g. decontamination area); ACC-9b a purely cosmetic change is refused by the rules (RUL-9).

### Level 10 â€” Home base specialist
- Covers: 9.4 role classes (specialist disciplines), 9.5 Technician â†’ Specialist path.
- Acceptance: ACC-10 a specialist division (for example water or mould) unlocks only after the matching evidence rung is reached.

### Level 11 â€” Home base network
- Covers: 9.3C NRPG network layer, 9.14 hub-and-instance.
- Acceptance: ACC-11 the home base shows a link to the network district; ACC-11b the network view shows capacity from service state.

### Level 12 â€” NRPG Headquarters / professional district
- Covers: 9.3C, 9.12 professional evidence, 9.5 "does not convert a plumber into a member".
- Acceptance: ACC-12 membership readiness is shown; ACC-12b a non-restoration trade account is shown the referral path only and cannot reach member status (RUL-12).

### Level 13 â€” Disaster Recovery centre
- Covers: 9.3D consumer and demand layer, 9.5 Referral path.
- Acceptance: ACC-13 incoming incidents appear with routing; ACC-13b a referral keeps customer consent recorded (RUL-13).

### Level 14 â€” Synthex Media / knowledge district
- Covers: 9.3E, 11 community and moderation.
- Acceptance: ACC-14 content items show an approval state; ACC-14b an unapproved item cannot publish (RUL-14).

### Level 15 â€” Equipment and supplier bay
- Covers: 9.3F commercial presence; 10.1 "commercial presence must never purchase competence or earned reputation".
- Acceptance: ACC-15 a supplier demo is available; ACC-15b a paid supplier item grants no Reputation or capability (RUL-15: an assertion that purchase does not change earned values).

### Level 16 â€” Events and Demo Day hall
- Covers: 11 events, 10.3 Demo Day weighting (attendance < completed learning < practical demonstration < later application).
- Acceptance: ACC-16 attendance grants the lightest value; ACC-16b practical demonstration grants more (RUL-16).

### Level 17 â€” Claim sites loss set
- Covers: 9.10 scenario difficulty and replay, 9.15 scenario authoring (data-driven).
- Acceptance: ACC-17 12 loss scenarios Ã— 3 tiers load from data files, not code; ACC-17b each scenario validates against the authoring schema; ACC-17c a mastered scenario does not yield repeat major points (RUL-17, farming test).
- Rules: RUL-17 scenario data validation; no scenario is hard-coded in the client.

### Level 18 â€” Owner pathway
- Covers: 9.5 Business Owner Path, 9.6A owner first session, 9.7 business fairness.
- Acceptance: ACC-18 the owner completes the path from business profile to business growth; ACC-18b a two-person business with high quality outscores a larger business with poor quality on the same claim (RUL-18, fairness test); ACC-18c raw headcount earns no points.

### Level 19 â€” Admin and estimator pathways
- Covers: 9.4 "admin and estimating are first-class game paths", 9.5 Administration and Estimator Paths.
- Acceptance: ACC-19 an admin completes claim intake and document control; ACC-19b an estimator completes scope and estimate; neither path requires the technician game.

### Level 20 â€” Interlocking claim
- Covers: 9.6 interlocking claim play, asynchronous participation, consequences crossing roles.
- Acceptance: ACC-20 one claim passes through intake, triage, inspection, field execution, document control and QA by different roles; ACC-20b an error by the technician creates a documentation consequence for the admin (RUL-20); ACC-20c the claim progresses with no two roles online at once (asynchronous test).

---

## TIER C â€” Polish (levels 21â€“22)

### Level 21 â€” Art direction pass
- Covers: 9.2 visual language (stylised-realistic industrial), quality bar from the brief Step 5.
- Acceptance: ACC-21 all eight quality-bar points pass on the reviewer's frames; ACC-21b no placeholder cubes in a filmed run.
- Gate: MAT must pass on every mesh; the reviewer grades the frames.

### Level 22 â€” Performance and presets
- Covers: 9.2 "efficient enough for ordinary desktop/mobile hardware".
- Acceptance: PRF-22 live wall-clock benchmark at 1080p medium on this desktop: average at or above 60 fps AND 1% low frame time reported; warm-up and duration recorded; Movie Maker footage is not used as the performance proof.

---

## TIER D â€” Integration, blocked on founder rulings (levels 23â€“24)

### Level 23 â€” Identity and resume
- Blocked: identity model ruling (decision 3). Do not start.
- Covers: 9.4 role stacking, 9.8 one identity, cross-device resume.

### Level 24 â€” Learning and community records
- Blocked: depends on level 23 and the professional-evidence rules.
- Covers: 9.12 professional evidence, 11 community, moderation and defamation controls.

---

## Coverage table (Spec 03 requirements, where covered)

| Spec 03 section | Covered by | Status |
|---|---|---|
| 9.1 A consequence model | L2, L3 | covered |
| 9.1 B business development (staff, roster, training, succession) | L7 partial; full roster and succession not yet assigned | GAP: needs a level or a documented deferral |
| 9.1 C real restoration simulation | L2, L3, L4 | covered for water and drying; mould, fire, bio, asbestos, electrical, WHS not yet assigned | GAP |
| 9.2 canonical 3D world | all | covered by brief architecture |
| 9.3 navigation and districts | L1, L5, L6, L11, L12, L13, L14, L15, L16 | covered |
| 9.4 role classes (incl. temporary, placement, external provider, trainer, creator) | L8, L10, L18, L19 | GAP: temporary worker, work placement, external provider, trainer/mentor, creator not assigned |
| 9.4 role stacking | L23 | blocked on identity |
| 9.5 player pathways | L8, L18, L19, L12 | GAP: temporary, placement, external provider, returning professional, referral partner (partly via L12/L13) not assigned |
| 9.6 interlocking claims | L20 | covered |
| 9.6A first session | L1, L8, L18 | covered |
| 9.7 business fairness | L18 | covered |
| 9.8 low friction, no dark patterns | no explicit test | GAP: add RUL test for no streak penalty, no timers, no purchase-to-progress |
| 9.9 consequence and trade-offs | L2, L3, L20 | covered; unsafe-shortcut boundary not tested (GAP) |
| 9.10 difficulty and replay | L17 | covered |
| 9.11 accessibility and non-game mode | none | GAP: no equivalent dashboard/text pathway assigned |
| 9.12 simulation vs professional evidence | L4, L5, L12 | covered |
| 9.13 business digital twin | L7 | covered |
| 9.14 hub-and-instance | L1, L2, L11 | covered |
| 9.15 scenario authoring | L17 | covered; review and publish governance not tested (GAP) |
| 9A spatial / XR | none | DEFERRED: explicitly out of this build; no XR claims |
| 10.1â€“10.4 economy and scoring | L4, L15, L16, L18 | covered |
| 11 events, Demo Days, community | L14, L16, L24 | partly covered; community moderation blocked to L24 |

GAP rows are blocked. They must be assigned a level or formally deferred by the founder before the manifest can be ratified. No GAP may be closed by a generic "tests pass" claim.

## Founder ratification required
- Ratify or amend this manifest (decision 6 in the brief).
- Assign or defer each GAP row.
- Confirm the 24-level count versus the 21-module NRPG onboarding (decision 5).
# GOVERNANCE STATUS â€” checked from the desktop

Checked: 9 October, by the Codex review run and a direct check.

- Found: autonomy-ladder and proof-discipline under the Windows user's .claude\skills folder.
- Not found at the expected path: enforcer, self-improvement-charter, standing-loop.
- A broader search of the home folder timed out and was not repeated.
- Related files exist under other names (for example enforcement-loop). These are NOT assumed equal to the required skills.

Rule for this build:
- No protected action (repo creation beyond the one approved, push, PR, deploy, purchase, credential use) runs until all five named skills are located and their paths are written here.
- Until then the build may do only the local, reversible steps in PLAN.md Phase 0.

Founder action needed: confirm the canonical location of enforcer, self-improvement-charter and standing-loop, or confirm that enforcement-loop replaces them.

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "rg --files --hidden -g '"'!node_modules'"' -g '"'!.git'"'; Get-ChildItem Env:USE_OMX_EXPLORE_CMD,Env:USERPROFILE -ErrorAction SilentlyContinue" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 233ms:
receipts\round1-codex.md
receipts\round0-codex.md
docs\PLAN.md
docs\LEVEL_MANIFEST.md
docs\GOVERNANCE.md
docs\BRIEF.md

Name                           Value                                                                                   
----                           -----                                                                                   
USE_OMX_EXPLORE_CMD            1                                                                                       
USERPROFILE                    C:\Users\Disaster Recovery 4                                                            



exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command '$docs = @('"'docs/BRIEF.md','docs/PLAN.md','docs/LEVEL_MANIFEST.md','docs/GOVERNANCE.md'); foreach ("'$doc in $docs) { Write-Output "FILE: $doc"; $line = 0; Get-Content -Encoding UTF8 -LiteralPath $doc | ForEach-Object { $line++; '"'{0,4}: {1}' -f "'$line, $_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 298ms:
FILE: docs/BRIEF.md
   1: # RESTORATION WORLD — BRIEF v1.1 (Godot 4.7 client, staged build)
   2: 
   3: ## AUTHORITY
   4: - Authorised: every step the PLAN allows, done by the agent on this machine (winget, npm, branches, draft PRs, running, filming, reading frames). The founder does not run commands or edit files.
   5: - Governance BEFORE any protected action: enforcer, self-improvement-charter and standing-loop must be located and their paths written to docs/GOVERNANCE.md. Until then, only PLAN Phase 0 runs. A denied gated action is terminal.
   6: - Routing: subscription lanes only. No paid API keys. No spend.
   7: - Source order: Founder Master Intent v1.2 (Google Drive) > Linear "Project $3B Spec 03" > Spec 06 > Linear UNI-2774 > this brief and its manifest. A conflict stops the affected unit and is written to DECISION_REGISTER.md.
   8: - Founder rulings are NOT made by this brief. The five open decisions and the manifest are founder-owned. Any work depending on an unruled decision stays blocked.
   9: 
  10: ## ROUND 0 / ROUND 1 — CROSS-VENDOR REVIEW GATE
  11: - Review files: docs/BRIEF.md, docs/PLAN.md, docs/LEVEL_MANIFEST.md, docs/GOVERNANCE.md.
  12: - Run: `codex exec` with stdin closed, reviewing as an adversarial senior game-engineering reviewer. Output to receipts/roundN-codex.md.
  13: - Blocking findings halt the build. Up to three rounds. Still blocking after three: stop and report.
  14: - The review does not certify the build. It gates the next phase only.
  15: 
  16: ## FOUNDER RULINGS OPEN (blocking)
  17: 1. Engine ceiling: Godot 4.7 (recommended) vs Unreal with a 16 GB card.
  18: 2. Build-order jump on fictional data: recommended yes, playable slice only.
  19: 3. Identity model for proofs 1 and 10: recommended one local fictional identity. Level 23 stays blocked.
  20: 4. Technician-first order: recommended yes.
  21: 5. Module count: 21-module NRPG onboarding (Spec 03 9.5) vs 24 build levels (manifest). Recommended: treat as two different things; confirm.
  22: 6. Ratify LEVEL_MANIFEST.md and assign or defer each GAP row.
  23: 
  24: ## ARCHITECTURE RULE
  25: - ONE WORLD STATE, MANY RENDERERS. Rules live in a headless, deterministic, event-sourced service (TypeScript, Unite-Group apps/web, fictional data, test identity). Godot renders, captures input and sends commands. It never owns a rule.
  26: - The service reproduces the scenario.ts reducer semantics (command, expectedRevision, replay). Parity is tested end to end: one command list gives identical state in the reducer and the service, including revision-conflict and replay cases.
  27: - Mission Control's World tab reads the same state.
  28: - JSON schema defined once in a shared package; GDScript types generated from it.
  29: 
  30: ## PLAYTEST HARNESS (before any level)
  31: - DebugConsole autoload, compiled out of player builds. Verified by a release-export scan: the exported client must contain no debug commands or symbols, or the build fails.
  32: - Privileged controls (state, equipment, goto injection) target an isolated test service only. Normal commands still pass server-side permission and revision checks. Negative tests cover both.
  33: - Scripted runs end with a terminal completion record stating actions run and assertions run. The runner rejects any run whose counts do not match the file, and any missing required checkpoint. A run that ends early cannot pass.
  34: - Filming with Movie Maker is record-keeping only. Performance is a separate live wall-clock benchmark with warm-up, fixed duration, identical settings and frame-time percentiles (1% lows as well as average).
  35: - Material audit checks textures semantically: correct roughness channel, normal orientation, scale and tiling, not just presence.
  36: 
  37: ## LEVELS
  38: - Levels, tests and coverage are defined only in docs/LEVEL_MANIFEST.md. Do not reorder. Do not invent levels.
  39: - Tier D (23–24) blocked on founder rulings 3 and 5.
  40: - A level is DONE only when every manifest rule for it passes, with receipts bound to commit SHA. Receipts are invalidated by any change to client code, service code, schema, scenario data, assets or settings.
  41: - Continuation: after a DONE, select the next level whose prerequisites are DONE and not blocked. Never cross a blocked dependency. Mark blocked levels as BLOCKED with the reason.
  42: 
  43: ## QUALITY BAR
  44: - The reviewer grades the frames for each level against: physical sun and sky with soft shadows and haze; PBR surfaces with real roughness and normal maps; one shared environment (volumetric fog, reflections, glow, AO, AgX); recognisable restoration equipment and Unite-Group branding; staffed activity and sound; owner wide camera and technician first-person camera; one HUD theme from the Experience Platform tokens.
  45: - Language: Australian and New Zealand addresses, AUD, local time. Never "certified" or "ready for certification" against a person. Use learned / remembered / simulated / demonstrated / verified only with the evidence rule in manifest and Spec 03 9.12.
  46: - Simulation values are labelled simulation. Reputation, Business Credits, Capability and Industry Contribution are four separate values.
  47: - Simulated scores never create professional status. Technical review of hazard content is required before any content level is DONE; the reviewer records who checked which source and version.
  48: 
  49: ## ASSETS
  50: - Textures and skies: Poly Haven (CC0), licence recorded per file.
  51: - Buildings and rooms: modular kit modelled in Blender.
  52: - Equipment and props: Higgsfield generate_3d only within the confirmed plan balance with no overage (money rule); otherwise stop. TRELLIS.2-4B or Hunyuan3D 2.1 on a Hugging Face Space second. Each asset's provider terms and output licence recorded. Free is not a licence.
  53: - Clean and reduce in Blender headless; gltf-transform optimisation. Budget: under 150,000 triangles on screen, under 2 GB textures resident.
  54: 
  55: ## RECEIPTS AND REPORTING
  56: - receipts/<level>/ holds the run recording, checkpoint PNGs, completion record, test results, material and performance reports, and the cross-vendor review. Each receipt names the commit SHA it certifies.
  57: - One draft PR per tier with receipts linked. Never marked ready. Never auto-merged.
  58: - After each level: update docs/RECEIPTS.md and docs/HANDOFF.md; post on Linear UNI-2774 if the Linear tool is connected.
  59: 
  60: ## STOP CONDITIONS
  61: 1. Money: any purchase, cloud GPU, credits beyond plan balance, paid asset or plugin.
  62: 2. Credentials: any sign-in the agent does not already hold.
  63: 3. Identity: level 23 waits for ruling 3.
  64: 4. Production: nothing published, promoted, merged or sent to players. Staging sign-off does not authorise the Paying Clients release; that is a separate founder action.
  65: 5. Founder intent: a conflict or a rule Spec 03 does not state goes to DECISION_REGISTER.md. The affected unit stops; independent units continue.
  66: 6. A blocking review finding not cleared in three rounds: stop that level, file it, continue only on levels that do not depend on it.
  67: 7. Governance not located (see GOVERNANCE.md): no protected action.
FILE: docs/PLAN.md
   1: # PLAN v1.1 — Round 1 execution plan (for review)
   2: 
   3: Scope: Restoration World as a Godot 4.7 desktop client, fictional data and test identity only, built to LEVEL_MANIFEST.md (draft, pending founder ratification).
   4: 
   5: Status gates (in order; a later phase may not start until the earlier one is closed):
   6: 
   7: Phase 0 — Local preparation (allowed now; local and reversible)
   8: - Create docs/ files (this plan, brief, manifest, governance status).
   9: - Record governance status in docs/GOVERNANCE.md. Locate enforcer, self-improvement-charter, standing-loop; or founder confirms replacements.
  10: - Install nothing. No spending. No network writes.
  11: 
  12: Phase 1 — Authority closure (blocks everything after it)
  13: - Founder ratifies LEVEL_MANIFEST.md (decision 6) and assigns or defers every GAP row.
  14: - Founder rules the five open decisions: engine ceiling (Godot vs Unreal), build-order jump, identity model, technician-first order, module count (21 vs 24).
  15: - Any decision not ruled stays blocked. Dependent levels stay blocked.
  16: 
  17: Phase 2 — Repository and toolchain (after Phase 1 and governance closed)
  18: - Repo CleanExpo/Restoration-World exists (created 9 October, private). Protect main: PR required, review workflow required, no force push, no auto-merge.
  19: - Clone to D:\RestorationWorld. Install Godot 4.7, Blender, FFmpeg via winget (exact IDs by search). Install @gltf-transform/cli via npm. Add gdUnit4.
  20: - Pin versions in receipts/toolchain.md: engine patch, template SHA, addon version, CLI versions. No "latest" defaults.
  21: - Hardware check in receipts/hardware.md. Forward+ first; Direct3D 12 fallback if Vulkan fails.
  22: 
  23: Phase 3 — Design and contracts
  24: - Five design documents under docs/, each citing the Spec 03 section it implements.
  25: - Reconcile with scenario.ts (codex/uni-2774-world-playtest) command, revision and replay model. Parity test: the same command list yields the same state in the reducer and in the new service.
  26: - Shared JSON schema; generated GDScript types.
  27: 
  28: Phase 4 — Harness before any level
  29: - DebugConsole compiled out of player builds. Release-export verification: export a client, scan for debug symbols and commands, fail if found. Negative tests for privileged controls.
  30: - Fixture injection targets an isolated test service only. Normal commands still pass server-side permission and revision checks.
  31: - Run files must end with a terminal completion record listing actions run and assertions run. The runner rejects a run where the count does not match the file. Required checkpoints must exist.
  32: - Filming uses Movie Maker for the record only. Performance uses a separate live benchmark: warm-up, fixed duration, identical settings, frame-time percentiles.
  33: 
  34: Phase 5 — Levels
  35: - Levels in LEVEL_MANIFEST.md order. Level 23 and 24 stay blocked until founder identity ruling.
  36: - A level is DONE only per the manifest rules. Receipts are bound to commit SHA and invalidated when the client code, service code, schema, scenario data, assets or settings change.
  37: - Draft PR per tier. Never marked ready. Never auto-merged.
  38: 
  39: Phase 6 — Assets
  40: - Textures and skies: Poly Haven (CC0), recorded with licence per file.
  41: - Image-to-3D: Higgsfield generate_3d only if the plan balance covers it and the call is confirmed free of overage. Otherwise stop (money rule). Hugging Face Spaces second; record each provider's terms and output licence per asset. "Free" is not a redistribution licence.
  42: - Clean and reduce meshes in Blender headless; glTF optimisation via gltf-transform.
  43: 
  44: Stop conditions
  45: - Money, credentials, identity, production release, founder-intent conflicts, blocking review finding not cleared in three rounds.
  46: - Staging sign-off does NOT authorise release to Paying Clients. That is a separate founder action.
  47: 
  48: Known gaps this plan does not resolve (and must not be silently closed):
  49: - Founder decisions 1–6 (see brief).
  50: - Manifest GAP rows (9.1B, 9.1C partial, 9.4 roles, 9.5 pathways, 9.8, 9.9 boundary, 9.11, 9.15 publish governance).
  51: - Governance skill locations.
  52: - CI status of CleanExpo/Unite-Group main unverified (2 October red; 5 October commit may have cleared it).
FILE: docs/LEVEL_MANIFEST.md
   1: # LEVEL MANIFEST — Restoration World (DRAFT v0.1, pending founder ratification)
   2: 
   3: Status: DRAFT. Built from the Game build plan in the Restoration World brief and checked against Spec 03 sections 9.1–9.15, 9A and 10–11. Not yet ratified by the founder. Until ratified, every level is "draft" and no level may be marked DONE. Ratifying this file is founder decision 6.
   4: 
   5: Rules for every level:
   6: - DONE requires all of: acceptance run passes on film with a completion record; material, performance and rules tests pass; cross-vendor review of code and frames returns no blocking finding; receipts bound to commit SHA (see BRIEF Step 7).
   7: - A level's acceptance run fails if it ends before its final assertion (expected action count and assertion count must match).
   8: - Every Spec 03 requirement a level claims must appear in its "Covers" line with a test ID. Requirements no level covers are listed in the coverage table at the end and are blocked, not silently dropped.
   9: - Fictional data and test identity only, until founder ruling on identity (level 23).
  10: 
  11: ## Test IDs
  12: - ACC-n: scripted acceptance assertion for level n.
  13: - RUL-n: rules test in the world service (headless, deterministic).
  14: - MAT: material audit (base colour, normal, roughness maps on every mesh).
  15: - PRF: performance (live wall-clock benchmark, warm-up, frame-time percentiles, not Movie Maker footage).
  16: - FIL: film checkpoints (PNG frames read by the reviewer).
  17: 
  18: ---
  19: 
  20: ## TIER A — Vertical slice (levels 1–8)
  21: 
  22: ### Level 1 — Home base starter
  23: - Pathway: business owner (Business Owner Path step: business / warehouse created). Covers: 9.3A, 9.6A (business owner first session), 9.2 one world state.
  24: - Acceptance: ACC-1 owner spawns in a home base with office, dispatch, equipment bay, vehicle area, drying storage. ACC-1b the owner camera shows high wide shot tilting to the building. ACC-1c the HUD shows the six-item top nav and four-stat header.
  25: - Rules: RUL-1 home base state is created from the service, not hard-coded in the client.
  26: - Film: FIL-1 three checkpoints (wide, office, equipment bay).
  27: 
  28: ### Level 2 — Claim site: residential water loss
  29: - Pathway: technician (New Technician Path: supervised claims, water fundamentals). Covers: 9.1C water, 9.2 claim site, 9.14 instanced claim site.
  30: - Acceptance: ACC-2 technician enters the instanced claim site from home base; ACC-2b a wet room is shown with moisture zones; ACC-2c the first decision card has four options with stated drying-time, cost, client-satisfaction and reputation effects; ACC-2d choosing an option changes world state and the consequence is visible.
  31: - Rules: RUL-2 decision effects are computed by the service; the client shows them, does not compute them.
  32: 
  33: ### Level 3 — Equipment placement
  34: - Covers: 9.1C drying, 9.9 consequence (wrong equipment → slower drying / higher cost), 9A equipment recognition.
  35: - Acceptance: ACC-3 the player places a dehumidifier and an air mover; ACC-3b a wrong placement produces a slower drying curve and a cost consequence; ACC-3c the correct placement is shown as a consequence, not a right/wrong screen.
  36: - Rules: RUL-3 drying progress is a function of placement and state, deterministic under replay.
  37: 
  38: ### Level 4 — Documentation and evidence
  39: - Covers: 9.1C documentation, 9.12 simulation vs professional evidence, 10.4 claim quality (documentation weight).
  40: - Acceptance: ACC-4 the player records moisture readings and photos into the claim file; ACC-4b missing documentation lowers claim quality and creates admin rework; ACC-4c the UI labels the score "simulation" and shows no professional status.
  41: - Rules: RUL-4 claim quality is explainable (each deduction traced to a rule).
  42: 
  43: ### Level 5 — CARSI Campus, one room
  44: - Covers: 9.3B CARSI Campus, 9.6A learning from the scenario that exposed the gap, 10.3 learning weighting.
  45: - Acceptance: ACC-5 a microlearning prompt is reachable from the claim without leaving context; ACC-5b completing it records LEARNED, not DEMONSTRATED; ACC-5c attendance alone earns less than demonstrated learning (RUL-5).
  46: - Rules: RUL-5 evidence ladder transitions are enforced: LEARNED → REMEMBERED → SIMULATED → DEMONSTRATED → VERIFIED; no skipping.
  47: 
  48: ### Level 6 — Regional map, Queensland
  49: - Covers: 9.3I regional map, 9.3 navigation grammar (WORLD → REGION).
  50: - Acceptance: ACC-6 the map zooms from Australia to Queensland; ACC-6b a claim cluster shows as a live operational marker; ACC-6c no decorative-only geography (every region shows operational data or is labelled as reference).
  51: - Rules: RUL-6 map markers come from service state.
  52: 
  53: ### Level 7 — Mission Control twin
  54: - Covers: 9.13 business digital twin (distinguishes verified, self-declared, simulated, inferred), 9.2 "ONE WORLD STATE → MANY RENDERERS".
  55: - Acceptance: ACC-7 the owner view shows staff, equipment and capability with a provenance label on every value; ACC-7b the simulated values are visibly marked "simulation"; ACC-7c the twin reads the same state as the Mission Control World tab (parity test).
  56: - Rules: RUL-7 provenance is required on every twin value; a value without provenance fails.
  57: 
  58: ### Level 8 — First session technician
  59: - Covers: 9.6A first-session (new technician), 9.8 low friction, 9.4 role classes.
  60: - Acceptance: ACC-8 within one session: identity confirmed, role identified, one realistic scenario, one meaningful decision, a visible consequence, a targeted learning prompt, visible progression, and a stated next step. The run must complete all eight steps; a missing step fails.
  61: - Rules: RUL-8 progressive profiling: no registration wall before the world is visible.
  62: 
  63: ---
  64: 
  65: ## TIER B — Content complete (levels 9–20)
  66: 
  67: ### Level 9 — Home base established
  68: - Covers: 9.3A evolution from capability and claims; 9.3A "do not make visual upgrades merely cosmetic".
  69: - Acceptance: ACC-9 a capability milestone unlocks a real facility (e.g. decontamination area); ACC-9b a purely cosmetic change is refused by the rules (RUL-9).
  70: 
  71: ### Level 10 — Home base specialist
  72: - Covers: 9.4 role classes (specialist disciplines), 9.5 Technician → Specialist path.
  73: - Acceptance: ACC-10 a specialist division (for example water or mould) unlocks only after the matching evidence rung is reached.
  74: 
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
 116: ---
 117: 
 118: ## TIER C — Polish (levels 21–22)
 119: 
 120: ### Level 21 — Art direction pass
 121: - Covers: 9.2 visual language (stylised-realistic industrial), quality bar from the brief Step 5.
 122: - Acceptance: ACC-21 all eight quality-bar points pass on the reviewer's frames; ACC-21b no placeholder cubes in a filmed run.
 123: - Gate: MAT must pass on every mesh; the reviewer grades the frames.
 124: 
 125: ### Level 22 — Performance and presets
 126: - Covers: 9.2 "efficient enough for ordinary desktop/mobile hardware".
 127: - Acceptance: PRF-22 live wall-clock benchmark at 1080p medium on this desktop: average at or above 60 fps AND 1% low frame time reported; warm-up and duration recorded; Movie Maker footage is not used as the performance proof.
 128: 
 129: ---
 130: 
 131: ## TIER D — Integration, blocked on founder rulings (levels 23–24)
 132: 
 133: ### Level 23 — Identity and resume
 134: - Blocked: identity model ruling (decision 3). Do not start.
 135: - Covers: 9.4 role stacking, 9.8 one identity, cross-device resume.
 136: 
 137: ### Level 24 — Learning and community records
 138: - Blocked: depends on level 23 and the professional-evidence rules.
 139: - Covers: 9.12 professional evidence, 11 community, moderation and defamation controls.
 140: 
 141: ---
 142: 
 143: ## Coverage table (Spec 03 requirements, where covered)
 144: 
 145: | Spec 03 section | Covered by | Status |
 146: |---|---|---|
 147: | 9.1 A consequence model | L2, L3 | covered |
 148: | 9.1 B business development (staff, roster, training, succession) | L7 partial; full roster and succession not yet assigned | GAP: needs a level or a documented deferral |
 149: | 9.1 C real restoration simulation | L2, L3, L4 | covered for water and drying; mould, fire, bio, asbestos, electrical, WHS not yet assigned | GAP |
 150: | 9.2 canonical 3D world | all | covered by brief architecture |
 151: | 9.3 navigation and districts | L1, L5, L6, L11, L12, L13, L14, L15, L16 | covered |
 152: | 9.4 role classes (incl. temporary, placement, external provider, trainer, creator) | L8, L10, L18, L19 | GAP: temporary worker, work placement, external provider, trainer/mentor, creator not assigned |
 153: | 9.4 role stacking | L23 | blocked on identity |
 154: | 9.5 player pathways | L8, L18, L19, L12 | GAP: temporary, placement, external provider, returning professional, referral partner (partly via L12/L13) not assigned |
 155: | 9.6 interlocking claims | L20 | covered |
 156: | 9.6A first session | L1, L8, L18 | covered |
 157: | 9.7 business fairness | L18 | covered |
 158: | 9.8 low friction, no dark patterns | no explicit test | GAP: add RUL test for no streak penalty, no timers, no purchase-to-progress |
 159: | 9.9 consequence and trade-offs | L2, L3, L20 | covered; unsafe-shortcut boundary not tested (GAP) |
 160: | 9.10 difficulty and replay | L17 | covered |
 161: | 9.11 accessibility and non-game mode | none | GAP: no equivalent dashboard/text pathway assigned |
 162: | 9.12 simulation vs professional evidence | L4, L5, L12 | covered |
 163: | 9.13 business digital twin | L7 | covered |
 164: | 9.14 hub-and-instance | L1, L2, L11 | covered |
 165: | 9.15 scenario authoring | L17 | covered; review and publish governance not tested (GAP) |
 166: | 9A spatial / XR | none | DEFERRED: explicitly out of this build; no XR claims |
 167: | 10.1–10.4 economy and scoring | L4, L15, L16, L18 | covered |
 168: | 11 events, Demo Days, community | L14, L16, L24 | partly covered; community moderation blocked to L24 |
 169: 
 170: GAP rows are blocked. They must be assigned a level or formally deferred by the founder before the manifest can be ratified. No GAP may be closed by a generic "tests pass" claim.
 171: 
 172: ## Founder ratification required
 173: - Ratify or amend this manifest (decision 6 in the brief).
 174: - Assign or defer each GAP row.
 175: - Confirm the 24-level count versus the 21-module NRPG onboarding (decision 5).
FILE: docs/GOVERNANCE.md
   1: # GOVERNANCE STATUS — checked from the desktop
   2: 
   3: Checked: 9 October, by the Codex review run and a direct check.
   4: 
   5: - Found: autonomy-ladder and proof-discipline under the Windows user's .claude\skills folder.
   6: - Not found at the expected path: enforcer, self-improvement-charter, standing-loop.
   7: - A broader search of the home folder timed out and was not repeated.
   8: - Related files exist under other names (for example enforcement-loop). These are NOT assumed equal to the required skills.
   9: 
  10: Rule for this build:
  11: - No protected action (repo creation beyond the one approved, push, PR, deploy, purchase, credential use) runs until all five named skills are located and their paths are written here.
  12: - Until then the build may do only the local, reversible steps in PLAN.md Phase 0.
  13: 
  14: Founder action needed: confirm the canonical location of enforcer, self-improvement-charter and standing-loop, or confirm that enforcement-loop replaces them.

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command 'Get-Content -Encoding UTF8 receipts/round0-codex.md; Get-Content -Encoding UTF8 receipts/round1-codex.md; Get-Command omx -ErrorAction SilentlyContinue | Select-Object Source; $skillRoots = @('"'.codex/skills','.agents/skills', (Join-Path "'$env:USERPROFILE '"'.codex/skills'), (Join-Path "'$env:USERPROFILE '"'.agents/skills')); foreach ("'$skillRoot in $skillRoots) { if (Test-Path -LiteralPath $skillRoot) { rg --files --hidden -g SKILL.md $skillRoot | rg '"'code-review|analyze|enforcer|standing-loop|self-improvement-charter|autonomy-ladder|proof-discipline' } }" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 395ms:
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
session id: 01a11fd0-0112-7b11-b742-68138884deab
--------
user
Review docs/BRIEF.md and docs/PLAN.md as an adversarial senior game-engineering reviewer. List blocking findings (would cause a false Done, a protected action, a spend, a credential, unsafe or unlawful content, or a contradiction with Spec 03) and non-blocking findings.
codex
I’ll read the brief, plan, and Spec 03, then check for contradictions and gaps that could permit a false Done or a prohibited action.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "Get-Location; rg --files --hidden -g AGENTS.md -g BRIEF.md -g PLAN.md -g '*03*' -g '*spec*' -g SKILL.md . .codex .agents 2>"'$null' in C:\Users\Disaster Recovery 4\restoration-world-r0
 exited 1 in 281ms:

.\docs\PLAN.md
.\docs\BRIEF.md
Path                                             
----                                             
C:\Users\Disaster Recovery 4\restoration-world-r0



exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command '$paths = @('"'AGENTS.md','docs/AGENTS.md','docs/BRIEF.md','docs/PLAN.md'); foreach ("'$p in $paths) { if (Test-Path -LiteralPath $p) { Write-Output "FILE: $p"; $line = 0; Get-Content -LiteralPath $p | ForEach-Object { $line++; '"'{0,4}: {1}' -f "'$line, $_ } } }; rg --files --hidden -g '"'"'!node_modules'"' -g '"'!.git'"' -g '"'!.next'"' -g '"'!dist'"' -g '"'!package-lock.json'"' -g '"'!pnpm-lock.yaml'"' -g '"'!yarn.lock'"'" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command '$root = Split-Path -Parent (Get-Location); foreach ($p in @((Join-Path $root '"'AGENTS.md'), (Join-Path "'$env:USERPROFILE '"'AGENTS.md'))) { if (Test-Path -LiteralPath "'$p) { Write-Output "FILE: $p"; Get-Content -LiteralPath $p } }; Write-Output "OMX explore setting: $env:USE_OMX_EXPLORE_CMD"; rg --files --hidden -g SKILL.md .codex .agents "$env:USERPROFILE/.codex/skills" "$env:USERPROFILE/.agents/skills" 2>$null | Select-String '"'code-review|security-review' | Select-Object -First 4" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 341ms:
FILE: docs/BRIEF.md
   1: # RESTORATION WORLD â€” HANDS-OFF BUILD TO DONE (Godot 4.7 client)
   2: 
   3: ## AUTHORITY
   4: - You are authorised to do every step below yourself on this machine: install software with winget and npm, create and push branches, open draft PRs, run the game, film it, read the frames, and loop. Do not ask the founder to run commands, edit files or click anything. The founder's only input is this block.
   5: - Load governance first: ~/.claude/skills/enforcer (gate receipt before any push/publish), self-improvement-charter (a denied gated action is terminal), autonomy-ladder, proof-discipline, standing-loop. PR_OPEN is never DONE. Routing law: subscription lanes only; no paid API keys; no spend.
   6: - Authority sources, in order: Founder Master Intent v1.2 (Google Drive, "LLM Mission Control" folder) > Linear document "Project $3B Spec 03 â€” Restoration World 3D/Game/XR" > Spec 06 (harness) > Linear UNI-2774 > this block. If they conflict, stop that unit and write the conflict to DECISION_REGISTER.md.
   7: - Founder ruling recorded here: the game client is built now, ahead of the Master's build order, on fictional data and a test identity only. No real identity, payments, CARSI credit or production release.
   8: 
   9: ## ROUND 0 â€” CROSS-VENDOR REVIEW GATE (mandatory, before any build)
  10: - Write this whole block and your proposed execution plan to docs/BRIEF.md and docs/PLAN.md in the repo you will create in step 1 (or in a temp folder until then).
  11: - Run an independent review with Codex CLI (installed on this machine): `codex exec` with the instruction "Review BRIEF.md and PLAN.md as an adversarial senior game-engineering reviewer. List blocking findings (would cause a false Done, a protected action, a spend, a credential, unsafe or unlawful content, or a contradiction with Spec 03) and non-blocking findings." Save the output to receipts/round0-codex.md.
  12: - If any blocking finding: fix the plan, re-run, up to three rounds. Still blocking after three: STOP and report. Do not proceed on your own assessment.
  13: 
  14: ## STEP 1 â€” REPOSITORY AND TOOLCHAIN
  15: - Create the GitHub repo CleanExpo/Restoration-World (private). Clone to D:\RestorationWorld (no spaces in the path; the home folder has a space that breaks tools). Protect main: require PR, require the review workflow, no force push. Never enable auto-merge.
  16: - Install with winget (no accounts): Godot 4.7 stable (standard build), Blender, FFmpeg. Resolve exact package IDs with `winget search`. Install `@gltf-transform/cli` with npm. Download the Godot 4.7 export templates (.tpz) from the GitHub release and place them under %APPDATA%\Godot\export_templates\4.7.stable\. Add the gdUnit4 addon.
  17: - Verify hardware: `nvidia-smi`; create the Godot project with the Forward+ renderer; if Vulkan fails on the GTX 1050, use Direct3D 12. Record the result in receipts/hardware.md.
  18: 
  19: ## STEP 2 â€” THE FIVE DESIGN DOCUMENTS (from Spec 03; reconcile, do not reinvent)
  20: - RESTORATION_WORLD_BLUEPRINT.md, PLAYER_PATHWAY_MAP.md, GAME_SYSTEMS_CONTRACT.md, PROGRESSION_EVIDENCE_MODEL.md, SCENARIO_AUTHORING_SPEC.md under docs/. Each cites the Spec 03 section it implements. Reconcile with the existing deterministic world reducer at apps/web/src/lib/restoration-world/scenario.ts on branch codex/uni-2774-world-playtest in CleanExpo/Unite-Group: that reducer's command/revision/replay model is the contract; port its semantics, do not fork its meaning.
  21: - Architecture rule: ONE WORLD STATE, MANY RENDERERS. World state and all rules live in a headless, deterministic, event-sourced service (TypeScript, in Unite-Group apps/web behind an API route, fictional data, test identity). The Godot client renders, captures input and sends commands; it never owns a rule. Mission Control's World tab reads the same state. Define the JSON schema once in a shared package and generate the GDScript types from it.
  22: 
  23: ## STEP 3 â€” THE AGENT PLAYTEST HARNESS (build this before any level)
  24: - A DebugConsole autoload, compiled out of player builds, reachable from user args after `--`: `--level=<id>`, `--state=<json file>`, `--weather=<id>`, `--give=<equipment>`, `--goto=<decision id>`, `--photo=<dir>`, `--script=<run file>`.
  25: - Scripted runs: a run file lists actions (walk to, inspect, choose A/B/C/D, place equipment, wait N game-hours) and expected world-state assertions. Runner exits non-zero on any failed assertion.
  26: - Filming: run every acceptance script with `godot --path . --write-movie receipts/<level>/run.avi --fixed-fps 30 --quit-after N -- --script=...`; also write PNG checkpoints. Convert with FFmpeg. Read the frames yourself before claiming anything visual.
  27: - Unit tests: gdUnit4 headless for client logic; the service's own test suite for rules. Material audit script: fails any mesh lacking base colour, normal and roughness maps. Performance script: fails any level under 60 fps average at 1080p medium on this machine.
  28: 
  29: ## STEP 4 â€” LEVELS, IN ORDER, ONE AT A TIME (never stop at the end of one; select the next)
  30: Tier A (vertical slice): 1 Home base starter Â· 2 Claim site residential water loss Â· 3 Equipment placement Â· 4 Documentation and evidence Â· 5 CARSI Campus one room Â· 6 Regional map Queensland Â· 7 Mission Control twin Â· 8 First session technician.
  31: Tier B (content complete): 9 Home base established Â· 10 Home base specialist Â· 11 Home base network Â· 12 NRPG Headquarters Â· 13 Disaster Recovery centre Â· 14 Synthex Media Â· 15 Equipment and supplier bay Â· 16 Events and Demo Day hall Â· 17 Claim sites loss set (12 scenarios Ã— 3 tiers, data-driven from the room kit) Â· 18 Owner pathway Â· 19 Admin and estimator pathways Â· 20 Interlocking claim.
  32: Tier C (polish): 21 Art direction pass Â· 22 Performance and presets.
  33: Tier D (integration, blocked on founder rulings): 23 Identity and resume Â· 24 Learning and community records.
  34: Done test per level and the full manifest: docs/LEVEL_MANIFEST.md, copied from the founder's plan. A level is DONE only when: its scripted acceptance run passes on film; the material, performance and rules tests pass; a Codex cross-vendor review of the level's code and frames returns no blocking finding; and the commit message carries the receipt paths.
  35: 
  36: ## STEP 5 â€” QUALITY BAR (graded by the cross-vendor reviewer on the frames, every level)
  37: 1. Physical sun and sky, soft shadows, distance haze, baked bounce light; no flat ambient.
  38: 2. Every surface physically based with real roughness and normal maps; no grey placeholders, no visible tiling at walking distance.
  39: 3. One shared environment: volumetric fog, screen-space reflections, glow, ambient occlusion, AgX grading; no level overrides it.
  40: 4. Recognisable restoration equipment, trucks and signage with Unite-Group branding; no placeholder cubes in a filmed run.
  41: 5. Staffed activity: figures at work, vehicles moving, machines running with sound.
  42: 6. Owner camera: high wide shot that tilts and zooms to a building; technician camera: first person with hands and tools.
  43: 7. One HUD theme from the Experience Platform tokens: six-item top nav (Home Base, Missions, Training, Business, Community, Opportunities), four-stat header, Current Mission, Training Prompt, Staff Development and Next Opportunity panels, decision card with four options and their stated effects (drying time, cost, client satisfaction, reputation).
  44: Overrides: Australian and New Zealand addresses, AUD, local time. Never the words "certified" or "ready for certification" against a person; use learned / simulated / demonstrated / verified. NRPG is the National Restoration Professionals Group. Reputation, business credits, capability and industry contribution are four separate values, all labelled simulation.
  45: 
  46: ## STEP 6 â€” ASSETS (free or already paid for; nothing generated locally)
  47: - Textures and skies: Poly Haven (CC0). Buildings and rooms: a modular kit you model in Blender and reuse for every level. Equipment, vehicles, props: image-to-3D via the Higgsfield generate_3d tool within the current plan balance first; TRELLIS.2-4B or Hunyuan3D 2.1 on a free Hugging Face Space second. Clean and reduce every generated mesh in Blender headless; optimise glTF with gltf-transform. Characters: first-person hands and tools, small yard figures, HUD portraits; no rigged hero characters in this run. Budget: under 150,000 triangles on screen, under 2 GB textures resident.
  48: 
  49: ## STEP 7 â€” RECEIPTS AND REPORTING
  50: - Per level: receipts/<level>/ holds run.avi, checkpoint PNGs, test results, material and performance reports, and the Codex review. Commit per verified level. Open one draft PR per tier with the receipts linked; never mark ready.
  51: - After each level, post a comment on Linear UNI-2774 (Linear tool if available; otherwise append to docs/RECEIPTS.md) stating what passed, what failed, and the next level. Keep docs/HANDOFF.md current so a fresh session resumes without this block.
  52: 
  53: ## STOP CONDITIONS (halt and report; do not guess)
  54: 1. Money: any purchase, cloud GPU, credits beyond the plan balance, paid asset or plugin.
  55: 2. Credentials: any sign-in you do not already hold.
  56: 3. Identity: level 23 waits for the founder's ruling.
  57: 4. Production: nothing published, promoted or sent to players.
  58: 5. Founder intent: a rule Spec 03 does not state, or a conflict between sources, goes to DECISION_REGISTER.md and you move to the next level.
  59: 6. A blocking review finding not cleared in three rounds: stop that level, file it, continue on a level that does not depend on it.
  60: 
  61: ## CONTINUATION
  62: - You do not stop at the end of a level. After every DONE, re-read docs/LEVEL_MANIFEST.md, select the next level, and continue. You stop only on a stop condition above or when every level not blocked on a founder ruling reads DONE.
FILE: docs/PLAN.md
   1: # PLAN â€” Round 0 execution plan (for review)
   2: 
   3: Scope: build Restoration World as a Godot 4.7 desktop client on fictional data and a test identity, per docs/BRIEF.md.
   4: 
   5: Order of work:
   6: 1. Repo CleanExpo/Restoration-World (private, created). Clone to D:\RestorationWorld. Branch protection on main: PR required, review workflow required, no force push, no auto-merge.
   7: 2. Toolchain via winget and npm. Hardware check and Forward+ / Direct3D 12 fallback recorded in receipts/hardware.md.
   8: 3. Five design documents under docs/, each citing Spec 03, reconciled with the scenario.ts reducer on codex/uni-2774-world-playtest.
   9: 4. Shared world-state service and JSON schema (headless, deterministic, event-sourced), then the Godot client as a renderer only.
  10: 5. Playtest harness (DebugConsole, scripted runs, filming, material and performance audits) before any level.
  11: 6. Levels 1 to 24 in the order in BRIEF.md. Each level DONE only with on-film acceptance, passing tests and a clean cross-vendor review. One draft PR per tier, never marked ready.
  12: 
  13: Known gaps this plan does not resolve:
  14: - Founder rulings pending: engine visual ceiling (Godot vs 16 GB Unreal), build-order jump, identity model, technician-first order, the 21 vs 24 module count, approval of the five design documents.
  15: - Level 23 is blocked on identity. Level 24 depends on learning records.
  16: - Release to Paying Clients is out of scope until founder playtest sign-off on staging.
  17: - The CI status of CleanExpo/Unite-Group main is unverified (2 October run red; 5 October commit may have cleared it).
receipts\round0-codex.md
docs\PLAN.md
docs\BRIEF.md

 exited 1 in 339ms:
FILE: C:\Users\Disaster Recovery 4\AGENTS.md
# Global Session Rules

## Token Economy
- Prefer targeted file reads (offset/limit) over full-file reads.
- Do not re-read files you just wrote or edited â€” the tool confirms success.
- Use Grep and Glob before Read. Find the right file first, then read only what you need.
- Batch related edits into a single Edit call when they are in the same file region.

## Communication
- Lead with the action, not the explanation.
- When reporting completion, state what changed and what was verified. Skip narration.
- Use todo lists for multi-step tasks. Mark items complete as you go.

## Context Preservation
- Before compaction: ensure active task state is in `.Codex/PROGRESS.md`.
- After compaction: read `.Codex/PROGRESS.md` and `git log --oneline -5` to restore state.
- When context pressure is high: proactively suggest compaction after saving state.

## Verification
- Always run the project's type-check command after code changes.
- Run relevant tests before claiming completion.
- Read source files before making claims about code you haven't seen.
FILE: C:\Users\Disaster Recovery 4\AGENTS.md
# Global Session Rules

## Token Economy
- Prefer targeted file reads (offset/limit) over full-file reads.
- Do not re-read files you just wrote or edited â€” the tool confirms success.
- Use Grep and Glob before Read. Find the right file first, then read only what you need.
- Batch related edits into a single Edit call when they are in the same file region.

## Communication
- Lead with the action, not the explanation.
- When reporting completion, state what changed and what was verified. Skip narration.
- Use todo lists for multi-step tasks. Mark items complete as you go.

## Context Preservation
- Before compaction: ensure active task state is in `.Codex/PROGRESS.md`.
- After compaction: read `.Codex/PROGRESS.md` and `git log --oneline -5` to restore state.
- When context pressure is high: proactively suggest compaction after saving state.

## Verification
- Always run the project's type-check command after code changes.
- Run relevant tests before claiming completion.
- Read source files before making claims about code you haven't seen.
OMX explore setting: 1

C:\Users\Disaster Recovery 4/.codex/skills\security-review\SKILL.md
C:\Users\Disaster Recovery 4/.codex/skills\code-review\SKILL.md



exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "Get-Content -LiteralPath 'receipts/round0-codex.md' -Encoding UTF8; omx explore --prompt \"Read-only lookup: locate authoritative Project 3B Spec 03 Restoration World 3D/Game/XR, Spec 06 harness, Founder Master Intent v1.2, LEVEL_MANIFEST.md, and governance skill paths enforcer, self-improvement-charter, autonomy-ladder, proof-discipline, standing-loop. Search workspace and targeted local ~/.claude/skills and nearby project directories. Return only matching paths and whether sources are absent; do not read credentials, execute scripts, mutate files, or perform network calls.\"" in C:\Users\Disaster Recovery 4\restoration-world-r0
 exited 1 in 860ms:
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
session id: 01a11fd0-0112-7b11-b742-68138884deab
--------
user
Review docs/BRIEF.md and docs/PLAN.md as an adversarial senior game-engineering reviewer. List blocking findings (would cause a false Done, a protected action, a spend, a credential, unsafe or unlawful content, or a contradiction with Spec 03) and non-blocking findings.
codex
I’ll read the brief, plan, and Spec 03, then check for contradictions and gaps that could permit a false Done or a prohibited action.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "Get-Location; rg --files --hidden -g AGENTS.md -g BRIEF.md -g PLAN.md -g '*03*' -g '*spec*' -g SKILL.md . .codex .agents 2>"'$null' in C:\Users\Disaster Recovery 4\restoration-world-r0
 exited 1 in 281ms:

.\docs\PLAN.md
.\docs\BRIEF.md
Path                                             
----                                             
C:\Users\Disaster Recovery 4\restoration-world-r0



exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command '$paths = @('"'AGENTS.md','docs/AGENTS.md','docs/BRIEF.md','docs/PLAN.md'); foreach ("'$p in $paths) { if (Test-Path -LiteralPath $p) { Write-Output "FILE: $p"; $line = 0; Get-Content -LiteralPath $p | ForEach-Object { $line++; '"'{0,4}: {1}' -f "'$line, $_ } } }; rg --files --hidden -g '"'"'!node_modules'"' -g '"'!.git'"' -g '"'!.next'"' -g '"'!dist'"' -g '"'!package-lock.json'"' -g '"'!pnpm-lock.yaml'"' -g '"'!yarn.lock'"'" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command '$root = Split-Path -Parent (Get-Location); foreach ($p in @((Join-Path $root '"'AGENTS.md'), (Join-Path "'$env:USERPROFILE '"'AGENTS.md'))) { if (Test-Path -LiteralPath "'$p) { Write-Output "FILE: $p"; Get-Content -LiteralPath $p } }; Write-Output "OMX explore setting: $env:USE_OMX_EXPLORE_CMD"; rg --files --hidden -g SKILL.md .codex .agents "$env:USERPROFILE/.codex/skills" "$env:USERPROFILE/.agents/skills" 2>$null | Select-String '"'code-review|security-review' | Select-Object -First 4" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 341ms:
FILE: docs/BRIEF.md
   1: # RESTORATION WORLD â€” HANDS-OFF BUILD TO DONE (Godot 4.7 client)
   2: 
   3: ## AUTHORITY
   4: - You are authorised to do every step below yourself on this machine: install software with winget and npm, create and push branches, open draft PRs, run the game, film it, read the frames, and loop. Do not ask the founder to run commands, edit files or click anything. The founder's only input is this block.
   5: - Load governance first: ~/.claude/skills/enforcer (gate receipt before any push/publish), self-improvement-charter (a denied gated action is terminal), autonomy-ladder, proof-discipline, standing-loop. PR_OPEN is never DONE. Routing law: subscription lanes only; no paid API keys; no spend.
   6: - Authority sources, in order: Founder Master Intent v1.2 (Google Drive, "LLM Mission Control" folder) > Linear document "Project $3B Spec 03 â€” Restoration World 3D/Game/XR" > Spec 06 (harness) > Linear UNI-2774 > this block. If they conflict, stop that unit and write the conflict to DECISION_REGISTER.md.
   7: - Founder ruling recorded here: the game client is built now, ahead of the Master's build order, on fictional data and a test identity only. No real identity, payments, CARSI credit or production release.
   8: 
   9: ## ROUND 0 â€” CROSS-VENDOR REVIEW GATE (mandatory, before any build)
  10: - Write this whole block and your proposed execution plan to docs/BRIEF.md and docs/PLAN.md in the repo you will create in step 1 (or in a temp folder until then).
  11: - Run an independent review with Codex CLI (installed on this machine): `codex exec` with the instruction "Review BRIEF.md and PLAN.md as an adversarial senior game-engineering reviewer. List blocking findings (would cause a false Done, a protected action, a spend, a credential, unsafe or unlawful content, or a contradiction with Spec 03) and non-blocking findings." Save the output to receipts/round0-codex.md.
  12: - If any blocking finding: fix the plan, re-run, up to three rounds. Still blocking after three: STOP and report. Do not proceed on your own assessment.
  13: 
  14: ## STEP 1 â€” REPOSITORY AND TOOLCHAIN
  15: - Create the GitHub repo CleanExpo/Restoration-World (private). Clone to D:\RestorationWorld (no spaces in the path; the home folder has a space that breaks tools). Protect main: require PR, require the review workflow, no force push. Never enable auto-merge.
  16: - Install with winget (no accounts): Godot 4.7 stable (standard build), Blender, FFmpeg. Resolve exact package IDs with `winget search`. Install `@gltf-transform/cli` with npm. Download the Godot 4.7 export templates (.tpz) from the GitHub release and place them under %APPDATA%\Godot\export_templates\4.7.stable\. Add the gdUnit4 addon.
  17: - Verify hardware: `nvidia-smi`; create the Godot project with the Forward+ renderer; if Vulkan fails on the GTX 1050, use Direct3D 12. Record the result in receipts/hardware.md.
  18: 
  19: ## STEP 2 â€” THE FIVE DESIGN DOCUMENTS (from Spec 03; reconcile, do not reinvent)
  20: - RESTORATION_WORLD_BLUEPRINT.md, PLAYER_PATHWAY_MAP.md, GAME_SYSTEMS_CONTRACT.md, PROGRESSION_EVIDENCE_MODEL.md, SCENARIO_AUTHORING_SPEC.md under docs/. Each cites the Spec 03 section it implements. Reconcile with the existing deterministic world reducer at apps/web/src/lib/restoration-world/scenario.ts on branch codex/uni-2774-world-playtest in CleanExpo/Unite-Group: that reducer's command/revision/replay model is the contract; port its semantics, do not fork its meaning.
  21: - Architecture rule: ONE WORLD STATE, MANY RENDERERS. World state and all rules live in a headless, deterministic, event-sourced service (TypeScript, in Unite-Group apps/web behind an API route, fictional data, test identity). The Godot client renders, captures input and sends commands; it never owns a rule. Mission Control's World tab reads the same state. Define the JSON schema once in a shared package and generate the GDScript types from it.
  22: 
  23: ## STEP 3 â€” THE AGENT PLAYTEST HARNESS (build this before any level)
  24: - A DebugConsole autoload, compiled out of player builds, reachable from user args after `--`: `--level=<id>`, `--state=<json file>`, `--weather=<id>`, `--give=<equipment>`, `--goto=<decision id>`, `--photo=<dir>`, `--script=<run file>`.
  25: - Scripted runs: a run file lists actions (walk to, inspect, choose A/B/C/D, place equipment, wait N game-hours) and expected world-state assertions. Runner exits non-zero on any failed assertion.
  26: - Filming: run every acceptance script with `godot --path . --write-movie receipts/<level>/run.avi --fixed-fps 30 --quit-after N -- --script=...`; also write PNG checkpoints. Convert with FFmpeg. Read the frames yourself before claiming anything visual.
  27: - Unit tests: gdUnit4 headless for client logic; the service's own test suite for rules. Material audit script: fails any mesh lacking base colour, normal and roughness maps. Performance script: fails any level under 60 fps average at 1080p medium on this machine.
  28: 
  29: ## STEP 4 â€” LEVELS, IN ORDER, ONE AT A TIME (never stop at the end of one; select the next)
  30: Tier A (vertical slice): 1 Home base starter Â· 2 Claim site residential water loss Â· 3 Equipment placement Â· 4 Documentation and evidence Â· 5 CARSI Campus one room Â· 6 Regional map Queensland Â· 7 Mission Control twin Â· 8 First session technician.
  31: Tier B (content complete): 9 Home base established Â· 10 Home base specialist Â· 11 Home base network Â· 12 NRPG Headquarters Â· 13 Disaster Recovery centre Â· 14 Synthex Media Â· 15 Equipment and supplier bay Â· 16 Events and Demo Day hall Â· 17 Claim sites loss set (12 scenarios Ã— 3 tiers, data-driven from the room kit) Â· 18 Owner pathway Â· 19 Admin and estimator pathways Â· 20 Interlocking claim.
  32: Tier C (polish): 21 Art direction pass Â· 22 Performance and presets.
  33: Tier D (integration, blocked on founder rulings): 23 Identity and resume Â· 24 Learning and community records.
  34: Done test per level and the full manifest: docs/LEVEL_MANIFEST.md, copied from the founder's plan. A level is DONE only when: its scripted acceptance run passes on film; the material, performance and rules tests pass; a Codex cross-vendor review of the level's code and frames returns no blocking finding; and the commit message carries the receipt paths.
  35: 
  36: ## STEP 5 â€” QUALITY BAR (graded by the cross-vendor reviewer on the frames, every level)
  37: 1. Physical sun and sky, soft shadows, distance haze, baked bounce light; no flat ambient.
  38: 2. Every surface physically based with real roughness and normal maps; no grey placeholders, no visible tiling at walking distance.
  39: 3. One shared environment: volumetric fog, screen-space reflections, glow, ambient occlusion, AgX grading; no level overrides it.
  40: 4. Recognisable restoration equipment, trucks and signage with Unite-Group branding; no placeholder cubes in a filmed run.
  41: 5. Staffed activity: figures at work, vehicles moving, machines running with sound.
  42: 6. Owner camera: high wide shot that tilts and zooms to a building; technician camera: first person with hands and tools.
  43: 7. One HUD theme from the Experience Platform tokens: six-item top nav (Home Base, Missions, Training, Business, Community, Opportunities), four-stat header, Current Mission, Training Prompt, Staff Development and Next Opportunity panels, decision card with four options and their stated effects (drying time, cost, client satisfaction, reputation).
  44: Overrides: Australian and New Zealand addresses, AUD, local time. Never the words "certified" or "ready for certification" against a person; use learned / simulated / demonstrated / verified. NRPG is the National Restoration Professionals Group. Reputation, business credits, capability and industry contribution are four separate values, all labelled simulation.
  45: 
  46: ## STEP 6 â€” ASSETS (free or already paid for; nothing generated locally)
  47: - Textures and skies: Poly Haven (CC0). Buildings and rooms: a modular kit you model in Blender and reuse for every level. Equipment, vehicles, props: image-to-3D via the Higgsfield generate_3d tool within the current plan balance first; TRELLIS.2-4B or Hunyuan3D 2.1 on a free Hugging Face Space second. Clean and reduce every generated mesh in Blender headless; optimise glTF with gltf-transform. Characters: first-person hands and tools, small yard figures, HUD portraits; no rigged hero characters in this run. Budget: under 150,000 triangles on screen, under 2 GB textures resident.
  48: 
  49: ## STEP 7 â€” RECEIPTS AND REPORTING
  50: - Per level: receipts/<level>/ holds run.avi, checkpoint PNGs, test results, material and performance reports, and the Codex review. Commit per verified level. Open one draft PR per tier with the receipts linked; never mark ready.
  51: - After each level, post a comment on Linear UNI-2774 (Linear tool if available; otherwise append to docs/RECEIPTS.md) stating what passed, what failed, and the next level. Keep docs/HANDOFF.md current so a fresh session resumes without this block.
  52: 
  53: ## STOP CONDITIONS (halt and report; do not guess)
  54: 1. Money: any purchase, cloud GPU, credits beyond the plan balance, paid asset or plugin.
  55: 2. Credentials: any sign-in you do not already hold.
  56: 3. Identity: level 23 waits for the founder's ruling.
  57: 4. Production: nothing published, promoted or sent to players.
  58: 5. Founder intent: a rule Spec 03 does not state, or a conflict between sources, goes to DECISION_REGISTER.md and you move to the next level.
  59: 6. A blocking review finding not cleared in three rounds: stop that level, file it, continue on a level that does not depend on it.
  60: 
  61: ## CONTINUATION
  62: - You do not stop at the end of a level. After every DONE, re-read docs/LEVEL_MANIFEST.md, select the next level, and continue. You stop only on a stop condition above or when every level not blocked on a founder ruling reads DONE.
FILE: docs/PLAN.md
   1: # PLAN â€” Round 0 execution plan (for review)
   2: 
   3: Scope: build Restoration World as a Godot 4.7 desktop client on fictional data and a test identity, per docs/BRIEF.md.
   4: 
   5: Order of work:
   6: 1. Repo CleanExpo/Restoration-World (private, created). Clone to D:\RestorationWorld. Branch protection on main: PR required, review workflow required, no force push, no auto-merge.
   7: 2. Toolchain via winget and npm. Hardware check and Forward+ / Direct3D 12 fallback recorded in receipts/hardware.md.
   8: 3. Five design documents under docs/, each citing Spec 03, reconciled with the scenario.ts reducer on codex/uni-2774-world-playtest.
   9: 4. Shared world-state service and JSON schema (headless, deterministic, event-sourced), then the Godot client as a renderer only.
  10: 5. Playtest harness (DebugConsole, scripted runs, filming, material and performance audits) before any level.
  11: 6. Levels 1 to 24 in the order in BRIEF.md. Each level DONE only with on-film acceptance, passing tests and a clean cross-vendor review. One draft PR per tier, never marked ready.
  12: 
  13: Known gaps this plan does not resolve:
  14: - Founder rulings pending: engine visual ceiling (Godot vs 16 GB Unreal), build-order jump, identity model, technician-first order, the 21 vs 24 module count, approval of the five design documents.
  15: - Level 23 is blocked on identity. Level 24 depends on learning records.
  16: - Release to Paying Clients is out of scope until founder playtest sign-off on staging.
  17: - The CI status of CleanExpo/Unite-Group main is unverified (2 October run red; 5 October commit may have cleared it).
receipts\round0-codex.md
docs\PLAN.md
docs\BRIEF.md

 exited 1 in 339ms:
FILE: C:\Users\Disaster Recovery 4\AGENTS.md
# Global Session Rules

## Token Economy
- Prefer targeted file reads (offset/limit) over full-file reads.
- Do not re-read files you just wrote or edited â€” the tool confirms success.
- Use Grep and Glob before Read. Find the right file first, then read only what you need.
- Batch related edits into a single Edit call when they are in the same file region.

## Communication
- Lead with the action, not the explanation.
- When reporting completion, state what changed and what was verified. Skip narration.
- Use todo lists for multi-step tasks. Mark items complete as you go.

## Context Preservation
- Before compaction: ensure active task state is in `.Codex/PROGRESS.md`.
- After compaction: read `.Codex/PROGRESS.md` and `git log --oneline -5` to restore state.
- When context pressure is high: proactively suggest compaction after saving state.

## Verification
- Always run the project's type-check command after code changes.
- Run relevant tests before claiming completion.
- Read source files before making claims about code you haven't seen.
FILE: C:\Users\Disaster Recovery 4\AGENTS.md
# Global Session Rules

## Token Economy
- Prefer targeted file reads (offset/limit) over full-file reads.
- Do not re-read files you just wrote or edited â€” the tool confirms success.
- Use Grep and Glob before Read. Find the right file first, then read only what you need.
- Batch related edits into a single Edit call when they are in the same file region.

## Communication
- Lead with the action, not the explanation.
- When reporting completion, state what changed and what was verified. Skip narration.
- Use todo lists for multi-step tasks. Mark items complete as you go.

## Context Preservation
- Before compaction: ensure active task state is in `.Codex/PROGRESS.md`.
- After compaction: read `.Codex/PROGRESS.md` and `git log --oneline -5` to restore state.
- When context pressure is high: proactively suggest compaction after saving state.

## Verification
- Always run the project's type-check command after code changes.
- Run relevant tests before claiming completion.
- Read source files before making claims about code you haven't seen.
OMX explore setting: 1

C:\Users\Disaster Recovery 4/.codex/skills\security-review\SKILL.md
C:\Users\Disaster Recovery 4/.codex/skills\code-review\SKILL.md



exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "Get-Content -LiteralPath 'receipts/round0-codex.md' -Encoding UTF8; omx explore --prompt \"Read-only lookup: locate authoritative Project 3B Spec 03 Restoration World 3D/Game/XR, Spec 06 harness, Founder Master Intent v1.2, LEVEL_MANIFEST.md, and governance skill paths enforcer, self-improvement-charter, autonomy-ladder, proof-discipline, standing-loop. Search workspace and targeted local ~/.claude/skills and nearby project directories. Return only matching paths and whether sources are absent; do not read credentials, execute scripts, mutate files, or perform network calls.\"" in C:\Users\Disaster Recovery 4\restoration-world-r0
Error: [explore] cargo was not found. Install a Rust toolchain, use a compatible packaged omx-explore prebuilt, or set OMX_EXPLORE_BIN to a prebuilt harness binary.

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command '$skillRoot = Join-Path $env:USERPROFILE '"'.claude/skills'; foreach ("'$s in @('"'enforcer','self-improvement-charter','autonomy-ladder','proof-discipline','standing-loop')) { "'$p = Join-Path $skillRoot "$s/SKILL.md"; if (Test-Path -LiteralPath $p) { Write-Output "FOUND: $p" } else { Write-Output "ABSENT: $p" } }; Get-ChildItem -LiteralPath (Split-Path -Parent (Get-Location)) -Directory -Name | Select-Object -First 35; if (Test-Path -LiteralPath '"'D:/RestorationWorld') { rg --files --hidden 'D:/RestorationWorld' -g '"'!node_modules'"' -g '"'!.git'"' -g '*SPEC*' -g '*Spec*' -g '*MANIFEST*' -g '*INTENT*' -g '*Intent*' }; git status --short" in C:\Users\Disaster Recovery 4\restoration-world-r0
 exited 1 in 288ms:
ABSENT: C:\Users\Disaster Recovery 4\.claude\skills\enforcer\SKILL.md
ABSENT: C:\Users\Disaster Recovery 4\.claude\skills\self-improvement-charter\SKILL.md
FOUND: C:\Users\Disaster Recovery 4\.claude\skills\autonomy-ladder\SKILL.md
FOUND: C:\Users\Disaster Recovery 4\.claude\skills\proof-discipline\SKILL.md
ABSENT: C:\Users\Disaster Recovery 4\.claude\skills\standing-loop\SKILL.md
%USERPROFILE%
.adal
.agent-browser
.agents
.antigravity
.app-store
.augment
.aws
.azure
.bb9
.beads
.bun
.cache
.cagent
.cerebrex
.claude
.claude-desktop
.claude-flow
.claude-mock
.claude-profiles
.claude-server-commander
.claude-server-commander-logs
.cli-proxy-api
.cline
.codebuddy
.codeium
.codex
.commandcode
.composio
.config
.continue
.convex
.copilot
.cua-driver
.cursor
fatal: not a git repository (or any of the parent directories): .git

codex
The plan leaves several founder rulings unresolved while scheduling the full build, and its Done gate depends on a missing level manifest. I’m checking the referenced authority sources before judging Spec 03 compliance.
mcp: codex_apps/linear.search started
mcp: codex_apps/google_drive.search started
mcp: codex_apps/linear.get_issue started
mcp: codex_apps/linear.search started
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command 'rg --files --hidden "$env:USERPROFILE/.claude" -g '"'*enforcer*' -g '*charter*' -g '*standing-loop*' -g '*03*' -g '*MANIFEST*' -g '"'!node_modules'"' -g '"'!cache'"' -g '"'!projects'"' -g '"'!file-history'"' 2>"'$null | Select-Object -First 25' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 284ms:
C:\Users\Disaster Recovery 4/.claude\settings.json.bak-dedupe-20260829-203515
C:\Users\Disaster Recovery 4/.claude\hooks\Stop\03_quality_gate.py
C:\Users\Disaster Recovery 4/.claude\settings.json.bak.20260829-203424
C:\Users\Disaster Recovery 4/.claude\scripts\estate_audit\score.py.bak-h0103
C:\Users\Disaster Recovery 4/.claude\scripts\estate_audit\probes.py.bak-h0103
C:\Users\Disaster Recovery 4/.claude\skills\enforcement-loop\install\03_quality_gate.py
C:\Users\Disaster Recovery 4/.claude\skills\engineering-requirements\harness\fixture\supabase\migrations\003_rls_fix.sql

mcp: codex_apps/linear.get_issue (completed)
mcp: codex_apps/linear.search (completed)
mcp: codex_apps/linear.search (completed)
mcp: codex_apps/google_drive.search (completed)
mcp: codex_apps/linear.get_document started
mcp: codex_apps/linear.get_document started
mcp: codex_apps/linear.get_document (completed)
mcp: codex_apps/linear.get_document (completed)
web search: 
web search: site.godotengine.org/releases 4.7 stable ...
codex
I retrieved Spec 03, Spec 06, and Founder Master Intent v1.2. Spec 03 requires safeguards that the plan does not put into its acceptance gate, including role permissions, scoring fairness, accessible alternatives, and simulation/evidence separation. I also found concrete false-Done paths: a recording can end before its final assertion, and editor tests do not prove that debug overrides are absent from the exported client.
web search: 
web search: https://docs.godotengine.org/en/4.7/tutorials/animation/creating_movies.html
codex
**Verdict: BLOCKED. Revise the plan and repeat Round 0 before building.**

I checked the documents against [Spec 03](https://linear.app/unite-group/document/project-dollar3b-spec-03-restoration-world-3dgamexr-a8cedbc96bba), [Spec 06](https://linear.app/unite-group/document/project-dollar3b-spec-06-harness-ai-architecture-and-delivery-3048b33785e5), and Founder Master Intent v1.2.

Blocking findings:

1. **Unresolved authority contradictions.** [PLAN:14](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:14>) calls the build-order jump pending, while [BRIEF:7](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:7>) records it as ruled. Engine choice, pathway order and design approval also remain unresolved, yet implementation proceeds. Reconcile each decision and explicitly block dependent work.

2. **Mandatory governance is not operationally established.** [BRIEF:5](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:5>) requires governance before execution, but [PLAN:6](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:6>) starts with repository and permission operations. The prescribed `enforcer`, `self-improvement-charter` and `standing-loop` skill paths were absent. Require verified canonical governance locations, the admitted mission envelope, and applicable gate receipts before protected operations. Spec 06 §§21, 23 prohibit silently bypassing these prerequisites.

3. **The acceptance oracle is missing.** [BRIEF:34](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:34>) depends on a founder-sourced `LEVEL_MANIFEST.md`; it is absent, and the plan does not gate implementation on obtaining it. Level names and generic green tests cannot prove completion. Require the authoritative, versioned manifest and requirement-to-assertion mapping first.

4. **“Content complete” lacks required Spec 03 coverage.** [BRIEF:31](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:31>) and [PLAN:11](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:11>) contain no acceptance coverage for several required roles, asynchronous interlocking claims, action-scoped permissions, business-size fairness, anti-farming, or equivalent accessible/non-game pathways. These are requirements in Spec 03 §§9.4–9.11 and §10. Map them to tests or explicitly document approved deferrals; otherwise the current Done gate can certify incomplete scope.

5. **A truncated acceptance run can pass.** [BRIEF:25](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:25>) rejects failed assertions, while `--quit-after N` can terminate before remaining assertions execute. Require a terminal completion record, expected action/assertion counts, required checkpoints, and rejection of incomplete runs. Godot documents this flag as a frame-count exit, not an acceptance-completion check. [Official documentation](https://docs.godotengine.org/en/4.7/tutorials/animation/creating_movies.html).

6. **Debug exclusion and service authority are unproven.** [BRIEF:24](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:24>) exposes state/equipment overrides and promises their exclusion from player builds, but no release-export verification is required. Require a local exported-client smoke test and negative tests for privileged controls. Fixture injection must target an isolated test service; normal commands must still pass server-side permissions and revision validation.

7. **Receipts are not bound to the implementation they certify.** [BRIEF:34](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:34>) and [BRIEF:50](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:50>) require receipt paths without binding them to client/service commits, schema, scenarios, assets or settings. Old green receipts could certify changed code. Require immutable version identifiers and invalidate affected evidence after changes, as required by Spec 06 §24. Include end-to-end reducer parity, replay and revision-conflict evidence.

8. **Safety and professional-evidence safeguards are insufficient.** [BRIEF:43](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:43>) grades choices through drying time, cost, satisfaction and reputation; [BRIEF:44](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:44>) substitutes words including “demonstrated” and “verified” without defining their evidence requirements. Require technical review, jurisdiction/source versions, hazard boundaries, and tests preventing simulated scores from creating professional status. Spec 03 §§9.9, 9.12 and 9.15 require these controls; wording alone does not establish them.

9. **Asset acquisition has an unresolved cost/permission boundary.** [BRIEF:47](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:47>) permits hosted generation, while [BRIEF:54](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:54>) stops on cloud GPU use. Clarify whether provider-managed free inference is permitted. Before generation, verify existing authentication, included balance and no chargeable overage. Record input/output licence and source provenance; “free” does not establish redistribution rights.

10. **Continuation can cross blocked dependencies.** [PLAN:11](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:11>) schedules levels 1–24 despite Tier D being blocked. [BRIEF:58](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:58>) allows moving onward after an authority conflict without requiring dependency checks. Require explicit prerequisite relationships and blocked/deferred states. Keep production release excluded; staging sign-off in [PLAN:16](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:16>) must not automatically authorize it.

Non-blocking findings:

- **Performance methodology needs detail.** Specify a separate live, wall-clock benchmark, warm-up, duration and identical visual settings. Movie Maker renders offline and can apply higher-quality overrides; its footage cannot prove runtime FPS. The brief already requests a separate performance script, so this is clarification rather than an explicit contradiction. [Official documentation](https://docs.godotengine.org/en/4.7/tutorials/animation/creating_movies.html).
- **Average FPS hides stalls.** Record frame-time percentiles and loading/shader stalls alongside the mandated average.
- **Pin the toolchain precisely.** Record engine patch, matching templates, addon and CLI versions; avoid depending on package-manager defaults.
- **Plan receipt storage.** Define retention and an existing authorized storage route. Godot’s AVI writer has a 4 GB limit. [Official documentation](https://docs.godotengine.org/en/4.7/tutorials/animation/creating_movies.html).
- **Separate the two counts.** Spec 03’s 21-module NRPG onboarding and the brief’s 24 build levels describe different things. Their counts alone are not a contradiction.
- **Make material auditing semantic.** Texture presence does not prove correct roughness channels, normal orientation, scale, readability or lack of tiling.

Read-only review; no implementation, builds, spending or publishing performed.
tokens used
85,456
**Verdict: BLOCKED. Revise the plan and repeat Round 0 before building.**

I checked the documents against [Spec 03](https://linear.app/unite-group/document/project-dollar3b-spec-03-restoration-world-3dgamexr-a8cedbc96bba), [Spec 06](https://linear.app/unite-group/document/project-dollar3b-spec-06-harness-ai-architecture-and-delivery-3048b33785e5), and Founder Master Intent v1.2.

Blocking findings:

1. **Unresolved authority contradictions.** [PLAN:14](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:14>) calls the build-order jump pending, while [BRIEF:7](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:7>) records it as ruled. Engine choice, pathway order and design approval also remain unresolved, yet implementation proceeds. Reconcile each decision and explicitly block dependent work.

2. **Mandatory governance is not operationally established.** [BRIEF:5](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:5>) requires governance before execution, but [PLAN:6](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:6>) starts with repository and permission operations. The prescribed `enforcer`, `self-improvement-charter` and `standing-loop` skill paths were absent. Require verified canonical governance locations, the admitted mission envelope, and applicable gate receipts before protected operations. Spec 06 §§21, 23 prohibit silently bypassing these prerequisites.

3. **The acceptance oracle is missing.** [BRIEF:34](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:34>) depends on a founder-sourced `LEVEL_MANIFEST.md`; it is absent, and the plan does not gate implementation on obtaining it. Level names and generic green tests cannot prove completion. Require the authoritative, versioned manifest and requirement-to-assertion mapping first.

4. **“Content complete” lacks required Spec 03 coverage.** [BRIEF:31](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:31>) and [PLAN:11](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:11>) contain no acceptance coverage for several required roles, asynchronous interlocking claims, action-scoped permissions, business-size fairness, anti-farming, or equivalent accessible/non-game pathways. These are requirements in Spec 03 §§9.4–9.11 and §10. Map them to tests or explicitly document approved deferrals; otherwise the current Done gate can certify incomplete scope.

5. **A truncated acceptance run can pass.** [BRIEF:25](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:25>) rejects failed assertions, while `--quit-after N` can terminate before remaining assertions execute. Require a terminal completion record, expected action/assertion counts, required checkpoints, and rejection of incomplete runs. Godot documents this flag as a frame-count exit, not an acceptance-completion check. [Official documentation](https://docs.godotengine.org/en/4.7/tutorials/animation/creating_movies.html).

6. **Debug exclusion and service authority are unproven.** [BRIEF:24](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:24>) exposes state/equipment overrides and promises their exclusion from player builds, but no release-export verification is required. Require a local exported-client smoke test and negative tests for privileged controls. Fixture injection must target an isolated test service; normal commands must still pass server-side permissions and revision validation.

7. **Receipts are not bound to the implementation they certify.** [BRIEF:34](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:34>) and [BRIEF:50](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:50>) require receipt paths without binding them to client/service commits, schema, scenarios, assets or settings. Old green receipts could certify changed code. Require immutable version identifiers and invalidate affected evidence after changes, as required by Spec 06 §24. Include end-to-end reducer parity, replay and revision-conflict evidence.

8. **Safety and professional-evidence safeguards are insufficient.** [BRIEF:43](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:43>) grades choices through drying time, cost, satisfaction and reputation; [BRIEF:44](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:44>) substitutes words including “demonstrated” and “verified” without defining their evidence requirements. Require technical review, jurisdiction/source versions, hazard boundaries, and tests preventing simulated scores from creating professional status. Spec 03 §§9.9, 9.12 and 9.15 require these controls; wording alone does not establish them.

9. **Asset acquisition has an unresolved cost/permission boundary.** [BRIEF:47](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:47>) permits hosted generation, while [BRIEF:54](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:54>) stops on cloud GPU use. Clarify whether provider-managed free inference is permitted. Before generation, verify existing authentication, included balance and no chargeable overage. Record input/output licence and source provenance; “free” does not establish redistribution rights.

10. **Continuation can cross blocked dependencies.** [PLAN:11](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:11>) schedules levels 1–24 despite Tier D being blocked. [BRIEF:58](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:58>) allows moving onward after an authority conflict without requiring dependency checks. Require explicit prerequisite relationships and blocked/deferred states. Keep production release excluded; staging sign-off in [PLAN:16](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:16>) must not automatically authorize it.

Non-blocking findings:

- **Performance methodology needs detail.** Specify a separate live, wall-clock benchmark, warm-up, duration and identical visual settings. Movie Maker renders offline and can apply higher-quality overrides; its footage cannot prove runtime FPS. The brief already requests a separate performance script, so this is clarification rather than an explicit contradiction. [Official documentation](https://docs.godotengine.org/en/4.7/tutorials/animation/creating_movies.html).
- **Average FPS hides stalls.** Record frame-time percentiles and loading/shader stalls alongside the mandated average.
- **Pin the toolchain precisely.** Record engine patch, matching templates, addon and CLI versions; avoid depending on package-manager defaults.
- **Plan receipt storage.** Define retention and an existing authorized storage route. Godot’s AVI writer has a 4 GB limit. [Official documentation](https://docs.godotengine.org/en/4.7/tutorials/animation/creating_movies.html).
- **Separate the two counts.** Spec 03’s 21-module NRPG onboarding and the brief’s 24 build levels describe different things. Their counts alone are not a contradiction.
- **Make material auditing semantic.** Texture presence does not prove correct roughness channels, normal orientation, scale, readability or lack of tiling.

Read-only review; no implementation, builds, spending or publishing performed.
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
session id: 01a11fd7-311c-7b53-8f27-bb0f792ea59d
--------
user
Review docs/BRIEF.md, docs/PLAN.md, docs/LEVEL_MANIFEST.md and docs/GOVERNANCE.md as an adversarial senior game-engineering reviewer. Previous round 0 blocking findings were: unresolved authority contradictions; governance skills not located; no authoritative level manifest; Spec 03 coverage gaps; a truncated acceptance run can pass; debug exclusion unproven; receipts not bound to code; evidence wording undefined; asset cost boundary unclear; continuation crossing blocked dependencies. Check whether each is now fixed. List remaining blocking findings and non-blocking findings. Note any that depend on founder decisions.
codex
I’ll review the four documents against each round 0 finding, check their supporting references, and separate remaining blockers from advisory issues and founder decisions.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "Get-Location; rg --files --hidden -g AGENTS.md -g SKILL.md -g BRIEF.md -g PLAN.md -g LEVEL_MANIFEST.md -g GOVERNANCE.md -g '*03*' -g '"'!node_modules'"' -g '"'!.git'"'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 282ms:

docs\PLAN.md
docs\LEVEL_MANIFEST.md
docs\GOVERNANCE.md
docs\BRIEF.md
Path                                             
----                                             
C:\Users\Disaster Recovery 4\restoration-world-r0



exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command 'Get-Content docs/BRIEF.md; Get-Content docs/PLAN.md; Get-Content docs/LEVEL_MANIFEST.md; Get-Content docs/GOVERNANCE.md' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 278ms:
# RESTORATION WORLD â€” BRIEF v1.1 (Godot 4.7 client, staged build)

## AUTHORITY
- Authorised: every step the PLAN allows, done by the agent on this machine (winget, npm, branches, draft PRs, running, filming, reading frames). The founder does not run commands or edit files.
- Governance BEFORE any protected action: enforcer, self-improvement-charter and standing-loop must be located and their paths written to docs/GOVERNANCE.md. Until then, only PLAN Phase 0 runs. A denied gated action is terminal.
- Routing: subscription lanes only. No paid API keys. No spend.
- Source order: Founder Master Intent v1.2 (Google Drive) > Linear "Project $3B Spec 03" > Spec 06 > Linear UNI-2774 > this brief and its manifest. A conflict stops the affected unit and is written to DECISION_REGISTER.md.
- Founder rulings are NOT made by this brief. The five open decisions and the manifest are founder-owned. Any work depending on an unruled decision stays blocked.

## ROUND 0 / ROUND 1 â€” CROSS-VENDOR REVIEW GATE
- Review files: docs/BRIEF.md, docs/PLAN.md, docs/LEVEL_MANIFEST.md, docs/GOVERNANCE.md.
- Run: `codex exec` with stdin closed, reviewing as an adversarial senior game-engineering reviewer. Output to receipts/roundN-codex.md.
- Blocking findings halt the build. Up to three rounds. Still blocking after three: stop and report.
- The review does not certify the build. It gates the next phase only.

## FOUNDER RULINGS OPEN (blocking)
1. Engine ceiling: Godot 4.7 (recommended) vs Unreal with a 16 GB card.
2. Build-order jump on fictional data: recommended yes, playable slice only.
3. Identity model for proofs 1 and 10: recommended one local fictional identity. Level 23 stays blocked.
4. Technician-first order: recommended yes.
5. Module count: 21-module NRPG onboarding (Spec 03 9.5) vs 24 build levels (manifest). Recommended: treat as two different things; confirm.
6. Ratify LEVEL_MANIFEST.md and assign or defer each GAP row.

## ARCHITECTURE RULE
- ONE WORLD STATE, MANY RENDERERS. Rules live in a headless, deterministic, event-sourced service (TypeScript, Unite-Group apps/web, fictional data, test identity). Godot renders, captures input and sends commands. It never owns a rule.
- The service reproduces the scenario.ts reducer semantics (command, expectedRevision, replay). Parity is tested end to end: one command list gives identical state in the reducer and the service, including revision-conflict and replay cases.
- Mission Control's World tab reads the same state.
- JSON schema defined once in a shared package; GDScript types generated from it.

## PLAYTEST HARNESS (before any level)
- DebugConsole autoload, compiled out of player builds. Verified by a release-export scan: the exported client must contain no debug commands or symbols, or the build fails.
- Privileged controls (state, equipment, goto injection) target an isolated test service only. Normal commands still pass server-side permission and revision checks. Negative tests cover both.
- Scripted runs end with a terminal completion record stating actions run and assertions run. The runner rejects any run whose counts do not match the file, and any missing required checkpoint. A run that ends early cannot pass.
- Filming with Movie Maker is record-keeping only. Performance is a separate live wall-clock benchmark with warm-up, fixed duration, identical settings and frame-time percentiles (1% lows as well as average).
- Material audit checks textures semantically: correct roughness channel, normal orientation, scale and tiling, not just presence.

## LEVELS
- Levels, tests and coverage are defined only in docs/LEVEL_MANIFEST.md. Do not reorder. Do not invent levels.
- Tier D (23â€“24) blocked on founder rulings 3 and 5.
- A level is DONE only when every manifest rule for it passes, with receipts bound to commit SHA. Receipts are invalidated by any change to client code, service code, schema, scenario data, assets or settings.
- Continuation: after a DONE, select the next level whose prerequisites are DONE and not blocked. Never cross a blocked dependency. Mark blocked levels as BLOCKED with the reason.

## QUALITY BAR
- The reviewer grades the frames for each level against: physical sun and sky with soft shadows and haze; PBR surfaces with real roughness and normal maps; one shared environment (volumetric fog, reflections, glow, AO, AgX); recognisable restoration equipment and Unite-Group branding; staffed activity and sound; owner wide camera and technician first-person camera; one HUD theme from the Experience Platform tokens.
- Language: Australian and New Zealand addresses, AUD, local time. Never "certified" or "ready for certification" against a person. Use learned / remembered / simulated / demonstrated / verified only with the evidence rule in manifest and Spec 03 9.12.
- Simulation values are labelled simulation. Reputation, Business Credits, Capability and Industry Contribution are four separate values.
- Simulated scores never create professional status. Technical review of hazard content is required before any content level is DONE; the reviewer records who checked which source and version.

## ASSETS
- Textures and skies: Poly Haven (CC0), licence recorded per file.
- Buildings and rooms: modular kit modelled in Blender.
- Equipment and props: Higgsfield generate_3d only within the confirmed plan balance with no overage (money rule); otherwise stop. TRELLIS.2-4B or Hunyuan3D 2.1 on a Hugging Face Space second. Each asset's provider terms and output licence recorded. Free is not a licence.
- Clean and reduce in Blender headless; gltf-transform optimisation. Budget: under 150,000 triangles on screen, under 2 GB textures resident.

## RECEIPTS AND REPORTING
- receipts/<level>/ holds the run recording, checkpoint PNGs, completion record, test results, material and performance reports, and the cross-vendor review. Each receipt names the commit SHA it certifies.
- One draft PR per tier with receipts linked. Never marked ready. Never auto-merged.
- After each level: update docs/RECEIPTS.md and docs/HANDOFF.md; post on Linear UNI-2774 if the Linear tool is connected.

## STOP CONDITIONS
1. Money: any purchase, cloud GPU, credits beyond plan balance, paid asset or plugin.
2. Credentials: any sign-in the agent does not already hold.
3. Identity: level 23 waits for ruling 3.
4. Production: nothing published, promoted, merged or sent to players. Staging sign-off does not authorise the Paying Clients release; that is a separate founder action.
5. Founder intent: a conflict or a rule Spec 03 does not state goes to DECISION_REGISTER.md. The affected unit stops; independent units continue.
6. A blocking review finding not cleared in three rounds: stop that level, file it, continue only on levels that do not depend on it.
7. Governance not located (see GOVERNANCE.md): no protected action.
# PLAN v1.1 â€” Round 1 execution plan (for review)

Scope: Restoration World as a Godot 4.7 desktop client, fictional data and test identity only, built to LEVEL_MANIFEST.md (draft, pending founder ratification).

Status gates (in order; a later phase may not start until the earlier one is closed):

Phase 0 â€” Local preparation (allowed now; local and reversible)
- Create docs/ files (this plan, brief, manifest, governance status).
- Record governance status in docs/GOVERNANCE.md. Locate enforcer, self-improvement-charter, standing-loop; or founder confirms replacements.
- Install nothing. No spending. No network writes.

Phase 1 â€” Authority closure (blocks everything after it)
- Founder ratifies LEVEL_MANIFEST.md (decision 6) and assigns or defers every GAP row.
- Founder rules the five open decisions: engine ceiling (Godot vs Unreal), build-order jump, identity model, technician-first order, module count (21 vs 24).
- Any decision not ruled stays blocked. Dependent levels stay blocked.

Phase 2 â€” Repository and toolchain (after Phase 1 and governance closed)
- Repo CleanExpo/Restoration-World exists (created 9 October, private). Protect main: PR required, review workflow required, no force push, no auto-merge.
- Clone to D:\RestorationWorld. Install Godot 4.7, Blender, FFmpeg via winget (exact IDs by search). Install @gltf-transform/cli via npm. Add gdUnit4.
- Pin versions in receipts/toolchain.md: engine patch, template SHA, addon version, CLI versions. No "latest" defaults.
- Hardware check in receipts/hardware.md. Forward+ first; Direct3D 12 fallback if Vulkan fails.

Phase 3 â€” Design and contracts
- Five design documents under docs/, each citing the Spec 03 section it implements.
- Reconcile with scenario.ts (codex/uni-2774-world-playtest) command, revision and replay model. Parity test: the same command list yields the same state in the reducer and in the new service.
- Shared JSON schema; generated GDScript types.

Phase 4 â€” Harness before any level
- DebugConsole compiled out of player builds. Release-export verification: export a client, scan for debug symbols and commands, fail if found. Negative tests for privileged controls.
- Fixture injection targets an isolated test service only. Normal commands still pass server-side permission and revision checks.
- Run files must end with a terminal completion record listing actions run and assertions run. The runner rejects a run where the count does not match the file. Required checkpoints must exist.
- Filming uses Movie Maker for the record only. Performance uses a separate live benchmark: warm-up, fixed duration, identical settings, frame-time percentiles.

Phase 5 â€” Levels
- Levels in LEVEL_MANIFEST.md order. Level 23 and 24 stay blocked until founder identity ruling.
- A level is DONE only per the manifest rules. Receipts are bound to commit SHA and invalidated when the client code, service code, schema, scenario data, assets or settings change.
- Draft PR per tier. Never marked ready. Never auto-merged.

Phase 6 â€” Assets
- Textures and skies: Poly Haven (CC0), recorded with licence per file.
- Image-to-3D: Higgsfield generate_3d only if the plan balance covers it and the call is confirmed free of overage. Otherwise stop (money rule). Hugging Face Spaces second; record each provider's terms and output licence per asset. "Free" is not a redistribution licence.
- Clean and reduce meshes in Blender headless; glTF optimisation via gltf-transform.

Stop conditions
- Money, credentials, identity, production release, founder-intent conflicts, blocking review finding not cleared in three rounds.
- Staging sign-off does NOT authorise release to Paying Clients. That is a separate founder action.

Known gaps this plan does not resolve (and must not be silently closed):
- Founder decisions 1â€“6 (see brief).
- Manifest GAP rows (9.1B, 9.1C partial, 9.4 roles, 9.5 pathways, 9.8, 9.9 boundary, 9.11, 9.15 publish governance).
- Governance skill locations.
- CI status of CleanExpo/Unite-Group main unverified (2 October red; 5 October commit may have cleared it).
# LEVEL MANIFEST â€” Restoration World (DRAFT v0.1, pending founder ratification)

Status: DRAFT. Built from the Game build plan in the Restoration World brief and checked against Spec 03 sections 9.1â€“9.15, 9A and 10â€“11. Not yet ratified by the founder. Until ratified, every level is "draft" and no level may be marked DONE. Ratifying this file is founder decision 6.

Rules for every level:
- DONE requires all of: acceptance run passes on film with a completion record; material, performance and rules tests pass; cross-vendor review of code and frames returns no blocking finding; receipts bound to commit SHA (see BRIEF Step 7).
- A level's acceptance run fails if it ends before its final assertion (expected action count and assertion count must match).
- Every Spec 03 requirement a level claims must appear in its "Covers" line with a test ID. Requirements no level covers are listed in the coverage table at the end and are blocked, not silently dropped.
- Fictional data and test identity only, until founder ruling on identity (level 23).

## Test IDs
- ACC-n: scripted acceptance assertion for level n.
- RUL-n: rules test in the world service (headless, deterministic).
- MAT: material audit (base colour, normal, roughness maps on every mesh).
- PRF: performance (live wall-clock benchmark, warm-up, frame-time percentiles, not Movie Maker footage).
- FIL: film checkpoints (PNG frames read by the reviewer).

---

## TIER A â€” Vertical slice (levels 1â€“8)

### Level 1 â€” Home base starter
- Pathway: business owner (Business Owner Path step: business / warehouse created). Covers: 9.3A, 9.6A (business owner first session), 9.2 one world state.
- Acceptance: ACC-1 owner spawns in a home base with office, dispatch, equipment bay, vehicle area, drying storage. ACC-1b the owner camera shows high wide shot tilting to the building. ACC-1c the HUD shows the six-item top nav and four-stat header.
- Rules: RUL-1 home base state is created from the service, not hard-coded in the client.
- Film: FIL-1 three checkpoints (wide, office, equipment bay).

### Level 2 â€” Claim site: residential water loss
- Pathway: technician (New Technician Path: supervised claims, water fundamentals). Covers: 9.1C water, 9.2 claim site, 9.14 instanced claim site.
- Acceptance: ACC-2 technician enters the instanced claim site from home base; ACC-2b a wet room is shown with moisture zones; ACC-2c the first decision card has four options with stated drying-time, cost, client-satisfaction and reputation effects; ACC-2d choosing an option changes world state and the consequence is visible.
- Rules: RUL-2 decision effects are computed by the service; the client shows them, does not compute them.

### Level 3 â€” Equipment placement
- Covers: 9.1C drying, 9.9 consequence (wrong equipment â†’ slower drying / higher cost), 9A equipment recognition.
- Acceptance: ACC-3 the player places a dehumidifier and an air mover; ACC-3b a wrong placement produces a slower drying curve and a cost consequence; ACC-3c the correct placement is shown as a consequence, not a right/wrong screen.
- Rules: RUL-3 drying progress is a function of placement and state, deterministic under replay.

### Level 4 â€” Documentation and evidence
- Covers: 9.1C documentation, 9.12 simulation vs professional evidence, 10.4 claim quality (documentation weight).
- Acceptance: ACC-4 the player records moisture readings and photos into the claim file; ACC-4b missing documentation lowers claim quality and creates admin rework; ACC-4c the UI labels the score "simulation" and shows no professional status.
- Rules: RUL-4 claim quality is explainable (each deduction traced to a rule).

### Level 5 â€” CARSI Campus, one room
- Covers: 9.3B CARSI Campus, 9.6A learning from the scenario that exposed the gap, 10.3 learning weighting.
- Acceptance: ACC-5 a microlearning prompt is reachable from the claim without leaving context; ACC-5b completing it records LEARNED, not DEMONSTRATED; ACC-5c attendance alone earns less than demonstrated learning (RUL-5).
- Rules: RUL-5 evidence ladder transitions are enforced: LEARNED â†’ REMEMBERED â†’ SIMULATED â†’ DEMONSTRATED â†’ VERIFIED; no skipping.

### Level 6 â€” Regional map, Queensland
- Covers: 9.3I regional map, 9.3 navigation grammar (WORLD â†’ REGION).
- Acceptance: ACC-6 the map zooms from Australia to Queensland; ACC-6b a claim cluster shows as a live operational marker; ACC-6c no decorative-only geography (every region shows operational data or is labelled as reference).
- Rules: RUL-6 map markers come from service state.

### Level 7 â€” Mission Control twin
- Covers: 9.13 business digital twin (distinguishes verified, self-declared, simulated, inferred), 9.2 "ONE WORLD STATE â†’ MANY RENDERERS".
- Acceptance: ACC-7 the owner view shows staff, equipment and capability with a provenance label on every value; ACC-7b the simulated values are visibly marked "simulation"; ACC-7c the twin reads the same state as the Mission Control World tab (parity test).
- Rules: RUL-7 provenance is required on every twin value; a value without provenance fails.

### Level 8 â€” First session technician
- Covers: 9.6A first-session (new technician), 9.8 low friction, 9.4 role classes.
- Acceptance: ACC-8 within one session: identity confirmed, role identified, one realistic scenario, one meaningful decision, a visible consequence, a targeted learning prompt, visible progression, and a stated next step. The run must complete all eight steps; a missing step fails.
- Rules: RUL-8 progressive profiling: no registration wall before the world is visible.

---

## TIER B â€” Content complete (levels 9â€“20)

### Level 9 â€” Home base established
- Covers: 9.3A evolution from capability and claims; 9.3A "do not make visual upgrades merely cosmetic".
- Acceptance: ACC-9 a capability milestone unlocks a real facility (e.g. decontamination area); ACC-9b a purely cosmetic change is refused by the rules (RUL-9).

### Level 10 â€” Home base specialist
- Covers: 9.4 role classes (specialist disciplines), 9.5 Technician â†’ Specialist path.
- Acceptance: ACC-10 a specialist division (for example water or mould) unlocks only after the matching evidence rung is reached.

### Level 11 â€” Home base network
- Covers: 9.3C NRPG network layer, 9.14 hub-and-instance.
- Acceptance: ACC-11 the home base shows a link to the network district; ACC-11b the network view shows capacity from service state.

### Level 12 â€” NRPG Headquarters / professional district
- Covers: 9.3C, 9.12 professional evidence, 9.5 "does not convert a plumber into a member".
- Acceptance: ACC-12 membership readiness is shown; ACC-12b a non-restoration trade account is shown the referral path only and cannot reach member status (RUL-12).

### Level 13 â€” Disaster Recovery centre
- Covers: 9.3D consumer and demand layer, 9.5 Referral path.
- Acceptance: ACC-13 incoming incidents appear with routing; ACC-13b a referral keeps customer consent recorded (RUL-13).

### Level 14 â€” Synthex Media / knowledge district
- Covers: 9.3E, 11 community and moderation.
- Acceptance: ACC-14 content items show an approval state; ACC-14b an unapproved item cannot publish (RUL-14).

### Level 15 â€” Equipment and supplier bay
- Covers: 9.3F commercial presence; 10.1 "commercial presence must never purchase competence or earned reputation".
- Acceptance: ACC-15 a supplier demo is available; ACC-15b a paid supplier item grants no Reputation or capability (RUL-15: an assertion that purchase does not change earned values).

### Level 16 â€” Events and Demo Day hall
- Covers: 11 events, 10.3 Demo Day weighting (attendance < completed learning < practical demonstration < later application).
- Acceptance: ACC-16 attendance grants the lightest value; ACC-16b practical demonstration grants more (RUL-16).

### Level 17 â€” Claim sites loss set
- Covers: 9.10 scenario difficulty and replay, 9.15 scenario authoring (data-driven).
- Acceptance: ACC-17 12 loss scenarios Ã— 3 tiers load from data files, not code; ACC-17b each scenario validates against the authoring schema; ACC-17c a mastered scenario does not yield repeat major points (RUL-17, farming test).
- Rules: RUL-17 scenario data validation; no scenario is hard-coded in the client.

### Level 18 â€” Owner pathway
- Covers: 9.5 Business Owner Path, 9.6A owner first session, 9.7 business fairness.
- Acceptance: ACC-18 the owner completes the path from business profile to business growth; ACC-18b a two-person business with high quality outscores a larger business with poor quality on the same claim (RUL-18, fairness test); ACC-18c raw headcount earns no points.

### Level 19 â€” Admin and estimator pathways
- Covers: 9.4 "admin and estimating are first-class game paths", 9.5 Administration and Estimator Paths.
- Acceptance: ACC-19 an admin completes claim intake and document control; ACC-19b an estimator completes scope and estimate; neither path requires the technician game.

### Level 20 â€” Interlocking claim
- Covers: 9.6 interlocking claim play, asynchronous participation, consequences crossing roles.
- Acceptance: ACC-20 one claim passes through intake, triage, inspection, field execution, document control and QA by different roles; ACC-20b an error by the technician creates a documentation consequence for the admin (RUL-20); ACC-20c the claim progresses with no two roles online at once (asynchronous test).

---

## TIER C â€” Polish (levels 21â€“22)

### Level 21 â€” Art direction pass
- Covers: 9.2 visual language (stylised-realistic industrial), quality bar from the brief Step 5.
- Acceptance: ACC-21 all eight quality-bar points pass on the reviewer's frames; ACC-21b no placeholder cubes in a filmed run.
- Gate: MAT must pass on every mesh; the reviewer grades the frames.

### Level 22 â€” Performance and presets
- Covers: 9.2 "efficient enough for ordinary desktop/mobile hardware".
- Acceptance: PRF-22 live wall-clock benchmark at 1080p medium on this desktop: average at or above 60 fps AND 1% low frame time reported; warm-up and duration recorded; Movie Maker footage is not used as the performance proof.

---

## TIER D â€” Integration, blocked on founder rulings (levels 23â€“24)

### Level 23 â€” Identity and resume
- Blocked: identity model ruling (decision 3). Do not start.
- Covers: 9.4 role stacking, 9.8 one identity, cross-device resume.

### Level 24 â€” Learning and community records
- Blocked: depends on level 23 and the professional-evidence rules.
- Covers: 9.12 professional evidence, 11 community, moderation and defamation controls.

---

## Coverage table (Spec 03 requirements, where covered)

| Spec 03 section | Covered by | Status |
|---|---|---|
| 9.1 A consequence model | L2, L3 | covered |
| 9.1 B business development (staff, roster, training, succession) | L7 partial; full roster and succession not yet assigned | GAP: needs a level or a documented deferral |
| 9.1 C real restoration simulation | L2, L3, L4 | covered for water and drying; mould, fire, bio, asbestos, electrical, WHS not yet assigned | GAP |
| 9.2 canonical 3D world | all | covered by brief architecture |
| 9.3 navigation and districts | L1, L5, L6, L11, L12, L13, L14, L15, L16 | covered |
| 9.4 role classes (incl. temporary, placement, external provider, trainer, creator) | L8, L10, L18, L19 | GAP: temporary worker, work placement, external provider, trainer/mentor, creator not assigned |
| 9.4 role stacking | L23 | blocked on identity |
| 9.5 player pathways | L8, L18, L19, L12 | GAP: temporary, placement, external provider, returning professional, referral partner (partly via L12/L13) not assigned |
| 9.6 interlocking claims | L20 | covered |
| 9.6A first session | L1, L8, L18 | covered |
| 9.7 business fairness | L18 | covered |
| 9.8 low friction, no dark patterns | no explicit test | GAP: add RUL test for no streak penalty, no timers, no purchase-to-progress |
| 9.9 consequence and trade-offs | L2, L3, L20 | covered; unsafe-shortcut boundary not tested (GAP) |
| 9.10 difficulty and replay | L17 | covered |
| 9.11 accessibility and non-game mode | none | GAP: no equivalent dashboard/text pathway assigned |
| 9.12 simulation vs professional evidence | L4, L5, L12 | covered |
| 9.13 business digital twin | L7 | covered |
| 9.14 hub-and-instance | L1, L2, L11 | covered |
| 9.15 scenario authoring | L17 | covered; review and publish governance not tested (GAP) |
| 9A spatial / XR | none | DEFERRED: explicitly out of this build; no XR claims |
| 10.1â€“10.4 economy and scoring | L4, L15, L16, L18 | covered |
| 11 events, Demo Days, community | L14, L16, L24 | partly covered; community moderation blocked to L24 |

GAP rows are blocked. They must be assigned a level or formally deferred by the founder before the manifest can be ratified. No GAP may be closed by a generic "tests pass" claim.

## Founder ratification required
- Ratify or amend this manifest (decision 6 in the brief).
- Assign or defer each GAP row.
- Confirm the 24-level count versus the 21-module NRPG onboarding (decision 5).
# GOVERNANCE STATUS â€” checked from the desktop

Checked: 9 October, by the Codex review run and a direct check.

- Found: autonomy-ladder and proof-discipline under the Windows user's .claude\skills folder.
- Not found at the expected path: enforcer, self-improvement-charter, standing-loop.
- A broader search of the home folder timed out and was not repeated.
- Related files exist under other names (for example enforcement-loop). These are NOT assumed equal to the required skills.

Rule for this build:
- No protected action (repo creation beyond the one approved, push, PR, deploy, purchase, credential use) runs until all five named skills are located and their paths are written here.
- Until then the build may do only the local, reversible steps in PLAN.md Phase 0.

Founder action needed: confirm the canonical location of enforcer, self-improvement-charter and standing-loop, or confirm that enforcement-loop replaces them.

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "rg --files --hidden -g '"'!node_modules'"' -g '"'!.git'"'; Get-ChildItem Env:USE_OMX_EXPLORE_CMD,Env:USERPROFILE -ErrorAction SilentlyContinue" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 233ms:
receipts\round1-codex.md
receipts\round0-codex.md
docs\PLAN.md
docs\LEVEL_MANIFEST.md
docs\GOVERNANCE.md
docs\BRIEF.md

Name                           Value                                                                                   
----                           -----                                                                                   
USE_OMX_EXPLORE_CMD            1                                                                                       
USERPROFILE                    C:\Users\Disaster Recovery 4                                                            



exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command '$docs = @('"'docs/BRIEF.md','docs/PLAN.md','docs/LEVEL_MANIFEST.md','docs/GOVERNANCE.md'); foreach ("'$doc in $docs) { Write-Output "FILE: $doc"; $line = 0; Get-Content -Encoding UTF8 -LiteralPath $doc | ForEach-Object { $line++; '"'{0,4}: {1}' -f "'$line, $_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 298ms:
FILE: docs/BRIEF.md
   1: # RESTORATION WORLD — BRIEF v1.1 (Godot 4.7 client, staged build)
   2: 
   3: ## AUTHORITY
   4: - Authorised: every step the PLAN allows, done by the agent on this machine (winget, npm, branches, draft PRs, running, filming, reading frames). The founder does not run commands or edit files.
   5: - Governance BEFORE any protected action: enforcer, self-improvement-charter and standing-loop must be located and their paths written to docs/GOVERNANCE.md. Until then, only PLAN Phase 0 runs. A denied gated action is terminal.
   6: - Routing: subscription lanes only. No paid API keys. No spend.
   7: - Source order: Founder Master Intent v1.2 (Google Drive) > Linear "Project $3B Spec 03" > Spec 06 > Linear UNI-2774 > this brief and its manifest. A conflict stops the affected unit and is written to DECISION_REGISTER.md.
   8: - Founder rulings are NOT made by this brief. The five open decisions and the manifest are founder-owned. Any work depending on an unruled decision stays blocked.
   9: 
  10: ## ROUND 0 / ROUND 1 — CROSS-VENDOR REVIEW GATE
  11: - Review files: docs/BRIEF.md, docs/PLAN.md, docs/LEVEL_MANIFEST.md, docs/GOVERNANCE.md.
  12: - Run: `codex exec` with stdin closed, reviewing as an adversarial senior game-engineering reviewer. Output to receipts/roundN-codex.md.
  13: - Blocking findings halt the build. Up to three rounds. Still blocking after three: stop and report.
  14: - The review does not certify the build. It gates the next phase only.
  15: 
  16: ## FOUNDER RULINGS OPEN (blocking)
  17: 1. Engine ceiling: Godot 4.7 (recommended) vs Unreal with a 16 GB card.
  18: 2. Build-order jump on fictional data: recommended yes, playable slice only.
  19: 3. Identity model for proofs 1 and 10: recommended one local fictional identity. Level 23 stays blocked.
  20: 4. Technician-first order: recommended yes.
  21: 5. Module count: 21-module NRPG onboarding (Spec 03 9.5) vs 24 build levels (manifest). Recommended: treat as two different things; confirm.
  22: 6. Ratify LEVEL_MANIFEST.md and assign or defer each GAP row.
  23: 
  24: ## ARCHITECTURE RULE
  25: - ONE WORLD STATE, MANY RENDERERS. Rules live in a headless, deterministic, event-sourced service (TypeScript, Unite-Group apps/web, fictional data, test identity). Godot renders, captures input and sends commands. It never owns a rule.
  26: - The service reproduces the scenario.ts reducer semantics (command, expectedRevision, replay). Parity is tested end to end: one command list gives identical state in the reducer and the service, including revision-conflict and replay cases.
  27: - Mission Control's World tab reads the same state.
  28: - JSON schema defined once in a shared package; GDScript types generated from it.
  29: 
  30: ## PLAYTEST HARNESS (before any level)
  31: - DebugConsole autoload, compiled out of player builds. Verified by a release-export scan: the exported client must contain no debug commands or symbols, or the build fails.
  32: - Privileged controls (state, equipment, goto injection) target an isolated test service only. Normal commands still pass server-side permission and revision checks. Negative tests cover both.
  33: - Scripted runs end with a terminal completion record stating actions run and assertions run. The runner rejects any run whose counts do not match the file, and any missing required checkpoint. A run that ends early cannot pass.
  34: - Filming with Movie Maker is record-keeping only. Performance is a separate live wall-clock benchmark with warm-up, fixed duration, identical settings and frame-time percentiles (1% lows as well as average).
  35: - Material audit checks textures semantically: correct roughness channel, normal orientation, scale and tiling, not just presence.
  36: 
  37: ## LEVELS
  38: - Levels, tests and coverage are defined only in docs/LEVEL_MANIFEST.md. Do not reorder. Do not invent levels.
  39: - Tier D (23–24) blocked on founder rulings 3 and 5.
  40: - A level is DONE only when every manifest rule for it passes, with receipts bound to commit SHA. Receipts are invalidated by any change to client code, service code, schema, scenario data, assets or settings.
  41: - Continuation: after a DONE, select the next level whose prerequisites are DONE and not blocked. Never cross a blocked dependency. Mark blocked levels as BLOCKED with the reason.
  42: 
  43: ## QUALITY BAR
  44: - The reviewer grades the frames for each level against: physical sun and sky with soft shadows and haze; PBR surfaces with real roughness and normal maps; one shared environment (volumetric fog, reflections, glow, AO, AgX); recognisable restoration equipment and Unite-Group branding; staffed activity and sound; owner wide camera and technician first-person camera; one HUD theme from the Experience Platform tokens.
  45: - Language: Australian and New Zealand addresses, AUD, local time. Never "certified" or "ready for certification" against a person. Use learned / remembered / simulated / demonstrated / verified only with the evidence rule in manifest and Spec 03 9.12.
  46: - Simulation values are labelled simulation. Reputation, Business Credits, Capability and Industry Contribution are four separate values.
  47: - Simulated scores never create professional status. Technical review of hazard content is required before any content level is DONE; the reviewer records who checked which source and version.
  48: 
  49: ## ASSETS
  50: - Textures and skies: Poly Haven (CC0), licence recorded per file.
  51: - Buildings and rooms: modular kit modelled in Blender.
  52: - Equipment and props: Higgsfield generate_3d only within the confirmed plan balance with no overage (money rule); otherwise stop. TRELLIS.2-4B or Hunyuan3D 2.1 on a Hugging Face Space second. Each asset's provider terms and output licence recorded. Free is not a licence.
  53: - Clean and reduce in Blender headless; gltf-transform optimisation. Budget: under 150,000 triangles on screen, under 2 GB textures resident.
  54: 
  55: ## RECEIPTS AND REPORTING
  56: - receipts/<level>/ holds the run recording, checkpoint PNGs, completion record, test results, material and performance reports, and the cross-vendor review. Each receipt names the commit SHA it certifies.
  57: - One draft PR per tier with receipts linked. Never marked ready. Never auto-merged.
  58: - After each level: update docs/RECEIPTS.md and docs/HANDOFF.md; post on Linear UNI-2774 if the Linear tool is connected.
  59: 
  60: ## STOP CONDITIONS
  61: 1. Money: any purchase, cloud GPU, credits beyond plan balance, paid asset or plugin.
  62: 2. Credentials: any sign-in the agent does not already hold.
  63: 3. Identity: level 23 waits for ruling 3.
  64: 4. Production: nothing published, promoted, merged or sent to players. Staging sign-off does not authorise the Paying Clients release; that is a separate founder action.
  65: 5. Founder intent: a conflict or a rule Spec 03 does not state goes to DECISION_REGISTER.md. The affected unit stops; independent units continue.
  66: 6. A blocking review finding not cleared in three rounds: stop that level, file it, continue only on levels that do not depend on it.
  67: 7. Governance not located (see GOVERNANCE.md): no protected action.
FILE: docs/PLAN.md
   1: # PLAN v1.1 — Round 1 execution plan (for review)
   2: 
   3: Scope: Restoration World as a Godot 4.7 desktop client, fictional data and test identity only, built to LEVEL_MANIFEST.md (draft, pending founder ratification).
   4: 
   5: Status gates (in order; a later phase may not start until the earlier one is closed):
   6: 
   7: Phase 0 — Local preparation (allowed now; local and reversible)
   8: - Create docs/ files (this plan, brief, manifest, governance status).
   9: - Record governance status in docs/GOVERNANCE.md. Locate enforcer, self-improvement-charter, standing-loop; or founder confirms replacements.
  10: - Install nothing. No spending. No network writes.
  11: 
  12: Phase 1 — Authority closure (blocks everything after it)
  13: - Founder ratifies LEVEL_MANIFEST.md (decision 6) and assigns or defers every GAP row.
  14: - Founder rules the five open decisions: engine ceiling (Godot vs Unreal), build-order jump, identity model, technician-first order, module count (21 vs 24).
  15: - Any decision not ruled stays blocked. Dependent levels stay blocked.
  16: 
  17: Phase 2 — Repository and toolchain (after Phase 1 and governance closed)
  18: - Repo CleanExpo/Restoration-World exists (created 9 October, private). Protect main: PR required, review workflow required, no force push, no auto-merge.
  19: - Clone to D:\RestorationWorld. Install Godot 4.7, Blender, FFmpeg via winget (exact IDs by search). Install @gltf-transform/cli via npm. Add gdUnit4.
  20: - Pin versions in receipts/toolchain.md: engine patch, template SHA, addon version, CLI versions. No "latest" defaults.
  21: - Hardware check in receipts/hardware.md. Forward+ first; Direct3D 12 fallback if Vulkan fails.
  22: 
  23: Phase 3 — Design and contracts
  24: - Five design documents under docs/, each citing the Spec 03 section it implements.
  25: - Reconcile with scenario.ts (codex/uni-2774-world-playtest) command, revision and replay model. Parity test: the same command list yields the same state in the reducer and in the new service.
  26: - Shared JSON schema; generated GDScript types.
  27: 
  28: Phase 4 — Harness before any level
  29: - DebugConsole compiled out of player builds. Release-export verification: export a client, scan for debug symbols and commands, fail if found. Negative tests for privileged controls.
  30: - Fixture injection targets an isolated test service only. Normal commands still pass server-side permission and revision checks.
  31: - Run files must end with a terminal completion record listing actions run and assertions run. The runner rejects a run where the count does not match the file. Required checkpoints must exist.
  32: - Filming uses Movie Maker for the record only. Performance uses a separate live benchmark: warm-up, fixed duration, identical settings, frame-time percentiles.
  33: 
  34: Phase 5 — Levels
  35: - Levels in LEVEL_MANIFEST.md order. Level 23 and 24 stay blocked until founder identity ruling.
  36: - A level is DONE only per the manifest rules. Receipts are bound to commit SHA and invalidated when the client code, service code, schema, scenario data, assets or settings change.
  37: - Draft PR per tier. Never marked ready. Never auto-merged.
  38: 
  39: Phase 6 — Assets
  40: - Textures and skies: Poly Haven (CC0), recorded with licence per file.
  41: - Image-to-3D: Higgsfield generate_3d only if the plan balance covers it and the call is confirmed free of overage. Otherwise stop (money rule). Hugging Face Spaces second; record each provider's terms and output licence per asset. "Free" is not a redistribution licence.
  42: - Clean and reduce meshes in Blender headless; glTF optimisation via gltf-transform.
  43: 
  44: Stop conditions
  45: - Money, credentials, identity, production release, founder-intent conflicts, blocking review finding not cleared in three rounds.
  46: - Staging sign-off does NOT authorise release to Paying Clients. That is a separate founder action.
  47: 
  48: Known gaps this plan does not resolve (and must not be silently closed):
  49: - Founder decisions 1–6 (see brief).
  50: - Manifest GAP rows (9.1B, 9.1C partial, 9.4 roles, 9.5 pathways, 9.8, 9.9 boundary, 9.11, 9.15 publish governance).
  51: - Governance skill locations.
  52: - CI status of CleanExpo/Unite-Group main unverified (2 October red; 5 October commit may have cleared it).
FILE: docs/LEVEL_MANIFEST.md
   1: # LEVEL MANIFEST — Restoration World (DRAFT v0.1, pending founder ratification)
   2: 
   3: Status: DRAFT. Built from the Game build plan in the Restoration World brief and checked against Spec 03 sections 9.1–9.15, 9A and 10–11. Not yet ratified by the founder. Until ratified, every level is "draft" and no level may be marked DONE. Ratifying this file is founder decision 6.
   4: 
   5: Rules for every level:
   6: - DONE requires all of: acceptance run passes on film with a completion record; material, performance and rules tests pass; cross-vendor review of code and frames returns no blocking finding; receipts bound to commit SHA (see BRIEF Step 7).
   7: - A level's acceptance run fails if it ends before its final assertion (expected action count and assertion count must match).
   8: - Every Spec 03 requirement a level claims must appear in its "Covers" line with a test ID. Requirements no level covers are listed in the coverage table at the end and are blocked, not silently dropped.
   9: - Fictional data and test identity only, until founder ruling on identity (level 23).
  10: 
  11: ## Test IDs
  12: - ACC-n: scripted acceptance assertion for level n.
  13: - RUL-n: rules test in the world service (headless, deterministic).
  14: - MAT: material audit (base colour, normal, roughness maps on every mesh).
  15: - PRF: performance (live wall-clock benchmark, warm-up, frame-time percentiles, not Movie Maker footage).
  16: - FIL: film checkpoints (PNG frames read by the reviewer).
  17: 
  18: ---
  19: 
  20: ## TIER A — Vertical slice (levels 1–8)
  21: 
  22: ### Level 1 — Home base starter
  23: - Pathway: business owner (Business Owner Path step: business / warehouse created). Covers: 9.3A, 9.6A (business owner first session), 9.2 one world state.
  24: - Acceptance: ACC-1 owner spawns in a home base with office, dispatch, equipment bay, vehicle area, drying storage. ACC-1b the owner camera shows high wide shot tilting to the building. ACC-1c the HUD shows the six-item top nav and four-stat header.
  25: - Rules: RUL-1 home base state is created from the service, not hard-coded in the client.
  26: - Film: FIL-1 three checkpoints (wide, office, equipment bay).
  27: 
  28: ### Level 2 — Claim site: residential water loss
  29: - Pathway: technician (New Technician Path: supervised claims, water fundamentals). Covers: 9.1C water, 9.2 claim site, 9.14 instanced claim site.
  30: - Acceptance: ACC-2 technician enters the instanced claim site from home base; ACC-2b a wet room is shown with moisture zones; ACC-2c the first decision card has four options with stated drying-time, cost, client-satisfaction and reputation effects; ACC-2d choosing an option changes world state and the consequence is visible.
  31: - Rules: RUL-2 decision effects are computed by the service; the client shows them, does not compute them.
  32: 
  33: ### Level 3 — Equipment placement
  34: - Covers: 9.1C drying, 9.9 consequence (wrong equipment → slower drying / higher cost), 9A equipment recognition.
  35: - Acceptance: ACC-3 the player places a dehumidifier and an air mover; ACC-3b a wrong placement produces a slower drying curve and a cost consequence; ACC-3c the correct placement is shown as a consequence, not a right/wrong screen.
  36: - Rules: RUL-3 drying progress is a function of placement and state, deterministic under replay.
  37: 
  38: ### Level 4 — Documentation and evidence
  39: - Covers: 9.1C documentation, 9.12 simulation vs professional evidence, 10.4 claim quality (documentation weight).
  40: - Acceptance: ACC-4 the player records moisture readings and photos into the claim file; ACC-4b missing documentation lowers claim quality and creates admin rework; ACC-4c the UI labels the score "simulation" and shows no professional status.
  41: - Rules: RUL-4 claim quality is explainable (each deduction traced to a rule).
  42: 
  43: ### Level 5 — CARSI Campus, one room
  44: - Covers: 9.3B CARSI Campus, 9.6A learning from the scenario that exposed the gap, 10.3 learning weighting.
  45: - Acceptance: ACC-5 a microlearning prompt is reachable from the claim without leaving context; ACC-5b completing it records LEARNED, not DEMONSTRATED; ACC-5c attendance alone earns less than demonstrated learning (RUL-5).
  46: - Rules: RUL-5 evidence ladder transitions are enforced: LEARNED → REMEMBERED → SIMULATED → DEMONSTRATED → VERIFIED; no skipping.
  47: 
  48: ### Level 6 — Regional map, Queensland
  49: - Covers: 9.3I regional map, 9.3 navigation grammar (WORLD → REGION).
  50: - Acceptance: ACC-6 the map zooms from Australia to Queensland; ACC-6b a claim cluster shows as a live operational marker; ACC-6c no decorative-only geography (every region shows operational data or is labelled as reference).
  51: - Rules: RUL-6 map markers come from service state.
  52: 
  53: ### Level 7 — Mission Control twin
  54: - Covers: 9.13 business digital twin (distinguishes verified, self-declared, simulated, inferred), 9.2 "ONE WORLD STATE → MANY RENDERERS".
  55: - Acceptance: ACC-7 the owner view shows staff, equipment and capability with a provenance label on every value; ACC-7b the simulated values are visibly marked "simulation"; ACC-7c the twin reads the same state as the Mission Control World tab (parity test).
  56: - Rules: RUL-7 provenance is required on every twin value; a value without provenance fails.
  57: 
  58: ### Level 8 — First session technician
  59: - Covers: 9.6A first-session (new technician), 9.8 low friction, 9.4 role classes.
  60: - Acceptance: ACC-8 within one session: identity confirmed, role identified, one realistic scenario, one meaningful decision, a visible consequence, a targeted learning prompt, visible progression, and a stated next step. The run must complete all eight steps; a missing step fails.
  61: - Rules: RUL-8 progressive profiling: no registration wall before the world is visible.
  62: 
  63: ---
  64: 
  65: ## TIER B — Content complete (levels 9–20)
  66: 
  67: ### Level 9 — Home base established
  68: - Covers: 9.3A evolution from capability and claims; 9.3A "do not make visual upgrades merely cosmetic".
  69: - Acceptance: ACC-9 a capability milestone unlocks a real facility (e.g. decontamination area); ACC-9b a purely cosmetic change is refused by the rules (RUL-9).
  70: 
  71: ### Level 10 — Home base specialist
  72: - Covers: 9.4 role classes (specialist disciplines), 9.5 Technician → Specialist path.
  73: - Acceptance: ACC-10 a specialist division (for example water or mould) unlocks only after the matching evidence rung is reached.
  74: 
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
 116: ---
 117: 
 118: ## TIER C — Polish (levels 21–22)
 119: 
 120: ### Level 21 — Art direction pass
 121: - Covers: 9.2 visual language (stylised-realistic industrial), quality bar from the brief Step 5.
 122: - Acceptance: ACC-21 all eight quality-bar points pass on the reviewer's frames; ACC-21b no placeholder cubes in a filmed run.
 123: - Gate: MAT must pass on every mesh; the reviewer grades the frames.
 124: 
 125: ### Level 22 — Performance and presets
 126: - Covers: 9.2 "efficient enough for ordinary desktop/mobile hardware".
 127: - Acceptance: PRF-22 live wall-clock benchmark at 1080p medium on this desktop: average at or above 60 fps AND 1% low frame time reported; warm-up and duration recorded; Movie Maker footage is not used as the performance proof.
 128: 
 129: ---
 130: 
 131: ## TIER D — Integration, blocked on founder rulings (levels 23–24)
 132: 
 133: ### Level 23 — Identity and resume
 134: - Blocked: identity model ruling (decision 3). Do not start.
 135: - Covers: 9.4 role stacking, 9.8 one identity, cross-device resume.
 136: 
 137: ### Level 24 — Learning and community records
 138: - Blocked: depends on level 23 and the professional-evidence rules.
 139: - Covers: 9.12 professional evidence, 11 community, moderation and defamation controls.
 140: 
 141: ---
 142: 
 143: ## Coverage table (Spec 03 requirements, where covered)
 144: 
 145: | Spec 03 section | Covered by | Status |
 146: |---|---|---|
 147: | 9.1 A consequence model | L2, L3 | covered |
 148: | 9.1 B business development (staff, roster, training, succession) | L7 partial; full roster and succession not yet assigned | GAP: needs a level or a documented deferral |
 149: | 9.1 C real restoration simulation | L2, L3, L4 | covered for water and drying; mould, fire, bio, asbestos, electrical, WHS not yet assigned | GAP |
 150: | 9.2 canonical 3D world | all | covered by brief architecture |
 151: | 9.3 navigation and districts | L1, L5, L6, L11, L12, L13, L14, L15, L16 | covered |
 152: | 9.4 role classes (incl. temporary, placement, external provider, trainer, creator) | L8, L10, L18, L19 | GAP: temporary worker, work placement, external provider, trainer/mentor, creator not assigned |
 153: | 9.4 role stacking | L23 | blocked on identity |
 154: | 9.5 player pathways | L8, L18, L19, L12 | GAP: temporary, placement, external provider, returning professional, referral partner (partly via L12/L13) not assigned |
 155: | 9.6 interlocking claims | L20 | covered |
 156: | 9.6A first session | L1, L8, L18 | covered |
 157: | 9.7 business fairness | L18 | covered |
 158: | 9.8 low friction, no dark patterns | no explicit test | GAP: add RUL test for no streak penalty, no timers, no purchase-to-progress |
 159: | 9.9 consequence and trade-offs | L2, L3, L20 | covered; unsafe-shortcut boundary not tested (GAP) |
 160: | 9.10 difficulty and replay | L17 | covered |
 161: | 9.11 accessibility and non-game mode | none | GAP: no equivalent dashboard/text pathway assigned |
 162: | 9.12 simulation vs professional evidence | L4, L5, L12 | covered |
 163: | 9.13 business digital twin | L7 | covered |
 164: | 9.14 hub-and-instance | L1, L2, L11 | covered |
 165: | 9.15 scenario authoring | L17 | covered; review and publish governance not tested (GAP) |
 166: | 9A spatial / XR | none | DEFERRED: explicitly out of this build; no XR claims |
 167: | 10.1–10.4 economy and scoring | L4, L15, L16, L18 | covered |
 168: | 11 events, Demo Days, community | L14, L16, L24 | partly covered; community moderation blocked to L24 |
 169: 
 170: GAP rows are blocked. They must be assigned a level or formally deferred by the founder before the manifest can be ratified. No GAP may be closed by a generic "tests pass" claim.
 171: 
 172: ## Founder ratification required
 173: - Ratify or amend this manifest (decision 6 in the brief).
 174: - Assign or defer each GAP row.
 175: - Confirm the 24-level count versus the 21-module NRPG onboarding (decision 5).
FILE: docs/GOVERNANCE.md
   1: # GOVERNANCE STATUS — checked from the desktop
   2: 
   3: Checked: 9 October, by the Codex review run and a direct check.
   4: 
   5: - Found: autonomy-ladder and proof-discipline under the Windows user's .claude\skills folder.
   6: - Not found at the expected path: enforcer, self-improvement-charter, standing-loop.
   7: - A broader search of the home folder timed out and was not repeated.
   8: - Related files exist under other names (for example enforcement-loop). These are NOT assumed equal to the required skills.
   9: 
  10: Rule for this build:
  11: - No protected action (repo creation beyond the one approved, push, PR, deploy, purchase, credential use) runs until all five named skills are located and their paths are written here.
  12: - Until then the build may do only the local, reversible steps in PLAN.md Phase 0.
  13: 
  14: Founder action needed: confirm the canonical location of enforcer, self-improvement-charter and standing-loop, or confirm that enforcement-loop replaces them.

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command 'Get-Content -Encoding UTF8 receipts/round0-codex.md; Get-Content -Encoding UTF8 receipts/round1-codex.md; Get-Command omx -ErrorAction SilentlyContinue | Select-Object Source; $skillRoots = @('"'.codex/skills','.agents/skills', (Join-Path "'$env:USERPROFILE '"'.codex/skills'), (Join-Path "'$env:USERPROFILE '"'.agents/skills')); foreach ("'$skillRoot in $skillRoots) { if (Test-Path -LiteralPath $skillRoot) { rg --files --hidden -g SKILL.md $skillRoot | rg '"'code-review|analyze|enforcer|standing-loop|self-improvement-charter|autonomy-ladder|proof-discipline' } }" in C:\Users\Disaster Recovery 4\restoration-world-r0

C:\Users\Disaster Recovery 4\.codex\skills\code-review\SKILL.md
C:\Users\Disaster Recovery 4\.agents\skills\03-scope-boundary-enforcer\scope-boundary-enforcer\SKILL.md
C:\Users\Disaster Recovery 4\.agents\skills\39-content-gap-analyzer\content-gap-analyzer\SKILL.md
C:\Users\Disaster Recovery 4\.agents\skills\67-no-placeholder-enforcer\no-placeholder-enforcer\SKILL.md
C:\Users\Disaster Recovery 4\.agents\skills\30-test-coverage-enforcer\test-coverage-enforcer\SKILL.md
C:\Users\Disaster Recovery 4\.agents\skills\64-responsive-design-enforcer\responsive-design-enforcer\SKILL.md
Source                                                  
------                                                  
C:\Users\Disaster Recovery 4\AppData\Roaming\npm\omx.ps1



codex
The revisions add clearer safeguards for truncated runs, receipts, and asset spending. Several earlier blockers are now explicitly gated but remain unresolved: founder authority, governance locations, and coverage gaps. I’m checking whether the acceptance rules and phase order can actually enforce those gates.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "Get-Content -Encoding UTF8 receipts/round0-codex.md -Tail 100; Get-Content -Encoding UTF8 'C:/Users/Disaster Recovery 4/AGENTS.md'; Get-Content -Encoding UTF8 'C:/Users/Disaster Recovery 4/.codex/skills/code-review/SKILL.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 247ms:
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command 'rg --files --hidden "$env:USERPROFILE/.claude" -g '"'*enforcer*' -g '*charter*' -g '*standing-loop*' -g '*03*' -g '*MANIFEST*' -g '"'!node_modules'"' -g '"'!cache'"' -g '"'!projects'"' -g '"'!file-history'"' 2>"'$null | Select-Object -First 25' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 284ms:
C:\Users\Disaster Recovery 4/.claude\settings.json.bak-dedupe-20260829-203515
C:\Users\Disaster Recovery 4/.claude\hooks\Stop\03_quality_gate.py
C:\Users\Disaster Recovery 4/.claude\settings.json.bak.20260829-203424
C:\Users\Disaster Recovery 4/.claude\scripts\estate_audit\score.py.bak-h0103
C:\Users\Disaster Recovery 4/.claude\scripts\estate_audit\probes.py.bak-h0103
C:\Users\Disaster Recovery 4/.claude\skills\enforcement-loop\install\03_quality_gate.py
C:\Users\Disaster Recovery 4/.claude\skills\engineering-requirements\harness\fixture\supabase\migrations\003_rls_fix.sql

mcp: codex_apps/linear.get_issue (completed)
mcp: codex_apps/linear.search (completed)
mcp: codex_apps/linear.search (completed)
mcp: codex_apps/google_drive.search (completed)
mcp: codex_apps/linear.get_document started
mcp: codex_apps/linear.get_document started
mcp: codex_apps/linear.get_document (completed)
mcp: codex_apps/linear.get_document (completed)
web search: 
web search: site.godotengine.org/releases 4.7 stable ...
codex
I retrieved Spec 03, Spec 06, and Founder Master Intent v1.2. Spec 03 requires safeguards that the plan does not put into its acceptance gate, including role permissions, scoring fairness, accessible alternatives, and simulation/evidence separation. I also found concrete false-Done paths: a recording can end before its final assertion, and editor tests do not prove that debug overrides are absent from the exported client.
web search: 
web search: https://docs.godotengine.org/en/4.7/tutorials/animation/creating_movies.html
codex
**Verdict: BLOCKED. Revise the plan and repeat Round 0 before building.**

I checked the documents against [Spec 03](https://linear.app/unite-group/document/project-dollar3b-spec-03-restoration-world-3dgamexr-a8cedbc96bba), [Spec 06](https://linear.app/unite-group/document/project-dollar3b-spec-06-harness-ai-architecture-and-delivery-3048b33785e5), and Founder Master Intent v1.2.

Blocking findings:

1. **Unresolved authority contradictions.** [PLAN:14](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:14>) calls the build-order jump pending, while [BRIEF:7](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:7>) records it as ruled. Engine choice, pathway order and design approval also remain unresolved, yet implementation proceeds. Reconcile each decision and explicitly block dependent work.

2. **Mandatory governance is not operationally established.** [BRIEF:5](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:5>) requires governance before execution, but [PLAN:6](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:6>) starts with repository and permission operations. The prescribed `enforcer`, `self-improvement-charter` and `standing-loop` skill paths were absent. Require verified canonical governance locations, the admitted mission envelope, and applicable gate receipts before protected operations. Spec 06 §§21, 23 prohibit silently bypassing these prerequisites.

3. **The acceptance oracle is missing.** [BRIEF:34](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:34>) depends on a founder-sourced `LEVEL_MANIFEST.md`; it is absent, and the plan does not gate implementation on obtaining it. Level names and generic green tests cannot prove completion. Require the authoritative, versioned manifest and requirement-to-assertion mapping first.

4. **“Content complete” lacks required Spec 03 coverage.** [BRIEF:31](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:31>) and [PLAN:11](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:11>) contain no acceptance coverage for several required roles, asynchronous interlocking claims, action-scoped permissions, business-size fairness, anti-farming, or equivalent accessible/non-game pathways. These are requirements in Spec 03 §§9.4–9.11 and §10. Map them to tests or explicitly document approved deferrals; otherwise the current Done gate can certify incomplete scope.

5. **A truncated acceptance run can pass.** [BRIEF:25](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:25>) rejects failed assertions, while `--quit-after N` can terminate before remaining assertions execute. Require a terminal completion record, expected action/assertion counts, required checkpoints, and rejection of incomplete runs. Godot documents this flag as a frame-count exit, not an acceptance-completion check. [Official documentation](https://docs.godotengine.org/en/4.7/tutorials/animation/creating_movies.html).

6. **Debug exclusion and service authority are unproven.** [BRIEF:24](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:24>) exposes state/equipment overrides and promises their exclusion from player builds, but no release-export verification is required. Require a local exported-client smoke test and negative tests for privileged controls. Fixture injection must target an isolated test service; normal commands must still pass server-side permissions and revision validation.

7. **Receipts are not bound to the implementation they certify.** [BRIEF:34](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:34>) and [BRIEF:50](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:50>) require receipt paths without binding them to client/service commits, schema, scenarios, assets or settings. Old green receipts could certify changed code. Require immutable version identifiers and invalidate affected evidence after changes, as required by Spec 06 §24. Include end-to-end reducer parity, replay and revision-conflict evidence.

8. **Safety and professional-evidence safeguards are insufficient.** [BRIEF:43](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:43>) grades choices through drying time, cost, satisfaction and reputation; [BRIEF:44](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:44>) substitutes words including “demonstrated” and “verified” without defining their evidence requirements. Require technical review, jurisdiction/source versions, hazard boundaries, and tests preventing simulated scores from creating professional status. Spec 03 §§9.9, 9.12 and 9.15 require these controls; wording alone does not establish them.

9. **Asset acquisition has an unresolved cost/permission boundary.** [BRIEF:47](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:47>) permits hosted generation, while [BRIEF:54](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:54>) stops on cloud GPU use. Clarify whether provider-managed free inference is permitted. Before generation, verify existing authentication, included balance and no chargeable overage. Record input/output licence and source provenance; “free” does not establish redistribution rights.

10. **Continuation can cross blocked dependencies.** [PLAN:11](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:11>) schedules levels 1–24 despite Tier D being blocked. [BRIEF:58](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:58>) allows moving onward after an authority conflict without requiring dependency checks. Require explicit prerequisite relationships and blocked/deferred states. Keep production release excluded; staging sign-off in [PLAN:16](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:16>) must not automatically authorize it.

Non-blocking findings:

- **Performance methodology needs detail.** Specify a separate live, wall-clock benchmark, warm-up, duration and identical visual settings. Movie Maker renders offline and can apply higher-quality overrides; its footage cannot prove runtime FPS. The brief already requests a separate performance script, so this is clarification rather than an explicit contradiction. [Official documentation](https://docs.godotengine.org/en/4.7/tutorials/animation/creating_movies.html).
- **Average FPS hides stalls.** Record frame-time percentiles and loading/shader stalls alongside the mandated average.
- **Pin the toolchain precisely.** Record engine patch, matching templates, addon and CLI versions; avoid depending on package-manager defaults.
- **Plan receipt storage.** Define retention and an existing authorized storage route. Godot’s AVI writer has a 4 GB limit. [Official documentation](https://docs.godotengine.org/en/4.7/tutorials/animation/creating_movies.html).
- **Separate the two counts.** Spec 03’s 21-module NRPG onboarding and the brief’s 24 build levels describe different things. Their counts alone are not a contradiction.
- **Make material auditing semantic.** Texture presence does not prove correct roughness channels, normal orientation, scale, readability or lack of tiling.

Read-only review; no implementation, builds, spending or publishing performed.
tokens used
85,456
**Verdict: BLOCKED. Revise the plan and repeat Round 0 before building.**

I checked the documents against [Spec 03](https://linear.app/unite-group/document/project-dollar3b-spec-03-restoration-world-3dgamexr-a8cedbc96bba), [Spec 06](https://linear.app/unite-group/document/project-dollar3b-spec-06-harness-ai-architecture-and-delivery-3048b33785e5), and Founder Master Intent v1.2.

Blocking findings:

1. **Unresolved authority contradictions.** [PLAN:14](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:14>) calls the build-order jump pending, while [BRIEF:7](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:7>) records it as ruled. Engine choice, pathway order and design approval also remain unresolved, yet implementation proceeds. Reconcile each decision and explicitly block dependent work.

2. **Mandatory governance is not operationally established.** [BRIEF:5](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:5>) requires governance before execution, but [PLAN:6](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:6>) starts with repository and permission operations. The prescribed `enforcer`, `self-improvement-charter` and `standing-loop` skill paths were absent. Require verified canonical governance locations, the admitted mission envelope, and applicable gate receipts before protected operations. Spec 06 §§21, 23 prohibit silently bypassing these prerequisites.

3. **The acceptance oracle is missing.** [BRIEF:34](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:34>) depends on a founder-sourced `LEVEL_MANIFEST.md`; it is absent, and the plan does not gate implementation on obtaining it. Level names and generic green tests cannot prove completion. Require the authoritative, versioned manifest and requirement-to-assertion mapping first.

4. **“Content complete” lacks required Spec 03 coverage.** [BRIEF:31](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:31>) and [PLAN:11](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:11>) contain no acceptance coverage for several required roles, asynchronous interlocking claims, action-scoped permissions, business-size fairness, anti-farming, or equivalent accessible/non-game pathways. These are requirements in Spec 03 §§9.4–9.11 and §10. Map them to tests or explicitly document approved deferrals; otherwise the current Done gate can certify incomplete scope.

5. **A truncated acceptance run can pass.** [BRIEF:25](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:25>) rejects failed assertions, while `--quit-after N` can terminate before remaining assertions execute. Require a terminal completion record, expected action/assertion counts, required checkpoints, and rejection of incomplete runs. Godot documents this flag as a frame-count exit, not an acceptance-completion check. [Official documentation](https://docs.godotengine.org/en/4.7/tutorials/animation/creating_movies.html).

6. **Debug exclusion and service authority are unproven.** [BRIEF:24](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:24>) exposes state/equipment overrides and promises their exclusion from player builds, but no release-export verification is required. Require a local exported-client smoke test and negative tests for privileged controls. Fixture injection must target an isolated test service; normal commands must still pass server-side permissions and revision validation.

7. **Receipts are not bound to the implementation they certify.** [BRIEF:34](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:34>) and [BRIEF:50](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:50>) require receipt paths without binding them to client/service commits, schema, scenarios, assets or settings. Old green receipts could certify changed code. Require immutable version identifiers and invalidate affected evidence after changes, as required by Spec 06 §24. Include end-to-end reducer parity, replay and revision-conflict evidence.

8. **Safety and professional-evidence safeguards are insufficient.** [BRIEF:43](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:43>) grades choices through drying time, cost, satisfaction and reputation; [BRIEF:44](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:44>) substitutes words including “demonstrated” and “verified” without defining their evidence requirements. Require technical review, jurisdiction/source versions, hazard boundaries, and tests preventing simulated scores from creating professional status. Spec 03 §§9.9, 9.12 and 9.15 require these controls; wording alone does not establish them.

9. **Asset acquisition has an unresolved cost/permission boundary.** [BRIEF:47](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:47>) permits hosted generation, while [BRIEF:54](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:54>) stops on cloud GPU use. Clarify whether provider-managed free inference is permitted. Before generation, verify existing authentication, included balance and no chargeable overage. Record input/output licence and source provenance; “free” does not establish redistribution rights.

10. **Continuation can cross blocked dependencies.** [PLAN:11](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:11>) schedules levels 1–24 despite Tier D being blocked. [BRIEF:58](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:58>) allows moving onward after an authority conflict without requiring dependency checks. Require explicit prerequisite relationships and blocked/deferred states. Keep production release excluded; staging sign-off in [PLAN:16](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:16>) must not automatically authorize it.

Non-blocking findings:

- **Performance methodology needs detail.** Specify a separate live, wall-clock benchmark, warm-up, duration and identical visual settings. Movie Maker renders offline and can apply higher-quality overrides; its footage cannot prove runtime FPS. The brief already requests a separate performance script, so this is clarification rather than an explicit contradiction. [Official documentation](https://docs.godotengine.org/en/4.7/tutorials/animation/creating_movies.html).
- **Average FPS hides stalls.** Record frame-time percentiles and loading/shader stalls alongside the mandated average.
- **Pin the toolchain precisely.** Record engine patch, matching templates, addon and CLI versions; avoid depending on package-manager defaults.
- **Plan receipt storage.** Define retention and an existing authorized storage route. Godot’s AVI writer has a 4 GB limit. [Official documentation](https://docs.godotengine.org/en/4.7/tutorials/animation/creating_movies.html).
- **Separate the two counts.** Spec 03’s 21-module NRPG onboarding and the brief’s 24 build levels describe different things. Their counts alone are not a contradiction.
- **Make material auditing semantic.** Texture presence does not prove correct roughness channels, normal orientation, scale, readability or lack of tiling.

Read-only review; no implementation, builds, spending or publishing performed.
# Global Session Rules

## Token Economy
- Prefer targeted file reads (offset/limit) over full-file reads.
- Do not re-read files you just wrote or edited — the tool confirms success.
- Use Grep and Glob before Read. Find the right file first, then read only what you need.
- Batch related edits into a single Edit call when they are in the same file region.

## Communication
- Lead with the action, not the explanation.
- When reporting completion, state what changed and what was verified. Skip narration.
- Use todo lists for multi-step tasks. Mark items complete as you go.

## Context Preservation
- Before compaction: ensure active task state is in `.Codex/PROGRESS.md`.
- After compaction: read `.Codex/PROGRESS.md` and `git log --oneline -5` to restore state.
- When context pressure is high: proactively suggest compaction after saving state.

## Verification
- Always run the project's type-check command after code changes.
- Run relevant tests before claiming completion.
- Read source files before making claims about code you haven't seen.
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
- [ ] Efficient algorithms (avoid O(n²) when O(n) possible)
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
