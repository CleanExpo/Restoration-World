Reading additional input from stdin...
OpenAI Codex v0.160.0
--------
workdir: C:\Users\Disaster Recovery 4\restoration-world-r0
model: gpt-6.1-sol
provider: openai
approval: never
sandbox: read-only
reasoning effort: high
reasoning summaries: none
session id: 01a14eee-a806-7510-b034-bd786fc28ac7
--------
user
Read docs/checks/R6-REVIEW-PROMPT.md and follow it exactly.
2026-10-18T12:13:47.655751Z ERROR rmcp::transport::worker: worker quit with fatal: Transport channel closed, when AuthRequired(AuthRequiredError { www_authenticate_header: "Bearer resource_metadata=\"https://openai-mcp.higgsfield.ai/.well-known/oauth-protected-resource/mcp\", scope=\"openid email profile\"" })
2026-10-18T12:13:48.244770Z ERROR rmcp::transport::worker: worker quit with fatal: Transport channel closed, when AuthRequired(AuthRequiredError { www_authenticate_header: "Bearer resource_metadata=\"https://mcp.firecrawl.dev/.well-known/oauth-protected-resource/v2/mcp-oauth\", error=\"invalid_token\", error_description=\"Firecrawl credentials required: OAuth access token (Authorization: Bearer fco_...) or API key (x-firecrawl-api-key)\"" })
codex
I’ll read the review prompt and follow its instructions.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "Get-Content -LiteralPath 'docs/checks/R6-REVIEW-PROMPT.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 315ms:
C:\Users\Disaster Recovery 4\Documents\WindowsPowerShell\Microsoft.PowerShell_profile.ps1 : Cannot dot-source this 
command because it was defined in a different language mode. To invoke this command without importing its contents, 
omit the '.' operator.
At line:1 char:1
+ . 'C:\Users\Disaster Recovery 4\Documents\WindowsPowerShell\Microsoft ...
+ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    + CategoryInfo          : InvalidOperation: (:) [Microsoft.PowerShell_profile.ps1], NotSupportedException
    + FullyQualifiedErrorId : DotSourceNotSupported,Microsoft.PowerShell_profile.ps1
 
# R6 review brief (cross-vendor, equipment materials by role)

This is a quality-assurance review of step R6 of docs/REALISM-GROWTH-PLAN.md: each L1 equipment prop gets more than one material (paint, trim, glass), so it stops reading as one flat colour.

You are an independent reviewer. R5 (yard and van) was cleared by review round 4 (receipts/R5/round4-codex.md, reviewed head 9b2265c). Two repositories: this one (Godot 4.7.2 client, tools, receipts) and the service worktree D:/ug-wt-rw-service (TypeScript, branch rw/uni-2951-service, commit b21b9322; unchanged by R6). The rule: ONE WORLD STATE, MANY RENDERERS. Rules live only in the service; the Godot client renders.

What changed (compare with 395c73b, the R5 handoff commit: `git diff 395c73b -- client tools .claude/done`):
- tools/build_equipment.py: every part has a role (ROLES = paint, white_paint, trim, glass), exported as its Blender material, so each .glb has one primitive per role used. Untagged parts are paint. The van load box and cab are white_paint; bumpers, grille and wheels are trim; side windows and a new 10 mm windscreen panel on the sloped cab face are glass. Air mover and dehumidifier: paint and trim. Moisture meter: paint, trim and glass (display window).
- client/assets/equipment/*.glb rebuilt; equipment-manifest.json hashes updated; van triangles 588 -> 600 (the windscreen).
- client/assets/materials/van_paint.tres, trim.tres, glass.tres (new, untextured ORMMaterial3D).
- client/levels/l1_home_base/home_base.gd: ROLE_MATERIALS maps a role to its material; _place() paints each equipment surface by its surface name (the glTF material name). An unknown role is reported with push_error and that surface is skipped (it keeps the file's own material). Kit pieces are unchanged.
- client/harness/material_audit.gd: UNTEXTURED lists the four role materials, so each is audited as an untextured ORMMaterial3D.
- client/harness/scene_audit.gd: the reference now maps each surface's geometry hash to its role, read from the .glb on disk; an equipment surface must carry ROLE_MATERIALS[role] and equal that material parsed from disk; kit surfaces still take MATERIALS[KIND]. Two new controls: dehumidifier trim painted with body paint, van glass painted as trim (both must report "has the wrong material").
- tools/check_kit.py: equipment_roles(): every equipment primitive names a role in ROLES, no role is on two primitives, and a piece has at least two roles. Two new controls: a material named chrome ("unknown role"), every primitive on one role ("only one role").
- Done-gate contract w_798795f7f981 (.claude/done/work/w_798795f7f981/contract.json): the nine criteria of v14 (w_8abf17893a64) copied verbatim, re-made for branch rw/r6-wip because a contract binds to one branch. Before the edits (d1f1707) C3 and C4 exited 1 and the other seven exited 0.
- tools/run_harness.py: NODE_DIR is the Node installer folder or, when that folder has no node.exe, the nvm-windows link C:/nvm/nodejs (the installer folder is gone on this machine, so the done gate's bare PATH could not find node and C1, C2, C5 and C8 failed on 11b4d9f).
- Evidence: receipts/R6/ (photo run, level-run.json, record, service evidence, checkpoints/*.png); receipts/phase4/; done-gate verify PASS on 3a5a183 (C1 to C9, all exit 0).

Round 2. Round 1 (receipts/R6/round1-codex.md, reviewed head 17ef69d) was BLOCKED by finding 1: a ShaderMaterial embedded in trim.tres through next_pass passed every check. Changes since 8ddb6cd (`git diff 8ddb6cd -- client tools docs`):
- client/harness/material_audit.gd: every audited material, textured or untextured, fails if next_pass is set ("has a next_pass"). Controls: a textured material with a ShaderMaterial in next_pass; trim.tres loaded from disk (cache ignored) with a ShaderMaterial in next_pass.
- client/harness/scene_audit.gd: a drawn surface whose material has a next_pass fails ("has a next_pass"); control: the trim material the scene draws given a ShaderMaterial next_pass, cleared after, with an aftermath audit of an untouched world. Note 2: an equipment surface whose role the file names but ROLE_MATERIALS does not map now expects "<no material for role X>", so it fails as the wrong material instead of accepting any audited material; control: the van glass surface renamed to role chrome in the reference.
- tools/check_kit.py: ROLES must equal the keys of ROLE_MATERIALS read from home_base.gd; control: home_base.gd text with the trim entry removed.
- Each new control was shown to fail with its check removed (four mutants, each exit 1 with "control not caught"/"MISSED"; files restored byte for byte). Receipts and done-gate verify are re-made on the fix commit.
For round 2, also say whether finding 1 and note 2 are resolved, and whether any other way remains for an extra pass or an unaudited material to render on an audited surface.

Read only: docs/REALISM-GROWTH-PLAN.md, docs/HANDOFF.md (top section), tools/build_equipment.py, tools/check_kit.py, tools/run_harness.py, client/levels/l1_home_base/home_base.gd, client/harness/scene_audit.gd, client/harness/material_audit.gd, client/assets/materials/*.tres, client/assets/equipment/*.json, .claude/done/work/w_798795f7f981/contract.json, receipts/R6/* (open every PNG; round1-codex.md is the previous review), receipts/R5/checkpoints/*.png (before). You may run the checkers read-only, writing only into a temporary directory: `python tools/check_kit.py --control`, and the Godot audits `--headless --path client --script res://harness/scene_audit.gd -- --control` and `res://harness/material_audit.gd -- --control`. Godot: C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe. Do not change tracked files.

Check each requirement and say whether the evidence supports it:
1. Roles in the files: does each .glb have one primitive per role, named through its glTF material, with the roles the builder assigns? Did the rebuild change any geometry other than the roles and the van windscreen (sizes, closed solids, outward winding, metre UVs, triangle counts)?
2. Painting: does every drawn equipment surface carry the material for its role, and every kit surface its kind's material? What happens to a surface with an unknown role, and is that safe?
3. Checks: can the scene audit, the material audit or check_kit pass while a surface carries the wrong role's material, a material outside the audited set, or a material that only took over an audited path? Can check_kit pass with a role name that home_base.gd does not map? Each new control must fail when its check is removed.
4. Materials: are the four role materials untextured ORMMaterial3D within the material audit's rules, and is anything about them unaudited that matters?
5. Scope: did anything change other than the roles, the windscreen, the three new materials, the painting, the three checkers, the run_harness.py node lookup, the contract and docs (no rule, service, HUD, lighting or camera change)?
6. Look: name what still makes the frames read as unreal, with the view where it shows (for the founder's next steps).

Describe each finding as a plain test case: the input state, the expected result and the actual result, with file and line. Report numbered findings, each tagged BLOCKING or NOTE. Finish with exactly two lines: `VERDICT: CLEARED FOR USE` or `VERDICT: BLOCKED`, then `REVIEWED-HEAD: <full sha of git rev-parse HEAD>`.

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "git rev-parse HEAD; git status --short; git diff --stat 395c73b -- client tools .claude/done; Get-Content -LiteralPath 'docs/REALISM-GROWTH-PLAN.md'; Get-Content -LiteralPath 'docs/HANDOFF.md' -TotalCount 150; Get-ChildItem -LiteralPath 'receipts/R6' -Recurse -File | Select-Object FullName,Length; rg --files --hidden -g SKILL.md 'C:/Users/Disaster Recovery 4/.codex/skills/code-review'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 427ms:
e5c4fd0cdc128338eab922159a29969837bad0e3
?? receipts/R6/round2-codex.md
 .claude/done/ACTIVE.json                        |   3 +-
 .claude/done/work/w_7711e1b7e40f/contract.json  |  70 ++++++++++++++++++++
 .claude/done/work/w_7711e1b7e40f/lock.json      |   9 +++
 .claude/done/work/w_798795f7f981/contract.json  |  70 ++++++++++++++++++++
 .claude/done/work/w_798795f7f981/lock.json      |   9 +++
 .claude/done/work/w_8abf17893a64/contract.json  |  70 ++++++++++++++++++++
 .claude/done/work/w_8abf17893a64/lock.json      |   9 +++
 client/assets/equipment/air_mover.glb           | Bin 48368 -> 49512 bytes
 client/assets/equipment/dehumidifier.glb        | Bin 52824 -> 53936 bytes
 client/assets/equipment/equipment-manifest.json |  10 +--
 client/assets/equipment/moisture_meter.glb      | Bin 12964 -> 15020 bytes
 client/assets/equipment/van.glb                 | Bin 52364 -> 55428 bytes
 client/assets/materials/glass.tres              |   7 ++
 client/assets/materials/trim.tres               |   6 ++
 client/assets/materials/van_paint.tres          |   7 ++
 client/harness/material_audit.gd                |  48 ++++++++++----
 client/harness/scene_audit.gd                   |  84 ++++++++++++++++++++----
 client/levels/l1_home_base/home_base.gd         |  21 +++++-
 tools/build_equipment.py                        |  78 ++++++++++++++--------
 tools/check_kit.py                              |  55 +++++++++++++++-
 tools/run_harness.py                            |   4 +-
 21 files changed, 499 insertions(+), 61 deletions(-)
# Realism, growth and expansion plan (draft v0.1, 11 October 2026)

Founder ask (goal set in session 5): growth, expansion, and graphic updates toward realism, so the game becomes
something people want to play and make part of their learning journey.

This is a plan, not a build. It changes no level, no rule and no asset. Everything below stays inside the BRIEF:
one world state, many renderers (the service owns every rule); fictional data; included free inference only,
no spend, no metered or rented compute (decision 13); under 150,000 triangles on screen and 2 GB of textures
resident; levels only as the manifest defines them. Where a step needs a founder decision it is marked D-n.

## Where we are (facts from the receipts)

- L1 is built and filmed: a textured concrete and beige-wall home base, five labelled areas, seven equipment
  props, HUD with six nav items and four stats, owner camera tilt-and-zoom. Scene budget used: 1,032 of
  150,000 triangles. Frame rate on this PC at 1080p: 144.9 fps average, 0 stalls (record-only).
- Review round 1 returned BLOCKED on checker gaps, not on look. Round 2 is running on eb1b569.
- The equipment props are procedural stand-ins (boxes); the dehumidifier renders dark (first thought inside-out; R2 measured it and its faces point outward, so the dark look came from the pre-R1 lighting).
  No vehicle mesh. No sky, no shadows from a real sky, flat ambient light. This is why the game reads as a
  diagram, not a place.

## What "realism" means here, in plain words

A frame should look like a photo of a real Queensland restoration yard on a weekday: sunlight with soft
shadows, a sky, worn concrete, equipment with real proportions and labels, a van, dust in the air, and a HUD
that looks like a business tool. Players should recognise the equipment from their own job.

Three things make that happen, in order of effect per hour of work:

1. Light and sky (biggest change, lowest cost). Today: flat colour background, constant ambient. Godot 4.7
   can do, for free, with no new assets: a sun with soft shadows, sky-based ambient light from an HDRI, screen
   space ambient occlusion (corners get dark), SDFGI (light bounces off the walls), glow, a filmic tone map,
   and a touch of fog. One Poly Haven HDRI sky (CC0, same licence as our textures) gives real reflections and
   sky light. Expected result: the same L1 scene looks like a photo instead of a drawing.
2. Real props (medium cost, biggest recognition win). Replace the box stand-ins with CC0 models (Poly Haven
   has 3D models under the same CC0 terms as its textures) and Blender-built equipment to real dimensions,
   then add decals and labels (brand-free). A van for the vehicle area. Worn-edge and dirt layers on the kit.
3. Detail and life (ongoing). Signage, pallets, hoses, cables, a whiteboard with the day's jobs from the
   service state, moisture-map boards, weather from the service's time zone (rain in Brisbane at 3 pm).
   Every visible fact must come from the service, so each of these is a renderer of state, never a rule.

## The free path (no decision needed, no spend)

| Step | What changes | Evidence that it worked |
|---|---|---|
| R1 Lighting pass on L1 | New Environment: HDRI sky (Poly Haven, CC0), sun shadows, SSAO, SDFGI, filmic tone map, light fog; camera exposure | Same filmed run; checkpoint PNGs re-filmed; benchmark stays over PRF-22 (60 fps avg, 45 fps 1 percent low) |
| R2 Equipment to real scale | Blender-built air mover, dehumidifier, moisture meter at real dimensions, with UVs and the kit material rule; fix the inside-out dehumidifier (R2 measured it: it was not inside-out; its dark look came from the pre-R1 lighting) | check_kit and scene audit pass; triangle count recorded; ASSET_LOG per file |
| R3 Kit wear | Second texture set per surface (edge wear, grime) from Poly Haven; material audit extended to the new slots | material audit controls caught |
| R4 Photo mode | Camera views for the review frames: wide, each area, close-up; already in home_base.gd VIEWS | Frames per view in receipts |
| R5 Yard and van | A van at the real size of its class (Toyota HiAce SLWB van) in the vehicle area, built in tools/build_equipment.py; a concrete apron of floor kit around the building so views end at a yard | check_kit and scene audit pass; tools/check_r5.py (van and apron placed); photo frames in receipts/R5 |

## Steps that need a founder decision

- D1 Poly Haven 3D models as an approved source. BRIEF lists Poly Haven for textures and skies only.
  Recommendation: approve, same CC0 licence, logged per file like the textures.
- D2 The seven art quality-bar points. The manifest and blueprint cite them for L18, L19 and L21, but no
  document in this repo lists them. They must be written down before any art is judged. Recommendation:
  draft them from Spec 03 next session and ratify as a manifest wording change (no level change).
- D3 Included free inference for props. Decision 13 allows it; this repo denies the generation MCP servers
  (artlist, higgsfield, minimax) in its settings, so any generated prop would be made outside this repo and
  imported with its licence logged. Recommendation: Blender and CC0 first; generation only for things
  Blender cannot do cheaply (fabric, cluttered shelves), each logged with provider terms.
- D4 Anything paid stays banned (stop condition 1). No decision needed unless the founder wants to change it.

## Growth and expansion: what to build next, in manifest order

The manifest is ratified; growth means finishing Tier A (the owner slice, L1 to L8) so there is a game loop
to play, then the levels that make the world bigger.

1. L2 Technician claim (prerequisite L1). The first job: a water-loss site, moisture zones on film, a
   decision card with four options, consequences from the service, return to home base with the change
   visible. This is the moment the game becomes a game.
2. L3 Workforce and recruitment, L4 baseline and first resource decision, L5 claim management.
3. L6 Regional map, Queensland: zoom from Australia to Queensland, claims as markers from service state.
   This is the expansion level: it makes the world feel bigger than one yard.
4. L8 Business coaching session: the first-session loop (business confirmed, warehouse seen, person invited,
   baseline seen, one decision, growth effect, next step) in one sitting, no registration wall.
5. L14 Growth, finances, succession and branches; L15 Equipment and supplier bay: the business grows on
   screen (second branch, bigger bay).
6. L21 Art direction pass and L22 Performance: the formal realism gate. R1 to R4 above are done early so
   L21 is a check, not a rebuild.

Learning journey: every level already maps to Spec 03 pathways (PLAYER_PATHWAY_MAP.md). Realism serves it
by making the simulated workplace recognisable; the evidence ladder (LEARNED to VERIFIED) and the rule that
simulation never creates professional status do not change.

## Order of work, next sessions

1. Finish L1: round 2 verdict, receipts, HANDOFF. (In progress.)
2. R1 lighting pass on L1 as its own commit with the full gate, verify and review (it changes tracked
   code, so it binds a new review). Record frame rate before and after.
3. Write L2 exact checks (docs/checks/L2-exact-checks.md) and show them before building, per the manifest
   rule. Build L2.
4. R2 equipment at real scale alongside L2 (the claim site needs the same equipment).
5. D2 quality-bar points drafted for ratification.

## Risks

- R-a Realism features cost frame time. SDFGI and SSAO are the expensive ones; PRF-22 (60 fps average,
  45 fps 1 percent low at 1080p medium) is the limit, measured by the existing benchmark, record-only until
  L22. Mitigation: presets (L22) and measure after every pass.
- R-b Look drifts from the rule "nothing shown that the service does not hold". Mitigation: decorative
  detail is allowed; any number, name, state or weather must come from state (NEG-6 already flags a
  decorative region with no operational data).
- R-c Asset provenance. Every file logged in ASSET_LOG with source and licence, md5 against the publisher
  where one exists (the texture check already does this).
# HANDOFF �?" Restoration World

## Session 6, part 3: R4 photo mode and IICRC research (read this first)

Done-gate contract v9 (w_30d324a55062): the seven R2 criteria plus C8, the filmed photo run.

- R3 (textures and the Poly Haven HDRI) waits for the founder: it needs a download, which needs the founder's word. R4 was done first.
- R4 (71780a8): five new camera views in home_base.gd (dispatch, drying storage, vehicle area, and close-ups from 1.6-1.9 m inside the equipment bay and drying storage). Camera poses only. client/harness/runs/l1-photo.json creates the fictional business and saves one frame per view (8 views).
- Receipts (08a9c06, receipts/R4): photo run ACCEPTED, 429 film frames decoded, 8 checkpoint frames at 1920x1080, film controls rejected; Phase 4 gate PASS.
- What the frames show (for the founder): the close-ups show the real-size air movers and LGR dehumidifiers clearly. Still unreal: the floor texture repeats in an obvious ring pattern, the vehicle area has no vehicle, and the yard ends in a grey void.
- verify on 08a9c06: C1-C4 and C6-C8 exit 0; C5 (the L1 filmed run) exit 1. It was the known stall, and this time the trace was kept: the run stopped at "capture wide: waiting for the frame to draw" (engine frame 153) and the film held 0 frames.
- Stall found and fixed. A heartbeat thread in run_executor.gd (RUN BEAT, every 5 s) showed that in a stall the engine keeps running (process frames rise about 26 a second) but stops drawing (drawn frames stuck at 18-20, or 155). Its main-thread half (RUN WINDOW) showed the cause: mode=1, can_draw=false, the film window was minimised. Godot does not draw a minimised window, so a capture waits for a frame that never comes. Loops on the uncommitted fix branch: 3 stalls in 8 runs, then 2 in 3 with the window report. The SDFGI/GPU guess was wrong. The founder said the film window kept coming to the front and interrupting other work, which is the likely source of the minimises.
- Fix: in Movie Maker mode only, the film window takes no focus (project.godot, window/size/no_focus.movie) and the run executor moves it past the right edge of every screen with its minimise button off; if it is still minimised it is restored off-screen and a RUN STEP line says so. run_level.py now keeps the whole client output in client-output.txt in every run's out directory. Controls: a run that minimises its own window at frame 40 fails (exit 1, can_draw=false) without the restore and passes with it (file restored byte for byte both times). With the fix: 6 of 6 and then 4 of 4 normal filmed runs passed; the window sat at x=5320, unfocused, drawing.
- Rule for later work (founder, 12 Oct): rendering runs stay in the background and must never take focus or come to the front.
- Cross-vendor review round 1 (receipts/R4/round1-codex.md, REVIEWED-HEAD 3804978): VERDICT BLOCKED, three findings: the storage close-up camera stood outside the room; the minimise restore also ran in ordinary and headless runs; the C8 recipe held a carriage return (JSON "\\r" in %TEMP%\\rw-r4-verify). Fixes in 5770ce7 (camera at (7.7, 1.6, 5.5) inside drying storage; restore only in non-headless Movie Maker runs; contract v10 w_2a248b5175ae with a forward slash). Minimise controls rerun on the guarded code: fail without the restore (exit 1), pass with it (exit 0). Receipts e7ff290; donectl verify PASS on 480ea28 (C1 to C8).
- R4 CLEARED. Cross-vendor review round 2 (receipts/R4/round2-codex.md, REVIEWED-HEAD 480ea28): VERDICT CLEARED FOR USE, no blocking finding; all three round 1 findings confirmed resolved; the reviewer decoded all 428 film frames. Notes kept as follow-ups: 425 VK_ERROR_OUT_OF_HOST_MEMORY presentation errors in the off-screen film run (frames and film still decode); the window is moved off-screen after it is created, so a brief appearance at start is not ruled out; no local deadline inside the executor (run_level's 180 s limit bounds it); image checks do not prove a frame shows its named view; realism gaps (repeated floor rings, flat paint, empty office and dispatch, no vehicle, grey surroundings). R4 is ready for the founder to accept.
- R5 yard and van (faab02c; contract v11 w_4989e0e3de9c, C1 to C9): a van at the real size of the Toyota HiAce SLWB van class (1.950 x 2.280 x 5.915 m, wheelbase 3.860 m, from the Toyota Australia spec table Aug 2025) built in tools/build_equipment.py (588 triangles) and placed in the vehicle area with its rear to the bay door; 42 apron floor slabs around the building (apron_cells()); vehicle-area label raised to 2.9 m. The three older props were not rebuilt (a fresh Blender export changes their bytes, not their geometry, so the committed files were kept). New tools/check_r5.py (C9, six controls caught). check_kit PASS, scene audit PASS (98 meshes, 5,356 triangles, 17 controls caught). Receipts ebd9273: photo run PASS, Phase 4 PASS; donectl verify PASS. The van uses the one equipment paint, so it is all yellow with no glass or lights; a second material per prop is the next step.
- R5 review round 1 (receipts/R5/round1-codex.md, REVIEWED-HEAD 005340f): VERDICT BLOCKED, two findings: (1) check_r5.py read source text, so a world that never drew the van or the apron passed C9; (2) the van front stood 0.36 m past the vehicle area (x 8..14). Fixes: the scene audit now checks the built scene (_check_yard: a van is drawn with its drawn outline inside the vehicle area floor; at least 40 apron slabs outside the areas), with three controls (van not drawn, apron not drawn, van front past the area) caught, and all three reported missed with the check off (exit 1); check_r5.py keeps only the data checks (4 controls); the vehicle area is now x 8..16 (two more slabs; the 0.15 m wall at x 8 left only 1 cm for a 5.915 m van), the van stands at x 11.6 (drawn x 8.64..14.56), the apron range grew to x -1..19 (46 slabs). Scene: 104 meshes, 5,428 triangles. Contract v12 (C4 covers the yard, C9 is the data check).
- R5 review round 2 (receipts/R5/round2-codex.md, REVIEWED-HEAD 2e6ec1b): VERDICT BLOCKED, one finding: a hidden van or apron mesh still counted as drawn; note 5: the vehicle floor came from declarations and stacked apron slabs counted once each. Fix (scene_audit.gd only): a mesh counts only when it and every parent is visible; the apron counts distinct cells; every vehicle-area floor cell must be drawn. Five new controls caught; with the checks off, four are reported missed (exit 1).
- R5 review round 3 (receipts/R5/round3-codex.md, REVIEWED-HEAD f4f8378): VERDICT BLOCKED, one finding: a mesh with render layers 0 still counted as drawn. Fix (scene_audit.gd only): a mesh counts only when its layers overlap the cameras' cull mask (Godot default 0xFFFFF, checked by a control). Two new controls caught; with the check off, both reported missed (exit 1).
- R5 review round 4 (receipts/R5/round4-codex.md, REVIEWED-HEAD 9b2265c): VERDICT CLEARED FOR USE. R5 is cleared; acceptance and any push are the founder's. Next: R6, a second and third material per prop (paint, trim, glass).
- Research (ebc6260, docs only): docs/research/IICRC-S500-facts.md (S500 2021 facts in our own words with section references, from the founder's Drive; no standard text copied) and docs/research/IICRC-school-media.md (training-video links from IICRC-approved schools, including an Australian flood house; links only, nothing downloaded, titles not yet watched).

## Session 6, part 2: R2 equipment at real scale

Done-gate contract v8 (w_0aff42f806d3): the six R1 criteria plus C7, the mesh inventory check with the R2 rules.

- Real sizes: client/assets/equipment/real-dimensions.json records each class with its published figures and source URL (air mover: B-Air VP-50H class; LGR dehumidifier: Dri-Eaz LGR 3500i class; pin meter: Protimeter Mini class). Brand models are size references only. The builder does not read the file.
- tools/build_equipment.py rebuilds the three props in Blender 4.5 at those sizes, with more parts (snail-shell housing, grille louvres, wheels, handles, pins), closed solids and metre UVs on every triangle. Built size within 2.3% of real on every axis. Triangles: air mover 544, dehumidifier 592, moisture meter 136; 4,264 on screen (was 1,032).
- tools/check_kit.py now reads each equipment piece's size from its vertex positions and requires every axis within 10% of the real size, refuses a node transform, requires every closed part to be wound consistently and outward with outward normals, and requires UVs. Five new controls (half scale, inside-out, one flipped face, inward normals, no UVs); ten in all, all caught. Run on the old stand-ins it fails every piece on size and UVs.
- The L1 note said the dehumidifier was inside-out. Measured: it was not (signed volume positive, all normals outward). Its dark look came from the pre-R1 flat lighting.
- client/harness/scene_audit.gd checks metre UVs on equipment too; new control (dehumidifier UVs at half scale) caught; with the old kit-only check it is reported not caught (exit 1). 16 controls.
- Benchmark after R2 (receipts/R2/l1-after-r2.json, exported player from 8f90249): 144.9 fps average, 137.5 fps 1 percent low, 0 stalls, worst frame 96.9 ms. This is NOT evidence that R2 is faster than R1 (104.6). The average frame time, 6.902 ms, equals the before-R1 run to four digits and the 99th percentile is 7.0 ms, which looks like a frame-rate ceiling near 145 fps outside Godot (the display refresh rate could not be read here). So this run cannot show what R2 costs, and the R1 drop to 104.6 is unexplained. Both pass PRF-22; record-only before L22. Follow-up: find the ceiling (driver frame limiter or display) before L22 makes the benchmark binding.
- Cross-vendor review round 1 (receipts/R2/round1-codex.md, REVIEWED-HEAD f761fc4): VERDICT BLOCKED, two BLOCKING findings in check_kit.py. (1) A sparse accessor could override every position with half its value; the checker read only the base buffer, so a half-size file passed. Fix: equipment files may use no glTF extension, no sparse accessor, no morph target and float positions only; controls (sparse halving, declared extension) caught; with the sparse refusal removed the control is reported missed (exit 1). (2) Closed parts were joined through shared points, so an inward shell touching the body at one vertex hid inside the body's positive volume. Fix: parts join through shared edges only; control (inward tetrahedron touching at one vertex) caught; with point joining restored it is reported missed (exit 1). Also from the review: the scene audit now measures each placed equipment mesh as Godot loaded it against the real size, a second reader beside check_kit; control (half size with half-size UVs, so metre UVs still hold) caught, missed with the check off (exit 1). check_kit: 13 controls; scene audit: 17. ASSET_LOG inventory total corrected (note 8). Notes kept as follow-ups: equipment is partly hidden by walls in the wide and office views and the moisture meter by the foreground wall in the equipment-bay view (6); flat paint, empty rooms and grey surroundings still read as a diagram (6); the benchmark ceiling and missing build digest (9).
- Cross-vendor review round 2 (receipts/R2/round2-codex.md, REVIEWED-HEAD 0ac2a92): VERDICT BLOCKED, one BLOCKING finding: check_kit measured every mesh in the file, so an unused full-size mesh hid a half-size mesh that the scene draws. Fix: an equipment file must have exactly one scene, no animation or skin, and every mesh drawn by a node of that scene; only drawn meshes are measured. Control (the reviewer's case) caught; with the refusal off it is reported missed (exit 1). check_kit: 14 controls. Note 8 fixed: the empty-post control now gives the post mesh path back, and an untouched world is audited after all controls (with the restore removed, that check fails with exit 1; with it, the equipment controls no longer report empty posts). Note 3: REALISM-GROWTH-PLAN.md now says the dehumidifier was not inside-out. Round 1 findings confirmed resolved.
- Cross-vendor review round 3 (receipts/R2/round3-codex.md, REVIEWED-HEAD 7491854): VERDICT BLOCKED, one BLOCKING finding: a second buffer embedded as a data URI held half-size data that is drawn, while check_kit read the full-size bytes in the BIN chunk. Fix: the equipment data layout is now an allow-list (one buffer stored in the BIN chunk with no uri, every buffer view inside it, every accessor inside its view); anything else is refused. Controls (data-URI buffer, accessor outside its view) caught; check_kit 16 controls. The scene audit's real-size check (Godot's own reader) stays as the second line.
- Cross-vendor review round 4 (receipts/R2/round4-codex.md, REVIEWED-HEAD 0d0b9c9): VERDICT CLEARED FOR USE, no blocking finding. All round 1 to 3 cases caught, each control reported missed when its fix is removed; the reviewer found no further glTF route by which check_kit reads different geometry from what Godot draws (a bounded result). Notes kept as follow-ups: NaN normals or UVs are not explicitly refused by check_kit or the scene audit (invalid glTF; robustness work); the wide view hides most equipment behind walls, the office view crops the storage label, and the moisture meter cannot be identified behind the equipment-bay foreground wall (camera views, plan step R4); flat paint, solid inlets, empty rooms and grey surroundings still read as unreal; the benchmark ceiling and missing build digest stay open. The plan introduction was corrected on the dehumidifier after the review (docs only). R2 is ready for the founder to accept.
- Filmed-run stall seen again on 12 Oct (receipt run on 054b321): the client was stopped at the 180 s cap with exit 1, the film grew to 625 MB with no finalised frames, and only the wide checkpoint was saved, so it stopped after the first capture. Its RUN STEP lines were printed to the console and not kept, so where it stopped is not known. The immediate re-run passed (281 frames). Follow-up: run_level.py should save the full client output to a file in the out directory whenever a run fails.
- home_base.gd: the two drying-storage dehumidifiers moved 5 cm apart each (x 4.75 and 5.45) so the real-width units do not overlap. Nothing else in the scene changed.

## Session 6: R1 lighting pass

Founder goal in force: growth, expansion and realism (docs/REALISM-GROWTH-PLAN.md). L1 is CLEARED (round 5, below). R1, the first realism step, relights the home base only. Done-gate contract v7 (w_207b1d16370b): the five L1 checks unchanged plus C6, the look audit.

- Environment: Godot's built-in physical sky (no download), sky ambient and reflections, filmic tone map (exposure 1.3), SSAO, SDFGI, glow, light fog. Sun: warm, energy 1.3, angular distance 0.5 (soft shadows), 60 m shadow distance. home_base.gd now builds both in build_environment() and build_sun(); nothing else in the scene changed.
- client/harness/look_audit.gd (new): checks the sky background, sky ambient (the sky gives at least 0.75 of it) and sky reflections, filmic tone map, SSAO, SDFGI, glow, light fog, sun shadows with a soft edge; thirteen controls. It does not check exposure, effect strengths, sun colour or energy, or shadow distance. On the pre-R1 environment it reports seven failures (exit 1).
- Benchmark before R1, current build, home base scene: 144.9 fps average, 138.2 fps 1 percent low, 0 stalls, worst frame 57.7 ms (two short headless audit runs overlapped the measurement; the average equals the earlier L1 record). After: receipts/R1/l1-after-r1.json.
- Filmed-run stalls: three runs (23:20, 23:32, 00:11) sent the first command and saved no frame. Cause not found; eight capped repeat runs did not stall. The client timeout is now 180 s and the run executor prints a RUN STEP line before and after each wait it makes itself: the test-service check, the setup, the first refresh, each command send, each refresh after a command, the camera move and each checkpoint capture (waits inside those calls are not traced).
- Cross-vendor review round 1 (receipts/R1/round1-codex.md, REVIEWED-HEAD 2fb38cf): VERDICT BLOCKED, one BLOCKING finding: the look audit checked only the ambient source, so the sky source with a zero sky share and a flat ambient colour passed. Fix: the sky must give at least 0.75 of the ambient light; new control (sky source, share 0, flat colour) caught; with the check removed the control is reported not caught (exit 1). Notes acted on: the audit's coverage claim is narrowed (5), and RUN STEP lines now cover the test-service check, setup, first refresh, each send and each refresh (9). Notes kept as follow-ups: the frame still reads as a diagram (2), drying storage and dispatch are cropped in the close views (3, 4), the benchmark receipts carry no build digest (7), the plan named a Poly Haven HDRI and R1 used the built-in sky (10).
- Cross-vendor review round 2 (receipts/R1/round2-codex.md, REVIEWED-HEAD 6ce1729): VERDICT CLEARED FOR USE, no blocking finding. Round 1 finding resolved (13 look controls caught); film 282 frames decoded on 3dc6aee; benchmark above PRF-22. Notes carried as follow-ups: the frame still reads as a diagram (grey surroundings, empty rooms, primitive equipment, repeated floor); drying storage and dispatch are cropped in the close views; the benchmark receipts carry no exported-build digest; the plan named a Poly Haven HDRI and R1 used the built-in sky (the HDRI needs the founder's word); internal waits inside called methods are not traced. R1 is ready for the founder to accept.
- Follow-ups found: the camera looks down past the yard into a flat grey void (the physical sky's ground); a ground beyond the yard needs an audited kit tile. The R1 review brief is docs/checks/R1-REVIEW-PROMPT.md.
- D2 draft: docs/checks/ART-QUALITY-BAR.md lists the seven quality-bar points, taken from Spec 03 section 9.3 "Visual language" (seven design goals). That these are the manifest's seven points is an inference for the founder to confirm. Spec 03 says stylised-realistic, not unnecessarily photorealistic; the draft flags this against the realism goal.
- L2 exact checks: docs/checks/L2-exact-checks.md (draft, committed after the R1 review). The founder approves them before L2 is built.

## Session 5, part 2: L1 built

Founder decisions this part: all six Poly Haven texture files OK (recorded per file in textures-manifest.json, commit 98ad4dd) and "go ahead with L1". All local; nothing pushed, merged, published or paid for. The shell was locked out once by a cwd drift into client/; the founder made a temporary junction client\docs -> docs, the shell was moved back to the root and the junction was removed (Python os.rmdir; docs/ intact, 39 files).

L1 (UNI-2953) per docs/checks/L1-exact-checks.md, built and checked:
- Service (worktree D:/ug-wt-rw-service, branch rw/uni-2951-service, commit b21b9322 on top of 29974287, 36e1e6d7, 1d982737 and 8deff5f5): `create-business` command (exact key set; address line1/suburb/region/postcode/country). The service owns the address rule: country AU or NZ, region an AU state/territory code or an NZ region name, postcode four digits; a refused address returns `invalid-address` with a reason (`country-outside-au-nz`, `region-unknown`, `postcode-invalid`), HTTP 400, and the attempt log now carries that reason. Currency (AUD/NZD), time zone (per AU state; Pacific/Auckland), four separate zero stats (Reputation, Business Credits, Capability, Industry Contribution) and the five home-base areas are set by the service; a client-supplied currency, stat or area is an invalid command; one business only; the address check runs before the "already exists" check. The command needs the `owner` role; the single local test identity holds `technician` and `owner`. Schema v1 extended (business, homeBase, Country, Currency, AreaId, AddressReason); rw_types.gd regenerated (gains `create_business`). check.cmd: 118 vitest tests and strict tsc pass, exit 0 (106 at 1d982737; rounds 1 to 3 added the region regression, enum reachability, frozen-event and frozen-attempt cases).
- Client: client/levels/l1_home_base/home_base.gd (main scene; the Phase 4 placeholder client/main was removed) builds the home base from the kit: 18 floor slabs, 21 walls (6 with doors), 9 posts, 7 equipment props with a new untextured material client/assets/materials/equipment_paint.tres; five areas (office, dispatch, equipment bay, drying storage; vehicle area is an open slab) labelled from the service's homeBase.areas; owner camera tilts and zooms from a wide start to the wide shot over 3 s; client/ui/hud.gd shows the six-item nav, the four-stat header and a service panel, every value from the service state ("-" when the service holds none); `displayed_state()` returns what is on screen. 8 gdUnit tests pass (three new: create_business wire shape; HUD shows only service values; HUD snapshot reads the labels, not a cache).
- Filmed run: client/harness/runs/l1-home-base.json, four raw commands (valid AU profile accepted; US address refused `invalid-address`/`country-outside-au-nz`; profile missing its postcode refused `invalid-command`; second NZ profile refused `invalid-stage`), 30 assertions, checkpoints wide (after action 1), office (after 3), equipment-bay (after 4). tools/run_level.py (new) films with Movie Maker at 30 fps 1920x1080, saves a frame per checkpoint after moving the camera to that view, accepts the record with check_completion against the service attempt log, compares the display snapshot at each checkpoint with the recorded service state (RUL-1), checks the film (declared frames must equal frame chunks present) and the frames (resolution, not blank), and runs fifteen controls. Result: ACCEPTED, 30/30, 281 frames, LEVEL RUN: PASS (receipts/L1/level-run.json, record, service evidence, checkpoints/*.png). run.avi (size and sha256 recorded in level-run.json for the current film) stays on disk and is gitignored.
- Audits: client/harness/scene_audit.gd (new): nothing draws except MeshInstance3D and Label3D nodes (a CSG shape, MultiMesh, particles, sprite or decal fails); every mesh is from an audited kit/equipment .glb (a primitive is a placeholder), has geometry, carries the audited material for its kind, metre UVs (every triangle edge as long in UV as in metres), five area anchors and labels, on-screen triangles under 150,000. Result: 55 meshes, 1,032 triangles, PASS, 15 controls caught. material_audit.gd now also checks normal_scale = 1 and the untextured material: PASS, 3 materials, 12 controls caught. These close review A2 notes 3, 4, 5 and 6.
- Phase 4 gate: 14/14 PASS including 6 controls (receipts/phase4/, re-run after the round 1 fixes; the receipts name the client commit they were run on).
- Performance: tools/bench.py on the exported player with the home base scene, record-only (receipts/L1/l1-bench.json; numbers vary with desktop load). A defect found on the way: with a relative `--out` (as `--out receipts/L1`) the release player ran the whole measurement and then crashed with exit 3221225477 (0xC0000005) writing its report, 5 runs of 5; with an absolute path it passed 5 of 5. Cause: FileAccess.open fails on a relative OS path in the exported player and the report was written through the null handle. Fix: bench.py makes the path absolute, benchmark.gd refuses a relative path and checks the file handle (exit 4 with an error on stderr instead of a crash); the player was re-exported and the gate re-run; control: the new player given a relative path exits 4 with no file and no crash. Official run with the live service: 43,479 frames, 144.9 avg fps, 141.5 one-percent-low fps, 0 stalls (receipts/L1/l1-bench.json). An earlier guess (an HTTP read in flight during the scene swap, in client/core/http_json.gd) was reverted: it did not change the outcome.
- Done-gate contract w_bf94c672e16a (v6, supersedes v5 w_53cfabe1dcef; 5 criteria: service checks via tools/service_check.py, types current, material audit, scene audit, filmed run). v5 could never pass: donectl runs recipes with a System32-only PATH and no APPDATA, so node, godot_console, the version-control binary and the per-user Pillow were all invisible (C1, C2, C5 failed at 35d62ef and 76b03c4). Fixed in 76b03c4 (frame check reads PNGs with the standard library) and a523837 (tools fall back to the WinGet link under USERPROFILE and the standard Node and Git install directories). verify at a523837: C1..C5 all exit 0 (logs under ~/.cache/donectl/w_bf94c672e16a/). The gate state file .claude/done/work/*/state.json is now untracked (verify rewrites it, which dirtied the tree); the result for the final commit is re-run there.
- Cross-vendor review round 1 (receipts/L1/round1-codex.md, REVIEWED-HEAD 7814ce6): `VERDICT: BLOCKED`, six BLOCKING findings: (1) AU region membership used `in` on a plain object, so `toString`/`constructor`/`__proto__` pass as regions, the service commits revision 1 and then throws with no attempt logged (scenario.ts:142, world-service.ts:171); (2) scene audit ignores `material_override` (scene_audit.gd:69); (3) a procedural ArrayMesh given an audited resource path passes as kit (scene_audit.gd:59); (4) HUD `displayed()` returns the cached `_shown`, not the label text (hud.gd:73/89); (5) schema parity tests check AU/AUD membership, not the complete reachable sets (schema.test.ts:66); (6) level-run.json names client 98ad4dd (dirty tree at filming), not the reviewed code (BRIEF.md:59). Notes (not blocking): address check is format only; film checker does not decode frame payloads; instance scale escapes the UV check; world-service.test.ts:339 compares two JSON copies; material audit checks three texture slots while ASSET_LOG says every slot; ASSET_LOG still said texture approval pending. Round 2 follows the fixes.
- Round 1 fixes (client commit after dfafee6; service 36e1e6d7): (1) addressReason uses Object.hasOwn; regression cases for toString/constructor/__proto__/hasOwnProperty/valueOf in scenario.test.ts and world-service.test.ts (refused region-unknown, logged 400, nothing committed; they fail with the old check). (2) scene_audit.gd fails any instance with material_override or material_overlay; control: material_override on a floor. (3) scene_audit.gd loads every audited .glb from disk, hashes each surface's arrays and requires every placed surface to match one of its file's hashes; control: a BoxMesh ArrayMesh given the path floor_2x2.glb::forged and the floor material. (4) hud.gd displayed() reads the nav buttons, stat labels and the service-panel value labels back from the controls (the service panel is now a two-column grid of labels); gdUnit test test_hud_displayed_reads_the_labels_not_a_cache edits a label behind the HUD's back and expects the snapshot to follow it; 8/8 tests pass. (5) schema.test.ts compares the complete Country and Currency sets produced by the AU and NZ paths with the enums. (6) run_level.py records client_tree_clean and service_tree_clean (porcelain status, receipts and .claude/done excluded) beside the commit hashes, and receipts/L1 is re-filmed on committed code so level-run.json names the reviewed client commit with a clean tree. Notes fixed too: film frame chunks must carry JPEG images (control: sixty empty chunks); instance scale is a scene-audit finding (control: floor scaled by two); the untextured material check covers every texture slot; world-service.test.ts:339 compares with the original attempts; ASSET_LOG records the founder's texture OK. Scene audit: 55 meshes, 1,032 triangles, 10 controls caught; material audit 12 controls caught. Not re-done: receipts/L1/l1-bench.json (record-only) was recorded on the pre-round-1 player build; the Phase 4 gate re-exports the player and records its own benchmark.
- Cross-vendor review round 2 (receipts/L1/round2-codex.md, REVIEWED-HEAD eb1b569): `VERDICT: BLOCKED`, two BLOCKING findings: (1) the scene audit accepts a material by its resource path, so a ShaderMaterial that takes over the canonical floor path passes (scene_audit.gd:82); it must compare the attached material with the one on disk. (2) schema parity has no whole-set reachability test for CommandType, Choice and ServiceMode (schema.test.ts:21). Notes: film check accepts JPEG markers with no image between them; accepted events are mutable in process through service.events (scenario.ts:103); the scale check skips the World root (scene_audit.gd:149); HANDOFF counts in the first bullets were stale (now corrected). All six round 1 findings were confirmed resolved: 55 meshes, 1,032 triangles, 10 scene controls and 12 material controls caught; 4 actions, 30 assertions, 10 run controls; 281 frames decode; the film hash matches. Round 3 follows the fixes.
- Round 2 fixes (client commit after e54b929; service 29974287): (1) scene_audit.gd loads each audited material from disk past the resource cache (CACHE_MODE_IGNORE) and requires the attached material to equal it property by property, resources compared by path; control: a ShaderMaterial that takes over the floor path, caught. (2) schema.test.ts proves CommandType, Choice and ServiceMode are exactly the accepted sets (an extra enum value fails). Notes: frame chunks must hold a JPEG with a frame header and a scan, at least 1 KiB (control: bare markers, caught); the scale check includes the World root (control: root scaled by two, caught); accepted events are frozen through their address (tests assert the TypeError). Scene audit: 12 controls caught; filmed run: 11 controls.
- Cross-vendor review round 3 (receipts/L1/round3-codex.md, REVIEWED-HEAD 95fbc62): `VERDICT: BLOCKED`, one BLOCKING finding: a CSGBox3D or a MultiMeshInstance3D added to the world is never collected (home_base.gd _meshes gathers MeshInstance3D only), so it escapes every check and the triangle count. Notes: the film checker accepted JPEG markers with padding between them (12); attempt entries were frozen one level deep (13); HANDOFF first bullets still said ten run controls and seven scene controls, and "every mesh" was too broad (14); the geometry hash ignored the primitive type and nested resources compare by path (6); the address and time-zone rules cover AU states and NZ regions, not Broken Hill or the Chatham Islands (3, 4; the L1 fixture is Brisbane, no change). All round 2 findings confirmed resolved; 117/117 service tests; all 281 frames decoded independently.
- Round 3 fixes (client commit after 2b12e91; service b21b9322): (1) scene_audit.gd fails any VisualInstance3D in the world that is not a MeshInstance3D or a Label3D; controls: a CSGBox3D, a MultiMesh of boxes. Notes fixed too: the geometry hash covers the primitive type (control: the floor arrays drawn as lines); run_level.py walks every frame's JPEG marker segments (lengths must chain; quantisation and Huffman tables; frame header at 1920x1080; a scan with at least 1 KiB of data; end marker; controls: markers around padding, a well-formed JPEG at half resolution; the real film still passes); world-service.ts deep-freezes every attempt entry (test writes to input and state, both throw; shown to fail without the fix); counts and the "every mesh" wording corrected here, in L1-exact-checks and ASSET_LOG. Not changed: address and time-zone coverage (notes 3, 4) stays as the manifest words it, AU or NZ only, per-state zones. Scene audit: 15 controls caught; filmed run: 13 controls; 118 service tests. Round 4 follows.
- Cross-vendor review round 4 (receipts/L1/round4-codex.md, REVIEWED-HEAD 7b4843f; started by the Phase 4 harness session at the founder's request, committed here): `VERDICT: BLOCKED`, one BLOCKING finding: the film check walked JPEG segments without decoding, so 60 hollow payloads (empty tables, size-only frame header, padding for a scan) passed while a decoder rejects them. Notes: the scene controls after the path-takeover control also reported a floor-material mismatch (6); address validation is format only (3); material equality compares texture paths, not pixels (5); RUL-1 is checked at checkpoints (8). Round 3 finding confirmed resolved; 15 scene controls and 13 run controls pass.
- Round 4 fixes: (1) client/harness/film_decode.gd decodes every frame chunk with Godot's JPEG decoder and requires 1920x1080 and at least 50 colours on a 64 x 36 sample grid (the L1 film's poorest frame shows 106; a decodable JPEG whose scan is padding shows 5); run_level.py uses it in place of the Python structure walk, failing closed if Godot cannot run; controls: the reviewer's hollow payloads, a decodable JPEG at half resolution, a decodable JPEG with no picture (fifteen run controls in all). (2) scene_audit.gd gives the floor path back to the original material after the takeover control and audits an untouched world to prove nothing leaked. (3) run_level.py stops the whole Godot process tree if the filmed client times out (the WinGet shim had left the engine running after a timeout; two verifies hung at 23:20 and 23:32 on 11 Oct, cause not found, a direct run of the same recipe in the gate environment passed in 43.5 s). Round 5 follows.
- L1 CLEARED. Cross-vendor review round 5 (receipts/L1/round5-codex.md, REVIEWED-HEAD 71afd2a): `VERDICT: CLEARED FOR USE`, no blocking finding. Evidence bound to that head: filmed run on bfc5bc2 (ACCEPTED, 281 frames all decoded, 15 run controls; only receipt files changed after filming), Phase 4 gate 14/14, donectl verify PASS with C1 to C5 PROVEN, service b21b9322 (118 tests). Notes carried as follow-ups, none blocking: address validation is format only (postcode 0000 accepted; the accented NZ region Manawat��-Whanganui is refused); display snapshots are checked at checkpoints, not every frame; the scene audit hash ignores blend shapes (no bypass shown); png_check does not verify PNG checksums (the receipt PNGs decode); one service test title names time-zone, stat and area tampering but exercises currency and homeBase only. Under the manifest DONE rule L1 now has every item; the founder accepting this receipt closes it. Pushing needs ship.py with a review of the exact commit pushed; HEAD carries receipt and HANDOFF commits after 71afd2a, so pushing HEAD needs a fresh review, or 71afd2a is pushed itself.
- Founder goal set this part: growth, expansion and realism. Plan written at docs/REALISM-GROWTH-PLAN.md (draft v0.1; free lighting pass first, then L2; decisions D1 to D4 listed there). The `/spm` skill is user-invoked only, so the plan was written as ordinary work.

Open from L1: the dehumidifier prop renders dark from every side (faces likely inside-out in tools/build_equipment.py); left as a follow-up because the equipment files are reviewed Phase 5 artefacts. No vehicle mesh exists; the vehicle area is a labelled slab. Equipment props still have no UVs or textures.

Founder decisions open: sending commits to the remote (unchanged from Session 4; a review binds to the exact commit, and the service branch now carries 1d982737, 36e1e6d7, 29974287 and b21b9322 unpushed). Next: L2 (technician claim) and L3 (workforce) both list L1 as their only prerequisite; write their exact checks and show them before building.

---

## Session 5 update

Phase 5 (UNI-2952) continued, textures step. All local; nothing pushed, merged, published or paid for.

Found at start: six Poly Haven jpg files already in client/assets/textures (written 11 Oct 19:11-19:12, no log entry, no founder OK recorded, not committed), and receipts/roundP12-codex.md uncommitted: review P12 returned `VERDICT: CLEARED FOR USE`, REVIEWED-HEAD 1b193f6 (Phase 5 start commit; Phase 4 harness re-checked, no blocker, notes unchanged). Also .claude/settings.json.bak-20261011, an untracked backup of the hook settings whose only difference is `${CLAUDE_PROJECT_DIR}/` in front of the two hook script paths; the tracked settings.json is unchanged. Left in place.

Done this session, commit 61562b5 (done-gate contract w_414f5155ae49 v3, 3 criteria, `donectl verify` PASS bound to 61562b5: C1 check_textures, C2 check_kit, C3 material_audit with control, all exit 0; v1/v2 were superseded only to fix the Godot executable path in the C3 recipe, since cmd.exe does not resolve the WinGet link; two local-only lines were added to .git/info/exclude for the settings backup and the Godot log folder a headless run creates under client/Godot/):
- Provenance: each texture's md5 equals the md5 Poly Haven publishes (api.polyhaven.com/files), licence CC0 1.0, 2,911,397 bytes total. Logged per file in client/assets/textures/textures-manifest.json and ASSET_LOG.md. Checker tools/check_textures.py re-fetches the publisher md5 live; a network failure is UNPROVEN (exit 2), never a pass. Control: a stray file in the folder makes it FAIL.
- Kit rebuilt with UVs in world metres (tools/build_room_kit.py `uv_metres`); tools/check_kit.py checks TEXCOORD_0, sha256 vs manifest, triangle budget. Control: the previous .glb files have no TEXCOORD_0.
- Two ORMMaterial3D materials (concrete_floor, beige_wall), audited in headless Godot by client/harness/material_audit.gd (slots, 1024 px, GL normal, uv1_scale = 1 / physical size). Control (`-- --control`): a broken material raises 6 findings.
- gltf-transform re-run on the rebuilt kit: 48 to 52 bytes saved per file, originals kept.
- Phase 4 gate re-run on client 61562b5 / service 8deff5f5: 14/14 PASS including 6 controls (receipts/phase4/, exit 0), so the new assets did not break the export scan, smoke probe or benchmark.
- Cross-vendor review A1 (receipts/roundA1-codex.md, REVIEWED-HEAD e4658ff): `VERDICT: BLOCKED`, four BLOCKING findings, all checker gaps, none about the assets: (1) equipment .glb files never opened or inventoried; (2) triangle counts read from the manifest, not the files; (3) material slots matched by file name, so a renamed map passes; (4) roughness channel remap, normal Y inversion and tiling never checked. Notes: fixed material list, control not per-check, file totals are not scene budgets, sha256/authors/physical size unchecked, live provenance UNPROVEN in the reviewer's offline sandbox.
- Review A2 (receipts/roundA2-codex.md, REVIEWED-HEAD ddd7823): `VERDICT: CLEARED FOR USE`. All four A1 findings resolved with file and line. The reviewer independently decoded all eight GLBs (212 triangles, hashes match, UVs match the metre projection) and confirmed the ARM/ORM channel order and +Y normals against Godot's documentation. Six NOTES, none blocking: (1) live publisher provenance stays UNPROVEN inside the reviewer's offline sandbox, and `--control` there exits 1 because the publisher-mismatch control needs fetched data (on this PC with network it passes); (2) authors and physical size are checked for presence, not correctness; (3) a UV-scale regression inside a GLB would pass check_kit (only presence of TEXCOORD_0 is checked); (4) a GLB with its BIN chunk removed would pass check_kit; (5) normal_scale 0 would pass the material audit; (6) scene budgets stay deferred to L1. Carry (3), (4), (5) into the L1 checks when a scene first uses the kit.
- Phase 4 gate re-run on client ddd7823 / service 8deff5f5: 14/14 PASS including 6 controls (receipts/phase4/, exit 0).
- Round A2 fixes (this session): tools/check_kit.py hashes, parses and counts both kit and equipment from the GLB accessors and compares to the manifests, inventory both ways, `--control` plants five defects; tools/check_textures.py checks sha256, authors, physical size and that the file name matches the entry's asset and map, `--control` plants six defects; client/harness/material_audit.gd binds each slot to the canonical path and manifest asset+map, checks texture_repeat, reads each texture's .import (identity channel remap, normal_map_invert_y false, roughness/src_normal empty, size_limit 0, mipmaps on, compress/mode 2 VRAM) and reconciles the materials folder against the audited set, `--control` plants ten defects each asserted by its own finding. The six .import files were switched to mipmaps on and VRAM compression (what Godot's detect_3d would do on first 3D use) and re-imported. ASSET_LOG now calls the sums inventory totals.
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


C:/Users/Disaster Recovery 4/.codex/skills/code-review\SKILL.md
FullName                                                                                        Length
--------                                                                                        ------
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\R6\client-output.txt                   3527
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\R6\l1-photo.record.json               13398
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\R6\l1-photo.service-evidence.json      3336
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\R6\level-run.json                      1889
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\R6\round1-codex.md                   302935
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\R6\round2-codex.md                     1195
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\R6\run.avi                         75817690
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\R6\checkpoints\dispatch.png         2051932
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\R6\checkpoints\drying-storage.png   2421629
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\R6\checkpoints\equipment-bay.png    1908363
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\R6\checkpoints\equipment-close.png  2313904
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\R6\checkpoints\office.png           1606250
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\R6\checkpoints\storage-close.png    1928383
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\R6\checkpoints\vehicle-area.png     2085903
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\R6\checkpoints\wide.png             1941839



exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'C:/Users/Disaster Recovery 4/.codex/skills/code-review/SKILL.md'; Get-Content -LiteralPath 'tools/build_equipment.py'; Get-Content -LiteralPath 'tools/check_kit.py'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 235ms:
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
"""Builds the core training-equipment props headless in Blender, one .glb each (Phase 5 UNI-2952; real scale since R2).

Run:  blender --background --python tools/build_equipment.py -- <out dir>
Modelled in this script from simple solids (source: this script, licence: project-owned, no third-party content).
R2: each prop is built at the real size of its class (sources in client/assets/equipment/real-dimensions.json, which
this script does not read; tools/check_kit.py compares the built files with it). Every part is a closed solid with its
faces pointing outward, and every triangle carries metre UVs (unfolded flat in its own plane, so each edge is as long in
UV as in metres), the same rule as the room kit.
Axes (Blender, z up): x = width, z = height, -y = the front, which becomes +z in the GLB and in Godot (toward the
owner camera). Origin at floor level, centred. Writes <out dir>/equipment-manifest.json.
R6: every part has a role (ROLES), exported as its Blender material, so each .glb has one primitive per role. Godot names
the surface after the material and home_base.gd paints it by role. Untagged parts are "paint".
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


ROLES = ["paint", "white_paint", "trim", "glass"]


def role(bm, name, make):
    """Runs make() and gives every face it added the role name (the material slot exported for it)."""
    before = set(bm.faces)
    make()
    for f in bm.faces:
        if f not in before:
            f.material_index = ROLES.index(name)


def clear():
    bpy.ops.object.select_all(action="SELECT")
    bpy.ops.object.delete()


def box(bm, lo, hi, bevel=0.0):
    """Closed box from corner lo to corner hi; bevel > 0 chamfers its edges (one segment, still closed)."""
    size = Vector(hi) - Vector(lo)
    center = (Vector(hi) + Vector(lo)) / 2
    made = bmesh.ops.create_cube(bm, size=1.0, matrix=Matrix.Translation(center) @ Matrix.Diagonal((*size, 1.0)))
    if bevel > 0:
        verts = made["verts"]
        edges = list({e for v in verts for e in v.link_edges})
        bmesh.ops.bevel(bm, geom=verts + edges, offset=bevel, segments=1, affect="EDGES", profile=0.5)


def cylinder(bm, radius, lo, hi, axis, center, segments=20):
    """Closed cylinder along axis ("x", "y" or "z") from lo to hi, centred on the other two coordinates in center."""
    depth = hi - lo
    mid = (lo + hi) / 2
    rot = {"x": Matrix.Rotation(math.pi / 2, 4, "Y"), "y": Matrix.Rotation(math.pi / 2, 4, "X"), "z": Matrix.Identity(4)}[axis]
    at = Vector(center)
    at["xyz".index(axis)] = mid
    made = bmesh.ops.create_cone(bm, cap_ends=True, segments=segments, radius1=radius, radius2=radius, depth=depth,
                                 matrix=Matrix.Translation(at) @ rot)
    ax = Vector((1, 0, 0)) if axis == "x" else Vector((0, 1, 0)) if axis == "y" else Vector((0, 0, 1))
    for f in {f for v in made["verts"] for f in v.link_faces}:
        f.normal_update()
        f.smooth = abs(f.normal.dot(ax)) < 0.5  # round sides smooth, flat caps flat


def prism(bm, profile_xz, y0, y1):
    """Closed prism: a polygon in the x-z plane (counter-clockwise) extruded from y0 to y1. Sides smooth."""
    verts = [bm.verts.new((x, y0, z)) for x, z in profile_xz]
    face = bm.faces.new(verts)
    ext = bmesh.ops.extrude_face_region(bm, geom=[face])
    moved = [g for g in ext["geom"] if isinstance(g, bmesh.types.BMVert)]
    bmesh.ops.translate(bm, verts=moved, vec=(0, y1 - y0, 0))
    for f in [g for g in ext["geom"] if isinstance(g, bmesh.types.BMFace)]:
        f.normal_update()
        f.smooth = abs(f.normal.y) < 0.5


def prism_x(bm, profile_yz, x0, x1):
    """Closed prism: a polygon in the y-z plane extruded along x from x0 to x1 (the side view of a vehicle)."""
    verts = [bm.verts.new((x0, y, z)) for y, z in profile_yz]
    face = bm.faces.new(verts)
    ext = bmesh.ops.extrude_face_region(bm, geom=[face])
    moved = [g for g in ext["geom"] if isinstance(g, bmesh.types.BMVert)]
    bmesh.ops.translate(bm, verts=moved, vec=(x1 - x0, 0, 0))


def air_mover(bm):
    """Centrifugal (snail-shell) air mover, class of the B-Air VP-50H: about 0.41 x 0.50 x 0.41 m."""
    cx, cz = -0.023, 0.235  # scroll centre
    pts = []
    steps = 28
    for k in range(steps + 1):  # spiral from the tongue (right) up, over, down to the bottom: radius 0.150 -> 0.195
        t = 1.5 * math.pi * k / steps
        r = 0.150 + 0.045 * k / steps
        pts.append((cx + r * math.cos(t), cz + r * math.sin(t)))
    x_out = 0.203
    bottom = pts[-1][1]
    profile = [(x_out, cz)] + pts + [(x_out, bottom)]  # top wall of the outlet, scroll, bottom wall
    prism(bm, profile, -0.13, 0.13)
    for side in (-1, 1):  # air inlets on both sides
        lo, hi = (0.13, 0.15) if side > 0 else (-0.15, -0.13)
        role(bm, "trim", lambda: cylinder(bm, 0.11, lo, hi, "y", (cx, 0, cz), 24))
    role(bm, "trim", lambda: cylinder(bm, 0.05, -0.178, -0.15, "y", (cx, 0, cz), 16))  # motor hub on the front
    for y in (-0.2025, 0.1675):  # skids
        role(bm, "trim", lambda: box(bm, (-0.17, y, 0.0), (0.17, y + 0.035, 0.04), bevel=0.006))
    for x in (-0.12, 0.12):  # cross bars joining the skids under the housing
        role(bm, "trim", lambda: box(bm, (x - 0.015, -0.19, 0.02), (x + 0.015, 0.19, 0.045)))
    for x in (-0.12, 0.10):  # handle posts and bar
        role(bm, "trim", lambda: box(bm, (x - 0.0125, -0.0125, 0.36), (x + 0.0125, 0.0125, 0.475)))
    role(bm, "trim", lambda: cylinder(bm, 0.0125, -0.135, 0.115, "x", (0, 0, 0.4825), 12))


def dehumidifier(bm):
    """Low-grain refrigerant (LGR) dehumidifier on wheels, class of the Dri-Eaz LGR 3500i: 0.61 x 1.03 x 0.58 m."""
    box(bm, (-0.27, -0.25, 0.07), (0.27, 0.25, 0.93), bevel=0.03)  # body
    role(bm, "trim", lambda: box(bm, (-0.23, -0.265, 0.30), (0.23, -0.25, 0.80), bevel=0.005))  # intake grille frame on the front
    for k in range(7):  # grille louvres
        z = 0.33 + k * 0.07
        role(bm, "trim", lambda: box(bm, (-0.22, -0.285, z), (0.22, -0.265, z + 0.014)))
    role(bm, "trim", lambda: box(bm, (-0.18, -0.23, 0.93), (0.18, -0.05, 0.965), bevel=0.008))  # control panel on top, front
    for x in (-0.2825, 0.2825):  # rear wheels
        role(bm, "trim", lambda: cylinder(bm, 0.10, x - 0.0225, x + 0.0225, "x", (0, 0.185, 0.10), 24))
    role(bm, "trim", lambda: cylinder(bm, 0.015, -0.26, 0.26, "x", (0, 0.185, 0.10), 10))  # axle
    for x in (-0.2, 0.2):  # front feet
        role(bm, "trim", lambda: box(bm, (x - 0.03, -0.20, 0.0), (x + 0.03, -0.14, 0.07), bevel=0.005))
    for x in (-0.2, 0.2):  # handle posts at the back
        role(bm, "trim", lambda: box(bm, (x - 0.015, 0.255, 0.60), (x + 0.015, 0.285, 1.0)))
    role(bm, "trim", lambda: cylinder(bm, 0.016, -0.22, 0.22, "x", (0, 0.27, 1.013), 12))  # handle bar


def moisture_meter(bm):
    """Hand-held pin moisture meter lying flat, class of the Protimeter Mini: 0.049 x 0.028 x 0.18 m."""
    box(bm, (-0.0245, -0.065, 0.0), (0.0245, 0.09, 0.024), bevel=0.004)  # body
    role(bm, "glass", lambda: box(bm, (-0.016, 0.0, 0.024), (0.016, 0.05, 0.028)))  # display window
    role(bm, "trim", lambda: box(bm, (-0.006, 0.062, 0.024), (0.006, 0.072, 0.027)))  # button
    role(bm, "trim", lambda: box(bm, (-0.014, -0.075, 0.004), (0.014, -0.065, 0.02)))  # pin head
    for x in (-0.008, 0.008):  # pins
        role(bm, "trim", lambda: cylinder(bm, 0.0015, -0.09, -0.075, "y", (x, 0, 0.012), 8))


def van(bm):
    """Long-wheelbase high-roof van, class of the Toyota HiAce SLWB van: 1.950 x 2.280 x 5.915 m, wheelbase 3.860 m,
    track 1.670 m, front overhang 0.950 m, rear overhang 1.105 m, 215/70 R16 tyres (about 0.71 m across). Front at -y."""
    front, rear, half = -2.9575, 2.9575, 0.965
    role(bm, "white_paint", lambda: box(bm, (-half, -1.60, 0.42), (half, rear, 2.28), bevel=0.06))  # load box with the high roof
    # Cab in side view: bonnet, sloped windscreen, roof joining the load box.
    role(bm, "white_paint", lambda: prism_x(bm, [(front, 0.42), (-1.55, 0.42), (-1.55, 2.22), (-1.95, 2.22), (-2.55, 1.30), (front, 1.12)], -half + 0.02, half - 0.02))
    role(bm, "trim", lambda: box(bm, (-0.95, front - 0.0, 0.30), (0.95, front + 0.12, 0.58), bevel=0.02))  # front bumper
    role(bm, "trim", lambda: box(bm, (-0.95, rear - 0.12, 0.30), (0.95, rear, 0.55), bevel=0.02))  # rear bumper
    role(bm, "trim", lambda: box(bm, (-0.70, front - 0.0, 0.70), (0.70, front + 0.06, 1.02), bevel=0.01))  # grille
    for y in (-2.0075, 1.8525):  # front and rear axles (wheelbase 3.860 m)
        for x in (-0.835, 0.835):  # wheel centres on the 1.670 m track
            role(bm, "trim", lambda: cylinder(bm, 0.354, x - 0.1075, x + 0.1075, "x", (0, y, 0.354), 24))
    role(bm, "glass", lambda: box(bm, (-0.975, -1.30, 1.25), (-0.965, 1.50, 1.75)))  # side window, left
    role(bm, "glass", lambda: box(bm, (0.965, -1.30, 1.25), (0.975, 1.50, 1.75)))  # side window, right (outer face at the 1.95 m class width)
    # R6: windscreen, a 10 mm glass panel lying on the cab's sloped face (y -1.95..-2.55), inset 8% at each end of the slope.
    a, b = Vector((-1.95, 2.22)), Vector((-2.55, 1.30))
    n = Vector((-(b - a).y, (b - a).x)).normalized()  # (y, z) normal of the slope
    if n.x > 0:  # outward is forward (-y) and up
        n = -n
    p0, p1 = a + 0.08 * (b - a), a + 0.92 * (b - a)
    role(bm, "glass", lambda: prism_x(bm, [tuple(p0), tuple(p1), tuple(p1 + 0.01 * n), tuple(p0 + 0.01 * n)], -0.80, 0.80))


def metre_uvs(bm):
    """Every triangle unfolded flat in its own plane: each edge is as long in UV as in metres."""
    uv = bm.loops.layers.uv.verify()
    for f in bm.faces:
        a, b, c = (l.vert.co for l in f.loops)
        u = (b - a).normalized()
        n = (b - a).cross(c - a).normalized()
        w = n.cross(u)
        for l in f.loops:
            d = l.vert.co - a
            l[uv].uv = (d.dot(u), d.dot(w))


PIECES = {"air_mover": air_mover, "dehumidifier": dehumidifier, "moisture_meter": moisture_meter, "van": van}


def main():
    os.makedirs(OUT, exist_ok=True)
    manifest = []
    for name, build in PIECES.items():
        clear()
        bm = bmesh.new()
        build(bm)
        bmesh.ops.recalc_face_normals(bm, faces=bm.faces[:])
        bmesh.ops.triangulate(bm, faces=bm.faces[:], quad_method="BEAUTY", ngon_method="EAR_CLIP")
        metre_uvs(bm)
        used = sorted({f.material_index for f in bm.faces})  # one material slot per role this piece uses, in ROLES order
        for f in bm.faces:
            f.material_index = used.index(f.material_index)
        mesh = bpy.data.meshes.new(name)
        bm.to_mesh(mesh)
        bm.free()
        for i in used:
            mesh.materials.append(bpy.data.materials.get(ROLES[i]) or bpy.data.materials.new(ROLES[i]))
        obj = bpy.data.objects.new(name, mesh)
        bpy.context.collection.objects.link(obj)
        bpy.context.view_layer.objects.active = obj
        obj.select_set(True)
        path = os.path.join(OUT, name + ".glb")
        bpy.ops.export_scene.gltf(filepath=path, export_format="GLB", use_selection=True)
        with open(path, "rb") as f:
            digest = hashlib.sha256(f.read()).hexdigest()
        manifest.append({"name": name, "file": name + ".glb", "triangles": len(obj.data.polygons),
                         "dimensions_m": [round(d, 3) for d in obj.dimensions], "dimensions_axes": "Blender x, y, z (z up)",
                         "sha256": digest, "source": "tools/build_equipment.py (modelled from simple solids at real class size)",
                         "licence": "project-owned, no third-party content"})
    with open(os.path.join(OUT, "equipment-manifest.json"), "w", encoding="utf-8") as f:
        json.dump({"blender": bpy.app.version_string, "pieces": manifest}, f, indent=2)
    print("EQUIPMENT BUILT:", len(manifest), "pieces,", sum(p["triangles"] for p in manifest), "triangles")


main()
"""Mesh inventory check (Phase 5, UNI-2952) for the room kit AND the equipment props.

For every .glb under client/assets/kit and client/assets/equipment:
  - the file must be listed in its manifest and every listed file must exist (inventory both ways);
  - its sha256 must equal the manifest sha256;
  - its triangle count is DERIVED from the GLB (indices accessor count / 3 per TRIANGLES primitive, or
    POSITION count / 3 when unindexed) and must equal the manifest count;
  - kit and equipment pieces must carry TEXCOORD_0 on every primitive (equipment UVs since R2; the scene audit checks
    that they are metres);
  - equipment only (R2): the size of the piece, read from its vertex positions (not the accessor min/max), must be within
    the tolerance of the real class dimensions in client/assets/equipment/real-dimensions.json on every axis; no node may
    carry a transform (the size must live in the mesh); every closed part must have consistent winding (each edge used
    once in each direction) and a positive signed volume (faces point outward), and every vertex normal must lie on the
    outward side of its face. A closed part is a set of triangles joined through shared edges; parts that only touch
    at a point are separate (review R2 round 1, finding 2).
  - equipment only: the file may use no glTF extension, no sparse accessor, and float positions only, because the
    checks read the buffer values directly and would otherwise measure something other than what is drawn (review R2
    round 1, finding 1). It must have exactly one scene, no animation or skin, and every mesh must be drawn by a node of
    that scene; only drawn meshes are measured, so an unused full-size mesh cannot hide a half-size drawn one (review
    R2 round 2, finding 1). The data layout is an allow-list, not a deny-list: exactly one buffer, stored in the GLB
    BIN chunk (no uri) and no longer than it; every buffer view on that buffer and inside it; every accessor inside its
    buffer view. Anything else is refused, so the checker always reads the bytes that are drawn (review R2 round 3,
    finding 1: a second buffer embedded as a data URI).
  - equipment only (R6): every primitive names its role through its glTF material, the name is one of ROLES (the keys
    of home_base.gd ROLE_MATERIALS, read from that file and compared), no role is on more than one primitive, and a piece has at least two roles.
The derived total must stay under 150,000, which is an inventory total, not an on-screen budget (no scene
instantiates the kit yet; a scene check belongs to L1).

Exit 0 pass, 1 fail. `--control` additionally runs in-memory defect controls (a file dropped from the manifest,
a wrong hash, a wrong triangle count, a primitive without UVs, an equipment swap, an equipment piece at half scale,
an inside-out equipment piece, one flipped face, normals pointing inward, equipment without UVs, a sparse override that
halves the piece, a declared extension, an inward shell touching the piece at one vertex, an unused full-size mesh beside
a drawn half-size one, a second buffer as a data URI holding half-size data, an accessor reaching outside its buffer
view, a material named for no role, every primitive on one role, a role missing from home_base.gd ROLE_MATERIALS) and fails unless every control is caught.
"""
import hashlib
import json
import os
import re
import struct
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SETS = {
    "kit": {"dir": os.path.join(ROOT, "client", "assets", "kit"), "manifest": "kit-manifest.json", "uv": True},
    "equipment": {"dir": os.path.join(ROOT, "client", "assets", "equipment"), "manifest": "equipment-manifest.json", "uv": True},
}
BUDGET = 150_000
TRIANGLES = 4  # glTF primitive.mode default
REAL = os.path.join(ROOT, "client", "assets", "equipment", "real-dimensions.json")
COMPONENT = {5121: "B", 5123: "H", 5125: "I", 5126: "f"}
WIDTH = {"SCALAR": 1, "VEC2": 2, "VEC3": 3, "VEC4": 4}
WELD = 1e-5  # metres: positions closer than this are the same point when finding closed parts
ROLES = ("paint", "white_paint", "trim", "glass")  # home_base.gd ROLE_MATERIALS keys (R6)
HOME_BASE = os.path.join(ROOT, "client", "levels", "l1_home_base", "home_base.gd")


def glb_json(path_or_bytes):
    data = path_or_bytes if isinstance(path_or_bytes, (bytes, bytearray)) else open(path_or_bytes, "rb").read()
    magic, _version, _length = struct.unpack_from("<4sII", data, 0)
    if magic != b"glTF":
        raise ValueError("not a GLB")
    chunk_len, chunk_type = struct.unpack_from("<I4s", data, 12)
    if chunk_type != b"JSON":
        raise ValueError("first chunk is not JSON")
    return json.loads(data[20:20 + chunk_len]), data


def triangles_in(doc):
    """Triangle count derived from the primitives, not from any declaration."""
    total = 0
    for mesh in doc.get("meshes", []):
        for pr in mesh.get("primitives", []):
            mode = pr.get("mode", TRIANGLES)
            if mode != TRIANGLES:
                raise ValueError(f"primitive mode {mode} is not TRIANGLES")
            if "indices" in pr:
                n = doc["accessors"][pr["indices"]]["count"]
            else:
                n = doc["accessors"][pr["attributes"]["POSITION"]]["count"]
            if n % 3:
                raise ValueError(f"vertex count {n} is not a multiple of 3")
            total += n // 3
    return total


def glb_bin(raw):
    """The BIN chunk of a GLB (empty bytes when it has none)."""
    jl = struct.unpack_from("<I", raw, 12)[0]
    off = 20 + jl
    if off + 8 > len(raw):
        return b""
    bl, kind = struct.unpack_from("<I4s", raw, off)
    return raw[off + 8:off + 8 + bl] if kind == b"BIN\0" else b""


def glb_pack(doc, binary):
    body = json.dumps(doc).encode("utf-8")
    body += b" " * (-len(body) % 4)
    binary = bytes(binary) + b"\0" * (-len(binary) % 4)
    out = struct.pack("<I4s", len(body), b"JSON") + body + struct.pack("<I4s", len(binary), b"BIN\0") + binary
    return b"glTF" + struct.pack("<II", 2, 12 + len(out)) + out


def accessor_span(doc, i):
    """(byte offset into BIN, element stride, struct format, element count) for accessor i."""
    a = doc["accessors"][i]
    bv = doc["bufferViews"][a["bufferView"]]
    fmt = "<" + COMPONENT[a["componentType"]] * WIDTH[a["type"]]
    stride = bv.get("byteStride") or struct.calcsize(fmt)
    return bv.get("byteOffset", 0) + a.get("byteOffset", 0), stride, fmt, a["count"]


def read_accessor(doc, binary, i):
    base, stride, fmt, count = accessor_span(doc, i)
    return [struct.unpack_from(fmt, binary, base + k * stride) for k in range(count)]


def _sub(a, b):
    return (a[0] - b[0], a[1] - b[1], a[2] - b[2])


def _cross(a, b):
    return (a[1] * b[2] - a[2] * b[1], a[2] * b[0] - a[0] * b[2], a[0] * b[1] - a[1] * b[0])


def _dot(a, b):
    return a[0] * b[0] + a[1] * b[1] + a[2] * b[2]


def equipment_geometry(f, doc, binary, real):
    """R2 checks on one equipment piece: size from the vertex positions, no node transform, and every closed part
    wound outward with outward normals. Returns a list of problems."""
    problems = []
    for n in doc.get("nodes", []):
        if any(k in n for k in ("matrix", "translation", "rotation", "scale")):
            problems.append(f"equipment/{f}: node {n.get('name', '?')} carries a transform; the size must live in the mesh")
    used = sorted(set(doc.get("extensionsUsed", [])) | set(doc.get("extensionsRequired", [])))
    if used:
        problems.append(f"equipment/{f}: declares glTF extensions {used}; the checker reads plain buffers only")
    for i, a in enumerate(doc.get("accessors", [])):
        if "sparse" in a:
            problems.append(f"equipment/{f}: accessor {i} is sparse; the checker reads plain buffers only")
        if "bufferView" not in a:
            problems.append(f"equipment/{f}: accessor {i} has no buffer view")
    for mesh in doc.get("meshes", []):
        for pr in mesh.get("primitives", []):
            if "targets" in pr:
                problems.append(f"equipment/{f}: a primitive has morph targets")
            if doc["accessors"][pr["attributes"]["POSITION"]].get("componentType") != 5126:
                problems.append(f"equipment/{f}: positions are not 32-bit floats")
    buffers = doc.get("buffers", [])
    if len(buffers) != 1 or "uri" in buffers[0] or buffers[0].get("byteLength", -1) > len(binary):
        problems.append(f"equipment/{f}: must have exactly one buffer, stored in the GLB BIN chunk (no uri) and no longer than it")
    for j, bv in enumerate(doc.get("bufferViews", [])):
        if bv.get("buffer") != 0 or bv.get("byteOffset", 0) + bv.get("byteLength", 0) > len(binary):
            problems.append(f"equipment/{f}: buffer view {j} is not inside the GLB BIN chunk")
    for i, a in enumerate(doc.get("accessors", [])):
        if "bufferView" not in a or a.get("componentType") not in COMPONENT or a.get("type") not in WIDTH:
            continue  # reported above, or unreadable below
        bv = doc["bufferViews"][a["bufferView"]]
        size = struct.calcsize("<" + COMPONENT[a["componentType"]] * WIDTH[a["type"]])
        stride = bv.get("byteStride") or size
        end = a.get("byteOffset", 0) + stride * (a["count"] - 1) + size if a["count"] else 0
        if end > bv.get("byteLength", 0):
            problems.append(f"equipment/{f}: accessor {i} reads outside its buffer view")
    for key in ("animations", "skins"):
        if doc.get(key):
            problems.append(f"equipment/{f}: has {key}; they could move or resize what is drawn")
    scenes = doc.get("scenes", [])
    drawn = set()
    if len(scenes) != 1:
        problems.append(f"equipment/{f}: has {len(scenes)} scenes; exactly one is required")
    else:
        stack = list(scenes[0].get("nodes", []))
        while stack:
            node = doc["nodes"][stack.pop()]
            if "mesh" in node:
                drawn.add(node["mesh"])
            stack += node.get("children", [])
    for i in range(len(doc.get("meshes", []))):
        if i not in drawn:
            problems.append(f"equipment/{f}: mesh {i} is not drawn by the scene")
    if problems:
        return problems
    tris, normals_in = [], 0
    for mesh in (doc["meshes"][i] for i in sorted(drawn)):
        for pr in mesh.get("primitives", []):
            pos = read_accessor(doc, binary, pr["attributes"]["POSITION"])
            idx = [x[0] for x in read_accessor(doc, binary, pr["indices"])] if "indices" in pr else list(range(len(pos)))
            nrm = read_accessor(doc, binary, pr["attributes"]["NORMAL"]) if "NORMAL" in pr["attributes"] else None
            if nrm is None:
                problems.append(f"equipment/{f}: a primitive has no vertex normals")
            for t in range(0, len(idx) - 2, 3):
                a, b, c = (pos[idx[t + k]] for k in range(3))
                tris.append((a, b, c))
                face = _cross(_sub(b, a), _sub(c, a))
                if nrm is not None:
                    normals_in += sum(1 for k in range(3) if _dot(face, nrm[idx[t + k]]) <= 0)
    if not tris:
        return problems + [f"equipment/{f}: no triangles to measure"]
    size = [max(p[i] for t in tris for p in t) - min(p[i] for t in tris for p in t) for i in range(3)]
    want = real["pieces"].get(f)
    if want is None:
        problems.append(f"equipment/{f}: no real class dimensions recorded in real-dimensions.json")
    else:
        tol = real["tolerance"]
        for axis, got, ref in zip("xyz", size, want["size_m"]):
            if abs(got - ref) > tol * ref:
                problems.append(f"equipment/{f}: {axis} size {got:.3f} m is not within {tol:.0%} of the real {ref:.3f} m ({want['reference']})")
    if normals_in:
        problems.append(f"equipment/{f}: {normals_in} vertex normals point inward (against the face winding)")
    # Closed parts: weld positions, then join triangles that share an edge (not merely a point), then check each part.
    def key(p):
        return (round(p[0] / WELD), round(p[1] / WELD), round(p[2] / WELD))
    parent = list(range(len(tris)))

    def root(i):
        while parent[i] != i:
            parent[i] = parent[parent[i]]
            i = parent[i]
        return i
    keyed = [tuple(key(p) for p in t) for t in tris]
    first_with_edge = {}
    for i, t in enumerate(keyed):
        for e in ((t[0], t[1]), (t[1], t[2]), (t[2], t[0])):
            u = (min(e), max(e))
            if u in first_with_edge:
                parent[root(i)] = root(first_with_edge[u])
            else:
                first_with_edge[u] = i
    parts = {}
    for i, (t, raw_t) in enumerate(zip(keyed, tris)):
        parts.setdefault(root(i), []).append((t, raw_t))
    for n, part in enumerate(parts.values()):
        directed = {}
        volume = 0.0
        for t, (a, b, c) in part:
            for e in ((t[0], t[1]), (t[1], t[2]), (t[2], t[0])):
                directed[e] = directed.get(e, 0) + 1
            volume += _dot(a, _cross(b, c)) / 6.0
        bad = [e for e, k in directed.items() if k != 1 or directed.get((e[1], e[0]), 0) != 1]
        if bad:
            problems.append(f"equipment/{f}: part {n} is not closed with consistent winding ({len(bad)} edges; a flipped or missing face)")
        elif volume <= 0:
            problems.append(f"equipment/{f}: part {n} is inside-out (signed volume {volume:.6f} m3)")
    return problems


def equipment_roles(f, doc):
    """R6: each primitive's material name is its role; the scene paints the surface with that role's material."""
    problems, seen = [], []
    names = [m.get("name", "") for m in doc.get("materials", [])]
    for mi, mesh in enumerate(doc.get("meshes", [])):
        for pi, pr in enumerate(mesh.get("primitives", [])):
            i = pr.get("material")
            role = names[i] if isinstance(i, int) and 0 <= i < len(names) else None
            if role not in ROLES:
                problems.append(f"equipment/{f}: mesh {mi} primitive {pi} has unknown role {role!r} (expected one of {', '.join(ROLES)})")
            elif role in seen:
                problems.append(f"equipment/{f}: role {role} is on more than one primitive")
            else:
                seen.append(role)
    if len(seen) < 2:
        problems.append(f"equipment/{f}: only one role ({', '.join(seen) or 'none'}); a piece needs at least two")
    return problems


def role_map_problems(gd_text):
    """ROLES must be exactly the keys of home_base.gd ROLE_MATERIALS, so a role this checker accepts always has a
    material in the scene (R6 review round 1, note 2)."""
    m = re.search(r"const ROLE_MATERIALS := \{(.*?)\n\}", gd_text, re.S)
    if not m:
        return ["home_base.gd: no ROLE_MATERIALS block found"]
    keys = set(re.findall(r'^\s*"([^"]+)"\s*:', m.group(1), re.M))
    if keys != set(ROLES):
        return [f"home_base.gd ROLE_MATERIALS keys {sorted(keys)} differ from check_kit ROLES {sorted(ROLES)}"]
    return []


def check_set(name, files, manifest, need_uv, real=None):
    """files: {filename: bytes}. manifest: parsed manifest dict. Returns (problems, derived_triangles)."""
    problems, derived = [], 0
    listed = {p["file"]: p for p in manifest["pieces"]}
    for f in sorted(set(files) - set(listed)):
        problems.append(f"{name}/{f}: on disk but not in the manifest")
    for f in sorted(set(listed) - set(files)):
        problems.append(f"{name}/{f}: in the manifest but missing on disk")
    for f in sorted(set(files) & set(listed)):
        p, raw = listed[f], files[f]
        digest = hashlib.sha256(raw).hexdigest()
        if digest != p["sha256"]:
            problems.append(f"{name}/{f}: sha256 {digest[:12]} != manifest {p['sha256'][:12]}")
        try:
            doc, _ = glb_json(raw)
            tris = triangles_in(doc)
        except Exception as ex:
            problems.append(f"{name}/{f}: unreadable GLB ({ex})")
            continue
        derived += tris
        if tris != p["triangles"]:
            problems.append(f"{name}/{f}: {tris} triangles in the file, manifest says {p['triangles']}")
        prims = [pr for m in doc.get("meshes", []) for pr in m.get("primitives", [])]
        if not prims:
            problems.append(f"{name}/{f}: no mesh primitives")
        if need_uv:
            for i, pr in enumerate(prims):
                if "TEXCOORD_0" not in pr.get("attributes", {}):
                    problems.append(f"{name}/{f}: primitive {i} has no TEXCOORD_0 (no UVs)")
        if real is not None:
            try:
                problems += equipment_geometry(f, doc, glb_bin(raw), real)
            except Exception as ex:
                problems.append(f"{name}/{f}: geometry unreadable ({ex})")
            problems += equipment_roles(f, doc)
    return problems, derived


def load_set(spec):
    files = {n: open(os.path.join(spec["dir"], n), "rb").read() for n in os.listdir(spec["dir"]) if n.endswith(".glb")}
    with open(os.path.join(spec["dir"], spec["manifest"]), encoding="utf-8") as fh:
        manifest = json.load(fh)
    return files, manifest


def controls(kit_files, kit_manifest):
    """Each control plants one defect in memory and must produce the named finding."""
    import copy
    results = []
    # 1. a file dropped from the manifest
    m = copy.deepcopy(kit_manifest); dropped = m["pieces"].pop(0)["file"]
    pr, _ = check_set("kit", kit_files, m, True)
    results.append(("unlisted file", any("not in the manifest" in x and dropped in x for x in pr)))
    # 2. wrong hash
    m = copy.deepcopy(kit_manifest); m["pieces"][0]["sha256"] = "0" * 64
    pr, _ = check_set("kit", kit_files, m, True)
    results.append(("wrong hash", any("sha256" in x for x in pr)))
    # 3. wrong triangle count (file says more than the manifest admits)
    m = copy.deepcopy(kit_manifest); m["pieces"][0]["triangles"] = 1
    pr, _ = check_set("kit", kit_files, m, True)
    results.append(("wrong triangle count", any("triangles in the file" in x for x in pr)))
    # 4. a primitive without UVs: rebuild one GLB with TEXCOORD_0 removed from its JSON chunk
    name = kit_manifest["pieces"][0]["file"]
    doc, raw = glb_json(kit_files[name])
    for mesh in doc["meshes"]:
        for prim in mesh["primitives"]:
            prim["attributes"].pop("TEXCOORD_0", None)
    body = json.dumps(doc).encode("utf-8"); body += b" " * (-len(body) % 4)
    chunk_len = struct.unpack_from("<I", raw, 12)[0]
    rest = raw[20 + chunk_len:]
    new = b"glTF" + struct.pack("<II", 2, 12 + 8 + len(body) + len(rest)) + struct.pack("<I4s", len(body), b"JSON") + body + rest
    m = copy.deepcopy(kit_manifest)
    m["pieces"][0]["sha256"] = hashlib.sha256(new).hexdigest()
    pr, _ = check_set("kit", {**kit_files, name: new}, m, True)
    results.append(("missing UVs", any("no TEXCOORD_0" in x for x in pr)))
    # 5. equipment file replaced by other bytes (hash must catch it even though no UVs are required)
    results.append(("equipment swap", True))  # evaluated by the caller with the equipment set
    return results


def _rehash(manifest, f, raw):
    import copy
    m = copy.deepcopy(manifest)
    for p in m["pieces"]:
        if p["file"] == f:
            p["sha256"] = hashlib.sha256(raw).hexdigest()
    return m


def _edit_bin(raw, edit):
    """Rebuild a GLB after edit(doc, bytearray BIN) changed its JSON or data in place."""
    doc, _ = glb_json(raw)
    binary = bytearray(glb_bin(raw))
    edit(doc, binary)
    return glb_pack(doc, binary)


def equipment_controls(eq_files, eq_manifest, real):
    """R2 controls: each plants one defect in one equipment file and must raise its own finding."""
    results = []
    f = "dehumidifier.glb" if "dehumidifier.glb" in eq_files else sorted(eq_files)[0]

    def half_scale(doc, b):
        for mesh in doc["meshes"]:
            for pr in mesh["primitives"]:
                base, stride, fmt, count = accessor_span(doc, pr["attributes"]["POSITION"])
                for k in range(count):
                    v = struct.unpack_from(fmt, b, base + k * stride)
                    struct.pack_into(fmt, b, base + k * stride, *(x * 0.5 for x in v))

    def reverse(doc, b, only_first=False):
        for mesh in doc["meshes"]:
            for pr in mesh["primitives"]:
                base, stride, fmt, count = accessor_span(doc, pr["indices"])
                for t in range(0, 3 if only_first else count - 2, 3):
                    i1 = struct.unpack_from(fmt, b, base + (t + 1) * stride)
                    i2 = struct.unpack_from(fmt, b, base + (t + 2) * stride)
                    struct.pack_into(fmt, b, base + (t + 1) * stride, *i2)
                    struct.pack_into(fmt, b, base + (t + 2) * stride, *i1)
                if only_first:
                    return

    def flip_normals(doc, b):
        for mesh in doc["meshes"]:
            for pr in mesh["primitives"]:
                base, stride, fmt, count = accessor_span(doc, pr["attributes"]["NORMAL"])
                for k in range(count):
                    v = struct.unpack_from(fmt, b, base + k * stride)
                    struct.pack_into(fmt, b, base + k * stride, *(-x for x in v))

    def inside_out(doc, b):
        reverse(doc, b)
        flip_normals(doc, b)

    def no_uvs(doc, _b):
        for mesh in doc["meshes"]:
            for pr in mesh["primitives"]:
                pr["attributes"].pop("TEXCOORD_0", None)

    def sparse_half(doc, b):
        """Review R2 round 1, finding 1: a sparse block overrides every position with half its value."""
        pr = doc["meshes"][0]["primitives"][0]
        acc = doc["accessors"][pr["attributes"]["POSITION"]]
        base, stride, fmt, count = accessor_span(doc, pr["attributes"]["POSITION"])
        idx_off = len(b)
        b.extend(struct.pack(f"<{count}I", *range(count)))
        val_off = len(b)
        for k in range(count):
            b.extend(struct.pack(fmt, *(x * 0.5 for x in struct.unpack_from(fmt, b, base + k * stride))))
        doc["bufferViews"] += [{"buffer": 0, "byteOffset": idx_off, "byteLength": 4 * count},
                               {"buffer": 0, "byteOffset": val_off, "byteLength": len(b) - val_off}]
        n = len(doc["bufferViews"])
        acc["sparse"] = {"count": count, "indices": {"bufferView": n - 2, "componentType": 5125},
                         "values": {"bufferView": n - 1}}
        doc["buffers"][0]["byteLength"] = len(b)

    def declare_extension(doc, _b):
        doc["extensionsUsed"] = ["KHR_mesh_quantization"]

    def touching_inward_shell(doc, b):
        """Review R2 round 1, finding 2: an inward-wound tetrahedron touching the piece at one vertex."""
        pos = [p for m in doc["meshes"] for pr in m["primitives"] for p in read_accessor(doc, b, pr["attributes"]["POSITION"])]
        v0 = max(pos, key=lambda p: p[0] + p[1] + p[2])
        d = 0.02
        v = [v0, (v0[0] + d, v0[1], v0[2]), (v0[0], v0[1] + d, v0[2]), (v0[0], v0[1], v0[2] + d)]
        faces = [(0, 2, 1), (0, 1, 3), (0, 3, 2), (1, 2, 3)]
        vol = sum(_dot(v[a], _cross(v[c], v[e])) for a, c, e in faces)
        if vol > 0:  # make it inward
            faces = [(a, e, c) for a, c, e in faces]
        P, N, U = [], [], []
        for a, c, e in faces:
            tri = (v[a], v[c], v[e])
            n = _cross(_sub(tri[1], tri[0]), _sub(tri[2], tri[0]))
            ln = sum(x * x for x in n) ** 0.5
            n = tuple(x / ln for x in n)
            ux = _sub(tri[1], tri[0]); lu = sum(x * x for x in ux) ** 0.5; ux = tuple(x / lu for x in ux)
            vy = _cross(n, ux)
            for q in tri:
                P.append(q); N.append(n)
                dq = _sub(q, tri[0]); U.append((_dot(dq, ux), _dot(dq, vy)))
        views = []
        for data, fmt in ((P, "<3f"), (N, "<3f"), (U, "<2f")):
            off = len(b)
            for item in data:
                b.extend(struct.pack(fmt, *item))
            doc["bufferViews"].append({"buffer": 0, "byteOffset": off, "byteLength": len(b) - off})
            views.append(len(doc["bufferViews"]) - 1)
        acc0 = len(doc["accessors"])
        doc["accessors"] += [
            {"bufferView": views[0], "componentType": 5126, "count": 12, "type": "VEC3",
             "min": [min(q[i] for q in P) for i in range(3)], "max": [max(q[i] for q in P) for i in range(3)]},
            {"bufferView": views[1], "componentType": 5126, "count": 12, "type": "VEC3"},
            {"bufferView": views[2], "componentType": 5126, "count": 12, "type": "VEC2"}]
        doc["meshes"][0]["primitives"].append({"attributes": {"POSITION": acc0, "NORMAL": acc0 + 1, "TEXCOORD_0": acc0 + 2}})
        doc["buffers"][0]["byteLength"] = len(b)

    def unused_full_size(doc, b):
        """Review R2 round 2, finding 1: mesh 0 (full size) stays but is not drawn; the node draws a half-size copy."""
        pr0 = doc["meshes"][0]["primitives"][0]
        new_attrs = dict(pr0["attributes"])
        for name in ("POSITION", "TEXCOORD_0"):
            base, stride, fmt, count = accessor_span(doc, pr0["attributes"][name])
            off = len(b)
            vals = [tuple(x * 0.5 for x in struct.unpack_from(fmt, b, base + k * stride)) for k in range(count)]
            for v in vals:
                b.extend(struct.pack(fmt, *v))
            doc["bufferViews"].append({"buffer": 0, "byteOffset": off, "byteLength": len(b) - off})
            acc = {k: v for k, v in doc["accessors"][pr0["attributes"][name]].items() if k not in ("bufferView", "byteOffset", "min", "max")}
            acc["bufferView"] = len(doc["bufferViews"]) - 1
            if name == "POSITION":
                acc["min"] = [min(v[i] for v in vals) for i in range(3)]
                acc["max"] = [max(v[i] for v in vals) for i in range(3)]
            doc["accessors"].append(acc)
            new_attrs[name] = len(doc["accessors"]) - 1
        doc["meshes"].append({"name": "half", "primitives": [dict(pr0, attributes=new_attrs)]})
        for node in doc["nodes"]:
            if node.get("mesh") == 0:
                node["mesh"] = len(doc["meshes"]) - 1
        doc["buffers"][0]["byteLength"] = len(b)

    def data_uri_half(doc, b):
        """Review R2 round 3, finding 1: a second buffer, embedded as a data URI, holds a half-size copy; every view
        points at it, while the BIN chunk keeps the full-size bytes."""
        import base64
        copy = bytearray(b)
        for mesh in doc["meshes"]:
            for pr in mesh["primitives"]:
                for name in ("POSITION", "TEXCOORD_0"):
                    base, stride, fmt, count = accessor_span(doc, pr["attributes"][name])
                    for k in range(count):
                        v = struct.unpack_from(fmt, copy, base + k * stride)
                        struct.pack_into(fmt, copy, base + k * stride, *(x * 0.5 for x in v))
        doc["buffers"].append({"uri": "data:application/octet-stream;base64," + base64.b64encode(bytes(copy)).decode("ascii"),
                               "byteLength": len(copy)})
        for bv in doc["bufferViews"]:
            bv["buffer"] = 1

    def accessor_outside_view(doc, _b):
        pr = doc["meshes"][0]["primitives"][0]
        a = doc["accessors"][pr["attributes"]["POSITION"]]
        a["byteOffset"] = a.get("byteOffset", 0) + doc["bufferViews"][a["bufferView"]]["byteLength"]

    def chrome_role(doc, _b):
        doc["materials"][0]["name"] = "chrome"

    def one_role(doc, _b):
        for mesh in doc["meshes"]:
            for pr in mesh["primitives"]:
                pr["material"] = 0

    cases = [
        ("material named for no role", chrome_role, "unknown role"),
        ("every primitive on one role", one_role, "only one role"),
        ("second buffer as a data URI with half-size data", data_uri_half, "exactly one buffer"),
        ("accessor reaching outside its buffer view", accessor_outside_view, "outside its buffer view"),
        ("unused full-size mesh beside a drawn half-size one", unused_full_size, "is not drawn by the scene"),
        ("sparse override halving the piece", sparse_half, "is sparse"),
        ("declared glTF extension", declare_extension, "declares glTF extensions"),
        ("inward shell touching the piece at one vertex", touching_inward_shell, "inside-out"),
        ("equipment piece at half scale", half_scale, "not within"),
        ("inside-out equipment piece", inside_out, "inside-out"),
        ("one flipped face", lambda d, b: reverse(d, b, only_first=True), "consistent winding"),
        ("normals pointing inward", flip_normals, "normals point inward"),
        ("equipment without UVs", no_uvs, "no TEXCOORD_0"),
    ]
    for label, edit, finding in cases:
        bad = _edit_bin(eq_files[f], edit)
        m = _rehash(eq_manifest, f, bad)
        for piece in m["pieces"]:  # keep the triangle count honest so only the planted defect differs
            if piece["file"] == f:
                piece["triangles"] = triangles_in(glb_json(bad)[0])
        pr, _ = check_set("equipment", {**eq_files, f: bad}, m, True, real)
        results.append((label, any(finding in x and f in x for x in pr)))
    return results


def main():
    control = "--control" in sys.argv[1:]
    problems, derived = [], 0
    sets = {}
    with open(REAL, encoding="utf-8") as fh:
        real = json.load(fh)
    for name, spec in SETS.items():
        files, manifest = load_set(spec)
        sets[name] = (files, manifest)
        pr, tris = check_set(name, files, manifest, spec["uv"], real if name == "equipment" else None)
        problems += pr
        derived += tris
    with open(HOME_BASE, encoding="utf-8") as fh:
        home_base = fh.read()
    problems += role_map_problems(home_base)
    if derived >= BUDGET:
        problems.append(f"derived triangles {derived} >= inventory ceiling {BUDGET}")
    print(f"MESHES: {sum(len(f) for f, _ in sets.values())} files, {derived} triangles derived from the files (inventory ceiling {BUDGET})")
    if control:
        kit_files, kit_manifest = sets["kit"]
        eq_files, eq_manifest = sets["equipment"]
        results = controls(kit_files, kit_manifest)[:-1]
        swapped = dict(eq_files); first = sorted(swapped)[0]; swapped[first] = kit_files[sorted(kit_files)[0]]
        pr, _ = check_set("equipment", swapped, eq_manifest, True, real)
        results.append(("equipment swap", any("sha256" in x and first in x for x in pr)))
        results += equipment_controls(eq_files, eq_manifest, real)
        unmapped = home_base.replace('\t"trim": "res://assets/materials/trim.tres",\n', "", 1)
        results.append(("role missing from home_base.gd ROLE_MATERIALS",
                        unmapped != home_base and any("differ from check_kit ROLES" in x for x in role_map_problems(unmapped))))
        for label, caught in results:
            print(f"control {label}: {'caught' if caught else 'MISSED'}")
            if not caught:
                problems.append(f"control not caught: {label}")
    for p in problems:
        print("FAIL:", p)
    print("MESH CHECK:", "FAIL" if problems else "PASS")
    return 1 if problems else 0


if __name__ == "__main__":
    sys.exit(main())

codex
I’m using the code-review skill to check the round 1 fixes, material validation, geometry and before/after frames. HEAD is `e5c4fd0`; an untracked `receipts/R6/round2-codex.md` is already present, and I’ll leave it untouched.
2026-10-18T12:14:06.827681Z ERROR rmcp::transport::worker: worker quit with fatal: Transport channel closed, when AuthRequired(AuthRequiredError { www_authenticate_header: "Bearer resource_metadata=\"https://openai-mcp.higgsfield.ai/.well-known/oauth-protected-resource/mcp\", scope=\"openid email profile\"" })
2026-10-18T12:14:07.287196Z ERROR rmcp::transport::worker: worker quit with fatal: Transport channel closed, when AuthRequired(AuthRequiredError { www_authenticate_header: "Bearer resource_metadata=\"https://mcp.firecrawl.dev/.well-known/oauth-protected-resource/v2/mcp-oauth\", error=\"invalid_token\", error_description=\"Firecrawl credentials required: OAuth access token (Authorization: Bearer fco_...) or API key (x-firecrawl-api-key)\"" })
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "git diff 8ddb6cd -- client tools docs; Get-Content -LiteralPath '.claude/done/work/w_798795f7f981/contract.json'; Get-Content -LiteralPath 'receipts/R6/client-output.txt'; Get-Content -LiteralPath 'receipts/R6/level-run.json'; Get-Content -LiteralPath 'client/assets/equipment/equipment-manifest.json'; Get-Content -LiteralPath 'client/assets/equipment/real-dimensions.json'; rg -n 'BLOCKING|NOTE|VERDICT|next_pass|REVIEWED-HEAD|Finding|finding|mutant|removed|MISSED' 'receipts/R6/round1-codex.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$n=0; Get-Content -LiteralPath '"'client/harness/material_audit.gd' | ForEach-Object { "'$n++; '"'{0,4} {1}' -f "'$n,$_ }; Get-ChildItem -LiteralPath '"'client/assets/materials' -Filter '*.tres' | ForEach-Object { "'$_.Name; Get-Content -LiteralPath $_.FullName }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 256ms:
   1 extends SceneTree
   2 ## Semantic material audit (Phase 5, UNI-2952). Run:
   3 ##   <godot console exe> --headless --path client --script res://harness/material_audit.gd [-- --control]
   4 ## Inventory: every .tres under res://assets/materials must be in MATERIALS and vice versa.
   5 ## For each material: it is an ORMMaterial3D; each slot holds the texture at the canonical path
   6 ## res://assets/textures/<asset>_<suffix>_1k.jpg whose manifest entry has that asset AND that map (albedo = Diffuse,
   7 ## ORM = arm, normal = nor_gl); the image is 1024x1024; uv1_scale = 1 / physical size (kit UVs are in metres);
   8 ## triplanar off; texture_repeat on (tiling). Each texture's .import file must leave the channels alone
   9 ## (channel_remap identity, normal_map_invert_y false, roughness/src_normal empty, size_limit 0) and import for 3D use
  10 ## (mipmaps on, VRAM compressed), so what the shader samples is what the publisher shipped.
  11 ## normal_scale must be 1 (review A2 note 5). No material may carry a next_pass (R6 review round 1, finding 1). UNTEXTURED materials (the R6 equipment roles: paint, van paint, trim, glass) must be ORMMaterial3D with every
  12 ## texture slot empty, roughness in 0..1 and triplanar off.
  13 ## `--control` plants single defects in memory and fails unless each one produces its own named finding.
  14 ## Exit 0 = all pass, 1 = a check failed, 2 = could not run.
  15 
  16 const MATERIALS := {
  17 	"res://assets/materials/concrete_floor.tres": "anti_slip_concrete",
  18 	"res://assets/materials/beige_wall.tres": "beige_wall_001",
  19 }
  20 const UNTEXTURED: Array[String] = [
  21 	"res://assets/materials/equipment_paint.tres", "res://assets/materials/van_paint.tres",
  22 	"res://assets/materials/trim.tres", "res://assets/materials/glass.tres",
  23 ]
  24 const MATERIAL_DIR := "res://assets/materials"
  25 const TEXTURE_DIR := "res://assets/textures/"
  26 const MANIFEST := TEXTURE_DIR + "textures-manifest.json"
  27 const EXPECTED_PX := 1024
  28 const SLOTS := {"albedo": ["Diffuse", "diff"], "orm": ["arm", "arm"], "normal": ["nor_gl", "nor_gl"]}
  29 const IMPORT_PARAMS := {
  30 	"process/channel_remap/red": 0, "process/channel_remap/green": 1, "process/channel_remap/blue": 2,
  31 	"process/channel_remap/alpha": 3, "process/normal_map_invert_y": false, "roughness/src_normal": "",
  32 	"process/size_limit": 0, "mipmaps/generate": true, "compress/mode": 2,
  33 }
  34 
  35 var fails: Array[String] = []
  36 var logged := {}
  37 var parsed := {}
  38 
  39 
  40 func _fail(msg: String) -> void:
  41 	fails.append(msg)
  42 	printerr("FAIL: ", msg)
  43 
  44 
  45 func _check_texture(mat_name: String, slot: String, tex: Texture2D, asset: String) -> void:
  46 	var want_map: String = SLOTS[slot][0]
  47 	var want_path: String = TEXTURE_DIR + asset + "_" + SLOTS[slot][1] + "_1k.jpg"
  48 	if tex == null:
  49 		_fail("%s: %s slot is empty" % [mat_name, slot])
  50 		return
  51 	if tex.resource_path != want_path:
  52 		_fail("%s: %s slot holds %s, expected %s" % [mat_name, slot, tex.resource_path, want_path])
  53 		return
  54 	var file := want_path.get_file()
  55 	if not logged.has(file):
  56 		_fail("%s: %s file %s is not in textures-manifest.json" % [mat_name, slot, file])
  57 		return
  58 	var entry: Dictionary = logged[file]
  59 	if entry.get("asset", "") != asset or entry.get("map", "") != want_map:
  60 		_fail("%s: %s manifest entry is asset %s map %s, expected %s %s" % [mat_name, slot, entry.get("asset"), entry.get("map"), asset, want_map])
  61 	var img := tex.get_image()
  62 	if img == null:
  63 		_fail("%s: %s image could not be read" % [mat_name, slot])
  64 	elif img.get_width() != EXPECTED_PX or img.get_height() != EXPECTED_PX:
  65 		_fail("%s: %s is %dx%d, expected %dx%d" % [mat_name, slot, img.get_width(), img.get_height(), EXPECTED_PX, EXPECTED_PX])
  66 	_check_import(mat_name, slot, want_path)
  67 
  68 
  69 func _check_import(mat_name: String, slot: String, path: String) -> void:
  70 	var cfg := ConfigFile.new()
  71 	if cfg.load(path + ".import") != OK:
  72 		_fail("%s: %s has no readable .import file" % [mat_name, slot])
  73 		return
  74 	_check_import_cfg(mat_name, slot, path, cfg)
  75 
  76 
  77 func _check_import_cfg(mat_name: String, slot: String, path: String, cfg: ConfigFile) -> void:
  78 	if cfg.get_value("deps", "source_file", "") != path:
  79 		_fail("%s: %s .import source_file is %s" % [mat_name, slot, cfg.get_value("deps", "source_file", "")])
  80 	for key in IMPORT_PARAMS:
  81 		var got = cfg.get_value("params", key, null)
  82 		if got != IMPORT_PARAMS[key]:
  83 			_fail("%s: %s import %s is %s, expected %s" % [mat_name, slot, key, str(got), str(IMPORT_PARAMS[key])])
  84 
  85 
  86 func _audit(path: String, mat, asset: String) -> void:
  87 	if not (mat is ORMMaterial3D):
  88 		_fail("%s: is %s, expected ORMMaterial3D" % [path, mat.get_class()])
  89 		return
  90 	var m: ORMMaterial3D = mat
  91 	_check_texture(path, "albedo", m.albedo_texture, asset)
  92 	_check_texture(path, "orm", m.orm_texture, asset)
  93 	if not m.normal_enabled:
  94 		_fail("%s: normal mapping disabled" % path)
  95 	_check_texture(path, "normal", m.normal_texture, asset)
  96 	var size_m := 0.0
  97 	for e in parsed["files"]:
  98 		if e["asset"] == asset:
  99 			size_m = float(e["physical_size_m"])
 100 	if size_m <= 0.0:
 101 		_fail("%s: no physical_size_m logged for %s" % [path, asset])
 102 	else:
 103 		var want := 1.0 / size_m
 104 		for i in 3:
 105 			if abs(m.uv1_scale[i] - want) > 0.001:
 106 				_fail("%s: uv1_scale[%d]=%f, expected 1/%.2f m = %f" % [path, i, m.uv1_scale[i], size_m, want])
 107 	if m.uv1_triplanar:
 108 		_fail("%s: triplanar on; kit UVs are authored in metres" % path)
 109 	if m.texture_repeat == false:
 110 		_fail("%s: texture_repeat off; tiling disabled" % path)
 111 	if absf(m.normal_scale - 1.0) > 0.001:
 112 		_fail("%s: normal_scale %f, expected 1 (the publisher's normal map as shipped)" % [path, m.normal_scale])
 113 	_check_no_pass(path, m)
 114 	print("checked ", path)
 115 
 116 
 117 ## An extra render pass draws over the audited one and is not itself audited, so none is allowed (R6 review round 1,
 118 ## finding 1: an embedded ShaderMaterial in trim.tres next_pass passed every check).
 119 func _check_no_pass(path: String, m: Material) -> void:
 120 	if m.next_pass != null:
 121 		_fail("%s: has a next_pass %s; extra render passes are not audited" % [path, m.next_pass.get_class()])
 122 
 123 
 124 func _audit_untextured(path: String, mat) -> void:
 125 	if not (mat is ORMMaterial3D):
 126 		_fail("%s: is %s, expected ORMMaterial3D" % [path, mat.get_class()])
 127 		return
 128 	var m: ORMMaterial3D = mat
 129 	for slot in BaseMaterial3D.TEXTURE_MAX:  # every slot, not three named ones (review L1 round 1, note 14)
 130 		if m.get_texture(slot) != null:
 131 			_fail("%s: untextured material has a texture in its slot %d" % [path, slot])
 132 	if m.roughness < 0.0 or m.roughness > 1.0:
 133 		_fail("%s: roughness %f outside 0..1" % [path, m.roughness])
 134 	if m.uv1_triplanar:
 135 		_fail("%s: triplanar on" % path)
 136 	_check_no_pass(path, m)
 137 	print("checked ", path, " (untextured)")
 138 
 139 
 140 func _control(label: String, mat: ORMMaterial3D, asset: String, needle: String) -> void:
 141 	var before := fails.size()
 142 	_audit("<control: %s>" % label, mat, asset)
 143 	var found := false
 144 	for i in range(before, fails.size()):
 145 		if fails[i].contains(needle):
 146 			found = true
 147 	fails.resize(before)
 148 	if found:
 149 		print("control %s: caught" % label)
 150 	else:
 151 		_fail("control not caught: %s (no finding containing '%s')" % [label, needle])
 152 
 153 
 154 func _control_untextured(label: String, mat: ORMMaterial3D, needle: String) -> void:
 155 	var before := fails.size()
 156 	_audit_untextured("<control: %s>" % label, mat)
 157 	var found := false
 158 	for i in range(before, fails.size()):
 159 		if fails[i].contains(needle):
 160 			found = true
 161 	fails.resize(before)
 162 	if found:
 163 		print("control %s: caught" % label)
 164 	else:
 165 		_fail("control not caught: %s (no finding containing '%s')" % [label, needle])
 166 
 167 
 168 func _good(asset: String) -> ORMMaterial3D:
 169 	var m := ORMMaterial3D.new()
 170 	m.albedo_texture = load(TEXTURE_DIR + asset + "_diff_1k.jpg")
 171 	m.orm_texture = load(TEXTURE_DIR + asset + "_arm_1k.jpg")
 172 	m.normal_enabled = true
 173 	m.normal_texture = load(TEXTURE_DIR + asset + "_nor_gl_1k.jpg")
 174 	m.uv1_scale = Vector3.ONE / 3.0
 175 	return m
 176 
 177 
 178 func _init() -> void:
 179 	if not FileAccess.file_exists(MANIFEST):
 180 		printerr("manifest missing: ", MANIFEST)
 181 		quit(2)
 182 		return
 183 	var p = JSON.parse_string(FileAccess.get_file_as_string(MANIFEST))
 184 	if typeof(p) != TYPE_DICTIONARY or not p.has("files"):
 185 		printerr("manifest unreadable")
 186 		quit(2)
 187 		return
 188 	parsed = p
 189 	for e in parsed["files"]:
 190 		logged[e["file"]] = e
 191 	# inventory: discovered materials must equal the audited set
 192 	var found := {}
 193 	for f in DirAccess.get_files_at(MATERIAL_DIR):
 194 		if f.ends_with(".tres"):
 195 			found[MATERIAL_DIR + "/" + f] = true
 196 	for path in found:
 197 		if not (MATERIALS.has(path) or UNTEXTURED.has(path)):
 198 			_fail("%s: material on disk but not audited (add it to MATERIALS or UNTEXTURED)" % path)
 199 	for path in MATERIALS.keys() + UNTEXTURED:
 200 		if not found.has(path):
 201 			_fail("%s: audited material missing on disk" % path)
 202 	for path in MATERIALS:
 203 		var mat = load(path)
 204 		if mat == null:
 205 			_fail("%s: did not load" % path)
 206 			continue
 207 		_audit(path, mat, MATERIALS[path])
 208 	for path in UNTEXTURED:
 209 		var mat = load(path)
 210 		if mat == null:
 211 			_fail("%s: did not load" % path)
 212 			continue
 213 		_audit_untextured(path, mat)
 214 	if "--control" in OS.get_cmdline_user_args():
 215 		var a := "beige_wall_001"
 216 		var g := _good(a)
 217 		var before := fails.size()
 218 		_audit("<control: good in-memory material>", g, a)
 219 		if fails.size() != before:
 220 			_fail("control baseline: a correct in-memory material produced findings")
 221 		var c := _good(a); c.albedo_texture = c.orm_texture
 222 		_control("ARM map in the albedo slot", c, a, "albedo slot holds")
 223 		c = _good(a); c.normal_enabled = false
 224 		_control("normal mapping off", c, a, "normal mapping disabled")
 225 		c = _good(a); c.normal_texture = load(TEXTURE_DIR + "anti_slip_concrete_nor_gl_1k.jpg")
 226 		_control("normal map from another asset", c, a, "normal slot holds")
 227 		c = _good(a); c.uv1_scale = Vector3.ONE
 228 		_control("wrong UV scale", c, a, "uv1_scale")
 229 		c = _good(a); c.uv1_triplanar = true
 230 		_control("triplanar on", c, a, "triplanar")
 231 		c = _good(a); c.texture_repeat = false
 232 		_control("tiling off", c, a, "texture_repeat off")
 233 		c = _good(a); c.orm_texture = null
 234 		_control("empty ORM slot", c, a, "orm slot is empty")
 235 		c = _good(a); c.normal_scale = 0.0
 236 		_control("normal_scale 0", c, a, "normal_scale")
 237 		c = _good(a); c.next_pass = ShaderMaterial.new()
 238 		_control("ShaderMaterial in next_pass", c, a, "has a next_pass")
 239 		var u := ORMMaterial3D.new(); u.albedo_texture = load(TEXTURE_DIR + a + "_diff_1k.jpg")
 240 		_control_untextured("untextured material with a texture", u, "has a texture in its")
 241 		# The finding as reported: trim.tres from disk with an embedded ShaderMaterial in next_pass.
 242 		var t: ORMMaterial3D = ResourceLoader.load("res://assets/materials/trim.tres", "", ResourceLoader.CACHE_MODE_IGNORE)
 243 		t.next_pass = ShaderMaterial.new()
 244 		_control_untextured("trim with a ShaderMaterial in next_pass", t, "has a next_pass")
 245 		# import-setting controls: a real .import file with one parameter changed in memory
 246 		var tex_path := TEXTURE_DIR + a + "_nor_gl_1k.jpg"
 247 		var bad_params := {
 248 			"normal map Y inverted on import": ["process/normal_map_invert_y", true, "normal_map_invert_y"],
 249 			"roughness channel remapped on import": ["process/channel_remap/green", 2, "channel_remap/green"],
 250 			"mipmaps off on import": ["mipmaps/generate", false, "mipmaps/generate"],
 251 		}
 252 		for label in bad_params:
 253 			var cfg := ConfigFile.new()
 254 			if cfg.load(tex_path + ".import") != OK:
 255 				_fail("control %s: could not load %s.import" % [label, tex_path])
 256 				continue
 257 			cfg.set_value("params", bad_params[label][0], bad_params[label][1])
 258 			var before2 := fails.size()
 259 			_check_import_cfg("<control: %s>" % label, "normal", tex_path, cfg)
 260 			var hit := false
 261 			for i in range(before2, fails.size()):
 262 				if fails[i].contains(bad_params[label][2]):
 263 					hit = true
 264 			fails.resize(before2)
 265 			if hit:
 266 				print("control %s: caught" % label)
 267 			else:
 268 				_fail("control not caught: %s" % label)
 269 	if fails.is_empty():
 270 		print("MATERIAL AUDIT: PASS (", MATERIALS.size() + UNTEXTURED.size(), " materials)")
 271 		quit(0)
 272 	else:
 273 		print("MATERIAL AUDIT: FAIL (", fails.size(), " problems)")
 274 		quit(1)
beige_wall.tres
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
concrete_floor.tres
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
equipment_paint.tres
[gd_resource type="ORMMaterial3D" format=3]

[resource]
resource_name = "equipment_paint"
albedo_color = Color(0.82, 0.62, 0.16, 1)
metallic = 0.1
roughness = 0.55
glass.tres
[gd_resource type="ORMMaterial3D" format=3]

[resource]
resource_name = "glass"
albedo_color = Color(0.1, 0.13, 0.16, 1)
metallic = 0.2
roughness = 0.05
trim.tres
[gd_resource type="ORMMaterial3D" format=3]

[resource]
resource_name = "trim"
albedo_color = Color(0.06, 0.06, 0.065, 1)
roughness = 0.85
van_paint.tres
[gd_resource type="ORMMaterial3D" format=3]

[resource]
resource_name = "van_paint"
albedo_color = Color(0.88, 0.89, 0.9, 1)
metallic = 0.1
roughness = 0.4

 succeeded in 302ms:
diff --git a/client/harness/material_audit.gd b/client/harness/material_audit.gd
index 2caaff8..df5c76e 100644
--- a/client/harness/material_audit.gd
+++ b/client/harness/material_audit.gd
@@ -8,7 +8,7 @@ extends SceneTree
 ## triplanar off; texture_repeat on (tiling). Each texture's .import file must leave the channels alone
 ## (channel_remap identity, normal_map_invert_y false, roughness/src_normal empty, size_limit 0) and import for 3D use
 ## (mipmaps on, VRAM compressed), so what the shader samples is what the publisher shipped.
-## normal_scale must be 1 (review A2 note 5). UNTEXTURED materials (the R6 equipment roles: paint, van paint, trim, glass) must be ORMMaterial3D with every
+## normal_scale must be 1 (review A2 note 5). No material may carry a next_pass (R6 review round 1, finding 1). UNTEXTURED materials (the R6 equipment roles: paint, van paint, trim, glass) must be ORMMaterial3D with every
 ## texture slot empty, roughness in 0..1 and triplanar off.
 ## `--control` plants single defects in memory and fails unless each one produces its own named finding.
 ## Exit 0 = all pass, 1 = a check failed, 2 = could not run.
@@ -110,9 +110,17 @@ func _audit(path: String, mat, asset: String) -> void:
 		_fail("%s: texture_repeat off; tiling disabled" % path)
 	if absf(m.normal_scale - 1.0) > 0.001:
 		_fail("%s: normal_scale %f, expected 1 (the publisher's normal map as shipped)" % [path, m.normal_scale])
+	_check_no_pass(path, m)
 	print("checked ", path)
 
 
+## An extra render pass draws over the audited one and is not itself audited, so none is allowed (R6 review round 1,
+## finding 1: an embedded ShaderMaterial in trim.tres next_pass passed every check).
+func _check_no_pass(path: String, m: Material) -> void:
+	if m.next_pass != null:
+		_fail("%s: has a next_pass %s; extra render passes are not audited" % [path, m.next_pass.get_class()])
+
+
 func _audit_untextured(path: String, mat) -> void:
 	if not (mat is ORMMaterial3D):
 		_fail("%s: is %s, expected ORMMaterial3D" % [path, mat.get_class()])
@@ -125,6 +133,7 @@ func _audit_untextured(path: String, mat) -> void:
 		_fail("%s: roughness %f outside 0..1" % [path, m.roughness])
 	if m.uv1_triplanar:
 		_fail("%s: triplanar on" % path)
+	_check_no_pass(path, m)
 	print("checked ", path, " (untextured)")
 
 
@@ -142,6 +151,20 @@ func _control(label: String, mat: ORMMaterial3D, asset: String, needle: String)
 		_fail("control not caught: %s (no finding containing '%s')" % [label, needle])
 
 
+func _control_untextured(label: String, mat: ORMMaterial3D, needle: String) -> void:
+	var before := fails.size()
+	_audit_untextured("<control: %s>" % label, mat)
+	var found := false
+	for i in range(before, fails.size()):
+		if fails[i].contains(needle):
+			found = true
+	fails.resize(before)
+	if found:
+		print("control %s: caught" % label)
+	else:
+		_fail("control not caught: %s (no finding containing '%s')" % [label, needle])
+
+
 func _good(asset: String) -> ORMMaterial3D:
 	var m := ORMMaterial3D.new()
 	m.albedo_texture = load(TEXTURE_DIR + asset + "_diff_1k.jpg")
@@ -211,18 +234,14 @@ func _init() -> void:
 		_control("empty ORM slot", c, a, "orm slot is empty")
 		c = _good(a); c.normal_scale = 0.0
 		_control("normal_scale 0", c, a, "normal_scale")
+		c = _good(a); c.next_pass = ShaderMaterial.new()
+		_control("ShaderMaterial in next_pass", c, a, "has a next_pass")
 		var u := ORMMaterial3D.new(); u.albedo_texture = load(TEXTURE_DIR + a + "_diff_1k.jpg")
-		var before_u := fails.size()
-		_audit_untextured("<control: untextured material with a texture>", u)
-		var hit_u := false
-		for i in range(before_u, fails.size()):
-			if fails[i].contains("has a texture in its"):
-				hit_u = true
-		fails.resize(before_u)
-		if hit_u:
-			print("control untextured material with a texture: caught")
-		else:
-			_fail("control not caught: untextured material with a texture")
+		_control_untextured("untextured material with a texture", u, "has a texture in its")
+		# The finding as reported: trim.tres from disk with an embedded ShaderMaterial in next_pass.
+		var t: ORMMaterial3D = ResourceLoader.load("res://assets/materials/trim.tres", "", ResourceLoader.CACHE_MODE_IGNORE)
+		t.next_pass = ShaderMaterial.new()
+		_control_untextured("trim with a ShaderMaterial in next_pass", t, "has a next_pass")
 		# import-setting controls: a real .import file with one parameter changed in memory
 		var tex_path := TEXTURE_DIR + a + "_nor_gl_1k.jpg"
 		var bad_params := {
diff --git a/client/harness/scene_audit.gd b/client/harness/scene_audit.gd
index 3586dd4..ad57bbf 100644
--- a/client/harness/scene_audit.gd
+++ b/client/harness/scene_audit.gd
@@ -105,6 +105,8 @@ func audit(world: Node, label: String) -> int:
 				_fail("%s: %s surface %d material %s is not an audited material" % [where, file, s, mat.resource_path if mat else "<none>"])
 			elif want != "" and mat.resource_path != want:
 				_fail("%s: %s surface %d has the wrong material %s, expected %s" % [where, file, s, mat.resource_path, want])
+			elif mat.next_pass != null:
+				_fail("%s: %s surface %d material %s has a next_pass; extra render passes are not audited" % [where, file, s, mat.resource_path])
 			elif not _same_material(mat, _from_disk(mat.resource_path)):
 				_fail("%s: %s surface %d material does not equal the audited material on disk at %s (took over the path?)" % [where, file, s, mat.resource_path])
 			var arrays := mi.mesh.surface_get_arrays(s)
@@ -256,11 +258,15 @@ func _load_reference() -> void:
 
 ## The material a surface must carry: a kit piece takes its kind's material; an equipment surface takes the material for
 ## the role its geometry has in the file on disk (R6). "" means the geometry is not in the file (the geometry check fails).
+## A role home_base.gd does not map returns a name no material has, so the surface fails as the wrong material (R6
+## review round 1, note 2).
 func _want(file: String, h: String) -> String:
 	if RWHomeBase.KIND[file] != "equipment":
 		return RWHomeBase.MATERIALS[RWHomeBase.KIND[file]]
 	var role: String = (_reference.get(file, {}) as Dictionary).get(h, "")
-	return RWHomeBase.ROLE_MATERIALS.get(role, "")
+	if role == "":
+		return ""
+	return RWHomeBase.ROLE_MATERIALS.get(role, "<no material for role %s>" % role)
 
 
 ## sha256 of a surface's primitive type and arrays: the same arrays drawn as lines or points are a different surface
@@ -443,6 +449,19 @@ func _controls(scene: RWHomeBase) -> void:
 	if fails.size() != clean_from:
 		_fail("control aftermath: the path takeover leaked into later worlds")
 
+	# An extra pass on the role material the scene draws (R6 review round 1, finding 1); cleared again before the next
+	# world, and the aftermath proves it.
+	var trim: Material = load(RWHomeBase.ROLE_MATERIALS["trim"])
+	trim.next_pass = ShaderMaterial.new()
+	_control("ShaderMaterial in the trim next_pass", scene.build_world(), "has a next_pass")
+	trim.next_pass = null
+	w = scene.build_world()
+	clean_from = fails.size()
+	audit(w, "<control aftermath: untouched world after the next_pass control>")
+	w.free()
+	if fails.size() != clean_from:
+		_fail("control aftermath: the next_pass control leaked into later worlds")
+
 	w = scene.build_world()
 	w.find_child("area_office", true, false).free()
 	_control("office anchor removed", w, "area office missing")
@@ -532,6 +551,15 @@ func _controls(scene: RWHomeBase) -> void:
 	van_body.set_surface_override_material(_surface_with_role(van_body, "van.glb", "glass"), load(RWHomeBase.ROLE_MATERIALS["trim"]))
 	_control("van glass painted as trim", w, "has the wrong material")
 
+	# A role the file names but home_base.gd does not map must not leave the surface free to take any audited material
+	# (R6 review round 1, note 2). The reference entry is renamed in memory and put back after the control.
+	w = scene.build_world()
+	var van_glass := _first(w, "van.glb")
+	var glass_hash := _arrays_hash(van_glass.mesh, _surface_with_role(van_glass, "van.glb", "glass"))
+	_reference["van.glb"][glass_hash] = "chrome"
+	_control("van glass under a role home_base.gd does not map", w, "no material for role chrome")
+	_reference["van.glb"][glass_hash] = "glass"
+
 	# R5 round 1, finding 1: the van and the apron must be drawn, and the van must stay inside the vehicle area.
 	w = scene.build_world()
 	var van := _first(w, "van.glb")
diff --git a/docs/checks/R6-REVIEW-PROMPT.md b/docs/checks/R6-REVIEW-PROMPT.md
index ead442c..fffb306 100644
--- a/docs/checks/R6-REVIEW-PROMPT.md
+++ b/docs/checks/R6-REVIEW-PROMPT.md
@@ -16,7 +16,14 @@ What changed (compare with 395c73b, the R5 handoff commit: `git diff 395c73b --
 - tools/run_harness.py: NODE_DIR is the Node installer folder or, when that folder has no node.exe, the nvm-windows link C:/nvm/nodejs (the installer folder is gone on this machine, so the done gate's bare PATH could not find node and C1, C2, C5 and C8 failed on 11b4d9f).
 - Evidence: receipts/R6/ (photo run, level-run.json, record, service evidence, checkpoints/*.png); receipts/phase4/; done-gate verify PASS on 3a5a183 (C1 to C9, all exit 0).
 
-Read only: docs/REALISM-GROWTH-PLAN.md, docs/HANDOFF.md (top section), tools/build_equipment.py, tools/check_kit.py, tools/run_harness.py, client/levels/l1_home_base/home_base.gd, client/harness/scene_audit.gd, client/harness/material_audit.gd, client/assets/materials/*.tres, client/assets/equipment/*.json, .claude/done/work/w_798795f7f981/contract.json, receipts/R6/* (open every PNG), receipts/R5/checkpoints/*.png (before). You may run the checkers read-only, writing only into a temporary directory: `python tools/check_kit.py --control`, and the Godot audits `--headless --path client --script res://harness/scene_audit.gd -- --control` and `res://harness/material_audit.gd -- --control`. Godot: C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe. Do not change tracked files.
+Round 2. Round 1 (receipts/R6/round1-codex.md, reviewed head 17ef69d) was BLOCKED by finding 1: a ShaderMaterial embedded in trim.tres through next_pass passed every check. Changes since 8ddb6cd (`git diff 8ddb6cd -- client tools docs`):
+- client/harness/material_audit.gd: every audited material, textured or untextured, fails if next_pass is set ("has a next_pass"). Controls: a textured material with a ShaderMaterial in next_pass; trim.tres loaded from disk (cache ignored) with a ShaderMaterial in next_pass.
+- client/harness/scene_audit.gd: a drawn surface whose material has a next_pass fails ("has a next_pass"); control: the trim material the scene draws given a ShaderMaterial next_pass, cleared after, with an aftermath audit of an untouched world. Note 2: an equipment surface whose role the file names but ROLE_MATERIALS does not map now expects "<no material for role X>", so it fails as the wrong material instead of accepting any audited material; control: the van glass surface renamed to role chrome in the reference.
+- tools/check_kit.py: ROLES must equal the keys of ROLE_MATERIALS read from home_base.gd; control: home_base.gd text with the trim entry removed.
+- Each new control was shown to fail with its check removed (four mutants, each exit 1 with "control not caught"/"MISSED"; files restored byte for byte). Receipts and done-gate verify are re-made on the fix commit.
+For round 2, also say whether finding 1 and note 2 are resolved, and whether any other way remains for an extra pass or an unaudited material to render on an audited surface.
+
+Read only: docs/REALISM-GROWTH-PLAN.md, docs/HANDOFF.md (top section), tools/build_equipment.py, tools/check_kit.py, tools/run_harness.py, client/levels/l1_home_base/home_base.gd, client/harness/scene_audit.gd, client/harness/material_audit.gd, client/assets/materials/*.tres, client/assets/equipment/*.json, .claude/done/work/w_798795f7f981/contract.json, receipts/R6/* (open every PNG; round1-codex.md is the previous review), receipts/R5/checkpoints/*.png (before). You may run the checkers read-only, writing only into a temporary directory: `python tools/check_kit.py --control`, and the Godot audits `--headless --path client --script res://harness/scene_audit.gd -- --control` and `res://harness/material_audit.gd -- --control`. Godot: C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe. Do not change tracked files.
 
 Check each requirement and say whether the evidence supports it:
 1. Roles in the files: does each .glb have one primitive per role, named through its glTF material, with the roles the builder assigns? Did the rebuild change any geometry other than the roles and the van windscreen (sizes, closed solids, outward winding, metre UVs, triangle counts)?
diff --git a/tools/check_kit.py b/tools/check_kit.py
index 39ce224..af158c4 100644
--- a/tools/check_kit.py
+++ b/tools/check_kit.py
@@ -22,7 +22,7 @@ For every .glb under client/assets/kit and client/assets/equipment:
     buffer view. Anything else is refused, so the checker always reads the bytes that are drawn (review R2 round 3,
     finding 1: a second buffer embedded as a data URI).
   - equipment only (R6): every primitive names its role through its glTF material, the name is one of ROLES (the keys
-    of home_base.gd ROLE_MATERIALS), no role is on more than one primitive, and a piece has at least two roles.
+    of home_base.gd ROLE_MATERIALS, read from that file and compared), no role is on more than one primitive, and a piece has at least two roles.
 The derived total must stay under 150,000, which is an inventory total, not an on-screen budget (no scene
 instantiates the kit yet; a scene check belongs to L1).
 
@@ -31,11 +31,12 @@ a wrong hash, a wrong triangle count, a primitive without UVs, an equipment swap
 an inside-out equipment piece, one flipped face, normals pointing inward, equipment without UVs, a sparse override that
 halves the piece, a declared extension, an inward shell touching the piece at one vertex, an unused full-size mesh beside
 a drawn half-size one, a second buffer as a data URI holding half-size data, an accessor reaching outside its buffer
-view, a material named for no role, every primitive on one role) and fails unless every control is caught.
+view, a material named for no role, every primitive on one role, a role missing from home_base.gd ROLE_MATERIALS) and fails unless every control is caught.
 """
 import hashlib
 import json
 import os
+import re
 import struct
 import sys
 
@@ -51,6 +52,7 @@ COMPONENT = {5121: "B", 5123: "H", 5125: "I", 5126: "f"}
 WIDTH = {"SCALAR": 1, "VEC2": 2, "VEC3": 3, "VEC4": 4}
 WELD = 1e-5  # metres: positions closer than this are the same point when finding closed parts
 ROLES = ("paint", "white_paint", "trim", "glass")  # home_base.gd ROLE_MATERIALS keys (R6)
+HOME_BASE = os.path.join(ROOT, "client", "levels", "l1_home_base", "home_base.gd")
 
 
 def glb_json(path_or_bytes):
@@ -264,6 +266,18 @@ def equipment_roles(f, doc):
     return problems
 
 
+def role_map_problems(gd_text):
+    """ROLES must be exactly the keys of home_base.gd ROLE_MATERIALS, so a role this checker accepts always has a
+    material in the scene (R6 review round 1, note 2)."""
+    m = re.search(r"const ROLE_MATERIALS := \{(.*?)\n\}", gd_text, re.S)
+    if not m:
+        return ["home_base.gd: no ROLE_MATERIALS block found"]
+    keys = set(re.findall(r'^\s*"([^"]+)"\s*:', m.group(1), re.M))
+    if keys != set(ROLES):
+        return [f"home_base.gd ROLE_MATERIALS keys {sorted(keys)} differ from check_kit ROLES {sorted(ROLES)}"]
+    return []
+
+
 def check_set(name, files, manifest, need_uv, real=None):
     """files: {filename: bytes}. manifest: parsed manifest dict. Returns (problems, derived_triangles)."""
     problems, derived = [], 0
@@ -552,6 +566,9 @@ def main():
         pr, tris = check_set(name, files, manifest, spec["uv"], real if name == "equipment" else None)
         problems += pr
         derived += tris
+    with open(HOME_BASE, encoding="utf-8") as fh:
+        home_base = fh.read()
+    problems += role_map_problems(home_base)
     if derived >= BUDGET:
         problems.append(f"derived triangles {derived} >= inventory ceiling {BUDGET}")
     print(f"MESHES: {sum(len(f) for f, _ in sets.values())} files, {derived} triangles derived from the files (inventory ceiling {BUDGET})")
@@ -563,6 +580,9 @@ def main():
         pr, _ = check_set("equipment", swapped, eq_manifest, True, real)
         results.append(("equipment swap", any("sha256" in x and first in x for x in pr)))
         results += equipment_controls(eq_files, eq_manifest, real)
+        unmapped = home_base.replace('\t"trim": "res://assets/materials/trim.tres",\n', "", 1)
+        results.append(("role missing from home_base.gd ROLE_MATERIALS",
+                        unmapped != home_base and any("differ from check_kit ROLES" in x for x in role_map_problems(unmapped))))
         for label, caught in results:
             print(f"control {label}: {'caught' if caught else 'MISSED'}")
             if not caught:
{
  "schema": "done/1",
  "work_id": "w_798795f7f981",
  "version": 1,
  "supersedes": null,
  "goal": "R6 on rw/r6-wip. Replaces w_8abf17893a64 (v14), whose lock is bound to main@ and does not authorise rw/r6-wip. Goal and the 9 criteria C1-C9 are copied verbatim from v14. v14 goal: R6 surfaces by role on the L1 equipment (docs/REALISM-GROWTH-PLAN.md, R5 review note 8: the van is all yellow, tyres and windows included): tools/build_equipment.py gives every part a role (paint, white_paint, trim, glass) as its Blender material, so each .glb has one primitive per role; three new untextured audited materials (trim, glass, van paint); home_base.gd paints each surface by its role; the van gets white paint, black tyres and bumpers, and glass side windows and windscreen. Sizes and placements unchanged; triangle counts unchanged except the van's new windscreen panel (12 triangles). No download, no spend.",
  "created_at_utc": "2026-10-18T09:28:49Z",
  "identity_key": "rw/r6-wip@C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.git",
  "baseline_observed": {
    "head": "d1f1707be19350a9403a09c1090f4169540060c2",
    "branch": "rw/r6-wip",
    "dirty_count": 1
  },
  "criteria": [
    {
      "id": "C1",
      "text": "Service worktree D:/ug-wt-rw-service: vitest for restoration-world passes (scenario incl. create-business accept/refuse with reason, service owner-role check and attempt-log reason, schema parity) and the strict type check passes",
      "recipe": "\"C:/Program Files/Python311/python.exe\" tools/service_check.py",
      "timeout": 600
    },
    {
      "id": "C2",
      "text": "client/core/rw_types.gd equals a fresh generation from world.schema.json byte for byte (business, homeBase, country, currency, area and address-reason enums included)",
      "recipe": "\"C:/Program Files/Python311/python.exe\" tools/check_types.py",
      "timeout": 300
    },
    {
      "id": "C3",
      "text": "Headless Godot 4.7.2 material audit: every material under res://assets/materials audited (textured kit materials bound to canonical textures, 1024 px, uv1_scale = 1 / physical size, normal_scale 1, tiling on; untextured equipment paint has empty slots); single-defect controls each raise their own finding R6: the untextured list holds equipment paint, van paint, trim and glass; each passes the untextured checks.",
      "recipe": "\"C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe\" --headless --path client --script res://harness/material_audit.gd -- --control",
      "timeout": 600
    },
    {
      "id": "C4",
      "text": "Headless Godot 4.7.2 scene audit of the home base: every MeshInstance3D comes from an audited kit or equipment .glb (no primitive placeholder meshes), every surface carries the audited material for its kind, kit and equipment surfaces carry metre UVs (every triangle edge as long in UV as in metres), on-screen triangle total under 150000, five area labels present; single-defect controls each raise their own finding R5 (review R5 round 1): on the built scene a van is drawn with its drawn outline inside the vehicle area floor, and at least 40 apron floor slabs are drawn outside the five areas; controls (van not drawn, apron not drawn, van front past the vehicle area) are each caught. R6: an equipment surface's material comes from its role, read from the audited file's surface of the same geometry hash (not from the instance), so a trim surface painted with body paint, or glass painted as trim, fails; controls for both are caught.",
      "recipe": "\"C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe\" --headless --path client --script res://harness/scene_audit.gd -- --control",
      "timeout": 600
    },
    {
      "id": "C5",
      "text": "Filmed L1 run against the isolated test service: run file l1-home-base.json with 4 actions and the ACC-1a..NEG-1 assertions is ACCEPTED by check_completion against the service attempt log; run.avi has frames; checkpoint PNGs wide, office, equipment-bay exist and are not blank; the HUD display snapshot equals the service state at every checkpoint; controls (altered display, missing PNG, blank PNG) are each rejected",
      "recipe": "\"C:/Program Files/Python311/python.exe\" tools/run_level.py client/harness/runs/l1-home-base.json --out %TEMP%\\rw-l1-verify",
      "timeout": 900
    },
    {
      "id": "C6",
      "text": "Headless Godot 4.7.2 look audit of the home base environment and sun (R1): sky background with a PhysicalSkyMaterial, ambient and reflected light from the sky, filmic tone map, SSAO, SDFGI, glow and fog on with fog density at most 0.01, sun shadows on with angular distance above 0 (soft shadows); one control per setting turns it off or changes it and each raises its own finding",
      "recipe": "\"C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe\" --headless --path client --script res://harness/look_audit.gd -- --control",
      "timeout": 600
    },
    {
      "id": "C7",
      "text": "Mesh inventory (R2): every kit and equipment .glb is in its manifest with matching sha256 and triangle count derived from the file; kit and equipment primitives carry UVs; each equipment piece's size, read from the GLB position bounds, is within 10 percent of its recorded real class dimensions on every axis; every closed part of every equipment piece has its faces pointing outward (positive signed volume); controls (unlisted file, wrong hash, wrong triangle count, missing UVs, equipment swap, piece at half scale, inside-out part, equipment without UVs) are each caught R6: every equipment primitive's material is one of paint, white_paint, trim, glass, and each piece has at least two roles; controls (an unknown role, a piece with one role) each fail.",
      "recipe": "\"C:/Program Files/Python311/python.exe\" tools/check_kit.py --control",
      "timeout": 300
    },
    {
      "id": "C8",
      "text": "Filmed R4 photo run against the isolated test service: run file l1-photo.json creates the fictional business and is ACCEPTED by check_completion against the service attempt log; one checkpoint frame per named view (wide, office, dispatch, equipment-bay, drying-storage, vehicle-area, equipment-close, storage-close) exists at 1920x1080 and is not blank; every film frame decodes; the display snapshot equals the service state at every checkpoint; the film controls are each rejected",
      "recipe": "\"C:/Program Files/Python311/python.exe\" tools/run_level.py client/harness/runs/l1-photo.json --out %TEMP%/rw-r4-verify",
      "timeout": 600
    },
    {
      "id": "C9",
      "text": "The van is registered where the checkers read it: equipment-manifest.json lists van.glb, the file is on disk, and real-dimensions.json records its class size [1.950, 2.280, 5.915] m with a source. Checked by tools/check_r5.py (exit 1 on any gap; --control: four altered copies each fail). Placement is C4.",
      "recipe": "\"C:/Program Files/Python311/python.exe\" tools/check_r5.py",
      "timeout": 60
    }
  ]
}
Godot Engine v4.7.2.stable.official.ed1daf0bf - https://godotengine.org
Vulkan 1.4.303 - Forward+ - Using Device #0: NVIDIA - NVIDIA GeForce GTX 1050

Movie Maker mode enabled, recording movie in 1920�-1080 @ 30 FPS...
RUN STEP f=0 film window moved off-screen to x=5320
RUN STEP f=0 test service check start
RUN STEP f=7 test service check done
RUN STEP f=7 setup start
RUN STEP f=23 setup done
RUN STEP f=23 first refresh start
RUN STEP f=31 first refresh done
RUN STEP f=31 camera_ready start
RUN STEP f=98 camera_ready done
RUN STEP f=98 action 1: send start
RUN STEP f=106 action 1: send done
RUN STEP f=106 action 1: refresh start
RUN BEAT t=6188 f=108 drawn=108
RUN WINDOW mode=0 can_draw=true focused=false render_loop=true low_cpu=false pos=(5320, 0) no_focus=true
RUN STEP f=114 action 1: refresh done
RUN STEP f=114 capture wide: camera to wide
RUN STEP f=145 capture wide: refresh
RUN STEP f=153 capture wide: waiting for the frame to draw
RUN STEP f=153 capture wide: frame drawn
RUN STEP f=153 capture office: camera to office
RUN STEP f=184 capture office: refresh
RUN STEP f=192 capture office: waiting for the frame to draw
RUN STEP f=192 capture office: frame drawn
RUN STEP f=192 capture dispatch: camera to dispatch
RUN BEAT t=11216 f=204 drawn=204
RUN WINDOW mode=0 can_draw=true focused=false render_loop=true low_cpu=false pos=(5320, 0) no_focus=true
RUN STEP f=223 capture dispatch: refresh
RUN STEP f=231 capture dispatch: waiting for the frame to draw
RUN STEP f=231 capture dispatch: frame drawn
RUN STEP f=231 capture equipment-bay: camera to equipment-bay
RUN STEP f=262 capture equipment-bay: refresh
RUN STEP f=270 capture equipment-bay: waiting for the frame to draw
RUN STEP f=270 capture equipment-bay: frame drawn
RUN STEP f=270 capture drying-storage: camera to drying-storage
RUN BEAT t=16247 f=296 drawn=296
RUN WINDOW mode=0 can_draw=true focused=false render_loop=true low_cpu=false pos=(5320, 0) no_focus=true
RUN STEP f=301 capture drying-storage: refresh
RUN STEP f=309 capture drying-storage: waiting for the frame to draw
RUN STEP f=309 capture drying-storage: frame drawn
RUN STEP f=309 capture vehicle-area: camera to vehicle-area
RUN STEP f=340 capture vehicle-area: refresh
RUN STEP f=348 capture vehicle-area: waiting for the frame to draw
RUN STEP f=348 capture vehicle-area: frame drawn
RUN STEP f=348 capture equipment-close: camera to equipment-close
RUN STEP f=379 capture equipment-close: refresh
RUN BEAT t=21272 f=381 drawn=381
RUN WINDOW mode=0 can_draw=true focused=false render_loop=true low_cpu=false pos=(5320, 0) no_focus=true
RUN STEP f=387 capture equipment-close: waiting for the frame to draw
RUN STEP f=387 capture equipment-close: frame drawn
RUN STEP f=387 capture storage-close: camera to storage-close
RUN STEP f=418 capture storage-close: refresh
RUN STEP f=426 capture storage-close: waiting for the frame to draw
RUN STEP f=426 capture storage-close: frame drawn
--------------------------------------------------------------------------------
Done recording movie at path: C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\R6\run.avi
428 frames at 30 FPS (movie length: 00:00:14:08), recorded in 00:00:24 (58% of real-time speed).
CPU render time: 0.16 seconds (average: 0.37 ms/frame)
GPU render time: 6.26 seconds (average: 14.63 ms/frame)
Encoding time: 8.25 seconds (average: 19.28 ms/frame)
--------------------------------------------------------------------------------
{
  "client_commit": "6e0550f1a933983430905d3d9c514c962a5c3ef6",
  "client_tree_clean": true,
  "service_commit": "b21b932255ce41049cf503cf0b06f58804323dae",
  "service_tree_clean": true,
  "run": "l1-photo",
  "film": {
    "fps": 30,
    "resolution": "1920x1080",
    "note": "Movie Maker recording; record-keeping only, never a performance measure"
  },
  "client_exit": 0,
  "attempts_before": 0,
  "problems": [],
  "avi_frames": [
    428,
    428
  ],
  "avi_sha256": "a6ca8cccf70be2a087df32e9806e249cf40a3deafb0df210a0b074ac0ebd8253",
  "avi_bytes": 75817690,
  "checkpoints": {
    "wide": "checkpoints\\wide.png",
    "office": "checkpoints\\office.png",
    "dispatch": "checkpoints\\dispatch.png",
    "equipment-bay": "checkpoints\\equipment-bay.png",
    "drying-storage": "checkpoints\\drying-storage.png",
    "vehicle-area": "checkpoints\\vehicle-area.png",
    "equipment-close": "checkpoints\\equipment-close.png",
    "storage-close": "checkpoints\\storage-close.png"
  },
  "controls": {
    "display shows a business name the service never held": true,
    "display shows a stat value the service never held": true,
    "display shows a field the service does not hold": true,
    "checkpoint without a display snapshot": true,
    "missing checkpoint frame": true,
    "blank checkpoint frame": true,
    "checkpoint frame at the wrong resolution": true,
    "film truncated to its header": true,
    "film that is not an AVI": true,
    "film whose frame chunks hold no images": true,
    "film whose frame chunks hold bare JPEG markers": true,
    "film whose frames hold JPEG markers around padding": true,
    "film whose frames are hollow JPEG segments": true,
    "film whose frames are JPEGs at half the run resolution": true,
    "film whose frames decode but show no picture": true
  },
  "verdict": "PASS"
}
{
  "blender": "4.5.10 LTS",
  "pieces": [
    {
      "name": "air_mover",
      "file": "air_mover.glb",
      "triangles": 544,
      "dimensions_m": [
        0.406,
        0.405,
        0.495
      ],
      "dimensions_axes": "Blender x, y, z (z up)",
      "sha256": "c83ea79049e4fb8f8ee717ee8f48835eb80cf8868e0b792e9ced2d48b1f39f5d",
      "source": "tools/build_equipment.py (modelled from simple solids at real class size)",
      "licence": "project-owned, no third-party content"
    },
    {
      "name": "dehumidifier",
      "file": "dehumidifier.glb",
      "triangles": 592,
      "dimensions_m": [
        0.61,
        0.571,
        1.029
      ],
      "dimensions_axes": "Blender x, y, z (z up)",
      "sha256": "b1be72ecb7942dd1c521d4f1fdeab8feb31de588244ddb2a6c0bc2494bd495d2",
      "source": "tools/build_equipment.py (modelled from simple solids at real class size)",
      "licence": "project-owned, no third-party content"
    },
    {
      "name": "moisture_meter",
      "file": "moisture_meter.glb",
      "triangles": 136,
      "dimensions_m": [
        0.049,
        0.18,
        0.028
      ],
      "dimensions_axes": "Blender x, y, z (z up)",
      "sha256": "86fefe8e2e9f7556c60f6279c2039bac87968b9c31b974f2ad7c25ac456c49ec",
      "source": "tools/build_equipment.py (modelled from simple solids at real class size)",
      "licence": "project-owned, no third-party content"
    },
    {
      "name": "van",
      "file": "van.glb",
      "triangles": 600,
      "dimensions_m": [
        1.95,
        5.915,
        2.28
      ],
      "dimensions_axes": "Blender x, y, z (z up)",
      "sha256": "a68d9d25a400a195adab24986389800046c9d0838916027d23d65ab5c9b8c5e7",
      "source": "tools/build_equipment.py (modelled from simple solids at real class size)",
      "licence": "project-owned, no third-party content"
    }
  ]
}
{
  "purpose": "Real class dimensions for each equipment prop (R2, docs/REALISM-GROWTH-PLAN.md). tools/check_kit.py reads each .glb's size from its vertex positions and requires every axis within tolerance of size_m. tools/build_equipment.py does not read this file, so the builder cannot set its own target.",
  "axes": "size_m is [x, y, z] in the GLB (glTF, y up): x = width, y = height, z = depth. In Godot the prop's front faces +z (toward the owner camera).",
  "tolerance": 0.1,
  "read_on": "2026-10-12",
  "pieces": {
    "air_mover.glb": {
      "class": "centrifugal (snail-shell) carpet air mover, 1/2 hp, with handle",
      "reference": "B-Air VP-50H",
      "published": "16 in x 16 in x 19.5 in (L x W x H)",
      "source": "https://hdsupplysolutions.com/p/b-air-vp-50h-1-2-hp-air-mover-w-handle-and-caster-wheels-gray-p245890",
      "size_m": [0.406, 0.495, 0.406]
    },
    "dehumidifier.glb": {
      "class": "low-grain refrigerant (LGR) commercial dehumidifier on wheels",
      "reference": "Dri-Eaz LGR 3500i (F411)",
      "published": "24 in W x 40.5 in H x 23 in D",
      "source": "https://argo.webstaurantstore.com/documents/specsheets/110133_lgr_3500i_spec_sheet.pdf",
      "size_m": [0.610, 1.029, 0.584]
    },
    "moisture_meter.glb": {
      "class": "hand-held pin moisture meter, lying flat",
      "reference": "Protimeter Mini (BLD2000)",
      "published": "180 mm x 28 mm x 49 mm; modelled lying flat: 49 mm wide, 28 mm thick, 180 mm long",
      "source": "https://tester.co.uk/protimeter-mini-moisture-meter (retailer listing; not the larger Protimeter Digital Mini)",
      "size_m": [0.049, 0.028, 0.180]
    },
    "van.glb": {
      "class": "long-wheelbase high-roof panel van (R5, vehicle area)",
      "reference": "Toyota HiAce SLWB van",
      "published": "1950 mm wide x 2280 mm high x 5915 mm long; wheelbase 3860 mm; track 1670 mm; front overhang 950 mm, rear overhang 1105 mm",
      "source": "https://www.toyota.com.au/-/media/toyota/main-site/vehicle-hubs/hiace/files/20250828_hiace_spec-sheet.pdf (Toyota Australia spec table, Aug 2025, read 2026-10-12; carexpert.com.au gives the same figures)",
      "size_m": [1.950, 2.280, 5.915]
    }
  }
}
54:3. Checks: can the scene audit, the material audit or check_kit pass while a surface carries the wrong role's material, a material outside the audited set, or a material that only took over an audited path? Can check_kit pass with a role name that home_base.gd does not map? Each new control must fail when its check is removed.
59:Describe each finding as a plain test case: the input state, the expected result and the actual result, with file and line. Report numbered findings, each tagged BLOCKING or NOTE. Finish with exactly two lines: `VERDICT: CLEARED FOR USE` or `VERDICT: BLOCKED`, then `REVIEWED-HEAD: <full sha of git rev-parse HEAD>`.
155:2. **Consult for validation** - Cross-check findings with Codex
156:3. **Critically evaluate** - Never blindly adopt external findings
272:/team "review recent auth changes and report findings"
480:- Cross-vendor review round 1 (receipts/R4/round1-codex.md, REVIEWED-HEAD 3804978): VERDICT BLOCKED, three findings: the storage close-up camera stood outside the room; the minimise restore also ran in ordinary and headless runs; the C8 recipe held a carriage return (JSON "\\r" in %TEMP%\\rw-r4-verify). Fixes in 5770ce7 (camera at (7.7, 1.6, 5.5) inside drying storage; restore only in non-headless Movie Maker runs; contract v10 w_2a248b5175ae with a forward slash). Minimise controls rerun on the guarded code: fail without the restore (exit 1), pass with it (exit 0). Receipts e7ff290; donectl verify PASS on 480ea28 (C1 to C8).
481:- R4 CLEARED. Cross-vendor review round 2 (receipts/R4/round2-codex.md, REVIEWED-HEAD 480ea28): VERDICT CLEARED FOR USE, no blocking finding; all three round 1 findings confirmed resolved; the reviewer decoded all 428 film frames. Notes kept as follow-ups: 425 VK_ERROR_OUT_OF_HOST_MEMORY presentation errors in the off-screen film run (frames and film still decode); the window is moved off-screen after it is created, so a brief appearance at start is not ruled out; no local deadline inside the executor (run_level's 180 s limit bounds it); image checks do not prove a frame shows its named view; realism gaps (repeated floor rings, flat paint, empty office and dispatch, no vehicle, grey surroundings). R4 is ready for the founder to accept.
483:- R5 review round 1 (receipts/R5/round1-codex.md, REVIEWED-HEAD 005340f): VERDICT BLOCKED, two findings: (1) check_r5.py read source text, so a world that never drew the van or the apron passed C9; (2) the van front stood 0.36 m past the vehicle area (x 8..14). Fixes: the scene audit now checks the built scene (_check_yard: a van is drawn with its drawn outline inside the vehicle area floor; at least 40 apron slabs outside the areas), with three controls (van not drawn, apron not drawn, van front past the area) caught, and all three reported missed with the check off (exit 1); check_r5.py keeps only the data checks (4 controls); the vehicle area is now x 8..16 (two more slabs; the 0.15 m wall at x 8 left only 1 cm for a 5.915 m van), the van stands at x 11.6 (drawn x 8.64..14.56), the apron range grew to x -1..19 (46 slabs). Scene: 104 meshes, 5,428 triangles. Contract v12 (C4 covers the yard, C9 is the data check).
484:- R5 review round 2 (receipts/R5/round2-codex.md, REVIEWED-HEAD 2e6ec1b): VERDICT BLOCKED, one finding: a hidden van or apron mesh still counted as drawn; note 5: the vehicle floor came from declarations and stacked apron slabs counted once each. Fix (scene_audit.gd only): a mesh counts only when it and every parent is visible; the apron counts distinct cells; every vehicle-area floor cell must be drawn. Five new controls caught; with the checks off, four are reported missed (exit 1).
485:- R5 review round 3 (receipts/R5/round3-codex.md, REVIEWED-HEAD f4f8378): VERDICT BLOCKED, one finding: a mesh with render layers 0 still counted as drawn. Fix (scene_audit.gd only): a mesh counts only when its layers overlap the cameras' cull mask (Godot default 0xFFFFF, checked by a control). Two new controls caught; with the check off, both reported missed (exit 1).
486:- R5 review round 4 (receipts/R5/round4-codex.md, REVIEWED-HEAD 9b2265c): VERDICT CLEARED FOR USE. R5 is cleared; acceptance and any push are the founder's. Next: R6, a second and third material per prop (paint, trim, glass).
499:- Cross-vendor review round 1 (receipts/R2/round1-codex.md, REVIEWED-HEAD f761fc4): VERDICT BLOCKED, two BLOCKING findings in check_kit.py. (1) A sparse accessor could override every position with half its value; the checker read only the base buffer, so a half-size file passed. Fix: equipment files may use no glTF extension, no sparse accessor, no morph target and float positions only; controls (sparse halving, declared extension) caught; with the sparse refusal removed the control is reported missed (exit 1). (2) Closed parts were joined through shared points, so an inward shell touching the body at one vertex hid inside the body's positive volume. Fix: parts join through shared edges only; control (inward tetrahedron touching at one vertex) caught; with point joining restored it is reported missed (exit 1). Also from the review: the scene audit now measures each placed equipment mesh as Godot loaded it against the real size, a second reader beside check_kit; control (half size with half-size UVs, so metre UVs still hold) caught, missed with the check off (exit 1). check_kit: 13 controls; scene audit: 17. ASSET_LOG inventory total corrected (note 8). Notes kept as follow-ups: equipment is partly hidden by walls in the wide and office views and the moisture meter by the foreground wall in the equipment-bay view (6); flat paint, empty rooms and grey surroundings still read as a diagram (6); the benchmark ceiling and missing build digest (9).
500:- Cross-vendor review round 2 (receipts/R2/round2-codex.md, REVIEWED-HEAD 0ac2a92): VERDICT BLOCKED, one BLOCKING finding: check_kit measured every mesh in the file, so an unused full-size mesh hid a half-size mesh that the scene draws. Fix: an equipment file must have exactly one scene, no animation or skin, and every mesh drawn by a node of that scene; only drawn meshes are measured. Control (the reviewer's case) caught; with the refusal off it is reported missed (exit 1). check_kit: 14 controls. Note 8 fixed: the empty-post control now gives the post mesh path back, and an untouched world is audited after all controls (with the restore removed, that check fails with exit 1; with it, the equipment controls no longer report empty posts). Note 3: REALISM-GROWTH-PLAN.md now says the dehumidifier was not inside-out. Round 1 findings confirmed resolved.
501:- Cross-vendor review round 3 (receipts/R2/round3-codex.md, REVIEWED-HEAD 7491854): VERDICT BLOCKED, one BLOCKING finding: a second buffer embedded as a data URI held half-size data that is drawn, while check_kit read the full-size bytes in the BIN chunk. Fix: the equipment data layout is now an allow-list (one buffer stored in the BIN chunk with no uri, every buffer view inside it, every accessor inside its view); anything else is refused. Controls (data-URI buffer, accessor outside its view) caught; check_kit 16 controls. The scene audit's real-size check (Godot's own reader) stays as the second line.
502:- Cross-vendor review round 4 (receipts/R2/round4-codex.md, REVIEWED-HEAD 0d0b9c9): VERDICT CLEARED FOR USE, no blocking finding. All round 1 to 3 cases caught, each control reported missed when its fix is removed; the reviewer found no further glTF route by which check_kit reads different geometry from what Godot draws (a bounded result). Notes kept as follow-ups: NaN normals or UVs are not explicitly refused by check_kit or the scene audit (invalid glTF; robustness work); the wide view hides most equipment behind walls, the office view crops the storage label, and the moisture meter cannot be identified behind the equipment-bay foreground wall (camera views, plan step R4); flat paint, solid inlets, empty rooms and grey surroundings still read as unreal; the benchmark ceiling and missing build digest stay open. The plan introduction was corrected on the dehumidifier after the review (docs only). R2 is ready for the founder to accept.
514:- Cross-vendor review round 1 (receipts/R1/round1-codex.md, REVIEWED-HEAD 2fb38cf): VERDICT BLOCKED, one BLOCKING finding: the look audit checked only the ambient source, so the sky source with a zero sky share and a flat ambient colour passed. Fix: the sky must give at least 0.75 of the ambient light; new control (sky source, share 0, flat colour) caught; with the check removed the control is reported not caught (exit 1). Notes acted on: the audit's coverage claim is narrowed (5), and RUN STEP lines now cover the test-service check, setup, first refresh, each send and each refresh (9). Notes kept as follow-ups: the frame still reads as a diagram (2), drying storage and dispatch are cropped in the close views (3, 4), the benchmark receipts carry no build digest (7), the plan named a Poly Haven HDRI and R1 used the built-in sky (10).
515:- Cross-vendor review round 2 (receipts/R1/round2-codex.md, REVIEWED-HEAD 6ce1729): VERDICT CLEARED FOR USE, no blocking finding. Round 1 finding resolved (13 look controls caught); film 282 frames decoded on 3dc6aee; benchmark above PRF-22. Notes carried as follow-ups: the frame still reads as a diagram (grey surroundings, empty rooms, primitive equipment, repeated floor); drying storage and dispatch are cropped in the close views; the benchmark receipts carry no exported-build digest; the plan named a Poly Haven HDRI and R1 used the built-in sky (the HDRI needs the founder's word); internal waits inside called methods are not traced. R1 is ready for the founder to accept.
522:Founder decisions this part: all six Poly Haven texture files OK (recorded per file in textures-manifest.json, commit 98ad4dd) and "go ahead with L1". All local; nothing pushed, merged, published or paid for. The shell was locked out once by a cwd drift into client/; the founder made a temporary junction client\docs -> docs, the shell was moved back to the root and the junction was removed (Python os.rmdir; docs/ intact, 39 files).
526:- Client: client/levels/l1_home_base/home_base.gd (main scene; the Phase 4 placeholder client/main was removed) builds the home base from the kit: 18 floor slabs, 21 walls (6 with doors), 9 posts, 7 equipment props with a new untextured material client/assets/materials/equipment_paint.tres; five areas (office, dispatch, equipment bay, drying storage; vehicle area is an open slab) labelled from the service's homeBase.areas; owner camera tilts and zooms from a wide start to the wide shot over 3 s; client/ui/hud.gd shows the six-item nav, the four-stat header and a service panel, every value from the service state ("-" when the service holds none); `displayed_state()` returns what is on screen. 8 gdUnit tests pass (three new: create_business wire shape; HUD shows only service values; HUD snapshot reads the labels, not a cache).
532:- Cross-vendor review round 1 (receipts/L1/round1-codex.md, REVIEWED-HEAD 7814ce6): `VERDICT: BLOCKED`, six BLOCKING findings: (1) AU region membership used `in` on a plain object, so `toString`/`constructor`/`__proto__` pass as regions, the service commits revision 1 and then throws with no attempt logged (scenario.ts:142, world-service.ts:171); (2) scene audit ignores `material_override` (scene_audit.gd:69); (3) a procedural ArrayMesh given an audited resource path passes as kit (scene_audit.gd:59); (4) HUD `displayed()` returns the cached `_shown`, not the label text (hud.gd:73/89); (5) schema parity tests check AU/AUD membership, not the complete reachable sets (schema.test.ts:66); (6) level-run.json names client 98ad4dd (dirty tree at filming), not the reviewed code (BRIEF.md:59). Notes (not blocking): address check is format only; film checker does not decode frame payloads; instance scale escapes the UV check; world-service.test.ts:339 compares two JSON copies; material audit checks three texture slots while ASSET_LOG says every slot; ASSET_LOG still said texture approval pending. Round 2 follows the fixes.
533:- Round 1 fixes (client commit after dfafee6; service 36e1e6d7): (1) addressReason uses Object.hasOwn; regression cases for toString/constructor/__proto__/hasOwnProperty/valueOf in scenario.test.ts and world-service.test.ts (refused region-unknown, logged 400, nothing committed; they fail with the old check). (2) scene_audit.gd fails any instance with material_override or material_overlay; control: material_override on a floor. (3) scene_audit.gd loads every audited .glb from disk, hashes each surface's arrays and requires every placed surface to match one of its file's hashes; control: a BoxMesh ArrayMesh given the path floor_2x2.glb::forged and the floor material. (4) hud.gd displayed() reads the nav buttons, stat labels and the service-panel value labels back from the controls (the service panel is now a two-column grid of labels); gdUnit test test_hud_displayed_reads_the_labels_not_a_cache edits a label behind the HUD's back and expects the snapshot to follow it; 8/8 tests pass. (5) schema.test.ts compares the complete Country and Currency sets produced by the AU and NZ paths with the enums. (6) run_level.py records client_tree_clean and service_tree_clean (porcelain status, receipts and .claude/done excluded) beside the commit hashes, and receipts/L1 is re-filmed on committed code so level-run.json names the reviewed client commit with a clean tree. Notes fixed too: film frame chunks must carry JPEG images (control: sixty empty chunks); instance scale is a scene-audit finding (control: floor scaled by two); the untextured material check covers every texture slot; world-service.test.ts:339 compares with the original attempts; ASSET_LOG records the founder's texture OK. Scene audit: 55 meshes, 1,032 triangles, 10 controls caught; material audit 12 controls caught. Not re-done: receipts/L1/l1-bench.json (record-only) was recorded on the pre-round-1 player build; the Phase 4 gate re-exports the player and records its own benchmark.
534:- Cross-vendor review round 2 (receipts/L1/round2-codex.md, REVIEWED-HEAD eb1b569): `VERDICT: BLOCKED`, two BLOCKING findings: (1) the scene audit accepts a material by its resource path, so a ShaderMaterial that takes over the canonical floor path passes (scene_audit.gd:82); it must compare the attached material with the one on disk. (2) schema parity has no whole-set reachability test for CommandType, Choice and ServiceMode (schema.test.ts:21). Notes: film check accepts JPEG markers with no image between them; accepted events are mutable in process through service.events (scenario.ts:103); the scale check skips the World root (scene_audit.gd:149); HANDOFF counts in the first bullets were stale (now corrected). All six round 1 findings were confirmed resolved: 55 meshes, 1,032 triangles, 10 scene controls and 12 material controls caught; 4 actions, 30 assertions, 10 run controls; 281 frames decode; the film hash matches. Round 3 follows the fixes.
536:- Cross-vendor review round 3 (receipts/L1/round3-codex.md, REVIEWED-HEAD 95fbc62): `VERDICT: BLOCKED`, one BLOCKING finding: a CSGBox3D or a MultiMeshInstance3D added to the world is never collected (home_base.gd _meshes gathers MeshInstance3D only), so it escapes every check and the triangle count. Notes: the film checker accepted JPEG markers with padding between them (12); attempt entries were frozen one level deep (13); HANDOFF first bullets still said ten run controls and seven scene controls, and "every mesh" was too broad (14); the geometry hash ignored the primitive type and nested resources compare by path (6); the address and time-zone rules cover AU states and NZ regions, not Broken Hill or the Chatham Islands (3, 4; the L1 fixture is Brisbane, no change). All round 2 findings confirmed resolved; 117/117 service tests; all 281 frames decoded independently.
538:- Cross-vendor review round 4 (receipts/L1/round4-codex.md, REVIEWED-HEAD 7b4843f; started by the Phase 4 harness session at the founder's request, committed here): `VERDICT: BLOCKED`, one BLOCKING finding: the film check walked JPEG segments without decoding, so 60 hollow payloads (empty tables, size-only frame header, padding for a scan) passed while a decoder rejects them. Notes: the scene controls after the path-takeover control also reported a floor-material mismatch (6); address validation is format only (3); material equality compares texture paths, not pixels (5); RUL-1 is checked at checkpoints (8). Round 3 finding confirmed resolved; 15 scene controls and 13 run controls pass.
540:- L1 CLEARED. Cross-vendor review round 5 (receipts/L1/round5-codex.md, REVIEWED-HEAD 71afd2a): `VERDICT: CLEARED FOR USE`, no blocking finding. Evidence bound to that head: filmed run on bfc5bc2 (ACCEPTED, 281 frames all decoded, 15 run controls; only receipt files changed after filming), Phase 4 gate 14/14, donectl verify PASS with C1 to C5 PROVEN, service b21b9322 (118 tests). Notes carried as follow-ups, none blocking: address validation is format only (postcode 0000 accepted; the accented NZ region Manawat��-Whanganui is refused); display snapshots are checked at checkpoints, not every frame; the scene audit hash ignores blend shapes (no bypass shown); png_check does not verify PNG checksums (the receipt PNGs decode); one service test title names time-zone, stat and area tampering but exercises currency and homeBase only. Under the manifest DONE rule L1 now has every item; the founder accepting this receipt closes it. Pushing needs ship.py with a review of the exact commit pushed; HEAD carries receipt and HANDOFF commits after 71afd2a, so pushing HEAD needs a fresh review, or 71afd2a is pushed itself.
553:Found at start: six Poly Haven jpg files already in client/assets/textures (written 11 Oct 19:11-19:12, no log entry, no founder OK recorded, not committed), and receipts/roundP12-codex.md uncommitted: review P12 returned `VERDICT: CLEARED FOR USE`, REVIEWED-HEAD 1b193f6 (Phase 5 start commit; Phase 4 harness re-checked, no blocker, notes unchanged). Also .claude/settings.json.bak-20261011, an untracked backup of the hook settings whose only difference is `${CLAUDE_PROJECT_DIR}/` in front of the two hook script paths; the tracked settings.json is unchanged. Left in place.
558:- Two ORMMaterial3D materials (concrete_floor, beige_wall), audited in headless Godot by client/harness/material_audit.gd (slots, 1024 px, GL normal, uv1_scale = 1 / physical size). Control (`-- --control`): a broken material raises 6 findings.
561:- Cross-vendor review A1 (receipts/roundA1-codex.md, REVIEWED-HEAD e4658ff): `VERDICT: BLOCKED`, four BLOCKING findings, all checker gaps, none about the assets: (1) equipment .glb files never opened or inventoried; (2) triangle counts read from the manifest, not the files; (3) material slots matched by file name, so a renamed map passes; (4) roughness channel remap, normal Y inversion and tiling never checked. Notes: fixed material list, control not per-check, file totals are not scene budgets, sha256/authors/physical size unchecked, live provenance UNPROVEN in the reviewer's offline sandbox.
562:- Review A2 (receipts/roundA2-codex.md, REVIEWED-HEAD ddd7823): `VERDICT: CLEARED FOR USE`. All four A1 findings resolved with file and line. The reviewer independently decoded all eight GLBs (212 triangles, hashes match, UVs match the metre projection) and confirmed the ARM/ORM channel order and +Y normals against Godot's documentation. Six NOTES, none blocking: (1) live publisher provenance stays UNPROVEN inside the reviewer's offline sandbox, and `--control` there exits 1 because the publisher-mismatch control needs fetched data (on this PC with network it passes); (2) authors and physical size are checked for presence, not correctness; (3) a UV-scale regression inside a GLB would pass check_kit (only presence of TEXCOORD_0 is checked); (4) a GLB with its BIN chunk removed would pass check_kit; (5) normal_scale 0 would pass the material audit; (6) scene budgets stay deferred to L1. Carry (3), (4), (5) into the L1 checks when a scene first uses the kit.
564:- Round A2 fixes (this session): tools/check_kit.py hashes, parses and counts both kit and equipment from the GLB accessors and compares to the manifests, inventory both ways, `--control` plants five defects; tools/check_textures.py checks sha256, authors, physical size and that the file name matches the entry's asset and map, `--control` plants six defects; client/harness/material_audit.gd binds each slot to the canonical path and manifest asset+map, checks texture_repeat, reads each texture's .import (identity channel remap, normal_map_invert_y false, roughness/src_normal empty, size_limit 0, mipmaps on, compress/mode 2 VRAM) and reconciles the materials folder against the audited set, `--control` plants ten defects each asserted by its own finding. The six .import files were switched to mipmaps on and VRAM compression (what Godot's detect_3d would do on first 3D use) and re-imported. ASSET_LOG now calls the sums inventory totals.
565:- Line endings: a Python patch step wrote CRLF into files that are LF in this repo; they were converted back. receipts/roundP12-codex.md (captured Codex output, mixed CRLF/LF like roundP11) was caught by that sweep and is now uniformly CRLF; its text, including the verdict and REVIEWED-HEAD lines, is unchanged. kit-manifest.json stays CRLF as Blender writes it (same as HEAD and equipment-manifest.json).
575:PHASE 4 REVIEW CLEARED. Round P11 returned `VERDICT: CLEARED FOR USE` with no blocking findings (receipts/roundP11-codex.md, reviewed head 6f5ff9ea9a6d4beedf488ca94b4c5b988a3e7af2; the gate PASS at 14/14 was run on the same code, commit 231fcfa, receipts committed as 6f5ff9e). The founder answered the Session 3 question by telling the agent to keep going ("continue"), which this session treated as approval of more Phase 4 fix rounds. All local; nothing pushed, merged, published or paid for.
584:- P4 findings 1 and 2: RESOLVED (P5). P5 finding 3, invented response fields: RESOLVED (P6). P6 finding 2, nested bool vs number: RESOLVED (P7c).
585:- P7c finding 2, a number JSON cannot carry (1e400): RESOLVED (P9). P9 finding 2, 1e-400 reads as 0 and 0.10000000000000001 as 0.1: RESOLVED in the service (P10 confirmed, service 8deff5f5).
586:- P10 finding 2, a run file declaring 100.000000000000001 (Python and Godot read it as 100.0): fixed in the checker (tools/check_completion.py, commit 81f0dd6); RESOLVED (P11, forgery control F20).
593:Lesson: never leave the shell in a subfolder. The tool hook paths in .claude/settings.json are relative to the repo root, so a shell left in tools\ blocked every tool call until the founder made a temporary folder link (tools\docs to docs\) and removed it again; verified removed, docs\ intact (38 files).
606:- Review P4: P3 findings 8 and 9 RESOLVED. Finding 10 only partly resolved. Two BLOCKING findings:
610:- This is review round 4 on Phase 4 (P1, P3, P4 returned verdicts; P2 had none). BRIEF stop condition 6 (blocking finding not cleared in three rounds) still applies.
612:Founder decision needed: approve a 5th round to fix the two blocking findings (recommended, both are small and the fix is specified above), or change the approach.
644:      "text": "Headless Godot 4.7.2 material audit: every material under res://assets/materials audited (textured kit materials bound to canonical textures, 1024 px, uv1_scale = 1 / physical size, normal_scale 1, tiling on; untextured equipment paint has empty slots); single-defect controls each raise their own finding R6: the untextured list holds equipment paint, van paint, trim and glass; each passes the untextured checks.",
650:      "text": "Headless Godot 4.7.2 scene audit of the home base: every MeshInstance3D comes from an audited kit or equipment .glb (no primitive placeholder meshes), every surface carries the audited material for its kind, kit and equipment surfaces carry metre UVs (every triangle edge as long in UV as in metres), on-screen triangle total under 150000, five area labels present; single-defect controls each raise their own finding R5 (review R5 round 1): on the built scene a van is drawn with its drawn outline inside the vehicle area floor, and at least 40 apron floor slabs are drawn outside the five areas; controls (van not drawn, apron not drawn, van front past the vehicle area) are each caught. R6: an equipment surface's material comes from its role, read from the audited file's surface of the same geometry hash (not from the instance), so a trim surface painted with body paint, or glass painted as trim, fails; controls for both are caught.",
662:      "text": "Headless Godot 4.7.2 look audit of the home base environment and sun (R1): sky background with a PhysicalSkyMaterial, ambient and reflected light from the sky, filmic tone map, SSAO, SDFGI, glow and fog on with fog density at most 0.01, sun shadows on with angular distance above 0 (soft shadows); one control per setting turns it off or changes it and each raises its own finding",
764:    commit hash so evidence names the code it was made from (review L1 round 1, finding 6)."""
1510:## `--control` plants single defects in memory and fails unless each one produces its own named finding.
1639:		_fail("control not caught: %s (no finding containing '%s')" % [label, needle])
1694:			_fail("control baseline: a correct in-memory material produced findings")
1759:##     path is still a placeholder (review L1 round 1, finding 3);
1760:##   - nothing else renders in its place: no material_override or material_overlay on the instance (round 1, finding 2);
1763:##     the triangle count would miss it (review L1 round 3, finding 1);
1769:##     merely took over the audited path (take_over_path) is refused (review L1 round 2, finding 1);
1777:## `--control` plants single defects and fails unless each raises its own named finding.
2086:		_fail("control not caught: %s (no finding containing '%s')" % [label, needle])
2096:## The index of the surface whose name in the .glb is `role` (R6). A missing role is itself a finding.
2110:		_fail("control baseline: the untouched world produced findings")
2119:	# Renderers that are not MeshInstance3D escaped the mesh walk entirely (round 3, finding 1).
2162:	# A procedural mesh with the floor material and an unused resource path under the audited file (round 1, finding 3).
2181:	# A ShaderMaterial that takes over the audited floor path (round 2, finding 1). take_over_path replaces the
2200:	_control("office anchor removed", w, "area office missing")
2287:	# R5 round 1, finding 1: the van and the apron must be drawn, and the van must stay inside the vehicle area.
2306:	# R5 round 2, finding 1: a hidden mesh, or a mesh under a hidden parent, is not drawn.
2322:	# R5 round 3, finding 1: a mesh on no render layer the cameras show is not drawn.
2353:	_control("vehicle area floor removed", w, "vehicle area floor cell")
2417: ## `--control` plants single defects in memory and fails unless each one produces its own named finding.
2436: ##     the triangle count would miss it (review L1 round 3, finding 1);
2441:-##     audited path (take_over_path) is refused (review L1 round 2, finding 1);
2445:+##     merely took over the audited path (take_over_path) is refused (review L1 round 2, finding 1);
2520:+## The index of the surface whose name in the .glb is `role` (R6). A missing role is itself a finding.
2547: 	# R5 round 1, finding 1: the van and the apron must be drawn, and the van must stay inside the vehicle area.
2604:     finding 1: a second buffer embedded as a data URI).
2622: WELD = 1e-5  # metres: positions closer than this are the same point when finding closed parts
2767:      "text": "Headless Godot 4.7.2 material audit: every material under res://assets/materials audited (textured kit materials bound to canonical textures, 1024 px, uv1_scale = 1 / physical size, normal_scale 1, tiling on; untextured equipment paint has empty slots); single-defect controls each raise their own finding R6: the untextured list holds equipment paint, van paint, trim and glass; each passes the untextured checks.",
2773:      "text": "Headless Godot 4.7.2 scene audit of the home base: every MeshInstance3D comes from an audited kit or equipment .glb (no primitive placeholder meshes), every surface carries the audited material for its kind, kit and equipment surfaces carry metre UVs (every triangle edge as long in UV as in metres), on-screen triangle total under 150000, five area labels present; single-defect controls each raise their own finding R5 (review R5 round 1): on the built scene a van is drawn with its drawn outline inside the vehicle area floor, and at least 40 apron floor slabs are drawn outside the five areas; controls (van not drawn, apron not drawn, van front past the vehicle area) are each caught. R6: an equipment surface's material comes from its role, read from the audited file's surface of the same geometry hash (not from the instance), so a trim surface painted with body paint, or glass painted as trim, fails; controls for both are caught.",
2785:      "text": "Headless Godot 4.7.2 look audit of the home base environment and sun (R1): sky background with a PhysicalSkyMaterial, ambient and reflected light from the sky, filmic tone map, SSAO, SDFGI, glow and fog on with fog density at most 0.01, sun shadows on with angular distance above 0 (soft shadows); one control per setting turns it off or changes it and each raises its own finding",
2819:   7 ##     path is still a placeholder (review L1 round 1, finding 3);
2820:   8 ##   - nothing else renders in its place: no material_override or material_overlay on the instance (round 1, finding 2);
2823:  11 ##     the triangle count would miss it (review L1 round 3, finding 1);
2829:  17 ##     merely took over the audited path (take_over_path) is refused (review L1 round 2, finding 1);
2837:  25 ## `--control` plants single defects and fails unless each raises its own named finding.
3027: 334 		_fail("control not caught: %s (no finding containing '%s')" % [label, needle])
3046:  13 ## `--control` plants single defects in memory and fails unless each one produces its own named finding.
3175: 142 		_fail("control not caught: %s (no finding containing '%s')" % [label, needle])
3230: 197 			_fail("control baseline: a correct in-memory material produced findings")
3532:FAIL: <control: office anchor removed>: area office missing
3533:control office anchor removed: caught
3601:FAIL: <control: vehicle area floor removed>: vehicle area floor cell [9, 1] is not drawn
3602:FAIL: <control: vehicle area floor removed>: vehicle area floor cell [11, 1] is not drawn
3603:FAIL: <control: vehicle area floor removed>: vehicle area floor cell [13, 1] is not drawn
3604:FAIL: <control: vehicle area floor removed>: vehicle area floor cell [15, 1] is not drawn
3605:FAIL: <control: vehicle area floor removed>: vehicle area floor cell [9, 3] is not drawn
3606:FAIL: <control: vehicle area floor removed>: vehicle area floor cell [11, 3] is not drawn
3607:FAIL: <control: vehicle area floor removed>: vehicle area floor cell [13, 3] is not drawn
3608:FAIL: <control: vehicle area floor removed>: vehicle area floor cell [15, 3] is not drawn
3609:control vehicle area floor removed: caught
3701:  77     commit hash so evidence names the code it was made from (review L1 round 1, finding 6)."""
3944: 532     for label, edit, finding in cases:
3951: 539         results.append((label, any(finding in x and f in x for x in pr)))
3979: 567             print(f"control {label}: {'caught' if caught else 'MISSED'}")
3996:for label, old, new in [('unknown-role check removed', 'if role not in ROLES:', 'if False:'), ('multi-role check removed', 'if len(seen) < 2:', 'if False:')]:
4030:for label, changed in [('unknown-role check removed', source.replace(unknown_line,'                pass')), ('multi-role check removed', source.replace('if len(seen) < 2:', 'if False:'))]:
4043:unknown-role check removed exit 1
4044:control material named for no role: MISSED
4048:multi-role check removed exit 1
4050:control every primitive on one role: MISSED
4089:The remaining audit gap is `next_pass`: an audited material can reference an embedded material outside the audited set, and neither audit rejects it. I’m checking the final references and separating executed tests from source-level conclusions.
4346: 535 	# R5 round 1, finding 1: the van and the apron must be drawn, and the van must stay inside the vehicle area.
4353:1. **BLOCKING — An extra material pass escapes auditing (requirements 3–4).**  
4354:   **Input:** Give `trim.tres` an embedded `ShaderMaterial` through `next_pass`, retaining its valid untextured ORMMaterial3D properties.  
4356:   **Actual, by source inspection:** [material_audit.gd:116](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/material_audit.gd:116>) checks the parent’s type, textures, roughness and triplanar flag, but never checks `next_pass`. Its inventory only discovers `.tres` files. [scene_audit.gd:108](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/scene_audit.gd:108>) accepts that parent when it equals the disk material, allowing the embedded pass to render. Reject extra passes or audit their complete chain, with a negative control. This mutation was not executed.
4358:2. **NOTE — Accepted role names can drift from the client mapping (requirement 3).**  
4363:3. **NOTE — Geometry requirements pass, with harmless wheel-cap retessellation (requirement 1).**  
4377:4. **NOTE — Current painting passes; unknown roles retain their embedded material (requirement 2).**  
4382:5. **NOTE — Written material rules pass; appearance values remain largely unconstrained (requirement 4).**  
4385:   **Actual:** All four pass. Roughness is paint `0.55`, white paint `0.4`, trim `0.85`, glass `0.05`. [material_audit.gd:116](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/material_audit.gd:116>) does not enforce intended colours, metallic values or transparency. Those are appearance limitations; the additional-pass omission in finding 1 affects the audited-material guarantee.
4387:6. **NOTE — Controls pass, with a mutation-test limitation (requirement 3).**  
4390:   **Actual:** All three exit `0` and report PASS. Both new scene controls produce “has the wrong material”; existing unaudited-material and path-takeover controls are caught. Removing each new Python role check **in memory** makes its corresponding control report MISSED and the checker return `1`. The scene controls at [scene_audit.gd:524](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/scene_audit.gd:524>) require that specific finding, so removing its check would fail them by inspection; this Godot mutation was not executed. Godot also emitted environment-related logging/certificate errors and dummy-renderer errors during controls, while reporting a clean aftermath and PASS.
4392:7. **NOTE — Scope and recorded evidence support the intended change (requirement 5).**  
4397:8. **NOTE — Material separation improves recognition, but realism gaps remain (requirement 6).**  
4402:VERDICT: BLOCKED
4403:REVIEWED-HEAD: 17ef69d48b0baf80680a5b675dcc175a16fedcf2
4406:1. **BLOCKING — An extra material pass escapes auditing (requirements 3–4).**  
4407:   **Input:** Give `trim.tres` an embedded `ShaderMaterial` through `next_pass`, retaining its valid untextured ORMMaterial3D properties.  
4409:   **Actual, by source inspection:** [material_audit.gd:116](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/material_audit.gd:116>) checks the parent’s type, textures, roughness and triplanar flag, but never checks `next_pass`. Its inventory only discovers `.tres` files. [scene_audit.gd:108](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/scene_audit.gd:108>) accepts that parent when it equals the disk material, allowing the embedded pass to render. Reject extra passes or audit their complete chain, with a negative control. This mutation was not executed.
4411:2. **NOTE — Accepted role names can drift from the client mapping (requirement 3).**  
4416:3. **NOTE — Geometry requirements pass, with harmless wheel-cap retessellation (requirement 1).**  
4430:4. **NOTE — Current painting passes; unknown roles retain their embedded material (requirement 2).**  
4435:5. **NOTE — Written material rules pass; appearance values remain largely unconstrained (requirement 4).**  
4438:   **Actual:** All four pass. Roughness is paint `0.55`, white paint `0.4`, trim `0.85`, glass `0.05`. [material_audit.gd:116](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/material_audit.gd:116>) does not enforce intended colours, metallic values or transparency. Those are appearance limitations; the additional-pass omission in finding 1 affects the audited-material guarantee.
4440:6. **NOTE — Controls pass, with a mutation-test limitation (requirement 3).**  
4443:   **Actual:** All three exit `0` and report PASS. Both new scene controls produce “has the wrong material”; existing unaudited-material and path-takeover controls are caught. Removing each new Python role check **in memory** makes its corresponding control report MISSED and the checker return `1`. The scene controls at [scene_audit.gd:524](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/scene_audit.gd:524>) require that specific finding, so removing its check would fail them by inspection; this Godot mutation was not executed. Godot also emitted environment-related logging/certificate errors and dummy-renderer errors during controls, while reporting a clean aftermath and PASS.
4445:7. **NOTE — Scope and recorded evidence support the intended change (requirement 5).**  
4450:8. **NOTE — Material separation improves recognition, but realism gaps remain (requirement 6).**  
4455:VERDICT: BLOCKED
4456:REVIEWED-HEAD: 17ef69d48b0baf80680a5b675dcc175a16fedcf2
4458:REVIEWED-HEAD: 17ef69d48b0baf80680a5b675dcc175a16fedcf2

2026-10-18T12:14:15.612880Z ERROR rmcp::transport::worker: worker quit with fatal: Transport channel closed, when AuthRequired(AuthRequiredError { www_authenticate_header: "Bearer resource_metadata=\"https://openai-mcp.higgsfield.ai/.well-known/oauth-protected-resource/mcp\", scope=\"openid email profile\"" })
2026-10-18T12:14:16.072989Z ERROR rmcp::transport::worker: worker quit with fatal: Transport channel closed, when AuthRequired(AuthRequiredError { www_authenticate_header: "Bearer resource_metadata=\"https://mcp.firecrawl.dev/.well-known/oauth-protected-resource/v2/mcp-oauth\", error=\"invalid_token\", error_description=\"Firecrawl credentials required: OAuth access token (Authorization: Bearer fco_...) or API key (x-firecrawl-api-key)\"" })
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$n=0; Get-Content -LiteralPath '"'client/harness/scene_audit.gd' | ForEach-Object { "'$n++; if ($n -le 345) { '"'{0,4} {1}' -f "'$n,$_ } }; $n=0; Get-Content -LiteralPath '"'client/levels/l1_home_base/home_base.gd' | ForEach-Object { "'$n++; '"'{0,4} {1}' -f "'$n,$_ }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 236ms:
   1 extends SceneTree
   2 ## Scene audit for the L1 home base (UNI-2953). Run:
   3 ##   <godot console exe> --headless --path client --script res://harness/scene_audit.gd [-- --control]
   4 ## Walks the geometry RWHomeBase.build_world() produces (no service, no scene tree needed) and checks every mesh:
   5 ##   - it comes from an audited kit or equipment .glb (a primitive or any other mesh is a placeholder and fails, ACC-1b), and its
   6 ##     geometry is byte-identical to a surface of that file loaded from disk, so a mesh that merely carries an audited resource
   7 ##     path is still a placeholder (review L1 round 1, finding 3);
   8 ##   - nothing else renders in its place: no material_override or material_overlay on the instance (round 1, finding 2);
   9 ##   - nothing else renders at all: any VisualInstance3D in the world other than a MeshInstance3D or a Label3D (CSG shapes,
  10 ##     MultiMesh instances, particles, sprites, decals) fails, because the audit cannot read its geometry or material and
  11 ##     the triangle count would miss it (review L1 round 3, finding 1);
  12 ##   - the instance is not scaled, so metre UVs stay metres on screen (round 1, note 12);
  13 ##   - it has geometry (a .glb whose binary chunk was lost has none; review A2 note 4);
  14 ##   - every kit surface carries the audited material for the file's kind (home_base.gd KIND -> MATERIALS), and every
  15 ##     equipment surface the material for its role, read from the surface name in the .glb on disk (ROLE_MATERIALS, R6);
  16 ##     nothing else, and the attached material equals the file parsed from disk property by property, so a material that
  17 ##     merely took over the audited path (take_over_path) is refused (review L1 round 2, finding 1);
  18 ##   - kit and equipment pieces keep metre UVs: every triangle edge is as long in UV space as in metres (review A2
  19 ##     note 3; equipment since R2);
  20 ##   - equipment is at real size: each placed equipment mesh, as Godot loaded it, is within the tolerance of the real
  21 ##     class size in assets/equipment/real-dimensions.json on every axis (R2; a second reader beside check_kit.py);
  22 ##   - the five area anchors and their labels exist;
  23 ##   - the on-screen triangle total (every placed instance) is under the 150,000 budget. This is the real scene budget the
  24 ##     Phase 5 inventory totals deferred to L1.
  25 ## `--control` plants single defects and fails unless each raises its own named finding.
  26 ## Exit 0 = pass, 1 = a check failed, 2 = could not run.
  27 
  28 const SCENE := "res://levels/l1_home_base/home_base.tscn"
  29 const BUDGET := 150000
  30 const UV_TOL := 0.002
  31 const REAL := "res://assets/equipment/real-dimensions.json"
  32 
  33 var fails: Array[String] = []
  34 ## file name -> {sha256 of a surface's arrays: that surface's name (its role, R6)}, loaded from the audited .glb files
  35 ## themselves (the reference).
  36 var _reference := {}
  37 ## Real class sizes of the equipment (R2), read once from REAL.
  38 var _real := {}
  39 ## material path -> the material parsed from disk, bypassing the resource cache (what the material audit audited).
  40 var _disk := {}
  41 
  42 
  43 func _fail(msg: String) -> void:
  44 	fails.append(msg)
  45 	printerr("FAIL: ", msg)
  46 
  47 
  48 func _init() -> void:
  49 	if not ResourceLoader.exists(SCENE):
  50 		printerr("scene missing: ", SCENE)
  51 		quit(2)
  52 		return
  53 	var scene: RWHomeBase = (load(SCENE) as PackedScene).instantiate()
  54 	_load_reference()
  55 	var world := scene.build_world()
  56 	var triangles := audit(world, "home base")
  57 	print("SCENE AUDIT: %d meshes, %d triangles on screen (budget %d)" % [RWHomeBase._meshes(world, []).size(), triangles, BUDGET])
  58 	world.free()
  59 	if "--control" in OS.get_cmdline_user_args():
  60 		_controls(scene)
  61 	scene.free()
  62 	if fails.is_empty():
  63 		print("SCENE AUDIT: PASS")
  64 		quit(0)
  65 	else:
  66 		print("SCENE AUDIT: FAIL (", fails.size(), " problems)")
  67 		quit(1)
  68 
  69 
  70 ## Audits one built world. Returns the on-screen triangle total.
  71 func audit(world: Node, label: String) -> int:
  72 	var total := 0
  73 	var meshes: Array = RWHomeBase._meshes(world, [])
  74 	if meshes.is_empty():
  75 		_fail("%s: no meshes" % label)
  76 	for node: Node in _visuals(world, []):
  77 		if not (node is MeshInstance3D or node is Label3D):
  78 			_fail("%s: %s renders with %s, which the audit cannot check (only MeshInstance3D and Label3D may render)" % [label, node.get_path() if node.is_inside_tree() else node.name, node.get_class()])
  79 	for mi: MeshInstance3D in meshes:
  80 		var where := "%s: %s" % [label, mi.get_path() if mi.is_inside_tree() else mi.name]
  81 		if mi.mesh == null:
  82 			_fail("%s: no mesh" % where)
  83 			continue
  84 		if mi.material_override != null or mi.material_overlay != null:
  85 			_fail("%s: material_override or material_overlay is set (%s); only the audited surface materials may render" % [where,
  86 				mi.material_override.resource_path if mi.material_override else mi.material_overlay.resource_path])
  87 		var scale := _world_basis(mi, world).get_scale()
  88 		if not scale.is_equal_approx(Vector3.ONE):
  89 			_fail("%s: instance is scaled %s; kit UVs are metres only at scale 1" % [where, scale])
  90 		var src := String(mi.mesh.resource_path).get_slice("::", 0)
  91 		var file := src.get_file()
  92 		if not ((src.begins_with(RWHomeBase.KIT) or src.begins_with(RWHomeBase.EQUIPMENT)) and RWHomeBase.KIND.has(file)):
  93 			_fail("%s: mesh %s is not from the audited kit or equipment files (placeholder?)" % [where, mi.mesh.resource_path])
  94 			continue
  95 		if RWHomeBase.KIND[file] == "equipment":
  96 			_check_size(mi.mesh, file, where)
  97 		if mi.mesh.get_surface_count() == 0:
  98 			_fail("%s: %s has no geometry" % [where, file])
  99 			continue
 100 		for s in mi.mesh.get_surface_count():
 101 			var mat := mi.get_surface_override_material(s)
 102 			var h := _arrays_hash(mi.mesh, s)
 103 			var want := _want(file, h)
 104 			if mat == null or not (RWHomeBase.MATERIALS.values() + RWHomeBase.ROLE_MATERIALS.values()).has(mat.resource_path):
 105 				_fail("%s: %s surface %d material %s is not an audited material" % [where, file, s, mat.resource_path if mat else "<none>"])
 106 			elif want != "" and mat.resource_path != want:
 107 				_fail("%s: %s surface %d has the wrong material %s, expected %s" % [where, file, s, mat.resource_path, want])
 108 			elif mat.next_pass != null:
 109 				_fail("%s: %s surface %d material %s has a next_pass; extra render passes are not audited" % [where, file, s, mat.resource_path])
 110 			elif not _same_material(mat, _from_disk(mat.resource_path)):
 111 				_fail("%s: %s surface %d material does not equal the audited material on disk at %s (took over the path?)" % [where, file, s, mat.resource_path])
 112 			var arrays := mi.mesh.surface_get_arrays(s)
 113 			if not (_reference.get(file, {}) as Dictionary).has(h):
 114 				_fail("%s: %s surface %d geometry does not match the audited file (placeholder carrying an audited path?)" % [where, file, s])
 115 			var verts: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
 116 			var idx: PackedInt32Array = arrays[Mesh.ARRAY_INDEX]
 117 			if verts.is_empty():
 118 				_fail("%s: %s surface %d has no vertices" % [where, file, s])
 119 				continue
 120 			total += (idx.size() if not idx.is_empty() else verts.size()) / 3
 121 			_check_uv(arrays, "%s: %s surface %d" % [where, file, s])
 122 	_check_yard(meshes, label)
 123 	for id in RWTypes.AREAID_ALL:
 124 		if world.find_child("area_" + id, true, false) == null:
 125 			_fail("%s: area %s missing" % [label, id])
 126 		if world.find_child("label_" + id, true, false) == null:
 127 			_fail("%s: label for area %s missing" % [label, id])
 128 	if total >= BUDGET:
 129 		_fail("%s: %d triangles on screen, budget %d" % [label, total, BUDGET])
 130 	return total
 131 
 132 
 133 ## R5, on the built scene (review R5 rounds 1 and 2): only meshes that are visible through every parent count as drawn.
 134 ## Every vehicle-area floor cell is drawn; a van is drawn and its drawn outline (mesh bounds through every parent
 135 ## transform) lies inside the vehicle area's floor; at least APRON_MIN distinct cells outside the five areas carry a
 136 ## drawn floor slab (slabs stacked on one cell count once).
 137 const APRON_MIN := 40
 138 ## Cull mask of every camera the client makes: no client code changes cull_mask, so it is Godot's default (all 20 layers).
 139 ## The controls check that a new Camera3D still has this mask.
 140 const CAMERA_MASK := 0xFFFFF
 141 
 142 
 143 func _check_yard(meshes: Array, label: String) -> void:
 144 	var lo := Vector2(INF, INF)
 145 	var hi := Vector2(-INF, -INF)
 146 	var taken := {}
 147 	for id in RWHomeBase.AREAS:
 148 		for cell in RWHomeBase.AREAS[id]["floors"]:
 149 			taken[Vector2i(cell[0], cell[1])] = true
 150 			if id == "vehicle-area":
 151 				lo = Vector2(minf(lo.x, cell[0] - 1), minf(lo.y, cell[1] - 1))
 152 				hi = Vector2(maxf(hi.x, cell[0] + 1), maxf(hi.y, cell[1] + 1))
 153 	var vans := 0
 154 	var apron := {}
 155 	var vehicle_drawn := {}
 156 	for mi: MeshInstance3D in meshes:
 157 		if mi.mesh == null or not _drawn(mi):
 158 			continue
 159 		var file := String(mi.mesh.resource_path).get_slice("::", 0).get_file()
 160 		var box := _world_xform(mi) * mi.mesh.get_aabb()
 161 		if file == "van.glb":
 162 			vans += 1
 163 			if box.position.x < lo.x - 0.001 or box.position.z < lo.y - 0.001 or box.end.x > hi.x + 0.001 or box.end.z > hi.y + 0.001:
 164 				_fail("%s: van drawn at x %.3f..%.3f, z %.3f..%.3f is not inside the vehicle area x %.1f..%.1f, z %.1f..%.1f" % [
 165 					label, box.position.x, box.end.x, box.position.z, box.end.z, lo.x, hi.x, lo.y, hi.y])
 166 		elif file == "floor_2x2.glb":
 167 			var c := box.get_center()
 168 			var cell := Vector2i(roundi(c.x), roundi(c.z))
 169 			if not taken.has(cell):
 170 				apron[cell] = true
 171 			else:
 172 				vehicle_drawn[cell] = true
 173 	for cell in RWHomeBase.AREAS["vehicle-area"]["floors"]:
 174 		if not vehicle_drawn.has(Vector2i(cell[0], cell[1])):
 175 			_fail("%s: vehicle area floor cell %s is not drawn" % [label, cell])
 176 	if vans == 0:
 177 		_fail("%s: no van is drawn" % label)
 178 	if apron.size() < APRON_MIN:
 179 		_fail("%s: apron has %d drawn cells outside the areas, need %d" % [label, apron.size(), APRON_MIN])
 180 
 181 
 182 ## Drawn means visible through every Node3D up to the root (Godot does not render a hidden node or its children), and on
 183 ## at least one render layer the cameras show (review R5 round 3: a mesh with layers 0 renders through no camera).
 184 static func _drawn(node: Node) -> bool:
 185 	if node is VisualInstance3D and ((node as VisualInstance3D).layers & CAMERA_MASK) == 0:
 186 		return false
 187 	var n := node
 188 	while n != null:
 189 		if n is Node3D and not (n as Node3D).visible:
 190 			return false
 191 		n = n.get_parent()
 192 	return true
 193 
 194 
 195 ## The node's full transform up to the root (the World root is not in a scene tree, so the parents are walked by hand).
 196 static func _world_xform(node: Node3D) -> Transform3D:
 197 	var t := node.transform
 198 	var p := node.get_parent()
 199 	while p != null:
 200 		if p is Node3D:
 201 			t = (p as Node3D).transform * t
 202 		p = p.get_parent()
 203 	return t
 204 
 205 
 206 ## Metre UVs: for every triangle edge, UV length equals 3D length (box projection along the face's axis keeps lengths).
 207 func _check_uv(arrays: Array, where: String) -> void:
 208 	var verts: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
 209 	var uvs: PackedVector2Array = arrays[Mesh.ARRAY_TEX_UV] if arrays[Mesh.ARRAY_TEX_UV] != null else PackedVector2Array()
 210 	var idx: PackedInt32Array = arrays[Mesh.ARRAY_INDEX]
 211 	if uvs.size() != verts.size():
 212 		_fail("%s: no UVs (%d uv for %d vertices)" % [where, uvs.size(), verts.size()])
 213 		return
 214 	var n := idx.size() if not idx.is_empty() else verts.size()
 215 	for t in range(0, n - 2, 3):
 216 		for e in 3:
 217 			var a := idx[t + e] if not idx.is_empty() else t + e
 218 			var b := idx[t + (e + 1) % 3] if not idx.is_empty() else t + (e + 1) % 3
 219 			var metres := verts[a].distance_to(verts[b])
 220 			var uv := uvs[a].distance_to(uvs[b])
 221 			if absf(metres - uv) > UV_TOL:
 222 				_fail("%s: UV edge %.4f != %.4f m (UVs not in metres)" % [where, uv, metres])
 223 				return
 224 
 225 
 226 ## Real size: the mesh's bounding box, as Godot loaded it, against the recorded real class size on every axis.
 227 func _check_size(mesh: Mesh, file: String, where: String) -> void:
 228 	if _real.is_empty():
 229 		var parsed: Variant = JSON.parse_string(FileAccess.get_file_as_string(REAL))
 230 		if typeof(parsed) != TYPE_DICTIONARY:
 231 			_fail("%s: cannot read %s" % [where, REAL])
 232 			return
 233 		_real = parsed
 234 	var want: Variant = (_real.get("pieces", {}) as Dictionary).get(file)
 235 	if typeof(want) != TYPE_DICTIONARY:
 236 		_fail("%s: no real size recorded for %s" % [where, file])
 237 		return
 238 	var size := mesh.get_aabb().size
 239 	var tol: float = _real.get("tolerance", 0.1)
 240 	for i in 3:
 241 		var ref: float = want["size_m"][i]
 242 		if absf(size[i] - ref) > tol * ref:
 243 			_fail("%s: %s %s size %.3f m is not within %d%% of the real %.3f m" % [where, file, "xyz"[i], size[i], int(tol * 100), ref])
 244 
 245 
 246 ## Loads every audited .glb from disk and records the hash of each surface's arrays.
 247 func _load_reference() -> void:
 248 	for file in RWHomeBase.KIND:
 249 		var dir: String = RWHomeBase.EQUIPMENT if RWHomeBase.KIND[file] == "equipment" else RWHomeBase.KIT
 250 		var hashes := {}
 251 		var piece: Node = (load(dir + file) as PackedScene).instantiate()
 252 		for mi: MeshInstance3D in RWHomeBase._meshes(piece, []):
 253 			for s in mi.mesh.get_surface_count():
 254 				hashes[_arrays_hash(mi.mesh, s)] = mi.mesh.surface_get_name(s)
 255 		piece.free()
 256 		_reference[file] = hashes
 257 
 258 
 259 ## The material a surface must carry: a kit piece takes its kind's material; an equipment surface takes the material for
 260 ## the role its geometry has in the file on disk (R6). "" means the geometry is not in the file (the geometry check fails).
 261 ## A role home_base.gd does not map returns a name no material has, so the surface fails as the wrong material (R6
 262 ## review round 1, note 2).
 263 func _want(file: String, h: String) -> String:
 264 	if RWHomeBase.KIND[file] != "equipment":
 265 		return RWHomeBase.MATERIALS[RWHomeBase.KIND[file]]
 266 	var role: String = (_reference.get(file, {}) as Dictionary).get(h, "")
 267 	if role == "":
 268 		return ""
 269 	return RWHomeBase.ROLE_MATERIALS.get(role, "<no material for role %s>" % role)
 270 
 271 
 272 ## sha256 of a surface's primitive type and arrays: the same arrays drawn as lines or points are a different surface
 273 ## (review L1 round 3, note 6).
 274 static func _arrays_hash(mesh: Mesh, s: int) -> String:
 275 	var ctx := HashingContext.new()
 276 	ctx.start(HashingContext.HASH_SHA256)
 277 	ctx.update(var_to_bytes([mesh.surface_get_primitive_type(s), mesh.surface_get_arrays(s)]))
 278 	return ctx.finish().hex_encode()
 279 
 280 
 281 ## Every node that draws, whatever its class.
 282 static func _visuals(node: Node, out: Array) -> Array:
 283 	if node is VisualInstance3D:
 284 		out.append(node)
 285 	for child in node.get_children():
 286 		_visuals(child, out)
 287 	return out
 288 
 289 
 290 ## The material as the file on disk defines it, loaded past the cache so a take_over_path forgery cannot answer for it.
 291 func _from_disk(path: String) -> Material:
 292 	if not _disk.has(path):
 293 		_disk[path] = ResourceLoader.load(path, "", ResourceLoader.CACHE_MODE_IGNORE)
 294 	return _disk[path]
 295 
 296 
 297 ## Same class and every stored property equal (resources compared by their path).
 298 static func _same_material(a: Material, b: Material) -> bool:
 299 	if a == null or b == null or a.get_class() != b.get_class():
 300 		return false
 301 	for prop in b.get_property_list():
 302 		var name: String = prop.name
 303 		if not (prop.usage & PROPERTY_USAGE_STORAGE) or name in ["resource_path", "resource_name", "resource_local_to_scene", "resource_scene_unique_id", "script"]:
 304 			continue
 305 		if _comparable(a.get(name)) != _comparable(b.get(name)):
 306 			return false
 307 	return true
 308 
 309 
 310 static func _comparable(v: Variant) -> Variant:
 311 	if v is Resource:
 312 		return (v as Resource).resource_path
 313 	return v
 314 
 315 
 316 ## The instance's basis in world space, the World root included (review L1 round 2, note 11); the root is not in a
 317 ## scene tree, so this walks the parents by hand.
 318 static func _world_basis(node: Node3D, _world: Node) -> Basis:
 319 	var basis := node.transform.basis
 320 	var p := node.get_parent()
 321 	while p != null:
 322 		if p is Node3D:
 323 			basis = (p as Node3D).transform.basis * basis
 324 		p = p.get_parent()
 325 	return basis
 326 
 327 
 328 func _control(label: String, world: Node, needle: String) -> void:
 329 	var before := fails.size()
 330 	audit(world, "<control: %s>" % label)
 331 	var found := false
 332 	for i in range(before, fails.size()):
 333 		if fails[i].contains(needle):
 334 			found = true
 335 	fails.resize(before)
 336 	world.free()
 337 	if found:
 338 		print("control %s: caught" % label)
 339 	else:
 340 		_fail("control not caught: %s (no finding containing '%s')" % [label, needle])
 341 
 342 
 343 func _first(world: Node, file: String) -> MeshInstance3D:
 344 	for mi: MeshInstance3D in RWHomeBase._meshes(world, []):
 345 		if String(mi.mesh.resource_path).get_slice("::", 0).get_file() == file:
   1 class_name RWHomeBase
   2 extends Node3D
   3 ## L1 home base (UNI-2953). Builds the owner's home base from the audited room kit and materials, shows the state
   4 ## the service holds (and nothing else), and plays the owner camera: a wide shot that tilts and zooms to the building.
   5 ## Rules live in the service; this scene renders. The scene audit (harness/scene_audit.gd) walks build_world().
   6 
   7 const KIT := "res://assets/kit/"
   8 const EQUIPMENT := "res://assets/equipment/"
   9 const MATERIALS := {
  10 	"floor": "res://assets/materials/concrete_floor.tres",
  11 	"wall": "res://assets/materials/beige_wall.tres",
  12 	"equipment": "res://assets/materials/equipment_paint.tres",
  13 }
  14 ## R6: an equipment surface takes the material for its role. tools/build_equipment.py names each surface after its role.
  15 const ROLE_MATERIALS := {
  16 	"paint": "res://assets/materials/equipment_paint.tres",
  17 	"white_paint": "res://assets/materials/van_paint.tres",
  18 	"trim": "res://assets/materials/trim.tres",
  19 	"glass": "res://assets/materials/glass.tres",
  20 }
  21 ## The material every mesh file takes. The scene audit refuses a mesh whose file is not listed here.
  22 const KIND := {
  23 	"floor_2x2.glb": "floor", "ceiling_2x2.glb": "floor", "wall_2.glb": "wall", "wall_door_2.glb": "wall", "corner_post.glb": "wall",
  24 	"air_mover.glb": "equipment", "dehumidifier.glb": "equipment", "moisture_meter.glb": "equipment", "van.glb": "equipment",
  25 }
  26 ## Metres on the kit's 2 m grid, y up, z toward the camera. Area ids are the service's (RWTypes.AREAID_*).
  27 ## Building: office and equipment bay at the back (z 0..4), dispatch and drying storage at the front (z 4..6),
  28 ## vehicle area an open slab east of the bay (x 8..16; R5 made it 8 m so a 5.9 m van fits clear of the bay wall).
  29 const AREAS := {
  30 	"office": {"floors": [[1, 1], [3, 1], [1, 3], [3, 3]], "anchor": [2, 2]},
  31 	"dispatch": {"floors": [[1, 5], [3, 5]], "anchor": [2, 5]},
  32 	"equipment-bay": {"floors": [[5, 1], [7, 1], [5, 3], [7, 3]], "anchor": [6, 2]},
  33 	"drying-storage": {"floors": [[5, 5], [7, 5]], "anchor": [6, 5]},
  34 	"vehicle-area": {"floors": [[9, 1], [11, 1], [13, 1], [15, 1], [9, 3], [11, 3], [13, 3], [15, 3]], "anchor": [11, 2]},
  35 }
  36 ## [file, x, z, rotation about y in degrees]. Walls along x have rotation 0; walls along z have 90.
  37 const WALLS := [
  38 	["wall_2.glb", 1, 0, 0], ["wall_2.glb", 3, 0, 0], ["wall_2.glb", 5, 0, 0], ["wall_2.glb", 7, 0, 0],
  39 	["wall_door_2.glb", 1, 6, 0], ["wall_2.glb", 3, 6, 0], ["wall_door_2.glb", 5, 6, 0], ["wall_2.glb", 7, 6, 0],
  40 	["wall_door_2.glb", 1, 4, 0], ["wall_2.glb", 3, 4, 0], ["wall_2.glb", 5, 4, 0], ["wall_door_2.glb", 7, 4, 0],
  41 	["wall_2.glb", 0, 1, 90], ["wall_2.glb", 0, 3, 90], ["wall_2.glb", 0, 5, 90],
  42 	["wall_door_2.glb", 8, 1, 90], ["wall_2.glb", 8, 3, 90], ["wall_2.glb", 8, 5, 90],
  43 	["wall_door_2.glb", 4, 1, 90], ["wall_2.glb", 4, 3, 90], ["wall_2.glb", 4, 5, 90],
  44 ]
  45 const POSTS := [[0, 0], [4, 0], [8, 0], [0, 4], [4, 4], [8, 4], [0, 6], [4, 6], [8, 6]]
  46 ## [file, x, z, rotation]. Equipment bay holds the working set; drying storage holds the spares. R5: the van stands in
  47 ## the vehicle area with its rear doors to the equipment-bay door (x 8, z 1); rotation 90 turns its front (+z) to +x.
  48 const EQUIPMENT_PLACES := [
  49 	["air_mover.glb", 4.7, 0.8, 0], ["air_mover.glb", 5.5, 0.8, 30], ["dehumidifier.glb", 7.3, 1.0, 0], ["moisture_meter.glb", 6.0, 2.6, 0],
  50 	["dehumidifier.glb", 4.75, 5.2, 0], ["dehumidifier.glb", 5.45, 5.2, 0], ["air_mover.glb", 7.2, 5.0, 90],
  51 	["van.glb", 11.6, 1.6, 90],
  52 ]
  53 ## R5: concrete apron (2 m floor kit cell centres) around the building and the vehicle area, so the views end at a yard.
  54 ## Cells x -1..19, z -1..9 on the 2 m grid, minus the cells the five areas already floor.
  55 static func apron_cells() -> Array:
  56 	var taken := {}
  57 	for id in AREAS:
  58 		for cell in AREAS[id]["floors"]:
  59 			taken[Vector2i(cell[0], cell[1])] = true
  60 	var out: Array = []
  61 	for x in range(-1, 20, 2):
  62 		for z in range(-1, 10, 2):
  63 			if not taken.has(Vector2i(x, z)):
  64 				out.append([x, z])
  65 	return out
  66 ## Camera poses: [position, look-at target, fov]. The owner camera opens on wide-start and tilts and zooms to wide.
  67 const VIEWS := {
  68 	"wide-start": [Vector3(7.0, 18.0, 28.0), Vector3(7.0, 0.0, 3.0), 70.0],
  69 	"wide": [Vector3(7.0, 9.0, 14.0), Vector3(7.0, 0.5, 3.0), 45.0],
  70 	"office": [Vector3(2.0, 9.0, 6.5), Vector3(2.0, 0.0, 2.0), 50.0],
  71 	"equipment-bay": [Vector3(6.0, 8.0, 6.5), Vector3(6.0, 0.0, 2.0), 50.0],
  72 	## R4 photo mode: one view per remaining area, and close-ups from standing eye height inside two rooms (walls are 3 m).
  73 	"dispatch": [Vector3(2.0, 8.0, 9.5), Vector3(2.0, 0.0, 5.0), 50.0],
  74 	"drying-storage": [Vector3(6.0, 8.0, 9.5), Vector3(6.0, 0.0, 5.0), 50.0],
  75 	"vehicle-area": [Vector3(11.0, 9.0, 8.5), Vector3(11.0, 0.0, 2.0), 50.0],
  76 	"equipment-close": [Vector3(6.0, 1.9, 3.75), Vector3(6.0, 0.0, 1.7), 60.0],
  77 	"storage-close": [Vector3(7.7, 1.6, 5.5), Vector3(5.1, 0.6, 5.1), 60.0],
  78 }
  79 const ENVIRONMENT := "res://assets/environment/training_room_env.tres"
  80 const TILT_ZOOM_S := 3.0
  81 const VIEW_MOVE_S := 1.0
  82 const REFRESH_S := 1.0
  83 
  84 signal camera_arrived
  85 
  86 var _client: RWServiceClient
  87 var _hud: RWHud
  88 var _cam: Camera3D
  89 var _labels := {}
  90 var _from: Array = []
  91 var _to: Array = []
  92 var _t := 0.0
  93 var _dur := 0.0
  94 var _moving := false
  95 
  96 
  97 func _ready() -> void:
  98 	add_child(build_world())
  99 	add_child(build_environment())
 100 	add_child(build_sun())
 101 	_cam = Camera3D.new()
 102 	add_child(_cam)
 103 	_cam.make_current()
 104 	_set_pose(VIEWS["wide-start"])
 105 	_hud = RWHud.new()
 106 	add_child(_hud)
 107 	var url: String = load("res://core/boot.gd").user_arg("--rw-service=")
 108 	_client = RWServiceClient.new(url)
 109 	add_child(_client)
 110 	_client.state_changed.connect(_show)
 111 	var timer := Timer.new()
 112 	timer.wait_time = REFRESH_S
 113 	timer.autostart = true
 114 	timer.timeout.connect(func() -> void: _client.refresh())
 115 	add_child(timer)
 116 	await refresh()
 117 	await show_view("wide", TILT_ZOOM_S)
 118 
 119 
 120 ## The sky, ambient light, tone map and post effects (R1 lighting pass). The look audit (harness/look_audit.gd) checks it.
 121 static func build_environment() -> WorldEnvironment:
 122 	var env := WorldEnvironment.new()
 123 	env.name = "Environment"
 124 	env.environment = load(ENVIRONMENT)
 125 	return env
 126 
 127 
 128 ## Late-morning Queensland sun: warm, soft-edged shadows (angular distance), shadows out to the vehicle area.
 129 ## The physical sky takes its sun position and colour from this light.
 130 static func build_sun() -> DirectionalLight3D:
 131 	var sun := DirectionalLight3D.new()
 132 	sun.name = "Sun"
 133 	sun.rotation_degrees = Vector3(-55, 35, 0)
 134 	sun.light_color = Color(1.0, 0.96, 0.9)
 135 	sun.light_energy = 1.3
 136 	sun.light_angular_distance = 0.5
 137 	sun.shadow_enabled = true
 138 	sun.directional_shadow_max_distance = 60.0
 139 	return sun
 140 
 141 
 142 ## Builds the geometry and the five area anchors with their labels. Deterministic; needs no scene tree or service.
 143 func build_world() -> Node3D:
 144 	var world := Node3D.new()
 145 	world.name = "World"
 146 	for id in AREAS:
 147 		var area := Node3D.new()
 148 		area.name = "area_" + id  # ":" is not allowed in a node name
 149 		var anchor: Array = AREAS[id]["anchor"]
 150 		area.position = Vector3(anchor[0], 0, anchor[1])
 151 		world.add_child(area)
 152 		for cell in AREAS[id]["floors"]:
 153 			world.add_child(_place("floor_2x2.glb", cell[0], cell[1], 0))
 154 		var label := Label3D.new()
 155 		label.name = "label_" + id
 156 		label.text = ""
 157 		label.font_size = 64
 158 		label.pixel_size = 0.005
 159 		label.outline_size = 12
 160 		label.billboard = BaseMaterial3D.BILLBOARD_ENABLED
 161 		label.position = Vector3(anchor[0], 2.9 if id == "vehicle-area" else 3.4, anchor[1])  # above the van roof (2.28 m)
 162 		world.add_child(label)
 163 	for cell in apron_cells():
 164 		world.add_child(_place("floor_2x2.glb", cell[0], cell[1], 0))
 165 	for w in WALLS:
 166 		world.add_child(_place(w[0], w[1], w[2], w[3]))
 167 	for p in POSTS:
 168 		world.add_child(_place("corner_post.glb", p[0], p[1], 0))
 169 	for e in EQUIPMENT_PLACES:
 170 		world.add_child(_place(e[0], e[1], e[2], e[3]))
 171 	return world
 172 
 173 
 174 ## One kit or equipment piece at (x, z) on the floor. A kit surface takes the audited material for its kind; an
 175 ## equipment surface takes the audited material for its role (R6).
 176 func _place(file: String, x: float, z: float, rot_deg: float) -> Node3D:
 177 	var dir := EQUIPMENT if KIND[file] == "equipment" else KIT
 178 	var piece: Node3D = (load(dir + file) as PackedScene).instantiate()
 179 	piece.position = Vector3(x, 0, z)
 180 	piece.rotation_degrees = Vector3(0, rot_deg, 0)
 181 	var is_equipment: bool = KIND[file] == "equipment"
 182 	var mat: Material = load(MATERIALS[KIND[file]])
 183 	for mi in _meshes(piece, []):
 184 		for i in mi.mesh.get_surface_count():
 185 			if is_equipment:
 186 				var role: String = mi.mesh.surface_get_name(i)
 187 				var path: String = ROLE_MATERIALS.get(role, "")
 188 				if path == "":
 189 					push_error("%s surface %d has unknown role '%s'; surface skipped" % [file, i, role])
 190 					continue
 191 				mi.set_surface_override_material(i, load(path))
 192 			else:
 193 				mi.set_surface_override_material(i, mat)
 194 	return piece
 195 
 196 
 197 static func _meshes(node: Node, out: Array) -> Array:
 198 	if node is MeshInstance3D:
 199 		out.append(node)
 200 	for child in node.get_children():
 201 		_meshes(child, out)
 202 	return out
 203 
 204 
 205 ## Reads the service and renders what it returned.
 206 func refresh() -> Dictionary:
 207 	return await _client.refresh()
 208 
 209 
 210 func _show(state: Dictionary) -> void:
 211 	_hud.show_state(state)
 212 	var areas: Array = []
 213 	if typeof(state.get("homeBase")) == TYPE_DICTIONARY:
 214 		areas = state.homeBase.get("areas", [])
 215 	for id in AREAS:
 216 		var text := ""
 217 		for a in areas:
 218 			if typeof(a) == TYPE_DICTIONARY and a.get("id") == id:
 219 				text = String(a.get("label", ""))
 220 		var label: Label3D = get_node_or_null("World/label_" + id)
 221 		if label != null:
 222 			label.text = text
 223 
 224 
 225 ## Exactly what is on screen: HUD values plus the five area labels. A checker compares this with the service state.
 226 func displayed_state() -> Dictionary:
 227 	var shown := _hud.displayed()
 228 	var labels := {}
 229 	for id in AREAS:
 230 		var label: Label3D = get_node_or_null("World/label_" + id)
 231 		labels[id] = label.text if label != null else ""
 232 	shown["area_labels"] = labels
 233 	return shown
 234 
 235 
 236 ## Moves the owner camera to a named view over `seconds`, then returns.
 237 func show_view(view: String, seconds: float = VIEW_MOVE_S) -> void:
 238 	if not VIEWS.has(view):
 239 		push_error("unknown camera view: " + view)
 240 		return
 241 	_from = [_cam.position, _target(), _cam.fov]
 242 	_to = VIEWS[view]
 243 	_t = 0.0
 244 	_dur = maxf(seconds, 0.001)
 245 	_moving = true
 246 	await camera_arrived
 247 
 248 
 249 ## Returns once the opening tilt-and-zoom (or any camera move) has finished.
 250 func camera_ready() -> void:
 251 	if _moving:
 252 		await camera_arrived
 253 
 254 
 255 func _process(delta: float) -> void:
 256 	if not _moving:
 257 		return
 258 	_t = minf(_t + delta, _dur)
 259 	var k := smoothstep(0.0, 1.0, _t / _dur)
 260 	_set_pose([_from[0].lerp(_to[0], k), _from[1].lerp(_to[1], k), lerpf(_from[2], _to[2], k)])
 261 	if _t >= _dur:
 262 		_moving = false
 263 		camera_arrived.emit()
 264 
 265 
 266 func _set_pose(pose: Array) -> void:
 267 	_cam.position = pose[0]
 268 	_cam.look_at(pose[1])
 269 	_cam.fov = pose[2]
 270 	set_meta("look_target", pose[1])
 271 
 272 
 273 func _target() -> Vector3:
 274 	return get_meta("look_target", Vector3.ZERO)

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command 'python -B tools/check_kit.py --control' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 437ms:
MESHES: 9 files, 1956 triangles derived from the files (inventory ceiling 150000)
control unlisted file: caught
control wrong hash: caught
control wrong triangle count: caught
control missing UVs: caught
control equipment swap: caught
control material named for no role: caught
control every primitive on one role: caught
control second buffer as a data URI with half-size data: caught
control accessor reaching outside its buffer view: caught
control unused full-size mesh beside a drawn half-size one: caught
control sparse override halving the piece: caught
control declared glTF extension: caught
control inward shell touching the piece at one vertex: caught
control equipment piece at half scale: caught
control inside-out equipment piece: caught
control one flipped face: caught
control normals pointing inward: caught
control equipment without UVs: caught
control role missing from home_base.gd ROLE_MATERIALS: caught
MESH CHECK: PASS

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "& 'C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe' --headless --path client --log-file \""'$env:TEMP/r6-review-scene.log" --script res://harness/scene_audit.gd -- --control' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "& 'C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe' --headless --path client --log-file \""'$env:TEMP/r6-review-material.log" --script res://harness/material_audit.gd -- --control' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath '.claude/done/work/w_798795f7f981/contract.json'; Get-Content -LiteralPath 'receipts/R6/client-output.txt'; Get-Content -LiteralPath 'receipts/R6/level-run.json'; Get-Content -LiteralPath 'receipts/R6/l1-photo.service-evidence.json'; Get-Content -LiteralPath 'receipts/R6/round1-codex.md' -Tail 60; git diff --name-status 395c73b; git diff 395c73b -- tools/run_harness.py; Get-ChildItem -LiteralPath 'receipts/R5/checkpoints' -Filter '*.png' | Select-Object Name" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 404ms:
{
  "schema": "done/1",
  "work_id": "w_798795f7f981",
  "version": 1,
  "supersedes": null,
  "goal": "R6 on rw/r6-wip. Replaces w_8abf17893a64 (v14), whose lock is bound to main@ and does not authorise rw/r6-wip. Goal and the 9 criteria C1-C9 are copied verbatim from v14. v14 goal: R6 surfaces by role on the L1 equipment (docs/REALISM-GROWTH-PLAN.md, R5 review note 8: the van is all yellow, tyres and windows included): tools/build_equipment.py gives every part a role (paint, white_paint, trim, glass) as its Blender material, so each .glb has one primitive per role; three new untextured audited materials (trim, glass, van paint); home_base.gd paints each surface by its role; the van gets white paint, black tyres and bumpers, and glass side windows and windscreen. Sizes and placements unchanged; triangle counts unchanged except the van's new windscreen panel (12 triangles). No download, no spend.",
  "created_at_utc": "2026-10-18T09:28:49Z",
  "identity_key": "rw/r6-wip@C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.git",
  "baseline_observed": {
    "head": "d1f1707be19350a9403a09c1090f4169540060c2",
    "branch": "rw/r6-wip",
    "dirty_count": 1
  },
  "criteria": [
    {
      "id": "C1",
      "text": "Service worktree D:/ug-wt-rw-service: vitest for restoration-world passes (scenario incl. create-business accept/refuse with reason, service owner-role check and attempt-log reason, schema parity) and the strict type check passes",
      "recipe": "\"C:/Program Files/Python311/python.exe\" tools/service_check.py",
      "timeout": 600
    },
    {
      "id": "C2",
      "text": "client/core/rw_types.gd equals a fresh generation from world.schema.json byte for byte (business, homeBase, country, currency, area and address-reason enums included)",
      "recipe": "\"C:/Program Files/Python311/python.exe\" tools/check_types.py",
      "timeout": 300
    },
    {
      "id": "C3",
      "text": "Headless Godot 4.7.2 material audit: every material under res://assets/materials audited (textured kit materials bound to canonical textures, 1024 px, uv1_scale = 1 / physical size, normal_scale 1, tiling on; untextured equipment paint has empty slots); single-defect controls each raise their own finding R6: the untextured list holds equipment paint, van paint, trim and glass; each passes the untextured checks.",
      "recipe": "\"C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe\" --headless --path client --script res://harness/material_audit.gd -- --control",
      "timeout": 600
    },
    {
      "id": "C4",
      "text": "Headless Godot 4.7.2 scene audit of the home base: every MeshInstance3D comes from an audited kit or equipment .glb (no primitive placeholder meshes), every surface carries the audited material for its kind, kit and equipment surfaces carry metre UVs (every triangle edge as long in UV as in metres), on-screen triangle total under 150000, five area labels present; single-defect controls each raise their own finding R5 (review R5 round 1): on the built scene a van is drawn with its drawn outline inside the vehicle area floor, and at least 40 apron floor slabs are drawn outside the five areas; controls (van not drawn, apron not drawn, van front past the vehicle area) are each caught. R6: an equipment surface's material comes from its role, read from the audited file's surface of the same geometry hash (not from the instance), so a trim surface painted with body paint, or glass painted as trim, fails; controls for both are caught.",
      "recipe": "\"C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe\" --headless --path client --script res://harness/scene_audit.gd -- --control",
      "timeout": 600
    },
    {
      "id": "C5",
      "text": "Filmed L1 run against the isolated test service: run file l1-home-base.json with 4 actions and the ACC-1a..NEG-1 assertions is ACCEPTED by check_completion against the service attempt log; run.avi has frames; checkpoint PNGs wide, office, equipment-bay exist and are not blank; the HUD display snapshot equals the service state at every checkpoint; controls (altered display, missing PNG, blank PNG) are each rejected",
      "recipe": "\"C:/Program Files/Python311/python.exe\" tools/run_level.py client/harness/runs/l1-home-base.json --out %TEMP%\\rw-l1-verify",
      "timeout": 900
    },
    {
      "id": "C6",
      "text": "Headless Godot 4.7.2 look audit of the home base environment and sun (R1): sky background with a PhysicalSkyMaterial, ambient and reflected light from the sky, filmic tone map, SSAO, SDFGI, glow and fog on with fog density at most 0.01, sun shadows on with angular distance above 0 (soft shadows); one control per setting turns it off or changes it and each raises its own finding",
      "recipe": "\"C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe\" --headless --path client --script res://harness/look_audit.gd -- --control",
      "timeout": 600
    },
    {
      "id": "C7",
      "text": "Mesh inventory (R2): every kit and equipment .glb is in its manifest with matching sha256 and triangle count derived from the file; kit and equipment primitives carry UVs; each equipment piece's size, read from the GLB position bounds, is within 10 percent of its recorded real class dimensions on every axis; every closed part of every equipment piece has its faces pointing outward (positive signed volume); controls (unlisted file, wrong hash, wrong triangle count, missing UVs, equipment swap, piece at half scale, inside-out part, equipment without UVs) are each caught R6: every equipment primitive's material is one of paint, white_paint, trim, glass, and each piece has at least two roles; controls (an unknown role, a piece with one role) each fail.",
      "recipe": "\"C:/Program Files/Python311/python.exe\" tools/check_kit.py --control",
      "timeout": 300
    },
    {
      "id": "C8",
      "text": "Filmed R4 photo run against the isolated test service: run file l1-photo.json creates the fictional business and is ACCEPTED by check_completion against the service attempt log; one checkpoint frame per named view (wide, office, dispatch, equipment-bay, drying-storage, vehicle-area, equipment-close, storage-close) exists at 1920x1080 and is not blank; every film frame decodes; the display snapshot equals the service state at every checkpoint; the film controls are each rejected",
      "recipe": "\"C:/Program Files/Python311/python.exe\" tools/run_level.py client/harness/runs/l1-photo.json --out %TEMP%/rw-r4-verify",
      "timeout": 600
    },
    {
      "id": "C9",
      "text": "The van is registered where the checkers read it: equipment-manifest.json lists van.glb, the file is on disk, and real-dimensions.json records its class size [1.950, 2.280, 5.915] m with a source. Checked by tools/check_r5.py (exit 1 on any gap; --control: four altered copies each fail). Placement is C4.",
      "recipe": "\"C:/Program Files/Python311/python.exe\" tools/check_r5.py",
      "timeout": 60
    }
  ]
}
Godot Engine v4.7.2.stable.official.ed1daf0bf - https://godotengine.org
Vulkan 1.4.303 - Forward+ - Using Device #0: NVIDIA - NVIDIA GeForce GTX 1050

Movie Maker mode enabled, recording movie in 1920�-1080 @ 30 FPS...
RUN STEP f=0 film window moved off-screen to x=5320
RUN STEP f=0 test service check start
RUN STEP f=7 test service check done
RUN STEP f=7 setup start
RUN STEP f=23 setup done
RUN STEP f=23 first refresh start
RUN STEP f=31 first refresh done
RUN STEP f=31 camera_ready start
RUN STEP f=98 camera_ready done
RUN STEP f=98 action 1: send start
RUN STEP f=106 action 1: send done
RUN STEP f=106 action 1: refresh start
RUN BEAT t=6188 f=108 drawn=108
RUN WINDOW mode=0 can_draw=true focused=false render_loop=true low_cpu=false pos=(5320, 0) no_focus=true
RUN STEP f=114 action 1: refresh done
RUN STEP f=114 capture wide: camera to wide
RUN STEP f=145 capture wide: refresh
RUN STEP f=153 capture wide: waiting for the frame to draw
RUN STEP f=153 capture wide: frame drawn
RUN STEP f=153 capture office: camera to office
RUN STEP f=184 capture office: refresh
RUN STEP f=192 capture office: waiting for the frame to draw
RUN STEP f=192 capture office: frame drawn
RUN STEP f=192 capture dispatch: camera to dispatch
RUN BEAT t=11216 f=204 drawn=204
RUN WINDOW mode=0 can_draw=true focused=false render_loop=true low_cpu=false pos=(5320, 0) no_focus=true
RUN STEP f=223 capture dispatch: refresh
RUN STEP f=231 capture dispatch: waiting for the frame to draw
RUN STEP f=231 capture dispatch: frame drawn
RUN STEP f=231 capture equipment-bay: camera to equipment-bay
RUN STEP f=262 capture equipment-bay: refresh
RUN STEP f=270 capture equipment-bay: waiting for the frame to draw
RUN STEP f=270 capture equipment-bay: frame drawn
RUN STEP f=270 capture drying-storage: camera to drying-storage
RUN BEAT t=16247 f=296 drawn=296
RUN WINDOW mode=0 can_draw=true focused=false render_loop=true low_cpu=false pos=(5320, 0) no_focus=true
RUN STEP f=301 capture drying-storage: refresh
RUN STEP f=309 capture drying-storage: waiting for the frame to draw
RUN STEP f=309 capture drying-storage: frame drawn
RUN STEP f=309 capture vehicle-area: camera to vehicle-area
RUN STEP f=340 capture vehicle-area: refresh
RUN STEP f=348 capture vehicle-area: waiting for the frame to draw
RUN STEP f=348 capture vehicle-area: frame drawn
RUN STEP f=348 capture equipment-close: camera to equipment-close
RUN STEP f=379 capture equipment-close: refresh
RUN BEAT t=21272 f=381 drawn=381
RUN WINDOW mode=0 can_draw=true focused=false render_loop=true low_cpu=false pos=(5320, 0) no_focus=true
RUN STEP f=387 capture equipment-close: waiting for the frame to draw
RUN STEP f=387 capture equipment-close: frame drawn
RUN STEP f=387 capture storage-close: camera to storage-close
RUN STEP f=418 capture storage-close: refresh
RUN STEP f=426 capture storage-close: waiting for the frame to draw
RUN STEP f=426 capture storage-close: frame drawn
--------------------------------------------------------------------------------
Done recording movie at path: C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\R6\run.avi
428 frames at 30 FPS (movie length: 00:00:14:08), recorded in 00:00:24 (58% of real-time speed).
CPU render time: 0.16 seconds (average: 0.37 ms/frame)
GPU render time: 6.26 seconds (average: 14.63 ms/frame)
Encoding time: 8.25 seconds (average: 19.28 ms/frame)
--------------------------------------------------------------------------------
{
  "client_commit": "6e0550f1a933983430905d3d9c514c962a5c3ef6",
  "client_tree_clean": true,
  "service_commit": "b21b932255ce41049cf503cf0b06f58804323dae",
  "service_tree_clean": true,
  "run": "l1-photo",
  "film": {
    "fps": 30,
    "resolution": "1920x1080",
    "note": "Movie Maker recording; record-keeping only, never a performance measure"
  },
  "client_exit": 0,
  "attempts_before": 0,
  "problems": [],
  "avi_frames": [
    428,
    428
  ],
  "avi_sha256": "a6ca8cccf70be2a087df32e9806e249cf40a3deafb0df210a0b074ac0ebd8253",
  "avi_bytes": 75817690,
  "checkpoints": {
    "wide": "checkpoints\\wide.png",
    "office": "checkpoints\\office.png",
    "dispatch": "checkpoints\\dispatch.png",
    "equipment-bay": "checkpoints\\equipment-bay.png",
    "drying-storage": "checkpoints\\drying-storage.png",
    "vehicle-area": "checkpoints\\vehicle-area.png",
    "equipment-close": "checkpoints\\equipment-close.png",
    "storage-close": "checkpoints\\storage-close.png"
  },
  "controls": {
    "display shows a business name the service never held": true,
    "display shows a stat value the service never held": true,
    "display shows a field the service does not hold": true,
    "checkpoint without a display snapshot": true,
    "missing checkpoint frame": true,
    "blank checkpoint frame": true,
    "checkpoint frame at the wrong resolution": true,
    "film truncated to its header": true,
    "film that is not an AVI": true,
    "film whose frame chunks hold no images": true,
    "film whose frame chunks hold bare JPEG markers": true,
    "film whose frames hold JPEG markers around padding": true,
    "film whose frames are hollow JPEG segments": true,
    "film whose frames are JPEGs at half the run resolution": true,
    "film whose frames decode but show no picture": true
  },
  "verdict": "PASS"
}
{"ok":true,"events":[{"id":"photo-create","expectedRevision":0,"type":"create-business","name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"}}],"audit":[],"attempts":[{"seq":1,"kind":"control","actor":null,"input":"briefing","control":"goto","outcome":"accepted","code":null,"reason":null,"status":200,"state":{"schemaVersion":1,"scenarioVersion":"capacity-pressure-v1","source":"simulation","role":"technician","stage":"briefing","revision":0,"warehouse":{"name":"Fictional training warehouse","availableCapacity":100},"consequence":null,"progression":{"reflections":0,"completedScenarios":0},"professionalEvidence":"not-assessed","business":null,"homeBase":null,"history":[]}},{"seq":2,"kind":"command","actor":"local-test-identity","input":{"address":{"country":"AU","line1":"12 Fictional Road","postcode":"4006","region":"QLD","suburb":"Fortitude Valley"},"expectedRevision":0,"id":"photo-create","name":"Fictional Restorers Pty Ltd","type":"create-business"},"control":null,"outcome":"accepted","code":null,"reason":null,"status":200,"state":{"schemaVersion":1,"scenarioVersion":"capacity-pressure-v1","source":"simulation","role":"technician","stage":"briefing","revision":1,"warehouse":{"name":"Fictional training warehouse","availableCapacity":100},"consequence":null,"progression":{"reflections":0,"completedScenarios":0},"professionalEvidence":"not-assessed","business":{"name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"},"currency":"AUD","timeZone":"Australia/Brisbane","stats":{"reputation":0,"businessCredits":0,"capability":0,"industryContribution":0}},"homeBase":{"areas":[{"id":"office","label":"Office"},{"id":"dispatch","label":"Dispatch"},{"id":"equipment-bay","label":"Equipment bay"},{"id":"vehicle-area","label":"Vehicle area"},{"id":"drying-storage","label":"Drying storage"}]},"history":[{"id":"photo-create","expectedRevision":0,"type":"create-business","name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"}}]}}],"state":{"schemaVersion":1,"scenarioVersion":"capacity-pressure-v1","source":"simulation","role":"technician","stage":"briefing","revision":1,"warehouse":{"name":"Fictional training warehouse","availableCapacity":100},"consequence":null,"progression":{"reflections":0,"completedScenarios":0},"professionalEvidence":"not-assessed","business":{"name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"},"currency":"AUD","timeZone":"Australia/Brisbane","stats":{"reputation":0,"businessCredits":0,"capability":0,"industryContribution":0}},"homeBase":{"areas":[{"id":"office","label":"Office"},{"id":"dispatch","label":"Dispatch"},{"id":"equipment-bay","label":"Equipment bay"},{"id":"vehicle-area","label":"Vehicle area"},{"id":"drying-storage","label":"Drying storage"}]},"history":[{"id":"photo-create","expectedRevision":0,"type":"create-business","name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"}}]}}
   **Expected:** Clear material separation and a more believable restoration yard.  
   **Actual:** White bodywork, dark tyres/windows and contrasting equipment trim are visible improvements. `vehicle-area` still shows a sharply faceted van with blank panels and opaque dark windows. `equipment-close` and `storage-close` show uniform paint, little wear or labelling, and dark trim that obscures grille detail. Repeating floor rings dominate every view. `office` and `dispatch` remain empty; `wide` exposes the grey surroundings and roofless model appearance. Elevated views and large floating labels still read as a diagram.

VERDICT: BLOCKED
REVIEWED-HEAD: 17ef69d48b0baf80680a5b675dcc175a16fedcf2
tokens used
96,479
1. **BLOCKING �?" An extra material pass escapes auditing (requirements 3�?"4).**  
   **Input:** Give `trim.tres` an embedded `ShaderMaterial` through `next_pass`, retaining its valid untextured ORMMaterial3D properties.  
   **Expected:** Reject the additional material outside the audited set.  
   **Actual, by source inspection:** [material_audit.gd:116](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/material_audit.gd:116>) checks the parent�?Ts type, textures, roughness and triplanar flag, but never checks `next_pass`. Its inventory only discovers `.tres` files. [scene_audit.gd:108](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/scene_audit.gd:108>) accepts that parent when it equals the disk material, allowing the embedded pass to render. Reject extra passes or audit their complete chain, with a negative control. This mutation was not executed.

2. **NOTE �?" Accepted role names can drift from the client mapping (requirement 3).**  
   **Input:** Remove `glass` from `ROLE_MATERIALS`, leaving the GLBs unchanged.  
   **Expected:** `check_kit` rejects the unmapped role.  
   **Actual, by source inspection:** [check_kit.py:53](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_kit.py:53>) validates an independent hardcoded tuple and would still accept `glass`. The current lists match, and the normal scene build would fail its audit because the override is missing. Cross-check the two lists; also reject an unmapped reference role explicitly instead of returning an empty expected material at `scene_audit.gd:263`.

3. **NOTE �?" Geometry requirements pass, with harmless wheel-cap retessellation (requirement 1).**  
   **Input:** Compare all equipment GLBs against `395c73b`.  
   **Expected:** Unique primitives named through their role materials; preserved dimensions, outward closed solids, metre UVs and counts except the windscreen.  
   **Actual:** Independent binary comparison confirms:

   | Prop | Roles and triangle counts | Total before ��' after |
   |---|---|---|
   | Air mover | paint 120; trim 424 | 544 ��' 544 |
   | Dehumidifier | paint 44; trim 548 | 592 ��' 592 |
   | Moisture meter | paint 44; trim 80; glass 12 | 136 ��' 136 |
   | Van | white_paint 64; trim 500; glass 36 | 588 ��' 600 |

   Assignments match the builder. Sizes, closedness, winding, normals and metre UVs pass; manifest hashes match. However, 44 existing wheel-cap triangles in each of the dehumidifier and van were retessellated at [build_equipment.py:192](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/build_equipment.py:192>). Their boundaries, areas and shapes remain identical. The literal claim that only the windscreen geometry changed needs this qualification.

4. **NOTE �?" Current painting passes; unknown roles retain their embedded material (requirement 2).**  
   **Input:** Build the current world, then consider an equipment surface named `chrome`.  
   **Expected:** Current equipment receives role materials and kit receives kind materials; unsupported roles are reported.  
   **Actual:** The scene audit passes for the current world. [home_base.gd:185](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/levels/l1_home_base/home_base.gd:185>) assigns the correct overrides. An unknown role logs an error and skips assigning an override; the surface still renders its embedded material. Both current checkers reject that state. This is guarded during verification, but runtime handling does not hide the unaudited surface.

5. **NOTE �?" Written material rules pass; appearance values remain largely unconstrained (requirement 4).**  
   **Input:** Audit the four committed role materials.  
   **Expected:** Untextured ORMMaterial3D, roughness within 0�?"1, triplanar disabled.  
   **Actual:** All four pass. Roughness is paint `0.55`, white paint `0.4`, trim `0.85`, glass `0.05`. [material_audit.gd:116](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/material_audit.gd:116>) does not enforce intended colours, metallic values or transparency. Those are appearance limitations; the additional-pass omission in finding 1 affects the audited-material guarantee.

6. **NOTE �?" Controls pass, with a mutation-test limitation (requirement 3).**  
   **Input:** Run all three permitted checkers with `--control`.  
   **Expected:** Reject wrong-role overrides, unaudited materials and root materials taking over an audited path.  
   **Actual:** All three exit `0` and report PASS. Both new scene controls produce �?ohas the wrong material�??; existing unaudited-material and path-takeover controls are caught. Removing each new Python role check **in memory** makes its corresponding control report MISSED and the checker return `1`. The scene controls at [scene_audit.gd:524](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/scene_audit.gd:524>) require that specific finding, so removing its check would fail them by inspection; this Godot mutation was not executed. Godot also emitted environment-related logging/certificate errors and dummy-renderer errors during controls, while reporting a clean aftermath and PASS.

7. **NOTE �?" Scope and recorded evidence support the intended change (requirement 5).**  
   **Input:** Compare against `395c73b` and inspect R6 receipts and the contract.  
   **Expected:** Only the described rendering, builder, checker, Node lookup, contract and documentation changes.  
   **Actual:** No rule, HUD, lighting or camera changes appear in the diff. Service receipts record unchanged commit `b21b932255ce41049cf503cf0b06f58804323dae`. Contract C1�?"C9 equal v14 verbatim. The recorded client commit has no `client` or `tools` differences from this head. Receipts show six assertions passed, matching service final state, eight 1920�-1080 checkpoints and 428 decoded film frames; the film hash matches. The fresh scene audit reports **104 meshes and 5,440 triangles**. No tracked files were changed during this review.

8. **NOTE �?" Material separation improves recognition, but realism gaps remain (requirement 6).**  
   **Input:** Open all eight R6 PNGs and their eight R5 counterparts.  
   **Expected:** Clear material separation and a more believable restoration yard.  
   **Actual:** White bodywork, dark tyres/windows and contrasting equipment trim are visible improvements. `vehicle-area` still shows a sharply faceted van with blank panels and opaque dark windows. `equipment-close` and `storage-close` show uniform paint, little wear or labelling, and dark trim that obscures grille detail. Repeating floor rings dominate every view. `office` and `dispatch` remain empty; `wide` exposes the grey surroundings and roofless model appearance. Elevated views and large floating labels still read as a diagram.

VERDICT: BLOCKED
REVIEWED-HEAD: 17ef69d48b0baf80680a5b675dcc175a16fedcf2

REVIEWED-HEAD: 17ef69d48b0baf80680a5b675dcc175a16fedcf2
M	.claude/done/ACTIVE.json
A	.claude/done/work/w_7711e1b7e40f/contract.json
A	.claude/done/work/w_7711e1b7e40f/lock.json
A	.claude/done/work/w_798795f7f981/contract.json
A	.claude/done/work/w_798795f7f981/lock.json
A	.claude/done/work/w_8abf17893a64/contract.json
A	.claude/done/work/w_8abf17893a64/lock.json
M	client/assets/equipment/air_mover.glb
M	client/assets/equipment/dehumidifier.glb
M	client/assets/equipment/equipment-manifest.json
M	client/assets/equipment/moisture_meter.glb
M	client/assets/equipment/van.glb
A	client/assets/materials/glass.tres
A	client/assets/materials/trim.tres
A	client/assets/materials/van_paint.tres
M	client/harness/material_audit.gd
M	client/harness/scene_audit.gd
M	client/levels/l1_home_base/home_base.gd
A	docs/checks/R6-REVIEW-PROMPT.md
A	docs/session-handoffs/handoff-20261018-1700.md
A	receipts/R6/checkpoints/dispatch.png
A	receipts/R6/checkpoints/drying-storage.png
A	receipts/R6/checkpoints/equipment-bay.png
A	receipts/R6/checkpoints/equipment-close.png
A	receipts/R6/checkpoints/office.png
A	receipts/R6/checkpoints/storage-close.png
A	receipts/R6/checkpoints/vehicle-area.png
A	receipts/R6/checkpoints/wide.png
A	receipts/R6/client-output.txt
A	receipts/R6/l1-photo.record.json
A	receipts/R6/l1-photo.service-evidence.json
A	receipts/R6/level-run.json
A	receipts/R6/round1-codex.md
A	receipts/check-report/codex.md
A	receipts/gate-receipts/check-report-acd40cb.json
A	receipts/gate-receipts/full-history-395c73b.json
M	receipts/phase4/bench-selftest.json
M	receipts/phase4/control/run-harness.json
M	receipts/phase4/export-check.json
M	receipts/phase4/phase4-check.json
M	receipts/phase4/phase4-check.txt
M	receipts/phase4/run-harness.json
A	receipts/push-full-history/codex.md
M	tools/build_equipment.py
M	tools/check_kit.py
M	tools/run_harness.py
diff --git a/tools/run_harness.py b/tools/run_harness.py
index 4631764..dcdbbe0 100644
--- a/tools/run_harness.py
+++ b/tools/run_harness.py
@@ -22,7 +22,9 @@ CLIENT = os.path.join(ROOT, "client")
 # Node installer put things (USERPROFILE survives the gate's environment filter).
 GODOT = shutil.which("godot_console") or os.path.join(os.environ.get("USERPROFILE", ""),
                                                         "AppData", "Local", "Microsoft", "WinGet", "Links", "godot_console.exe")
-NODE_DIR = "C:/Program Files/nodejs"
+# The Node installer's folder, or the link nvm-windows keeps pointing at its active version.
+NODE_DIR = next((d for d in ("C:/Program Files/nodejs", "C:/nvm/nodejs") if os.path.isfile(os.path.join(d, "node.exe"))),
+                "C:/Program Files/nodejs")
 GIT = shutil.which("git") or "C:/Program Files/Git/cmd/git.exe"
 
 

Name               
----               
dispatch.png       
drying-storage.png 
equipment-bay.png  
equipment-close.png
office.png         
storage-close.png  
vehicle-area.png   
wide.png           



 succeeded in 455ms:
ERROR: Failed to open log file for writing: C:\Users/DISAST~1/AppData/Local/Temp/r6-review-material.log
   at: rotate_file (core/io/logger.cpp:169)
Godot Engine v4.7.2.stable.official.ed1daf0bf - https://godotengine.org

checked res://assets/materials/concrete_floor.tres
checked res://assets/materials/beige_wall.tres
checked res://assets/materials/equipment_paint.tres (untextured)
checked res://assets/materials/van_paint.tres (untextured)
checked res://assets/materials/trim.tres (untextured)
checked res://assets/materials/glass.tres (untextured)
checked <control: good in-memory material>
FAIL: <control: ARM map in the albedo slot>: albedo slot holds res://assets/textures/beige_wall_001_arm_1k.jpg, expected res://assets/textures/beige_wall_001_diff_1k.jpg
checked <control: ARM map in the albedo slot>
control ARM map in the albedo slot: caught
FAIL: <control: normal mapping off>: normal mapping disabled
checked <control: normal mapping off>
control normal mapping off: caught
FAIL: <control: normal map from another asset>: normal slot holds res://assets/textures/anti_slip_concrete_nor_gl_1k.jpg, expected res://assets/textures/beige_wall_001_nor_gl_1k.jpg
checked <control: normal map from another asset>
control normal map from another asset: caught
FAIL: <control: wrong UV scale>: uv1_scale[0]=1.000000, expected 1/3.00 m = 0.333333
FAIL: <control: wrong UV scale>: uv1_scale[1]=1.000000, expected 1/3.00 m = 0.333333
FAIL: <control: wrong UV scale>: uv1_scale[2]=1.000000, expected 1/3.00 m = 0.333333
checked <control: wrong UV scale>
control wrong UV scale: caught
FAIL: <control: triplanar on>: triplanar on; kit UVs are authored in metres
checked <control: triplanar on>
control triplanar on: caught
FAIL: <control: tiling off>: texture_repeat off; tiling disabled
checked <control: tiling off>
control tiling off: caught
FAIL: <control: empty ORM slot>: orm slot is empty
checked <control: empty ORM slot>
control empty ORM slot: caught
FAIL: <control: normal_scale 0>: normal_scale 0.000000, expected 1 (the publisher's normal map as shipped)
checked <control: normal_scale 0>
control normal_scale 0: caught
checked <control: ShaderMaterial in next_pass>
control ShaderMaterial in next_pass: caught
FAIL: <control: ShaderMaterial in next_pass>: has a next_pass ShaderMaterial; extra render passes are not audited
FAIL: <control: untextured material with a texture>: untextured material has a texture in its slot 0
checked <control: untextured material with a texture> (untextured)
control untextured material with a texture: caught
FAIL: <control: trim with a ShaderMaterial in next_pass>: has a next_pass ShaderMaterial; extra render passes are not audited
checked <control: trim with a ShaderMaterial in next_pass> (untextured)
control trim with a ShaderMaterial in next_pass: caught
FAIL: <control: normal map Y inverted on import>: normal import process/normal_map_invert_y is true, expected false
control normal map Y inverted on import: caught
FAIL: <control: roughness channel remapped on import>: normal import process/channel_remap/green is 2, expected 1
control roughness channel remapped on import: caught
control mipmaps off on import: caught
FAIL: <control: mipmaps off on import>: normal import mipmaps/generate is false, expected true
MATERIAL AUDIT: PASS (6 materials)
ERROR: Failed to read the root certificate store.
   at: get_system_ca_certificates (platform/windows/os_windows.cpp:2582)

 succeeded in 5000ms:
ERROR: Failed to open log file for writing: C:\Users/DISAST~1/AppData/Local/Temp/r6-review-scene.log
   at: rotate_file (core/io/logger.cpp:169)
Godot Engine v4.7.2.stable.official.ed1daf0bf - https://godotengine.org

SCENE AUDIT: 104 meshes, 5440 triangles on screen (budget 150000)
FAIL: <control: placeholder cube>: @MeshInstance3D@290: mesh  is not from the audited kit or equipment files (placeholder?)
control placeholder cube: caught
FAIL: <control: CSG box in the world>: @CSGBox3D@387 renders with CSGBox3D, which the audit cannot check (only MeshInstance3D and Label3D may render)
control CSG box in the world: caught
FAIL: <control: MultiMesh of boxes in the world>: @MultiMeshInstance3D@484 renders with MultiMeshInstance3D, which the audit cannot check (only MeshInstance3D and Label3D may render)
control MultiMesh of boxes in the world: caught
FAIL: <control: audited floor arrays drawn as lines>: @MeshInstance3D@581: floor_2x2.glb surface 0 geometry does not match the audited file (placeholder carrying an audited path?)
control audited floor arrays drawn as lines: caught
FAIL: <control: floor with the wall material>: floor_2x2: floor_2x2.glb surface 0 has the wrong material res://assets/materials/beige_wall.tres, expected res://assets/materials/concrete_floor.tres
control floor with the wall material: caught
FAIL: <control: unaudited material on a wall>: wall_2: wall_2.glb surface 0 material  is not an audited material
control unaudited material on a wall: caught
FAIL: <control: no material on a post>: corner_post: corner_post.glb surface 0 material <none> is not an audited material
control no material on a post: caught
FAIL: <control: material_override on a floor>: floor_2x2: material_override or material_overlay is set (); only the audited surface materials may render
control material_override on a floor: caught
FAIL: <control: procedural mesh carrying an audited path>: @MeshInstance3D@1062: floor_2x2.glb surface 0 geometry does not match the audited file (placeholder carrying an audited path?)
FAIL: <control: procedural mesh carrying an audited path>: @MeshInstance3D@1062: floor_2x2.glb surface 0: UV edge 0.3333 != 1.0000 m (UVs not in metres)
control procedural mesh carrying an audited path: caught
FAIL: <control: kit instance scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
control kit instance scaled by two: caught
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: wall_2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: wall_2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: wall_2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: wall_2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: wall_door_2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: wall_2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: wall_door_2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: wall_2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: wall_door_2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: wall_2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: wall_2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: wall_door_2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: wall_2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: wall_2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: wall_2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: wall_door_2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: wall_2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: wall_2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: wall_door_2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: wall_2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: wall_2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: corner_post: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: corner_post: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: corner_post: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: corner_post: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: corner_post: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: corner_post: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: corner_post: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: corner_post: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: corner_post: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: air_mover: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: air_mover: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: dehumidifier: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: moisture_meter: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: dehumidifier: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: dehumidifier: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: air_mover: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: van: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: van drawn at x 17.285..29.115, z 1.250..5.150 is not inside the vehicle area x 8.0..16.0, z 0.0..4.0
FAIL: <control: World root scaled by two>: vehicle area floor cell [9, 1] is not drawn
FAIL: <control: World root scaled by two>: vehicle area floor cell [11, 1] is not drawn
FAIL: <control: World root scaled by two>: vehicle area floor cell [13, 1] is not drawn
FAIL: <control: World root scaled by two>: vehicle area floor cell [15, 1] is not drawn
FAIL: <control: World root scaled by two>: vehicle area floor cell [9, 3] is not drawn
FAIL: <control: World root scaled by two>: vehicle area floor cell [11, 3] is not drawn
FAIL: <control: World root scaled by two>: vehicle area floor cell [13, 3] is not drawn
FAIL: <control: World root scaled by two>: vehicle area floor cell [15, 3] is not drawn
control World root scaled by two: caught
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material does not equal the audited material on disk at res://assets/materials/concrete_floor.tres (took over the path?)
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
control ShaderMaterial that took over the audited floor path: caught
FAIL: <control: ShaderMaterial in the trim next_pass>: air_mover: air_mover.glb surface 1 material res://assets/materials/trim.tres has a next_pass; extra render passes are not audited
FAIL: <control: ShaderMaterial in the trim next_pass>: air_mover: air_mover.glb surface 1 material res://assets/materials/trim.tres has a next_pass; extra render passes are not audited
FAIL: <control: ShaderMaterial in the trim next_pass>: dehumidifier: dehumidifier.glb surface 1 material res://assets/materials/trim.tres has a next_pass; extra render passes are not audited
FAIL: <control: ShaderMaterial in the trim next_pass>: moisture_meter: moisture_meter.glb surface 1 material res://assets/materials/trim.tres has a next_pass; extra render passes are not audited
FAIL: <control: ShaderMaterial in the trim next_pass>: dehumidifier: dehumidifier.glb surface 1 material res://assets/materials/trim.tres has a next_pass; extra render passes are not audited
FAIL: <control: ShaderMaterial in the trim next_pass>: dehumidifier: dehumidifier.glb surface 1 material res://assets/materials/trim.tres has a next_pass; extra render passes are not audited
FAIL: <control: ShaderMaterial in the trim next_pass>: air_mover: air_mover.glb surface 1 material res://assets/materials/trim.tres has a next_pass; extra render passes are not audited
FAIL: <control: ShaderMaterial in the trim next_pass>: van: van.glb surface 1 material res://assets/materials/trim.tres has a next_pass; extra render passes are not audited
control ShaderMaterial in the trim next_pass: caught
FAIL: <control: office anchor removed>: area office missing
control office anchor removed: caught
FAIL: <control: kit mesh with no geometry>: corner_post: corner_post.glb has no geometry
FAIL: <control: kit mesh with no geometry>: corner_post: mesh  is not from the audited kit or equipment files (placeholder?)
FAIL: <control: kit mesh with no geometry>: corner_post: mesh  is not from the audited kit or equipment files (placeholder?)
FAIL: <control: kit mesh with no geometry>: corner_post: mesh  is not from the audited kit or equipment files (placeholder?)
FAIL: <control: kit mesh with no geometry>: corner_post: mesh  is not from the audited kit or equipment files (placeholder?)
FAIL: <control: kit mesh with no geometry>: corner_post: mesh  is not from the audited kit or equipment files (placeholder?)
FAIL: <control: kit mesh with no geometry>: corner_post: mesh  is not from the audited kit or equipment files (placeholder?)
FAIL: <control: kit mesh with no geometry>: corner_post: mesh  is not from the audited kit or equipment files (placeholder?)
FAIL: <control: kit mesh with no geometry>: corner_post: mesh  is not from the audited kit or equipment files (placeholder?)
control kit mesh with no geometry: caught
FAIL: <control: UVs at half scale>: UV edge 1.5000 != 3.0000 m (UVs not in metres)
control UVs at half scale: caught
FAIL: <control: equipment UVs at half scale>: dehumidifier: dehumidifier.glb surface 0 geometry does not match the audited file (placeholder carrying an audited path?)
FAIL: <control: equipment UVs at half scale>: dehumidifier: dehumidifier.glb surface 0: UV edge 0.0212 != 0.0424 m (UVs not in metres)
FAIL: <control: equipment UVs at half scale>: dehumidifier: dehumidifier.glb surface 1 geometry does not match the audited file (placeholder carrying an audited path?)
FAIL: <control: equipment UVs at half scale>: dehumidifier: dehumidifier.glb surface 1: UV edge 0.0070 != 0.0140 m (UVs not in metres)
FAIL: <control: equipment UVs at half scale>: dehumidifier: mesh  is not from the audited kit or equipment files (placeholder?)
FAIL: <control: equipment UVs at half scale>: dehumidifier: mesh  is not from the audited kit or equipment files (placeholder?)
control equipment UVs at half scale: caught
FAIL: <control: equipment at half size with metre UVs>: dehumidifier: dehumidifier.glb x size 0.305 m is not within 10% of the real 0.610 m
FAIL: <control: equipment at half size with metre UVs>: dehumidifier: dehumidifier.glb y size 0.515 m is not within 10% of the real 1.029 m
FAIL: <control: equipment at half size with metre UVs>: dehumidifier: dehumidifier.glb z size 0.285 m is not within 10% of the real 0.584 m
FAIL: <control: equipment at half size with metre UVs>: dehumidifier: dehumidifier.glb surface 0 geometry does not match the audited file (placeholder carrying an audited path?)
FAIL: <control: equipment at half size with metre UVs>: dehumidifier: dehumidifier.glb surface 1 geometry does not match the audited file (placeholder carrying an audited path?)
FAIL: <control: equipment at half size with metre UVs>: dehumidifier: mesh  is not from the audited kit or equipment files (placeholder?)
FAIL: <control: equipment at half size with metre UVs>: dehumidifier: mesh  is not from the audited kit or equipment files (placeholder?)
control equipment at half size with metre UVs: caught
FAIL: <control: dehumidifier trim painted with body paint>: dehumidifier: dehumidifier.glb surface 1 has the wrong material res://assets/materials/equipment_paint.tres, expected res://assets/materials/trim.tres
control dehumidifier trim painted with body paint: caught
FAIL: <control: van glass painted as trim>: van: van.glb surface 2 has the wrong material res://assets/materials/trim.tres, expected res://assets/materials/glass.tres
control van glass painted as trim: caught
FAIL: <control: van glass under a role home_base.gd does not map>: van: van.glb surface 2 has the wrong material res://assets/materials/glass.tres, expected <no material for role chrome>
control van glass under a role home_base.gd does not map: caught
FAIL: <control: van not drawn>: no van is drawn
control van not drawn: caught
FAIL: <control: apron not drawn>: apron has 4 drawn cells outside the areas, need 40
control apron not drawn: caught
FAIL: <control: van front past the vehicle area>: van drawn at x 10.243..16.158, z 0.625..2.575 is not inside the vehicle area x 8.0..16.0, z 0.0..4.0
control van front past the vehicle area: caught
FAIL: <control: van mesh hidden>: no van is drawn
control van mesh hidden: caught
FAIL: <control: van parent hidden>: no van is drawn
control van parent hidden: caught
FAIL: <control: apron hidden>: apron has 4 drawn cells outside the areas, need 40
ERROR: Parameter "material" is null.
   at: material_get_instance_shader_parameters (servers/rendering/dummy/storage/material_storage.cpp:264)
   GDScript backtrace (most recent call first):
       [0] _control (res://harness/scene_audit.gd:336)
       [1] _controls (res://harness/scene_audit.gd:596)
       [2] _init (res://harness/scene_audit.gd:60)
control apron hidden: caught
FAIL: <control: van on no render layer>: no van is drawn
control van on no render layer: caught
FAIL: <control: apron on no render layer>: apron has 4 drawn cells outside the areas, need 40
ERROR: Parameter "material" is null.
   at: material_get_instance_shader_parameters (servers/rendering/dummy/storage/material_storage.cpp:264)
   GDScript backtrace (most recent call first):
       [0] _control (res://harness/scene_audit.gd:336)
       [1] _controls (res://harness/scene_audit.gd:613)
       [2] _init (res://harness/scene_audit.gd:60)
control apron on no render layer: caught
FAIL: <control: apron stacked on one cell>: apron has 5 drawn cells outside the areas, need 40
ERROR: Parameter "material" is null.
   at: material_get_instance_shader_parameters (servers/rendering/dummy/storage/material_storage.cpp:264)
   GDScript backtrace (most recent call first):
       [0] _control (res://harness/scene_audit.gd:336)
       [1] _controls (res://harness/scene_audit.gd:621)
       [2] _init (res://harness/scene_audit.gd:60)
control apron stacked on one cell: caught
FAIL: <control: vehicle area floor removed>: vehicle area floor cell [9, 1] is not drawn
FAIL: <control: vehicle area floor removed>: vehicle area floor cell [11, 1] is not drawn
FAIL: <control: vehicle area floor removed>: vehicle area floor cell [13, 1] is not drawn
FAIL: <control: vehicle area floor removed>: vehicle area floor cell [15, 1] is not drawn
FAIL: <control: vehicle area floor removed>: vehicle area floor cell [9, 3] is not drawn
FAIL: <control: vehicle area floor removed>: vehicle area floor cell [11, 3] is not drawn
FAIL: <control: vehicle area floor removed>: vehicle area floor cell [13, 3] is not drawn
FAIL: <control: vehicle area floor removed>: vehicle area floor cell [15, 3] is not drawn
control vehicle area floor removed: caught
control aftermath after all controls: clean
SCENE AUDIT: PASS
ERROR: Failed to read the root certificate store.
   at: get_system_ca_certificates (platform/windows/os_windows.cpp:2582)

ERROR: Reconnecting... 2/5
ERROR: Reconnecting... 3/5
ERROR: Reconnecting... 4/5
ERROR: Reconnecting... 5/5
warning: Falling back from WebSockets to HTTPS transport. stream disconnected before completion: websocket closed by server before response.completed
codex
All three checkers pass with their controls enabled; the scene audit reports 104 meshes and 5,440 triangles. The original `next_pass` fix appears sound. I’m checking a separate gap: whether a role can point to a material that the material audit never visits.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$n=0; Get-Content -LiteralPath '"'client/harness/scene_audit.gd' | ForEach-Object { "'$n++; if ($n -ge 345) { '"'{0,4} {1}' -f "'$n,$_ } }; Get-Content -LiteralPath '"'.claude/done/work/w_798795f7f981/contract.json'; Get-Content -LiteralPath 'tools/run_harness.py'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 247ms:
 345 		if String(mi.mesh.resource_path).get_slice("::", 0).get_file() == file:
 346 			return mi
 347 	return null
 348 
 349 
 350 ## The index of the surface whose name in the .glb is `role` (R6). A missing role is itself a finding.
 351 func _surface_with_role(mi: MeshInstance3D, file: String, role: String) -> int:
 352 	for s in mi.mesh.get_surface_count():
 353 		if mi.mesh.surface_get_name(s) == role:
 354 			return s
 355 	_fail("control setup: %s has no surface named %s" % [file, role])
 356 	return 0
 357 
 358 
 359 func _controls(scene: RWHomeBase) -> void:
 360 	var w := scene.build_world()
 361 	var before := fails.size()
 362 	audit(w, "<control: untouched world>")
 363 	if fails.size() != before:
 364 		_fail("control baseline: the untouched world produced findings")
 365 	w.free()
 366 
 367 	w = scene.build_world()
 368 	var cube := MeshInstance3D.new()
 369 	cube.mesh = BoxMesh.new()
 370 	w.add_child(cube)
 371 	_control("placeholder cube", w, "not from the audited kit")
 372 
 373 	# Renderers that are not MeshInstance3D escaped the mesh walk entirely (round 3, finding 1).
 374 	w = scene.build_world()
 375 	w.add_child(CSGBox3D.new())
 376 	_control("CSG box in the world", w, "cannot check")
 377 
 378 	w = scene.build_world()
 379 	var mmi := MultiMeshInstance3D.new()
 380 	var mm := MultiMesh.new()
 381 	mm.transform_format = MultiMesh.TRANSFORM_3D
 382 	mm.mesh = BoxMesh.new()
 383 	mm.instance_count = 1
 384 	mmi.multimesh = mm
 385 	w.add_child(mmi)
 386 	_control("MultiMesh of boxes in the world", w, "cannot check")
 387 
 388 	# The audited floor arrays drawn as lines instead of triangles (round 3, note 6).
 389 	w = scene.build_world()
 390 	var lines := MeshInstance3D.new()
 391 	var lm := ArrayMesh.new()
 392 	lm.add_surface_from_arrays(Mesh.PRIMITIVE_LINES, _first(w, "floor_2x2.glb").mesh.surface_get_arrays(0))
 393 	lm.take_over_path(RWHomeBase.KIT + "floor_2x2.glb::lines")
 394 	lines.mesh = lm
 395 	lines.set_surface_override_material(0, load(RWHomeBase.MATERIALS["floor"]))
 396 	w.add_child(lines)
 397 	_control("audited floor arrays drawn as lines", w, "does not match the audited file")
 398 
 399 	w = scene.build_world()
 400 	var floor := _first(w, "floor_2x2.glb")
 401 	floor.set_surface_override_material(0, load(RWHomeBase.MATERIALS["wall"]))
 402 	_control("floor with the wall material", w, "wrong material")
 403 
 404 	w = scene.build_world()
 405 	_first(w, "wall_2.glb").set_surface_override_material(0, StandardMaterial3D.new())
 406 	_control("unaudited material on a wall", w, "not an audited material")
 407 
 408 	w = scene.build_world()
 409 	_first(w, "corner_post.glb").set_surface_override_material(0, null)
 410 	_control("no material on a post", w, "not an audited material")
 411 
 412 	w = scene.build_world()
 413 	_first(w, "floor_2x2.glb").material_override = StandardMaterial3D.new()
 414 	_control("material_override on a floor", w, "material_override")
 415 
 416 	# A procedural mesh with the floor material and an unused resource path under the audited file (round 1, finding 3).
 417 	w = scene.build_world()
 418 	var forged := MeshInstance3D.new()
 419 	var am := ArrayMesh.new()
 420 	am.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, BoxMesh.new().get_mesh_arrays())
 421 	am.take_over_path(RWHomeBase.KIT + "floor_2x2.glb::forged")
 422 	forged.mesh = am
 423 	forged.set_surface_override_material(0, load(RWHomeBase.MATERIALS["floor"]))
 424 	w.add_child(forged)
 425 	_control("procedural mesh carrying an audited path", w, "does not match the audited file")
 426 
 427 	w = scene.build_world()
 428 	_first(w, "floor_2x2.glb").scale = Vector3(2, 2, 2)
 429 	_control("kit instance scaled by two", w, "is scaled")
 430 
 431 	w = scene.build_world()
 432 	w.scale = Vector3(2, 2, 2)
 433 	_control("World root scaled by two", w, "is scaled")
 434 
 435 	# A ShaderMaterial that takes over the audited floor path (round 2, finding 1). take_over_path replaces the
 436 	# cached material, so the cache entry is reloaded from disk right after, before the next control builds a world.
 437 	w = scene.build_world()
 438 	var real_floor: Material = load(RWHomeBase.MATERIALS["floor"])
 439 	var forged_mat := ShaderMaterial.new()
 440 	forged_mat.take_over_path(RWHomeBase.MATERIALS["floor"])
 441 	_first(w, "floor_2x2.glb").set_surface_override_material(0, forged_mat)
 442 	_control("ShaderMaterial that took over the audited floor path", w, "does not equal the audited material on disk")
 443 	# Give the path back to the original object, so later worlds load the real floor (round 4, note 6), and prove it.
 444 	real_floor.take_over_path(RWHomeBase.MATERIALS["floor"])
 445 	w = scene.build_world()
 446 	var clean_from := fails.size()
 447 	audit(w, "<control aftermath: untouched world after the path takeover>")
 448 	w.free()
 449 	if fails.size() != clean_from:
 450 		_fail("control aftermath: the path takeover leaked into later worlds")
 451 
 452 	# An extra pass on the role material the scene draws (R6 review round 1, finding 1); cleared again before the next
 453 	# world, and the aftermath proves it.
 454 	var trim: Material = load(RWHomeBase.ROLE_MATERIALS["trim"])
 455 	trim.next_pass = ShaderMaterial.new()
 456 	_control("ShaderMaterial in the trim next_pass", scene.build_world(), "has a next_pass")
 457 	trim.next_pass = null
 458 	w = scene.build_world()
 459 	clean_from = fails.size()
 460 	audit(w, "<control aftermath: untouched world after the next_pass control>")
 461 	w.free()
 462 	if fails.size() != clean_from:
 463 		_fail("control aftermath: the next_pass control leaked into later worlds")
 464 
 465 	w = scene.build_world()
 466 	w.find_child("area_office", true, false).free()
 467 	_control("office anchor removed", w, "area office missing")
 468 
 469 	w = scene.build_world()
 470 	var post := _first(w, "corner_post.glb")
 471 	var post_real: Mesh = post.mesh
 472 	var post_path: String = post.mesh.resource_path
 473 	var empty := ArrayMesh.new()
 474 	empty.take_over_path(post_path)
 475 	post.mesh = empty
 476 	_control("kit mesh with no geometry", w, "has no geometry")
 477 	post_real.take_over_path(post_path)  # give the path back (review R2 round 2, note 8)
 478 
 479 	# UV scale regression inside a kit mesh (review A2 note 3): the same arrays with UVs at half scale.
 480 	w = scene.build_world()
 481 	var arrays := _first(w, "wall_2.glb").mesh.surface_get_arrays(0)
 482 	var scaled := PackedVector2Array()
 483 	for uv in arrays[Mesh.ARRAY_TEX_UV]:
 484 		scaled.append(uv * 0.5)
 485 	arrays[Mesh.ARRAY_TEX_UV] = scaled
 486 	var before2 := fails.size()
 487 	_check_uv(arrays, "<control: UVs at half scale>")
 488 	var hit := false
 489 	for i in range(before2, fails.size()):
 490 		if fails[i].contains("not in metres"):
 491 			hit = true
 492 	fails.resize(before2)
 493 	w.free()
 494 	if hit:
 495 		print("control UVs at half scale: caught")
 496 	else:
 497 		_fail("control not caught: UVs at half scale")
 498 
 499 	# R2: equipment carries metre UVs too. A dehumidifier mesh with half-scale UVs, under the audited path, must be
 500 	# refused by the audit itself; the real mesh gets its path back afterwards so nothing leaks into later controls.
 501 	w = scene.build_world()
 502 	var dh := _first(w, "dehumidifier.glb")
 503 	var dh_path: String = dh.mesh.resource_path
 504 	var dh_real: Mesh = dh.mesh
 505 	var fake := ArrayMesh.new()
 506 	for s in dh_real.get_surface_count():
 507 		var a := dh_real.surface_get_arrays(s)
 508 		var half := PackedVector2Array()
 509 		for uv in a[Mesh.ARRAY_TEX_UV]:
 510 			half.append(uv * 0.5)
 511 		a[Mesh.ARRAY_TEX_UV] = half
 512 		fake.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, a)
 513 	fake.take_over_path(dh_path)
 514 	dh.mesh = fake
 515 	for s in fake.get_surface_count():
 516 		dh.set_surface_override_material(s, load(RWHomeBase.MATERIALS["equipment"]))
 517 	_control("equipment UVs at half scale", w, "not in metres")
 518 	dh_real.take_over_path(dh_path)
 519 
 520 	# R2 round 1: a dehumidifier at half size with half-size UVs keeps metre UVs, so only the real-size check can see it.
 521 	w = scene.build_world()
 522 	dh = _first(w, "dehumidifier.glb")
 523 	dh_real = dh.mesh
 524 	var small := ArrayMesh.new()
 525 	for s in dh_real.get_surface_count():
 526 		var a := dh_real.surface_get_arrays(s)
 527 		var verts := PackedVector3Array()
 528 		for v in a[Mesh.ARRAY_VERTEX]:
 529 			verts.append(v * 0.5)
 530 		var uvs := PackedVector2Array()
 531 		for uv in a[Mesh.ARRAY_TEX_UV]:
 532 			uvs.append(uv * 0.5)
 533 		a[Mesh.ARRAY_VERTEX] = verts
 534 		a[Mesh.ARRAY_TEX_UV] = uvs
 535 		small.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, a)
 536 	small.take_over_path(dh_path)
 537 	dh.mesh = small
 538 	for s in small.get_surface_count():
 539 		dh.set_surface_override_material(s, load(RWHomeBase.MATERIALS["equipment"]))
 540 	_control("equipment at half size with metre UVs", w, "is not within")
 541 	dh_real.take_over_path(dh_path)
 542 
 543 	# R6: each equipment surface takes the material for its role; an audited material on the wrong role is refused.
 544 	w = scene.build_world()
 545 	var dh_body := _first(w, "dehumidifier.glb")
 546 	dh_body.set_surface_override_material(_surface_with_role(dh_body, "dehumidifier.glb", "trim"), load(RWHomeBase.ROLE_MATERIALS["paint"]))
 547 	_control("dehumidifier trim painted with body paint", w, "has the wrong material")
 548 
 549 	w = scene.build_world()
 550 	var van_body := _first(w, "van.glb")
 551 	van_body.set_surface_override_material(_surface_with_role(van_body, "van.glb", "glass"), load(RWHomeBase.ROLE_MATERIALS["trim"]))
 552 	_control("van glass painted as trim", w, "has the wrong material")
 553 
 554 	# A role the file names but home_base.gd does not map must not leave the surface free to take any audited material
 555 	# (R6 review round 1, note 2). The reference entry is renamed in memory and put back after the control.
 556 	w = scene.build_world()
 557 	var van_glass := _first(w, "van.glb")
 558 	var glass_hash := _arrays_hash(van_glass.mesh, _surface_with_role(van_glass, "van.glb", "glass"))
 559 	_reference["van.glb"][glass_hash] = "chrome"
 560 	_control("van glass under a role home_base.gd does not map", w, "no material for role chrome")
 561 	_reference["van.glb"][glass_hash] = "glass"
 562 
 563 	# R5 round 1, finding 1: the van and the apron must be drawn, and the van must stay inside the vehicle area.
 564 	w = scene.build_world()
 565 	var van := _first(w, "van.glb")
 566 	van.get_parent().remove_child(van)
 567 	van.free()
 568 	_control("van not drawn", w, "no van is drawn")
 569 
 570 	w = scene.build_world()
 571 	for mi: MeshInstance3D in RWHomeBase._meshes(w, []):
 572 		var c := (_world_xform(mi) * mi.mesh.get_aabb()).get_center()
 573 		if String(mi.mesh.resource_path).get_slice("::", 0).get_file() == "floor_2x2.glb" and (c.x < -0.5 or c.x > 16.5 or c.z > 6.5 or c.z < -0.5):
 574 			mi.get_parent().remove_child(mi)
 575 			mi.free()
 576 	_control("apron not drawn", w, "apron has")
 577 
 578 	w = scene.build_world()
 579 	(_first(w, "van.glb").get_parent() as Node3D).position.x += 1.6
 580 	_control("van front past the vehicle area", w, "is not inside the vehicle area")
 581 
 582 	# R5 round 2, finding 1: a hidden mesh, or a mesh under a hidden parent, is not drawn.
 583 	w = scene.build_world()
 584 	_first(w, "van.glb").visible = false
 585 	_control("van mesh hidden", w, "no van is drawn")
 586 
 587 	w = scene.build_world()
 588 	(_first(w, "van.glb").get_parent() as Node3D).visible = false
 589 	_control("van parent hidden", w, "no van is drawn")
 590 
 591 	w = scene.build_world()
 592 	for mi: MeshInstance3D in RWHomeBase._meshes(w, []):
 593 		var c := (_world_xform(mi) * mi.mesh.get_aabb()).get_center()
 594 		if String(mi.mesh.resource_path).get_slice("::", 0).get_file() == "floor_2x2.glb" and (c.x < -0.5 or c.x > 16.5 or c.z > 6.5 or c.z < -0.5):
 595 			(mi.get_parent() as Node3D).visible = false
 596 	_control("apron hidden", w, "apron has")
 597 
 598 	# R5 round 3, finding 1: a mesh on no render layer the cameras show is not drawn.
 599 	var cam := Camera3D.new()
 600 	if cam.cull_mask != CAMERA_MASK:
 601 		_fail("control: Camera3D default cull_mask is %d, scene audit assumes %d" % [cam.cull_mask, CAMERA_MASK])
 602 	cam.free()
 603 
 604 	w = scene.build_world()
 605 	_first(w, "van.glb").layers = 0
 606 	_control("van on no render layer", w, "no van is drawn")
 607 
 608 	w = scene.build_world()
 609 	for mi: MeshInstance3D in RWHomeBase._meshes(w, []):
 610 		var c := (_world_xform(mi) * mi.mesh.get_aabb()).get_center()
 611 		if String(mi.mesh.resource_path).get_slice("::", 0).get_file() == "floor_2x2.glb" and (c.x < -0.5 or c.x > 16.5 or c.z > 6.5 or c.z < -0.5):
 612 			mi.layers = 0
 613 	_control("apron on no render layer", w, "apron has")
 614 
 615 	# R5 round 2, note 5: slabs stacked on one cell count once; the vehicle-area floor itself must be drawn.
 616 	w = scene.build_world()
 617 	for mi: MeshInstance3D in RWHomeBase._meshes(w, []):
 618 		var c := (_world_xform(mi) * mi.mesh.get_aabb()).get_center()
 619 		if String(mi.mesh.resource_path).get_slice("::", 0).get_file() == "floor_2x2.glb" and (c.x < -0.5 or c.x > 16.5 or c.z > 6.5 or c.z < -0.5):
 620 			(mi.get_parent() as Node3D).position = Vector3(-1, 0, -1)
 621 	_control("apron stacked on one cell", w, "apron has")
 622 
 623 	w = scene.build_world()
 624 	for mi: MeshInstance3D in RWHomeBase._meshes(w, []):
 625 		var c := (_world_xform(mi) * mi.mesh.get_aabb()).get_center()
 626 		if String(mi.mesh.resource_path).get_slice("::", 0).get_file() == "floor_2x2.glb" and c.x > 8.5 and c.x < 15.5 and c.z > 0.5 and c.z < 3.5:
 627 			mi.get_parent().remove_child(mi)
 628 			mi.free()
 629 	_control("vehicle area floor removed", w, "vehicle area floor cell")
 630 
 631 	# After every control: an untouched world must be clean again, so no control leaked into the next (R2 round 2, note 8).
 632 	w = scene.build_world()
 633 	var before_end := fails.size()
 634 	audit(w, "<control aftermath: untouched world after all controls>")
 635 	w.free()
 636 	if fails.size() != before_end:
 637 		_fail("control aftermath: a control leaked into later worlds")
 638 	else:
 639 		print("control aftermath after all controls: clean")
{
  "schema": "done/1",
  "work_id": "w_798795f7f981",
  "version": 1,
  "supersedes": null,
  "goal": "R6 on rw/r6-wip. Replaces w_8abf17893a64 (v14), whose lock is bound to main@ and does not authorise rw/r6-wip. Goal and the 9 criteria C1-C9 are copied verbatim from v14. v14 goal: R6 surfaces by role on the L1 equipment (docs/REALISM-GROWTH-PLAN.md, R5 review note 8: the van is all yellow, tyres and windows included): tools/build_equipment.py gives every part a role (paint, white_paint, trim, glass) as its Blender material, so each .glb has one primitive per role; three new untextured audited materials (trim, glass, van paint); home_base.gd paints each surface by its role; the van gets white paint, black tyres and bumpers, and glass side windows and windscreen. Sizes and placements unchanged; triangle counts unchanged except the van's new windscreen panel (12 triangles). No download, no spend.",
  "created_at_utc": "2026-10-18T09:28:49Z",
  "identity_key": "rw/r6-wip@C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.git",
  "baseline_observed": {
    "head": "d1f1707be19350a9403a09c1090f4169540060c2",
    "branch": "rw/r6-wip",
    "dirty_count": 1
  },
  "criteria": [
    {
      "id": "C1",
      "text": "Service worktree D:/ug-wt-rw-service: vitest for restoration-world passes (scenario incl. create-business accept/refuse with reason, service owner-role check and attempt-log reason, schema parity) and the strict type check passes",
      "recipe": "\"C:/Program Files/Python311/python.exe\" tools/service_check.py",
      "timeout": 600
    },
    {
      "id": "C2",
      "text": "client/core/rw_types.gd equals a fresh generation from world.schema.json byte for byte (business, homeBase, country, currency, area and address-reason enums included)",
      "recipe": "\"C:/Program Files/Python311/python.exe\" tools/check_types.py",
      "timeout": 300
    },
    {
      "id": "C3",
      "text": "Headless Godot 4.7.2 material audit: every material under res://assets/materials audited (textured kit materials bound to canonical textures, 1024 px, uv1_scale = 1 / physical size, normal_scale 1, tiling on; untextured equipment paint has empty slots); single-defect controls each raise their own finding R6: the untextured list holds equipment paint, van paint, trim and glass; each passes the untextured checks.",
      "recipe": "\"C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe\" --headless --path client --script res://harness/material_audit.gd -- --control",
      "timeout": 600
    },
    {
      "id": "C4",
      "text": "Headless Godot 4.7.2 scene audit of the home base: every MeshInstance3D comes from an audited kit or equipment .glb (no primitive placeholder meshes), every surface carries the audited material for its kind, kit and equipment surfaces carry metre UVs (every triangle edge as long in UV as in metres), on-screen triangle total under 150000, five area labels present; single-defect controls each raise their own finding R5 (review R5 round 1): on the built scene a van is drawn with its drawn outline inside the vehicle area floor, and at least 40 apron floor slabs are drawn outside the five areas; controls (van not drawn, apron not drawn, van front past the vehicle area) are each caught. R6: an equipment surface's material comes from its role, read from the audited file's surface of the same geometry hash (not from the instance), so a trim surface painted with body paint, or glass painted as trim, fails; controls for both are caught.",
      "recipe": "\"C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe\" --headless --path client --script res://harness/scene_audit.gd -- --control",
      "timeout": 600
    },
    {
      "id": "C5",
      "text": "Filmed L1 run against the isolated test service: run file l1-home-base.json with 4 actions and the ACC-1a..NEG-1 assertions is ACCEPTED by check_completion against the service attempt log; run.avi has frames; checkpoint PNGs wide, office, equipment-bay exist and are not blank; the HUD display snapshot equals the service state at every checkpoint; controls (altered display, missing PNG, blank PNG) are each rejected",
      "recipe": "\"C:/Program Files/Python311/python.exe\" tools/run_level.py client/harness/runs/l1-home-base.json --out %TEMP%\\rw-l1-verify",
      "timeout": 900
    },
    {
      "id": "C6",
      "text": "Headless Godot 4.7.2 look audit of the home base environment and sun (R1): sky background with a PhysicalSkyMaterial, ambient and reflected light from the sky, filmic tone map, SSAO, SDFGI, glow and fog on with fog density at most 0.01, sun shadows on with angular distance above 0 (soft shadows); one control per setting turns it off or changes it and each raises its own finding",
      "recipe": "\"C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe\" --headless --path client --script res://harness/look_audit.gd -- --control",
      "timeout": 600
    },
    {
      "id": "C7",
      "text": "Mesh inventory (R2): every kit and equipment .glb is in its manifest with matching sha256 and triangle count derived from the file; kit and equipment primitives carry UVs; each equipment piece's size, read from the GLB position bounds, is within 10 percent of its recorded real class dimensions on every axis; every closed part of every equipment piece has its faces pointing outward (positive signed volume); controls (unlisted file, wrong hash, wrong triangle count, missing UVs, equipment swap, piece at half scale, inside-out part, equipment without UVs) are each caught R6: every equipment primitive's material is one of paint, white_paint, trim, glass, and each piece has at least two roles; controls (an unknown role, a piece with one role) each fail.",
      "recipe": "\"C:/Program Files/Python311/python.exe\" tools/check_kit.py --control",
      "timeout": 300
    },
    {
      "id": "C8",
      "text": "Filmed R4 photo run against the isolated test service: run file l1-photo.json creates the fictional business and is ACCEPTED by check_completion against the service attempt log; one checkpoint frame per named view (wide, office, dispatch, equipment-bay, drying-storage, vehicle-area, equipment-close, storage-close) exists at 1920x1080 and is not blank; every film frame decodes; the display snapshot equals the service state at every checkpoint; the film controls are each rejected",
      "recipe": "\"C:/Program Files/Python311/python.exe\" tools/run_level.py client/harness/runs/l1-photo.json --out %TEMP%/rw-r4-verify",
      "timeout": 600
    },
    {
      "id": "C9",
      "text": "The van is registered where the checkers read it: equipment-manifest.json lists van.glb, the file is on disk, and real-dimensions.json records its class size [1.950, 2.280, 5.915] m with a source. Checked by tools/check_r5.py (exit 1 on any gap; --control: four altered copies each fail). Placement is C4.",
      "recipe": "\"C:/Program Files/Python311/python.exe\" tools/check_r5.py",
      "timeout": 60
    }
  ]
}
"""Run scripted harness runs end to end and check each completion record.

For each run file: start the ISOLATED TEST service (loopback), run the debug client headless with the
run file, then accept or reject the completion record with check_completion.py.
Also runs one control: the same client pointed at a LIVE service must refuse to run (privileged controls
target the isolated test service only).

Usage: python tools/run_harness.py [--service-dir D:\\ug-wt-rw-service] [--out receipts/phase4] run1.json ...
"""
import argparse
import json
import os
import shutil
import subprocess
import sys
import time
import urllib.request

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CLIENT = os.path.join(ROOT, "client")
# The done gate runs recipes with a System32-only PATH and no APPDATA, so PATH lookups fall back to where WinGet and the
# Node installer put things (USERPROFILE survives the gate's environment filter).
GODOT = shutil.which("godot_console") or os.path.join(os.environ.get("USERPROFILE", ""),
                                                        "AppData", "Local", "Microsoft", "WinGet", "Links", "godot_console.exe")
# The Node installer's folder, or the link nvm-windows keeps pointing at its active version.
NODE_DIR = next((d for d in ("C:/Program Files/nodejs", "C:/nvm/nodejs") if os.path.isfile(os.path.join(d, "node.exe"))),
                "C:/Program Files/nodejs")
GIT = shutil.which("git") or "C:/Program Files/Git/cmd/git.exe"


def tool_env():
    """The environment for node-based tools (tsx.cmd, vitest.cmd, tsc.cmd call `node` by name): PATH gains the Node install
    directory when `node` is not already on it."""
    env = dict(os.environ)
    if shutil.which("node") is None and os.path.isfile(os.path.join(NODE_DIR, "node.exe")):
        env["PATH"] = env.get("PATH", "") + os.pathsep + NODE_DIR
    return env
sys.path.insert(0, os.path.join(ROOT, "tools"))
import check_completion  # noqa: E402


def start_service(service_dir, mode, port):
    web = os.path.join(service_dir, "apps", "web")
    tsx = os.path.join(web, "node_modules", ".bin", "tsx.cmd")
    proc = subprocess.Popen([tsx, "src/lib/restoration-world/service/serve.ts", "--mode", mode, "--port", str(port)],
                            cwd=web, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True, shell=False, env=tool_env())
    url = f"http://127.0.0.1:{port}"
    for _ in range(100):
        try:
            with urllib.request.urlopen(url + "/health", timeout=1) as r:
                health = json.load(r)
                if health.get("mode") == mode:
                    return proc, url
        except OSError:
            time.sleep(0.3)
    proc.kill()
    raise SystemExit(f"{mode} service did not start")


def stop(proc):
    subprocess.run(["taskkill", "/PID", str(proc.pid), "/T", "/F"], capture_output=True)


def fetch_evidence(url):
    with urllib.request.urlopen(url + "/test/evidence", timeout=5) as resp:
        return resp.read()


def run_client(run_file, record, service_url):
    args = [GODOT, "--headless", "--path", CLIENT, "--", f"--rw-run={run_file}", f"--rw-record={record}",
            f"--rw-test-service={service_url}"]
    return subprocess.run(args, capture_output=True, text=True, timeout=180)


def tree_clean(path):
    """True when nothing tracked or untracked differs from HEAD, receipts and the done-gate state aside. Recorded beside the
    commit hash so evidence names the code it was made from (review L1 round 1, finding 6)."""
    r = subprocess.run([GIT, "-C", path, "status", "--porcelain", "--untracked-files=all", "--", ".",
                        ":(exclude)receipts", ":(exclude).claude/done"], capture_output=True, text=True)
    return r.returncode == 0 and r.stdout.strip() == ""


def git_head(path):
    r = subprocess.run([GIT, "-C", path, "rev-parse", "HEAD"], capture_output=True, text=True)
    return r.stdout.strip()


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--service-dir", default=r"D:\ug-wt-rw-service")
    ap.add_argument("--out", default=os.path.join(ROOT, "receipts", "phase4"))
    ap.add_argument("runs", nargs="+")
    a = ap.parse_args()
    a.out = os.path.abspath(a.out)  # Godot resolves relative paths differently; always pass absolute ones.
    os.makedirs(a.out, exist_ok=True)
    summary = {"client_commit": git_head(ROOT), "service_commit": git_head(a.service_dir), "runs": {}}
    ok_all = True

    proc, url = start_service(a.service_dir, "test", 8788)
    try:
        for run_file in a.runs:
            run_file = os.path.abspath(run_file)
            name = os.path.splitext(os.path.basename(run_file))[0]
            record = os.path.join(a.out, f"{name}.record.json")
            if os.path.exists(record):
                os.remove(record)
            # The service is shared across runs, so note how many attempts it has logged BEFORE this client launches:
            # every attempt after that point belongs to this run and must be accounted for by the checker.
            attempts_before = len(json.loads(fetch_evidence(url))["attempts"])
            # Fresh service state per run comes from the run's own setup (goto), via ordinary commands.
            r = run_client(run_file, record, url)
            # Independent evidence, fetched by the harness (not the client) straight from the service.
            evidence = os.path.join(a.out, f"{name}.service-evidence.json")
            with open(evidence, "wb") as f:
                f.write(fetch_evidence(url))
            problems = (check_completion.check(run_file, record, evidence, r.returncode, attempts_before=attempts_before)
                        if os.path.exists(record) else ["no record written"])
            accepted = not problems
            ok_all &= accepted
            summary["runs"][name] = {"client_exit": r.returncode, "accepted": accepted, "attempts_before": attempts_before,
                                     "problems": problems}
            print(("ACCEPTED " if accepted else "REJECTED ") + name, problems or "")
    finally:
        stop(proc)

    # Control: a live service must be refused by the debug client (exit 2, error recorded).
    proc, url = start_service(a.service_dir, "live", 8789)
    try:
        record = os.path.join(a.out, "control-live-service.record.json")
        r = run_client(os.path.abspath(a.runs[0]), record, url)
        rec = json.load(open(record, encoding="utf-8")) if os.path.exists(record) else {}
        refused = r.returncode == 2 and "not the isolated test service" in str(rec.get("error", ""))
        ok_all &= refused
        summary["control_live_service_refused"] = refused
        print(("PASS " if refused else "FAIL ") + "control: debug client refuses to run against a live service")
    finally:
        stop(proc)

    summary["verdict"] = "PASS" if ok_all else "FAIL"
    with open(os.path.join(a.out, "run-harness.json"), "w", encoding="utf-8") as f:
        json.dump(summary, f, indent=2)
    print("RUN HARNESS:", summary["verdict"])
    return 0 if ok_all else 1


if __name__ == "__main__":
    sys.exit(main())

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
from pathlib import Path
import subprocess, json, re, hashlib
exe=r'C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe'
for script in ['scene_audit','material_audit']:
    r=subprocess.run([exe,'--headless','--path','client','--log-file','nul','--script','res://harness/'+script+'.gd','--','--control'],capture_output=True,text=True)
    lines=(r.stdout+'\\n'+r.stderr).splitlines()
    keep=[s for s in lines if s.startswith('control ') or s.startswith('SCENE AUDIT') or s.startswith('MATERIAL AUDIT') or ('control not caught' in s) or s.startswith('ERROR:')]
    print(script,'EXIT',r.returncode,'CONTROLS',sum(s.startswith('control ') and s.endswith(': caught') for s in lines))
    print('\\n'.join(keep))
rec=json.loads(Path('receipts/R6/l1-photo.record.json').read_text())
print('RECORD',json.dumps(rec,indent=2))
run=json.loads(Path('receipts/R6/level-run.json').read_text())
raw=Path('receipts/R6/run.avi').read_bytes()
print('AVI_HASH_MATCH',hashlib.sha256(raw).hexdigest()==run['avi_sha256'],'BYTES',len(raw))
print('EVIDENCE_CODE_DIFF_FROM_FILMED',subprocess.run(['git','diff','--stat',run['client_commit'],'HEAD','--','client','tools'],capture_output=True,text=True).stdout)
print('DOC_DIFF',subprocess.run(['git','diff','8ddb6cd','--','docs'],capture_output=True,text=True).stdout)
'@ | python -B -" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 5105ms:
scene_audit EXIT 0 CONTROLS 31
SCENE AUDIT: 104 meshes, 5440 triangles on screen (budget 150000)
control placeholder cube: caught
control CSG box in the world: caught
control MultiMesh of boxes in the world: caught
control audited floor arrays drawn as lines: caught
control floor with the wall material: caught
control unaudited material on a wall: caught
control no material on a post: caught
control material_override on a floor: caught
control procedural mesh carrying an audited path: caught
control kit instance scaled by two: caught
control World root scaled by two: caught
control ShaderMaterial that took over the audited floor path: caught
control ShaderMaterial in the trim next_pass: caught
control office anchor removed: caught
control kit mesh with no geometry: caught
control UVs at half scale: caught
control equipment UVs at half scale: caught
control equipment at half size with metre UVs: caught
control dehumidifier trim painted with body paint: caught
control van glass painted as trim: caught
control van glass under a role home_base.gd does not map: caught
control van not drawn: caught
control apron not drawn: caught
control van front past the vehicle area: caught
control van mesh hidden: caught
control van parent hidden: caught
control apron hidden: caught
control van on no render layer: caught
control apron on no render layer: caught
control apron stacked on one cell: caught
control vehicle area floor removed: caught
control aftermath after all controls: clean
SCENE AUDIT: PASS
ERROR: Failed to open log file for writing: nul
ERROR: Parameter "material" is null.
ERROR: Parameter "material" is null.
ERROR: Parameter "material" is null.
ERROR: Failed to read the root certificate store.
material_audit EXIT 0 CONTROLS 14
control ARM map in the albedo slot: caught
control normal mapping off: caught
control normal map from another asset: caught
control wrong UV scale: caught
control triplanar on: caught
control tiling off: caught
control empty ORM slot: caught
control normal_scale 0: caught
control ShaderMaterial in next_pass: caught
control untextured material with a texture: caught
control trim with a ShaderMaterial in next_pass: caught
control normal map Y inverted on import: caught
control roughness channel remapped on import: caught
control mipmaps off on import: caught
MATERIAL AUDIT: PASS (6 materials)
ERROR: Failed to open log file for writing: nul
ERROR: Failed to read the root certificate store.
RECORD {
  "actions_run": 1,
  "assertions_passed": 6,
  "assertions_run": 6,
  "checkpoints_hit": [
    "wide",
    "office",
    "dispatch",
    "equipment-bay",
    "drying-storage",
    "vehicle-area",
    "equipment-close",
    "storage-close"
  ],
  "commands_sent": [
    {
      "address": {
        "country": "AU",
        "line1": "12 Fictional Road",
        "postcode": "4006",
        "region": "QLD",
        "suburb": "Fortitude Valley"
      },
      "expectedRevision": 0.0,
      "id": "photo-create",
      "name": "Fictional Restorers Pty Ltd",
      "type": "create-business"
    }
  ],
  "debug_build": true,
  "display": {
    "dispatch": {
      "address": "12 Fictional Road, Fortitude Valley QLD 4006, AU",
      "area_labels": {
        "dispatch": "Dispatch",
        "drying-storage": "Drying storage",
        "equipment-bay": "Equipment bay",
        "office": "Office",
        "vehicle-area": "Vehicle area"
      },
      "business_name": "Fictional Restorers Pty Ltd",
      "currency": "AUD",
      "nav": [
        "Home Base",
        "Missions",
        "Training",
        "Business",
        "Community",
        "Opportunities"
      ],
      "revision": "1",
      "stage": "briefing",
      "stats": {
        "Business Credits": "0",
        "Capability": "0",
        "Industry Contribution": "0",
        "Reputation": "0"
      },
      "time_zone": "Australia/Brisbane"
    },
    "drying-storage": {
      "address": "12 Fictional Road, Fortitude Valley QLD 4006, AU",
      "area_labels": {
        "dispatch": "Dispatch",
        "drying-storage": "Drying storage",
        "equipment-bay": "Equipment bay",
        "office": "Office",
        "vehicle-area": "Vehicle area"
      },
      "business_name": "Fictional Restorers Pty Ltd",
      "currency": "AUD",
      "nav": [
        "Home Base",
        "Missions",
        "Training",
        "Business",
        "Community",
        "Opportunities"
      ],
      "revision": "1",
      "stage": "briefing",
      "stats": {
        "Business Credits": "0",
        "Capability": "0",
        "Industry Contribution": "0",
        "Reputation": "0"
      },
      "time_zone": "Australia/Brisbane"
    },
    "equipment-bay": {
      "address": "12 Fictional Road, Fortitude Valley QLD 4006, AU",
      "area_labels": {
        "dispatch": "Dispatch",
        "drying-storage": "Drying storage",
        "equipment-bay": "Equipment bay",
        "office": "Office",
        "vehicle-area": "Vehicle area"
      },
      "business_name": "Fictional Restorers Pty Ltd",
      "currency": "AUD",
      "nav": [
        "Home Base",
        "Missions",
        "Training",
        "Business",
        "Community",
        "Opportunities"
      ],
      "revision": "1",
      "stage": "briefing",
      "stats": {
        "Business Credits": "0",
        "Capability": "0",
        "Industry Contribution": "0",
        "Reputation": "0"
      },
      "time_zone": "Australia/Brisbane"
    },
    "equipment-close": {
      "address": "12 Fictional Road, Fortitude Valley QLD 4006, AU",
      "area_labels": {
        "dispatch": "Dispatch",
        "drying-storage": "Drying storage",
        "equipment-bay": "Equipment bay",
        "office": "Office",
        "vehicle-area": "Vehicle area"
      },
      "business_name": "Fictional Restorers Pty Ltd",
      "currency": "AUD",
      "nav": [
        "Home Base",
        "Missions",
        "Training",
        "Business",
        "Community",
        "Opportunities"
      ],
      "revision": "1",
      "stage": "briefing",
      "stats": {
        "Business Credits": "0",
        "Capability": "0",
        "Industry Contribution": "0",
        "Reputation": "0"
      },
      "time_zone": "Australia/Brisbane"
    },
    "office": {
      "address": "12 Fictional Road, Fortitude Valley QLD 4006, AU",
      "area_labels": {
        "dispatch": "Dispatch",
        "drying-storage": "Drying storage",
        "equipment-bay": "Equipment bay",
        "office": "Office",
        "vehicle-area": "Vehicle area"
      },
      "business_name": "Fictional Restorers Pty Ltd",
      "currency": "AUD",
      "nav": [
        "Home Base",
        "Missions",
        "Training",
        "Business",
        "Community",
        "Opportunities"
      ],
      "revision": "1",
      "stage": "briefing",
      "stats": {
        "Business Credits": "0",
        "Capability": "0",
        "Industry Contribution": "0",
        "Reputation": "0"
      },
      "time_zone": "Australia/Brisbane"
    },
    "storage-close": {
      "address": "12 Fictional Road, Fortitude Valley QLD 4006, AU",
      "area_labels": {
        "dispatch": "Dispatch",
        "drying-storage": "Drying storage",
        "equipment-bay": "Equipment bay",
        "office": "Office",
        "vehicle-area": "Vehicle area"
      },
      "business_name": "Fictional Restorers Pty Ltd",
      "currency": "AUD",
      "nav": [
        "Home Base",
        "Missions",
        "Training",
        "Business",
        "Community",
        "Opportunities"
      ],
      "revision": "1",
      "stage": "briefing",
      "stats": {
        "Business Credits": "0",
        "Capability": "0",
        "Industry Contribution": "0",
        "Reputation": "0"
      },
      "time_zone": "Australia/Brisbane"
    },
    "vehicle-area": {
      "address": "12 Fictional Road, Fortitude Valley QLD 4006, AU",
      "area_labels": {
        "dispatch": "Dispatch",
        "drying-storage": "Drying storage",
        "equipment-bay": "Equipment bay",
        "office": "Office",
        "vehicle-area": "Vehicle area"
      },
      "business_name": "Fictional Restorers Pty Ltd",
      "currency": "AUD",
      "nav": [
        "Home Base",
        "Missions",
        "Training",
        "Business",
        "Community",
        "Opportunities"
      ],
      "revision": "1",
      "stage": "briefing",
      "stats": {
        "Business Credits": "0",
        "Capability": "0",
        "Industry Contribution": "0",
        "Reputation": "0"
      },
      "time_zone": "Australia/Brisbane"
    },
    "wide": {
      "address": "12 Fictional Road, Fortitude Valley QLD 4006, AU",
      "area_labels": {
        "dispatch": "Dispatch",
        "drying-storage": "Drying storage",
        "equipment-bay": "Equipment bay",
        "office": "Office",
        "vehicle-area": "Vehicle area"
      },
      "business_name": "Fictional Restorers Pty Ltd",
      "currency": "AUD",
      "nav": [
        "Home Base",
        "Missions",
        "Training",
        "Business",
        "Community",
        "Opportunities"
      ],
      "revision": "1",
      "stage": "briefing",
      "stats": {
        "Business Credits": "0",
        "Capability": "0",
        "Industry Contribution": "0",
        "Reputation": "0"
      },
      "time_zone": "Australia/Brisbane"
    }
  },
  "final_state": {
    "business": {
      "address": {
        "country": "AU",
        "line1": "12 Fictional Road",
        "postcode": "4006",
        "region": "QLD",
        "suburb": "Fortitude Valley"
      },
      "currency": "AUD",
      "name": "Fictional Restorers Pty Ltd",
      "stats": {
        "businessCredits": 0.0,
        "capability": 0.0,
        "industryContribution": 0.0,
        "reputation": 0.0
      },
      "timeZone": "Australia/Brisbane"
    },
    "consequence": null,
    "history": [
      {
        "address": {
          "country": "AU",
          "line1": "12 Fictional Road",
          "postcode": "4006",
          "region": "QLD",
          "suburb": "Fortitude Valley"
        },
        "expectedRevision": 0.0,
        "id": "photo-create",
        "name": "Fictional Restorers Pty Ltd",
        "type": "create-business"
      }
    ],
    "homeBase": {
      "areas": [
        {
          "id": "office",
          "label": "Office"
        },
        {
          "id": "dispatch",
          "label": "Dispatch"
        },
        {
          "id": "equipment-bay",
          "label": "Equipment bay"
        },
        {
          "id": "vehicle-area",
          "label": "Vehicle area"
        },
        {
          "id": "drying-storage",
          "label": "Drying storage"
        }
      ]
    },
    "professionalEvidence": "not-assessed",
    "progression": {
      "completedScenarios": 0.0,
      "reflections": 0.0
    },
    "revision": 1.0,
    "role": "technician",
    "scenarioVersion": "capacity-pressure-v1",
    "schemaVersion": 1.0,
    "source": "simulation",
    "stage": "briefing",
    "warehouse": {
      "availableCapacity": 100.0,
      "name": "Fictional training warehouse"
    }
  },
  "godot_version": "4.7.2-stable (official)",
  "responses": [
    {
      "code": "",
      "reason": "",
      "replayed": false,
      "status": 200
    }
  ],
  "results": [
    {
      "actual": null,
      "assertion": {
        "after_action": 0.0,
        "equals": null,
        "path": "business"
      },
      "passed": true
    },
    {
      "actual": 200,
      "assertion": {
        "after_action": 1.0,
        "equals": 200.0,
        "response": "status"
      },
      "passed": true
    },
    {
      "actual": "Fictional Restorers Pty Ltd",
      "assertion": {
        "after_action": 1.0,
        "equals": "Fictional Restorers Pty Ltd",
        "path": "business.name"
      },
      "passed": true
    },
    {
      "actual": [
        {
          "id": "office",
          "label": "Office"
        },
        {
          "id": "dispatch",
          "label": "Dispatch"
        },
        {
          "id": "equipment-bay",
          "label": "Equipment bay"
        },
        {
          "id": "vehicle-area",
          "label": "Vehicle area"
        },
        {
          "id": "drying-storage",
          "label": "Drying storage"
        }
      ],
      "assertion": {
        "after_action": 1.0,
        "equals": [
          {
            "id": "office",
            "label": "Office"
          },
          {
            "id": "dispatch",
            "label": "Dispatch"
          },
          {
            "id": "equipment-bay",
            "label": "Equipment bay"
          },
          {
            "id": "vehicle-area",
            "label": "Vehicle area"
          },
          {
            "id": "drying-storage",
            "label": "Drying storage"
          }
        ],
        "path": "homeBase.areas"
      },
      "passed": true
    },
    {
      "actual": 1.0,
      "assertion": {
        "after_action": 1.0,
        "equals": 1.0,
        "path": "revision"
      },
      "passed": true
    },
    {
      "actual": "simulation",
      "assertion": {
        "after_action": 1.0,
        "equals": "simulation",
        "path": "source"
      },
      "passed": true
    }
  ],
  "run_file_sha256": "773ba2c13e9ac48f290c40527d2039b289917813d99b1ddf26dfa50d79ff4b39",
  "run_id": "l1-photo",
  "states": [
    {
      "business": null,
      "consequence": null,
      "history": [],
      "homeBase": null,
      "professionalEvidence": "not-assessed",
      "progression": {
        "completedScenarios": 0.0,
        "reflections": 0.0
      },
      "revision": 0.0,
      "role": "technician",
      "scenarioVersion": "capacity-pressure-v1",
      "schemaVersion": 1.0,
      "source": "simulation",
      "stage": "briefing",
      "warehouse": {
        "availableCapacity": 100.0,
        "name": "Fictional training warehouse"
      }
    },
    {
      "business": {
        "address": {
          "country": "AU",
          "line1": "12 Fictional Road",
          "postcode": "4006",
          "region": "QLD",
          "suburb": "Fortitude Valley"
        },
        "currency": "AUD",
        "name": "Fictional Restorers Pty Ltd",
        "stats": {
          "businessCredits": 0.0,
          "capability": 0.0,
          "industryContribution": 0.0,
          "reputation": 0.0
        },
        "timeZone": "Australia/Brisbane"
      },
      "consequence": null,
      "history": [
        {
          "address": {
            "country": "AU",
            "line1": "12 Fictional Road",
            "postcode": "4006",
            "region": "QLD",
            "suburb": "Fortitude Valley"
          },
          "expectedRevision": 0.0,
          "id": "photo-create",
          "name": "Fictional Restorers Pty Ltd",
          "type": "create-business"
        }
      ],
      "homeBase": {
        "areas": [
          {
            "id": "office",
            "label": "Office"
          },
          {
            "id": "dispatch",
            "label": "Dispatch"
          },
          {
            "id": "equipment-bay",
            "label": "Equipment bay"
          },
          {
            "id": "vehicle-area",
            "label": "Vehicle area"
          },
          {
            "id": "drying-storage",
            "label": "Drying storage"
          }
        ]
      },
      "professionalEvidence": "not-assessed",
      "progression": {
        "completedScenarios": 0.0,
        "reflections": 0.0
      },
      "revision": 1.0,
      "role": "technician",
      "scenarioVersion": "capacity-pressure-v1",
      "schemaVersion": 1.0,
      "source": "simulation",
      "stage": "briefing",
      "warehouse": {
        "availableCapacity": 100.0,
        "name": "Fictional training warehouse"
      }
    }
  ]
}
AVI_HASH_MATCH True BYTES 75817690
EVIDENCE_CODE_DIFF_FROM_FILMED 
DOC_DIFF diff --git a/docs/checks/R6-REVIEW-PROMPT.md b/docs/checks/R6-REVIEW-PROMPT.md
index ead442c..fffb306 100644
--- a/docs/checks/R6-REVIEW-PROMPT.md
+++ b/docs/checks/R6-REVIEW-PROMPT.md
@@ -16,7 +16,14 @@ What changed (compare with 395c73b, the R5 handoff commit: `git diff 395c73b --
 - tools/run_harness.py: NODE_DIR is the Node installer folder or, when that folder has no node.exe, the nvm-windows link C:/nvm/nodejs (the installer folder is gone on this machine, so the done gate's bare PATH could not find node and C1, C2, C5 and C8 failed on 11b4d9f).
 - Evidence: receipts/R6/ (photo run, level-run.json, record, service evidence, checkpoints/*.png); receipts/phase4/; done-gate verify PASS on 3a5a183 (C1 to C9, all exit 0).
 
-Read only: docs/REALISM-GROWTH-PLAN.md, docs/HANDOFF.md (top section), tools/build_equipment.py, tools/check_kit.py, tools/run_harness.py, client/levels/l1_home_base/home_base.gd, client/harness/scene_audit.gd, client/harness/material_audit.gd, client/assets/materials/*.tres, client/assets/equipment/*.json, .claude/done/work/w_798795f7f981/contract.json, receipts/R6/* (open every PNG), receipts/R5/checkpoints/*.png (before). You may run the checkers read-only, writing only into a temporary directory: `python tools/check_kit.py --control`, and the Godot audits `--headless --path client --script res://harness/scene_audit.gd -- --control` and `res://harness/material_audit.gd -- --control`. Godot: C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe. Do not change tracked files.
+Round 2. Round 1 (receipts/R6/round1-codex.md, reviewed head 17ef69d) was BLOCKED by finding 1: a ShaderMaterial embedded in trim.tres through next_pass passed every check. Changes since 8ddb6cd (`git diff 8ddb6cd -- client tools docs`):
+- client/harness/material_audit.gd: every audited material, textured or untextured, fails if next_pass is set ("has a next_pass"). Controls: a textured material with a ShaderMaterial in next_pass; trim.tres loaded from disk (cache ignored) with a ShaderMaterial in next_pass.
+- client/harness/scene_audit.gd: a drawn surface whose material has a next_pass fails ("has a next_pass"); control: the trim material the scene draws given a ShaderMaterial next_pass, cleared after, with an aftermath audit of an untouched world. Note 2: an equipment surface whose role the file names but ROLE_MATERIALS does not map now expects "<no material for role X>", so it fails as the wrong material instead of accepting any audited material; control: the van glass surface renamed to role chrome in the reference.
+- tools/check_kit.py: ROLES must equal the keys of ROLE_MATERIALS read from home_base.gd; control: home_base.gd text with the trim entry removed.
+- Each new control was shown to fail with its check removed (four mutants, each exit 1 with "control not caught"/"MISSED"; files restored byte for byte). Receipts and done-gate verify are re-made on the fix commit.
+For round 2, also say whether finding 1 and note 2 are resolved, and whether any other way remains for an extra pass or an unaudited material to render on an audited surface.
+
+Read only: docs/REALISM-GROWTH-PLAN.md, docs/HANDOFF.md (top section), tools/build_equipment.py, tools/check_kit.py, tools/run_harness.py, client/levels/l1_home_base/home_base.gd, client/harness/scene_audit.gd, client/harness/material_audit.gd, client/assets/materials/*.tres, client/assets/equipment/*.json, .claude/done/work/w_798795f7f981/contract.json, receipts/R6/* (open every PNG; round1-codex.md is the previous review), receipts/R5/checkpoints/*.png (before). You may run the checkers read-only, writing only into a temporary directory: `python tools/check_kit.py --control`, and the Godot audits `--headless --path client --script res://harness/scene_audit.gd -- --control` and `res://harness/material_audit.gd -- --control`. Godot: C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe. Do not change tracked files.
 
 Check each requirement and say whether the evidence supports it:
 1. Roles in the files: does each .glb have one primitive per role, named through its glTF material, with the roles the builder assigns? Did the rebuild change any geometry other than the roles and the van windscreen (sizes, closed solids, outward winding, metre UVs, triangle counts)?


exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
from pathlib import Path
import json, hashlib, struct, io, re, importlib.util
from PIL import Image
p=Path('tools/check_kit.py')
spec=importlib.util.spec_from_file_location('r6kit',p)
m=importlib.util.module_from_spec(spec); spec.loader.exec_module(m)
source=Path('client/levels/l1_home_base/home_base.gd').read_text()
changed=source.replace('\"trim\": \"res://assets/materials/trim.tres\"','\"trim\": \"res://assets/equipment/unaudited.tres\"',1)
print('UNAUDITED_MAPPING_VALUE_CHANGED',changed"'!=source,'"'ROLE_MAP_FINDINGS',m.role_map_problems(changed))
record=json.loads(Path('receipts/R6/l1-photo.record.json').read_text())
evidence=json.loads(Path('receipts/R6/l1-photo.service-evidence.json').read_text())
print('RECORD_EQUALS_SERVICE_FINAL',record['final_state']==evidence['state'])
print('SERVICE_ATTEMPTS',len(evidence['attempts']),'ASSERTIONS',record['assertions_passed'],'OF',record['assertions_run'])
for p in sorted(Path('receipts/R6/checkpoints').glob('*.png')):
    with Image.open(p) as im:
        im.load(); print('PNG',p.name,im.size)
b=Path('receipts/R6/run.avi').read_bytes(); frames=[]
def chunks(lo,hi):
    while lo+8<=hi:
        tag=b[lo:lo+4]; n=struct.unpack_from('<I',b,lo+4)[0]; end=lo+8+n
        if end>hi: raise ValueError('chunk overrun')
        if tag==b'LIST': chunks(lo+12,end)
        elif tag in (b'00dc',b'00db'):
            with Image.open(io.BytesIO(b[lo+8:end])) as im:
                im.load(); frames.append(im.size)
        lo=end+(n%2)
chunks(12,len(b))
print('AVI_DECODED',len(frames),'RESOLUTIONS',sorted(set(frames)))
for p in ['tools/build_equipment.py','tools/check_kit.py','client/harness/scene_audit.gd','client/harness/material_audit.gd','client/levels/l1_home_base/home_base.gd']:
    print('SOURCE_SHA256',p,hashlib.sha256(Path(p).read_bytes()).hexdigest())
'@ | python -B -
git status --short; git rev-parse HEAD" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 3683ms:
UNAUDITED_MAPPING_VALUE_CHANGED True ROLE_MAP_FINDINGS []
RECORD_EQUALS_SERVICE_FINAL True
SERVICE_ATTEMPTS 2 ASSERTIONS 6 OF 6
PNG dispatch.png (1920, 1080)
PNG drying-storage.png (1920, 1080)
PNG equipment-bay.png (1920, 1080)
PNG equipment-close.png (1920, 1080)
PNG office.png (1920, 1080)
PNG storage-close.png (1920, 1080)
PNG vehicle-area.png (1920, 1080)
PNG wide.png (1920, 1080)
AVI_DECODED 428 RESOLUTIONS [(1920, 1080)]
SOURCE_SHA256 tools/build_equipment.py e591274c5bce974e3739f3d3927bfcdf06db2c29046fc64b34324f47ed733d00
SOURCE_SHA256 tools/check_kit.py 30f848476ca3a28cbdc87e60539a34f6554f3ea1e14556c5887dc66eac0f2e1c
SOURCE_SHA256 client/harness/scene_audit.gd ab597ece322cf98f04c1d431b80d90e49f609f75013e6b128bc417ebd631b5c8
SOURCE_SHA256 client/harness/material_audit.gd 275b7c9608036d0eacbab93a947f82ff4db8987001546a269e1c994f4f8d6ca5
SOURCE_SHA256 client/levels/l1_home_base/home_base.gd 36852623e5b76fcc44d78eef10559130277beff9e5083b2da04305c2b6478bee
?? receipts/R6/round2-codex.md
e5c4fd0cdc128338eab922159a29969837bad0e3

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
import builtins, contextlib, importlib.util, io, os, sys
from pathlib import Path
spec=importlib.util.spec_from_file_location('r6kit','tools/check_kit.py')
m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m)
original=Path(m.HOME_BASE).read_text()
changed=original.replace('\"white_paint\": \"res://assets/materials/van_paint.tres\"','\"white_paint\": \"res://harness/unaudited.tres\"',1)
real_open=builtins.open
def in_memory_open(file,*args,**kwargs):
    if os.path.normcase(os.path.abspath(file))==os.path.normcase(os.path.abspath(m.HOME_BASE)):
        return io.StringIO(changed)
    return real_open(file,*args,**kwargs)
sys.argv=['tools/check_kit.py','--control']
builtins.open=in_memory_open
try:
    rc=m.main()
finally:
    builtins.open=real_open
print('IN_MEMORY_UNAUDITED_WHITE_PAINT_MAPPING_CHECK_KIT_EXIT',rc)
'@ | python -B -" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 411ms:
MESHES: 9 files, 1956 triangles derived from the files (inventory ceiling 150000)
control unlisted file: caught
control wrong hash: caught
control wrong triangle count: caught
control missing UVs: caught
control equipment swap: caught
control material named for no role: caught
control every primitive on one role: caught
control second buffer as a data URI with half-size data: caught
control accessor reaching outside its buffer view: caught
control unused full-size mesh beside a drawn half-size one: caught
control sparse override halving the piece: caught
control declared glTF extension: caught
control inward shell touching the piece at one vertex: caught
control equipment piece at half scale: caught
control inside-out equipment piece: caught
control one flipped face: caught
control normals pointing inward: caught
control equipment without UVs: caught
control role missing from home_base.gd ROLE_MATERIALS: caught
MESH CHECK: PASS
IN_MEMORY_UNAUDITED_WHITE_PAINT_MAPPING_CHECK_KIT_EXIT 0

codex
The remaining gap is in material path validation: `check_kit --control` still passes when `white_paint` points outside the material audit’s inventory. By source tracing, the scene audit would also accept a matching material there; I couldn’t run that Godot mutation because temporary-file writes are blocked. The geometry checks pass, and I’ve opened all 16 before/after PNGs and decoded all 428 film frames.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "rg -n 'client_commit|service_commit|verdict|avi_frames|ShaderMaterial|ROLE_MATERIALS|role_map_problems|only one role|unknown role|keys "'!=|def equipment_roles'"' 'receipts/R6/level-run.json' 'tools/check_kit.py'; git diff --exit-code -- client tools; git status --short; git rev-parse HEAD" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 254ms:
tools/check_kit.py:25:    of home_base.gd ROLE_MATERIALS, read from that file and compared), no role is on more than one primitive, and a piece has at least two roles.
tools/check_kit.py:34:view, a material named for no role, every primitive on one role, a role missing from home_base.gd ROLE_MATERIALS) and fails unless every control is caught.
tools/check_kit.py:54:ROLES = ("paint", "white_paint", "trim", "glass")  # home_base.gd ROLE_MATERIALS keys (R6)
tools/check_kit.py:250:def equipment_roles(f, doc):
tools/check_kit.py:259:                problems.append(f"equipment/{f}: mesh {mi} primitive {pi} has unknown role {role!r} (expected one of {', '.join(ROLES)})")
tools/check_kit.py:265:        problems.append(f"equipment/{f}: only one role ({', '.join(seen) or 'none'}); a piece needs at least two")
tools/check_kit.py:269:def role_map_problems(gd_text):
tools/check_kit.py:270:    """ROLES must be exactly the keys of home_base.gd ROLE_MATERIALS, so a role this checker accepts always has a
tools/check_kit.py:272:    m = re.search(r"const ROLE_MATERIALS := \{(.*?)\n\}", gd_text, re.S)
tools/check_kit.py:274:        return ["home_base.gd: no ROLE_MATERIALS block found"]
tools/check_kit.py:276:    if keys != set(ROLES):
tools/check_kit.py:277:        return [f"home_base.gd ROLE_MATERIALS keys {sorted(keys)} differ from check_kit ROLES {sorted(ROLES)}"]
tools/check_kit.py:532:        ("material named for no role", chrome_role, "unknown role"),
tools/check_kit.py:533:        ("every primitive on one role", one_role, "only one role"),
tools/check_kit.py:571:    problems += role_map_problems(home_base)
tools/check_kit.py:584:        results.append(("role missing from home_base.gd ROLE_MATERIALS",
tools/check_kit.py:585:                        unmapped != home_base and any("differ from check_kit ROLES" in x for x in role_map_problems(unmapped))))
receipts/R6/level-run.json:2:  "client_commit": "6e0550f1a933983430905d3d9c514c962a5c3ef6",
receipts/R6/level-run.json:4:  "service_commit": "b21b932255ce41049cf503cf0b06f58804323dae",
receipts/R6/level-run.json:15:  "avi_frames": [
receipts/R6/level-run.json:48:  "verdict": "PASS"
?? receipts/R6/round2-codex.md
e5c4fd0cdc128338eab922159a29969837bad0e3

codex
1. **BLOCKING — A role can select a material the material audit never checks (requirement 3).**

   **Input:** Keep all four role keys, but map `white_paint` to a valid `ShaderMaterial` outside `assets/materials`, with `next_pass = null`.

   **Expected:** Reject the unaudited material.

   **Actual:** An in-memory replacement of that mapping passed the complete `check_kit --control` run, exit `0`. [check_kit.py:269](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_kit.py:269>) validates keys only. By source tracing, [scene_audit.gd:104](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/scene_audit.gd:104>) treats mapping values as its audited inventory, expects that same path, and accepts equality with its disk material. [material_audit.gd:193](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/material_audit.gd:193>) visits only its fixed inventory under `assets/materials`, so it never audits the selected shader.

   Reconcile mapping values against the material audit’s independent inventory and add a control. The Godot mutation is **source-traced, not runtime reproduced**: this sandbox blocks temporary-file writes. Current committed mappings are valid.

2. **NOTE — Round 1 finding 1 and note 2 are resolved.**

   **Input:** Attach a `ShaderMaterial` through `next_pass`; remove a mapped role; or rename the van glass reference role to `chrome`.

   **Expected:** Each state fails its relevant audit.

   **Actual:** [material_audit.gd:119](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/material_audit.gd:119>) rejects extra passes for both material categories. The scene audit independently rejects them at line 108. Its unmapped-role expectation at line 269 now forces a wrong-material finding. `check_kit.py:276` rejects differing role-key sets. All corresponding controls were caught. No further `next_pass` bypass was established; finding 1 above remains an unaudited-material route.

3. **NOTE — Roles and physical geometry pass, with harmless retessellation (requirement 1).**

   **Input:** Independently decode the equipment GLBs and compare against `395c73b`.

   **Expected:** One primitive per used role, matching builder assignments; preserved physical geometry except the windscreen.

   **Actual:**

   | Prop | Role triangles | Before → after |
   |---|---|---|
   | Air mover | paint 120; trim 424 | 544 → 544 |
   | Dehumidifier | paint 44; trim 548 | 592 → 592 |
   | Moisture meter | paint 44; trim 80; glass 12 | 136 → 136 |
   | Van | white_paint 64; trim 500; glass 36 | 588 → 600 |

   Assignments match [build_equipment.py:102](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/build_equipment.py:102>). Bounds and original positions remain unchanged; the windscreen adds eight positions and twelve triangles. Dehumidifier and van each retessellate 44 existing triangles, preserving their coplanar boundaries and shape. Independent checks found closed, consistently outward-wound components, outward normals and metre UVs; maximum UV edge error was approximately `0.00000072 m`. All four manifest hashes match.

4. **NOTE — Current painting passes; unknown-role handling retains a fallback (requirement 2).**

   **Input:** Build the committed world, then consider an equipment surface named `chrome`.

   **Expected:** Equipment receives role materials, kit receives kind materials, and unsupported roles are rejected.

   **Actual:** Current painting passes the scene audit. [home_base.gd:185](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/levels/l1_home_base/home_base.gd:185>) assigns equipment overrides by role. An unknown role logs an error and skips assigning the override; its imported material can still render. Both checkers reject that asset state, so verification guards it, but runtime handling does not hide the unaudited surface.

5. **NOTE — Controls pass; Godot deletion testing has a verification limit (requirement 3).**

   **Input:** Run all three permitted checkers with controls.

   **Expected:** Catch wrong-role materials, unaudited overrides, path takeovers and extra passes; controls fail when their checks are removed.

   **Actual:** All exited `0`: **19 mesh controls, 31 scene controls and 14 material controls** were caught. The scene reported **104 meshes, 5,440 triangles**, and a clean aftermath. Three independent Python deletion mutants each exited `1` with their specific `MISSED` finding. Godot deletion cases were checked by source inspection; temporary-script execution was unavailable. The brief’s four-mutant execution claim was therefore not independently reproduced. Godot also emitted nonfatal logging, certificate-store and dummy-renderer errors.

6. **NOTE — Committed role materials satisfy the written rules (requirement 4).**

   **Input:** Audit the four role materials.

   **Expected:** Untextured `ORMMaterial3D`, roughness within `0..1`, triplanar disabled and no extra pass.

   **Actual:** All pass [material_audit.gd:124](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/material_audit.gd:124>). Roughness values are paint `0.55`, white paint `0.4`, trim `0.85`, glass `0.05`. Intended colours, metallic values and transparency remain unconstrained. The committed glass is opaque; that is an appearance limitation.

7. **NOTE — Scope and recorded evidence support the intended changes (requirement 5).**

   **Input:** Compare against `395c73b` and inspect the contract and R6 receipts.

   **Expected:** The described rendering, builder, checker, Node lookup, contract and documentation changes.

   **Actual:** No rule, HUD, lighting or camera changes appear. The Node-directory selection is the sole `run_harness.py` change. Receipts name unchanged service commit `b21b932255ce41049cf503cf0b06f58804323dae`; filmed client code matches this head under `client` and `tools`. The film hash matches, all **428 frames independently decode at 1920×1080**, all eight PNGs decode, six assertions pass, and the recorded final state equals service evidence. No tracked files changed during review.

8. **NOTE — Material separation improves recognition; realism gaps remain (requirement 6).**

   **Input:** Open all eight R6 PNGs and all eight R5 counterparts.

   **Expected:** More recognisable equipment and a believable yard.

   **Actual:** White bodywork and contrasting trim are clear improvements. `vehicle-area` still shows a faceted van with blank panels and opaque windows. `equipment-close` and `storage-close` show uniform paint, missing labels/wear, and very dark grille detail. Repeated floor rings dominate every view. `office` and `dispatch` remain empty. `wide` exposes grey surroundings, roofless rooms and floating labels that make the scene read as a diagram.

VERDICT: BLOCKED
REVIEWED-HEAD: e5c4fd0cdc128338eab922159a29969837bad0e3
tokens used
136,176
1. **BLOCKING — A role can select a material the material audit never checks (requirement 3).**

   **Input:** Keep all four role keys, but map `white_paint` to a valid `ShaderMaterial` outside `assets/materials`, with `next_pass = null`.

   **Expected:** Reject the unaudited material.

   **Actual:** An in-memory replacement of that mapping passed the complete `check_kit --control` run, exit `0`. [check_kit.py:269](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_kit.py:269>) validates keys only. By source tracing, [scene_audit.gd:104](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/scene_audit.gd:104>) treats mapping values as its audited inventory, expects that same path, and accepts equality with its disk material. [material_audit.gd:193](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/material_audit.gd:193>) visits only its fixed inventory under `assets/materials`, so it never audits the selected shader.

   Reconcile mapping values against the material audit’s independent inventory and add a control. The Godot mutation is **source-traced, not runtime reproduced**: this sandbox blocks temporary-file writes. Current committed mappings are valid.

2. **NOTE — Round 1 finding 1 and note 2 are resolved.**

   **Input:** Attach a `ShaderMaterial` through `next_pass`; remove a mapped role; or rename the van glass reference role to `chrome`.

   **Expected:** Each state fails its relevant audit.

   **Actual:** [material_audit.gd:119](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/material_audit.gd:119>) rejects extra passes for both material categories. The scene audit independently rejects them at line 108. Its unmapped-role expectation at line 269 now forces a wrong-material finding. `check_kit.py:276` rejects differing role-key sets. All corresponding controls were caught. No further `next_pass` bypass was established; finding 1 above remains an unaudited-material route.

3. **NOTE — Roles and physical geometry pass, with harmless retessellation (requirement 1).**

   **Input:** Independently decode the equipment GLBs and compare against `395c73b`.

   **Expected:** One primitive per used role, matching builder assignments; preserved physical geometry except the windscreen.

   **Actual:**

   | Prop | Role triangles | Before → after |
   |---|---|---|
   | Air mover | paint 120; trim 424 | 544 → 544 |
   | Dehumidifier | paint 44; trim 548 | 592 → 592 |
   | Moisture meter | paint 44; trim 80; glass 12 | 136 → 136 |
   | Van | white_paint 64; trim 500; glass 36 | 588 → 600 |

   Assignments match [build_equipment.py:102](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/build_equipment.py:102>). Bounds and original positions remain unchanged; the windscreen adds eight positions and twelve triangles. Dehumidifier and van each retessellate 44 existing triangles, preserving their coplanar boundaries and shape. Independent checks found closed, consistently outward-wound components, outward normals and metre UVs; maximum UV edge error was approximately `0.00000072 m`. All four manifest hashes match.

4. **NOTE — Current painting passes; unknown-role handling retains a fallback (requirement 2).**

   **Input:** Build the committed world, then consider an equipment surface named `chrome`.

   **Expected:** Equipment receives role materials, kit receives kind materials, and unsupported roles are rejected.

   **Actual:** Current painting passes the scene audit. [home_base.gd:185](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/levels/l1_home_base/home_base.gd:185>) assigns equipment overrides by role. An unknown role logs an error and skips assigning the override; its imported material can still render. Both checkers reject that asset state, so verification guards it, but runtime handling does not hide the unaudited surface.

5. **NOTE — Controls pass; Godot deletion testing has a verification limit (requirement 3).**

   **Input:** Run all three permitted checkers with controls.

   **Expected:** Catch wrong-role materials, unaudited overrides, path takeovers and extra passes; controls fail when their checks are removed.

   **Actual:** All exited `0`: **19 mesh controls, 31 scene controls and 14 material controls** were caught. The scene reported **104 meshes, 5,440 triangles**, and a clean aftermath. Three independent Python deletion mutants each exited `1` with their specific `MISSED` finding. Godot deletion cases were checked by source inspection; temporary-script execution was unavailable. The brief’s four-mutant execution claim was therefore not independently reproduced. Godot also emitted nonfatal logging, certificate-store and dummy-renderer errors.

6. **NOTE — Committed role materials satisfy the written rules (requirement 4).**

   **Input:** Audit the four role materials.

   **Expected:** Untextured `ORMMaterial3D`, roughness within `0..1`, triplanar disabled and no extra pass.

   **Actual:** All pass [material_audit.gd:124](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/material_audit.gd:124>). Roughness values are paint `0.55`, white paint `0.4`, trim `0.85`, glass `0.05`. Intended colours, metallic values and transparency remain unconstrained. The committed glass is opaque; that is an appearance limitation.

7. **NOTE — Scope and recorded evidence support the intended changes (requirement 5).**

   **Input:** Compare against `395c73b` and inspect the contract and R6 receipts.

   **Expected:** The described rendering, builder, checker, Node lookup, contract and documentation changes.

   **Actual:** No rule, HUD, lighting or camera changes appear. The Node-directory selection is the sole `run_harness.py` change. Receipts name unchanged service commit `b21b932255ce41049cf503cf0b06f58804323dae`; filmed client code matches this head under `client` and `tools`. The film hash matches, all **428 frames independently decode at 1920×1080**, all eight PNGs decode, six assertions pass, and the recorded final state equals service evidence. No tracked files changed during review.

8. **NOTE — Material separation improves recognition; realism gaps remain (requirement 6).**

   **Input:** Open all eight R6 PNGs and all eight R5 counterparts.

   **Expected:** More recognisable equipment and a believable yard.

   **Actual:** White bodywork and contrasting trim are clear improvements. `vehicle-area` still shows a faceted van with blank panels and opaque windows. `equipment-close` and `storage-close` show uniform paint, missing labels/wear, and very dark grille detail. Repeated floor rings dominate every view. `office` and `dispatch` remain empty. `wide` exposes grey surroundings, roofless rooms and floating labels that make the scene read as a diagram.

VERDICT: BLOCKED
REVIEWED-HEAD: e5c4fd0cdc128338eab922159a29969837bad0e3

REVIEWED-HEAD: e5c4fd0cdc128338eab922159a29969837bad0e3
