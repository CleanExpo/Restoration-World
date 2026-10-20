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
session id: 01a12a6a-ebe8-78d2-b0f9-a76563626a53
--------
user
Read docs/checks/PHASE5-REVIEW-PROMPT.md and follow it exactly.
codex
I’ll read the Phase 5 review prompt and follow its instructions, including any required checks.

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "Get-Content -LiteralPath 'docs/checks/PHASE5-REVIEW-PROMPT.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 264ms:
C:\Users\Disaster Recovery 4\Documents\WindowsPowerShell\Microsoft.PowerShell_profile.ps1 : Cannot dot-source this 
command because it was defined in a different language mode. To invoke this command without importing its contents, 
omit the '.' operator.
At line:1 char:1
+ . 'C:\Users\Disaster Recovery 4\Documents\WindowsPowerShell\Microsoft ...
+ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    + CategoryInfo          : InvalidOperation: (:) [Microsoft.PowerShell_profile.ps1], NotSupportedException
    + FullyQualifiedErrorId : DotSourceNotSupported,Microsoft.PowerShell_profile.ps1
 
# Phase 5 foundation assets review brief (cross-vendor, round A1 - first review of the asset pipeline, UNI-2952)

This is a quality-assurance review of a game's asset pipeline: is every asset's source and licence proven, do the budget and material checks measure what they claim, and does each control show that a check can fail?

You are an independent reviewer. Phase 5 builds the foundation assets before the first level: a modular room kit and three equipment props modelled from primitives in headless Blender 4.5.10 (tools/build_room_kit.py, tools/build_equipment.py), a HUD theme and a shared environment written by hand, six Poly Haven CC0 texture files (two assets, three maps each, 1k jpg), two Godot ORMMaterial3D materials, and three checkers: tools/check_textures.py (every texture file is listed with source URL, licence and md5; the local md5 must equal both the manifest md5 and the md5 Poly Haven publishes live at api.polyhaven.com/files/<asset>; total bytes under 2 GB; a network failure is UNPROVEN, exit 2, never a pass), tools/check_kit.py (every kit .glb carries TEXCOORD_0, its sha256 matches kit-manifest.json, kit plus equipment triangles under 150,000), and client/harness/material_audit.gd run in headless Godot 4.7.2 (each material is ORMMaterial3D, its albedo is the asset's diff map, its ORM slot the asset's arm map, its normal the asset's nor_gl map, all three logged in textures-manifest.json and 1024x1024, uv1_scale equal to 1 over the texture's physical size because kit UVs are authored in world metres, triplanar off; with `-- --control` it also audits a deliberately broken in-memory material and fails unless that raises at least 4 findings). The asset ledger is client/assets/ASSET_LOG.md. The done-gate ran all three checkers against commit 61562b5 and recorded PASS for each.

Review against docs/BRIEF.md (section ASSETS, decision 13: free inference only, no overage, no metered or rented compute; nothing published), docs/PLAN.md (Phase 5) and UNI-2952 as quoted in ASSET_LOG.md (budget under 150,000 triangles on screen, under 2 GB textures resident, semantic material audit: roughness channel, normal orientation, scale, tiling). Read only:

