# PLAN v1.5 — Restoration World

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

Phase 0 — Local preparation (allowed now)
- Maintain docs/: BRIEF, PLAN, LEVEL_MANIFEST, GOVERNANCE.
- Read the enforcer-v1 brief from Pi-Dev-Ops and write a proposed adaptation for founder review. Read only; no changes to the Pi-Dev-Ops repo.
- Write canonical governance copies to docs/governance/ with fingerprints. No protected action.

Phase 1 — Global gates (G1, G2, G3)
- Founder approves enforcer and standing-loop versions (G1).
- Founder ratifies manifest (G2).
- Founder approves or rejects each deferral (G3).
- Protected actions remain blocked until all three are closed.

Phase 2 — Repository and toolchain (requires G1 and G2)
- Recorded founder exception (grill decision, GOVERNANCE.md): the LOCAL part of Phase 2 proceeds before G1 and G2 close — toolchain installs on this machine and the local repo restoration-world-r0. The REMOTE part (protecting main on GitHub, cloning from or pushing to CleanExpo/Restoration-World) still requires G1, G2 and founder-confirmed branch protection with no agent push credentials (UNI-2945). This exception covers Phase 2 only.
- Repo CleanExpo/Restoration-World exists (private, created 9 October). Protect main: PR required, review workflow required, no force push, no auto-merge.
- Clone to D:\RestorationWorld. Install Godot 4.7, Blender, FFmpeg via winget, with exact package IDs found by search. Install @gltf-transform/cli via npm. Add gdUnit4.
- Pin versions in receipts/toolchain.md.
- Hardware check in receipts/hardware.md. Forward+ first; Direct3D 12 fallback if Vulkan fails.
  - Render profiles (decided 13 November 2026, beside Forward+ first; source: docs/research/2026-11-13-screens-first-platform-research.md on rw/research-screens-first, commit 6c69624, and Godot's renderer table, godot-docs tutorials/rendering/renderers.rst). Forward+ stays the desktop profile and its look does not change. A second profile runs on Godot's Mobile renderer, and it is the profile for both the iPhone and the iPad builds: the founder kept the iPhone and iPad App Store pitch (DR-006 in docs/DECISION_REGISTER.md, on rw/research-screens-first, commit e985ce3), and both devices need the Mobile renderer. The Mobile renderer has no SSAO, SSIL, SDFGI, screen-space reflections or volumetric fog. The mobile profile keeps the sky, glow and light fog, adds one interior reflection probe per room and 4x MSAA, and uses assets/environment/training_room_env_mobile.tres. The table of both profiles lives in one place, client/core/render_profile.gd; the client picks the profile from the renderer the engine started. An export picks the renderer through project.godot: iOS and Android exports start the Mobile renderer through Godot's built-in "mobile" feature tag (pinned in project.godot), and any export preset with the rw_mobile custom feature does too (preset "Windows Mobile Profile Preview", to look at the mobile profile on a PC). Baked lighting (14 November 2026): the mobile profile lights the L1 home base with a LightmapGI bake. The home base is built in code, so client/harness/lightmap_scene.gd saves its static geometry, with a second UV set for the lightmap, as client/levels/l1_home_base/lightmap/home_base_lightmap.tscn; the window inserts stay out of the bake. Godot 4.7 cannot bake from a script or headless, so tools/bake_home_base_lightmap.py has the Godot editor press its own Bake Lightmaps button on the GPU, in a throwaway copy of the client (opening the editor on the real client rewrites project.godot and texture import settings), and copies back only the .lmbake and its .exr lightmap. The bake's indirect light takes its strength from the desktop look's SDFGI settings in training_room_env.tres. One warm ceiling light per roofed room is baked into the lightmap only (daylight through the windows alone left the office too dark: mean frame luminance 0.21, against 0.54 with the room lights). The sun stays real-time for direct light and shadows, and the room reflection probes carry reflections. Rebake with that tool after any change to the home base geometry; the look audit fails while the saved scene and home_base.gd differ. Each saved lightmap mesh records what it was unwrapped from (the sha256 of its source file and of the files that file loads, the texel size and the transform), and the audit compares that record with the inputs today; it never re-runs the unwrap, because Godot's lightmap unwrap gives other vertices on Linux than on Windows from the same files (measured 14 November 2026: three meshes came out with other vertex counts). Named limit: the record proves which bytes and settings a mesh was unwrapped from, not that its vertices are that unwrap. harness/look_audit.gd checks each profile against its own feature list and the selection, with planted controls that fail each profile, and compares what the home base attaches for each profile exactly with that profile (one probe on each roofed room's box, the profile's environment and MSAA, and for the mobile profile exactly one LightmapGI whose data is the committed .lmbake and whose users are exactly the static meshes attached); harness/profile_live_check.gd makes the same comparison on the home base's own start-up, once under Forward+ and once under the Mobile renderer, in CI. It also requires the engine's renderer to be the profile's own renderer exactly, and compares a dump of every readable property, byte for byte, with the committed client/harness/expected/render_state_<profile>.txt (RWRenderState.state_dump in client/harness/render_state.gd): every property Godot reports, saved or not, of every node in the running scene tree (the window, the autoloads and the whole home base), of every resource they reach (environment, materials, meshes, textures, the world), of every engine singleton, and every project setting, with nothing picked out, so any value the profile does not name fails. This replaced a hand-picked list after five release reviews each found a value outside it (a nested environment, a hidden world, fog density, 3D scaling), and then a dump of saved values only after a sixth found a value Godot does not save (the root viewport's global canvas transform, which moves every 2D layer). The dump is taken once the home base's start-up has finished (the opening camera move has arrived), with the service address set offline (--rw-service=offline:) so no request opens a socket and the result does not depend on the network. It leaves out only values measured to change between two identical runs, each named with its reason in RWRenderState.EXCLUDED: today one, a timer's remaining time. Two runs per renderer on Windows and two on Linux each give the committed snapshot byte for byte. A mesh loaded from an imported file is compared with a fresh load of the same file on the same machine, because Godot's importer packs normals slightly differently on Windows and Linux, and every file-backed resource carries its file's sha256. The mobile dump carries the baked world: the LightmapGI, whose light data is the committed .lmbake, and the bake's own copies of the meshes (client/levels/l1_home_base/lightmap/meshes, with a second UV set); the baked cabinet leaves out the glTF's AnimationPlayer and its two empty path nodes, which no game code uses. Its planted controls (31 for Forward+, 38 for Mobile, two of them on the LightmapGI's light data) each fail the dump, and CI also runs it under the Compatibility renderer and requires it to fail. tools/check_render_writes.py refuses, in game code, render changes that no property shows: RenderingServer and RenderingDevice calls other than an allow-list of reads, project settings changed at run time, in-place vertex buffer updates, and custom drawing (a _draw function, draw_* calls, a resource drawn into a canvas item). Named limits: (1) the engine's internal server state is not read; game code cannot change it except through the calls that scan refuses; (2) code assembled at run time from text (Expression, a script made from a string) is outside what that scan can read; (3) the dump is taken once, when start-up has finished, so a change scheduled for later (a timer, a later frame) is not seen; (4) it runs headless, so what a real display does (window position, mode and flags set through DisplayServer) is not in it, and the exported builds are checked separately for renderer, profile and MSAA; (5) an object that is neither a node nor a resource (such as the multiplayer API object) is written by its class only. Headsets are out of scope: Godot's own pages disagree on Mobile versus Compatibility for Android headsets, so no headset profile is chosen here.

Phase 3 — Design and contracts (requires G2)
- Five design documents under docs/, named in the plan: RESTORATION_WORLD_BLUEPRINT.md, PLAYER_PATHWAY_MAP.md, GAME_SYSTEMS_CONTRACT.md, PROGRESSION_EVIDENCE_MODEL.md, SCENARIO_AUTHORING_SPEC.md. Each cites the Spec 03 section it implements.
- Reconcile with scenario.ts (codex/uni-2774-world-playtest). Parity test across reducer and service.
- Shared JSON schema; generated GDScript types.

Phase 4 — Harness before any level (requires G2)
- DebugConsole with export scan and exported-client smoke test; negative tests for privileged controls.
- Isolated test service for fixtures; server-side checks for normal commands.
- Run files end with a completion record; runner rejects mismatched counts or missing checkpoints.
- Separate live performance benchmark with stall threshold stated in advance.

Phase 5 — Foundation assets (requires G2)
- Modular room kit, shared environment, HUD theme, core equipment. Built before L1.
- Poly Haven (CC0) textures; included free inference only; Blender cleanup; gltf-transform.

Phase 6 — Levels (per manifest order, prerequisites enforced)
- Tier A L1–L8, Tier B L9–L20, Tier C L21–L22, Tier D L23–L24.
- Each level declares prerequisites. A BLOCKED prerequisite marks dependents BLOCKED with the reason.
- Before each level is built: exact checks written and shown to the founder.
- Scoped decisions block only these levels: D-assessors → L19 and L24; D-identity → L19, L23 and L24.

Stop conditions: money, credentials, identity, production release, founder-intent conflicts, blocking review finding not cleared in three rounds, governance not in place.

Release to Paying Clients is excluded. It needs a separate founder action after staging playtest.

Known open items: assessor names; deferral approvals; enforcer and standing-loop versions; CI status of CleanExpo/Unite-Group main unverified (2 October red; 5 October commit may have cleared it).