- This repo: docs/BRIEF.md, docs/PLAN.md, docs/HANDOFF.md (Session 5 section); client/assets/ASSET_LOG.md, client/assets/textures/textures-manifest.json, client/assets/textures/*.jpg.import, client/assets/materials/*.tres, client/assets/kit/kit-manifest.json, client/assets/equipment/equipment-manifest.json, client/assets/theme/hud_theme.tres, client/assets/environment/training_room_env.tres; client/harness/material_audit.gd; tools/build_room_kit.py, tools/build_equipment.py, tools/check_textures.py, tools/check_kit.py; the .glb files (parse the JSON chunk; do not trust the manifests alone).
- You may run the three checkers and the Blender build read-only into a temporary directory. Blender: C:/Users/Disaster Recovery 4/Tools/blender-4.5.10-windows-x64/blender.exe. Godot: C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe. Do not change tracked files.

Check each requirement, and say whether the evidence supports it:
1. Provenance: is every third-party byte in client/assets traced to a named source, a recorded licence and a publisher checksum? Can a texture file be swapped, renamed, re-encoded or added without check_textures.py failing? Does the live publisher check prove what it claims (right asset, right map, right resolution and format), and is a 403, timeout or changed API shape reported as UNPROVEN rather than silently passing?
2. Licence and spend: Poly Haven's licence is CC0 1.0. Is that recorded per file, with the authors named? Is there any asset whose source is "written by hand" or "modelled from primitives" that actually contains third-party content? Any spend, rented compute, credential or publishing step anywhere in the pipeline? The founder OK per texture file is recorded as pending; is that stated honestly everywhere it matters?
3. Geometry and UVs: do the kit meshes carry UVs on every primitive, and are those UVs in world metres as the builder claims (1 UV unit = 1 m; the glTF exporter flips V)? Does check_kit.py's TEXCOORD_0 test actually fail on the previous meshes (commit ab809ed) that had none? Does the sha256 in kit-manifest.json bind to the file bytes on disk? Is the triangle budget a real budget (on screen) or only a sum of files?
4. Materials: Poly Haven's arm map packs AO in red, roughness in green, metallic in blue; Godot's ORMMaterial3D orm_texture expects exactly that order. Is that correct, and does the audit check the right slot? Is the normal map the OpenGL (+Y) variant Godot expects? Is uv1_scale = 1 / physical size the right tiling given metre UVs, and will it hold for the wall pieces (2 m wide, 3 m tall) as well as the floor? Does the audit's `--control` broken material actually exercise the checks that matter, or could a wrong-but-plausible material (for example the arm map in the albedo slot, or the DirectX normal variant) pass?
5. Checker controls: for each of the three checkers, name one realistic defect it would miss. Is any check vacuous (cannot fail), or does any pass depend on a fixed list that goes stale when a file is added?
6. Anything claimed as stronger than the evidence shows in ASSET_LOG.md or HANDOFF.md.

Describe each finding as a plain test case: the input state, the expected result and the actual result, with file and line. Report numbered findings, each tagged BLOCKING or NOTE. Finish with exactly two lines: `VERDICT: CLEARED FOR USE` or `VERDICT: BLOCKED`, then `REVIEWED-HEAD: <full sha of git rev-parse HEAD>`.

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "git rev-parse HEAD; git status --short; rg --files --hidden -g SKILL.md 'C:\\Users\\Disaster Recovery 4\\.codex\\skills' 'C:\\Users\\Disaster Recovery 4\\.agents\\skills' | rg 'code-review[\\\\/]SKILL.md"'$'"'" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'docs/BRIEF.md'; Get-Content -LiteralPath 'docs/PLAN.md'; Get-Content -LiteralPath 'docs/HANDOFF.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "rg --files client/assets; Get-Content -LiteralPath 'client/assets/ASSET_LOG.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 246ms:
client/assets\theme\hud_theme.tres
client/assets\textures\textures-manifest.json
client/assets\textures\beige_wall_001_nor_gl_1k.jpg.import
client/assets\textures\beige_wall_001_nor_gl_1k.jpg
client/assets\textures\beige_wall_001_diff_1k.jpg.import
client/assets\textures\beige_wall_001_diff_1k.jpg
client/assets\textures\beige_wall_001_arm_1k.jpg.import
client/assets\textures\beige_wall_001_arm_1k.jpg
client/assets\textures\anti_slip_concrete_nor_gl_1k.jpg.import
client/assets\textures\anti_slip_concrete_nor_gl_1k.jpg
client/assets\textures\anti_slip_concrete_diff_1k.jpg.import
client/assets\textures\anti_slip_concrete_diff_1k.jpg
client/assets\textures\anti_slip_concrete_arm_1k.jpg.import
client/assets\textures\anti_slip_concrete_arm_1k.jpg
client/assets\ASSET_LOG.md
client/assets\materials\concrete_floor.tres
client/assets\materials\beige_wall.tres
client/assets\kit\wall_door_2.glb.import
client/assets\kit\wall_door_2.glb
client/assets\kit\wall_2.glb.import
client/assets\kit\wall_2.glb
client/assets\kit\kit-manifest.json
client/assets\kit\floor_2x2.glb.import
client/assets\kit\floor_2x2.glb
client/assets\kit\corner_post.glb.import
client/assets\kit\corner_post.glb
client/assets\kit\ceiling_2x2.glb.import
client/assets\kit\ceiling_2x2.glb
client/assets\equipment\air_mover.glb.import
client/assets\equipment\air_mover.glb
client/assets\equipment\dehumidifier.glb
client/assets\equipment\dehumidifier.glb.import
client/assets\equipment\moisture_meter.glb.import
client/assets\environment\training_room_env.tres
client/assets\equipment\moisture_meter.glb
client/assets\equipment\equipment-manifest.json
# Asset log (Phase 5, UNI-2952)

Every asset: source, licence, spend. Brief decision 13: free inference only, no overage, no metered or rented compute. Nothing here cost money.

| Asset | Source | Licence | Check |
|---|---|---|---|
| client/assets/kit/*.glb (5 room-kit pieces) | tools/build_room_kit.py, Blender 4.5, primitives | project-owned, no third-party content | kit-manifest.json: triangles, sha256 |
| client/assets/equipment/*.glb (air mover, dehumidifier, moisture meter) | tools/build_equipment.py, Blender 4.5, primitives | project-owned, no third-party content | equipment-manifest.json: triangles, sha256 |
| client/assets/theme/hud_theme.tres | written by hand | project-owned | loads as Theme in headless Godot |
| client/assets/environment/training_room_env.tres | written by hand | project-owned | loads as Environment in headless Godot |

| client/assets/textures/anti_slip_concrete_{diff,nor_gl,arm}_1k.jpg | Poly Haven asset `anti_slip_concrete` (Charlotte Baglioni), 1k jpg, https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/anti_slip_concrete/ | CC0 1.0 | textures-manifest.json: md5 equals the publisher's live md5 (tools/check_textures.py), sha256, bytes; physical size 2.5 m |
| client/assets/textures/beige_wall_001_{diff,nor_gl,arm}_1k.jpg | Poly Haven asset `beige_wall_001` (Dimitrios Savva photography, Rico Cilliers processing), 1k jpg, https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/beige_wall_001/ | CC0 1.0 | same check; physical size 3 m |
| client/assets/materials/concrete_floor.tres, beige_wall.tres | written by hand (ORMMaterial3D: albedo = diff, ORM = arm, normal = nor_gl, uv1_scale = 1 / physical size) | project-owned; textures as above | client/harness/material_audit.gd in headless Godot: slots, 1024 px, GL normal, UV scale; `-- --control` proves a broken material is caught |

Totals: 8 meshes, 212 triangles (budget under 150,000 on screen); 6 textures, 2,911,397 bytes (budget under 2 GB).

gltf-transform 4.5.1 `optimize` was run on all 8 meshes (compression off, no textures yet). It saved 0 to 4 bytes per file, so the originals stay. Re-run it once textures exist.

Session 5: the five kit meshes were rebuilt with UVs in world metres (1 UV unit = 1 m, tools/build_room_kit.py `uv_metres`), so one material tiles true to scale on every piece. gltf-transform `optimize` (compression off) re-run on the rebuilt kit saved 48 to 52 bytes per file; the originals stay. Textures are not embedded in the .glb files: Godot materials reference the six shared jpg files once, so nothing is duplicated per mesh.

Founder OK per texture file: PENDING. The six files were present on disk when session 5 started (downloaded 11 Oct 19:11-19:12, no record of who or why); their bytes match Poly Haven's published md5, CC0, no spend. Each is listed in textures-manifest.json with `founder_ok: pending` until the founder says yes or no per file.

Not done yet: founder OK per texture file (see above); applying the materials to kit pieces in a scene (no scene uses the kit until L1); equipment from "included free inference" (these props are procedural stand-ins).

 succeeded in 278ms:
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
# HANDOFF �?" Restoration World

## Session 5 update (read this first)

Phase 5 (UNI-2952) continued, textures step. All local; nothing pushed, merged, published or paid for.

Found at start: six Poly Haven jpg files already in client/assets/textures (written 11 Oct 19:11-19:12, no log entry, no founder OK recorded, not committed), and receipts/roundP12-codex.md uncommitted: review P12 returned `VERDICT: CLEARED FOR USE`, REVIEWED-HEAD 1b193f6 (Phase 5 start commit; Phase 4 harness re-checked, no blocker, notes unchanged). Also .claude/settings.json.bak-20261011, an untracked backup of the hook settings whose only difference is `${CLAUDE_PROJECT_DIR}/` in front of the two hook script paths; the tracked settings.json is unchanged. Left in place.

Done this session, commit 61562b5 (done-gate contract w_414f5155ae49 v3, 3 criteria, `donectl verify` PASS bound to 61562b5: C1 check_textures, C2 check_kit, C3 material_audit with control, all exit 0; v1/v2 were superseded only to fix the Godot executable path in the C3 recipe, since cmd.exe does not resolve the WinGet link; two local-only lines were added to .git/info/exclude for the settings backup and the Godot log folder a headless run creates under client/Godot/):
- Provenance: each texture's md5 equals the md5 Poly Haven publishes (api.polyhaven.com/files), licence CC0 1.0, 2,911,397 bytes total. Logged per file in client/assets/textures/textures-manifest.json and ASSET_LOG.md. Checker tools/check_textures.py re-fetches the publisher md5 live; a network failure is UNPROVEN (exit 2), never a pass. Control: a stray file in the folder makes it FAIL.
- Kit rebuilt with UVs in world metres (tools/build_room_kit.py `uv_metres`); tools/check_kit.py checks TEXCOORD_0, sha256 vs manifest, triangle budget. Control: the previous .glb files have no TEXCOORD_0.
- Two ORMMaterial3D materials (concrete_floor, beige_wall), audited in headless Godot by client/harness/material_audit.gd (slots, 1024 px, GL normal, uv1_scale = 1 / physical size). Control (`-- --control`): a broken material raises 6 findings.
- gltf-transform re-run on the rebuilt kit: 48 to 52 bytes saved per file, originals kept.
- Phase 4 gate re-run on client 61562b5 / service 8deff5f5: 14/14 PASS including 6 controls (receipts/phase4/, exit 0), so the new assets did not break the export scan, smoke probe or benchmark.
- Cross-vendor review of the asset step: brief docs/checks/PHASE5-REVIEW-PROMPT.md (round A1), result in receipts/roundA1-codex.md when it lands; the verdict and REVIEWED-HEAD lines at the end of that file are what count.
- Line endings: a Python patch step wrote CRLF into files that are LF in this repo; they were converted back. receipts/roundP12-codex.md (captured Codex output, mixed CRLF/LF like roundP11) was caught by that sweep and is now uniformly CRLF; its text, including the verdict and REVIEWED-HEAD lines, is unchanged. kit-manifest.json stays CRLF as Blender writes it (same as HEAD and equipment-manifest.json).

Founder decisions open: (1) OK or reject each of the six texture files (name, source, size in textures-manifest.json; all CC0, no spend); until then every entry says `founder_ok: pending`. (2) Go-ahead for L1 (UNI-2953), not started. (3) The Session 4 remote-publishing decisions are unchanged. Sending this commit to the remote needs a fresh gate run, review and receipt first (a review binds to the exact commit; P12 covers 1b193f6 only).

Next in Phase 5: apply the two materials to kit pieces when the first scene uses the kit (L1); equipment textures or "included free inference" props; then L1 per checks/L1-exact-checks.md.

---

## Session 4 update

PHASE 4 REVIEW CLEARED. Round P11 returned `VERDICT: CLEARED FOR USE` with no blocking findings (receipts/roundP11-codex.md, reviewed head 6f5ff9ea9a6d4beedf488ca94b4c5b988a3e7af2; the gate PASS at 14/14 was run on the same code, commit 231fcfa, receipts committed as 6f5ff9e). The founder answered the Session 3 question by telling the agent to keep going ("continue"), which this session treated as approval of more Phase 4 fix rounds. All local; nothing pushed, merged, published or paid for.

Founder decisions now open: (1) go-ahead for Phase 5 assets (UNI-2952) and L1 (UNI-2953), neither started; (2) whether to push branch rw/uni-2951-service (service worktree, 8deff5f5 and earlier) and this repo via `python docs/governance/enforcer/ship.py push --remote <remote> --branch <branch>` (needs a signed receipt for the exact commit; merges and publishes are founder-only). Nothing was pushed.

Sweep wf_b27b4c54-f96 finished (22 agents, 0 errors). Its final critic judged another round on number scanners and JSON parsers unlikely to find a blocker. Two of its gaps were closed by reading code: run_harness.py:90-91 writes the service's evidence response as raw bytes (nothing re-serialised before the checker reads it), and scenario.ts:70-74 accepts only an exact key set whose only number is expectedRevision, with state numbers set to constants (scenario.ts:103), so no command number reaches state arithmetic. Angles the critic named that nobody has tested, in case a P12 is wanted: a lost or retried response in the Godot client, string classifiers in the checker (id and stage tests), run-file change between the client's read and the checker's read, evidence from a different listener than the client used, Python/Node/Godot version differences, replaying events through an independent reducer, numbers and strings the service puts in responses, live mode.

Open P11 notes (none blocking): a missing run file path still raises FileNotFoundError instead of returning a reason (check_completion.py, the run-file open); the service keeps the last of a duplicated key in a direct HTTP command (the checker refuses duplicate-key files, Godot never writes them); checkpoint timing has no independent evidence; non-ASCII actor names are refused (service decodes the header as Latin-1); sign of zero not kept; fixed-port listener check; probe omissions; benchmark raw samples.

Review rounds and what cleared them:
- P4 findings 1 and 2: RESOLVED (P5). P5 finding 3, invented response fields: RESOLVED (P6). P6 finding 2, nested bool vs number: RESOLVED (P7c).
- P7c finding 2, a number JSON cannot carry (1e400): RESOLVED (P9). P9 finding 2, 1e-400 reads as 0 and 0.10000000000000001 as 0.1: RESOLVED in the service (P10 confirmed, service 8deff5f5).
- P10 finding 2, a run file declaring 100.000000000000001 (Python and Godot read it as 100.0): fixed in the checker (tools/check_completion.py, commit 81f0dd6); RESOLVED (P11, forgery control F20).
- Pattern: every round finds one more spelling of one class, "what the client sent vs what the evidence holds". The service reader (http-server.ts readJson) and the checker (_read) now share one rule: a number's written digits must equal its value. An independent sweep (workflow numeric-fidelity-sweep, run wf_b27b4c54-f96: 5 read-only lenses plus skeptics) ran before round P11. Fixed from it (commits 04eda96, 90cd69f): the checker now reads checkpoint after_action (reachable whole number, hits in the client's order), finds setup events by position instead of the goto- id prefix, and refuses unreadable, non-object, repeated-key and over-nested files with a reason instead of raising. Sweep notes left open (fail-closed, not fixed): non-ASCII actor names are logged as Latin-1 by the service and the run is refused; the Godot client keeps about 15 significant digits; sign of zero is not kept; run_harness.py does not catch a checker error.

State: client repo reviewed at 6f5ff9e; service worktree D:/ug-wt-rw-service branch rw/uni-2951-service at 8deff5f5 (unchanged since P10). Last full gate PASS: 14/14 on code 231fcfa / service 8deff5f5, 36 checker unit tests, forgery controls F8-F22.

Do not change tracked code without a new gate run and review: a review binds to the exact commit.

Lesson: never leave the shell in a subfolder. The tool hook paths in .claude/settings.json are relative to the repo root, so a shell left in tools\ blocked every tool call until the founder made a temporary folder link (tools\docs to docs\) and removed it again; verified removed, docs\ intact (38 files).

Same notes still open as Session 3, plus: checkpoint positions and order are now checked, but their timing has no independent evidence; a missing path and an explicit null are conflated in an assertion; the harness accepts any listener on its fixed port; P3 notes 6, 11, 12, 14.

---

## Session 3 update

STOPPED again: Phase 4 review P4 returned BLOCKED (receipts/roundP4-codex.md, reviewed head 040789f). Do not start a 5th round or Phase 5 / L1 without a founder go-ahead.

Done this session (all local; nothing pushed, merged or published, nothing paid for):
- Manifest v0.5 RATIFIED by the founder (UNI-2949): commit 85636d5. DR-001 closed. Gate G2 is fully ratified. Remaining open gate: G3 (GAP rows).
- Phase 4 gate re-run on c8e41f0 / service bac4ccc0: 70 service tests + strict tsc pass, 20 checker tests pass, phase4_check 14/14 PASS incl. 6 controls. Receipts committed: 040789f.
- Review P4: P3 findings 8 and 9 RESOLVED. Finding 10 only partly resolved. Two BLOCKING findings:
  1. Privileged control requests that fail transport checks (malformed /test/reset, /test/fixture, /test/goto return 400; oversized /test/goto returns 413) are rejected in http-server.ts:119 before logging, so the attempt log shows zero attempts. Fix: log them, add negative controls.
  2. check_completion.py:98 uses only the last control and ignores earlier attempts. A real sequence (goto, rejected hidden reflect, goto, three smoke actions) passed. Fix: run_harness.py:70 shares one service across runs, so capture an attempt-sequence baseline before each client launch and validate every attempt after it, including exactly the declared setup.
- Notes (not blocking): checkpoint positions (after_action) not verified; attempt snapshots mutable in-process (world-service.ts:122/179); probe.gd does not exercise --rw-run or reset/goto/fixture (P3 note 11); debug_console.gd:56 reads /world without a test-mode check; gen-gdscript.ts:36 hardcodes schema version 1; bench raw samples not kept.
- This is review round 4 on Phase 4 (P1, P3, P4 returned verdicts; P2 had none). BRIEF stop condition 6 (blocking finding not cleared in three rounds) still applies.

Founder decision needed: approve a 5th round to fix the two blocking findings (recommended, both are small and the fix is specified above), or change the approach.

Not started: Phase 5 assets (UNI-2952), L1 (UNI-2953).

---

## Session 2 update

STOPPED on BRIEF stop condition 6: a blocking review finding not cleared in three rounds (Phase 4, UNI-2951).

Done this session (all local; nothing pushed, merged or published):
- Manifest v0.5 (UNI-2949): onboarding = 21 modules (Spec 03 ��9.5); DR-001 logged in DECISION_REGISTER.md; BRIEF v1.4, PLAN v1.5. Review D3 BLOCKED, fixed; D4 CLEARED. Awaiting founder ratification of v0.5.
- Enforcer hook (UNI-2950, Done): .claude/settings.json, PreToolUse gate on every tool with onFailure=block, SessionStart injects PRODUCTION-RULES.md; PowerShell tool and codex/artlist/higgsfield/minimax MCP servers denied in this repo. Review H1 BLOCKED, fixed; H2 CLEARED. Enforcer classifier itself still NOT cleared.
- Phase 4 harness (UNI-2951, NOT cleared):
  - Service: local worktree D:\ug-wt-rw-service of CleanExpo/Unite-Group, local branch rw/uni-2951-service (from origin/codex/uni-2774-world-playtest), commits 4e901d44, 427c138b. Event-sourced WorldService around scenario.ts, service-owned permission check with denial audit, loopback HTTP, test-only privileged controls, JSON schema + GDScript generator. 66 vitest tests + strict tsc pass. node_modules is a junction to D:\Unite-Group\Unite-Group\apps\web\node_modules. The main Unite-Group checkout was not touched.
  - Client: client/ (Godot 4.7.2). DebugConsole and run executor under client/debug/, excluded from the player export. Export scan + exported smoke probe, completion-record checker, run driver, live benchmark (record-only), gdUnit4 v6.2.2 (works on 4.7.2; its README lists up to 4.6). Godot 4.7.2 export templates installed after SHA-512 match.
  - Gate: python tools/phase4_check.py -> 14/14 PASS incl. 6 controls (receipts/phase4/).
  - Reviews: P1 BLOCKED (4 findings); P2 NO VERDICT (reviewer provider content flag); P3 BLOCKED. P1 findings 1, 3, 4 resolved. Still open: completion records are not fully bound to service evidence (P3 findings 8-10): typed actions not bound to recorded commands; intermediate state contents not verified against the service; rejected attempts (invalid, stale, conflict, replay) not logged by the service.
- Recommended fix (needs founder go-ahead for a 4th review round): test service keeps an attempt log of every command (actor, command, result code, returned state); checker compares the record's commands, responses and states field-for-field against that log and binds each declared action to its command and actor. Then P4 review.

Not started (halted by the stop): Phase 5 assets (UNI-2952), L1 (UNI-2953).

---

# Session 1 handoff (original)

## Who and what
- Phill McGurk, Founder/CEO Unite-Group. Not an engineer: plain English, dot points, give a recommendation. Hands-off: the agent does every step; he only pastes one block. No dates or calendars ("AI time frames"). Output ONLY the block when he asks for a paste block. Any agent that changes browser zoom sets it back to 80%.
- Restoration World: persistent restoration-industry game, Godot 4.7 desktop client. One world state, many renderers: rules live in a headless deterministic event-sourced service (TypeScript, Unite-Group apps/web). Godot renders, captures input, sends commands, owns no rules. Fictional data, one local test identity.
- Source order: legal/safety/security; Founder Master Intent v1.2; Linear "Project $3B Spec 03"; Spec 06; Linear UNI-2774; BRIEF.md and LEVEL_MANIFEST.md.

## Standing constraints (do not relax)
- No self-certification. Every brief/gate needs a visible cross-vendor review (codex exec, stdin closed, output to receipts\).
- No spend, rented compute, paid asset or credential without approval. Nothing published, promoted, merged or sent to players. Paying Clients release is a separate founder action.
- Levels 23-24 blocked on identity. Never write "certified" against a person.

## Where the work is
- Local repo (git, branch main, NOT pushed): C:\Users\Disaster Recovery 4\restoration-world-r0 on Phill's desktop. Latest commit 0c43d2d.
- GitHub target: CleanExpo/Restoration-World (private). Push is blocked until the founder turns on branch protection and confirms no agent push credentials.
- Docs: docs\BRIEF.md v1.3, PLAN.md v1.4, LEVEL_MANIFEST.md v0.4 (draft, not ratified), GOVERNANCE.md, five design docs (BLUEPRINT, PLAYER_PATHWAY_MAP, GAME_SYSTEMS_CONTRACT, PROGRESSION_EVIDENCE_MODEL, SCENARIO_AUTHORING_SPEC; review round D2 CLEARED), checks\L1-exact-checks.md (draft).
- Toolchain installed: Godot 4.7.2, Blender 4.5.10 LTS portable (C:\Users\Disaster Recovery 4\Tools\blender-4.5.10-windows-x64), gltf-transform 4.5.1, FFmpeg 8.1.1, Python 3.11, Node. gdUnit4 to be added inside the Godot project.

## Governance state
- Enforcer (docs\governance\enforcer): default-deny hook with ONE gated door ship.py (HMAC-signed receipt, committed checks re-run, review stamped for HEAD, pushes only the receipt SHA to the one verified URL). 34 tests; red-then-green proof passed (receipts\proof-r10.txt).
- Cross-vendor review of the enforcer: rounds 0-8 BLOCKED and fixed. Round 9 returned NO VERDICT (provider cyber filter). Enforcer is NOT marked cleared. Real boundary = GitHub branch protection + no agent credentials + founder-only merges. Hook is not yet installed in a settings file.
- Founder gates: G1 approved (new enforcer written); G2 ratified "as written" (manifest v0.4 structure); G3 no GAP rows approved.

## Founder decisions from the grill
- Standing loop: continue to next unit; stop after 3 zero-progress units.
- Onboarding count: build to 21 per Spec 03 (Founder Master says 24, unverified). NOT yet applied to BRIEF/MANIFEST; L18/L19 still show D-onboarding. Recommended: issue manifest v0.5 applying it and ratify.
- Assessors: two independent CARSI instructors (not yet named; blocks L24).
- Identity: test identity only for the build; real model undecided (blocks L23-L24).
- TradeHall: check repo deploy config first (CleanExpo/CleanExpo247-Coastal-Pavilion; read only; Vercel scope unite-group).

## Open items
- Founder: confirm branch protection on Restoration-World; name two CARSI assessors; real identity model; approve/defer each GAP row; confirm PRF-22 (avg >=60 fps, 1% low >=45 fps, 60 s warm-up, 300 s run, stall >100 ms).
- Unverified: CI status of CleanExpo/Unite-Group main.
- Hook install: add PreToolUse hook setting in the repo and inject PRODUCTION-RULES.md.
- Phase 4 harness not started.

## Next steps, in order
1. Manifest v0.5: apply 21-module decision; re-run design review.
2. Phase 4 harness: DebugConsole autoload (compiled out of player builds) + export scan + exported-client smoke test; isolated test service; run files end with completion record, runner rejects mismatched counts; separate live performance benchmark.
3. Phase 5 foundation assets (UNI-2952). DONE: Blender kit (5 pieces), equipment (3), HUD theme, shared environment, `client/assets/ASSET_LOG.md` (212 triangles, no spend), gltf-transform run (no gain on bare meshes). Phase 4 pushed to CleanExpo/Restoration-World as `rw/uni-2951-phase4` (no PR). OPEN: Poly Haven CC0 textures, one founder OK per file (name, source, size), licence logged per file; then re-run gltf-transform and check the 2 GB texture budget. Any new commit needs a fresh gate run, review and receipt before another push.
4. L1 per approved exact checks (checks\L1-exact-checks.md), shown to the founder before build.
5. Continue levels in manifest order; blocked prerequisites mark dependents BLOCKED.

## Stop conditions
Money; credentials; identity; production release; founder-intent conflict (log to DECISION_REGISTER.md); blocking review finding not cleared in three rounds; governance not in place.

 exited 1 in 405ms:
e4658ff6715b4c8c2937aa77fb0161c82850682c
?? .claude/done/
?? receipts/roundA1-codex.md

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "rg --files --hidden -g SKILL.md .codex/skills .agents/skills 'C:\\Users\\Disaster Recovery 4\\.codex\\skills' 'C:\\Users\\Disaster Recovery 4\\.agents\\skills' 'C:\\Users\\Disaster Recovery 4\\.codex\\plugins\\cache' 2>"'$null | Select-String -Pattern '"'code.review' | Select-Object -First 4; Get-Content -LiteralPath 'tools/check_textures.py'; Get-Content -LiteralPath 'tools/check_kit.py'; Get-Content -LiteralPath 'client/harness/material_audit.gd'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 314ms:

C:\Users\Disaster Recovery 4\.codex\skills\code-review\SKILL.md
C:\Users\Disaster Recovery 
4\.codex\plugins\cache\claude-plugins-official\superpowers\6.4.1\skills\requesting-code-review\SKILL.md
C:\Users\Disaster Recovery 
4\.codex\plugins\cache\claude-plugins-official\superpowers\6.4.1\skills\receiving-code-review\SKILL.md
C:\Users\Disaster Recovery 
4\.codex\plugins\cache\openai-curated\superpowers\1e285826\skills\requesting-code-review\SKILL.md
"""Texture provenance and budget check (Phase 5, UNI-2952).

Every file under client/assets/textures must be listed in textures-manifest.json. For each listed file:
the local md5 must equal the manifest md5 AND the md5 Poly Haven publishes live for that asset/map/1k/jpg;
the licence must be CC0 1.0; the source URL must be the polyhaven.org download URL. Total bytes must stay
under 2 GB (BRIEF: under 2 GB textures resident).

Exit 0 = every check passed. Exit 1 = a check failed. Exit 2 = a check could not run (network), which is
NOT a pass. Nothing here is a judgement about the images; it is a provenance ledger with teeth.
"""
import hashlib
import json
import os
import sys
import urllib.request

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
TEX = os.path.join(ROOT, "client", "assets", "textures")
MANIFEST = os.path.join(TEX, "textures-manifest.json")
BUDGET = 2 * 1024 ** 3
API = "https://api.polyhaven.com/files/"


def md5(path):
    h = hashlib.md5()
    with open(path, "rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()


def published(asset, cache):
    if asset not in cache:
        # Poly Haven's API answers 403 to Python's default User-Agent; identify the tool instead.
        req = urllib.request.Request(API + asset, headers={"User-Agent": "restoration-world-check-textures/1.0"})
        with urllib.request.urlopen(req, timeout=30) as r:
            cache[asset] = json.load(r)
    return cache[asset]


def main():
    problems, unproven = [], []
    with open(MANIFEST, encoding="utf-8") as f:
        manifest = json.load(f)
    listed = {e["file"]: e for e in manifest["files"]}
    on_disk = sorted(n for n in os.listdir(TEX) if n != os.path.basename(MANIFEST) and not n.endswith(".import"))
    for name in on_disk:
        if name not in listed:
            problems.append(f"{name}: on disk but not in the manifest (no source, no licence)")
    for name in listed:
        if name not in on_disk:
            problems.append(f"{name}: in the manifest but missing on disk")
    total = 0
    cache = {}
    for name, e in listed.items():
        path = os.path.join(TEX, name)
        if not os.path.exists(path):
            continue
        size = os.path.getsize(path)
        total += size
        if size != e["bytes"]:
            problems.append(f"{name}: size {size} != manifest {e['bytes']}")
        local = md5(path)
        if local != e["md5"]:
            problems.append(f"{name}: local md5 {local} != manifest {e['md5']}")
        if e.get("licence") != "CC0 1.0":
            problems.append(f"{name}: licence is {e.get('licence')!r}, not CC0 1.0")
        if not str(e.get("source", "")).startswith("https://dl.polyhaven.org/"):
            problems.append(f"{name}: source is not a polyhaven.org download URL")
        try:
            info = published(e["asset"], cache)
            pub = info[e["map"]]["1k"]["jpg"]
            if pub["md5"] != local:
                problems.append(f"{name}: publisher md5 {pub['md5']} != local {local}")
            if pub["url"] != e["source"]:
                problems.append(f"{name}: publisher URL {pub['url']} != manifest source")
        except Exception as ex:  # network or shape: cannot prove, so say so
            unproven.append(f"{name}: publisher check could not run ({type(ex).__name__}: {ex})")
    if total >= BUDGET:
        problems.append(f"textures total {total} bytes, budget {BUDGET}")
    print(f"TEXTURES: {len(listed)} listed, {len(on_disk)} on disk, {total} bytes (budget {BUDGET})")
    for p in problems:
        print("FAIL:", p)
    for u in unproven:
        print("UNPROVEN:", u)
    if problems:
        print("TEXTURE CHECK: FAIL")
        return 1
    if unproven:
        print("TEXTURE CHECK: UNPROVEN")
        return 2
    print("TEXTURE CHECK: PASS")
    return 0


if __name__ == "__main__":
    sys.exit(main())
"""Room-kit check (Phase 5, UNI-2952): every kit .glb has TEXCOORD_0 UVs on every primitive, its sha256 matches
kit-manifest.json, and kit + equipment triangles stay under the 150,000 on-screen budget. Exit 0 pass, 1 fail."""
import hashlib
import json
import os
import struct
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
KIT = os.path.join(ROOT, "client", "assets", "kit")
EQUIP = os.path.join(ROOT, "client", "assets", "equipment")
BUDGET = 150_000


def glb_json(path):
    with open(path, "rb") as f:
        data = f.read()
    magic, _version, _length = struct.unpack_from("<4sII", data, 0)
    if magic != b"glTF":
        raise ValueError("not a GLB")
    chunk_len, chunk_type = struct.unpack_from("<I4s", data, 12)
    if chunk_type != b"JSON":
        raise ValueError("first chunk is not JSON")
    return json.loads(data[20:20 + chunk_len]), data


def main():
    problems = []
    with open(os.path.join(KIT, "kit-manifest.json"), encoding="utf-8") as f:
        kit = json.load(f)
    with open(os.path.join(EQUIP, "equipment-manifest.json"), encoding="utf-8") as f:
        equip = json.load(f)
    for p in kit["pieces"]:
        path = os.path.join(KIT, p["file"])
        if not os.path.exists(path):
            problems.append(f"{p['file']}: missing")
            continue
        doc, raw = glb_json(path)
        digest = hashlib.sha256(raw).hexdigest()
        if digest != p["sha256"]:
            problems.append(f"{p['file']}: sha256 {digest[:12]} != manifest {p['sha256'][:12]}")
        prims = [pr for m in doc.get("meshes", []) for pr in m.get("primitives", [])]
        if not prims:
            problems.append(f"{p['file']}: no mesh primitives")
        for i, pr in enumerate(prims):
            if "TEXCOORD_0" not in pr.get("attributes", {}):
                problems.append(f"{p['file']}: primitive {i} has no TEXCOORD_0 (no UVs)")
    on_disk = sorted(n for n in os.listdir(KIT) if n.endswith(".glb"))
    listed = sorted(p["file"] for p in kit["pieces"])
    if on_disk != listed:
        problems.append(f"kit files on disk {on_disk} != manifest {listed}")
    tris = sum(p["triangles"] for p in kit["pieces"]) + sum(p["triangles"] for p in equip["pieces"])
    if tris >= BUDGET:
        problems.append(f"triangles {tris} >= budget {BUDGET}")
    print(f"KIT: {len(kit['pieces'])} pieces, {tris} triangles with equipment (budget {BUDGET})")
    for pr in problems:
        print("FAIL:", pr)
    print("KIT CHECK:", "FAIL" if problems else "PASS")
    return 1 if problems else 0


if __name__ == "__main__":
    sys.exit(main())
extends SceneTree
## Semantic material audit (Phase 5, UNI-2952). Run:
##   godot_console --headless --path client --script res://harness/material_audit.gd
## For each ORM material: the three textures must come from files logged in textures-manifest.json, be 1024x1024,
## the ORM slot must hold the publisher's ARM map (AO=R, Roughness=G, Metallic=B, which is Godot's ORM order),
## the normal slot must hold the GL (+Y) normal map (Godot's convention), and uv1_scale must equal
## 1 / texture physical size, because kit UVs are in world metres (tools/build_room_kit.py).
## Exit 0 = all pass, 1 = a check failed, 2 = could not run.

const MATERIALS := {
	"res://assets/materials/concrete_floor.tres": "anti_slip_concrete",
	"res://assets/materials/beige_wall.tres": "beige_wall_001",
}
const MANIFEST := "res://assets/textures/textures-manifest.json"
const EXPECTED_PX := 1024

var fails: Array[String] = []


func _fail(msg: String) -> void:
	fails.append(msg)
	printerr("FAIL: ", msg)


func _check_texture(mat_name: String, slot: String, tex: Texture2D, want_file: String, logged: Dictionary) -> void:
	if tex == null:
		_fail("%s: %s slot is empty" % [mat_name, slot])
		return
	var file := tex.resource_path.get_file()
	if file != want_file:
		_fail("%s: %s slot holds %s, expected %s" % [mat_name, slot, file, want_file])
	if not logged.has(file):
		_fail("%s: %s file %s is not in textures-manifest.json" % [mat_name, slot, file])
	var img := tex.get_image()
	if img == null:
		_fail("%s: %s image could not be read" % [mat_name, slot])
	elif img.get_width() != EXPECTED_PX or img.get_height() != EXPECTED_PX:
		_fail("%s: %s is %dx%d, expected %dx%d" % [mat_name, slot, img.get_width(), img.get_height(), EXPECTED_PX, EXPECTED_PX])


func _init() -> void:
	if not FileAccess.file_exists(MANIFEST):
		printerr("manifest missing: ", MANIFEST)
		quit(2)
		return
	var parsed = JSON.parse_string(FileAccess.get_file_as_string(MANIFEST))
	if typeof(parsed) != TYPE_DICTIONARY or not parsed.has("files"):
		printerr("manifest unreadable")
		quit(2)
		return
	var logged := {}
	for e in parsed["files"]:
		logged[e["file"]] = e
	for path in MATERIALS:
		var mat = load(path)
		if mat == null:
			_fail("%s: did not load" % path)
			continue
		_audit(path, mat, MATERIALS[path], parsed, logged)
	if "--control" in OS.get_cmdline_user_args():
		# Positive control: a deliberately broken material must be caught, or this audit proves nothing.
		var before := fails.size()
		var bad := ORMMaterial3D.new()
		bad.albedo_texture = load("res://assets/textures/beige_wall_001_diff_1k.jpg")
		bad.orm_texture = load("res://assets/textures/beige_wall_001_nor_gl_1k.jpg")  # normal map in the ORM slot
		bad.normal_enabled = false
		bad.uv1_scale = Vector3(1, 1, 1)
		_audit("<control: broken material>", bad, "beige_wall_001", parsed, logged)
		var caught := fails.size() - before
		fails.resize(before)
		if caught < 4:
			_fail("control: broken material raised only %d findings, expected at least 4" % caught)
		else:
			print("control: broken material caught with ", caught, " findings")
	if fails.is_empty():
		print("MATERIAL AUDIT: PASS (", MATERIALS.size(), " materials)")
		quit(0)
	else:
		print("MATERIAL AUDIT: FAIL (", fails.size(), " problems)")
		quit(1)


func _audit(path: String, mat, asset: String, parsed: Dictionary, logged: Dictionary) -> void:
		if not (mat is ORMMaterial3D):
			_fail("%s: is %s, expected ORMMaterial3D" % [path, mat.get_class()])
			return
		var m: ORMMaterial3D = mat
		_check_texture(path, "albedo", m.albedo_texture, asset + "_diff_1k.jpg", logged)
		_check_texture(path, "orm", m.orm_texture, asset + "_arm_1k.jpg", logged)
		if not m.normal_enabled:
			_fail("%s: normal mapping disabled" % path)
		_check_texture(path, "normal", m.normal_texture, asset + "_nor_gl_1k.jpg", logged)
		var size_m := 0.0
		for e in parsed["files"]:
			if e["asset"] == asset:
				size_m = float(e["physical_size_m"])
		if size_m <= 0.0:
			_fail("%s: no physical_size_m logged for %s" % [path, asset])
		else:
			var want := 1.0 / size_m
			for i in 3:
				if abs(m.uv1_scale[i] - want) > 0.001:
					_fail("%s: uv1_scale[%d]=%f, expected 1/%.2f m = %f" % [path, i, m.uv1_scale[i], size_m, want])
		if m.uv1_triplanar:
			_fail("%s: triplanar on; kit UVs are authored in metres" % path)
		print("checked ", path)



exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'C:\\Users\\Disaster Recovery 4\\.codex\\skills\\code-review\\SKILL.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 203ms:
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

codex
I’m using the code-review skill for this independent review. I’ll split the geometry and material checks into focused read-only reviews while I test provenance and checker controls. The final report will use the prompt’s BLOCKING/NOTE format.

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$n=0; Get-Content -LiteralPath '"'client/assets/textures/textures-manifest.json' | ForEach-Object { "'$n++; '"'{0,4}: {1}' -f "'$n,$_ }; $n=0; Get-Content -LiteralPath '"'tools/check_textures.py' | ForEach-Object { "'$n++; '"'{0,4}: {1}' -f "'$n,$_ }; $n=0; Get-Content -LiteralPath '"'client/assets/ASSET_LOG.md' | ForEach-Object { "'$n++; '"'{0,4}: {1}' -f "'$n,$_ }; python -B tools/check_textures.py' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'tools/build_room_kit.py'; Get-Content -LiteralPath 'tools/build_equipment.py'; Get-Content -LiteralPath 'client/assets/kit/kit-manifest.json'; Get-Content -LiteralPath 'client/assets/equipment/equipment-manifest.json'; Get-Content -LiteralPath 'client/assets/theme/hud_theme.tres'; Get-Content -LiteralPath 'client/assets/environment/training_room_env.tres'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 222ms:
"""Builds the modular room kit (Phase 5, UNI-2952) headless in Blender and exports one .glb per piece.

Run:  blender --background --python tools/build_room_kit.py -- <out dir>
Every piece is modelled from primitives here, so its source is this script and its licence is the project's own.
Grid: 2 m modules, 3 m wall height. Origin of every piece sits at floor level, centred on its footprint.
Writes <out dir>/kit-manifest.json (name, size, triangle count, sha256 of the file) for the asset log and the budget check.
UVs: every face is projected along its dominant axis in WORLD METRES (1 UV unit = 1 m), so a material's uv1_scale is
simply 1 / texture physical size and tiles stay true to scale on every piece.
"""
import bpy
import bmesh
import hashlib
import json
import os
import sys

OUT = os.path.abspath(sys.argv[sys.argv.index("--") + 1]) if "--" in sys.argv else os.path.abspath("kit")
MODULE, HEIGHT, THICK = 2.0, 3.0, 0.15


def clear():
    bpy.ops.object.select_all(action="SELECT")
    bpy.ops.object.delete()


def box(name, size, center):
    bm = bmesh.new()
    bmesh.ops.create_cube(bm, size=1.0)
    for v in bm.verts:
        v.co.x *= size[0]
        v.co.y *= size[1]
        v.co.z *= size[2]
        v.co += __import__("mathutils").Vector(center)
    mesh = bpy.data.meshes.new(name)
    bm.to_mesh(mesh)
    bm.free()
    obj = bpy.data.objects.new(name, mesh)
    bpy.context.collection.objects.link(obj)
    return obj


def uv_metres(obj):
    """Box-project UVs in world metres: a face facing +-Z gets (x, y), +-Y gets (x, z), +-X gets (y, z)."""
    bm = bmesh.new()
    bm.from_mesh(obj.data)
    uv = bm.loops.layers.uv.verify()
    for face in bm.faces:
        n = face.normal
        ax = max(range(3), key=lambda i: abs(n[i]))
        for loop in face.loops:
            co = loop.vert.co
            if ax == 2:
                loop[uv].uv = (co.x, co.y)
            elif ax == 1:
                loop[uv].uv = (co.x, co.z)
            else:
                loop[uv].uv = (co.y, co.z)
    bm.to_mesh(obj.data)
    bm.free()


def join(name, parts):
    bpy.ops.object.select_all(action="DESELECT")
    for p in parts:
        p.select_set(True)
    bpy.context.view_layer.objects.active = parts[0]
    bpy.ops.object.join()
    obj = bpy.context.active_object
    obj.name = name
    return obj


PIECES = {
    "floor_2x2": lambda: [box("floor", (MODULE, MODULE, THICK), (0, 0, -THICK / 2))],
    "ceiling_2x2": lambda: [box("ceiling", (MODULE, MODULE, THICK), (0, 0, HEIGHT + THICK / 2))],
    "wall_2": lambda: [box("wall", (MODULE, THICK, HEIGHT), (0, 0, HEIGHT / 2))],
    "wall_door_2": lambda: [
        box("jamb_l", (0.5, THICK, HEIGHT), (-0.75, 0, HEIGHT / 2)),
        box("jamb_r", (0.5, THICK, HEIGHT), (0.75, 0, HEIGHT / 2)),
        box("lintel", (1.0, THICK, HEIGHT - 2.1), (0, 0, 2.1 + (HEIGHT - 2.1) / 2)),
    ],
    "corner_post": lambda: [box("post", (THICK * 2, THICK * 2, HEIGHT), (0, 0, HEIGHT / 2))],
}


def main():
    os.makedirs(OUT, exist_ok=True)
    manifest = []
    for name, build in PIECES.items():
        clear()
        obj = join(name, build())
        bpy.context.view_layer.objects.active = obj
        bpy.ops.object.mode_set(mode="EDIT")
        bpy.ops.mesh.select_all(action="SELECT")
        bpy.ops.mesh.remove_doubles()
        bpy.ops.mesh.quads_convert_to_tris()
        bpy.ops.object.mode_set(mode="OBJECT")
        uv_metres(obj)
        path = os.path.join(OUT, name + ".glb")
        bpy.ops.export_scene.gltf(filepath=path, export_format="GLB", use_selection=False)
        with open(path, "rb") as f:
            digest = hashlib.sha256(f.read()).hexdigest()
        manifest.append({"name": name, "file": name + ".glb", "triangles": len(obj.data.polygons), "dimensions_m": [round(d, 3) for d in obj.dimensions],
                         "sha256": digest, "source": "tools/build_room_kit.py (modelled from primitives, UVs in world metres)", "licence": "project-owned, no third-party content"})
    with open(os.path.join(OUT, "kit-manifest.json"), "w", encoding="utf-8") as f:
        json.dump({"blender": bpy.app.version_string, "pieces": manifest}, f, indent=2)
    print("KIT BUILT:", len(manifest), "pieces,", sum(p["triangles"] for p in manifest), "triangles")


main()
"""Builds the core training-equipment props (Phase 5, UNI-2952) headless in Blender, one .glb each.

Run:  blender --background --python tools/build_equipment.py -- <out dir>
Simple low-poly stand-ins modelled from primitives in this script (source: this script, licence: project-owned).
Origin sits at floor level, centred. Writes <out dir>/equipment-manifest.json.
"""
import bpy
import bmesh
import hashlib
import json
import math
import os
import sys
from mathutils import Matrix, Vector

OUT = os.path.abspath(sys.argv[sys.argv.index("--") + 1]) if "--" in sys.argv else os.path.abspath("equipment")


def clear():
    bpy.ops.object.select_all(action="SELECT")
    bpy.ops.object.delete()


def make(name, build):
    bm = bmesh.new()
    build(bm)
    mesh = bpy.data.meshes.new(name)
    bm.to_mesh(mesh)
    bm.free()
    obj = bpy.data.objects.new(name, mesh)
    bpy.context.collection.objects.link(obj)
    return obj


def box(bm, size, center):
    bmesh.ops.create_cube(bm, size=1.0, matrix=Matrix.Translation(center) @ Matrix.Diagonal((*size, 1.0)))


def cylinder(bm, radius, depth, center, segments=12):
    bmesh.ops.create_cone(bm, cap_ends=True, segments=segments, radius1=radius, radius2=radius, depth=depth,
                          matrix=Matrix.Translation(center))


def air_mover(bm):  # snail-shell blower on the floor
    cylinder(bm, 0.22, 0.30, Vector((0, 0, 0.25)))
    box(bm, (0.30, 0.20, 0.18), Vector((0.25, 0, 0.18)))
    box(bm, (0.08, 0.40, 0.05), Vector((0, 0, 0.025)))


def dehumidifier(bm):  # upright box with a top handle
    box(bm, (0.40, 0.30, 0.65), Vector((0, 0, 0.325)))
    box(bm, (0.25, 0.04, 0.04), Vector((0, 0, 0.69)))


def moisture_meter(bm):  # hand-held meter lying flat
    box(bm, (0.07, 0.16, 0.025), Vector((0, 0, 0.0125)))
    box(bm, (0.01, 0.01, 0.06), Vector((0.015, 0.085, 0.03)))
    box(bm, (0.01, 0.01, 0.06), Vector((-0.015, 0.085, 0.03)))


PIECES = {"air_mover": air_mover, "dehumidifier": dehumidifier, "moisture_meter": moisture_meter}


def main():
    os.makedirs(OUT, exist_ok=True)
    manifest = []
    for name, build in PIECES.items():
        clear()
        obj = make(name, build)
        bpy.context.view_layer.objects.active = obj
        obj.select_set(True)
        bpy.ops.object.mode_set(mode="EDIT")
        bpy.ops.mesh.select_all(action="SELECT")
        bpy.ops.mesh.quads_convert_to_tris()
        bpy.ops.object.mode_set(mode="OBJECT")
        path = os.path.join(OUT, name + ".glb")
        bpy.ops.export_scene.gltf(filepath=path, export_format="GLB")
        with open(path, "rb") as f:
            digest = hashlib.sha256(f.read()).hexdigest()
        manifest.append({"name": name, "file": name + ".glb", "triangles": len(obj.data.polygons),
                         "dimensions_m": [round(d, 3) for d in obj.dimensions], "sha256": digest,
                         "source": "tools/build_equipment.py (modelled from primitives)", "licence": "project-owned, no third-party content"})
    with open(os.path.join(OUT, "equipment-manifest.json"), "w", encoding="utf-8") as f:
        json.dump({"blender": bpy.app.version_string, "pieces": manifest}, f, indent=2)
    print("EQUIPMENT BUILT:", len(manifest), "pieces,", sum(p["triangles"] for p in manifest), "triangles")


main()
{
  "blender": "4.5.10 LTS",
  "pieces": [
    {
      "name": "floor_2x2",
      "file": "floor_2x2.glb",
      "triangles": 12,
      "dimensions_m": [
        2.0,
        2.0,
        0.15
      ],
      "sha256": "2400f39fc767477cea74905d33e2728cbed8286fb6bd1f5e129dca142a9cf785",
      "source": "tools/build_room_kit.py (modelled from primitives, UVs in world metres)",
      "licence": "project-owned, no third-party content"
    },
    {
      "name": "ceiling_2x2",
      "file": "ceiling_2x2.glb",
      "triangles": 12,
      "dimensions_m": [
        2.0,
        2.0,
        0.15
      ],
      "sha256": "2d179fd96f0a99f5c82669e5572f31d2d345eeb92593bb0cf43a6ee2b6f9c446",
      "source": "tools/build_room_kit.py (modelled from primitives, UVs in world metres)",
      "licence": "project-owned, no third-party content"
    },
    {
      "name": "wall_2",
      "file": "wall_2.glb",
      "triangles": 12,
      "dimensions_m": [
        2.0,
        0.15,
        3.0
      ],
      "sha256": "9c768c0469556689e744c53ec89475b41178649bcdc52a96e65a2692f18faf7c",
      "source": "tools/build_room_kit.py (modelled from primitives, UVs in world metres)",
      "licence": "project-owned, no third-party content"
    },
    {
      "name": "wall_door_2",
      "file": "wall_door_2.glb",
      "triangles": 36,
      "dimensions_m": [
        2.0,
        0.15,
        3.0
      ],
      "sha256": "5f48e73664c78619f33a5f8fa6d36aeae5b9382215360224a63417704964e84f",
      "source": "tools/build_room_kit.py (modelled from primitives, UVs in world metres)",
      "licence": "project-owned, no third-party content"
    },
    {
      "name": "corner_post",
      "file": "corner_post.glb",
      "triangles": 12,
      "dimensions_m": [
        0.3,
        0.3,
        3.0
      ],
      "sha256": "e64dc93f6da305ef9cf24c0e95f0ac537f650fd95b42f8a1df0e818100ae1189",
      "source": "tools/build_room_kit.py (modelled from primitives, UVs in world metres)",
      "licence": "project-owned, no third-party content"
    }
  ]
}
{
  "blender": "4.5.10 LTS",
  "pieces": [
    {
      "name": "air_mover",
      "file": "air_mover.glb",
      "triangles": 68,
      "dimensions_m": [
        0.62,
        0.44,
        0.4
      ],
      "sha256": "ad30994c15d5e7c3304a672dc095ffd0037e18ff2e2616de441380c5509db3d8",
      "source": "tools/build_equipment.py (modelled from primitives)",
      "licence": "project-owned, no third-party content"
    },
    {
      "name": "dehumidifier",
      "file": "dehumidifier.glb",
      "triangles": 24,
      "dimensions_m": [
        0.4,
        0.3,
        0.71
      ],
      "sha256": "d188f3bd48ac92230c5ab2c1c35d50b86f6e31fe348c019a080fac6812cd85b4",
      "source": "tools/build_equipment.py (modelled from primitives)",
      "licence": "project-owned, no third-party content"
    },
    {
      "name": "moisture_meter",
      "file": "moisture_meter.glb",
      "triangles": 36,
      "dimensions_m": [
        0.07,
        0.17,
        0.06
      ],
      "sha256": "5643fd2b81ab5d8fe815fc4a6207cbfc183f7dda52fb5c4b0f6373fcafbe356d",
      "source": "tools/build_equipment.py (modelled from primitives)",
      "licence": "project-owned, no third-party content"
    }
  ]
}
[gd_resource type="Theme" load_steps=3 format=3]

[sub_resource type="StyleBoxFlat" id="panel"]
bg_color = Color(0.09, 0.11, 0.14, 0.92)
border_width_left = 2
border_width_top = 2
border_width_right = 2
border_width_bottom = 2
border_color = Color(0.25, 0.55, 0.75, 1)
corner_radius_top_left = 4
corner_radius_top_right = 4
corner_radius_bottom_right = 4
corner_radius_bottom_left = 4
content_margin_left = 12.0
content_margin_top = 8.0
content_margin_right = 12.0
content_margin_bottom = 8.0

[sub_resource type="StyleBoxFlat" id="button"]
bg_color = Color(0.16, 0.38, 0.55, 1)
corner_radius_top_left = 4
corner_radius_top_right = 4
corner_radius_bottom_right = 4
corner_radius_bottom_left = 4
content_margin_left = 14.0
content_margin_top = 6.0
content_margin_right = 14.0
content_margin_bottom = 6.0

[resource]
default_font_size = 18
Label/colors/font_color = Color(0.92, 0.95, 0.98, 1)
Button/colors/font_color = Color(1, 1, 1, 1)
Button/styles/normal = SubResource("button")
PanelContainer/styles/panel = SubResource("panel")
[gd_resource type="Environment" format=3]

[resource]
background_mode = 1
background_color = Color(0.55, 0.62, 0.70, 1)
ambient_light_source = 2
ambient_light_color = Color(0.85, 0.88, 0.92, 1)
ambient_light_energy = 0.8
tonemap_mode = 2

 exited 1 in 12823ms:
   1: {
   2:   "provider": "Poly Haven",
   3:   "licence": "CC0 1.0 (https://polyhaven.com/license)",
   4:   "resolution": "1k",
   5:   "format": "jpg",
   6:   "note": "md5 values come from https://api.polyhaven.com/files/<asset>; tools/check_textures.py re-fetches them live and compares against the local files. Founder OK per file: pending (presented in HANDOFF, session 5).",
   7:   "files": [
   8:     {"file": "anti_slip_concrete_diff_1k.jpg", "asset": "anti_slip_concrete", "map": "Diffuse", "physical_size_m": 2.5, "authors": "Charlotte Baglioni", "licence": "CC0 1.0", "source": "https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/anti_slip_concrete/anti_slip_concrete_diff_1k.jpg", "bytes": 1059399, "md5": "14c4c298c0f3d466ce7f5732e5ae190b", "sha256": "d3ec34d5eea2fe9cba9e9e11787488c49be6610dd8a07460ad310960eac60f24", "founder_ok": "pending"},
   9:     {"file": "anti_slip_concrete_nor_gl_1k.jpg", "asset": "anti_slip_concrete", "map": "nor_gl", "physical_size_m": 2.5, "authors": "Charlotte Baglioni", "licence": "CC0 1.0", "source": "https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/anti_slip_concrete/anti_slip_concrete_nor_gl_1k.jpg", "bytes": 973425, "md5": "3c55f6f198e75dd6fcb20c4e2e10f9cc", "sha256": "ec6cf4d4535c873b549fd5ec501ac48bfab3dbb72cc4953ee8f134aa8f02c521", "founder_ok": "pending"},
  10:     {"file": "anti_slip_concrete_arm_1k.jpg", "asset": "anti_slip_concrete", "map": "arm", "physical_size_m": 2.5, "authors": "Charlotte Baglioni", "licence": "CC0 1.0", "source": "https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/anti_slip_concrete/anti_slip_concrete_arm_1k.jpg", "bytes": 604707, "md5": "a3a3f9ff75cd5bc38af11d74b04d490e", "sha256": "478e222f9e83d36f8b7471c37681bafc48e3f7eb17e5a7a9f9629bfe2a93d72f", "founder_ok": "pending"},
  11:     {"file": "beige_wall_001_diff_1k.jpg", "asset": "beige_wall_001", "map": "Diffuse", "physical_size_m": 3.0, "authors": "Dimitrios Savva (photography), Rico Cilliers (processing)", "licence": "CC0 1.0", "source": "https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/beige_wall_001/beige_wall_001_diff_1k.jpg", "bytes": 33074, "md5": "a99610d7d72ec6fb20ae991ad69b3eb7", "sha256": "72104704d0b9bd3713c5f6238971252b63eccf6e61263059c674caa8f3d0fa6d", "founder_ok": "pending"},
  12:     {"file": "beige_wall_001_nor_gl_1k.jpg", "asset": "beige_wall_001", "map": "nor_gl", "physical_size_m": 3.0, "authors": "Dimitrios Savva (photography), Rico Cilliers (processing)", "licence": "CC0 1.0", "source": "https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/beige_wall_001/beige_wall_001_nor_gl_1k.jpg", "bytes": 153434, "md5": "2f5fc5b63c425b359089468f4d719ef5", "sha256": "cec747be50f91da0693986080b6f59ef868d53cb2ab7d577982165ece63ed75e", "founder_ok": "pending"},
  13:     {"file": "beige_wall_001_arm_1k.jpg", "asset": "beige_wall_001", "map": "arm", "physical_size_m": 3.0, "authors": "Dimitrios Savva (photography), Rico Cilliers (processing)", "licence": "CC0 1.0", "source": "https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/beige_wall_001/beige_wall_001_arm_1k.jpg", "bytes": 87358, "md5": "665a2f0a2669e423ecdab3719a396739", "sha256": "2382c7cccde8baedb61830a3c61264c5567aca4fbf825425fcc0544d40323f3d", "founder_ok": "pending"}
  14:   ]
  15: }
   1: """Texture provenance and budget check (Phase 5, UNI-2952).
   2: 
   3: Every file under client/assets/textures must be listed in textures-manifest.json. For each listed file:
   4: the local md5 must equal the manifest md5 AND the md5 Poly Haven publishes live for that asset/map/1k/jpg;
   5: the licence must be CC0 1.0; the source URL must be the polyhaven.org download URL. Total bytes must stay
   6: under 2 GB (BRIEF: under 2 GB textures resident).
   7: 
   8: Exit 0 = every check passed. Exit 1 = a check failed. Exit 2 = a check could not run (network), which is
   9: NOT a pass. Nothing here is a judgement about the images; it is a provenance ledger with teeth.
  10: """
  11: import hashlib
  12: import json
  13: import os
  14: import sys
  15: import urllib.request
  16: 
  17: ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
  18: TEX = os.path.join(ROOT, "client", "assets", "textures")
  19: MANIFEST = os.path.join(TEX, "textures-manifest.json")
  20: BUDGET = 2 * 1024 ** 3
  21: API = "https://api.polyhaven.com/files/"
  22: 
  23: 
  24: def md5(path):
  25:     h = hashlib.md5()
  26:     with open(path, "rb") as f:
  27:         for chunk in iter(lambda: f.read(1 << 20), b""):
  28:             h.update(chunk)
  29:     return h.hexdigest()
  30: 
  31: 
  32: def published(asset, cache):
  33:     if asset not in cache:
  34:         # Poly Haven's API answers 403 to Python's default User-Agent; identify the tool instead.
  35:         req = urllib.request.Request(API + asset, headers={"User-Agent": "restoration-world-check-textures/1.0"})
  36:         with urllib.request.urlopen(req, timeout=30) as r:
  37:             cache[asset] = json.load(r)
  38:     return cache[asset]
  39: 
  40: 
  41: def main():
  42:     problems, unproven = [], []
  43:     with open(MANIFEST, encoding="utf-8") as f:
  44:         manifest = json.load(f)
  45:     listed = {e["file"]: e for e in manifest["files"]}
  46:     on_disk = sorted(n for n in os.listdir(TEX) if n != os.path.basename(MANIFEST) and not n.endswith(".import"))
  47:     for name in on_disk:
  48:         if name not in listed:
  49:             problems.append(f"{name}: on disk but not in the manifest (no source, no licence)")
  50:     for name in listed:
  51:         if name not in on_disk:
  52:             problems.append(f"{name}: in the manifest but missing on disk")
  53:     total = 0
  54:     cache = {}
  55:     for name, e in listed.items():
  56:         path = os.path.join(TEX, name)
  57:         if not os.path.exists(path):
  58:             continue
  59:         size = os.path.getsize(path)
  60:         total += size
  61:         if size != e["bytes"]:
  62:             problems.append(f"{name}: size {size} != manifest {e['bytes']}")
  63:         local = md5(path)
  64:         if local != e["md5"]:
  65:             problems.append(f"{name}: local md5 {local} != manifest {e['md5']}")
  66:         if e.get("licence") != "CC0 1.0":
  67:             problems.append(f"{name}: licence is {e.get('licence')!r}, not CC0 1.0")
  68:         if not str(e.get("source", "")).startswith("https://dl.polyhaven.org/"):
  69:             problems.append(f"{name}: source is not a polyhaven.org download URL")
  70:         try:
  71:             info = published(e["asset"], cache)
  72:             pub = info[e["map"]]["1k"]["jpg"]
  73:             if pub["md5"] != local:
  74:                 problems.append(f"{name}: publisher md5 {pub['md5']} != local {local}")
  75:             if pub["url"] != e["source"]:
  76:                 problems.append(f"{name}: publisher URL {pub['url']} != manifest source")
  77:         except Exception as ex:  # network or shape: cannot prove, so say so
  78:             unproven.append(f"{name}: publisher check could not run ({type(ex).__name__}: {ex})")
  79:     if total >= BUDGET:
  80:         problems.append(f"textures total {total} bytes, budget {BUDGET}")
  81:     print(f"TEXTURES: {len(listed)} listed, {len(on_disk)} on disk, {total} bytes (budget {BUDGET})")
  82:     for p in problems:
  83:         print("FAIL:", p)
  84:     for u in unproven:
  85:         print("UNPROVEN:", u)
  86:     if problems:
  87:         print("TEXTURE CHECK: FAIL")
  88:         return 1
  89:     if unproven:
  90:         print("TEXTURE CHECK: UNPROVEN")
  91:         return 2
  92:     print("TEXTURE CHECK: PASS")
  93:     return 0
  94: 
  95: 
  96: if __name__ == "__main__":
  97:     sys.exit(main())
   1: # Asset log (Phase 5, UNI-2952)
   2: 
   3: Every asset: source, licence, spend. Brief decision 13: free inference only, no overage, no metered or rented compute. Nothing here cost money.
   4: 
   5: | Asset | Source | Licence | Check |
   6: |---|---|---|---|
   7: | client/assets/kit/*.glb (5 room-kit pieces) | tools/build_room_kit.py, Blender 4.5, primitives | project-owned, no third-party content | kit-manifest.json: triangles, sha256 |
   8: | client/assets/equipment/*.glb (air mover, dehumidifier, moisture meter) | tools/build_equipment.py, Blender 4.5, primitives | project-owned, no third-party content | equipment-manifest.json: triangles, sha256 |
   9: | client/assets/theme/hud_theme.tres | written by hand | project-owned | loads as Theme in headless Godot |
  10: | client/assets/environment/training_room_env.tres | written by hand | project-owned | loads as Environment in headless Godot |
  11: 
  12: | client/assets/textures/anti_slip_concrete_{diff,nor_gl,arm}_1k.jpg | Poly Haven asset `anti_slip_concrete` (Charlotte Baglioni), 1k jpg, https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/anti_slip_concrete/ | CC0 1.0 | textures-manifest.json: md5 equals the publisher's live md5 (tools/check_textures.py), sha256, bytes; physical size 2.5 m |
  13: | client/assets/textures/beige_wall_001_{diff,nor_gl,arm}_1k.jpg | Poly Haven asset `beige_wall_001` (Dimitrios Savva photography, Rico Cilliers processing), 1k jpg, https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/beige_wall_001/ | CC0 1.0 | same check; physical size 3 m |
  14: | client/assets/materials/concrete_floor.tres, beige_wall.tres | written by hand (ORMMaterial3D: albedo = diff, ORM = arm, normal = nor_gl, uv1_scale = 1 / physical size) | project-owned; textures as above | client/harness/material_audit.gd in headless Godot: slots, 1024 px, GL normal, UV scale; `-- --control` proves a broken material is caught |
  15: 
  16: Totals: 8 meshes, 212 triangles (budget under 150,000 on screen); 6 textures, 2,911,397 bytes (budget under 2 GB).
  17: 
  18: gltf-transform 4.5.1 `optimize` was run on all 8 meshes (compression off, no textures yet). It saved 0 to 4 bytes per file, so the originals stay. Re-run it once textures exist.
  19: 
  20: Session 5: the five kit meshes were rebuilt with UVs in world metres (1 UV unit = 1 m, tools/build_room_kit.py `uv_metres`), so one material tiles true to scale on every piece. gltf-transform `optimize` (compression off) re-run on the rebuilt kit saved 48 to 52 bytes per file; the originals stay. Textures are not embedded in the .glb files: Godot materials reference the six shared jpg files once, so nothing is duplicated per mesh.
  21: 
  22: Founder OK per texture file: PENDING. The six files were present on disk when session 5 started (downloaded 11 Oct 19:11-19:12, no record of who or why); their bytes match Poly Haven's published md5, CC0, no spend. Each is listed in textures-manifest.json with `founder_ok: pending` until the founder says yes or no per file.
  23: 
  24: Not done yet: founder OK per texture file (see above); applying the materials to kit pieces in a scene (no scene uses the kit until L1); equipment from "included free inference" (these props are procedural stand-ins).
TEXTURES: 6 listed, 6 on disk, 2911397 bytes (budget 2147483648)
UNPROVEN: anti_slip_concrete_diff_1k.jpg: publisher check could not run (URLError: <urlopen error [WinError 10061] No connection could be made because the target machine actively refused it>)
UNPROVEN: anti_slip_concrete_nor_gl_1k.jpg: publisher check could not run (URLError: <urlopen error [WinError 10061] No connection could be made because the target machine actively refused it>)
UNPROVEN: anti_slip_concrete_arm_1k.jpg: publisher check could not run (URLError: <urlopen error [WinError 10061] No connection could be made because the target machine actively refused it>)
UNPROVEN: beige_wall_001_diff_1k.jpg: publisher check could not run (URLError: <urlopen error [WinError 10061] No connection could be made because the target machine actively refused it>)
UNPROVEN: beige_wall_001_nor_gl_1k.jpg: publisher check could not run (URLError: <urlopen error [WinError 10061] No connection could be made because the target machine actively refused it>)
UNPROVEN: beige_wall_001_arm_1k.jpg: publisher check could not run (URLError: <urlopen error [WinError 10061] No connection could be made because the target machine actively refused it>)
TEXTURE CHECK: UNPROVEN

web search: 
web search: https://api.polyhaven.com/files/anti_slip_concrete
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "& 'C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe' --help" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
import contextlib, copy, hashlib, io, json, pathlib, runpy, urllib.error
ns=runpy.run_path('tools/check_textures.py',run_name='review')
fn=ns['main']; g=fn.__globals__
manifest=json.loads(pathlib.Path(g['MANIFEST']).read_text())
pub={}
for e in manifest['files']:
    raw=pathlib.Path(g['TEX'],e['file']).read_bytes()
    print('LOCAL',e['file'],'md5',hashlib.md5(raw).hexdigest()==e['md5'],'sha256',hashlib.sha256(raw).hexdigest()==e['sha256'],'bytes',len(raw)==e['bytes'])
    pub.setdefault(e['asset'],{}).setdefault(e['map'],{}).setdefault('1k',{})['jpg']={'md5':e['md5'],'url':e['source']}
original_published=g['published']; original_load=g['json'].load; original_listdir=g['os'].listdir; original_md5=g['md5']
def test(label, published=None, manifest_override=None, disk_extra=None, digest_override=None):
    g['published']=published or (lambda asset,cache:pub[asset])
    g['json'].load= (lambda stream:copy.deepcopy(manifest_override)) if manifest_override is not None else original_load
    g['os'].listdir= (lambda path:original_listdir(path)+disk_extra) if disk_extra else original_listdir
    g['md5']=digest_override or original_md5
    out=io.StringIO()
    try:
        with contextlib.redirect_stdout(out): result=fn()
        lines=[line for line in out.getvalue().splitlines() if line.startswith(('FAIL:','UNPROVEN:','TEXTURE CHECK:'))]
        print(label,'exit',result,'details',lines)
    finally:
        g['published']=original_published;g['json'].load=original_load;g['os'].listdir=original_listdir;g['md5']=original_md5
for label,exception in [('http403',urllib.error.HTTPError('https://api.polyhaven.com',403,'Forbidden',None,None)),('timeout',TimeoutError('control timeout'))]:
    def fail(asset,cache,exception=exception):raise exception
    test(label,published=fail)
test('changed_API_shape',published=lambda asset,cache:{})
test('stray_jpg',disk_extra=['unlogged.jpg'])
test('unlogged_jpg_import',disk_extra=['unlogged.jpg.import'])
test('swapped_or_reencoded_bytes',digest_override=lambda path:'0'*32)
bad=copy.deepcopy(manifest)
for e in bad['files']:e.pop('authors');e['sha256']='0'*64;e['physical_size_m']=999;e['founder_ok']='approved'
test('missing_authors_wrong_sha_size_approval',manifest_override=bad)
test('duplicate_manifest_entry',manifest_override={**manifest,'files':manifest['files']+[dict(manifest['files'][0],licence='unknown')]})
'@ | python -B -" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 736ms:
LOCAL anti_slip_concrete_diff_1k.jpg md5 True sha256 True bytes True
LOCAL anti_slip_concrete_nor_gl_1k.jpg md5 True sha256 True bytes True
LOCAL anti_slip_concrete_arm_1k.jpg md5 True sha256 True bytes True
LOCAL beige_wall_001_diff_1k.jpg md5 True sha256 True bytes True
LOCAL beige_wall_001_nor_gl_1k.jpg md5 True sha256 True bytes True
LOCAL beige_wall_001_arm_1k.jpg md5 True sha256 True bytes True
http403 exit 2 details ['UNPROVEN: anti_slip_concrete_diff_1k.jpg: publisher check could not run (HTTPError: HTTP Error 403: Forbidden)', 'UNPROVEN: anti_slip_concrete_nor_gl_1k.jpg: publisher check could not run (HTTPError: HTTP Error 403: Forbidden)', 'UNPROVEN: anti_slip_concrete_arm_1k.jpg: publisher check could not run (HTTPError: HTTP Error 403: Forbidden)', 'UNPROVEN: beige_wall_001_diff_1k.jpg: publisher check could not run (HTTPError: HTTP Error 403: Forbidden)', 'UNPROVEN: beige_wall_001_nor_gl_1k.jpg: publisher check could not run (HTTPError: HTTP Error 403: Forbidden)', 'UNPROVEN: beige_wall_001_arm_1k.jpg: publisher check could not run (HTTPError: HTTP Error 403: Forbidden)', 'TEXTURE CHECK: UNPROVEN']
timeout exit 2 details ['UNPROVEN: anti_slip_concrete_diff_1k.jpg: publisher check could not run (TimeoutError: control timeout)', 'UNPROVEN: anti_slip_concrete_nor_gl_1k.jpg: publisher check could not run (TimeoutError: control timeout)', 'UNPROVEN: anti_slip_concrete_arm_1k.jpg: publisher check could not run (TimeoutError: control timeout)', 'UNPROVEN: beige_wall_001_diff_1k.jpg: publisher check could not run (TimeoutError: control timeout)', 'UNPROVEN: beige_wall_001_nor_gl_1k.jpg: publisher check could not run (TimeoutError: control timeout)', 'UNPROVEN: beige_wall_001_arm_1k.jpg: publisher check could not run (TimeoutError: control timeout)', 'TEXTURE CHECK: UNPROVEN']
changed_API_shape exit 2 details ["UNPROVEN: anti_slip_concrete_diff_1k.jpg: publisher check could not run (KeyError: 'Diffuse')", "UNPROVEN: anti_slip_concrete_nor_gl_1k.jpg: publisher check could not run (KeyError: 'nor_gl')", "UNPROVEN: anti_slip_concrete_arm_1k.jpg: publisher check could not run (KeyError: 'arm')", "UNPROVEN: beige_wall_001_diff_1k.jpg: publisher check could not run (KeyError: 'Diffuse')", "UNPROVEN: beige_wall_001_nor_gl_1k.jpg: publisher check could not run (KeyError: 'nor_gl')", "UNPROVEN: beige_wall_001_arm_1k.jpg: publisher check could not run (KeyError: 'arm')", 'TEXTURE CHECK: UNPROVEN']
stray_jpg exit 1 details ['FAIL: unlogged.jpg: on disk but not in the manifest (no source, no licence)', 'TEXTURE CHECK: FAIL']
unlogged_jpg_import exit 0 details ['TEXTURE CHECK: PASS']
swapped_or_reencoded_bytes exit 1 details ['FAIL: anti_slip_concrete_diff_1k.jpg: local md5 00000000000000000000000000000000 != manifest 14c4c298c0f3d466ce7f5732e5ae190b', 'FAIL: anti_slip_concrete_diff_1k.jpg: publisher md5 14c4c298c0f3d466ce7f5732e5ae190b != local 00000000000000000000000000000000', 'FAIL: anti_slip_concrete_nor_gl_1k.jpg: local md5 00000000000000000000000000000000 != manifest 3c55f6f198e75dd6fcb20c4e2e10f9cc', 'FAIL: anti_slip_concrete_nor_gl_1k.jpg: publisher md5 3c55f6f198e75dd6fcb20c4e2e10f9cc != local 00000000000000000000000000000000', 'FAIL: anti_slip_concrete_arm_1k.jpg: local md5 00000000000000000000000000000000 != manifest a3a3f9ff75cd5bc38af11d74b04d490e', 'FAIL: anti_slip_concrete_arm_1k.jpg: publisher md5 a3a3f9ff75cd5bc38af11d74b04d490e != local 00000000000000000000000000000000', 'FAIL: beige_wall_001_diff_1k.jpg: local md5 00000000000000000000000000000000 != manifest a99610d7d72ec6fb20ae991ad69b3eb7', 'FAIL: beige_wall_001_diff_1k.jpg: publisher md5 a99610d7d72ec6fb20ae991ad69b3eb7 != local 00000000000000000000000000000000', 'FAIL: beige_wall_001_nor_gl_1k.jpg: local md5 00000000000000000000000000000000 != manifest 2f5fc5b63c425b359089468f4d719ef5', 'FAIL: beige_wall_001_nor_gl_1k.jpg: publisher md5 2f5fc5b63c425b359089468f4d719ef5 != local 00000000000000000000000000000000', 'FAIL: beige_wall_001_arm_1k.jpg: local md5 00000000000000000000000000000000 != manifest 665a2f0a2669e423ecdab3719a396739', 'FAIL: beige_wall_001_arm_1k.jpg: publisher md5 665a2f0a2669e423ecdab3719a396739 != local 00000000000000000000000000000000', 'TEXTURE CHECK: FAIL']
missing_authors_wrong_sha_size_approval exit 0 details ['TEXTURE CHECK: PASS']
duplicate_manifest_entry exit 1 details ["FAIL: anti_slip_concrete_diff_1k.jpg: licence is 'unknown', not CC0 1.0", 'TEXTURE CHECK: FAIL']

 succeeded in 826ms:
[38;5;39mGodot Engine[0m v4.7.2.stable.official.ed1daf0bf - [4mhttps://godotengine.org[0m
[90mFree and open source software under the terms of the MIT license.[0m
[90m(c) 2014-present Godot Engine contributors. (c) 2007-present Juan Linietsky, Ariel Manzur.[0m

[1;93mUsage:[0m
  C:\Users\Disaster Recovery 4\AppData\Local\Microsoft\WinGet\Packages\GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe\Godot_v4.7.2-stable_win64.exe [96m[options] [path to "project.godot" file][0m

[1;93mOption legend (this build = editor):[0m
  [1;92mR[0m  Available in editor builds, debug export templates and release export templates.
  [1;94mD[0m  Available in editor builds and debug export templates only.
  [1;93mX[0m  Only available in editor builds, and export templates compiled with `disable_path_overrides=false`.
  [1;91mE[0m  Only available in editor builds.

[1;93mGeneral options:[0m
  [92m-h, --help                        [1;92mR[0m  Display this help message.
  [92m--version                         [1;92mR[0m  Display the version string.
  [92m-v, --verbose                     [1;92mR[0m  Use verbose stdout mode.
  [92m--quiet                           [1;92mR[0m  Quiet mode, silences stdout messages. Errors are still displayed.
  [92m--no-header                       [1;92mR[0m  Do not print engine version and rendering driver/method header on startup.

[1;93mRun options:[0m
  [92m--, ++                            [1;92mR[0m  Separator for user-provided arguments. Following arguments are not used by the engine, but can be read from `OS.get_cmdline_user_args()`.
  [92m-e, --editor                      [1;91mE[0m  Start the editor instead of running the scene.
  [92m-p, --project-manager             [1;91mE[0m  Start the project manager, even if a project is auto-detected.
  [92m--recovery-mode                   [1;91mE[0m  Start the editor in recovery mode, which disables features that can typically cause startup crashes, such as tool scripts, editor plugins, GDExtension addons, and others.
  [92m--debug-server [95m<uri>[0m              [1;91mE[0m  Start the editor debug server (<protocol>://<host/IP>[:port], e.g. tcp://127.0.0.1:6007)
  [92m--dap-port [95m<port>[0m                 [1;91mE[0m  Use the specified port for the GDScript Debug Adapter Protocol. Recommended port range [1024, 49151].
  [92m--lsp-port [95m<port>[0m                 [1;91mE[0m  Use the specified port for the GDScript Language Server Protocol. Recommended port range [1024, 49151].
  [92m--quit                            [1;92mR[0m  Quit after the first iteration.
  [92m--quit-after [95m<int>[0m                [1;92mR[0m  Quit after the given number of iterations. Set to 0 to disable.
  [92m-l, --language [95m<locale>[0m           [1;92mR[0m  Use a specific locale (<locale> being a two-letter code).
  [92m--path [95m<directory>[0m                [1;93mX[0m  Path to a project (<directory> must contain a "project.godot" file).
  [92m--scene [95m<path>[0m                    [1;93mX[0m  Path or UID of a scene in the project that should be started.
  [92m--main-pack [95m<file>[0m                [1;93mX[0m  Path to a pack (.pck) file to load.
  [92m--render-thread [95m<mode>[0m            [1;92mR[0m  Render thread mode ("unsafe" [deprecated], "safe", "separate").
  [92m--remote-fs [95m<address>[0m             [1;94mD[0m  Remote filesystem (<host/IP>[:<port>] address).
  [92m--remote-fs-password [95m<password>[0m   [1;94mD[0m  Password for remote filesystem.
  [92m--audio-driver [95m<driver>[0m           [1;92mR[0m  Audio driver ["WASAPI", "Dummy"].
  [92m--display-driver [95m<driver>[0m         [1;92mR[0m  Display driver (and rendering driver) ["windows" ("vulkan", "d3d12", "opengl3", "opengl3_angle", "dummy"), "headless" ("dummy")].
  [92m--audio-output-latency [95m<ms>[0m       [1;92mR[0m  Override audio output latency in milliseconds (default is 15 ms).
  [92m                                   [0m  [90mLower values make sound playback more reactive but increase CPU usage, and may result in audio cracking if the CPU can't keep up.
  [92m--rendering-method [95m<renderer>[0m     [1;92mR[0m  Renderer name. Requires driver support.
  [92m--rendering-driver [95m<driver>[0m       [1;92mR[0m  Rendering driver (depends on display driver).
  [92m--gpu-index [95m<device_index>[0m        [1;92mR[0m  Use a specific GPU (only available on the Forward+/Mobile renderers; run with --verbose to get a list of available devices).
  [92m--text-driver [95m<driver>[0m            [1;92mR[0m  Text driver (used for font rendering, bidirectional support and shaping).
  [92m--tablet-driver [95m<driver>[0m          [1;92mR[0m  Pen tablet input driver.
  [92m--headless                        [1;92mR[0m  Enable headless mode (--display-driver headless --audio-driver Dummy). Useful for servers and with --script.
  [92m--log-file [95m<file>[0m                 [1;92mR[0m  Write output/error log to the specified path instead of the default location defined by the project.
  [92m                                   [0m  [90m<file> path should be absolute or relative to the project directory.
  [92m--write-movie [95m<file>[0m              [1;92mR[0m  Write a video to the specified path (usually with .avi or .png extension).
  [92m                                   [0m  [90m--fixed-fps is forced when enabled, but it can be used to change movie FPS.
  [92m                                   [0m  [90m--disable-vsync can speed up movie writing but makes interaction more difficult.
  [92m                                   [0m  [90m--quit-after can be used to specify the number of frames to write.

[1;93mDisplay options:[0m
  [92m-f, --fullscreen                  [1;92mR[0m  Request fullscreen mode.
  [92m-m, --maximized                   [1;92mR[0m  Request a maximized window.
  [92m-w, --windowed                    [1;92mR[0m  Request windowed mode.
  [92m-t, --always-on-top               [1;92mR[0m  Request an always-on-top window.
  [92m--resolution [95m<W>[0mx[95m<H>[0m              [1;92mR[0m  Request window resolution.
  [92m--position [95m<X>[0m,[95m<Y>[0m                [1;92mR[0m  Request window position.
  [92m--screen [95m<N>[0m                      [1;92mR[0m  Request window screen.
  [92m--single-window                   [1;92mR[0m  Use a single window (no separate subwindows).
  [92m--xr-mode [95m<mode>[0m                  [1;92mR[0m  Select XR (Extended Reality) mode ["default", "off", "on"].
  [92m--wid [95m<window_id>[0m                 [1;92mR[0m  Request parented to window.
  [92m--accessibility [95m<mode>[0m            [1;92mR[0m  Select accessibility mode ['auto' (when screen reader is running, default), 'always', 'disabled'].
  [92m--accessibility-driver [95m<driver>[0m   [1;92mR[0m  Select accessibility driver ['accesskit', 'dummy'].

[1;93mDebug options:[0m
  [92m-d, --debug                       [1;92mR[0m  Debug (local stdout debugger).
  [92m-b, --breakpoints                 [1;92mR[0m  Breakpoint list as source::line comma-separated pairs, no spaces (use %%20 instead).
  [92m--ignore-error-breaks             [1;92mR[0m  If debugger is connected, prevents sending error breakpoints.
  [92m--profiling                       [1;92mR[0m  Enable profiling in the script debugger.
  [92m--gpu-profile                     [1;92mR[0m  Show a GPU profile of the tasks that took the most time during frame rendering.
  [92m--gpu-validation                  [1;92mR[0m  Enable graphics API validation layers for debugging.
  [92m--gpu-abort                       [1;94mD[0m  Abort on graphics API usage errors (usually validation layer errors). May help see the problem if your system freezes.
  [92m--generate-spirv-debug-info       [1;92mR[0m  Generate SPIR-V debug information (Vulkan only). This allows source-level shader debugging with RenderDoc.
  [92m--extra-gpu-memory-tracking       [1;92mR[0m  Enables additional memory tracking (see class reference for `RenderingDevice.get_driver_and_device_memory_report()` and linked methods). Currently only implemented for Vulkan. Enabling this feature may cause crashes on some systems due to buggy drivers or bugs in the Vulkan Loader. See https://github.com/godotengine/godot/issues/95967
  [92m--accurate-breadcrumbs            [1;92mR[0m  Force barriers between breadcrumbs. Useful for narrowing down a command causing GPU resets. Currently only implemented for Vulkan.
  [92m--remote-debug [95m<uri>[0m              [1;92mR[0m  Remote debug (<protocol>://<host/IP>[:<port>], e.g. tcp://127.0.0.1:6007).
  [92m--single-threaded-scene           [1;92mR[0m  Force scene tree to run in single-threaded mode. Sub-thread groups are disabled and run on the main thread.
  [92m--debug-collisions                [1;94mD[0m  Show collision shapes when running the scene.
  [92m--debug-paths                     [1;94mD[0m  Show path lines when running the scene.
  [92m--debug-navigation                [1;94mD[0m  Show navigation polygons when running the scene.
  [92m--debug-avoidance                 [1;94mD[0m  Show navigation avoidance debug visuals when running the scene.
  [92m--debug-stringnames               [1;94mD[0m  Print all StringName allocations to stdout when the engine quits.
  [92m--debug-canvas-item-redraw        [1;94mD[0m  Display a rectangle each time a canvas item requests a redraw (useful to troubleshoot low processor mode).
  [92m--max-fps [95m<fps>[0m                   [1;92mR[0m  Set a maximum number of frames per second rendered (can be used to limit power usage). A value of 0 results in unlimited framerate.
  [92m--frame-delay [95m<ms>[0m                [1;92mR[0m  Simulate high CPU load (delay each frame by <ms> milliseconds). Do not use as a FPS limiter; use --max-fps instead.
  [92m--time-scale [95m<scale>[0m              [1;92mR[0m  Force time scale (higher values are faster, 1.0 is normal speed).
  [92m--disable-vsync                   [1;92mR[0m  Forces disabling of vertical synchronization, even if enabled in the project settings. Does not override driver-level V-Sync enforcement.
  [92m--disable-render-loop             [1;92mR[0m  Disable render loop so rendering only occurs when called explicitly from script.
  [92m--disable-crash-handler           [1;92mR[0m  Disable crash handler when supported by the platform code.
  [92m--fixed-fps [95m<fps>[0m                 [1;92mR[0m  Force a fixed number of frames per second. This setting disables real-time synchronization.
  [92m--delta-smoothing [95m<enable>[0m        [1;92mR[0m  Enable or disable frame delta smoothing ["enable", "disable"].
  [92m--print-fps                       [1;92mR[0m  Print the frames per second to the stdout.
  [92m--editor-pseudolocalization       [1;91mE[0m  Enable pseudolocalization for the editor and the project manager.

[1;93mStandalone tools:[0m
  [92m-s, --script [95m<script>[0m             [1;93mX[0m  Run a script.
  [92m--main-loop [95m<main_loop_name>[0m      [1;93mX[0m  Run a MainLoop specified by its global class name.
  [92m--check-only                      [1;93mX[0m  Only parse for errors and quit (use with --script).
  [92m--import                          [1;91mE[0m  Starts the editor, waits for any resources to be imported, and then quits.
  [92m--export-release [95m<preset>[0m [95m<path>[0m  [1;91mE[0m  Export the project in release mode using the given preset and output path. The preset name should match one defined in "export_presets.cfg".
  [92m                                   [0m  [90m<path> should be absolute or relative to the project directory, and include the filename for the binary (e.g. "builds/game.exe").
  [92m                                   [0m  [90mThe target directory must exist.
  [92m--export-debug [95m<preset>[0m [95m<path>[0m    [1;91mE[0m  Export the project in debug mode using the given preset and output path. See --export-release description for other considerations.
  [92m--export-pack [95m<preset>[0m [95m<path>[0m     [1;91mE[0m  Export the project data only using the given preset and output path. The <path> extension determines whether it will be in PCK or ZIP format.
  [92m--export-patch [95m<preset>[0m [95m<path>[0m    [1;91mE[0m  Export pack with changed files only. See --export-pack description for other considerations.
  [92m--patches [95m<paths>[0m                 [1;91mE[0m  List of patches to use with --export-patch. The list is comma-separated.
  [92m--install-android-build-template  [1;91mE[0m  Install the Android build template. Used in conjunction with --export-release or --export-debug.
  [92m--convert-3to4                     [0m  
  [92m  [96m[max_file_kb][0m [96m[max_line_size][0m   [1;91mE[0m  Converts project from Godot 3.x to Godot 4.x.
  [92m--validate-conversion-3to4         [0m  
  [92m  [96m[max_file_kb][0m [96m[max_line_size][0m   [1;91mE[0m  Shows what elements will be renamed when converting project from Godot 3.x to Godot 4.x.
  [92m--doctool [96m[path][0m                  [1;91mE[0m  Dump the engine API reference to the given <path> (defaults to current directory) in XML format, merging if existing files are found.
  [92m--no-docbase                      [1;91mE[0m  Disallow dumping the base types (used with --doctool).
  [92m--gdextension-docs                [1;91mE[0m  Rather than dumping the engine API, generate API reference from all the GDExtensions loaded in the current project (used with --doctool).
  [92m--gdscript-docs [95m<path>[0m            [1;91mE[0m  Rather than dumping the engine API, generate API reference from the inline documentation in the GDScript files found in <path> (used with --doctool).
  [92m--build-solutions                 [1;91mE[0m  Build the scripting solutions (e.g. for C# projects). Implies --editor and requires a valid project to edit.
  [92m--dump-gdextension-interface      [1;91mE[0m  Generate a GDExtension header file "gdextension_interface.h" in the current folder. This file is the base file required to implement a GDExtension.
  [92m--dump-gdextension-interface-json  [1;91mE[0m  Generate a JSON dump of the GDExtension interface named "gdextension_interface.json" in the current folder.
  [92m--dump-extension-api              [1;91mE[0m  Generate a JSON dump of the Godot API for GDExtension bindings named "extension_api.json" in the current folder.
  [92m--dump-extension-api-with-docs    [1;91mE[0m  Generate JSON dump of the Godot API like the previous option, but including documentation.
  [92m--validate-extension-api [95m<path>[0m   [1;91mE[0m  Validate an extension API file dumped (with one of the two previous options) from a previous version of the engine to ensure API compatibility.
  [92m                                   [0m  [90mIf incompatibilities or errors are detected, the exit code will be non-zero.
  [92m--benchmark                       [1;91mE[0m  Benchmark the run time and print it to console.
  [92m--benchmark-file [95m<path>[0m           [1;91mE[0m  Benchmark the run time and save it to a given file in JSON format. The path should be absolute.


codex
The current meshes and texture digests agree with their manifests. The controls also confirm that texture network errors return UNPROVEN and stray JPG files fail. I’m checking the remaining gaps: equipment verification, scene budgets, and whether the material audit checks rendered behavior as well as filenames.

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "& 'C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe' --headless --path client --log-file NUL --script res://harness/material_audit.gd -- --control" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 673ms:
WARNING: The path :NUL is a reserved Windows system pipe, so it can't be used for creating files.
   at: open_internal (drivers/windows/file_access_windows.cpp:105)
ERROR: Failed to open log file for writing: NUL
   at: rotate_file (core/io/logger.cpp:169)
Godot Engine v4.7.2.stable.official.ed1daf0bf - https://godotengine.org

checked res://assets/materials/concrete_floor.tres
checked res://assets/materials/beige_wall.tres
FAIL: <control: broken material>: orm slot holds beige_wall_001_nor_gl_1k.jpg, expected beige_wall_001_arm_1k.jpg
FAIL: <control: broken material>: normal mapping disabled
FAIL: <control: broken material>: normal slot is empty
FAIL: <control: broken material>: uv1_scale[0]=1.000000, expected 1/3.00 m = 0.333333
FAIL: <control: broken material>: uv1_scale[1]=1.000000, expected 1/3.00 m = 0.333333
FAIL: <control: broken material>: uv1_scale[2]=1.000000, expected 1/3.00 m = 0.333333
checked <control: broken material>
control: broken material caught with 6 findings
MATERIAL AUDIT: PASS (2 materials)
ERROR: Failed to read the root certificate store.
   at: get_system_ca_certificates (platform/windows/os_windows.cpp:2582)

web search: 
web search: https://polyhaven.com/a/anti_slip_concrete
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
import subprocess
p=subprocess.run(['python','-B','tools/check_textures.py'],capture_output=True,text=True)
print('PYTHON_RAW_RETURN_CODE',p.returncode)
print(p.stdout)
print(p.stderr)
'@ | python -B -" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 12849ms:
PYTHON_RAW_RETURN_CODE 2
TEXTURES: 6 listed, 6 on disk, 2911397 bytes (budget 2147483648)
UNPROVEN: anti_slip_concrete_diff_1k.jpg: publisher check could not run (URLError: <urlopen error [WinError 10061] No connection could be made because the target machine actively refused it>)
UNPROVEN: anti_slip_concrete_nor_gl_1k.jpg: publisher check could not run (URLError: <urlopen error [WinError 10061] No connection could be made because the target machine actively refused it>)
UNPROVEN: anti_slip_concrete_arm_1k.jpg: publisher check could not run (URLError: <urlopen error [WinError 10061] No connection could be made because the target machine actively refused it>)
UNPROVEN: beige_wall_001_diff_1k.jpg: publisher check could not run (URLError: <urlopen error [WinError 10061] No connection could be made because the target machine actively refused it>)
UNPROVEN: beige_wall_001_nor_gl_1k.jpg: publisher check could not run (URLError: <urlopen error [WinError 10061] No connection could be made because the target machine actively refused it>)
UNPROVEN: beige_wall_001_arm_1k.jpg: publisher check could not run (URLError: <urlopen error [WinError 10061] No connection could be made because the target machine actively refused it>)
TEXTURE CHECK: UNPROVEN



exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
import copy,contextlib,io,json,pathlib,runpy
ns=runpy.run_path('tools/check_textures.py',run_name='review');g=ns['main'].__globals__
manifest=json.loads(pathlib.Path(g['MANIFEST']).read_text());bad=copy.deepcopy(manifest)
original_diff=bad['files'][0];arm=copy.deepcopy(bad['files'][2]);arm['file']=original_diff['file'];bad['files'][0]=arm
publisher={}
for e in manifest['files']:publisher.setdefault(e['asset'],{}).setdefault(e['map'],{})['1k']={'jpg':{'md5':e['md5'],'url':e['source']}}
g['published']=lambda asset,cache:publisher[asset]
g['json'].load=lambda stream:bad
old_size=g['os'].path.getsize;old_md5=g['md5']
g['os'].path.getsize=lambda path:arm['bytes'] if pathlib.Path(path).name==arm['file'] else old_size(path)
g['md5']=lambda path:arm['md5'] if pathlib.Path(path).name==arm['file'] else old_md5(path)
print('CONTROL simulated filesystem: anti_slip_concrete_diff_1k.jpg contains genuine publisher ARM bytes; manifest honestly records ARM map/source/hash with diffuse filename')
print('RESULT',ns['main']())
print('MATERIAL static trace: expected albedo filename equals changed file; logged.has(file)=true; image 1024x1024 unchanged; no logged[file].map check')
'@ | python -B -" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 281ms:
CONTROL simulated filesystem: anti_slip_concrete_diff_1k.jpg contains genuine publisher ARM bytes; manifest honestly records ARM map/source/hash with diffuse filename
TEXTURES: 6 listed, 6 on disk, 2456705 bytes (budget 2147483648)
TEXTURE CHECK: PASS
RESULT 0
MATERIAL static trace: expected albedo filename equals changed file; logged.has(file)=true; image 1024x1024 unchanged; no logged[file].map check

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$n=0; Get-Content -LiteralPath '"'client/harness/material_audit.gd' | ForEach-Object { "'$n++; '"'{0,4}: {1}' -f "'$n,$_ }; $n=0; Get-Content -LiteralPath '"'docs/HANDOFF.md' -TotalCount 30 | ForEach-Object { "'$n++; '"'{0,4}: {1}' -f "'$n,$_ }; Get-Content -LiteralPath '"'client/assets/materials/concrete_floor.tres'; Get-Content -LiteralPath 'client/assets/materials/beige_wall.tres'; "'$n=0; Get-Content -LiteralPath '"'client/assets/textures/anti_slip_concrete_nor_gl_1k.jpg.import' | ForEach-Object { "'$n++; '"'{0,4}: {1}' -f "'$n,$_ }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 191ms:
   1: extends SceneTree
   2: ## Semantic material audit (Phase 5, UNI-2952). Run:
   3: ##   godot_console --headless --path client --script res://harness/material_audit.gd
   4: ## For each ORM material: the three textures must come from files logged in textures-manifest.json, be 1024x1024,
   5: ## the ORM slot must hold the publisher's ARM map (AO=R, Roughness=G, Metallic=B, which is Godot's ORM order),
   6: ## the normal slot must hold the GL (+Y) normal map (Godot's convention), and uv1_scale must equal
   7: ## 1 / texture physical size, because kit UVs are in world metres (tools/build_room_kit.py).
   8: ## Exit 0 = all pass, 1 = a check failed, 2 = could not run.
   9: 
  10: const MATERIALS := {
  11: 	"res://assets/materials/concrete_floor.tres": "anti_slip_concrete",
  12: 	"res://assets/materials/beige_wall.tres": "beige_wall_001",
  13: }
  14: const MANIFEST := "res://assets/textures/textures-manifest.json"
  15: const EXPECTED_PX := 1024
  16: 
  17: var fails: Array[String] = []
  18: 
  19: 
  20: func _fail(msg: String) -> void:
  21: 	fails.append(msg)
  22: 	printerr("FAIL: ", msg)
  23: 
  24: 
  25: func _check_texture(mat_name: String, slot: String, tex: Texture2D, want_file: String, logged: Dictionary) -> void:
  26: 	if tex == null:
  27: 		_fail("%s: %s slot is empty" % [mat_name, slot])
  28: 		return
  29: 	var file := tex.resource_path.get_file()
  30: 	if file != want_file:
  31: 		_fail("%s: %s slot holds %s, expected %s" % [mat_name, slot, file, want_file])
  32: 	if not logged.has(file):
  33: 		_fail("%s: %s file %s is not in textures-manifest.json" % [mat_name, slot, file])
  34: 	var img := tex.get_image()
  35: 	if img == null:
  36: 		_fail("%s: %s image could not be read" % [mat_name, slot])
  37: 	elif img.get_width() != EXPECTED_PX or img.get_height() != EXPECTED_PX:
  38: 		_fail("%s: %s is %dx%d, expected %dx%d" % [mat_name, slot, img.get_width(), img.get_height(), EXPECTED_PX, EXPECTED_PX])
  39: 
  40: 
  41: func _init() -> void:
  42: 	if not FileAccess.file_exists(MANIFEST):
  43: 		printerr("manifest missing: ", MANIFEST)
  44: 		quit(2)
  45: 		return
  46: 	var parsed = JSON.parse_string(FileAccess.get_file_as_string(MANIFEST))
  47: 	if typeof(parsed) != TYPE_DICTIONARY or not parsed.has("files"):
  48: 		printerr("manifest unreadable")
  49: 		quit(2)
  50: 		return
  51: 	var logged := {}
  52: 	for e in parsed["files"]:
  53: 		logged[e["file"]] = e
  54: 	for path in MATERIALS:
  55: 		var mat = load(path)
  56: 		if mat == null:
  57: 			_fail("%s: did not load" % path)
  58: 			continue
  59: 		_audit(path, mat, MATERIALS[path], parsed, logged)
  60: 	if "--control" in OS.get_cmdline_user_args():
  61: 		# Positive control: a deliberately broken material must be caught, or this audit proves nothing.
  62: 		var before := fails.size()
  63: 		var bad := ORMMaterial3D.new()
  64: 		bad.albedo_texture = load("res://assets/textures/beige_wall_001_diff_1k.jpg")
  65: 		bad.orm_texture = load("res://assets/textures/beige_wall_001_nor_gl_1k.jpg")  # normal map in the ORM slot
  66: 		bad.normal_enabled = false
  67: 		bad.uv1_scale = Vector3(1, 1, 1)
  68: 		_audit("<control: broken material>", bad, "beige_wall_001", parsed, logged)
  69: 		var caught := fails.size() - before
  70: 		fails.resize(before)
  71: 		if caught < 4:
  72: 			_fail("control: broken material raised only %d findings, expected at least 4" % caught)
  73: 		else:
  74: 			print("control: broken material caught with ", caught, " findings")
  75: 	if fails.is_empty():
  76: 		print("MATERIAL AUDIT: PASS (", MATERIALS.size(), " materials)")
  77: 		quit(0)
  78: 	else:
  79: 		print("MATERIAL AUDIT: FAIL (", fails.size(), " problems)")
  80: 		quit(1)
  81: 
  82: 
  83: func _audit(path: String, mat, asset: String, parsed: Dictionary, logged: Dictionary) -> void:
  84: 		if not (mat is ORMMaterial3D):
  85: 			_fail("%s: is %s, expected ORMMaterial3D" % [path, mat.get_class()])
  86: 			return
  87: 		var m: ORMMaterial3D = mat
  88: 		_check_texture(path, "albedo", m.albedo_texture, asset + "_diff_1k.jpg", logged)
  89: 		_check_texture(path, "orm", m.orm_texture, asset + "_arm_1k.jpg", logged)
  90: 		if not m.normal_enabled:
  91: 			_fail("%s: normal mapping disabled" % path)
  92: 		_check_texture(path, "normal", m.normal_texture, asset + "_nor_gl_1k.jpg", logged)
  93: 		var size_m := 0.0
  94: 		for e in parsed["files"]:
  95: 			if e["asset"] == asset:
  96: 				size_m = float(e["physical_size_m"])
  97: 		if size_m <= 0.0:
  98: 			_fail("%s: no physical_size_m logged for %s" % [path, asset])
  99: 		else:
 100: 			var want := 1.0 / size_m
 101: 			for i in 3:
 102: 				if abs(m.uv1_scale[i] - want) > 0.001:
 103: 					_fail("%s: uv1_scale[%d]=%f, expected 1/%.2f m = %f" % [path, i, m.uv1_scale[i], size_m, want])
 104: 		if m.uv1_triplanar:
 105: 			_fail("%s: triplanar on; kit UVs are authored in metres" % path)
 106: 		print("checked ", path)
   1: # HANDOFF �?" Restoration World
   2: 
   3: ## Session 5 update (read this first)
   4: 
   5: Phase 5 (UNI-2952) continued, textures step. All local; nothing pushed, merged, published or paid for.
   6: 
   7: Found at start: six Poly Haven jpg files already in client/assets/textures (written 11 Oct 19:11-19:12, no log entry, no founder OK recorded, not committed), and receipts/roundP12-codex.md uncommitted: review P12 returned `VERDICT: CLEARED FOR USE`, REVIEWED-HEAD 1b193f6 (Phase 5 start commit; Phase 4 harness re-checked, no blocker, notes unchanged). Also .claude/settings.json.bak-20261011, an untracked backup of the hook settings whose only difference is `${CLAUDE_PROJECT_DIR}/` in front of the two hook script paths; the tracked settings.json is unchanged. Left in place.
   8: 
   9: Done this session, commit 61562b5 (done-gate contract w_414f5155ae49 v3, 3 criteria, `donectl verify` PASS bound to 61562b5: C1 check_textures, C2 check_kit, C3 material_audit with control, all exit 0; v1/v2 were superseded only to fix the Godot executable path in the C3 recipe, since cmd.exe does not resolve the WinGet link; two local-only lines were added to .git/info/exclude for the settings backup and the Godot log folder a headless run creates under client/Godot/):
  10: - Provenance: each texture's md5 equals the md5 Poly Haven publishes (api.polyhaven.com/files), licence CC0 1.0, 2,911,397 bytes total. Logged per file in client/assets/textures/textures-manifest.json and ASSET_LOG.md. Checker tools/check_textures.py re-fetches the publisher md5 live; a network failure is UNPROVEN (exit 2), never a pass. Control: a stray file in the folder makes it FAIL.
  11: - Kit rebuilt with UVs in world metres (tools/build_room_kit.py `uv_metres`); tools/check_kit.py checks TEXCOORD_0, sha256 vs manifest, triangle budget. Control: the previous .glb files have no TEXCOORD_0.
  12: - Two ORMMaterial3D materials (concrete_floor, beige_wall), audited in headless Godot by client/harness/material_audit.gd (slots, 1024 px, GL normal, uv1_scale = 1 / physical size). Control (`-- --control`): a broken material raises 6 findings.
  13: - gltf-transform re-run on the rebuilt kit: 48 to 52 bytes saved per file, originals kept.
  14: - Phase 4 gate re-run on client 61562b5 / service 8deff5f5: 14/14 PASS including 6 controls (receipts/phase4/, exit 0), so the new assets did not break the export scan, smoke probe or benchmark.
  15: - Cross-vendor review of the asset step: brief docs/checks/PHASE5-REVIEW-PROMPT.md (round A1), result in receipts/roundA1-codex.md when it lands; the verdict and REVIEWED-HEAD lines at the end of that file are what count.
  16: - Line endings: a Python patch step wrote CRLF into files that are LF in this repo; they were converted back. receipts/roundP12-codex.md (captured Codex output, mixed CRLF/LF like roundP11) was caught by that sweep and is now uniformly CRLF; its text, including the verdict and REVIEWED-HEAD lines, is unchanged. kit-manifest.json stays CRLF as Blender writes it (same as HEAD and equipment-manifest.json).
  17: 
  18: Founder decisions open: (1) OK or reject each of the six texture files (name, source, size in textures-manifest.json; all CC0, no spend); until then every entry says `founder_ok: pending`. (2) Go-ahead for L1 (UNI-2953), not started. (3) The Session 4 remote-publishing decisions are unchanged. Sending this commit to the remote needs a fresh gate run, review and receipt first (a review binds to the exact commit; P12 covers 1b193f6 only).
  19: 
  20: Next in Phase 5: apply the two materials to kit pieces when the first scene uses the kit (L1); equipment textures or "included free inference" props; then L1 per checks/L1-exact-checks.md.
  21: 
  22: ---
  23: 
  24: ## Session 4 update
  25: 
  26: PHASE 4 REVIEW CLEARED. Round P11 returned `VERDICT: CLEARED FOR USE` with no blocking findings (receipts/roundP11-codex.md, reviewed head 6f5ff9ea9a6d4beedf488ca94b4c5b988a3e7af2; the gate PASS at 14/14 was run on the same code, commit 231fcfa, receipts committed as 6f5ff9e). The founder answered the Session 3 question by telling the agent to keep going ("continue"), which this session treated as approval of more Phase 4 fix rounds. All local; nothing pushed, merged, published or paid for.
  27: 
  28: Founder decisions now open: (1) go-ahead for Phase 5 assets (UNI-2952) and L1 (UNI-2953), neither started; (2) whether to push branch rw/uni-2951-service (service worktree, 8deff5f5 and earlier) and this repo via `python docs/governance/enforcer/ship.py push --remote <remote> --branch <branch>` (needs a signed receipt for the exact commit; merges and publishes are founder-only). Nothing was pushed.
  29: 
  30: Sweep wf_b27b4c54-f96 finished (22 agents, 0 errors). Its final critic judged another round on number scanners and JSON parsers unlikely to find a blocker. Two of its gaps were closed by reading code: run_harness.py:90-91 writes the service's evidence response as raw bytes (nothing re-serialised before the checker reads it), and scenario.ts:70-74 accepts only an exact key set whose only number is expectedRevision, with state numbers set to constants (scenario.ts:103), so no command number reaches state arithmetic. Angles the critic named that nobody has tested, in case a P12 is wanted: a lost or retried response in the Godot client, string classifiers in the checker (id and stage tests), run-file change between the client's read and the checker's read, evidence from a different listener than the client used, Python/Node/Godot version differences, replaying events through an independent reducer, numbers and strings the service puts in responses, live mode.
[gd_resource type="ORMMaterial3D" load_steps=4 format=3]

[ext_resource type="Texture2D" path="res://assets/textures/anti_slip_concrete_diff_1k.jpg" id="1"]
[ext_resource type="Texture2D" path="res://assets/textures/anti_slip_concrete_arm_1k.jpg" id="2"]
[ext_resource type="Texture2D" path="res://assets/textures/anti_slip_concrete_nor_gl_1k.jpg" id="3"]

[resource]
resource_name = "concrete_floor"
albedo_texture = ExtResource("1")
orm_texture = ExtResource("2")
normal_enabled = true
normal_texture = ExtResource("3")
uv1_scale = Vector3(0.4, 0.4, 0.4)
[gd_resource type="ORMMaterial3D" load_steps=4 format=3]

[ext_resource type="Texture2D" path="res://assets/textures/beige_wall_001_diff_1k.jpg" id="1"]
[ext_resource type="Texture2D" path="res://assets/textures/beige_wall_001_arm_1k.jpg" id="2"]
[ext_resource type="Texture2D" path="res://assets/textures/beige_wall_001_nor_gl_1k.jpg" id="3"]

[resource]
resource_name = "beige_wall"
albedo_texture = ExtResource("1")
orm_texture = ExtResource("2")
normal_enabled = true
normal_texture = ExtResource("3")
uv1_scale = Vector3(0.333333, 0.333333, 0.333333)
   1: [remap]
   2: 
   3: importer="texture"
   4: type="CompressedTexture2D"
   5: uid="uid://gbinuyg132gr"
   6: path="res://.godot/imported/anti_slip_concrete_nor_gl_1k.jpg-4abaea8f084eaf6f12dec65c188059bd.ctex"
   7: metadata={
   8: "vram_texture": false
   9: }
  10: 
  11: [deps]
  12: 
  13: source_file="res://assets/textures/anti_slip_concrete_nor_gl_1k.jpg"
  14: dest_files=["res://.godot/imported/anti_slip_concrete_nor_gl_1k.jpg-4abaea8f084eaf6f12dec65c188059bd.ctex"]
  15: 
  16: [params]
  17: 
  18: compress/mode=0
  19: compress/high_quality=false
  20: compress/lossy_quality=0.7
  21: compress/uastc_level=0
  22: compress/rdo_quality_loss=0.0
  23: compress/hdr_compression=1
  24: compress/normal_map=0
  25: compress/channel_pack=0
  26: mipmaps/generate=false
  27: mipmaps/limit=-1
  28: roughness/mode=0
  29: roughness/src_normal=""
  30: process/channel_remap/red=0
  31: process/channel_remap/green=1
  32: process/channel_remap/blue=2
  33: process/channel_remap/alpha=3
  34: process/fix_alpha_border=true
  35: process/premult_alpha=false
  36: process/normal_map_invert_y=false
  37: process/hdr_as_srgb=false
  38: process/hdr_clamp_exposure=false
  39: process/size_limit=0
  40: detect_3d/compress_to=1

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command 'git rev-parse HEAD; git status --short; $n=0; Get-Content -LiteralPath '"'tools/check_kit.py' | ForEach-Object { "'$n++; '"'{0,4}: {1}' -f "'$n,$_ }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 245ms:
e4658ff6715b4c8c2937aa77fb0161c82850682c
?? .claude/done/
?? receipts/roundA1-codex.md
   1: """Room-kit check (Phase 5, UNI-2952): every kit .glb has TEXCOORD_0 UVs on every primitive, its sha256 matches
   2: kit-manifest.json, and kit + equipment triangles stay under the 150,000 on-screen budget. Exit 0 pass, 1 fail."""
   3: import hashlib
   4: import json
   5: import os
   6: import struct
   7: import sys
   8: 
   9: ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
  10: KIT = os.path.join(ROOT, "client", "assets", "kit")
  11: EQUIP = os.path.join(ROOT, "client", "assets", "equipment")
  12: BUDGET = 150_000
  13: 
  14: 
  15: def glb_json(path):
  16:     with open(path, "rb") as f:
  17:         data = f.read()
  18:     magic, _version, _length = struct.unpack_from("<4sII", data, 0)
  19:     if magic != b"glTF":
  20:         raise ValueError("not a GLB")
  21:     chunk_len, chunk_type = struct.unpack_from("<I4s", data, 12)
  22:     if chunk_type != b"JSON":
  23:         raise ValueError("first chunk is not JSON")
  24:     return json.loads(data[20:20 + chunk_len]), data
  25: 
  26: 
  27: def main():
  28:     problems = []
  29:     with open(os.path.join(KIT, "kit-manifest.json"), encoding="utf-8") as f:
  30:         kit = json.load(f)
  31:     with open(os.path.join(EQUIP, "equipment-manifest.json"), encoding="utf-8") as f:
  32:         equip = json.load(f)
  33:     for p in kit["pieces"]:
  34:         path = os.path.join(KIT, p["file"])
  35:         if not os.path.exists(path):
  36:             problems.append(f"{p['file']}: missing")
  37:             continue
  38:         doc, raw = glb_json(path)
  39:         digest = hashlib.sha256(raw).hexdigest()
  40:         if digest != p["sha256"]:
  41:             problems.append(f"{p['file']}: sha256 {digest[:12]} != manifest {p['sha256'][:12]}")
  42:         prims = [pr for m in doc.get("meshes", []) for pr in m.get("primitives", [])]
  43:         if not prims:
  44:             problems.append(f"{p['file']}: no mesh primitives")
  45:         for i, pr in enumerate(prims):
  46:             if "TEXCOORD_0" not in pr.get("attributes", {}):
  47:                 problems.append(f"{p['file']}: primitive {i} has no TEXCOORD_0 (no UVs)")
  48:     on_disk = sorted(n for n in os.listdir(KIT) if n.endswith(".glb"))
  49:     listed = sorted(p["file"] for p in kit["pieces"])
  50:     if on_disk != listed:
  51:         problems.append(f"kit files on disk {on_disk} != manifest {listed}")
  52:     tris = sum(p["triangles"] for p in kit["pieces"]) + sum(p["triangles"] for p in equip["pieces"])
  53:     if tris >= BUDGET:
  54:         problems.append(f"triangles {tris} >= budget {BUDGET}")
  55:     print(f"KIT: {len(kit['pieces'])} pieces, {tris} triangles with equipment (budget {BUDGET})")
  56:     for pr in problems:
  57:         print("FAIL:", pr)
  58:     print("KIT CHECK:", "FAIL" if problems else "PASS")
  59:     return 1 if problems else 0
  60: 
  61: 
  62: if __name__ == "__main__":
  63:     sys.exit(main())

web search: 
web search: https://docs.godotengine.org/en/stable/classes/class_basematerial3d.html
codex
The current assets match their manifests, but four checker gaps block clearance. No tracked files were changed. Python defect controls ran in memory; material mutation results below are identified as static analysis.

Evidence supports these requirements:

- All six JPGs match recorded bytes, MD5 and SHA-256. Each records source, authors, CC0 1.0 and pending founder approval. Authors and physical sizes agree with the publisher’s [concrete](https://polyhaven.com/a/anti_slip_concrete) and [wall](https://polyhaven.com/a/beige_wall_001) pages; [CC0 licensing](https://polyhaven.com/license) is confirmed.
- Independent GLB JSON/binary parsing gives **84 kit + 128 equipment = 212 triangles**, with all eight hashes matching. Every kit primitive has UVs; all 160 UV vertices match metre projection and the exporter’s V flip.
- Current material slots, import channel mappings and scales are correct. ARM’s AO/roughness/metallic order matches Godot’s RGB order, and +Y normals match [Godot’s convention](https://docs.godotengine.org/en/stable/classes/class_basematerial3d.html). A 2 × 3 m wall with scale ⅓ samples ⅔ × 1 texture repeats.
- `check_kit.py` passes. Old `ab809ed` meshes fail with five missing-UV findings; a changed kit byte fails hashing. Godot’s material audit passes and catches six control findings.
- Builders contain local primitive construction; theme/environment contain built-in resources and settings. No third-party content, spend, rented compute, credential or publishing operation was found in those inspected sources.

1. **BLOCKING — Equipment files escape verification.**  
   **Location:** `tools/check_kit.py:33`, `:48`.  
   **Input:** Replace `air_mover.glb` with invalid or unlogged third-party bytes, or add an unlisted equipment GLB.  
   **Expected:** FAIL for changed identity or inventory.  
   **Actual:** In-memory controls return PASS, exit 0. Equipment files are neither opened nor inventoried; only their manifest triangle numbers are used. Verify equipment existence, hashes, geometry and inventory.

2. **BLOCKING — Triangle counts are unverified declarations.**  
   **Location:** `tools/check_kit.py:52`.  
   **Input:** A valid floor GLB containing 150,012 triangles, with its hash refreshed but its manifest count still 12.  
   **Expected:** FAIL for the actual 150,212 aggregate triangles.  
   **Actual:** The in-memory control passes and reports 212. Derive counts from GLB accessors and primitive modes, then compare against the manifest.

3. **BLOCKING — Material slots are bound to filenames, not publisher map identities.**  
   **Location:** `client/harness/material_audit.gd:29`, `:32`, `:88`.  
   **Input:** Genuine ARM bytes under the expected diffuse filename, with the manifest honestly recording their ARM map, source and checksum.  
   **Expected:** Reject ARM in albedo.  
   **Actual:** The simulated texture checker passes. Static tracing shows the material audit also accepts the basename, manifest membership and dimensions without checking the entry’s `asset` or `map`. It also discards the resource’s directory. Bind each slot to the canonical path and manifest map identity. Directly assigning the original ARM or DirectX filename does fail; renaming defeats that protection.

4. **BLOCKING — Effective roughness, normal orientation and tiling are unchecked.**  
   **Location:** `client/harness/material_audit.gd:88`, `:92`, `:100`, `:104`.  
   **Input:** Remap ARM green to blue during import, enable normal-map Y inversion, or set `texture_repeat=false`.  
   **Expected:** FAIL for wrong roughness, reversed normals or disabled tiling.  
   **Actual:** Static analysis finds no check for these settings; names, dimensions and UV scales remain acceptable. Current imports are correct, but the audit does not protect them. This overstates “GL normal” verification in `ASSET_LOG.md:14` and `HANDOFF.md:12`.

5. **NOTE — The material inventory can become stale.**  
   **Location:** `client/harness/material_audit.gd:10`, `:54`.  
   **Input:** Add a broken material without extending `MATERIALS`.  
   **Expected:** Audit it or reject inventory drift.  
   **Actual:** Only the two hardcoded resources are loaded. Reconcile discovered materials against the audited inventory.

6. **NOTE — The material control cannot protect each individual check.**  
   **Location:** `client/harness/material_audit.gd:69`, `:71`, `:101`.  
   **Input:** Remove ORM-slot and missing-normal validation while retaining the control.  
   **Expected:** Control failure.  
   **Actual:** Static counting leaves disabled-normal plus three scale findings: four, sufficient to pass. The current six-finding control is useful and non-vacuous, but needs independent single-defect assertions.

7. **NOTE — File totals do not establish scene budgets.**  
   **Location:** `tools/check_kit.py:2`, `tools/check_textures.py:60`, `client/assets/ASSET_LOG.md:16`.  
   **Input:** Instantiate the floor 12,501 times, or use textures whose decoded residency greatly exceeds compressed JPG size.  
   **Expected:** Account for rendered instances and resident texture memory.  
   **Actual:** The instance control passes reporting 212; the texture checker measures source-file bytes. Describe these as inventory totals until scene and residency checks exist. `ASSET_LOG.md:24` honestly states that no scene uses the kit yet.

8. **NOTE — Texture metadata can become incorrect without failing.**  
   **Location:** `tools/check_textures.py:63`, `:66`, `:72`.  
   **Input:** Remove authors and falsify recorded SHA-256 or physical size while preserving MD5/source.  
   **Expected:** Reject an incomplete or inconsistent ledger.  
   **Actual:** An in-memory control with recorded publisher responses passes. Those fields are unchecked. With an unchanged ledger, swapped/re-encoded bytes fail MD5, and added or renamed JPGs fail inventory checks. Founder approval remains honestly pending in all relevant records.

9. **NOTE — Live publisher provenance remains UNPROVEN in this review.**  
   **Location:** `tools/check_textures.py:77`, `:89`; `docs/HANDOFF.md:9`.  
   **Input:** Run against the live publisher API from this environment.  
   **Expected:** Exit 2 if unreachable.  
   **Actual:** All six publisher requests were refused; the confirmed Python exit code is 2. Injected 403, timeout and changed-shape controls also return UNPROVEN, never PASS. Endpoint/map/1k/JPG selection is correct by inspection, but the historical PASS at `61562b5` cannot substitute for current live verification.

VERDICT: BLOCKED
REVIEWED-HEAD: e4658ff6715b4c8c2937aa77fb0161c82850682c
tokens used
64,339
The current assets match their manifests, but four checker gaps block clearance. No tracked files were changed. Python defect controls ran in memory; material mutation results below are identified as static analysis.

Evidence supports these requirements:

- All six JPGs match recorded bytes, MD5 and SHA-256. Each records source, authors, CC0 1.0 and pending founder approval. Authors and physical sizes agree with the publisher’s [concrete](https://polyhaven.com/a/anti_slip_concrete) and [wall](https://polyhaven.com/a/beige_wall_001) pages; [CC0 licensing](https://polyhaven.com/license) is confirmed.
- Independent GLB JSON/binary parsing gives **84 kit + 128 equipment = 212 triangles**, with all eight hashes matching. Every kit primitive has UVs; all 160 UV vertices match metre projection and the exporter’s V flip.
- Current material slots, import channel mappings and scales are correct. ARM’s AO/roughness/metallic order matches Godot’s RGB order, and +Y normals match [Godot’s convention](https://docs.godotengine.org/en/stable/classes/class_basematerial3d.html). A 2 × 3 m wall with scale ⅓ samples ⅔ × 1 texture repeats.
- `check_kit.py` passes. Old `ab809ed` meshes fail with five missing-UV findings; a changed kit byte fails hashing. Godot’s material audit passes and catches six control findings.
- Builders contain local primitive construction; theme/environment contain built-in resources and settings. No third-party content, spend, rented compute, credential or publishing operation was found in those inspected sources.

1. **BLOCKING — Equipment files escape verification.**  
   **Location:** `tools/check_kit.py:33`, `:48`.  
   **Input:** Replace `air_mover.glb` with invalid or unlogged third-party bytes, or add an unlisted equipment GLB.  
   **Expected:** FAIL for changed identity or inventory.  
   **Actual:** In-memory controls return PASS, exit 0. Equipment files are neither opened nor inventoried; only their manifest triangle numbers are used. Verify equipment existence, hashes, geometry and inventory.

2. **BLOCKING — Triangle counts are unverified declarations.**  
   **Location:** `tools/check_kit.py:52`.  
   **Input:** A valid floor GLB containing 150,012 triangles, with its hash refreshed but its manifest count still 12.  
   **Expected:** FAIL for the actual 150,212 aggregate triangles.  
   **Actual:** The in-memory control passes and reports 212. Derive counts from GLB accessors and primitive modes, then compare against the manifest.

3. **BLOCKING — Material slots are bound to filenames, not publisher map identities.**  
   **Location:** `client/harness/material_audit.gd:29`, `:32`, `:88`.  
   **Input:** Genuine ARM bytes under the expected diffuse filename, with the manifest honestly recording their ARM map, source and checksum.  
   **Expected:** Reject ARM in albedo.  
   **Actual:** The simulated texture checker passes. Static tracing shows the material audit also accepts the basename, manifest membership and dimensions without checking the entry’s `asset` or `map`. It also discards the resource’s directory. Bind each slot to the canonical path and manifest map identity. Directly assigning the original ARM or DirectX filename does fail; renaming defeats that protection.

4. **BLOCKING — Effective roughness, normal orientation and tiling are unchecked.**  
   **Location:** `client/harness/material_audit.gd:88`, `:92`, `:100`, `:104`.  
   **Input:** Remap ARM green to blue during import, enable normal-map Y inversion, or set `texture_repeat=false`.  
   **Expected:** FAIL for wrong roughness, reversed normals or disabled tiling.  
   **Actual:** Static analysis finds no check for these settings; names, dimensions and UV scales remain acceptable. Current imports are correct, but the audit does not protect them. This overstates “GL normal” verification in `ASSET_LOG.md:14` and `HANDOFF.md:12`.

5. **NOTE — The material inventory can become stale.**  
   **Location:** `client/harness/material_audit.gd:10`, `:54`.  
   **Input:** Add a broken material without extending `MATERIALS`.  
   **Expected:** Audit it or reject inventory drift.  
   **Actual:** Only the two hardcoded resources are loaded. Reconcile discovered materials against the audited inventory.

6. **NOTE — The material control cannot protect each individual check.**  
   **Location:** `client/harness/material_audit.gd:69`, `:71`, `:101`.  
   **Input:** Remove ORM-slot and missing-normal validation while retaining the control.  
   **Expected:** Control failure.  
   **Actual:** Static counting leaves disabled-normal plus three scale findings: four, sufficient to pass. The current six-finding control is useful and non-vacuous, but needs independent single-defect assertions.

7. **NOTE — File totals do not establish scene budgets.**  
   **Location:** `tools/check_kit.py:2`, `tools/check_textures.py:60`, `client/assets/ASSET_LOG.md:16`.  
   **Input:** Instantiate the floor 12,501 times, or use textures whose decoded residency greatly exceeds compressed JPG size.  
   **Expected:** Account for rendered instances and resident texture memory.  
   **Actual:** The instance control passes reporting 212; the texture checker measures source-file bytes. Describe these as inventory totals until scene and residency checks exist. `ASSET_LOG.md:24` honestly states that no scene uses the kit yet.

8. **NOTE — Texture metadata can become incorrect without failing.**  
   **Location:** `tools/check_textures.py:63`, `:66`, `:72`.  
   **Input:** Remove authors and falsify recorded SHA-256 or physical size while preserving MD5/source.  
   **Expected:** Reject an incomplete or inconsistent ledger.  
   **Actual:** An in-memory control with recorded publisher responses passes. Those fields are unchecked. With an unchanged ledger, swapped/re-encoded bytes fail MD5, and added or renamed JPGs fail inventory checks. Founder approval remains honestly pending in all relevant records.

9. **NOTE — Live publisher provenance remains UNPROVEN in this review.**  
   **Location:** `tools/check_textures.py:77`, `:89`; `docs/HANDOFF.md:9`.  
   **Input:** Run against the live publisher API from this environment.  
   **Expected:** Exit 2 if unreachable.  
   **Actual:** All six publisher requests were refused; the confirmed Python exit code is 2. Injected 403, timeout and changed-shape controls also return UNPROVEN, never PASS. Endpoint/map/1k/JPG selection is correct by inspection, but the historical PASS at `61562b5` cannot substitute for current live verification.

VERDICT: BLOCKED
REVIEWED-HEAD: e4658ff6715b4c8c2937aa77fb0161c82850682c
codex exit 0
