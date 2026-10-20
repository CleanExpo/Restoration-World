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
session id: 01a12d5b-4f2d-7900-a81d-0e89b446255a
--------
user
Read docs/checks/R4-REVIEW-PROMPT.md and follow it exactly.
codex
I’ll read the review prompt and follow its scope and verification requirements.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "Get-Content -LiteralPath 'docs/checks/R4-REVIEW-PROMPT.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 788ms:
C:\Users\Disaster Recovery 4\Documents\WindowsPowerShell\Microsoft.PowerShell_profile.ps1 : Cannot dot-source this 
command because it was defined in a different language mode. To invoke this command without importing its contents, 
omit the '.' operator.
At line:1 char:1
+ . 'C:\Users\Disaster Recovery 4\Documents\WindowsPowerShell\Microsoft ...
+ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    + CategoryInfo          : InvalidOperation: (:) [Microsoft.PowerShell_profile.ps1], NotSupportedException
    + FullyQualifiedErrorId : DotSourceNotSupported,Microsoft.PowerShell_profile.ps1
 
# R4 review brief (cross-vendor, photo mode and the filmed-run stall)

This is a quality-assurance review of step R4 of docs/REALISM-GROWTH-PLAN.md: named camera views of the L1 home base and a photo run that saves one frame per view for review. It also covers a harness fix for the filmed-run stall found while verifying R4.

You are an independent reviewer. R2 (equipment at real scale) was cleared by review round 4 (receipts/R2/round4-codex.md, reviewed head 0d0b9c9). R3 (textures, HDRI) has not started: it needs a download the founder has not approved. Two repositories: this one (Godot 4.7.2 client, tools, receipts) and the service worktree D:/ug-wt-rw-service (TypeScript, branch rw/uni-2951-service, commit b21b9322; unchanged by R4). The rule: ONE WORLD STATE, MANY RENDERERS. Rules live only in the service; the Godot client renders.

What changed (compare with dbe0f00: `git diff dbe0f00 -- client tools docs .claude/done`):
- client/levels/l1_home_base/home_base.gd: five new entries in VIEWS (dispatch, drying-storage, vehicle-area, equipment-close, storage-close). Camera poses only.
- client/harness/runs/l1-photo.json (new): creates the fictional business, re-asserts what the frames depend on, and saves one checkpoint frame per view (8 views).
- Done-gate contract v9 (.claude/done/work/w_30d324a55062/contract.json): the seven R2 criteria plus C8, the filmed photo run.
- Filmed-run stall: the intermittent stall seen since the R1 work was traced. A heartbeat thread (RUN BEAT) showed the engine kept running while drawn frames stopped; the main-thread report (RUN WINDOW) showed mode=1 (minimised), can_draw=false. Godot does not draw a minimised window, so a checkpoint capture awaited frame_post_draw forever. The founder said the film window kept coming to the front and interrupting other work. Fix: in Movie Maker mode only, the window takes no focus (client/project.godot, window/size/no_focus.movie=true) and client/debug/run_executor.gd moves it past the right edge of every screen with its minimise button off; if it is still minimised it is restored and a RUN STEP line says so. tools/run_level.py keeps the whole client output (client-output.txt) in every run's out directory.
- Docs only: docs/research/IICRC-S500-facts.md and docs/research/IICRC-school-media.md (research notes from the founder's Drive and public links; the standard is summarised in our own words, no text copied); docs/HANDOFF.md R4 section.
- Evidence: receipts/R4/ (photo run on 089cd6d: level-run.json, l1-photo.record.json, service evidence, checkpoints/*.png); receipts/phase4/; done-gate verify on this commit (all eight criteria).

Controls run by the builder and recorded in docs/HANDOFF.md (not committed as tests): a filmed run that minimises its own window at process frame 40 fails without the restore (exit 1, RUN WINDOW can_draw=false) and passes with it. Ten normal filmed runs passed after the fix; three of eight stalled before it. You may repeat any of this.

Round 2. Round 1 (receipts/R4/round1-codex.md, reviewed head 3804978) was BLOCKED on three findings. Fixes in 5770ce7, receipts in e7ff290:
- F1 storage close-up outside the room: client/levels/l1_home_base/home_base.gd VIEWS "storage-close" now stands at (7.7, 1.6, 5.5), inside drying storage (x 4..8, z 4..6), looking west at the two spare dehumidifiers. See receipts/R4/checkpoints/storage-close.png.
- F2 minimise restore not limited to film runs: client/debug/run_executor.gd _process now returns at once unless Movie Maker is writing and the display is not headless. Control rerun on this code: forced minimise at frame 40 fails without the restore (exit 1) and passes with it (exit 0).
- F3 carriage return in the C8 recipe: contract v10 (.claude/done/work/w_2a248b5175ae/contract.json) uses --out %TEMP%/rw-r4-verify. Criteria C1 to C7 are copied unchanged. Done-gate verify PASS on e7ff290 (all eight criteria exit 0).
Check that each fix holds and that nothing else changed (git diff 3804978 -- client tools .claude/done). Read the v10 contract, not v9.

Read only: docs/REALISM-GROWTH-PLAN.md (R4), docs/HANDOFF.md (top section), client/levels/l1_home_base/home_base.gd, client/harness/runs/l1-photo.json, client/harness/runs/l1-home-base.json, client/debug/run_executor.gd, client/project.godot, tools/run_level.py, .claude/done/work/w_2a248b5175ae/contract.json, receipts/R4/* (open every PNG), receipts/R2/checkpoints/*.png, receipts/phase4/phase4-check.txt, docs/research/*. You may run the checkers and tools read-only, writing only into a temporary directory. A filmed run opens a Godot window; it now opens off-screen. Godot: C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe. Do not change tracked files.

Check each requirement and say whether the evidence supports it:
1. Photo mode: is there one frame per named view (wide, office, dispatch, equipment-bay, drying-storage, vehicle-area, equipment-close, storage-close) at 1920x1080, each showing what its name says? Are the close-ups at standing eye height inside the rooms? Is the display equal to the service state at every checkpoint?
2. Scope: did anything change other than camera poses, the photo run, the contract, the harness stall fix and docs (no rule, service, HUD, mesh, material or lighting change)? Do the .movie overrides affect anything outside Movie Maker mode, including the exported player?
3. Stall fix: is the diagnosis (minimised window, no drawing) supported? Could a filmed run still wait forever (another reason the window cannot draw, a second window, a restore that does not take effect)? Does the restore or the off-screen move risk a frame that is captured wrongly or a film that is accepted while wrong? Can the film window still take focus or appear over other windows?
4. Harness integrity: does the heartbeat thread or the client-output file change what run_level accepts or rejects? Is the thread stopped before quit?
5. Look: name what still makes the frames read as unreal (for the founder's next steps), with the view where it shows.
6. Research docs: do they reproduce copyrighted standard text beyond short facts with section references? Any downloaded file, spend, credential, or real person or business shown in the game?

Describe each finding as a plain test case: the input state, the expected result and the actual result, with file and line. Report numbered findings, each tagged BLOCKING or NOTE. Finish with exactly two lines: `VERDICT: CLEARED FOR USE` or `VERDICT: BLOCKED`, then `REVIEWED-HEAD: <full sha of git rev-parse HEAD>`.

codex
This is a read-only Round 2 review. I’ll check the three prior fixes, inspect every required image, and review capture and acceptance behavior. I’ll split the code and evidence checks into bounded parallel reviews.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command 'git rev-parse HEAD' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command 'git status --short; git diff --stat dbe0f00 -- client tools docs .claude/done; git diff --stat 3804978 -- client tools .claude/done' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "rg --files receipts/R4 receipts/R2/checkpoints docs/research; Get-Content -LiteralPath 'docs/REALISM-GROWTH-PLAN.md'; Get-Content -LiteralPath 'docs/HANDOFF.md' -TotalCount 230; Get-Content -LiteralPath 'receipts/phase4/phase4-check.txt'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 220ms:
480ea281a3c8b086f14f5e444d472d989a6380b7

 succeeded in 314ms:
docs/research\IICRC-school-media.md
docs/research\IICRC-S500-facts.md
docs/research\competitor-scan.md
receipts/R2/checkpoints\wide.png
receipts/R2/checkpoints\office.png
receipts/R2/checkpoints\equipment-bay.png
receipts/R4\round2-codex.md
receipts/R4\round1-codex.md
receipts/R4\level-run.json
receipts/R4\l1-photo.service-evidence.json
receipts/R4\l1-photo.record.json
receipts/R4\client-output.txt
receipts/R4\checkpoints\dispatch.png
receipts/R4\checkpoints\drying-storage.png
receipts/R4\checkpoints\equipment-bay.png
receipts/R4\checkpoints\equipment-close.png
receipts/R4\checkpoints\wide.png
receipts/R4\checkpoints\vehicle-area.png
receipts/R4\checkpoints\storage-close.png
receipts/R4\checkpoints\office.png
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
PASS service_tests_and_typecheck
s deprecated, please use `oxc` instead.[39m
[33mThe plugin "vite-tsconfig-paths" is detected. Vite now supports tsconfig paths resolution natively via the [1mresolve.tsconfigPaths[22m option. You can remove the plugin and set [1mresolve.tsconfigPaths: true[22m in your Vite config instead.[39m
[33m(!) Your Vite config uses features that are unsupported by `configLoader: 'native'`, which is planned to become the default in a future major version of Vite:
  - `__dirname` (vitest.config.mts:80:25). Use `import.meta.dirname` instead
Set `VITE_CONFIG_NATIVE_IGNORE_WARNING=true` to suppress this warning.[39m
[2m9:33:44 am[22m [33m[1m[vite][22m[39m [33mwarning: `esbuild` option was specified by "vitest:project" plugin. This option is deprecated, please use `oxc` instead.[39m
[33mThe plugin "vite-tsconfig-paths" is detected. Vite now supports tsconfig paths resolution natively via the [1mresolve.tsconfigPaths[22m option. You can remove the plugin and set [1mresolve.tsconfigPaths: true[22m in your Vite config instead.[39m
[33m(!) Your Vite config uses features that are unsupported by `configLoader: 'native'`, which is planned to become the default in a future major version of Vite:
  - `__dirname` (vitest.config.mts:80:25). Use `import.meta.dirname` instead
Set `VITE_CONFIG_NATIVE_IGNORE_WARNING=true` to suppress this warning.[39m
[2m9:33:45 am[22m [33m[1m[vite][22m[39m [33mwarning: `esbuild` option was specified by "vitest:project" plugin. This option is deprecated, please use `oxc` instead.[39m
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
ok   res://harness/film_decode.gd
ok   res://harness/look_audit.gd
ok   res://harness/material_audit.gd
ok   res://harness/probe.gd
ok   res://harness/scene_audit.gd
ok   res://levels/l1_home_base/home_base.gd
ok   res://tests/test_rw_types.gd
ok   res://tests_control/test_must_fail.gd
ok   res://ui/hud.gd
PARSE CHECK: ALL OK

PASS control_broken_script_fails_parse
FAIL res://broken.gd

godot_console.exe : SCRIPT ERROR: Parse Error: Expected parameter name.
    + CategoryInfo          : NotSpecified: (SCRIPT ERROR: P...parameter name.:String) [], RemoteException
    + FullyQualifiedErrorId : NativeCommandError
ERROR: Failed to load script "res://broken.gd" with error "Parse error".



PARSE CHECK: 1 FAILED

PASS gdunit_client_tests_pass
 PASSED[0m[38;2;100;149;237m 4ms[0m
[38;2;128;128;128m[0m
  [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_hud_displayed_reads_the_labels_not_a_cache[0m[38;2;34;139;34m STARTED[0m[38;2;128;128;128m[0m
  [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_hud_displayed_reads_the_labels_not_a_cache[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 5ms[0m
[38;2;128;128;128m[0m
  [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_hud_shows_only_values_the_service_holds[0m[38;2;34;139;34m STARTED[0m[38;2;128;128;128m[0m
  [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_hud_shows_only_values_the_service_holds[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 6ms[0m
[38;2;128;128;128m[0m
[38;2;30;144;255mStatistics:[0m[38;2;128;128;128m 8 test cases | 0 errors | 0 failures | 0 flaky | 0 skipped | 0 orphans |[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 62ms[0m
[38;2;128;128;128m[0m
[38;2;128;128;128m[0m
[38;2;30;144;255mOverall Summary:[0m[38;2;255;255;255m 8 test cases | 0 errors | 0 failures | 0 flaky | 0 skipped | 0 orphans |[0m
[38;2;233;150;122mExecuted test suites: (1/1)[0m
[38;2;233;150;122mExecuted test cases : (8/8)[0m
[38;2;233;150;122mTotal execution time: 62ms[0m
[38;2;255;255;255m [0m[38;2;100;149;237mOpen XML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_70/results.xml[0m
[38;2;100;149;237mOpen HTML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_70/index.html[0m
[38;2;233;150;122mExit code: 0[0m
Run dispose test resources

PASS control_gdunit_reports_failure
hook 'GdUnitHtmlTestReporter' installed.[0m
[38;2;100;149;237mSession hook 'GdUnitXMLTestReporter' installed.[0m
[38;2;0;206;209mRun Test Suite: [0m[38;2;250;235;215mres://tests_control/test_must_fail.gd[0m
  [38;2;250;235;215mres://tests_control/test_must_fail.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_control_deliberately_fails[0m[38;2;34;139;34m STARTED[0m[38;2;128;128;128m[0m
  [38;2;250;235;215mres://tests_control/test_must_fail.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_control_deliberately_fails[0m[38;2;178;34;34m[1m FAILED[0m[38;2;100;149;237m 5ms[0m
  [38;2;0;206;209m[1m[4mReport:[0m
  [38;2;128;128;128m[38;2;255;69;0mExpecting:[0m
 [38;2;30;144;255m3[0m
 but was
 [38;2;30;144;255m2[0m[0m[38;2;173;216;230m	at 'test_control_deliberately_fails' in res://tests_control/test_must_fail.gd:7[0m[38;2;128;128;128m[0m
[38;2;128;128;128m[0m
[38;2;30;144;255mStatistics:[0m[38;2;128;128;128m 1 test cases | 0 errors | 1 failures | 0 flaky | 0 skipped | 0 orphans |[0m[38;2;178;34;34m[1m FAILED[0m[38;2;100;149;237m 11ms[0m
[38;2;128;128;128m[0m
[38;2;128;128;128m[0m
[38;2;30;144;255mOverall Summary:[0m[38;2;255;255;255m 1 test cases | 0 errors | 1 failures | 0 flaky | 0 skipped | 0 orphans |[0m
[38;2;233;150;122mExecuted test suites: (1/1)[0m
[38;2;233;150;122mExecuted test cases : (1/1)[0m
[38;2;233;150;122mTotal execution time: 11ms[0m
[38;2;255;255;255m [0m[38;2;100;149;237mOpen XML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_71/results.xml[0m
[38;2;100;149;237mOpen HTML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_71/index.html[0m
[38;2;178;34;34mExit code: 100[0m
Run dispose test resources

PASS completion_checker_unit_tests
....................................
----------------------------------------------------------------------
Ran 36 tests in 0.357s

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
frames=11040 avg_fps=368.0 1%low=261.8 p99=3.57ms max=13.81ms stalls=0 adapter=NVIDIA GeForce GTX 1050 res=1920x1080
BENCH RECORDED (record-only): C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\phase4\bench-selftest.json

PASS control_missing_bench_scene_refused
BENCH FAILED TO RUN 4 {
  "error": "benchmark scene not found: res://harness/does_not_exist.tscn",
  "scene": "res://harness/does_not_exist.tscn"
}

PHASE 4 CHECK: PASS

 succeeded in 374ms:
?? receipts/R4/round2-codex.md
 .claude/done/ACTIVE.json                       |   2 +-
 .claude/done/work/w_2a248b5175ae/contract.json |  64 +++++++
 .claude/done/work/w_2a248b5175ae/lock.json     |   9 +
 .claude/done/work/w_30d324a55062/contract.json |  64 +++++++
 .claude/done/work/w_30d324a55062/lock.json     |   9 +
 client/debug/run_executor.gd                   |  51 ++++++
 client/harness/runs/l1-photo.json              |  29 ++++
 client/levels/l1_home_base/home_base.gd        |   6 +
 client/project.godot                           |   1 +
 docs/HANDOFF.md                                |  16 +-
 docs/checks/R4-REVIEW-PROMPT.md                |  33 ++++
 docs/research/IICRC-S500-facts.md              | 221 +++++++++++++++++++++++++
 docs/research/IICRC-school-media.md            |  65 ++++++++
 docs/research/competitor-scan.md               | 121 ++++++++++++++
 tools/run_level.py                             |   4 +
 15 files changed, 693 insertions(+), 2 deletions(-)
 .claude/done/ACTIVE.json                       |  2 +-
 .claude/done/work/w_2a248b5175ae/contract.json | 64 ++++++++++++++++++++++++++
 .claude/done/work/w_2a248b5175ae/lock.json     |  9 ++++
 client/debug/run_executor.gd                   |  4 +-
 client/levels/l1_home_base/home_base.gd        |  2 +-
 5 files changed, 78 insertions(+), 3 deletions(-)

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$i=0; Get-Content -LiteralPath '"'docs/research/IICRC-S500-facts.md' | ForEach-Object { "'$i++; "${i}: $_" }; $i=0; Get-Content -LiteralPath '"'docs/research/IICRC-school-media.md' | ForEach-Object { "'$i++; "${i}: $_" }; $i=0; Get-Content -LiteralPath '"'docs/research/competitor-scan.md' | ForEach-Object { "'$i++; "${i}: $_" }; Get-Content -LiteralPath '"'receipts/R4/round1-codex.md'; Get-Content -LiteralPath 'receipts/R4/level-run.json'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 747ms:
1: # IICRC S500 (2021): facts for the game
2: 
3: Source: ANSI/IICRC S500:2021, split PDFs in the founder's Google Drive (folder id 1-AmfB2cGkIYsQ8CP5nLjtei0qBmUhRBW).
4: Read 12 Oct 2026: 006 Definitions, 007 Principles, 011 Psychrometry, 012 Equipment, 014 Safety, 016 Inspections (section 10), 018 Structural Restoration (section 12), 027 Appendix B.
5: 
6: The standard is copyrighted. This file states facts in our own words, with section references.
7: Do not paste standard text into the game, the service or the docs. Point players at the standard itself.
8: 
9: ## 1. The five principles (S500 section 1.2)
10: 
11: A job follows five principles. Fast response is needed for all of them.
12: 
13: 1. Keep workers and occupants safe (1.2.1). Workers use PPE (personal protective equipment). Occupants are told about hazards.
14: 2. Inspect and document (1.2.2). Find the water Category, the Class, the wet materials and the damage. Record all of it.
15:    - First visit (1.2.2.1): measure the air inside and outside, and moisture in wet and dry areas. Record the source, the time of loss, pre-existing damage and visible mould. Set drying goals early and get them agreed if possible.
16:    - Every day after (1.2.2.2): take readings, ideally at the same time each day, until the goals are met. If progress stalls, find the cause and change the setup.
17:    - Finish (1.2.2.3): equipment stays until readings prove the goals are met.
18: 3. Stop further damage (1.2.3). Contain contamination near its source. If contaminants are present, clean first, then dry. Fixing the water source is the owner's job unless agreed otherwise.
19: 4. Clean and dry (1.2.4). Drying means: remove bulk water, increase evaporation, dehumidify or ventilate, and manage temperature.
20: 5. Finish restoration and repairs (1.2.5). Check the scope again. Licensed trades do the repairs.
21: 
22: Game use: the five principles map to a job's phases. A level can score each one.
23: 
24: ## 2. Category of water: how dirty (S500 definitions)
25: 
26: | Category | Meaning | Example sources S500 names |
27: |---|---|---|
28: | 1 | From a clean source; no real risk from touch, swallowing or breathing | burst supply line, clean sink or bath overflow, appliance supply line, rain, melted snow, clean toilet tank |
29: | 2 | Significant contamination; can make people sick | dishwasher or washing machine discharge, toilet overflow with urine but no faeces, hydrostatic seepage, aquarium, waterbed |
30: | 3 | Grossly contaminated; can carry pathogens or toxins | sewage, backflow from beyond a trap, sea water, rising river or stream water, storm-driven rain |
31: 
32: Rules a game can enforce:
33: - Category can get worse with time and warmth. Category 1 can become 2 or 3; Category 2 can become 3.
34: - Clean water that enters a contaminated building can change category at once.
35: - An odour can show that Category 1 water has gone bad.
36: - Regulated materials (asbestos, lead, PCBs, fuels and others) and mould do not change the Category by themselves. They need qualified people. Mould work follows the S520 standard.
37: 
38: ## 3. Class of water intrusion: how much evaporation (S500 definitions)
39: 
40: Class estimates the evaporation load when drying starts. It uses the share of wet porous surface (floor plus walls plus ceiling) in the space.
41: 
42: | Class | Wet porous surface | Notes |
43: |---|---|---|
44: | 1 | under about 5% | least load |
45: | 2 | about 5% to 40% | significant load |
46: | 3 | over about 40% | greatest load |
47: | 4 | any | water deep in low-evaporation materials or assemblies (plaster, timber, concrete, masonry, multilayer floors and walls); needs special methods and more time |
48: 
49: Classes 1 to 3 assume the low-evaporation materials took up little water.
50: One project can have several drying chambers. Each chamber can have its own Category and Class.
51: 
52: ## 4. Terms worth teaching (S500 definitions)
53: 
54: - Drying goal: the target moisture reading for a material at the end. Dry standard: a reasonable estimate of the material before the loss, often taken from an unaffected area.
55: - Moisture content vs moisture level: say "content" only with a meter calibrated for that material. Otherwise say "level" (a relative reading).
56: - Moisture map: a record of the wet areas and the dry areas next to them.
57: - Moisture sensor: shows wet or not, with no number. Moisture meter: gives a number.
58: - Thermo-hygrometer: measures at least air temperature and relative humidity (RH).
59: - Humidity ratio (HR): grams of water vapour per kilogram of dry air (gpk), or grains per pound (gpp).
60: - Dew point: the temperature at which air reaches 100% RH and water condenses.
61: - EMC (equilibrium moisture content): the moisture a material settles at for a given air temperature and RH.
62: - Free water must all be removed. Some bound water is normal and stays. Timber and paper fibres saturate at about 25-30% moisture content.
63: - Water activity: a surface RH of 80% equals a water activity of 0.8.
64: - Containment: usually 6-mil polyethylene sheet, often with an air pressure difference.
65: - AFD (air filtration device): fan, pre-filter and HEPA filter. Also called an air scrubber, or a negative air machine when it makes negative pressure.
66: - Air mover: a fan built for restoration drying.
67: - A sanitiser removes 99.9% of target organisms. A disinfectant removes 99.999%, but not always spores.
68: - Primary damage comes from direct wetting. Secondary damage comes from indirect exposure, such as humidity, mould or residue.
69: 
70: ## 5. Sizing dehumidifiers: Simple Method (S500 Appendix B, informative only)
71: 
72: Appendix B is informative. It is not part of the ANSI standard. It gives a starting minimum; readings decide the real need.
73: 
74: Metric method: divide the room volume (m3) by the factor. The result is litres per day at the AHAM rating (the US appliance makers' test condition).
75: 
76: | Dehumidifier | Class 1 | Class 2 | Class 3 | Class 4 |
77: |---|---|---|---|---|
78: | Conventional refrigerant | 6 | 2.4 | 1.8 | not used |
79: | LGR (low grain refrigerant) | 6 | 3 | 2.4 | 2.4 |
80: | Desiccant (air changes per hour) | 1 | 2 | 3 | 3 |
81: 
82: Worked example (ours, not from S500): a 10 m by 4 m room with a 2.4 m ceiling, Class 2, LGR.
83: Volume is 96 m3. 96 / 3 = 32 litres per day minimum.
84: 
85: The Detailed Method multiplies a base value (m3 / 4.2 for LGR litres) by factors for build-out density, construction, Class, HVAC and outdoor weather.
86: Outdoor weather bands in the appendix: favourable below about 5.7 gpk; neutral 5.7 to 8.5 gpk; unfavourable above 8.5 gpk.
87: The factor tables were images and did not come through the text reader. Not checked.
88: 
89: Game use: the service can check a player's dehumidifier capacity against this minimum, then judge the setup by daily readings, as S500 does.
90: 
91: ## 6. Inspection and first visit (S500 section 10)
92: 
93: ### The first phone call (10.5)
94: Ask about: building type and use; source, date and time of the water; whether the source is stopped; how many rooms and floors; known contaminants; building history and past water damage; materials affected; building age; changes to the design; number of occupants.
95: Game use: a dispatch mini-game. Wrong or missing answers lead to the wrong van load.
96: 
97: ### On arrival, at minimum (10.6)
98: 1. Site safety survey.
99: 2. Customer priorities and concerns.
100: 3. Confirm the water source.
101: 4. Find how far the water has spread.
102: 5. Preliminary determination (the Category).
103: 6. Pre-existing damage.
104: 7. Primary and secondary damage risks.
105: 8. Dry standards and drying goals.
106: 
107: ### Finding the water (10.6.3, 10.6.8)
108: - Start at the source and work outward in every direction until you find the dry edge.
109: - Check the rooms next door even if the floor looks dry; water runs under walls and comes from above.
110: - Tools: a moisture sensor across and under carpet; a non-invasive meter on hard surfaces (timber, plasterboard, vinyl, plaster); a thermal camera to find likely wet areas fast.
111: - A thermal camera only shows temperature differences. Confirm every suspect spot with a moisture meter.
112: - An infrared thermometer reads one spot's average surface temperature. A cooler spot can mean evaporation, but not always.
113: - Record the spread on a moisture map, at minimum.
114: - Fix the monitoring method at the start: the same meter and setting on every visit.
115: 
116: ### Dry standard and drying goal (10.6.6)
117: - Dry standard: read the same material in an unaffected area. If there is none, use similar buildings, experience or local knowledge.
118: - Drying goal: the target reading. It should return the material to an acceptable state and stop microbial growth.
119: - Where it applies, the goal should be within 10% of the dry standard.
120: - Published sources it names include the Australian Timber Flooring Association (ATFA).
121: Game use: the player reads an unaffected wall first, sets a goal, and the job only finishes when every reading is within 10% of it.
122: 
123: ### When to call an IEP (10.6.7)
124: High-risk occupants; a public-health building (aged care, childcare, hospital, public building); likely health effects; an unknown contaminant; contaminants in the air; or doubt that the water is contaminated at all.
125: 
126: ### Under-floor, basement and roof spaces (10.7.5)
127: - Hazards: electric shock, sharp objects, animal bites, low oxygen, airborne contaminants. Many count as confined spaces.
128: - Useful kit: torch, harness and rope, lead lights and leads on a GFCI (safety switch), mechanic's creeper, thermo-hygrometer, moisture meter, plastic sheet, drop cloths.
129: 
130: ### Monitoring (10.9)
131: - Readings daily, ideally at the same time, from no later than the day after drying starts.
132: - Use the same meters, or check them against a calibration block.
133: - If progress is poor, act. Record and report complications.
134: 
135: ## 7. Drying a structure (S500 section 12)
136: 
137: ### Order of work
138: - Start as soon as it is safe (12.2.1). The longer materials stay wet, the deeper water goes and the more is lost.
139: - Before entry, check structural soundness, electrical shock risk and gas leaks (12.2.4).
140: - Sign a contract first, and get written consent before any antimicrobial is used (12.2.2, 12.3.10).
141: - Find and stop the water source. Extraction or humidity control may start before the source is found (12.2.5).
142: - Category 1: no containment needed; extract, then clean, then dry (12.1, 12.4).
143: - Category 2 or 3: remediate first, then dry. Keep the area at negative pressure and keep airflow over contaminated surfaces slow while remediating (12.3, 12.3.5).
144: - A drying plan lists target conditions, the drying system, equipment and why it was sized that way, the materials covered, Class 4 items, HVAC use and secondary-damage risks (12.2.2).
145: 
146: ### Category 2 and 3 work (12.3)
147: - Bring in an IEP (indoor environmental professional) when occupants are high-risk, the building is public-health sensitive (aged care, childcare, hospital), contaminants may be airborne, or it is unclear whether the water is contaminated.
148: - Seal an AFD's intake before switching it off in a contaminated area. Clean or wrap equipment before it moves through clean areas.
149: - Set saw depth so blades do not pass through the wallboard. Bag wet insulation at once, ideally in 6-mil bags; cut with a knife, do not tear.
150: - Double-bag contaminated debris that must pass through clean areas.
151: - After remediation: surfaces visibly free of dust and debris, and no bad odour.
152: 
153: ### Category 1 first steps (12.4)
154: - Remove as much liquid water as possible before evaporative drying starts. Expect to extract more than once.
155: - Control humidity early. Humidity rising at the start is normal; if it stays high, add ventilation or dehumidification.
156: - Clean dust and debris before fast airflow starts, because drying lifts particles into the air. Use AFDs if cleaning is not enough or occupants are high-risk.
157: 
158: ### How drying works (12.5)
159: - Two things happen at once: water evaporates at the surface, and water moves inside the material toward the surface.
160: - Drying rate has three stages: one constant-rate stage, then two falling-rate stages.
161: - Constant-rate stage: fast airflow helps most; about 182 m/min (600 ft/min) or more across the surface.
162: - Falling-rate stages: about 45 m/min (150 ft/min) is enough. Then raise the vapour pressure difference instead (warm the material, dry the air). Over-drying the surface of thick dense material (hardwood, concrete) can slow drying inside.
163: 
164: ### Three drying systems (12.5.1)
165: - Open: bring in outdoor air with no dehumidifier. Works when the outdoor humidity ratio is clearly lower than indoors.
166: - Closed: seal the area and dehumidify. Most control; use when outdoor air is not clearly drier, or for security or weather reasons.
167: - Combination: ventilate early (during extraction and clean-up), then close up and dehumidify.
168: - Warning: depressurising too hard or placing fans badly can back-draft gas water heaters or furnaces (carbon monoxide) or pull contaminants from crawl spaces.
169: 
170: ### Air mover count (12.5.3), a ready-made game rule
171: - Start with 1 air mover per affected room.
172: - Add 1 per 4.5-6.5 m2 of wet floor (covers floor and wall up to about 60 cm).
173: - Add 1 per 9.3-14 m2 of wet wall and ceiling above about 60 cm.
174: - Add 1 for each wall inset or offset deeper than 45 cm.
175: - If only the wall bottoms and under 60 cm of floor are wet, use instead 1 per about 4.3 m (14 ft) of wet wall. Do not mix the two methods in one room.
176: - A small room under about 2.3 m2 may need only 1.
177: - Always round up.
178: - Placement: blow across the wet open floor and along the bottom of wet walls; all pointing the same way; outlet nearly touching the wall; angled about 5-45 degrees along the wall.
179: - Check and adjust no later than the next day, then daily until the goals are met.
180: 
181: Worked example (ours): a 4 m by 5 m room, whole floor wet, walls wet only at the bottom.
182: 1 for the room + 20 / 6.5 to 20 / 4.5 = 3.1 to 4.4, rounded up to 4 or 5. Total 5 to 6 air movers.
183: 
184: ### Temperature and HVAC (12.5.4, 12.5.5)
185: - Warmer wet materials evaporate faster. Heat can come from air movers, dehumidifiers, heaters or the HVAC.
186: - The building's HVAC can help but is not a dehumidifier and cannot create drying conditions alone. Use it only if it will not spread contaminants.
187: 
188: ### Monitoring and finish (12.5.6, 12.5.7, 12.6)
189: - Record at least daily: temperature and RH outside, in affected and unaffected areas, and at each dehumidifier outlet; plus material moisture readings.
190: - Use the same meter all job, or prove the meters agree. Read at the same spots every time.
191: - If readings do not improve, change the plan. If a drying goal changes, record it as a change to the scope.
192: - Equipment stays until readings prove the goals are met.
193: - Then: evaluate, repair (licensed trades), final clean, move contents back.
194: 
195: Game use: the air mover count, the drying-system choice and the daily-reading loop are the core of an L2-style drying scenario. The service can compute the minimum air movers and dehumidifier capacity from room size and Class and score the player's setup against them.
196: 
197: ## 8. Safety (S500 section 8)
198: 
199: - Section 8 cites US OSHA rules. It says other countries have similar rules and workers must follow their local ones. In Australia that means local WHS (work health and safety) law. We have not mapped that yet.
200: - A site safety survey and hazard assessment come first (8.1).
201: - PPE list (8.4): respirator, eye, coveralls with hood and booties, foot, hand, head and hearing protection.
202: - Respirators (8.4.2): from N95 up to full-face or powered (PAPR) with P100 filters. Organic vapour cartridges for odours and chemicals. Not for low-oxygen spaces.
203: - Warning signs (8.5): show the company, address, 24-hour number and supervisor. Typical signs: sewage work, slip and trip, hard hat, negative air, no entry.
204: - Mould found (8.6): stop work that would disturb it, contain it, follow S520.
205: - Asbestos (8.7): stop work that could make it airborne; use a licensed removalist. Common in ceiling tiles, joint compound, vinyl floors and adhesives, and pipe lagging.
206: - Lead (8.8): the restorer is still responsible even if the owner has a survey.
207: - Heat stress (8.9): attics, crawl spaces and PPE raise the risk. Heatstroke is a medical emergency.
208: - Confined spaces (8.10), chemical labels and safety data sheets (8.11), lockout/tagout (8.12).
209: - Work habits in contaminated areas (8.13): no eating or drinking, double gloves, buddy system, a daily safety meeting.
210: - Heat-producing equipment (8.18): direct-fired heaters need ventilation because of carbon monoxide; monitor CO.
211: - Equipment (section 6): follow local law and the maker's safety, operating and maintenance instructions.
212: 
213: ## 9. Not read yet (Drive file ids)
214: 
215: - 009 Health effects (1FABDHgne_AmQa_9lzz3I76cBomcp2VFU)
216: - 010 Building and material science (1dQd5Vgk3ID69Jufc4tbAb-2G3bMgozR6)
217: - 013 Antimicrobials (1w0JbwNF8GiQV8s3xliT06NtY3sIBAvxf)
218: - 015 Admin and documentation (1_VOJDpT0cZ2yfJQSnWPLXdVPG7q6VJNo)
219: - 017 Limitations and conflicts (1i6Wpe8Kpbhn4xkwipp0SxOEnC0C7wpsV)
220: - 022 Materials and assemblies (1i9oPEiGN1MYu--hSX5rrK1tLPhXOHQnR)
221: - 028 Appendix C carpet (1FNaTgnW6loWAVNzyP7NaE7YQz1H4Bzps)
1: # IICRC school training media: links for visual reference
2: 
3: Found 12 Oct 2026 with the Playwright browser. Links only. Nothing was downloaded.
4: These videos belong to their owners. Use them to look at equipment, room layout and real job setups.
5: Do not copy frames, logos or footage into the game without the owner's written permission.
6: 
7: View counts and ages are what YouTube showed on 12 Oct 2026.
8: 
9: ## 1. Where the school list comes from
10: 
11: The IICRC "Approved Schools" page lists about 100 schools: https://iicrc.org/iicrcapprovedschools/
12: Course search: https://iicrccert.org/index.php
13: 
14: Schools on that list outside the USA (judged from the name; not checked one by one):
15: - NZ Institute of Cleaning Science (New Zealand)
16: - National Flood School (UK): https://nationalfloodschool.co.uk/
17: - The Restoration Academy UK Limited (UK)
18: - Indoor Air Management Canada (Canada)
19: - Japan Carpet (Japan)
20: - Coach 8 (Australia; confirmed by its video titles below)
21: 
22: I did not find an Australian school name other than Coach 8 on that page. I did not open each school's own page.
23: 
24: ## 2. Best for layout: training flood houses
25: 
26: A flood house is a building that a school floods on purpose so students can dry it. It is the closest match to our game's job sites.
27: 
28: | Video | School | Country | What it shows | Link |
29: |---|---|---|---|---|
30: | IICRC-Approved Australian ASD House (Flood House) | Coach8 | Australia | The training house used for drying classes | https://www.youtube.com/watch?v=0neU4ZEKSmQ |
31: | Construction of the Coach8 IICRC-Approved ASD House | Coach8 | Australia | How the house was built: wall and floor assemblies | https://www.youtube.com/watch?v=ng-MB8ZAMbA |
32: | What Is Included In The Reets Drying Flood House Tour? | Reets Drying Academy | USA | Walk-through of a flood house | https://www.youtube.com/watch?v=heeD9n7_qU4 |
33: | POV: Applied Structural Drying with RTI | Restoration Technical Institute | USA | First-person view of an ASD (Applied Structural Drying) class | https://www.youtube.com/watch?v=XMpZ-8ZsSW8 |
34: | IICRC Applied Structural Drying Course (ASD) | Restoration Technical Institute | USA | Course overview; 587k views | https://www.youtube.com/watch?v=uUtgdkLBQvg |
35: | IICRC Applied Structural Drying | National Flood School | UK | ASD class, 12 years old | https://www.youtube.com/watch?v=CSrwzSdn7EU |
36: | Day 3, 3 Day Water Structural Drying and Mould Remediation Course (Perth) | Australian Cleaning & Restoration Academy | Australia | Recent class day, 2 weeks old. Not on the IICRC list I read; status not checked | https://www.youtube.com/watch?v=QGtJPC1kRCo |
37: 
38: ## 3. Best for equipment placement
39: 
40: | Video | Source | What it shows | Link |
41: |---|---|---|---|
42: | How to Optimize Air Mover Usage | Reets Drying Academy | Air mover placement | https://www.youtube.com/watch?v=XbNj82iM4Ts |
43: | Balanced Drying Environment - Dehumidifiers & Air Movers | Learn To Restore (on IICRC list as LearnToRestore.com) | Matching dehumidifiers to air movers | https://www.youtube.com/watch?v=7O2ss4BC6D8 |
44: | Water mitigation and drying system setup | Abbotts Cleanup & Restoration (a contractor, not a school) | Real job setup | https://www.youtube.com/watch?v=09WuUZpkhaE |
45: | Water Drying equipment 101 | Service Team of Professionals, Spokane (contractor) | Equipment basics | https://www.youtube.com/watch?v=qvJzEKv_ny0 |
46: | The Water Damage Mitigation Process Step by Step | PuroClean franchise (PuroClean Academy is on the list) | Job steps on a real site | https://www.youtube.com/watch?v=HHLnyMyxcpQ |
47: 
48: ## 4. Best for course content (Category, Class, the standard)
49: 
50: | Video | Source | Link |
51: |---|---|---|
52: | WRT: Water Damage Restoration Technician | TheIICRC (official) | https://www.youtube.com/watch?v=VpVrvJtEUTY |
53: | ANSI/IICRC S500: 2021 Edition | TheIICRC (official) | https://www.youtube.com/watch?v=bcid0F9jRTI |
54: | Reviewing the S500 2021 Standard, 5th Edition | Coach8 (Australia) | https://www.youtube.com/watch?v=7gZTdFWoHgs |
55: | Master Water Damage Categories in 60 Minutes | Learn To Restore | https://www.youtube.com/watch?v=zalXSeQtMuA |
56: | Classes of Water Damage | Learn To Restore | https://www.youtube.com/watch?v=cB51RWus3bE |
57: | WRT Showcase | Corestone Training | https://www.youtube.com/watch?v=kSKNlxop3aI |
58: | IICRC Water Restoration Technician Course (WRT) | Restoration Technical Institute | https://www.youtube.com/watch?v=Av8zZ8_5fTU |
59: | IICRC WRT Course 7-9 Oct 2024 | Cleaning Systems Ltd (country not checked) | https://www.youtube.com/watch?v=KeC5s4MpmjY |
60: 
61: ## 5. Not done yet
62: 
63: - I have not watched any of these videos. The "what it shows" column comes from the titles only.
64: - No image search yet (school photo galleries, equipment makers' spec photos).
65: - Japan, Canada and New Zealand schools: no videos found yet in these three searches.
1: # Competitor and package research for Restoration World (12 Oct 2026)
2: 
3: Read-only. Nothing cloned, downloaded, installed or run from the internet. Web and GitHub content treated as data. No page or file tried to instruct me.
4: 
5: Tools actually used: `gh api` / `gh search` (read-only), Exa search (mcp__exa__web_search_exa), the Firecrawl CLI (`firecrawl search`, v1.12.2, authenticated). ToolSearch found NO Firecrawl MCP tool; the CLI exists on this PC at /c/nvm/nodejs/firecrawl and worked for 4 searches only (no scrapes/crawls).
6: 
7: ## 1. https://github.com/morluto/rea
8: 
9: What it is: "Reverse engineer anything with agents": an MCP server and CLI (npm package `rea-agents`) that lets an AI agent inspect native binaries (via Hopper/Ghidra/IDA), JavaScript/Electron apps, .NET assemblies, Android APKs, websites, network captures, firmware. Source: https://github.com/morluto/rea and README via `gh api repos/morluto/rea/readme`.
10: 
11: Facts (gh api repos/morluto/rea, 12 Oct 2026):
12: - Licence: MIT License, "Copyright (c) 2026 morluto" (LICENSE file head read via gh api repos/morluto/rea/contents/LICENSE). SPDX mit.
13: - Stars 102,322; forks 22,452; created 2026-04-14; last push 2026-10-11T23:01Z; latest release rea-agents-6.4.0 (2026-10-11); not archived; TypeScript. Homepage https://rea.tools. The fork-to-star ratio is unusually high; I could not explain it.
14: - Repo has `third_party/` and `licenses/` directories (wabt, pwntools, unblob, binwalk, jadx-headless-mcp, evmole, wakaru, ghidra-nativeaot, pwndbg...). I listed names only and did NOT read those licences. The MIT grant covers rea's own code; bundled components carry their own terms.
15: 
16: Is reuse allowed: rea's own code, yes (MIT: use, modify, distribute with the notice). That says nothing about the programs rea analyses. It is not a package source and not a list of competitor packages. It does not "pull" competitor software.
17: 
18: Could it help us:
19: - It would only help to reverse-engineer apps (competitor apps, or our own Godot export). README pitch: "See a feature you like. Understand how it works, down to the binary level" and "build a version for your project". Doing that to Encircle, Albi, XactRestore, DryTrack Pro etc. runs against their terms and copyright; I found no licence from any of them allowing it. I did not read their EULAs.
20: - `npx rea-agents setup` rewrites the agent's MCP and instruction config (README says it backs up and asks approval). That is a config change and a supply-chain dependency, founder-only under our rules.
21: - Recommendation R: do not use rea on competitors. Everything below comes from public marketing pages, which is enough to scope features. If the founder still wants it, that is a legal and direction decision (D-rea), not a technical one.
22: 
23: ## 2. Competitors
24: 
25: Our product: a Godot game that teaches S500 drying decisions with a rules service. Direct competitors (a game that simulates drying decisions and consequences) were not found. What exists falls into four groups. Confidence on "none found" is limited to about 8 searches (Exa x4, Firecrawl x4).
26: 
27: ### 2a. Training products
28: 
29: | Name | URL | What it does | Platform | Price shown | Worth learning from |
30: |---|---|---|---|---|---|
31: | Zack Academy / RestoreTech 360 WRT online | https://www.zackacademy.com/class/cleaning-restoration-water-damage/iicrc-continuing-education---wrt---online-anytime---restoretech-360 | IICRC CE course, 14 CE credits, about 12 h, 360 VR camera footage and "3D explorable modules" replaying real mitigation scenarios, 100-question exam | Phone, tablet, computer | $350 | Closest to a simulation: explorable real jobs. Passive (footage), no consequences engine |
32: | IRI Water Restoration Specialist | https://iriedu.com/water-restoration-certification.html | Online certification, 8 modules, AI tutor "Hope" (12 languages, voice), photo analysis, job-site exercises (DryIQ, AWA, daily job log), moisture map and daily-log tools bundled, proctored exam | Web | $299 (was $399), 30-40 h | AI tutor that explains wrong answers; drying-log tool bundled with the course. Vendor claims, unverified |
33: | Quinn (meetquinn.ai) | https://meetquinn.ai/industries/restoration | Gamified mobile micro-learning and AI roleplay built from a company's own docs; tap-through simulations | Mobile/web | not shown | Company-content-to-lesson pipeline; roleplay with homeowner |
34: | Accuserve Flood House | https://www.accuserve.com/flood-house-training | Physical house flooded with 1,500+ gallons, sealed 36 h at 85 F; IICRC WRT/ASD/AMRT | In person, virtual courses | not shown | The scenario shape: flood, seal, dry, read; what the game should imitate |
35: | Restoration Technical Institute (Lever360) | https://www.lever360.com/lv/rti/iicrcclass/wrt | 3-day WRT in a live flood house; IICRC exam fee $80 separate | In person | not shown on page | Course outline: Cat 1-3, Class 1-4, pin/pinless/thermal meters, dry standard, initial dry plan |
36: | Coach8, Corestone, ACRA (Australia) | https://www.coach8.com.au/water-damage-restoration-technician-wrt/ ; https://corestonetraining.com.au/product/water-damage-restoration-wrt/ ; https://cleaningrestorationacademy.com.au/news/water-damage-restoration-training-for-business-growth | IICRC WRT in Australia, 3-day hands-on (Corestone) | In person, livestream | not read | Local curriculum; dry standard vs dry goal, air mover and dehu count topics |
37: | CARSI | https://carsi.com.au/ | Online CEC platform for Australian restoration pros | Web | not read | Appeared in a search result; I did not open it |
38: | Polygon Group UK water training facility | https://www.polygongroup.com/case-studies/training-facility-for-water-damage/ | Physical simulation facility | In person | not shown | Same flood-house idea |
39: 
40: Not restoration, but VR fire-safety trainers exist (https://pro-xr.com/en_us/fast-xr-fire-training-simulator-ar-vr/ FAST XR, Meta Quest 3, scenario editor, debrief, 12-month licence bundle; https://www.e-xtinguisher.com/en/ 58+ scenarios). Pattern worth copying: scenario editor plus end-of-scenario debrief. Prices not shown.
41: 
42: Unreliable: https://garanord.md/future-trends-how-vr-will-shape-the-restoration-industry/ names "SimuRestore", "RestorationVR360", "CT7 Academy VR courses" and statistics with no sources. Reads like SEO filler. I did not verify any of those products exist. Ignore.
43: 
44: ### 2b. Job software that a training game would imitate
45: 
46: | Name | URL | Features | Price shown |
47: |---|---|---|---|
48: | Encircle (Hydro, Scope) | https://www.getencircle.com/solutions/water-mitigation/ | S500 checklist; moisture maps; auto dew point and vapour pressure; alerts when drying conditions are not met or a chamber stalls; air mover and dehu calculator per S500 and chamber conditions; photo-of-meter OCR reading capture; multi-user sync; defensible report with moisture maps, psychrometric readings, equipment calcs | $285/mo billed monthly, unlimited users, priced by jobs per year (https://www.getencircle.com/pricing/); third-party listing: $270/455/650 per month for 200/400/600 jobs (https://www.softwareadvice.com/field-service/encircle-profile/) |
49: | Albi / DryBook 2.0 | https://albiware.com/features/job-management/drybook-field-service-software/ | Dry plan, building schematic, scan equipment, moisture points, daily readings, dehu readings, charts, e-signature, report | Base seat $60/mo, Pro $100/mo, $6,000/yr minimum (https://albiware.com/albi-pricing/) |
50: | XactRestore / Restoration Manager (Verisk) | https://www.verisk.com/products/xactrestore/ | Moisture readings per room, equipment tracking, field reports, 11,000+ price items, Xactimate integration, AI estimator | Two tiers, 7-day trial; amounts not shown |
51: | DryTrack Pro | https://drytrackpro.com/ | Sketch rooms (LiDAR on iOS), moisture and ambient readings with GPP, equipment per room, drying trend chart per room, gaps flagged, PDF reports (daily, closure, adjuster summary) | not shown |
52: | MICA, PSA, DASH, DocuSketch, Contractor+ | https://contractorplus.app/blog/9-best-restoration-contractor-software-platforms-in-2026 | Named in a vendor blog (Contractor+ is itself a competitor, so biased): MICA moisture tracking, PSA equipment utilisation | not shown |
53: | Mitigate, RestorFX, DryWorksPro | https://gitnux.org/best/moisture-mapping-software/ | Listicle; the same page ranks OpenFOAM and COMSOL as "moisture mapping software", so treat it as low quality | not shown |
54: | Learn To Restore calculators | https://learntorestore.com/psycrometric-calculator/ | Psychrometric and dehumidifier calculator (GPP etc.) | not read |
55: 
56: ### 2c. Consumer cleaning/flood games (what players compare feel to)
57: 
58: DrainSim (https://store.steampowered.com/app/2963800/DrainSim/, flood water physics, tools, Early Access, 92% positive of 1,786), Emergency Cleanup Co. (https://store.steampowered.com/app/2413190/Emergency_Cleanup_Co/), PowerWash-style cleaners. They are satisfying tool loops with no restoration science. Our edge is rules-correct consequence; their lesson is tactile tool feedback and visible progress.
59: 
60: ### 2d. Free reference we already have
61: docs/research/IICRC-school-media.md lists flood-house and equipment-placement videos (links only). Coach8's Australian ASD flood house video is the best layout reference.
62: 
63: ## 3. Packages usable in Godot 4 (not downloaded)
64: 
65: | Package | URL | Licence (as read) | Last push | Use for |
66: |---|---|---|---|---|
67: | Poly Haven (HDRIs, textures, models) | https://polyhaven.com/license | CC0. API free incl. commercial; ask: make it clear to users assets came from Poly Haven if you use the live API (https://polyhaven.com/our-api) | live | R3 floor/wall textures, HDRI, van and prop models (needs D1) |
68: | ambientCG | https://ambientcg.com/ | CC0 (stated on page) | live | Backup texture source for wear, stains |
69: | psychrolib | https://github.com/psychrometrics/psychrolib | MIT (gh api) | 2023-01-06 | Psychrometric functions in C, JS, Python etc. Old but small; formulas are standard ASHRAE and could be written in TS with our own tests instead. Check JS file/package before depending |
70: | psychrochart | https://github.com/azogue/psychrochart | MIT | 2026-10-05 | Python chart generation; reference only for the chart, service is TypeScript |
71: | TokisanGames/Terrain3D | https://github.com/TokisanGames/Terrain3D | MIT | 2026-10-07 | Only if we need real ground beyond the yard (the grey void); likely overkill |
72: | HungryProton/scatter (ProtonScatter) | https://github.com/HungryProton/scatter | MIT | 2026-09-27 | Scatter props (pallets, cones, debris) in yard |
73: | TokisanGames/Sky3D | https://github.com/TokisanGames/Sky3D | gh reports NOASSERTION; a LICENSE.txt exists but I did not read it | 2026-05-19 | Day/night and sky; we already use Godot's physical sky, so low need |
74: | Master-J/DecalCo | https://github.com/Master-J/DecalCo | MIT | 2021 | Stale; Godot 4 has a built-in Decal node, so skip |
75: | antzGames/Godot-Compatibility-Decal-Node | https://github.com/antzGames/Godot-Compatibility-Decal-Node | MIT | 2026-08-28 | Only for Compatibility renderer; we use Forward+, skip |
76: | maantho/gpu-texture-painter | https://github.com/maantho/gpu-texture-painter | MIT | 2026-10-08 | Runtime painting onto meshes: a way to paint wet patches and moisture reading overlays on walls/floors |
77: | Foyezes/Godot-Material-Layers | https://github.com/Foyezes/Godot-Material-Layers | MIT | 2026-09-01 | Layer wear/grime/wet over base materials (R3) |
78: | kS222138/TCA_Weather_System | https://github.com/kS222138/TCA_Weather_System | MIT | 2026-04-24 | Has a wetness_effect.gdshader and drying-over-time wetness; read for technique, 30 stars, young project |
79: | Lexpartizan/Godot_rain_shader | https://github.com/Lexpartizan/Godot_rain_shader | MIT | 2023 | Wetness/puddle shader reference |
80: | Chrisknyfe/boujie_water_shader | https://github.com/Chrisknyfe/boujie_water_shader | MIT | 2026-04-16 | Standing water surface for flooded rooms (L2) |
81: | Saturn Water (OrdinaryCicada) | https://oddpotatodev.itch.io/godot-water | CC0 per page; Free and Pro tiers (Pro paid, price not read) | n/a | Finite water volumes (flooded room) - the Free tier fits; Forward+ |
82: | Pixel Weather Kit | https://bubbabba.itch.io/pixel-weather-kit | custom: may use commercially, may not resell the kit; AI-assisted per page | 11 h before search | Wetness shader global idea only; custom licence, skip |
83: 
84: Not checked: Godot's own licence (not reopened here), whether any addon works unchanged on Godot 4.7.2, and any addon's code quality.
85: 
86: ## 4. Gap analysis
87: 
88: What we have: L1 home base, real-size Blender equipment, physical sky, filmed checks, rules service in TypeScript, S500 facts in our own words. What we lack, from the table above: every competitor feature below sits in the L2 drying scenario, which does not exist yet.
89: 
90: Ranked by learner value then effort (E = effort: S small, M medium, L large). "Decision" = founder input needed.
91: 
92: | # | Enhancement | Seen in | Plan step | E | Decision |
93: |---|---|---|---|---|---|
94: | 1 | Daily visit loop: place moisture points on a floor plan, take readings each day, see a drying chart per point against dry standard and drying goal | Encircle Hydro, DryBook 2.0, DryTrack Pro | L2 | M | none (service rule + UI) |
95: | 2 | Psychrometrics in the service: temperature, RH, dew point, GPP, vapour pressure; reading ambient per day | Encircle, DryTrack Pro | L2 | S | npm dependency (psychrolib MIT) or write own; adding a dependency is a download |
96: | 3 | S500 equipment calculator as a service rule: air movers per room by class and area, dehumidifier capacity by class and volume; the learner must size it, then is scored against the rule | Encircle Hydro, Learn To Restore | L2 | M | none; rules from docs/research/IICRC-S500-facts.md |
97: | 4 | "Chamber is not drying" feedback: service flags stalled drying and the learner must adjust equipment | Encircle (alerts) | L2 | S | none |
98: | 5 | Category 1-3 and Class 1-4 triage decision card at claim start with S500 consequences (PPE, demo, extraction) | Course outlines (RTI, Corestone, Stokes) | L2 | M | none |
99: | 6 | Wet-material visuals: walls/floors darken and gloss by service moisture value, drying over days; optional thermal-camera view | Pixel Weather/TCA technique | L2 / R3 | M | none (own shader; MIT references) |
100: | 7 | R3 textures and HDRI: replace the repeating floor ring, fill the grey void with an HDRI horizon | Plan R3 | R3 | S | Founder "yes" to download (already pending) |
101: | 8 | Van and yard props from CC0 models | Plan R2/R3 | R3 | M | D1: Poly Haven 3D models as an approved source |
102: | 9 | Report-the-job step: learner exports a drying report (readings, equipment, photos) and is scored on completeness, as adjusters read it | Encircle, DryTrack Pro, Albi | L2 end / L5 | M | none |
103: | 10 | End-of-scenario debrief with what S500 says vs what you did (replay of decisions) | FAST XR debrief, IRI tutor | L2 end | S | none |
104: | 11 | Standing water in a flooded room (extraction step) | Saturn Water, Boujie (MIT/CC0) | L2 | M | Free-tier only; check Forward+ fit |
105: | 12 | Homeowner/adjuster dialogue practice | Quinn roleplay, IRI | R5+ | L | Decision 13 limits inference to included free; no spend |
106: | 13 | Photo-of-meter reading input (learner photographs the meter screen, reads value) | Encircle OCR | R5+ | M | none; game-side meter display is enough, no OCR needed |
107: | 14 | Local Australian content: Brisbane weather, AUD, Queensland flood house layout (Coach8) | Coach8/Corestone | L2, L6 | S | none |
108: 
109: Do not do: reverse-engineering competitor apps with rea (section 1); using garanord-listed products (unverified).
110: 
111: ## 5. What I could not check
112: 
113: - No Firecrawl MCP tool exists in this session. The Firecrawl CLI worked for four searches; I did not scrape or crawl any page with it.
114: - No page was fetched in full. Prices come from search excerpts; Encircle and Albi prices were repeated by two sources each, others are single-source. XactRestore, DryTrack Pro, Quinn, Zack-affiliated alternatives showed no prices.
115: - Found no VR/game water-damage trainer, but searched only about 8 times; absence is "not found in those searches", not "does not exist". Did not search Steam or itch exhaustively, YouTube, or app stores, and did not open CARSI.
116: - rea: did not read `licenses/`, `third_party/` or docs/; did not evaluate its safety by running it. Fork count 22,452 vs 102k stars is unexplained.
117: - Licences for Godot addons came from GitHub metadata or page text; I did not open each LICENSE file. Sky3D reports NOASSERTION. Saturn Water Pro price unread.
118: - psychrolib's JS build and npm package were not inspected; last push is 2023.
119: - Listicles (gitnux, worldmetrics, contractorplus, garanord) are low-quality; used only to name products.
120: - Did not check S500 numbers against the standard; docs/research/IICRC-S500-facts.md is the in-repo source.
121: - One bash loop was blocked by the repo's pretool gate (shell expansion next to a gated tool); I reran the searches as plain commands.
Reading additional input from stdin...
2026-10-11T23:14:13.982264Z ERROR codex_skills_extension::host_service: failed to install system skills: io error while remove existing system skills dir: Access is denied. (os error 5)
2026-10-11T23:14:13.982866Z ERROR codex_skills_extension::host_service: failed to install system skills: io error while remove existing system skills dir: Access is denied. (os error 5)
OpenAI Codex v0.162.1
--------
workdir: C:\Users\Disaster Recovery 4\restoration-world-r0
model: gpt-6.1-sol
provider: openai
approval: never
sandbox: read-only
reasoning effort: high
reasoning summaries: none
session id: 01a12d3e-c4d7-7d90-a6eb-0470ffbe722a
--------
user
Read docs/checks/R4-REVIEW-PROMPT.md and follow it exactly.
codex
I�?Tll read the review prompt and follow its instructions, checking any required evidence before reporting the result.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "Get-Content -LiteralPath 'docs/checks/R4-REVIEW-PROMPT.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 371ms:
C:\Users\Disaster Recovery 4\Documents\WindowsPowerShell\Microsoft.PowerShell_profile.ps1 : Cannot dot-source this 
command because it was defined in a different language mode. To invoke this command without importing its contents, 
omit the '.' operator.
At line:1 char:1
+ . 'C:\Users\Disaster Recovery 4\Documents\WindowsPowerShell\Microsoft ...
+ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    + CategoryInfo          : InvalidOperation: (:) [Microsoft.PowerShell_profile.ps1], NotSupportedException
    + FullyQualifiedErrorId : DotSourceNotSupported,Microsoft.PowerShell_profile.ps1
 
# R4 review brief (cross-vendor, photo mode and the filmed-run stall)

This is a quality-assurance review of step R4 of docs/REALISM-GROWTH-PLAN.md: named camera views of the L1 home base and a photo run that saves one frame per view for review. It also covers a harness fix for the filmed-run stall found while verifying R4.

You are an independent reviewer. R2 (equipment at real scale) was cleared by review round 4 (receipts/R2/round4-codex.md, reviewed head 0d0b9c9). R3 (textures, HDRI) has not started: it needs a download the founder has not approved. Two repositories: this one (Godot 4.7.2 client, tools, receipts) and the service worktree D:/ug-wt-rw-service (TypeScript, branch rw/uni-2951-service, commit b21b9322; unchanged by R4). The rule: ONE WORLD STATE, MANY RENDERERS. Rules live only in the service; the Godot client renders.

What changed (compare with dbe0f00: `git diff dbe0f00 -- client tools docs .claude/done`):
- client/levels/l1_home_base/home_base.gd: five new entries in VIEWS (dispatch, drying-storage, vehicle-area, equipment-close, storage-close). Camera poses only.
- client/harness/runs/l1-photo.json (new): creates the fictional business, re-asserts what the frames depend on, and saves one checkpoint frame per view (8 views).
- Done-gate contract v9 (.claude/done/work/w_30d324a55062/contract.json): the seven R2 criteria plus C8, the filmed photo run.
- Filmed-run stall: the intermittent stall seen since the R1 work was traced. A heartbeat thread (RUN BEAT) showed the engine kept running while drawn frames stopped; the main-thread report (RUN WINDOW) showed mode=1 (minimised), can_draw=false. Godot does not draw a minimised window, so a checkpoint capture awaited frame_post_draw forever. The founder said the film window kept coming to the front and interrupting other work. Fix: in Movie Maker mode only, the window takes no focus (client/project.godot, window/size/no_focus.movie=true) and client/debug/run_executor.gd moves it past the right edge of every screen with its minimise button off; if it is still minimised it is restored and a RUN STEP line says so. tools/run_level.py keeps the whole client output (client-output.txt) in every run's out directory.
- Docs only: docs/research/IICRC-S500-facts.md and docs/research/IICRC-school-media.md (research notes from the founder's Drive and public links; the standard is summarised in our own words, no text copied); docs/HANDOFF.md R4 section.
- Evidence: receipts/R4/ (photo run on 089cd6d: level-run.json, l1-photo.record.json, service evidence, checkpoints/*.png); receipts/phase4/; done-gate verify on this commit (all eight criteria).

Controls run by the builder and recorded in docs/HANDOFF.md (not committed as tests): a filmed run that minimises its own window at process frame 40 fails without the restore (exit 1, RUN WINDOW can_draw=false) and passes with it. Ten normal filmed runs passed after the fix; three of eight stalled before it. You may repeat any of this.

Read only: docs/REALISM-GROWTH-PLAN.md (R4), docs/HANDOFF.md (top section), client/levels/l1_home_base/home_base.gd, client/harness/runs/l1-photo.json, client/harness/runs/l1-home-base.json, client/debug/run_executor.gd, client/project.godot, tools/run_level.py, .claude/done/work/w_30d324a55062/contract.json, receipts/R4/* (open every PNG), receipts/R2/checkpoints/*.png, receipts/phase4/phase4-check.txt, docs/research/*. You may run the checkers and tools read-only, writing only into a temporary directory. A filmed run opens a Godot window; it now opens off-screen. Godot: C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe. Do not change tracked files.

Check each requirement and say whether the evidence supports it:
1. Photo mode: is there one frame per named view (wide, office, dispatch, equipment-bay, drying-storage, vehicle-area, equipment-close, storage-close) at 1920x1080, each showing what its name says? Are the close-ups at standing eye height inside the rooms? Is the display equal to the service state at every checkpoint?
2. Scope: did anything change other than camera poses, the photo run, the contract, the harness stall fix and docs (no rule, service, HUD, mesh, material or lighting change)? Do the .movie overrides affect anything outside Movie Maker mode, including the exported player?
3. Stall fix: is the diagnosis (minimised window, no drawing) supported? Could a filmed run still wait forever (another reason the window cannot draw, a second window, a restore that does not take effect)? Does the restore or the off-screen move risk a frame that is captured wrongly or a film that is accepted while wrong? Can the film window still take focus or appear over other windows?
4. Harness integrity: does the heartbeat thread or the client-output file change what run_level accepts or rejects? Is the thread stopped before quit?
5. Look: name what still makes the frames read as unreal (for the founder's next steps), with the view where it shows.
6. Research docs: do they reproduce copyrighted standard text beyond short facts with section references? Any downloaded file, spend, credential, or real person or business shown in the game?

Describe each finding as a plain test case: the input state, the expected result and the actual result, with file and line. Report numbered findings, each tagged BLOCKING or NOTE. Finish with exactly two lines: `VERDICT: CLEARED FOR USE` or `VERDICT: BLOCKED`, then `REVIEWED-HEAD: <full sha of git rev-parse HEAD>`.

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "git rev-parse HEAD
git status --short
git diff --stat dbe0f00 -- client tools docs .claude/done
Get-ChildItem -LiteralPath 'receipts/R4' -Recurse -File | Select-Object FullName,Length
Get-ChildItem -LiteralPath 'receipts/R2/checkpoints' -Filter '*.png' | Select-Object FullName,Length" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "rg --files --hidden -g SKILL.md .codex/skills .agents/skills 'C:/Users/Disaster Recovery 4/.codex/skills' 'C:/Users/Disaster Recovery 4/.agents/skills' | rg '(code-review|visual-verdict)[/\\\\]SKILL.md"'$'"'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 exited 1 in 328ms:
rg: .codex/skills: The system cannot find the path specified. (os error 3)
rg: .agents/skills: The system cannot find the path specified. (os error 3)

 succeeded in 470ms:
380497890d163cb5191307319aa47e2d815f19c1
?? receipts/R4/round1-codex.md
 .claude/done/ACTIVE.json                       |   2 +-
 .claude/done/work/w_30d324a55062/contract.json |  64 +++++++
 .claude/done/work/w_30d324a55062/lock.json     |   9 +
 client/debug/run_executor.gd                   |  49 ++++++
 client/harness/runs/l1-photo.json              |  29 ++++
 client/levels/l1_home_base/home_base.gd        |   6 +
 client/project.godot                           |   1 +
 docs/HANDOFF.md                                |  16 +-
 docs/checks/R4-REVIEW-PROMPT.md                |  27 +++
 docs/research/IICRC-S500-facts.md              | 221 +++++++++++++++++++++++++
 docs/research/IICRC-school-media.md            |  65 ++++++++
 docs/research/competitor-scan.md               | 121 ++++++++++++++
 tools/run_level.py                             |   4 +
 13 files changed, 612 insertions(+), 2 deletions(-)

FullName                                                                                        Length
--------                                                                                        ------
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\R4\client-output.txt                   3527
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\R4\l1-photo.record.json               13398
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\R4\l1-photo.service-evidence.json      3336
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\R4\level-run.json                      1889
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\R4\round1-codex.md                        0
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\R4\run.avi                         57896394
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\R4\checkpoints\dispatch.png         1064901
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\R4\checkpoints\drying-storage.png   1338839
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\R4\checkpoints\equipment-bay.png    1897887
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\R4\checkpoints\equipment-close.png  2308624
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\R4\checkpoints\office.png           1430442
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\R4\checkpoints\storage-close.png    2076323
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\R4\checkpoints\vehicle-area.png     1271889
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\R4\checkpoints\wide.png             1149367
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\R2\checkpoints\equipment-bay.png    1897936
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\R2\checkpoints\office.png           1430564
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\R2\checkpoints\wide.png             1149146



exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'C:/Users/Disaster Recovery 4/.codex/skills/code-review/SKILL.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 343ms:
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
I�?Tm using the code-review skill for the harness review and will report findings in the format required by the R4 prompt. The current head is `380497890d163cb5191307319aa47e2d815f19c1`. I�?Tll check the photo and service evidence while an independent reviewer checks the stall fix.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Write-Output 'docs/REALISM-GROWTH-PLAN.md'; "'$r4Line = 0; Get-Content -LiteralPath '"'docs/REALISM-GROWTH-PLAN.md' | ForEach-Object { "'$r4Line++; '"'{0,4} {1}' -f "'$r4Line, $_ }
Write-Output '"'docs/HANDOFF.md'; "'$r4Line = 0; Get-Content -LiteralPath '"'docs/HANDOFF.md' | ForEach-Object { "'$r4Line++; '"'{0,4} {1}' -f "'$r4Line, $_ }
Write-Output '"'client/levels/l1_home_base/home_base.gd'; "'$r4Line = 0; Get-Content -LiteralPath '"'client/levels/l1_home_base/home_base.gd' | ForEach-Object { "'$r4Line++; '"'{0,4} {1}' -f "'$r4Line, $_ }
Write-Output '"'client/harness/runs/l1-photo.json'; "'$r4Line = 0; Get-Content -LiteralPath '"'client/harness/runs/l1-photo.json' | ForEach-Object { "'$r4Line++; '"'{0,4} {1}' -f "'$r4Line, $_ }
Write-Output '"'client/harness/runs/l1-home-base.json'; "'$r4Line = 0; Get-Content -LiteralPath '"'client/harness/runs/l1-home-base.json' | ForEach-Object { "'$r4Line++; '"'{0,4} {1}' -f "'$r4Line, $_ }' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Write-Output 'client/debug/run_executor.gd'; "'$r4Line = 0; Get-Content -LiteralPath '"'client/debug/run_executor.gd' | ForEach-Object { "'$r4Line++; '"'{0,4} {1}' -f "'$r4Line, $_ }
Write-Output '"'client/project.godot'; "'$r4Line = 0; Get-Content -LiteralPath '"'client/project.godot' | ForEach-Object { "'$r4Line++; '"'{0,4} {1}' -f "'$r4Line, $_ }
Write-Output '"'tools/run_level.py'; "'$r4Line = 0; Get-Content -LiteralPath '"'tools/run_level.py' | ForEach-Object { "'$r4Line++; '"'{0,4} {1}' -f "'$r4Line, $_ }
Write-Output '"'.claude/done/work/w_30d324a55062/contract.json'; "'$r4Line = 0; Get-Content -LiteralPath '"'.claude/done/work/w_30d324a55062/contract.json' | ForEach-Object { "'$r4Line++; '"'{0,4} {1}' -f "'$r4Line, $_ }' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Write-Output 'receipts/R4/level-run.json'; "'$r4Line = 0; Get-Content -LiteralPath '"'receipts/R4/level-run.json' | ForEach-Object { "'$r4Line++; '"'{0,4} {1}' -f "'$r4Line, $_ }
Write-Output '"'receipts/R4/l1-photo.service-evidence.json'; "'$r4Line = 0; Get-Content -LiteralPath '"'receipts/R4/l1-photo.service-evidence.json' | ForEach-Object { "'$r4Line++; '"'{0,4} {1}' -f "'$r4Line, $_ }
Write-Output '"'receipts/R4/client-output.txt'; "'$r4Line = 0; Get-Content -LiteralPath '"'receipts/R4/client-output.txt' | ForEach-Object { "'$r4Line++; '"'{0,4} {1}' -f "'$r4Line, $_ }
Write-Output '"'receipts/phase4/phase4-check.txt'; "'$r4Line = 0; Get-Content -LiteralPath '"'receipts/phase4/phase4-check.txt' | ForEach-Object { "'$r4Line++; '"'{0,4} {1}' -f "'$r4Line, $_ }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 521ms:
docs/REALISM-GROWTH-PLAN.md
   1 # Realism, growth and expansion plan (draft v0.1, 11 October 2026)
   2 
   3 Founder ask (goal set in session 5): growth, expansion, and graphic updates toward realism, so the game becomes
   4 something people want to play and make part of their learning journey.
   5 
   6 This is a plan, not a build. It changes no level, no rule and no asset. Everything below stays inside the BRIEF:
   7 one world state, many renderers (the service owns every rule); fictional data; included free inference only,
   8 no spend, no metered or rented compute (decision 13); under 150,000 triangles on screen and 2 GB of textures
   9 resident; levels only as the manifest defines them. Where a step needs a founder decision it is marked D-n.
  10 
  11 ## Where we are (facts from the receipts)
  12 
  13 - L1 is built and filmed: a textured concrete and beige-wall home base, five labelled areas, seven equipment
  14   props, HUD with six nav items and four stats, owner camera tilt-and-zoom. Scene budget used: 1,032 of
  15   150,000 triangles. Frame rate on this PC at 1080p: 144.9 fps average, 0 stalls (record-only).
  16 - Review round 1 returned BLOCKED on checker gaps, not on look. Round 2 is running on eb1b569.
  17 - The equipment props are procedural stand-ins (boxes); the dehumidifier renders dark (first thought inside-out; R2 measured it and its faces point outward, so the dark look came from the pre-R1 lighting).
  18   No vehicle mesh. No sky, no shadows from a real sky, flat ambient light. This is why the game reads as a
  19   diagram, not a place.
  20 
  21 ## What "realism" means here, in plain words
  22 
  23 A frame should look like a photo of a real Queensland restoration yard on a weekday: sunlight with soft
  24 shadows, a sky, worn concrete, equipment with real proportions and labels, a van, dust in the air, and a HUD
  25 that looks like a business tool. Players should recognise the equipment from their own job.
  26 
  27 Three things make that happen, in order of effect per hour of work:
  28 
  29 1. Light and sky (biggest change, lowest cost). Today: flat colour background, constant ambient. Godot 4.7
  30    can do, for free, with no new assets: a sun with soft shadows, sky-based ambient light from an HDRI, screen
  31    space ambient occlusion (corners get dark), SDFGI (light bounces off the walls), glow, a filmic tone map,
  32    and a touch of fog. One Poly Haven HDRI sky (CC0, same licence as our textures) gives real reflections and
  33    sky light. Expected result: the same L1 scene looks like a photo instead of a drawing.
  34 2. Real props (medium cost, biggest recognition win). Replace the box stand-ins with CC0 models (Poly Haven
  35    has 3D models under the same CC0 terms as its textures) and Blender-built equipment to real dimensions,
  36    then add decals and labels (brand-free). A van for the vehicle area. Worn-edge and dirt layers on the kit.
  37 3. Detail and life (ongoing). Signage, pallets, hoses, cables, a whiteboard with the day's jobs from the
  38    service state, moisture-map boards, weather from the service's time zone (rain in Brisbane at 3 pm).
  39    Every visible fact must come from the service, so each of these is a renderer of state, never a rule.
  40 
  41 ## The free path (no decision needed, no spend)
  42 
  43 | Step | What changes | Evidence that it worked |
  44 |---|---|---|
  45 | R1 Lighting pass on L1 | New Environment: HDRI sky (Poly Haven, CC0), sun shadows, SSAO, SDFGI, filmic tone map, light fog; camera exposure | Same filmed run; checkpoint PNGs re-filmed; benchmark stays over PRF-22 (60 fps avg, 45 fps 1 percent low) |
  46 | R2 Equipment to real scale | Blender-built air mover, dehumidifier, moisture meter at real dimensions, with UVs and the kit material rule; fix the inside-out dehumidifier (R2 measured it: it was not inside-out; its dark look came from the pre-R1 lighting) | check_kit and scene audit pass; triangle count recorded; ASSET_LOG per file |
  47 | R3 Kit wear | Second texture set per surface (edge wear, grime) from Poly Haven; material audit extended to the new slots | material audit controls caught |
  48 | R4 Photo mode | Camera views for the review frames: wide, each area, close-up; already in home_base.gd VIEWS | Frames per view in receipts |
  49 
  50 ## Steps that need a founder decision
  51 
  52 - D1 Poly Haven 3D models as an approved source. BRIEF lists Poly Haven for textures and skies only.
  53   Recommendation: approve, same CC0 licence, logged per file like the textures.
  54 - D2 The seven art quality-bar points. The manifest and blueprint cite them for L18, L19 and L21, but no
  55   document in this repo lists them. They must be written down before any art is judged. Recommendation:
  56   draft them from Spec 03 next session and ratify as a manifest wording change (no level change).
  57 - D3 Included free inference for props. Decision 13 allows it; this repo denies the generation MCP servers
  58   (artlist, higgsfield, minimax) in its settings, so any generated prop would be made outside this repo and
  59   imported with its licence logged. Recommendation: Blender and CC0 first; generation only for things
  60   Blender cannot do cheaply (fabric, cluttered shelves), each logged with provider terms.
  61 - D4 Anything paid stays banned (stop condition 1). No decision needed unless the founder wants to change it.
  62 
  63 ## Growth and expansion: what to build next, in manifest order
  64 
  65 The manifest is ratified; growth means finishing Tier A (the owner slice, L1 to L8) so there is a game loop
  66 to play, then the levels that make the world bigger.
  67 
  68 1. L2 Technician claim (prerequisite L1). The first job: a water-loss site, moisture zones on film, a
  69    decision card with four options, consequences from the service, return to home base with the change
  70    visible. This is the moment the game becomes a game.
  71 2. L3 Workforce and recruitment, L4 baseline and first resource decision, L5 claim management.
  72 3. L6 Regional map, Queensland: zoom from Australia to Queensland, claims as markers from service state.
  73    This is the expansion level: it makes the world feel bigger than one yard.
  74 4. L8 Business coaching session: the first-session loop (business confirmed, warehouse seen, person invited,
  75    baseline seen, one decision, growth effect, next step) in one sitting, no registration wall.
  76 5. L14 Growth, finances, succession and branches; L15 Equipment and supplier bay: the business grows on
  77    screen (second branch, bigger bay).
  78 6. L21 Art direction pass and L22 Performance: the formal realism gate. R1 to R4 above are done early so
  79    L21 is a check, not a rebuild.
  80 
  81 Learning journey: every level already maps to Spec 03 pathways (PLAYER_PATHWAY_MAP.md). Realism serves it
  82 by making the simulated workplace recognisable; the evidence ladder (LEARNED to VERIFIED) and the rule that
  83 simulation never creates professional status do not change.
  84 
  85 ## Order of work, next sessions
  86 
  87 1. Finish L1: round 2 verdict, receipts, HANDOFF. (In progress.)
  88 2. R1 lighting pass on L1 as its own commit with the full gate, verify and review (it changes tracked
  89    code, so it binds a new review). Record frame rate before and after.
  90 3. Write L2 exact checks (docs/checks/L2-exact-checks.md) and show them before building, per the manifest
  91    rule. Build L2.
  92 4. R2 equipment at real scale alongside L2 (the claim site needs the same equipment).
  93 5. D2 quality-bar points drafted for ratification.
  94 
  95 ## Risks
  96 
  97 - R-a Realism features cost frame time. SDFGI and SSAO are the expensive ones; PRF-22 (60 fps average,
  98   45 fps 1 percent low at 1080p medium) is the limit, measured by the existing benchmark, record-only until
  99   L22. Mitigation: presets (L22) and measure after every pass.
 100 - R-b Look drifts from the rule "nothing shown that the service does not hold". Mitigation: decorative
 101   detail is allowed; any number, name, state or weather must come from state (NEG-6 already flags a
 102   decorative region with no operational data).
 103 - R-c Asset provenance. Every file logged in ASSET_LOG with source and licence, md5 against the publisher
 104   where one exists (the texture check already does this).
docs/HANDOFF.md
   1 # HANDOFF ���?" Restoration World
   2 
   3 ## Session 6, part 3: R4 photo mode and IICRC research (read this first)
   4 
   5 Done-gate contract v9 (w_30d324a55062): the seven R2 criteria plus C8, the filmed photo run.
   6 
   7 - R3 (textures and the Poly Haven HDRI) waits for the founder: it needs a download, which needs the founder's word. R4 was done first.
   8 - R4 (71780a8): five new camera views in home_base.gd (dispatch, drying storage, vehicle area, and close-ups from 1.6-1.9 m inside the equipment bay and drying storage). Camera poses only. client/harness/runs/l1-photo.json creates the fictional business and saves one frame per view (8 views).
   9 - Receipts (08a9c06, receipts/R4): photo run ACCEPTED, 429 film frames decoded, 8 checkpoint frames at 1920x1080, film controls rejected; Phase 4 gate PASS.
  10 - What the frames show (for the founder): the close-ups show the real-size air movers and LGR dehumidifiers clearly. Still unreal: the floor texture repeats in an obvious ring pattern, the vehicle area has no vehicle, and the yard ends in a grey void.
  11 - verify on 08a9c06: C1-C4 and C6-C8 exit 0; C5 (the L1 filmed run) exit 1. It was the known stall, and this time the trace was kept: the run stopped at "capture wide: waiting for the frame to draw" (engine frame 153) and the film held 0 frames.
  12 - Stall found and fixed. A heartbeat thread in run_executor.gd (RUN BEAT, every 5 s) showed that in a stall the engine keeps running (process frames rise about 26 a second) but stops drawing (drawn frames stuck at 18-20, or 155). Its main-thread half (RUN WINDOW) showed the cause: mode=1, can_draw=false, the film window was minimised. Godot does not draw a minimised window, so a capture waits for a frame that never comes. Loops on the uncommitted fix branch: 3 stalls in 8 runs, then 2 in 3 with the window report. The SDFGI/GPU guess was wrong. The founder said the film window kept coming to the front and interrupting other work, which is the likely source of the minimises.
  13 - Fix: in Movie Maker mode only, the film window takes no focus (project.godot, window/size/no_focus.movie) and the run executor moves it past the right edge of every screen with its minimise button off; if it is still minimised it is restored off-screen and a RUN STEP line says so. run_level.py now keeps the whole client output in client-output.txt in every run's out directory. Controls: a run that minimises its own window at frame 40 fails (exit 1, can_draw=false) without the restore and passes with it (file restored byte for byte both times). With the fix: 6 of 6 and then 4 of 4 normal filmed runs passed; the window sat at x=5320, unfocused, drawing.
  14 - Rule for later work (founder, 12 Oct): rendering runs stay in the background and must never take focus or come to the front.
  15 - Research (ebc6260, docs only): docs/research/IICRC-S500-facts.md (S500 2021 facts in our own words with section references, from the founder's Drive; no standard text copied) and docs/research/IICRC-school-media.md (training-video links from IICRC-approved schools, including an Australian flood house; links only, nothing downloaded, titles not yet watched).
  16 
  17 ## Session 6, part 2: R2 equipment at real scale
  18 
  19 Done-gate contract v8 (w_0aff42f806d3): the six R1 criteria plus C7, the mesh inventory check with the R2 rules.
  20 
  21 - Real sizes: client/assets/equipment/real-dimensions.json records each class with its published figures and source URL (air mover: B-Air VP-50H class; LGR dehumidifier: Dri-Eaz LGR 3500i class; pin meter: Protimeter Mini class). Brand models are size references only. The builder does not read the file.
  22 - tools/build_equipment.py rebuilds the three props in Blender 4.5 at those sizes, with more parts (snail-shell housing, grille louvres, wheels, handles, pins), closed solids and metre UVs on every triangle. Built size within 2.3% of real on every axis. Triangles: air mover 544, dehumidifier 592, moisture meter 136; 4,264 on screen (was 1,032).
  23 - tools/check_kit.py now reads each equipment piece's size from its vertex positions and requires every axis within 10% of the real size, refuses a node transform, requires every closed part to be wound consistently and outward with outward normals, and requires UVs. Five new controls (half scale, inside-out, one flipped face, inward normals, no UVs); ten in all, all caught. Run on the old stand-ins it fails every piece on size and UVs.
  24 - The L1 note said the dehumidifier was inside-out. Measured: it was not (signed volume positive, all normals outward). Its dark look came from the pre-R1 flat lighting.
  25 - client/harness/scene_audit.gd checks metre UVs on equipment too; new control (dehumidifier UVs at half scale) caught; with the old kit-only check it is reported not caught (exit 1). 16 controls.
  26 - Benchmark after R2 (receipts/R2/l1-after-r2.json, exported player from 8f90249): 144.9 fps average, 137.5 fps 1 percent low, 0 stalls, worst frame 96.9 ms. This is NOT evidence that R2 is faster than R1 (104.6). The average frame time, 6.902 ms, equals the before-R1 run to four digits and the 99th percentile is 7.0 ms, which looks like a frame-rate ceiling near 145 fps outside Godot (the display refresh rate could not be read here). So this run cannot show what R2 costs, and the R1 drop to 104.6 is unexplained. Both pass PRF-22; record-only before L22. Follow-up: find the ceiling (driver frame limiter or display) before L22 makes the benchmark binding.
  27 - Cross-vendor review round 1 (receipts/R2/round1-codex.md, REVIEWED-HEAD f761fc4): VERDICT BLOCKED, two BLOCKING findings in check_kit.py. (1) A sparse accessor could override every position with half its value; the checker read only the base buffer, so a half-size file passed. Fix: equipment files may use no glTF extension, no sparse accessor, no morph target and float positions only; controls (sparse halving, declared extension) caught; with the sparse refusal removed the control is reported missed (exit 1). (2) Closed parts were joined through shared points, so an inward shell touching the body at one vertex hid inside the body's positive volume. Fix: parts join through shared edges only; control (inward tetrahedron touching at one vertex) caught; with point joining restored it is reported missed (exit 1). Also from the review: the scene audit now measures each placed equipment mesh as Godot loaded it against the real size, a second reader beside check_kit; control (half size with half-size UVs, so metre UVs still hold) caught, missed with the check off (exit 1). check_kit: 13 controls; scene audit: 17. ASSET_LOG inventory total corrected (note 8). Notes kept as follow-ups: equipment is partly hidden by walls in the wide and office views and the moisture meter by the foreground wall in the equipment-bay view (6); flat paint, empty rooms and grey surroundings still read as a diagram (6); the benchmark ceiling and missing build digest (9).
  28 - Cross-vendor review round 2 (receipts/R2/round2-codex.md, REVIEWED-HEAD 0ac2a92): VERDICT BLOCKED, one BLOCKING finding: check_kit measured every mesh in the file, so an unused full-size mesh hid a half-size mesh that the scene draws. Fix: an equipment file must have exactly one scene, no animation or skin, and every mesh drawn by a node of that scene; only drawn meshes are measured. Control (the reviewer's case) caught; with the refusal off it is reported missed (exit 1). check_kit: 14 controls. Note 8 fixed: the empty-post control now gives the post mesh path back, and an untouched world is audited after all controls (with the restore removed, that check fails with exit 1; with it, the equipment controls no longer report empty posts). Note 3: REALISM-GROWTH-PLAN.md now says the dehumidifier was not inside-out. Round 1 findings confirmed resolved.
  29 - Cross-vendor review round 3 (receipts/R2/round3-codex.md, REVIEWED-HEAD 7491854): VERDICT BLOCKED, one BLOCKING finding: a second buffer embedded as a data URI held half-size data that is drawn, while check_kit read the full-size bytes in the BIN chunk. Fix: the equipment data layout is now an allow-list (one buffer stored in the BIN chunk with no uri, every buffer view inside it, every accessor inside its view); anything else is refused. Controls (data-URI buffer, accessor outside its view) caught; check_kit 16 controls. The scene audit's real-size check (Godot's own reader) stays as the second line.
  30 - Cross-vendor review round 4 (receipts/R2/round4-codex.md, REVIEWED-HEAD 0d0b9c9): VERDICT CLEARED FOR USE, no blocking finding. All round 1 to 3 cases caught, each control reported missed when its fix is removed; the reviewer found no further glTF route by which check_kit reads different geometry from what Godot draws (a bounded result). Notes kept as follow-ups: NaN normals or UVs are not explicitly refused by check_kit or the scene audit (invalid glTF; robustness work); the wide view hides most equipment behind walls, the office view crops the storage label, and the moisture meter cannot be identified behind the equipment-bay foreground wall (camera views, plan step R4); flat paint, solid inlets, empty rooms and grey surroundings still read as unreal; the benchmark ceiling and missing build digest stay open. The plan introduction was corrected on the dehumidifier after the review (docs only). R2 is ready for the founder to accept.
  31 - Filmed-run stall seen again on 12 Oct (receipt run on 054b321): the client was stopped at the 180 s cap with exit 1, the film grew to 625 MB with no finalised frames, and only the wide checkpoint was saved, so it stopped after the first capture. Its RUN STEP lines were printed to the console and not kept, so where it stopped is not known. The immediate re-run passed (281 frames). Follow-up: run_level.py should save the full client output to a file in the out directory whenever a run fails.
  32 - home_base.gd: the two drying-storage dehumidifiers moved 5 cm apart each (x 4.75 and 5.45) so the real-width units do not overlap. Nothing else in the scene changed.
  33 
  34 ## Session 6: R1 lighting pass
  35 
  36 Founder goal in force: growth, expansion and realism (docs/REALISM-GROWTH-PLAN.md). L1 is CLEARED (round 5, below). R1, the first realism step, relights the home base only. Done-gate contract v7 (w_207b1d16370b): the five L1 checks unchanged plus C6, the look audit.
  37 
  38 - Environment: Godot's built-in physical sky (no download), sky ambient and reflections, filmic tone map (exposure 1.3), SSAO, SDFGI, glow, light fog. Sun: warm, energy 1.3, angular distance 0.5 (soft shadows), 60 m shadow distance. home_base.gd now builds both in build_environment() and build_sun(); nothing else in the scene changed.
  39 - client/harness/look_audit.gd (new): checks the sky background, sky ambient (the sky gives at least 0.75 of it) and sky reflections, filmic tone map, SSAO, SDFGI, glow, light fog, sun shadows with a soft edge; thirteen controls. It does not check exposure, effect strengths, sun colour or energy, or shadow distance. On the pre-R1 environment it reports seven failures (exit 1).
  40 - Benchmark before R1, current build, home base scene: 144.9 fps average, 138.2 fps 1 percent low, 0 stalls, worst frame 57.7 ms (two short headless audit runs overlapped the measurement; the average equals the earlier L1 record). After: receipts/R1/l1-after-r1.json.
  41 - Filmed-run stalls: three runs (23:20, 23:32, 00:11) sent the first command and saved no frame. Cause not found; eight capped repeat runs did not stall. The client timeout is now 180 s and the run executor prints a RUN STEP line before and after each wait it makes itself: the test-service check, the setup, the first refresh, each command send, each refresh after a command, the camera move and each checkpoint capture (waits inside those calls are not traced).
  42 - Cross-vendor review round 1 (receipts/R1/round1-codex.md, REVIEWED-HEAD 2fb38cf): VERDICT BLOCKED, one BLOCKING finding: the look audit checked only the ambient source, so the sky source with a zero sky share and a flat ambient colour passed. Fix: the sky must give at least 0.75 of the ambient light; new control (sky source, share 0, flat colour) caught; with the check removed the control is reported not caught (exit 1). Notes acted on: the audit's coverage claim is narrowed (5), and RUN STEP lines now cover the test-service check, setup, first refresh, each send and each refresh (9). Notes kept as follow-ups: the frame still reads as a diagram (2), drying storage and dispatch are cropped in the close views (3, 4), the benchmark receipts carry no build digest (7), the plan named a Poly Haven HDRI and R1 used the built-in sky (10).
  43 - Cross-vendor review round 2 (receipts/R1/round2-codex.md, REVIEWED-HEAD 6ce1729): VERDICT CLEARED FOR USE, no blocking finding. Round 1 finding resolved (13 look controls caught); film 282 frames decoded on 3dc6aee; benchmark above PRF-22. Notes carried as follow-ups: the frame still reads as a diagram (grey surroundings, empty rooms, primitive equipment, repeated floor); drying storage and dispatch are cropped in the close views; the benchmark receipts carry no exported-build digest; the plan named a Poly Haven HDRI and R1 used the built-in sky (the HDRI needs the founder's word); internal waits inside called methods are not traced. R1 is ready for the founder to accept.
  44 - Follow-ups found: the camera looks down past the yard into a flat grey void (the physical sky's ground); a ground beyond the yard needs an audited kit tile. The R1 review brief is docs/checks/R1-REVIEW-PROMPT.md.
  45 - D2 draft: docs/checks/ART-QUALITY-BAR.md lists the seven quality-bar points, taken from Spec 03 section 9.3 "Visual language" (seven design goals). That these are the manifest's seven points is an inference for the founder to confirm. Spec 03 says stylised-realistic, not unnecessarily photorealistic; the draft flags this against the realism goal.
  46 - L2 exact checks: docs/checks/L2-exact-checks.md (draft, committed after the R1 review). The founder approves them before L2 is built.
  47 
  48 ## Session 5, part 2: L1 built
  49 
  50 Founder decisions this part: all six Poly Haven texture files OK (recorded per file in textures-manifest.json, commit 98ad4dd) and "go ahead with L1". All local; nothing pushed, merged, published or paid for. The shell was locked out once by a cwd drift into client/; the founder made a temporary junction client\docs -> docs, the shell was moved back to the root and the junction was removed (Python os.rmdir; docs/ intact, 39 files).
  51 
  52 L1 (UNI-2953) per docs/checks/L1-exact-checks.md, built and checked:
  53 - Service (worktree D:/ug-wt-rw-service, branch rw/uni-2951-service, commit b21b9322 on top of 29974287, 36e1e6d7, 1d982737 and 8deff5f5): `create-business` command (exact key set; address line1/suburb/region/postcode/country). The service owns the address rule: country AU or NZ, region an AU state/territory code or an NZ region name, postcode four digits; a refused address returns `invalid-address` with a reason (`country-outside-au-nz`, `region-unknown`, `postcode-invalid`), HTTP 400, and the attempt log now carries that reason. Currency (AUD/NZD), time zone (per AU state; Pacific/Auckland), four separate zero stats (Reputation, Business Credits, Capability, Industry Contribution) and the five home-base areas are set by the service; a client-supplied currency, stat or area is an invalid command; one business only; the address check runs before the "already exists" check. The command needs the `owner` role; the single local test identity holds `technician` and `owner`. Schema v1 extended (business, homeBase, Country, Currency, AreaId, AddressReason); rw_types.gd regenerated (gains `create_business`). check.cmd: 118 vitest tests and strict tsc pass, exit 0 (106 at 1d982737; rounds 1 to 3 added the region regression, enum reachability, frozen-event and frozen-attempt cases).
  54 - Client: client/levels/l1_home_base/home_base.gd (main scene; the Phase 4 placeholder client/main was removed) builds the home base from the kit: 18 floor slabs, 21 walls (6 with doors), 9 posts, 7 equipment props with a new untextured material client/assets/materials/equipment_paint.tres; five areas (office, dispatch, equipment bay, drying storage; vehicle area is an open slab) labelled from the service's homeBase.areas; owner camera tilts and zooms from a wide start to the wide shot over 3 s; client/ui/hud.gd shows the six-item nav, the four-stat header and a service panel, every value from the service state ("-" when the service holds none); `displayed_state()` returns what is on screen. 8 gdUnit tests pass (three new: create_business wire shape; HUD shows only service values; HUD snapshot reads the labels, not a cache).
  55 - Filmed run: client/harness/runs/l1-home-base.json, four raw commands (valid AU profile accepted; US address refused `invalid-address`/`country-outside-au-nz`; profile missing its postcode refused `invalid-command`; second NZ profile refused `invalid-stage`), 30 assertions, checkpoints wide (after action 1), office (after 3), equipment-bay (after 4). tools/run_level.py (new) films with Movie Maker at 30 fps 1920x1080, saves a frame per checkpoint after moving the camera to that view, accepts the record with check_completion against the service attempt log, compares the display snapshot at each checkpoint with the recorded service state (RUL-1), checks the film (declared frames must equal frame chunks present) and the frames (resolution, not blank), and runs fifteen controls. Result: ACCEPTED, 30/30, 281 frames, LEVEL RUN: PASS (receipts/L1/level-run.json, record, service evidence, checkpoints/*.png). run.avi (size and sha256 recorded in level-run.json for the current film) stays on disk and is gitignored.
  56 - Audits: client/harness/scene_audit.gd (new): nothing draws except MeshInstance3D and Label3D nodes (a CSG shape, MultiMesh, particles, sprite or decal fails); every mesh is from an audited kit/equipment .glb (a primitive is a placeholder), has geometry, carries the audited material for its kind, metre UVs (every triangle edge as long in UV as in metres), five area anchors and labels, on-screen triangles under 150,000. Result: 55 meshes, 1,032 triangles, PASS, 15 controls caught. material_audit.gd now also checks normal_scale = 1 and the untextured material: PASS, 3 materials, 12 controls caught. These close review A2 notes 3, 4, 5 and 6.
  57 - Phase 4 gate: 14/14 PASS including 6 controls (receipts/phase4/, re-run after the round 1 fixes; the receipts name the client commit they were run on).
  58 - Performance: tools/bench.py on the exported player with the home base scene, record-only (receipts/L1/l1-bench.json; numbers vary with desktop load). A defect found on the way: with a relative `--out` (as `--out receipts/L1`) the release player ran the whole measurement and then crashed with exit 3221225477 (0xC0000005) writing its report, 5 runs of 5; with an absolute path it passed 5 of 5. Cause: FileAccess.open fails on a relative OS path in the exported player and the report was written through the null handle. Fix: bench.py makes the path absolute, benchmark.gd refuses a relative path and checks the file handle (exit 4 with an error on stderr instead of a crash); the player was re-exported and the gate re-run; control: the new player given a relative path exits 4 with no file and no crash. Official run with the live service: 43,479 frames, 144.9 avg fps, 141.5 one-percent-low fps, 0 stalls (receipts/L1/l1-bench.json). An earlier guess (an HTTP read in flight during the scene swap, in client/core/http_json.gd) was reverted: it did not change the outcome.
  59 - Done-gate contract w_bf94c672e16a (v6, supersedes v5 w_53cfabe1dcef; 5 criteria: service checks via tools/service_check.py, types current, material audit, scene audit, filmed run). v5 could never pass: donectl runs recipes with a System32-only PATH and no APPDATA, so node, godot_console, the version-control binary and the per-user Pillow were all invisible (C1, C2, C5 failed at 35d62ef and 76b03c4). Fixed in 76b03c4 (frame check reads PNGs with the standard library) and a523837 (tools fall back to the WinGet link under USERPROFILE and the standard Node and Git install directories). verify at a523837: C1..C5 all exit 0 (logs under ~/.cache/donectl/w_bf94c672e16a/). The gate state file .claude/done/work/*/state.json is now untracked (verify rewrites it, which dirtied the tree); the result for the final commit is re-run there.
  60 - Cross-vendor review round 1 (receipts/L1/round1-codex.md, REVIEWED-HEAD 7814ce6): `VERDICT: BLOCKED`, six BLOCKING findings: (1) AU region membership used `in` on a plain object, so `toString`/`constructor`/`__proto__` pass as regions, the service commits revision 1 and then throws with no attempt logged (scenario.ts:142, world-service.ts:171); (2) scene audit ignores `material_override` (scene_audit.gd:69); (3) a procedural ArrayMesh given an audited resource path passes as kit (scene_audit.gd:59); (4) HUD `displayed()` returns the cached `_shown`, not the label text (hud.gd:73/89); (5) schema parity tests check AU/AUD membership, not the complete reachable sets (schema.test.ts:66); (6) level-run.json names client 98ad4dd (dirty tree at filming), not the reviewed code (BRIEF.md:59). Notes (not blocking): address check is format only; film checker does not decode frame payloads; instance scale escapes the UV check; world-service.test.ts:339 compares two JSON copies; material audit checks three texture slots while ASSET_LOG says every slot; ASSET_LOG still said texture approval pending. Round 2 follows the fixes.
  61 - Round 1 fixes (client commit after dfafee6; service 36e1e6d7): (1) addressReason uses Object.hasOwn; regression cases for toString/constructor/__proto__/hasOwnProperty/valueOf in scenario.test.ts and world-service.test.ts (refused region-unknown, logged 400, nothing committed; they fail with the old check). (2) scene_audit.gd fails any instance with material_override or material_overlay; control: material_override on a floor. (3) scene_audit.gd loads every audited .glb from disk, hashes each surface's arrays and requires every placed surface to match one of its file's hashes; control: a BoxMesh ArrayMesh given the path floor_2x2.glb::forged and the floor material. (4) hud.gd displayed() reads the nav buttons, stat labels and the service-panel value labels back from the controls (the service panel is now a two-column grid of labels); gdUnit test test_hud_displayed_reads_the_labels_not_a_cache edits a label behind the HUD's back and expects the snapshot to follow it; 8/8 tests pass. (5) schema.test.ts compares the complete Country and Currency sets produced by the AU and NZ paths with the enums. (6) run_level.py records client_tree_clean and service_tree_clean (porcelain status, receipts and .claude/done excluded) beside the commit hashes, and receipts/L1 is re-filmed on committed code so level-run.json names the reviewed client commit with a clean tree. Notes fixed too: film frame chunks must carry JPEG images (control: sixty empty chunks); instance scale is a scene-audit finding (control: floor scaled by two); the untextured material check covers every texture slot; world-service.test.ts:339 compares with the original attempts; ASSET_LOG records the founder's texture OK. Scene audit: 55 meshes, 1,032 triangles, 10 controls caught; material audit 12 controls caught. Not re-done: receipts/L1/l1-bench.json (record-only) was recorded on the pre-round-1 player build; the Phase 4 gate re-exports the player and records its own benchmark.
  62 - Cross-vendor review round 2 (receipts/L1/round2-codex.md, REVIEWED-HEAD eb1b569): `VERDICT: BLOCKED`, two BLOCKING findings: (1) the scene audit accepts a material by its resource path, so a ShaderMaterial that takes over the canonical floor path passes (scene_audit.gd:82); it must compare the attached material with the one on disk. (2) schema parity has no whole-set reachability test for CommandType, Choice and ServiceMode (schema.test.ts:21). Notes: film check accepts JPEG markers with no image between them; accepted events are mutable in process through service.events (scenario.ts:103); the scale check skips the World root (scene_audit.gd:149); HANDOFF counts in the first bullets were stale (now corrected). All six round 1 findings were confirmed resolved: 55 meshes, 1,032 triangles, 10 scene controls and 12 material controls caught; 4 actions, 30 assertions, 10 run controls; 281 frames decode; the film hash matches. Round 3 follows the fixes.
  63 - Round 2 fixes (client commit after e54b929; service 29974287): (1) scene_audit.gd loads each audited material from disk past the resource cache (CACHE_MODE_IGNORE) and requires the attached material to equal it property by property, resources compared by path; control: a ShaderMaterial that takes over the floor path, caught. (2) schema.test.ts proves CommandType, Choice and ServiceMode are exactly the accepted sets (an extra enum value fails). Notes: frame chunks must hold a JPEG with a frame header and a scan, at least 1 KiB (control: bare markers, caught); the scale check includes the World root (control: root scaled by two, caught); accepted events are frozen through their address (tests assert the TypeError). Scene audit: 12 controls caught; filmed run: 11 controls.
  64 - Cross-vendor review round 3 (receipts/L1/round3-codex.md, REVIEWED-HEAD 95fbc62): `VERDICT: BLOCKED`, one BLOCKING finding: a CSGBox3D or a MultiMeshInstance3D added to the world is never collected (home_base.gd _meshes gathers MeshInstance3D only), so it escapes every check and the triangle count. Notes: the film checker accepted JPEG markers with padding between them (12); attempt entries were frozen one level deep (13); HANDOFF first bullets still said ten run controls and seven scene controls, and "every mesh" was too broad (14); the geometry hash ignored the primitive type and nested resources compare by path (6); the address and time-zone rules cover AU states and NZ regions, not Broken Hill or the Chatham Islands (3, 4; the L1 fixture is Brisbane, no change). All round 2 findings confirmed resolved; 117/117 service tests; all 281 frames decoded independently.
  65 - Round 3 fixes (client commit after 2b12e91; service b21b9322): (1) scene_audit.gd fails any VisualInstance3D in the world that is not a MeshInstance3D or a Label3D; controls: a CSGBox3D, a MultiMesh of boxes. Notes fixed too: the geometry hash covers the primitive type (control: the floor arrays drawn as lines); run_level.py walks every frame's JPEG marker segments (lengths must chain; quantisation and Huffman tables; frame header at 1920x1080; a scan with at least 1 KiB of data; end marker; controls: markers around padding, a well-formed JPEG at half resolution; the real film still passes); world-service.ts deep-freezes every attempt entry (test writes to input and state, both throw; shown to fail without the fix); counts and the "every mesh" wording corrected here, in L1-exact-checks and ASSET_LOG. Not changed: address and time-zone coverage (notes 3, 4) stays as the manifest words it, AU or NZ only, per-state zones. Scene audit: 15 controls caught; filmed run: 13 controls; 118 service tests. Round 4 follows.
  66 - Cross-vendor review round 4 (receipts/L1/round4-codex.md, REVIEWED-HEAD 7b4843f; started by the Phase 4 harness session at the founder's request, committed here): `VERDICT: BLOCKED`, one BLOCKING finding: the film check walked JPEG segments without decoding, so 60 hollow payloads (empty tables, size-only frame header, padding for a scan) passed while a decoder rejects them. Notes: the scene controls after the path-takeover control also reported a floor-material mismatch (6); address validation is format only (3); material equality compares texture paths, not pixels (5); RUL-1 is checked at checkpoints (8). Round 3 finding confirmed resolved; 15 scene controls and 13 run controls pass.
  67 - Round 4 fixes: (1) client/harness/film_decode.gd decodes every frame chunk with Godot's JPEG decoder and requires 1920x1080 and at least 50 colours on a 64 x 36 sample grid (the L1 film's poorest frame shows 106; a decodable JPEG whose scan is padding shows 5); run_level.py uses it in place of the Python structure walk, failing closed if Godot cannot run; controls: the reviewer's hollow payloads, a decodable JPEG at half resolution, a decodable JPEG with no picture (fifteen run controls in all). (2) scene_audit.gd gives the floor path back to the original material after the takeover control and audits an untouched world to prove nothing leaked. (3) run_level.py stops the whole Godot process tree if the filmed client times out (the WinGet shim had left the engine running after a timeout; two verifies hung at 23:20 and 23:32 on 11 Oct, cause not found, a direct run of the same recipe in the gate environment passed in 43.5 s). Round 5 follows.
  68 - L1 CLEARED. Cross-vendor review round 5 (receipts/L1/round5-codex.md, REVIEWED-HEAD 71afd2a): `VERDICT: CLEARED FOR USE`, no blocking finding. Evidence bound to that head: filmed run on bfc5bc2 (ACCEPTED, 281 frames all decoded, 15 run controls; only receipt files changed after filming), Phase 4 gate 14/14, donectl verify PASS with C1 to C5 PROVEN, service b21b9322 (118 tests). Notes carried as follow-ups, none blocking: address validation is format only (postcode 0000 accepted; the accented NZ region Manawat������-Whanganui is refused); display snapshots are checked at checkpoints, not every frame; the scene audit hash ignores blend shapes (no bypass shown); png_check does not verify PNG checksums (the receipt PNGs decode); one service test title names time-zone, stat and area tampering but exercises currency and homeBase only. Under the manifest DONE rule L1 now has every item; the founder accepting this receipt closes it. Pushing needs ship.py with a review of the exact commit pushed; HEAD carries receipt and HANDOFF commits after 71afd2a, so pushing HEAD needs a fresh review, or 71afd2a is pushed itself.
  69 - Founder goal set this part: growth, expansion and realism. Plan written at docs/REALISM-GROWTH-PLAN.md (draft v0.1; free lighting pass first, then L2; decisions D1 to D4 listed there). The `/spm` skill is user-invoked only, so the plan was written as ordinary work.
  70 
  71 Open from L1: the dehumidifier prop renders dark from every side (faces likely inside-out in tools/build_equipment.py); left as a follow-up because the equipment files are reviewed Phase 5 artefacts. No vehicle mesh exists; the vehicle area is a labelled slab. Equipment props still have no UVs or textures.
  72 
  73 Founder decisions open: sending commits to the remote (unchanged from Session 4; a review binds to the exact commit, and the service branch now carries 1d982737, 36e1e6d7, 29974287 and b21b9322 unpushed). Next: L2 (technician claim) and L3 (workforce) both list L1 as their only prerequisite; write their exact checks and show them before building.
  74 
  75 ---
  76 
  77 ## Session 5 update
  78 
  79 Phase 5 (UNI-2952) continued, textures step. All local; nothing pushed, merged, published or paid for.
  80 
  81 Found at start: six Poly Haven jpg files already in client/assets/textures (written 11 Oct 19:11-19:12, no log entry, no founder OK recorded, not committed), and receipts/roundP12-codex.md uncommitted: review P12 returned `VERDICT: CLEARED FOR USE`, REVIEWED-HEAD 1b193f6 (Phase 5 start commit; Phase 4 harness re-checked, no blocker, notes unchanged). Also .claude/settings.json.bak-20261011, an untracked backup of the hook settings whose only difference is `${CLAUDE_PROJECT_DIR}/` in front of the two hook script paths; the tracked settings.json is unchanged. Left in place.
  82 
  83 Done this session, commit 61562b5 (done-gate contract w_414f5155ae49 v3, 3 criteria, `donectl verify` PASS bound to 61562b5: C1 check_textures, C2 check_kit, C3 material_audit with control, all exit 0; v1/v2 were superseded only to fix the Godot executable path in the C3 recipe, since cmd.exe does not resolve the WinGet link; two local-only lines were added to .git/info/exclude for the settings backup and the Godot log folder a headless run creates under client/Godot/):
  84 - Provenance: each texture's md5 equals the md5 Poly Haven publishes (api.polyhaven.com/files), licence CC0 1.0, 2,911,397 bytes total. Logged per file in client/assets/textures/textures-manifest.json and ASSET_LOG.md. Checker tools/check_textures.py re-fetches the publisher md5 live; a network failure is UNPROVEN (exit 2), never a pass. Control: a stray file in the folder makes it FAIL.
  85 - Kit rebuilt with UVs in world metres (tools/build_room_kit.py `uv_metres`); tools/check_kit.py checks TEXCOORD_0, sha256 vs manifest, triangle budget. Control: the previous .glb files have no TEXCOORD_0.
  86 - Two ORMMaterial3D materials (concrete_floor, beige_wall), audited in headless Godot by client/harness/material_audit.gd (slots, 1024 px, GL normal, uv1_scale = 1 / physical size). Control (`-- --control`): a broken material raises 6 findings.
  87 - gltf-transform re-run on the rebuilt kit: 48 to 52 bytes saved per file, originals kept.
  88 - Phase 4 gate re-run on client 61562b5 / service 8deff5f5: 14/14 PASS including 6 controls (receipts/phase4/, exit 0), so the new assets did not break the export scan, smoke probe or benchmark.
  89 - Cross-vendor review A1 (receipts/roundA1-codex.md, REVIEWED-HEAD e4658ff): `VERDICT: BLOCKED`, four BLOCKING findings, all checker gaps, none about the assets: (1) equipment .glb files never opened or inventoried; (2) triangle counts read from the manifest, not the files; (3) material slots matched by file name, so a renamed map passes; (4) roughness channel remap, normal Y inversion and tiling never checked. Notes: fixed material list, control not per-check, file totals are not scene budgets, sha256/authors/physical size unchecked, live provenance UNPROVEN in the reviewer's offline sandbox.
  90 - Review A2 (receipts/roundA2-codex.md, REVIEWED-HEAD ddd7823): `VERDICT: CLEARED FOR USE`. All four A1 findings resolved with file and line. The reviewer independently decoded all eight GLBs (212 triangles, hashes match, UVs match the metre projection) and confirmed the ARM/ORM channel order and +Y normals against Godot's documentation. Six NOTES, none blocking: (1) live publisher provenance stays UNPROVEN inside the reviewer's offline sandbox, and `--control` there exits 1 because the publisher-mismatch control needs fetched data (on this PC with network it passes); (2) authors and physical size are checked for presence, not correctness; (3) a UV-scale regression inside a GLB would pass check_kit (only presence of TEXCOORD_0 is checked); (4) a GLB with its BIN chunk removed would pass check_kit; (5) normal_scale 0 would pass the material audit; (6) scene budgets stay deferred to L1. Carry (3), (4), (5) into the L1 checks when a scene first uses the kit.
  91 - Phase 4 gate re-run on client ddd7823 / service 8deff5f5: 14/14 PASS including 6 controls (receipts/phase4/, exit 0).
  92 - Round A2 fixes (this session): tools/check_kit.py hashes, parses and counts both kit and equipment from the GLB accessors and compares to the manifests, inventory both ways, `--control` plants five defects; tools/check_textures.py checks sha256, authors, physical size and that the file name matches the entry's asset and map, `--control` plants six defects; client/harness/material_audit.gd binds each slot to the canonical path and manifest asset+map, checks texture_repeat, reads each texture's .import (identity channel remap, normal_map_invert_y false, roughness/src_normal empty, size_limit 0, mipmaps on, compress/mode 2 VRAM) and reconciles the materials folder against the audited set, `--control` plants ten defects each asserted by its own finding. The six .import files were switched to mipmaps on and VRAM compression (what Godot's detect_3d would do on first 3D use) and re-imported. ASSET_LOG now calls the sums inventory totals.
  93 - Line endings: a Python patch step wrote CRLF into files that are LF in this repo; they were converted back. receipts/roundP12-codex.md (captured Codex output, mixed CRLF/LF like roundP11) was caught by that sweep and is now uniformly CRLF; its text, including the verdict and REVIEWED-HEAD lines, is unchanged. kit-manifest.json stays CRLF as Blender writes it (same as HEAD and equipment-manifest.json).
  94 
  95 Founder decisions open: (1) OK or reject each of the six texture files (name, source, size in textures-manifest.json; all CC0, no spend); until then every entry says `founder_ok: pending`. (2) Go-ahead for L1 (UNI-2953), not started. (3) The Session 4 remote-publishing decisions are unchanged. Sending this commit to the remote needs a fresh gate run, review and receipt first (a review binds to the exact commit; P12 covers 1b193f6 only).
  96 
  97 Next in Phase 5: apply the two materials to kit pieces when the first scene uses the kit (L1); equipment textures or "included free inference" props; then L1 per checks/L1-exact-checks.md.
  98 
  99 ---
 100 
 101 ## Session 4 update
 102 
 103 PHASE 4 REVIEW CLEARED. Round P11 returned `VERDICT: CLEARED FOR USE` with no blocking findings (receipts/roundP11-codex.md, reviewed head 6f5ff9ea9a6d4beedf488ca94b4c5b988a3e7af2; the gate PASS at 14/14 was run on the same code, commit 231fcfa, receipts committed as 6f5ff9e). The founder answered the Session 3 question by telling the agent to keep going ("continue"), which this session treated as approval of more Phase 4 fix rounds. All local; nothing pushed, merged, published or paid for.
 104 
 105 Founder decisions now open: (1) go-ahead for Phase 5 assets (UNI-2952) and L1 (UNI-2953), neither started; (2) whether to push branch rw/uni-2951-service (service worktree, 8deff5f5 and earlier) and this repo via `python docs/governance/enforcer/ship.py push --remote <remote> --branch <branch>` (needs a signed receipt for the exact commit; merges and publishes are founder-only). Nothing was pushed.
 106 
 107 Sweep wf_b27b4c54-f96 finished (22 agents, 0 errors). Its final critic judged another round on number scanners and JSON parsers unlikely to find a blocker. Two of its gaps were closed by reading code: run_harness.py:90-91 writes the service's evidence response as raw bytes (nothing re-serialised before the checker reads it), and scenario.ts:70-74 accepts only an exact key set whose only number is expectedRevision, with state numbers set to constants (scenario.ts:103), so no command number reaches state arithmetic. Angles the critic named that nobody has tested, in case a P12 is wanted: a lost or retried response in the Godot client, string classifiers in the checker (id and stage tests), run-file change between the client's read and the checker's read, evidence from a different listener than the client used, Python/Node/Godot version differences, replaying events through an independent reducer, numbers and strings the service puts in responses, live mode.
 108 
 109 Open P11 notes (none blocking): a missing run file path still raises FileNotFoundError instead of returning a reason (check_completion.py, the run-file open); the service keeps the last of a duplicated key in a direct HTTP command (the checker refuses duplicate-key files, Godot never writes them); checkpoint timing has no independent evidence; non-ASCII actor names are refused (service decodes the header as Latin-1); sign of zero not kept; fixed-port listener check; probe omissions; benchmark raw samples.
 110 
 111 Review rounds and what cleared them:
 112 - P4 findings 1 and 2: RESOLVED (P5). P5 finding 3, invented response fields: RESOLVED (P6). P6 finding 2, nested bool vs number: RESOLVED (P7c).
 113 - P7c finding 2, a number JSON cannot carry (1e400): RESOLVED (P9). P9 finding 2, 1e-400 reads as 0 and 0.10000000000000001 as 0.1: RESOLVED in the service (P10 confirmed, service 8deff5f5).
 114 - P10 finding 2, a run file declaring 100.000000000000001 (Python and Godot read it as 100.0): fixed in the checker (tools/check_completion.py, commit 81f0dd6); RESOLVED (P11, forgery control F20).
 115 - Pattern: every round finds one more spelling of one class, "what the client sent vs what the evidence holds". The service reader (http-server.ts readJson) and the checker (_read) now share one rule: a number's written digits must equal its value. An independent sweep (workflow numeric-fidelity-sweep, run wf_b27b4c54-f96: 5 read-only lenses plus skeptics) ran before round P11. Fixed from it (commits 04eda96, 90cd69f): the checker now reads checkpoint after_action (reachable whole number, hits in the client's order), finds setup events by position instead of the goto- id prefix, and refuses unreadable, non-object, repeated-key and over-nested files with a reason instead of raising. Sweep notes left open (fail-closed, not fixed): non-ASCII actor names are logged as Latin-1 by the service and the run is refused; the Godot client keeps about 15 significant digits; sign of zero is not kept; run_harness.py does not catch a checker error.
 116 
 117 State: client repo reviewed at 6f5ff9e; service worktree D:/ug-wt-rw-service branch rw/uni-2951-service at 8deff5f5 (unchanged since P10). Last full gate PASS: 14/14 on code 231fcfa / service 8deff5f5, 36 checker unit tests, forgery controls F8-F22.
 118 
 119 Do not change tracked code without a new gate run and review: a review binds to the exact commit.
 120 
 121 Lesson: never leave the shell in a subfolder. The tool hook paths in .claude/settings.json are relative to the repo root, so a shell left in tools\ blocked every tool call until the founder made a temporary folder link (tools\docs to docs\) and removed it again; verified removed, docs\ intact (38 files).
 122 
 123 Same notes still open as Session 3, plus: checkpoint positions and order are now checked, but their timing has no independent evidence; a missing path and an explicit null are conflated in an assertion; the harness accepts any listener on its fixed port; P3 notes 6, 11, 12, 14.
 124 
 125 ---
 126 
 127 ## Session 3 update
 128 
 129 STOPPED again: Phase 4 review P4 returned BLOCKED (receipts/roundP4-codex.md, reviewed head 040789f). Do not start a 5th round or Phase 5 / L1 without a founder go-ahead.
 130 
 131 Done this session (all local; nothing pushed, merged or published, nothing paid for):
 132 - Manifest v0.5 RATIFIED by the founder (UNI-2949): commit 85636d5. DR-001 closed. Gate G2 is fully ratified. Remaining open gate: G3 (GAP rows).
 133 - Phase 4 gate re-run on c8e41f0 / service bac4ccc0: 70 service tests + strict tsc pass, 20 checker tests pass, phase4_check 14/14 PASS incl. 6 controls. Receipts committed: 040789f.
 134 - Review P4: P3 findings 8 and 9 RESOLVED. Finding 10 only partly resolved. Two BLOCKING findings:
 135   1. Privileged control requests that fail transport checks (malformed /test/reset, /test/fixture, /test/goto return 400; oversized /test/goto returns 413) are rejected in http-server.ts:119 before logging, so the attempt log shows zero attempts. Fix: log them, add negative controls.
 136   2. check_completion.py:98 uses only the last control and ignores earlier attempts. A real sequence (goto, rejected hidden reflect, goto, three smoke actions) passed. Fix: run_harness.py:70 shares one service across runs, so capture an attempt-sequence baseline before each client launch and validate every attempt after it, including exactly the declared setup.
 137 - Notes (not blocking): checkpoint positions (after_action) not verified; attempt snapshots mutable in-process (world-service.ts:122/179); probe.gd does not exercise --rw-run or reset/goto/fixture (P3 note 11); debug_console.gd:56 reads /world without a test-mode check; gen-gdscript.ts:36 hardcodes schema version 1; bench raw samples not kept.
 138 - This is review round 4 on Phase 4 (P1, P3, P4 returned verdicts; P2 had none). BRIEF stop condition 6 (blocking finding not cleared in three rounds) still applies.
 139 
 140 Founder decision needed: approve a 5th round to fix the two blocking findings (recommended, both are small and the fix is specified above), or change the approach.
 141 
 142 Not started: Phase 5 assets (UNI-2952), L1 (UNI-2953).
 143 
 144 ---
 145 
 146 ## Session 2 update
 147 
 148 STOPPED on BRIEF stop condition 6: a blocking review finding not cleared in three rounds (Phase 4, UNI-2951).
 149 
 150 Done this session (all local; nothing pushed, merged or published):
 151 - Manifest v0.5 (UNI-2949): onboarding = 21 modules (Spec 03 ������9.5); DR-001 logged in DECISION_REGISTER.md; BRIEF v1.4, PLAN v1.5. Review D3 BLOCKED, fixed; D4 CLEARED. Awaiting founder ratification of v0.5.
 152 - Enforcer hook (UNI-2950, Done): .claude/settings.json, PreToolUse gate on every tool with onFailure=block, SessionStart injects PRODUCTION-RULES.md; PowerShell tool and codex/artlist/higgsfield/minimax MCP servers denied in this repo. Review H1 BLOCKED, fixed; H2 CLEARED. Enforcer classifier itself still NOT cleared.
 153 - Phase 4 harness (UNI-2951, NOT cleared):
 154   - Service: local worktree D:\ug-wt-rw-service of CleanExpo/Unite-Group, local branch rw/uni-2951-service (from origin/codex/uni-2774-world-playtest), commits 4e901d44, 427c138b. Event-sourced WorldService around scenario.ts, service-owned permission check with denial audit, loopback HTTP, test-only privileged controls, JSON schema + GDScript generator. 66 vitest tests + strict tsc pass. node_modules is a junction to D:\Unite-Group\Unite-Group\apps\web\node_modules. The main Unite-Group checkout was not touched.
 155   - Client: client/ (Godot 4.7.2). DebugConsole and run executor under client/debug/, excluded from the player export. Export scan + exported smoke probe, completion-record checker, run driver, live benchmark (record-only), gdUnit4 v6.2.2 (works on 4.7.2; its README lists up to 4.6). Godot 4.7.2 export templates installed after SHA-512 match.
 156   - Gate: python tools/phase4_check.py -> 14/14 PASS incl. 6 controls (receipts/phase4/).
 157   - Reviews: P1 BLOCKED (4 findings); P2 NO VERDICT (reviewer provider content flag); P3 BLOCKED. P1 findings 1, 3, 4 resolved. Still open: completion records are not fully bound to service evidence (P3 findings 8-10): typed actions not bound to recorded commands; intermediate state contents not verified against the service; rejected attempts (invalid, stale, conflict, replay) not logged by the service.
 158 - Recommended fix (needs founder go-ahead for a 4th review round): test service keeps an attempt log of every command (actor, command, result code, returned state); checker compares the record's commands, responses and states field-for-field against that log and binds each declared action to its command and actor. Then P4 review.
 159 
 160 Not started (halted by the stop): Phase 5 assets (UNI-2952), L1 (UNI-2953).
 161 
 162 ---
 163 
 164 # Session 1 handoff (original)
 165 
 166 ## Who and what
 167 - Phill McGurk, Founder/CEO Unite-Group. Not an engineer: plain English, dot points, give a recommendation. Hands-off: the agent does every step; he only pastes one block. No dates or calendars ("AI time frames"). Output ONLY the block when he asks for a paste block. Any agent that changes browser zoom sets it back to 80%.
 168 - Restoration World: persistent restoration-industry game, Godot 4.7 desktop client. One world state, many renderers: rules live in a headless deterministic event-sourced service (TypeScript, Unite-Group apps/web). Godot renders, captures input, sends commands, owns no rules. Fictional data, one local test identity.
 169 - Source order: legal/safety/security; Founder Master Intent v1.2; Linear "Project $3B Spec 03"; Spec 06; Linear UNI-2774; BRIEF.md and LEVEL_MANIFEST.md.
 170 
 171 ## Standing constraints (do not relax)
 172 - No self-certification. Every brief/gate needs a visible cross-vendor review (codex exec, stdin closed, output to receipts\).
 173 - No spend, rented compute, paid asset or credential without approval. Nothing published, promoted, merged or sent to players. Paying Clients release is a separate founder action.
 174 - Levels 23-24 blocked on identity. Never write "certified" against a person.
 175 
 176 ## Where the work is
 177 - Local repo (git, branch main, NOT pushed): C:\Users\Disaster Recovery 4\restoration-world-r0 on Phill's desktop. Latest commit 0c43d2d.
 178 - GitHub target: CleanExpo/Restoration-World (private). Push is blocked until the founder turns on branch protection and confirms no agent push credentials.
 179 - Docs: docs\BRIEF.md v1.3, PLAN.md v1.4, LEVEL_MANIFEST.md v0.4 (draft, not ratified), GOVERNANCE.md, five design docs (BLUEPRINT, PLAYER_PATHWAY_MAP, GAME_SYSTEMS_CONTRACT, PROGRESSION_EVIDENCE_MODEL, SCENARIO_AUTHORING_SPEC; review round D2 CLEARED), checks\L1-exact-checks.md (draft).
 180 - Toolchain installed: Godot 4.7.2, Blender 4.5.10 LTS portable (C:\Users\Disaster Recovery 4\Tools\blender-4.5.10-windows-x64), gltf-transform 4.5.1, FFmpeg 8.1.1, Python 3.11, Node. gdUnit4 to be added inside the Godot project.
 181 
 182 ## Governance state
 183 - Enforcer (docs\governance\enforcer): default-deny hook with ONE gated door ship.py (HMAC-signed receipt, committed checks re-run, review stamped for HEAD, pushes only the receipt SHA to the one verified URL). 34 tests; red-then-green proof passed (receipts\proof-r10.txt).
 184 - Cross-vendor review of the enforcer: rounds 0-8 BLOCKED and fixed. Round 9 returned NO VERDICT (provider cyber filter). Enforcer is NOT marked cleared. Real boundary = GitHub branch protection + no agent credentials + founder-only merges. Hook is not yet installed in a settings file.
 185 - Founder gates: G1 approved (new enforcer written); G2 ratified "as written" (manifest v0.4 structure); G3 no GAP rows approved.
 186 
 187 ## Founder decisions from the grill
 188 - Standing loop: continue to next unit; stop after 3 zero-progress units.
 189 - Onboarding count: build to 21 per Spec 03 (Founder Master says 24, unverified). NOT yet applied to BRIEF/MANIFEST; L18/L19 still show D-onboarding. Recommended: issue manifest v0.5 applying it and ratify.
 190 - Assessors: two independent CARSI instructors (not yet named; blocks L24).
 191 - Identity: test identity only for the build; real model undecided (blocks L23-L24).
 192 - TradeHall: check repo deploy config first (CleanExpo/CleanExpo247-Coastal-Pavilion; read only; Vercel scope unite-group).
 193 
 194 ## Open items
 195 - Founder: confirm branch protection on Restoration-World; name two CARSI assessors; real identity model; approve/defer each GAP row; confirm PRF-22 (avg >=60 fps, 1% low >=45 fps, 60 s warm-up, 300 s run, stall >100 ms).
 196 - Unverified: CI status of CleanExpo/Unite-Group main.
 197 - Hook install: add PreToolUse hook setting in the repo and inject PRODUCTION-RULES.md.
 198 - Phase 4 harness not started.
 199 
 200 ## Next steps, in order
 201 1. Manifest v0.5: apply 21-module decision; re-run design review.
 202 2. Phase 4 harness: DebugConsole autoload (compiled out of player builds) + export scan + exported-client smoke test; isolated test service; run files end with completion record, runner rejects mismatched counts; separate live performance benchmark.
 203 3. Phase 5 foundation assets (UNI-2952). DONE: Blender kit (5 pieces), equipment (3), HUD theme, shared environment, `client/assets/ASSET_LOG.md` (212 triangles, no spend), gltf-transform run (no gain on bare meshes). Phase 4 pushed to CleanExpo/Restoration-World as `rw/uni-2951-phase4` (no PR). OPEN: Poly Haven CC0 textures, one founder OK per file (name, source, size), licence logged per file; then re-run gltf-transform and check the 2 GB texture budget. Any new commit needs a fresh gate run, review and receipt before another push.
 204 4. L1 per approved exact checks (checks\L1-exact-checks.md), shown to the founder before build.
 205 5. Continue levels in manifest order; blocked prerequisites mark dependents BLOCKED.
 206 
 207 ## Stop conditions
 208 Money; credentials; identity; production release; founder-intent conflict (log to DECISION_REGISTER.md); blocking review finding not cleared in three rounds; governance not in place.
client/levels/l1_home_base/home_base.gd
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
  14 ## The material every mesh file takes. The scene audit refuses a mesh whose file is not listed here.
  15 const KIND := {
  16 	"floor_2x2.glb": "floor", "ceiling_2x2.glb": "floor", "wall_2.glb": "wall", "wall_door_2.glb": "wall", "corner_post.glb": "wall",
  17 	"air_mover.glb": "equipment", "dehumidifier.glb": "equipment", "moisture_meter.glb": "equipment",
  18 }
  19 ## Metres on the kit's 2 m grid, y up, z toward the camera. Area ids are the service's (RWTypes.AREAID_*).
  20 ## Building: office and equipment bay at the back (z 0..4), dispatch and drying storage at the front (z 4..6),
  21 ## vehicle area an open slab east of the bay (x 8..14).
  22 const AREAS := {
  23 	"office": {"floors": [[1, 1], [3, 1], [1, 3], [3, 3]], "anchor": [2, 2]},
  24 	"dispatch": {"floors": [[1, 5], [3, 5]], "anchor": [2, 5]},
  25 	"equipment-bay": {"floors": [[5, 1], [7, 1], [5, 3], [7, 3]], "anchor": [6, 2]},
  26 	"drying-storage": {"floors": [[5, 5], [7, 5]], "anchor": [6, 5]},
  27 	"vehicle-area": {"floors": [[9, 1], [11, 1], [13, 1], [9, 3], [11, 3], [13, 3]], "anchor": [11, 2]},
  28 }
  29 ## [file, x, z, rotation about y in degrees]. Walls along x have rotation 0; walls along z have 90.
  30 const WALLS := [
  31 	["wall_2.glb", 1, 0, 0], ["wall_2.glb", 3, 0, 0], ["wall_2.glb", 5, 0, 0], ["wall_2.glb", 7, 0, 0],
  32 	["wall_door_2.glb", 1, 6, 0], ["wall_2.glb", 3, 6, 0], ["wall_door_2.glb", 5, 6, 0], ["wall_2.glb", 7, 6, 0],
  33 	["wall_door_2.glb", 1, 4, 0], ["wall_2.glb", 3, 4, 0], ["wall_2.glb", 5, 4, 0], ["wall_door_2.glb", 7, 4, 0],
  34 	["wall_2.glb", 0, 1, 90], ["wall_2.glb", 0, 3, 90], ["wall_2.glb", 0, 5, 90],
  35 	["wall_door_2.glb", 8, 1, 90], ["wall_2.glb", 8, 3, 90], ["wall_2.glb", 8, 5, 90],
  36 	["wall_door_2.glb", 4, 1, 90], ["wall_2.glb", 4, 3, 90], ["wall_2.glb", 4, 5, 90],
  37 ]
  38 const POSTS := [[0, 0], [4, 0], [8, 0], [0, 4], [4, 4], [8, 4], [0, 6], [4, 6], [8, 6]]
  39 ## [file, x, z, rotation]. Equipment bay holds the working set; drying storage holds the spares.
  40 const EQUIPMENT_PLACES := [
  41 	["air_mover.glb", 4.7, 0.8, 0], ["air_mover.glb", 5.5, 0.8, 30], ["dehumidifier.glb", 7.3, 1.0, 0], ["moisture_meter.glb", 6.0, 2.6, 0],
  42 	["dehumidifier.glb", 4.75, 5.2, 0], ["dehumidifier.glb", 5.45, 5.2, 0], ["air_mover.glb", 7.2, 5.0, 90],
  43 ]
  44 ## Camera poses: [position, look-at target, fov]. The owner camera opens on wide-start and tilts and zooms to wide.
  45 const VIEWS := {
  46 	"wide-start": [Vector3(7.0, 18.0, 28.0), Vector3(7.0, 0.0, 3.0), 70.0],
  47 	"wide": [Vector3(7.0, 9.0, 14.0), Vector3(7.0, 0.5, 3.0), 45.0],
  48 	"office": [Vector3(2.0, 9.0, 6.5), Vector3(2.0, 0.0, 2.0), 50.0],
  49 	"equipment-bay": [Vector3(6.0, 8.0, 6.5), Vector3(6.0, 0.0, 2.0), 50.0],
  50 	## R4 photo mode: one view per remaining area, and close-ups from standing eye height inside two rooms (walls are 3 m).
  51 	"dispatch": [Vector3(2.0, 8.0, 9.5), Vector3(2.0, 0.0, 5.0), 50.0],
  52 	"drying-storage": [Vector3(6.0, 8.0, 9.5), Vector3(6.0, 0.0, 5.0), 50.0],
  53 	"vehicle-area": [Vector3(11.0, 9.0, 8.5), Vector3(11.0, 0.0, 2.0), 50.0],
  54 	"equipment-close": [Vector3(6.0, 1.9, 3.75), Vector3(6.0, 0.0, 1.7), 60.0],
  55 	"storage-close": [Vector3(5.1, 1.6, 7.2), Vector3(5.1, 0.6, 5.2), 60.0],
  56 }
  57 const ENVIRONMENT := "res://assets/environment/training_room_env.tres"
  58 const TILT_ZOOM_S := 3.0
  59 const VIEW_MOVE_S := 1.0
  60 const REFRESH_S := 1.0
  61 
  62 signal camera_arrived
  63 
  64 var _client: RWServiceClient
  65 var _hud: RWHud
  66 var _cam: Camera3D
  67 var _labels := {}
  68 var _from: Array = []
  69 var _to: Array = []
  70 var _t := 0.0
  71 var _dur := 0.0
  72 var _moving := false
  73 
  74 
  75 func _ready() -> void:
  76 	add_child(build_world())
  77 	add_child(build_environment())
  78 	add_child(build_sun())
  79 	_cam = Camera3D.new()
  80 	add_child(_cam)
  81 	_cam.make_current()
  82 	_set_pose(VIEWS["wide-start"])
  83 	_hud = RWHud.new()
  84 	add_child(_hud)
  85 	var url: String = load("res://core/boot.gd").user_arg("--rw-service=")
  86 	_client = RWServiceClient.new(url)
  87 	add_child(_client)
  88 	_client.state_changed.connect(_show)
  89 	var timer := Timer.new()
  90 	timer.wait_time = REFRESH_S
  91 	timer.autostart = true
  92 	timer.timeout.connect(func() -> void: _client.refresh())
  93 	add_child(timer)
  94 	await refresh()
  95 	await show_view("wide", TILT_ZOOM_S)
  96 
  97 
  98 ## The sky, ambient light, tone map and post effects (R1 lighting pass). The look audit (harness/look_audit.gd) checks it.
  99 static func build_environment() -> WorldEnvironment:
 100 	var env := WorldEnvironment.new()
 101 	env.name = "Environment"
 102 	env.environment = load(ENVIRONMENT)
 103 	return env
 104 
 105 
 106 ## Late-morning Queensland sun: warm, soft-edged shadows (angular distance), shadows out to the vehicle area.
 107 ## The physical sky takes its sun position and colour from this light.
 108 static func build_sun() -> DirectionalLight3D:
 109 	var sun := DirectionalLight3D.new()
 110 	sun.name = "Sun"
 111 	sun.rotation_degrees = Vector3(-55, 35, 0)
 112 	sun.light_color = Color(1.0, 0.96, 0.9)
 113 	sun.light_energy = 1.3
 114 	sun.light_angular_distance = 0.5
 115 	sun.shadow_enabled = true
 116 	sun.directional_shadow_max_distance = 60.0
 117 	return sun
 118 
 119 
 120 ## Builds the geometry and the five area anchors with their labels. Deterministic; needs no scene tree or service.
 121 func build_world() -> Node3D:
 122 	var world := Node3D.new()
 123 	world.name = "World"
 124 	for id in AREAS:
 125 		var area := Node3D.new()
 126 		area.name = "area_" + id  # ":" is not allowed in a node name
 127 		var anchor: Array = AREAS[id]["anchor"]
 128 		area.position = Vector3(anchor[0], 0, anchor[1])
 129 		world.add_child(area)
 130 		for cell in AREAS[id]["floors"]:
 131 			world.add_child(_place("floor_2x2.glb", cell[0], cell[1], 0))
 132 		var label := Label3D.new()
 133 		label.name = "label_" + id
 134 		label.text = ""
 135 		label.font_size = 64
 136 		label.pixel_size = 0.005
 137 		label.outline_size = 12
 138 		label.billboard = BaseMaterial3D.BILLBOARD_ENABLED
 139 		label.position = Vector3(anchor[0], 1.5 if id == "vehicle-area" else 3.4, anchor[1])
 140 		world.add_child(label)
 141 	for w in WALLS:
 142 		world.add_child(_place(w[0], w[1], w[2], w[3]))
 143 	for p in POSTS:
 144 		world.add_child(_place("corner_post.glb", p[0], p[1], 0))
 145 	for e in EQUIPMENT_PLACES:
 146 		world.add_child(_place(e[0], e[1], e[2], e[3]))
 147 	return world
 148 
 149 
 150 ## One kit or equipment piece at (x, z) on the floor, with the audited material for its kind on every surface.
 151 func _place(file: String, x: float, z: float, rot_deg: float) -> Node3D:
 152 	var dir := EQUIPMENT if KIND[file] == "equipment" else KIT
 153 	var piece: Node3D = (load(dir + file) as PackedScene).instantiate()
 154 	piece.position = Vector3(x, 0, z)
 155 	piece.rotation_degrees = Vector3(0, rot_deg, 0)
 156 	var mat: Material = load(MATERIALS[KIND[file]])
 157 	for mi in _meshes(piece, []):
 158 		for i in mi.mesh.get_surface_count():
 159 			mi.set_surface_override_material(i, mat)
 160 	return piece
 161 
 162 
 163 static func _meshes(node: Node, out: Array) -> Array:
 164 	if node is MeshInstance3D:
 165 		out.append(node)
 166 	for child in node.get_children():
 167 		_meshes(child, out)
 168 	return out
 169 
 170 
 171 ## Reads the service and renders what it returned.
 172 func refresh() -> Dictionary:
 173 	return await _client.refresh()
 174 
 175 
 176 func _show(state: Dictionary) -> void:
 177 	_hud.show_state(state)
 178 	var areas: Array = []
 179 	if typeof(state.get("homeBase")) == TYPE_DICTIONARY:
 180 		areas = state.homeBase.get("areas", [])
 181 	for id in AREAS:
 182 		var text := ""
 183 		for a in areas:
 184 			if typeof(a) == TYPE_DICTIONARY and a.get("id") == id:
 185 				text = String(a.get("label", ""))
 186 		var label: Label3D = get_node_or_null("World/label_" + id)
 187 		if label != null:
 188 			label.text = text
 189 
 190 
 191 ## Exactly what is on screen: HUD values plus the five area labels. A checker compares this with the service state.
 192 func displayed_state() -> Dictionary:
 193 	var shown := _hud.displayed()
 194 	var labels := {}
 195 	for id in AREAS:
 196 		var label: Label3D = get_node_or_null("World/label_" + id)
 197 		labels[id] = label.text if label != null else ""
 198 	shown["area_labels"] = labels
 199 	return shown
 200 
 201 
 202 ## Moves the owner camera to a named view over `seconds`, then returns.
 203 func show_view(view: String, seconds: float = VIEW_MOVE_S) -> void:
 204 	if not VIEWS.has(view):
 205 		push_error("unknown camera view: " + view)
 206 		return
 207 	_from = [_cam.position, _target(), _cam.fov]
 208 	_to = VIEWS[view]
 209 	_t = 0.0
 210 	_dur = maxf(seconds, 0.001)
 211 	_moving = true
 212 	await camera_arrived
 213 
 214 
 215 ## Returns once the opening tilt-and-zoom (or any camera move) has finished.
 216 func camera_ready() -> void:
 217 	if _moving:
 218 		await camera_arrived
 219 
 220 
 221 func _process(delta: float) -> void:
 222 	if not _moving:
 223 		return
 224 	_t = minf(_t + delta, _dur)
 225 	var k := smoothstep(0.0, 1.0, _t / _dur)
 226 	_set_pose([_from[0].lerp(_to[0], k), _from[1].lerp(_to[1], k), lerpf(_from[2], _to[2], k)])
 227 	if _t >= _dur:
 228 		_moving = false
 229 		camera_arrived.emit()
 230 
 231 
 232 func _set_pose(pose: Array) -> void:
 233 	_cam.position = pose[0]
 234 	_cam.look_at(pose[1])
 235 	_cam.fov = pose[2]
 236 	set_meta("look_target", pose[1])
 237 
 238 
 239 func _target() -> Vector3:
 240 	return get_meta("look_target", Vector3.ZERO)
client/harness/runs/l1-photo.json
   1 {
   2   "run_id": "l1-photo",
   3   "purpose": "R4 photo mode (docs/REALISM-GROWTH-PLAN.md): the owner creates the fictional business, then the camera visits every named view of the home base and one frame is saved per view for review. The L1 checks stay in l1-home-base.json; this run only re-asserts what the frames depend on.",
   4   "setup": {"goto": "briefing"},
   5   "actions": [
   6     {"raw": {"id": "photo-create", "expectedRevision": 0, "type": "create-business", "name": "Fictional Restorers Pty Ltd",
   7              "address": {"line1": "12 Fictional Road", "suburb": "Fortitude Valley", "region": "QLD", "postcode": "4006", "country": "AU"}}}
   8   ],
   9   "assertions": [
  10     {"after_action": 0, "path": "business", "equals": null},
  11     {"after_action": 1, "response": "status", "equals": 200},
  12     {"after_action": 1, "path": "business.name", "equals": "Fictional Restorers Pty Ltd"},
  13     {"after_action": 1, "path": "homeBase.areas", "equals": [
  14       {"id": "office", "label": "Office"}, {"id": "dispatch", "label": "Dispatch"}, {"id": "equipment-bay", "label": "Equipment bay"},
  15       {"id": "vehicle-area", "label": "Vehicle area"}, {"id": "drying-storage", "label": "Drying storage"}]},
  16     {"after_action": 1, "path": "revision", "equals": 1},
  17     {"after_action": 1, "path": "source", "equals": "simulation"}
  18   ],
  19   "checkpoints": [
  20     {"name": "wide", "after_action": 1, "camera": "wide"},
  21     {"name": "office", "after_action": 1, "camera": "office"},
  22     {"name": "dispatch", "after_action": 1, "camera": "dispatch"},
  23     {"name": "equipment-bay", "after_action": 1, "camera": "equipment-bay"},
  24     {"name": "drying-storage", "after_action": 1, "camera": "drying-storage"},
  25     {"name": "vehicle-area", "after_action": 1, "camera": "vehicle-area"},
  26     {"name": "equipment-close", "after_action": 1, "camera": "equipment-close"},
  27     {"name": "storage-close", "after_action": 1, "camera": "storage-close"}
  28   ]
  29 }
client/harness/runs/l1-home-base.json
   1 {
   2   "run_id": "l1-home-base",
   3   "purpose": "L1 (UNI-2953): the owner creates a fictional business profile. The service owns the address rule (Australia or New Zealand only), the currency, the time zone, the four separate stats and the five home-base areas; the client displays them. Checks ACC-1a, ACC-1b, NEG-1 and RUL-1 of docs/checks/L1-exact-checks.md; ACC-1c and ACC-1d are read from the film and the display snapshots.",
   4   "setup": {"goto": "briefing"},
   5   "actions": [
   6     {"raw": {"id": "l1-create", "expectedRevision": 0, "type": "create-business", "name": "Fictional Restorers Pty Ltd",
   7              "address": {"line1": "12 Fictional Road", "suburb": "Fortitude Valley", "region": "QLD", "postcode": "4006", "country": "AU"}}},
   8     {"raw": {"id": "l1-abroad", "expectedRevision": 1, "type": "create-business", "name": "Offshore Restorers",
   9              "address": {"line1": "1 Example Street", "suburb": "Springfield", "region": "OR", "postcode": "97477", "country": "US"}}},
  10     {"raw": {"id": "l1-missing", "expectedRevision": 1, "type": "create-business", "name": "Incomplete Restorers",
  11              "address": {"line1": "3 Fictional Lane", "suburb": "Newmarket", "region": "QLD", "country": "AU"}}},
  12     {"raw": {"id": "l1-second", "expectedRevision": 1, "type": "create-business", "name": "Second Restorers",
  13              "address": {"line1": "9 Fictional Street", "suburb": "Ponsonby", "region": "Auckland", "postcode": "1011", "country": "NZ"}}}
  14   ],
  15   "assertions": [
  16     {"after_action": 0, "path": "business", "equals": null},
  17     {"after_action": 0, "path": "homeBase", "equals": null},
  18     {"after_action": 1, "response": "status", "equals": 200},
  19     {"after_action": 1, "path": "business.name", "equals": "Fictional Restorers Pty Ltd"},
  20     {"after_action": 1, "path": "business.address.country", "equals": "AU"},
  21     {"after_action": 1, "path": "business.address.region", "equals": "QLD"},
  22     {"after_action": 1, "path": "business.address.postcode", "equals": "4006"},
  23     {"after_action": 1, "path": "business.currency", "equals": "AUD"},
  24     {"after_action": 1, "path": "business.timeZone", "equals": "Australia/Brisbane"},
  25     {"after_action": 1, "path": "business.stats.reputation", "equals": 0},
  26     {"after_action": 1, "path": "business.stats.businessCredits", "equals": 0},
  27     {"after_action": 1, "path": "business.stats.capability", "equals": 0},
  28     {"after_action": 1, "path": "business.stats.industryContribution", "equals": 0},
  29     {"after_action": 1, "path": "homeBase.areas", "equals": [
  30       {"id": "office", "label": "Office"}, {"id": "dispatch", "label": "Dispatch"}, {"id": "equipment-bay", "label": "Equipment bay"},
  31       {"id": "vehicle-area", "label": "Vehicle area"}, {"id": "drying-storage", "label": "Drying storage"}]},
  32     {"after_action": 1, "path": "revision", "equals": 1},
  33     {"after_action": 1, "path": "stage", "equals": "briefing"},
  34     {"after_action": 2, "response": "status", "equals": 400},
  35     {"after_action": 2, "response": "code", "equals": "invalid-address"},
  36     {"after_action": 2, "response": "reason", "equals": "country-outside-au-nz"},
  37     {"after_action": 2, "path": "revision", "equals": 1},
  38     {"after_action": 2, "path": "business.name", "equals": "Fictional Restorers Pty Ltd"},
  39     {"after_action": 3, "response": "status", "equals": 400},
  40     {"after_action": 3, "response": "code", "equals": "invalid-command"},
  41     {"after_action": 3, "path": "revision", "equals": 1},
  42     {"after_action": 4, "response": "status", "equals": 409},
  43     {"after_action": 4, "response": "code", "equals": "invalid-stage"},
  44     {"after_action": 4, "path": "revision", "equals": 1},
  45     {"after_action": 4, "path": "business.address.country", "equals": "AU"},
  46     {"after_action": 4, "path": "source", "equals": "simulation"},
  47     {"after_action": 4, "path": "professionalEvidence", "equals": "not-assessed"}
  48   ],
  49   "checkpoints": [
  50     {"name": "wide", "after_action": 1, "camera": "wide"},
  51     {"name": "office", "after_action": 3, "camera": "office"},
  52     {"name": "equipment-bay", "after_action": 4, "camera": "equipment-bay"}
  53   ]
  54 }

 succeeded in 461ms:
receipts/R4/level-run.json
   1 {
   2   "client_commit": "089cd6d8ba758701660ab4f72d8f500b9351542d",
   3   "client_tree_clean": true,
   4   "service_commit": "b21b932255ce41049cf503cf0b06f58804323dae",
   5   "service_tree_clean": true,
   6   "run": "l1-photo",
   7   "film": {
   8     "fps": 30,
   9     "resolution": "1920x1080",
  10     "note": "Movie Maker recording; record-keeping only, never a performance measure"
  11   },
  12   "client_exit": 0,
  13   "attempts_before": 0,
  14   "problems": [],
  15   "avi_frames": [
  16     428,
  17     428
  18   ],
  19   "avi_sha256": "8b4fb6b509473df721468226e56652700a585b842cd9c0443d210a5cc101cd07",
  20   "avi_bytes": 57896394,
  21   "checkpoints": {
  22     "wide": "checkpoints\\wide.png",
  23     "office": "checkpoints\\office.png",
  24     "dispatch": "checkpoints\\dispatch.png",
  25     "equipment-bay": "checkpoints\\equipment-bay.png",
  26     "drying-storage": "checkpoints\\drying-storage.png",
  27     "vehicle-area": "checkpoints\\vehicle-area.png",
  28     "equipment-close": "checkpoints\\equipment-close.png",
  29     "storage-close": "checkpoints\\storage-close.png"
  30   },
  31   "controls": {
  32     "display shows a business name the service never held": true,
  33     "display shows a stat value the service never held": true,
  34     "display shows a field the service does not hold": true,
  35     "checkpoint without a display snapshot": true,
  36     "missing checkpoint frame": true,
  37     "blank checkpoint frame": true,
  38     "checkpoint frame at the wrong resolution": true,
  39     "film truncated to its header": true,
  40     "film that is not an AVI": true,
  41     "film whose frame chunks hold no images": true,
  42     "film whose frame chunks hold bare JPEG markers": true,
  43     "film whose frames hold JPEG markers around padding": true,
  44     "film whose frames are hollow JPEG segments": true,
  45     "film whose frames are JPEGs at half the run resolution": true,
  46     "film whose frames decode but show no picture": true
  47   },
  48   "verdict": "PASS"
  49 }
receipts/R4/l1-photo.service-evidence.json
   1 {"ok":true,"events":[{"id":"photo-create","expectedRevision":0,"type":"create-business","name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"}}],"audit":[],"attempts":[{"seq":1,"kind":"control","actor":null,"input":"briefing","control":"goto","outcome":"accepted","code":null,"reason":null,"status":200,"state":{"schemaVersion":1,"scenarioVersion":"capacity-pressure-v1","source":"simulation","role":"technician","stage":"briefing","revision":0,"warehouse":{"name":"Fictional training warehouse","availableCapacity":100},"consequence":null,"progression":{"reflections":0,"completedScenarios":0},"professionalEvidence":"not-assessed","business":null,"homeBase":null,"history":[]}},{"seq":2,"kind":"command","actor":"local-test-identity","input":{"address":{"country":"AU","line1":"12 Fictional Road","postcode":"4006","region":"QLD","suburb":"Fortitude Valley"},"expectedRevision":0,"id":"photo-create","name":"Fictional Restorers Pty Ltd","type":"create-business"},"control":null,"outcome":"accepted","code":null,"reason":null,"status":200,"state":{"schemaVersion":1,"scenarioVersion":"capacity-pressure-v1","source":"simulation","role":"technician","stage":"briefing","revision":1,"warehouse":{"name":"Fictional training warehouse","availableCapacity":100},"consequence":null,"progression":{"reflections":0,"completedScenarios":0},"professionalEvidence":"not-assessed","business":{"name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"},"currency":"AUD","timeZone":"Australia/Brisbane","stats":{"reputation":0,"businessCredits":0,"capability":0,"industryContribution":0}},"homeBase":{"areas":[{"id":"office","label":"Office"},{"id":"dispatch","label":"Dispatch"},{"id":"equipment-bay","label":"Equipment bay"},{"id":"vehicle-area","label":"Vehicle area"},{"id":"drying-storage","label":"Drying storage"}]},"history":[{"id":"photo-create","expectedRevision":0,"type":"create-business","name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"}}]}}],"state":{"schemaVersion":1,"scenarioVersion":"capacity-pressure-v1","source":"simulation","role":"technician","stage":"briefing","revision":1,"warehouse":{"name":"Fictional training warehouse","availableCapacity":100},"consequence":null,"progression":{"reflections":0,"completedScenarios":0},"professionalEvidence":"not-assessed","business":{"name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"},"currency":"AUD","timeZone":"Australia/Brisbane","stats":{"reputation":0,"businessCredits":0,"capability":0,"industryContribution":0}},"homeBase":{"areas":[{"id":"office","label":"Office"},{"id":"dispatch","label":"Dispatch"},{"id":"equipment-bay","label":"Equipment bay"},{"id":"vehicle-area","label":"Vehicle area"},{"id":"drying-storage","label":"Drying storage"}]},"history":[{"id":"photo-create","expectedRevision":0,"type":"create-business","name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"}}]}}
receipts/R4/client-output.txt
   1 Godot Engine v4.7.2.stable.official.ed1daf0bf - https://godotengine.org
   2 Vulkan 1.4.303 - Forward+ - Using Device #0: NVIDIA - NVIDIA GeForce GTX 1050
   3 
   4 Movie Maker mode enabled, recording movie in 1920���-1080 @ 30 FPS...
   5 RUN STEP f=0 film window moved off-screen to x=5320
   6 RUN STEP f=0 test service check start
   7 RUN STEP f=7 test service check done
   8 RUN STEP f=7 setup start
   9 RUN STEP f=23 setup done
  10 RUN STEP f=23 first refresh start
  11 RUN STEP f=31 first refresh done
  12 RUN STEP f=31 camera_ready start
  13 RUN STEP f=98 camera_ready done
  14 RUN STEP f=98 action 1: send start
  15 RUN BEAT t=6565 f=103 drawn=103
  16 RUN WINDOW mode=0 can_draw=true focused=false render_loop=true low_cpu=false pos=(5320, 0) no_focus=true
  17 RUN STEP f=106 action 1: send done
  18 RUN STEP f=106 action 1: refresh start
  19 RUN STEP f=114 action 1: refresh done
  20 RUN STEP f=114 capture wide: camera to wide
  21 RUN STEP f=145 capture wide: refresh
  22 RUN STEP f=153 capture wide: waiting for the frame to draw
  23 RUN STEP f=153 capture wide: frame drawn
  24 RUN STEP f=153 capture office: camera to office
  25 RUN STEP f=184 capture office: refresh
  26 RUN STEP f=192 capture office: waiting for the frame to draw
  27 RUN STEP f=192 capture office: frame drawn
  28 RUN STEP f=192 capture dispatch: camera to dispatch
  29 RUN BEAT t=11591 f=199 drawn=199
  30 RUN WINDOW mode=0 can_draw=true focused=false render_loop=true low_cpu=false pos=(5320, 0) no_focus=true
  31 RUN STEP f=223 capture dispatch: refresh
  32 RUN STEP f=231 capture dispatch: waiting for the frame to draw
  33 RUN STEP f=231 capture dispatch: frame drawn
  34 RUN STEP f=231 capture equipment-bay: camera to equipment-bay
  35 RUN STEP f=262 capture equipment-bay: refresh
  36 RUN STEP f=270 capture equipment-bay: waiting for the frame to draw
  37 RUN STEP f=270 capture equipment-bay: frame drawn
  38 RUN STEP f=270 capture drying-storage: camera to drying-storage
  39 RUN BEAT t=16619 f=289 drawn=289
  40 RUN WINDOW mode=0 can_draw=true focused=false render_loop=true low_cpu=false pos=(5320, 0) no_focus=true
  41 RUN STEP f=301 capture drying-storage: refresh
  42 RUN STEP f=309 capture drying-storage: waiting for the frame to draw
  43 RUN STEP f=309 capture drying-storage: frame drawn
  44 RUN STEP f=309 capture vehicle-area: camera to vehicle-area
  45 RUN STEP f=340 capture vehicle-area: refresh
  46 RUN STEP f=348 capture vehicle-area: waiting for the frame to draw
  47 RUN STEP f=348 capture vehicle-area: frame drawn
  48 RUN STEP f=348 capture equipment-close: camera to equipment-close
  49 RUN BEAT t=21644 f=379 drawn=379
  50 RUN WINDOW mode=0 can_draw=true focused=false render_loop=true low_cpu=false pos=(5320, 0) no_focus=true
  51 RUN STEP f=379 capture equipment-close: refresh
  52 RUN STEP f=387 capture equipment-close: waiting for the frame to draw
  53 RUN STEP f=387 capture equipment-close: frame drawn
  54 RUN STEP f=387 capture storage-close: camera to storage-close
  55 RUN STEP f=418 capture storage-close: refresh
  56 RUN STEP f=426 capture storage-close: waiting for the frame to draw
  57 RUN STEP f=426 capture storage-close: frame drawn
  58 --------------------------------------------------------------------------------
  59 Done recording movie at path: C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\R4\run.avi
  60 428 frames at 30 FPS (movie length: 00:00:14:08), recorded in 00:00:25 (56% of real-time speed).
  61 CPU render time: 0.19 seconds (average: 0.44 ms/frame)
  62 GPU render time: 6.14 seconds (average: 14.35 ms/frame)
  63 Encoding time: 8.89 seconds (average: 20.78 ms/frame)
  64 --------------------------------------------------------------------------------
receipts/phase4/phase4-check.txt
   1 PASS service_tests_and_typecheck
   2 s deprecated, please use `oxc` instead.[39m
   3 [33mThe plugin "vite-tsconfig-paths" is detected. Vite now supports tsconfig paths resolution natively via the [1mresolve.tsconfigPaths[22m option. You can remove the plugin and set [1mresolve.tsconfigPaths: true[22m in your Vite config instead.[39m
   4 [33m(!) Your Vite config uses features that are unsupported by `configLoader: 'native'`, which is planned to become the default in a future major version of Vite:
   5   - `__dirname` (vitest.config.mts:80:25). Use `import.meta.dirname` instead
   6 Set `VITE_CONFIG_NATIVE_IGNORE_WARNING=true` to suppress this warning.[39m
   7 [2m9:06:22 am[22m [33m[1m[vite][22m[39m [33mwarning: `esbuild` option was specified by "vitest:project" plugin. This option is deprecated, please use `oxc` instead.[39m
   8 [33mThe plugin "vite-tsconfig-paths" is detected. Vite now supports tsconfig paths resolution natively via the [1mresolve.tsconfigPaths[22m option. You can remove the plugin and set [1mresolve.tsconfigPaths: true[22m in your Vite config instead.[39m
   9 [33m(!) Your Vite config uses features that are unsupported by `configLoader: 'native'`, which is planned to become the default in a future major version of Vite:
  10   - `__dirname` (vitest.config.mts:80:25). Use `import.meta.dirname` instead
  11 Set `VITE_CONFIG_NATIVE_IGNORE_WARNING=true` to suppress this warning.[39m
  12 [2m9:06:23 am[22m [33m[1m[vite][22m[39m [33mwarning: `esbuild` option was specified by "vitest:project" plugin. This option is deprecated, please use `oxc` instead.[39m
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
  32 ok   res://harness/film_decode.gd
  33 ok   res://harness/look_audit.gd
  34 ok   res://harness/material_audit.gd
  35 ok   res://harness/probe.gd
  36 ok   res://harness/scene_audit.gd
  37 ok   res://levels/l1_home_base/home_base.gd
  38 ok   res://tests/test_rw_types.gd
  39 ok   res://tests_control/test_must_fail.gd
  40 ok   res://ui/hud.gd
  41 PARSE CHECK: ALL OK
  42 
  43 PASS control_broken_script_fails_parse
  44 FAIL res://broken.gd
  45 
  46 godot_console.exe : SCRIPT ERROR: Parse Error: Expected parameter name.
  47     + CategoryInfo          : NotSpecified: (SCRIPT ERROR: P...parameter name.:String) [], RemoteException
  48     + FullyQualifiedErrorId : NativeCommandError
  49 ERROR: Failed to load script "res://broken.gd" with error "Parse error".
  50 
  51 
  52 
  53 PARSE CHECK: 1 FAILED
  54 
  55 PASS gdunit_client_tests_pass
  56  PASSED[0m[38;2;100;149;237m 2ms[0m
  57 [38;2;128;128;128m[0m
  58   [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_hud_displayed_reads_the_labels_not_a_cache[0m[38;2;34;139;34m STARTED[0m[38;2;128;128;128m[0m
  59   [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_hud_displayed_reads_the_labels_not_a_cache[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 3ms[0m
  60 [38;2;128;128;128m[0m
  61   [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_hud_shows_only_values_the_service_holds[0m[38;2;34;139;34m STARTED[0m[38;2;128;128;128m[0m
  62   [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_hud_shows_only_values_the_service_holds[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 5ms[0m
  63 [38;2;128;128;128m[0m
  64 [38;2;30;144;255mStatistics:[0m[38;2;128;128;128m 8 test cases | 0 errors | 0 failures | 0 flaky | 0 skipped | 0 orphans |[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 48ms[0m
  65 [38;2;128;128;128m[0m
  66 [38;2;128;128;128m[0m
  67 [38;2;30;144;255mOverall Summary:[0m[38;2;255;255;255m 8 test cases | 0 errors | 0 failures | 0 flaky | 0 skipped | 0 orphans |[0m
  68 [38;2;233;150;122mExecuted test suites: (1/1)[0m
  69 [38;2;233;150;122mExecuted test cases : (8/8)[0m
  70 [38;2;233;150;122mTotal execution time: 48ms[0m
  71 [38;2;255;255;255m [0m[38;2;100;149;237mOpen XML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_68/results.xml[0m
  72 [38;2;100;149;237mOpen HTML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_68/index.html[0m
  73 [38;2;233;150;122mExit code: 0[0m
  74 Run dispose test resources
  75 
  76 PASS control_gdunit_reports_failure
  77 hook 'GdUnitHtmlTestReporter' installed.[0m
  78 [38;2;100;149;237mSession hook 'GdUnitXMLTestReporter' installed.[0m
  79 [38;2;0;206;209mRun Test Suite: [0m[38;2;250;235;215mres://tests_control/test_must_fail.gd[0m
  80   [38;2;250;235;215mres://tests_control/test_must_fail.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_control_deliberately_fails[0m[38;2;34;139;34m STARTED[0m[38;2;128;128;128m[0m
  81   [38;2;250;235;215mres://tests_control/test_must_fail.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_control_deliberately_fails[0m[38;2;178;34;34m[1m FAILED[0m[38;2;100;149;237m 4ms[0m
  82   [38;2;0;206;209m[1m[4mReport:[0m
  83   [38;2;128;128;128m[38;2;255;69;0mExpecting:[0m
  84  [38;2;30;144;255m3[0m
  85  but was
  86  [38;2;30;144;255m2[0m[0m[38;2;173;216;230m	at 'test_control_deliberately_fails' in res://tests_control/test_must_fail.gd:7[0m[38;2;128;128;128m[0m
  87 [38;2;128;128;128m[0m
  88 [38;2;30;144;255mStatistics:[0m[38;2;128;128;128m 1 test cases | 0 errors | 1 failures | 0 flaky | 0 skipped | 0 orphans |[0m[38;2;178;34;34m[1m FAILED[0m[38;2;100;149;237m 11ms[0m
  89 [38;2;128;128;128m[0m
  90 [38;2;128;128;128m[0m
  91 [38;2;30;144;255mOverall Summary:[0m[38;2;255;255;255m 1 test cases | 0 errors | 1 failures | 0 flaky | 0 skipped | 0 orphans |[0m
  92 [38;2;233;150;122mExecuted test suites: (1/1)[0m
  93 [38;2;233;150;122mExecuted test cases : (1/1)[0m
  94 [38;2;233;150;122mTotal execution time: 11ms[0m
  95 [38;2;255;255;255m [0m[38;2;100;149;237mOpen XML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_69/results.xml[0m
  96 [38;2;100;149;237mOpen HTML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_69/index.html[0m
  97 [38;2;178;34;34mExit code: 100[0m
  98 Run dispose test resources
  99 
 100 PASS completion_checker_unit_tests
 101 ....................................
 102 ----------------------------------------------------------------------
 103 Ran 36 tests in 0.288s
 104 
 105 OK
 106 
 107 PASS export_scan_and_exported_smoke_test
 108 PASS types_current_before_export
 109 PASS player_scan_clean
 110 PASS player_probe_ran
 111 PASS player_probe_every_route_failed
 112 PASS control_debug_scan_detects_console
 113 PASS control_debug_probe_reaches_each_route
 114 player probe attempts: {"boot_holds_console": false, "console_node_present": false, "console_script_exists": false, "console_script_loads": false, "debug_build_flag": false, "debug_dir_exists": false, "run_executor_script_exists": false, "toggle_key_opened_console": false}
 115 debug  probe attempts: {"boot_holds_console": true, "console_node_present": true, "console_script_exists": true, "console_script_loads": true, "debug_build_flag": true, "debug_dir_exists": true, "run_executor_script_exists": true, "toggle_key_opened_console": true}
 116 debug scan hits: ['res://debug/debug_console.gd.remap', 'res://debug/debug_console.gdc', 'res://debug/run_executor.gd.remap', 'res://debug/run_executor.gdc'] []
 117 EXPORT CHECK: PASS
 118 
 119 PASS scripted_runs_accepted_and_live_control_refused
 120 ACCEPTED p4-smoke 
 121 ACCEPTED p4-negative 
 122 PASS control: debug client refuses to run against a live service
 123 RUN HARNESS: PASS
 124 
 125 PASS control_forged_records_rejected_against_service_attempt_log
 126 PASS original smoke record accepted
 127 PASS original negative record accepted
 128 PASS F8 declared action changed, record rebound to the new file: rejected
 129 PASS F9 fabricated intermediate state: rejected
 130 PASS F10 rejected attempt missing from service evidence: rejected
 131 PASS F11 goto, hidden rejected reflect, second goto, then the run's actions: rejected
 132 PASS F12 a rejected privileged control (malformed /test/reset) logged after setup: rejected
 133 PASS F13 an attempt between the client launch and its setup: rejected
 134 PASS F14 assertion on an invented response field, record and run file rebound: rejected
 135 PASS F15 final_state differs from the service only by a nested true for 1: rejected
 136 PASS F16 assertion expecting a nested true, record rebound to it: rejected
 137 PASS F17 correct numeric expectation, recorded actual fabricated with a nested true: rejected
 138 PASS F18 run file, record and service evidence all hold an overflowing number: rejected
 139 PASS F19 run file, record and service evidence all hold an integer beyond 2^53: rejected
 140 PASS F20 run file writes 100.000000000000001 where the client read and sent 100: rejected
 141 PASS F21 a checkpoint at an action count the run can never reach: rejected
 142 PASS F22 run file repeats an object key: rejected
 143 FORGERY CONTROLS: PASS
 144 
 145 PASS control_wrong_assertion_rejected
 146 REJECTED control-wrong-assertion ['client exited 1', 'assertion 1 fails on recomputation: {"after_action": 1, "path": "warehouse.availableCapacity", "equals": 60} actual=20.0']
 147 PASS control: debug client refuses to run against a live service
 148 RUN HARNESS: FAIL
 149 
 150 PASS benchmark_runs_and_records
 151 frames=14725 avg_fps=490.8 1%low=316.2 p99=3.09ms max=3.50ms stalls=0 adapter=NVIDIA GeForce GTX 1050 res=1920x1080
 152 BENCH RECORDED (record-only): C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\phase4\bench-selftest.json
 153 
 154 PASS control_missing_bench_scene_refused
 155 BENCH FAILED TO RUN 4 {
 156   "error": "benchmark scene not found: res://harness/does_not_exist.tscn",
 157   "scene": "res://harness/does_not_exist.tscn"
 158 }
 159 
 160 PHASE 4 CHECK: PASS

 succeeded in 533ms:
client/debug/run_executor.gd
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
  16 ## A checkpoint may name a camera view ("camera": "wide"). With --rw-checkpoints=<dir> (filmed level runs, not headless),
  17 ## each checkpoint moves the main scene's camera to that view, re-reads the service into the display, saves the frame as
  18 ## <dir>/<name>.png and records what the scene displayed under "display" (compared with the service state by tools/run_level.py).
  19 
  20 var _record := {}
  21 var _display := {}
  22 var _checkpoint_dir := ""
  23 var _beat: Thread
  24 var _beat_stop := false
  25 
  26 
  27 func run(run_file: String, record_path: String) -> void:
  28 	_to_background()
  29 	_beat = Thread.new()
  30 	_beat.start(_heartbeat)
  31 	var exit_code := await _run(run_file, record_path)
  32 	_beat_stop = true
  33 	_beat.wait_to_finish()
  34 	get_tree().quit(exit_code)
  35 
  36 
  37 ## The film window must stay drawable without getting in the founder's way. During filmed runs it came to the front, was
  38 ## minimised, and the engine stopped drawing (12 Oct: RUN WINDOW showed mode=1, can_draw=false), so a capture waited for
  39 ## a frame that never came. In Movie Maker mode the window takes no focus (project.godot, no_focus.movie) and
  40 ## _to_background() moves it past the right edge of every screen with its minimise button off. If it is still minimised,
  41 ## it is restored on the next frame (off-screen) and the restore is printed.
  42 func _process(_delta: float) -> void:
  43 	if DisplayServer.get_name() != "headless" and DisplayServer.window_get_mode() == DisplayServer.WINDOW_MODE_MINIMIZED:
  44 		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
  45 		_step("film window was minimised; restored")
  46 
  47 
  48 func _to_background() -> void:
  49 	if DisplayServer.get_name() == "headless" or Engine.get_write_movie_path() == "":
  50 		return
  51 	var right := 0
  52 	for i in DisplayServer.get_screen_count():
  53 		right = maxi(right, DisplayServer.screen_get_position(i).x + DisplayServer.screen_get_size(i).x)
  54 	DisplayServer.window_set_flag(DisplayServer.WINDOW_FLAG_MINIMIZE_DISABLED, true)
  55 	DisplayServer.window_set_position(Vector2i(right + 200, 0))
  56 	_step("film window moved off-screen to x=%d" % (right + 200))
  57 
  58 
  59 ## A second thread prints the engine's process and drawn frame counts every 5 s. If a filmed run stalls and the
  60 ## counts stop moving, the main loop itself is stuck (inside drawing); if they keep moving, a wait missed its signal.
  61 func _heartbeat() -> void:
  62 	var last := Time.get_ticks_msec()
  63 	while not _beat_stop:
  64 		OS.delay_msec(100)
  65 		if Time.get_ticks_msec() - last >= 5000:
  66 			last = Time.get_ticks_msec()
  67 			print("RUN BEAT t=%d f=%d drawn=%d" % [last, Engine.get_process_frames(), Engine.get_frames_drawn()])
  68 			_window_beat.call_deferred()
  69 
  70 
  71 ## Main-thread half of the heartbeat: the window state that decides whether the engine draws a frame.
  72 func _window_beat() -> void:
  73 	print("RUN WINDOW mode=%d can_draw=%s focused=%s render_loop=%s low_cpu=%s pos=%s no_focus=%s" % [
  74 		DisplayServer.window_get_mode(), DisplayServer.window_can_draw(), DisplayServer.window_is_focused(),
  75 		RenderingServer.render_loop_enabled, OS.low_processor_usage_mode, DisplayServer.window_get_position(),
  76 		DisplayServer.window_get_flag(DisplayServer.WINDOW_FLAG_NO_FOCUS)])
  77 
  78 
  79 func _run(run_file: String, record_path: String) -> int:
  80 	var text := FileAccess.get_file_as_string(run_file)
  81 	var spec: Variant = JSON.parse_string(text)
  82 	if typeof(spec) != TYPE_DICTIONARY:
  83 		return _fail(record_path, "run file is not a JSON object")
  84 	var console: Node = get_node_or_null("/root/DebugConsole")
  85 	if console == null:
  86 		await get_tree().process_frame
  87 		console = get_node_or_null("/root/DebugConsole")
  88 	if console == null:
  89 		return _fail(record_path, "DebugConsole not present")
  90 	_step("test service check start")
  91 	var is_test: bool = await console.is_test_service()
  92 	_step("test service check done")
  93 	if not is_test:
  94 		return _fail(record_path, "service is not the isolated test service")
  95 
  96 	var client := RWServiceClient.new(console.test_service_url)
  97 	add_child(client)
  98 	var setup: Dictionary = spec.get("setup", {})
  99 	_step("setup start")
 100 	var prep: Dictionary = await console.goto_stage(String(setup.get("goto", "briefing")))
 101 	_step("setup done")
 102 	if not prep.ok:
 103 		return _fail(record_path, "setup failed: %s" % JSON.stringify(prep.body))
 104 	_step("first refresh start")
 105 	await client.refresh()
 106 	_step("first refresh done")
 107 
 108 	var actions: Array = spec.get("actions", [])
 109 	var assertions: Array = spec.get("assertions", [])
 110 	var checkpoints: Array = spec.get("checkpoints", [])
 111 	var responses: Array = []
 112 	var commands_sent: Array = []
 113 	var states: Array = [client.state.duplicate(true)]
 114 	var checkpoints_hit: Array = []
 115 	var actions_run := 0
 116 	var run_id := String(spec.get("run_id", "run"))
 117 	_checkpoint_dir = load("res://core/boot.gd").user_arg("--rw-checkpoints=")
 118 	var scene := get_tree().current_scene
 119 	if scene != null and scene.has_method("camera_ready"):
 120 		_step("camera_ready start")
 121 		await scene.camera_ready()  # the owner camera's opening move plays before the first command (L1 ACC-1c)
 122 		_step("camera_ready done")
 123 
 124 	await _checkpoint(checkpoints, 0, checkpoints_hit)
 125 	for i in actions.size():
 126 		var action: Dictionary = actions[i]
 127 		var command: Dictionary
 128 		if action.has("raw"):
 129 			command = action.raw
 130 		else:
 131 			var id := "%s-%d" % [run_id, i + 1]
 132 			match String(action.get("type", "")):
 133 				RWTypes.COMMANDTYPE_DECIDE:
 134 					command = RWTypes.decide(id, client.revision(), String(action.get("choice", "")))
 135 				RWTypes.COMMANDTYPE_REFLECT:
 136 					command = RWTypes.reflect(id, client.revision())
 137 				RWTypes.COMMANDTYPE_COMPLETE:
 138 					command = RWTypes.complete(id, client.revision())
 139 				_:
 140 					command = action
 141 		_step("action %d: send start" % (i + 1))
 142 		var response: Dictionary = await client.send(command, action.get("actor", null))
 143 		_step("action %d: send done" % (i + 1))
 144 		var body: Variant = response.body
 145 		var is_dict := typeof(body) == TYPE_DICTIONARY
 146 		commands_sent.append(command)
 147 		responses.append({
 148 			"status": response.status,
 149 			"code": String(body.get("code", "")) if is_dict else "",
 150 			"reason": String(body.get("reason", "")) if is_dict else "",
 151 			"replayed": bool(body.get("replayed", false)) if is_dict else false,
 152 		})
 153 		_step("action %d: refresh start" % (i + 1))
 154 		await client.refresh()
 155 		_step("action %d: refresh done" % (i + 1))
 156 		states.append(client.state.duplicate(true))
 157 		actions_run += 1
 158 		await _checkpoint(checkpoints, actions_run, checkpoints_hit)
 159 
 160 	var assertions_run := 0
 161 	var assertions_passed := 0
 162 	var results: Array = []
 163 	for a in assertions:
 164 		assertions_run += 1
 165 		var after := int(a.get("after_action", actions_run))
 166 		var actual: Variant = null
 167 		if a.has("path"):
 168 			actual = _dig(states[clampi(after, 0, states.size() - 1)], String(a.path))
 169 		elif a.has("response") and after >= 1 and after <= responses.size():
 170 			actual = responses[after - 1].get(String(a.response))
 171 		var passed := _same(actual, a.get("equals"))
 172 		if passed:
 173 			assertions_passed += 1
 174 		results.append({"assertion": a, "actual": actual, "passed": passed})
 175 
 176 	_record = {
 177 		"run_id": run_id,
 178 		"run_file_sha256": FileAccess.get_sha256(run_file),
 179 		"actions_run": actions_run,
 180 		"assertions_run": assertions_run,
 181 		"assertions_passed": assertions_passed,
 182 		"checkpoints_hit": checkpoints_hit,
 183 		"results": results,
 184 		"commands_sent": commands_sent,
 185 		"responses": responses,
 186 		"states": states,
 187 		"final_state": client.state,
 188 		"godot_version": Engine.get_version_info().string,
 189 		"debug_build": OS.is_debug_build(),
 190 	}
 191 	if not _display.is_empty():
 192 		_record["display"] = _display
 193 	_write(record_path)
 194 	return 0 if assertions_passed == assertions_run else 1
 195 
 196 
 197 func _checkpoint(checkpoints: Array, after: int, hit: Array) -> void:
 198 	for c in checkpoints:
 199 		if int(c.get("after_action", -1)) == after:
 200 			var name := String(c.get("name", ""))
 201 			hit.append(name)
 202 			if _checkpoint_dir != "":
 203 				await _capture(name, String(c.get("camera", "")))
 204 
 205 
 206 ## Film evidence for one checkpoint: camera to the named view, display re-read from the service, frame saved.
 207 func _capture(name: String, view: String) -> void:
 208 	var scene := get_tree().current_scene
 209 	if scene == null:
 210 		return
 211 	_step("capture %s: camera to %s" % [name, view])
 212 	if view != "" and scene.has_method("show_view"):
 213 		await scene.show_view(view)
 214 	_step("capture %s: refresh" % name)
 215 	if scene.has_method("refresh"):
 216 		await scene.refresh()
 217 	if scene.has_method("displayed_state"):
 218 		_display[name] = scene.displayed_state()
 219 	if DisplayServer.get_name() == "headless":
 220 		return
 221 	_step("capture %s: waiting for the frame to draw" % name)
 222 	await RenderingServer.frame_post_draw
 223 	_step("capture %s: frame drawn" % name)
 224 	var img := get_viewport().get_texture().get_image()
 225 	img.save_png(_checkpoint_dir.path_join(name + ".png"))
 226 
 227 
 228 func _dig(state: Variant, path: String) -> Variant:
 229 	var cur: Variant = state
 230 	for part in path.split("."):
 231 		if typeof(cur) != TYPE_DICTIONARY or not (cur as Dictionary).has(part):
 232 			return null
 233 		cur = cur[part]
 234 	return cur
 235 
 236 
 237 func _same(a: Variant, b: Variant) -> bool:
 238 	if (typeof(a) == TYPE_INT or typeof(a) == TYPE_FLOAT) and (typeof(b) == TYPE_INT or typeof(b) == TYPE_FLOAT):
 239 		return float(a) == float(b)
 240 	return typeof(a) == typeof(b) and a == b
 241 
 242 
 243 func _fail(record_path: String, reason: String) -> int:
 244 	_record = {"error": reason, "actions_run": 0, "assertions_run": 0, "assertions_passed": 0, "checkpoints_hit": []}
 245 	_write(record_path)
 246 	push_error(reason)
 247 	return 2
 248 
 249 
 250 func _write(record_path: String) -> void:
 251 	if record_path == "":
 252 		print(JSON.stringify(_record))
 253 		return
 254 	var f := FileAccess.open(record_path, FileAccess.WRITE)
 255 	f.store_string(JSON.stringify(_record, "  "))
 256 	f.close()
 257 
 258 
 259 ## One line per wait in the filmed run, with the engine frame, so a stalled run shows which wait it stopped at in
 260 ## run_level.py's client output (three filmed runs stalled on 11-12 Oct with no record; cause not yet found).
 261 func _step(what: String) -> void:
 262 	print("RUN STEP f=%d %s" % [Engine.get_process_frames(), what])
client/project.godot
   1 ; Engine configuration file.
   2 ; Restoration World client. Renders, captures input, sends commands. Owns no rules.
   3 
   4 config_version=5
   5 
   6 [application]
   7 
   8 config/name="Restoration World"
   9 run/main_scene="res://levels/l1_home_base/home_base.tscn"
  10 config/features=PackedStringArray("4.7", "Forward Plus")
  11 
  12 [autoload]
  13 
  14 Boot="*res://core/boot.gd"
  15 
  16 [display]
  17 
  18 window/size/viewport_width=1920
  19 window/size/viewport_height=1080
  20 window/size/no_focus.movie=true
  21 
  22 [rendering]
  23 
  24 renderer/rendering_method="forward_plus"
tools/run_level.py
   1 """Filmed level run (L1 onward): one scripted run against the ISOLATED TEST service, recorded with Godot's Movie Maker.
   2 
   3 Unlike tools/run_harness.py (headless, Phase 4), the client runs in a window so the film and the checkpoint frames exist:
   4   <out>/run.avi                         Movie Maker recording of the whole run (record-keeping only; never a performance measure)
   5   <out>/checkpoints/<name>.png          the frame at each checkpoint, after the camera moved to the checkpoint's view
   6   <out>/<run>.record.json               the client's completion record (now with a "display" snapshot per checkpoint)
   7   <out>/<run>.service-evidence.json     the service's own attempt log, fetched by this tool
   8   <out>/level-run.json                  the verdict and every reason
   9 
  10 ACCEPTED requires all of: check_completion accepts the record against the service attempt log (as in Phase 4); run.avi
  11 exists and declares at least MIN_FRAMES frames; every checkpoint PNG exists at the run resolution and is not blank; and at
  12 every checkpoint what the scene DISPLAYED equals what the SERVICE held (L1 RUL-1): the display snapshot is compared, field
  13 for field, with the recorded state after that checkpoint's action, which check_completion has already bound to the
  14 service's attempt log. Controls then prove each new check can fail: a display snapshot with a value the service never held,
  15 a missing frame, a blank frame, a film with no frames. Each must be rejected for its own reason.
  16 
  17 Usage: python tools/run_level.py client/harness/runs/l1-home-base.json [--service-dir D:\\ug-wt-rw-service] [--out receipts/L1]
  18 exit 0 = ACCEPTED and every control behaved, 1 = otherwise
  19 """
  20 import argparse
  21 import copy
  22 import hashlib
  23 import json
  24 import os
  25 import shutil
  26 import struct
  27 import subprocess
  28 import sys
  29 
  30 import zlib
  31 
  32 ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
  33 sys.path.insert(0, os.path.join(ROOT, "tools"))
  34 import check_completion  # noqa: E402
  35 import run_harness as rh  # noqa: E402
  36 
  37 WIDTH, HEIGHT, FPS = 1920, 1080, 30
  38 # A filmed L1 run takes about 20 s (55 s inside the done gate). Three runs stalled on 11-12 Oct without a cause found;
  39 # a short cap turns a stall into a fast failure, and the client's RUN STEP lines show where it stopped.
  40 CLIENT_TIMEOUT_S = 180
  41 MIN_FRAMES = 60           # two seconds of film at FPS
  42 MIN_COLOURS = 200         # a rendered home base has far more; a blank or single-colour frame has one
  43 NONE = "-"
  44 NAV = ["Home Base", "Missions", "Training", "Business", "Community", "Opportunities"]
  45 STATS = {"reputation": "Reputation", "businessCredits": "Business Credits", "capability": "Capability", "industryContribution": "Industry Contribution"}
  46 AREAS = ["office", "dispatch", "equipment-bay", "vehicle-area", "drying-storage"]
  47 
  48 
  49 def run_client_filmed(run_file, record, service_url, out):
  50     cp_dir = os.path.join(out, "checkpoints")
  51     shutil.rmtree(cp_dir, ignore_errors=True)
  52     os.makedirs(cp_dir)
  53     avi = os.path.join(out, "run.avi")
  54     if os.path.exists(avi):
  55         os.remove(avi)
  56     args = [rh.GODOT, "--path", rh.CLIENT, "--write-movie", avi, "--fixed-fps", str(FPS), "--resolution", f"{WIDTH}x{HEIGHT}", "--",
  57             f"--rw-run={run_file}", f"--rw-record={record}", f"--rw-test-service={service_url}", f"--rw-service={service_url}",
  58             f"--rw-checkpoints={cp_dir}"]
  59     proc = subprocess.Popen(args, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
  60     try:
  61         out, _ = proc.communicate(timeout=CLIENT_TIMEOUT_S)
  62     except subprocess.TimeoutExpired:
  63         # The WinGet shim starts the engine as a child; killing only the shim leaves the engine filming (11 Oct).
  64         subprocess.run(["taskkill", "/PID", str(proc.pid), "/T", "/F"], capture_output=True)
  65         out, _ = proc.communicate()
  66         out = (out or "") + f"\nclient timed out after {CLIENT_TIMEOUT_S} s; process tree stopped"
  67     return subprocess.CompletedProcess(args, proc.returncode, out, ""), avi, cp_dir
  68 
  69 
  70 def avi_frames(path):
  71     """(declared, present): dwTotalFrames from the AVI main header and the video frame chunks actually present in the
  72     movi list. None if the file is not an AVI with a main header. A header alone proves nothing: a film cut after its
  73     header still declares every frame, so the chunks are counted. Whether each chunk is a picture is film_decode's job."""
  74     try:
  75         with open(path, "rb") as f:
  76             data = f.read()
  77     except OSError:
  78         return None
  79     if len(data) < 12 or data[:4] != b"RIFF" or data[8:12] != b"AVI ":
  80         return None
  81     declared, present, pos = None, 0, 12
  82     while pos + 8 <= len(data):
  83         tag, size = data[pos:pos + 4], struct.unpack("<I", data[pos + 4:pos + 8])[0]
  84         if tag == b"LIST":
  85             kind = data[pos + 8:pos + 12]
  86             if kind == b"hdrl" and data[pos + 12:pos + 16] == b"avih":
  87                 declared = struct.unpack("<I", data[pos + 36:pos + 40])[0]
  88             if kind == b"movi":
  89                 inner = pos + 12
  90                 end = min(pos + 8 + size, len(data))
  91                 while inner + 8 <= end:
  92                     sub, sub_size = data[inner:inner + 4], struct.unpack("<I", data[inner + 4:inner + 8])[0]
  93                     if sub[2:4] in (b"dc", b"db") and inner + 8 + sub_size <= len(data):
  94                         present += 1
  95                     inner += 8 + sub_size + (sub_size & 1)
  96         pos += 8 + size + (size & 1)
  97     return None if declared is None else (declared, present)
  98 
  99 
 100 def film_decode(path):
 101     """(decoded, first_bad): how many video frame chunks of the AVI Godot's own JPEG decoder opens as a WIDTH x HEIGHT
 102     picture, and the first failure. client/harness/film_decode.gd does the decoding (review L1 round 4, finding 1: a
 103     structure walk accepted frames no decoder can open; the gate's Python has no image library, Godot is already the
 104     toolchain). Fails closed: if Godot cannot run, nothing counts as decoded."""
 105     try:
 106         r = subprocess.run([rh.GODOT, "--headless", "--path", rh.CLIENT, "--script", "res://harness/film_decode.gd", "--",
 107                             os.path.abspath(path), str(WIDTH), str(HEIGHT)], capture_output=True, text=True, timeout=300)
 108     except (OSError, subprocess.TimeoutExpired) as e:
 109         return 0, f"film decoder did not run: {type(e).__name__}"
 110     for line in r.stdout.splitlines():
 111         if line.startswith("{"):
 112             out = json.loads(line)
 113             bad = out.get("first_bad")
 114             return int(out.get("decoded", 0)), (f"frame {bad['index']} {bad['reason']}" if bad else None)
 115     return 0, f"film decoder printed no result (exit {r.returncode})"
 116 
 117 
 118 PNG_SIG = b"\x89PNG\r\n\x1a\n"
 119 PNG_CHANNELS = {0: 1, 2: 3, 3: 1, 4: 2, 6: 4}  # colour type -> samples per pixel
 120 
 121 
 122 def png_read(path):
 123     """(width, height, distinct colour count capped at MIN_COLOURS + 1) of an 8-bit non-interlaced PNG, read with the
 124     standard library only (the done gate runs this file without the user's site-packages, so no Pillow). Raises ValueError
 125     on anything that is not such a PNG. Counting stops as soon as more than MIN_COLOURS colours are seen."""
 126     with open(path, "rb") as f:
 127         data = f.read()
 128     if data[:8] != PNG_SIG:
 129         raise ValueError("not a PNG")
 130     pos, width, height, depth, ctype, interlace, idat = 8, 0, 0, 0, 0, 0, []
 131     while pos + 8 <= len(data):
 132         length, kind = struct.unpack(">I4s", data[pos:pos + 8])
 133         body = data[pos + 8:pos + 8 + length]
 134         if kind == b"IHDR":
 135             width, height, depth, ctype, _, _, interlace = struct.unpack(">IIBBBBB", body)
 136         elif kind == b"IDAT":
 137             idat.append(body)
 138         elif kind == b"IEND":
 139             break
 140         pos += 12 + length
 141     if depth != 8 or ctype not in PNG_CHANNELS or interlace != 0:
 142         raise ValueError(f"unsupported PNG (bit depth {depth}, colour type {ctype}, interlace {interlace})")
 143     bpp = PNG_CHANNELS[ctype]
 144     stride = width * bpp
 145     raw = zlib.decompress(b"".join(idat))
 146     if len(raw) != (stride + 1) * height:
 147         raise ValueError("PNG image data is truncated")
 148     prev = bytearray(stride)
 149     colours = set()
 150     for y in range(height):
 151         start = y * (stride + 1)
 152         ftype = raw[start]
 153         cur = bytearray(raw[start + 1:start + 1 + stride])
 154         if ftype == 1:
 155             for i in range(bpp, stride):
 156                 cur[i] = (cur[i] + cur[i - bpp]) & 0xFF
 157         elif ftype == 2:
 158             for i in range(stride):
 159                 cur[i] = (cur[i] + prev[i]) & 0xFF
 160         elif ftype == 3:
 161             for i in range(stride):
 162                 cur[i] = (cur[i] + ((cur[i - bpp] if i >= bpp else 0) + prev[i]) // 2) & 0xFF
 163         elif ftype == 4:
 164             for i in range(stride):
 165                 a = cur[i - bpp] if i >= bpp else 0
 166                 b = prev[i]
 167                 c = prev[i - bpp] if i >= bpp else 0
 168                 pa, pb, pc = abs(b - c), abs(a - c), abs(a + b - 2 * c)
 169                 pred = a if pa <= pb and pa <= pc else (b if pb <= pc else c)
 170                 cur[i] = (cur[i] + pred) & 0xFF
 171         elif ftype != 0:
 172             raise ValueError(f"PNG row {y} has unknown filter type {ftype}")
 173         if len(colours) <= MIN_COLOURS:
 174             colours.update(bytes(cur[i:i + bpp]) for i in range(0, stride, bpp))
 175         prev = cur
 176     return width, height, len(colours)
 177 
 178 
 179 def png_write_solid(path, width, height, rgb):
 180     """Writes a single-colour 8-bit RGB PNG (used by the controls; replaces Pillow's Image.new)."""
 181     def chunk(kind, body):
 182         return struct.pack(">I", len(body)) + kind + body + struct.pack(">I", zlib.crc32(kind + body) & 0xFFFFFFFF)
 183     row = b"\x00" + bytes(rgb) * width
 184     png = PNG_SIG + chunk(b"IHDR", struct.pack(">IIBBBBB", width, height, 8, 2, 0, 0, 0))
 185     png += chunk(b"IDAT", zlib.compress(row * height)) + chunk(b"IEND", b"")
 186     with open(path, "wb") as f:
 187         f.write(png)
 188 
 189 
 190 def png_check(path):
 191     """None if the frame is a real rendered frame at the run resolution; otherwise the reason."""
 192     if not os.path.isfile(path):
 193         return f"frame missing: {os.path.basename(path)}"
 194     try:
 195         width, height, colours = png_read(path)
 196     except (OSError, ValueError, zlib.error, struct.error) as e:
 197         return f"frame unreadable: {os.path.basename(path)} ({e})"
 198     if (width, height) != (WIDTH, HEIGHT):
 199         return f"frame {os.path.basename(path)} is {width}x{height}, expected {WIDTH}x{HEIGHT}"
 200     if colours <= MIN_COLOURS:
 201         return f"frame {os.path.basename(path)} is blank: {colours} distinct colours, a rendered frame has more than {MIN_COLOURS}"
 202     return None
 203 
 204 
 205 def expected_display(state):
 206     """What the HUD and area labels must show for a service state: every value from the state, NONE where the state holds none."""
 207     business = state.get("business") if isinstance(state.get("business"), dict) else None
 208     stats = {label: (str(int(business["stats"][key])) if business and isinstance(business.get("stats"), dict) and key in business["stats"] else NONE)
 209              for key, label in STATS.items()}
 210     a = business.get("address") if business and isinstance(business.get("address"), dict) else None
 211     labels = {}
 212     areas = state.get("homeBase", {}).get("areas", []) if isinstance(state.get("homeBase"), dict) else []
 213     for area_id in AREAS:
 214         labels[area_id] = next((str(x.get("label", "")) for x in areas if isinstance(x, dict) and x.get("id") == area_id), "")
 215     return {
 216         "nav": NAV,
 217         "stats": stats,
 218         "business_name": str(business["name"]) if business else NONE,
 219         "address": f"{a['line1']}, {a['suburb']} {a['region']} {a['postcode']}, {a['country']}" if a else NONE,
 220         "currency": str(business["currency"]) if business else NONE,
 221         "time_zone": str(business["timeZone"]) if business else NONE,
 222         "stage": str(state.get("stage", NONE)),
 223         "revision": str(int(state["revision"])) if "revision" in state else NONE,
 224         "area_labels": labels,
 225     }
 226 
 227 
 228 def check_display(spec, rec):
 229     """RUL-1: at every checkpoint the display equals the service state after that checkpoint's action."""
 230     problems = []
 231     display = rec.get("display")
 232     if not isinstance(display, dict):
 233         return ["record has no display snapshots"]
 234     for cp in spec.get("checkpoints", []):
 235         name = str(cp.get("name", ""))
 236         after = int(cp.get("after_action", 0))
 237         if name not in display:
 238             problems.append(f"checkpoint {name}: no display snapshot")
 239             continue
 240         want = expected_display(rec["states"][after])
 241         got = display[name]
 242         for key in want:
 243             if check_completion._norm(got.get(key)) != check_completion._norm(want[key]):
 244                 problems.append(f"checkpoint {name}: display {key} = {json.dumps(got.get(key))}, service holds {json.dumps(want[key])}")
 245         for key in got:
 246             if key not in want:
 247                 problems.append(f"checkpoint {name}: display shows {key}, which the service does not hold")
 248     return problems
 249 
 250 
 251 def check_film(spec, avi, cp_dir):
 252     problems = []
 253     frames = avi_frames(avi) if os.path.isfile(avi) else None
 254     if frames is None:
 255         problems.append("run.avi missing or not an AVI with a main header")
 256     elif frames[0] < MIN_FRAMES:
 257         problems.append(f"run.avi declares {frames[0]} frames, fewer than {MIN_FRAMES}")
 258     elif frames[1] != frames[0]:
 259         problems.append(f"run.avi declares {frames[0]} frames but holds {frames[1]} frame chunks")
 260     else:
 261         decoded, bad = film_decode(avi)
 262         if decoded != frames[1]:
 263             problems.append(f"run.avi holds {frames[1]} frame chunks but only {decoded} decode as a {WIDTH}x{HEIGHT} JPEG picture"
 264                             f" ({bad})")
 265     for cp in spec.get("checkpoints", []):
 266         problem = png_check(os.path.join(cp_dir, f"{cp.get('name', '')}.png"))
 267         if problem:
 268             problems.append(problem)
 269     return problems
 270 
 271 
 272 def controls(spec, rec, avi, cp_dir, tmp):
 273     """Each control plants one defect and must be rejected for that reason. Returns [(label, behaved)]."""
 274     out = []
 275     forged = copy.deepcopy(rec)
 276     first = str(spec["checkpoints"][0]["name"])
 277     forged["display"][first]["business_name"] = "A Name The Service Never Held"
 278     out.append(("display shows a business name the service never held", any("business_name" in p for p in check_display(spec, forged))))
 279     forged = copy.deepcopy(rec)
 280     forged["display"][first]["stats"]["Reputation"] = "50"
 281     out.append(("display shows a stat value the service never held", any("stats" in p for p in check_display(spec, forged))))
 282     forged = copy.deepcopy(rec)
 283     forged["display"][first]["bonus"] = "99"
 284     out.append(("display shows a field the service does not hold", any("does not hold" in p for p in check_display(spec, forged))))
 285     forged = copy.deepcopy(rec)
 286     del forged["display"][first]
 287     out.append(("checkpoint without a display snapshot", any("no display snapshot" in p for p in check_display(spec, forged))))
 288 
 289     ctl = os.path.join(tmp, "checkpoints")
 290     shutil.copytree(cp_dir, ctl)
 291     os.remove(os.path.join(ctl, f"{first}.png"))
 292     out.append(("missing checkpoint frame", any("frame missing" in p for p in check_film(spec, avi, ctl))))
 293     png_write_solid(os.path.join(ctl, f"{first}.png"), WIDTH, HEIGHT, (40, 40, 40))
 294     out.append(("blank checkpoint frame", any("is blank" in p for p in check_film(spec, avi, ctl))))
 295     png_write_solid(os.path.join(ctl, f"{first}.png"), WIDTH // 2, HEIGHT // 2, (40, 40, 40))
 296     out.append(("checkpoint frame at the wrong resolution", any("expected 1920x1080" in p for p in check_film(spec, avi, ctl))))
 297     truncated = os.path.join(tmp, "run.avi")
 298     with open(avi, "rb") as src, open(truncated, "wb") as dst:
 299         dst.write(src.read(8192))
 300     out.append(("film truncated to its header", any("run.avi" in p for p in check_film(spec, truncated, cp_dir))))
 301     with open(truncated, "wb") as dst:
 302         dst.write(b"not a film")
 303     out.append(("film that is not an AVI", any("run.avi" in p for p in check_film(spec, truncated, cp_dir))))
 304     # Declared frames with empty payloads (review L1 round 1, note 11): a complete-looking AVI that holds no images.
 305     movi = b"".join(b"00dc" + struct.pack("<I", 0) for _ in range(MIN_FRAMES))
 306     hdrl = b"avih" + struct.pack("<I", 56) + struct.pack("<IIIIII", 33333, 0, 0, 0, MIN_FRAMES, 0) + bytes(32)
 307     body = b"AVI " + b"LIST" + struct.pack("<I", 4 + len(hdrl)) + b"hdrl" + hdrl + b"LIST" + struct.pack("<I", 4 + len(movi)) + b"movi" + movi
 308     with open(truncated, "wb") as dst:
 309         dst.write(b"RIFF" + struct.pack("<I", len(body)) + body)
 310     out.append(("film whose frame chunks hold no images", any("JPEG" in p for p in check_film(spec, truncated, cp_dir))))
 311     # Bare JPEG markers with nothing between them (review L1 round 2, note 9).
 312     bare = b"\xff\xd8\xff\xd9"
 313     movi = b"".join(b"00dc" + struct.pack("<I", len(bare)) + bare for _ in range(MIN_FRAMES))
 314     body = b"AVI " + b"LIST" + struct.pack("<I", 4 + len(hdrl)) + b"hdrl" + hdrl + b"LIST" + struct.pack("<I", 4 + len(movi)) + b"movi" + movi
 315     with open(truncated, "wb") as dst:
 316         dst.write(b"RIFF" + struct.pack("<I", len(body)) + body)
 317     out.append(("film whose frame chunks hold bare JPEG markers", any("JPEG" in p for p in check_film(spec, truncated, cp_dir))))
 318     # The markers the old check looked for, with padding between them and no segment structure (round 3, note 12).
 319     padded = b"\xff\xd8\xff\xc0" + bytes(600) + b"\xff\xda" + bytes(600) + b"\xff\xd9"
 320     movi = b"".join(b"00dc" + struct.pack("<I", len(padded)) + padded for _ in range(MIN_FRAMES))
 321     body = b"AVI " + b"LIST" + struct.pack("<I", 4 + len(hdrl)) + b"hdrl" + hdrl + b"LIST" + struct.pack("<I", 4 + len(movi)) + b"movi" + movi
 322     with open(truncated, "wb") as dst:
 323         dst.write(b"RIFF" + struct.pack("<I", len(body)) + body)
 324     out.append(("film whose frames hold JPEG markers around padding", any("JPEG" in p for p in check_film(spec, truncated, cp_dir))))
 325     # Segments that chain but hold nothing: empty tables, a size-only frame header, padding for a scan (round 4, finding 1).
 326     hollow = (b"\xff\xd8\xff\xdb\x00\x02\xff\xc4\x00\x02\xff\xc0\x00\x07\x08" + struct.pack(">HH", HEIGHT, WIDTH)
 327               + b"\xff\xda\x00\x02" + bytes([0x55] * 1100) + b"\xff\xd9")
 328     write_film(truncated, hdrl, hollow)
 329     out.append(("film whose frames are hollow JPEG segments", any("JPEG" in p for p in check_film(spec, truncated, cp_dir))))
 330     # A JPEG that decodes, at half the run resolution.
 331     write_film(truncated, hdrl, fake_jpeg(WIDTH // 2, HEIGHT // 2))
 332     out.append(("film whose frames are JPEGs at half the run resolution", any("JPEG" in p for p in check_film(spec, truncated, cp_dir))))
 333     # A JPEG that decodes at the run resolution but whose scan is padding: no picture.
 334     write_film(truncated, hdrl, fake_jpeg(WIDTH, HEIGHT))
 335     out.append(("film whose frames decode but show no picture", any("JPEG" in p for p in check_film(spec, truncated, cp_dir))))
 336     return out
 337 
 338 
 339 def write_film(path, hdrl, payload):
 340     """An AVI of MIN_FRAMES copies of one frame payload; odd chunks are padded (RIFF rule)."""
 341     movi = b"".join(b"00dc" + struct.pack("<I", len(payload)) + payload + bytes(len(payload) & 1) for _ in range(MIN_FRAMES))
 342     body = b"AVI " + b"LIST" + struct.pack("<I", 4 + len(hdrl)) + b"hdrl" + hdrl + b"LIST" + struct.pack("<I", 4 + len(movi)) + b"movi" + movi
 343     with open(path, "wb") as dst:
 344         dst.write(b"RIFF" + struct.pack("<I", len(body)) + body)
 345 
 346 
 347 def fake_jpeg(width, height):
 348     """A baseline JPEG (tables, frame header, one scan of 1,100 padding bytes) that Godot decodes to a near-flat image; it
 349     shows the decoder check fails on size, and on content when the size is right."""
 350     dqt = b"\xff\xdb" + struct.pack(">H", 67) + b"\x00" + bytes([16] * 64)
 351     dht = b"\xff\xc4" + struct.pack(">H", 19) + b"\x00" + bytes(16)
 352     sof = b"\xff\xc0" + struct.pack(">HBHHB", 11, 8, height, width, 1) + b"\x01\x11\x00"
 353     sos = b"\xff\xda" + struct.pack(">HB", 8, 1) + b"\x01\x00\x00\x3f\x00"
 354     return b"\xff\xd8" + dqt + dht + sof + sos + bytes([0x55] * 1100) + b"\xff\xd9"
 355 
 356 
 357 def main():
 358     ap = argparse.ArgumentParser()
 359     ap.add_argument("--service-dir", default=r"D:\ug-wt-rw-service")
 360     ap.add_argument("--out", default=os.path.join(ROOT, "receipts", "L1"))
 361     ap.add_argument("run")
 362     a = ap.parse_args()
 363     a.out = os.path.abspath(os.path.expandvars(a.out))
 364     os.makedirs(a.out, exist_ok=True)
 365     run_file = os.path.abspath(a.run)
 366     name = os.path.splitext(os.path.basename(run_file))[0]
 367     with open(run_file, encoding="utf-8") as f:
 368         spec = json.load(f)
 369     summary = {"client_commit": rh.git_head(ROOT), "client_tree_clean": rh.tree_clean(ROOT),
 370                "service_commit": rh.git_head(a.service_dir), "service_tree_clean": rh.tree_clean(a.service_dir), "run": name,
 371                "film": {"fps": FPS, "resolution": f"{WIDTH}x{HEIGHT}", "note": "Movie Maker recording; record-keeping only, never a performance measure"}}
 372 
 373     proc, url = rh.start_service(a.service_dir, "test", 8788)
 374     try:
 375         record = os.path.join(a.out, f"{name}.record.json")
 376         if os.path.exists(record):
 377             os.remove(record)
 378         attempts_before = len(json.loads(rh.fetch_evidence(url))["attempts"])
 379         r, avi, cp_dir = run_client_filmed(run_file, record, url, a.out)
 380         evidence = os.path.join(a.out, f"{name}.service-evidence.json")
 381         with open(evidence, "wb") as f:
 382             f.write(rh.fetch_evidence(url))
 383     finally:
 384         rh.stop(proc)
 385 
 386     problems = (check_completion.check(run_file, record, evidence, r.returncode, attempts_before=attempts_before)
 387                 if os.path.exists(record) else ["no record written"])
 388     rec = json.load(open(record, encoding="utf-8")) if os.path.exists(record) else {}
 389     if not problems:
 390         problems += check_display(spec, rec)
 391     problems += check_film(spec, avi, cp_dir)
 392     # The film is kept on disk beside this summary, not in git (tens of MB); its hash and size bind it to this run.
 393     summary.update({"client_exit": r.returncode, "attempts_before": attempts_before, "problems": problems,
 394                     "avi_frames": avi_frames(avi) if os.path.isfile(avi) else None,
 395                     "avi_sha256": hashlib.sha256(open(avi, "rb").read()).hexdigest() if os.path.isfile(avi) else None,
 396                     "avi_bytes": os.path.getsize(avi) if os.path.isfile(avi) else None,
 397                     "checkpoints": {str(c.get("name")): os.path.join("checkpoints", f"{c.get('name')}.png") for c in spec.get("checkpoints", [])}})
 398     accepted = not problems
 399     print(("ACCEPTED " if accepted else "REJECTED ") + name, problems or "")
 400     # The whole client output is kept beside the summary, so a stalled run's RUN STEP, RUN BEAT and RUN WINDOW lines survive.
 401     with open(os.path.join(a.out, "client-output.txt"), "w", encoding="utf-8") as f:
 402         f.write(r.stdout + r.stderr)
 403     if r.returncode != 0:
 404         print("client output (tail):", (r.stdout + r.stderr)[-1500:])
 405         print("full client output:", os.path.join(a.out, "client-output.txt"))
 406 
 407     ok_controls = True
 408     if accepted:
 409         tmp = os.path.join(a.out, "control")
 410         shutil.rmtree(tmp, ignore_errors=True)
 411         os.makedirs(tmp)
 412         results = controls(spec, rec, avi, cp_dir, tmp)
 413         summary["controls"] = {label: behaved for label, behaved in results}
 414         for label, behaved in results:
 415             print(("PASS control: " if behaved else "FAIL control: ") + label)
 416             ok_controls &= behaved
 417         shutil.rmtree(tmp, ignore_errors=True)
 418     summary["verdict"] = "PASS" if accepted and ok_controls else "FAIL"
 419     with open(os.path.join(a.out, "level-run.json"), "w", encoding="utf-8") as f:
 420         json.dump(summary, f, indent=2)
 421     print("LEVEL RUN:", summary["verdict"])
 422     return 0 if summary["verdict"] == "PASS" else 1
 423 
 424 
 425 if __name__ == "__main__":
 426     sys.exit(main())
.claude/done/work/w_30d324a55062/contract.json
   1 {
   2   "schema": "done/1",
   3   "work_id": "w_30d324a55062",
   4   "version": 9,
   5   "supersedes": "w_0aff42f806d3",
   6   "goal": "R4 photo mode on the L1 home base (docs/REALISM-GROWTH-PLAN.md, step R4): named camera views for review frames: the wide view, one view per area (office, dispatch, equipment bay, drying storage, vehicle area) and close-ups inside the equipment bay and drying storage at standing eye height; a separate photo run (client/harness/runs/l1-photo.json) creates the fictional business and saves one checkpoint frame per view, filmed and accepted with the display equal to the service state at every frame; the cleared L1 run, its checks and every other R1/R2 check pass unchanged; frames per view kept in receipts/R4. Camera poses only: no rule, service, HUD, mesh, material or lighting change. Local only, nothing pushed, no spend.",
   7   "created_at_utc": "2026-10-11T21:49:24Z",
   8   "identity_key": "main@C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.git",
   9   "baseline_observed": {
  10     "head": "dbe0f00e19d124d94b32d570d48a050963afa049",
  11     "branch": "main",
  12     "dirty_count": 0
  13   },
  14   "criteria": [
  15     {
  16       "id": "C1",
  17       "text": "Service worktree D:/ug-wt-rw-service: vitest for restoration-world passes (scenario incl. create-business accept/refuse with reason, service owner-role check and attempt-log reason, schema parity) and the strict type check passes",
  18       "recipe": "\"C:/Program Files/Python311/python.exe\" tools/service_check.py",
  19       "timeout": 600
  20     },
  21     {
  22       "id": "C2",
  23       "text": "client/core/rw_types.gd equals a fresh generation from world.schema.json byte for byte (business, homeBase, country, currency, area and address-reason enums included)",
  24       "recipe": "\"C:/Program Files/Python311/python.exe\" tools/check_types.py",
  25       "timeout": 300
  26     },
  27     {
  28       "id": "C3",
  29       "text": "Headless Godot 4.7.2 material audit: every material under res://assets/materials audited (textured kit materials bound to canonical textures, 1024 px, uv1_scale = 1 / physical size, normal_scale 1, tiling on; untextured equipment paint has empty slots); single-defect controls each raise their own finding",
  30       "recipe": "\"C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe\" --headless --path client --script res://harness/material_audit.gd -- --control",
  31       "timeout": 600
  32     },
  33     {
  34       "id": "C4",
  35       "text": "Headless Godot 4.7.2 scene audit of the home base: every MeshInstance3D comes from an audited kit or equipment .glb (no primitive placeholder meshes), every surface carries the audited material for its kind, kit and equipment surfaces carry metre UVs (every triangle edge as long in UV as in metres), on-screen triangle total under 150000, five area labels present; single-defect controls each raise their own finding",
  36       "recipe": "\"C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe\" --headless --path client --script res://harness/scene_audit.gd -- --control",
  37       "timeout": 600
  38     },
  39     {
  40       "id": "C5",
  41       "text": "Filmed L1 run against the isolated test service: run file l1-home-base.json with 4 actions and the ACC-1a..NEG-1 assertions is ACCEPTED by check_completion against the service attempt log; run.avi has frames; checkpoint PNGs wide, office, equipment-bay exist and are not blank; the HUD display snapshot equals the service state at every checkpoint; controls (altered display, missing PNG, blank PNG) are each rejected",
  42       "recipe": "\"C:/Program Files/Python311/python.exe\" tools/run_level.py client/harness/runs/l1-home-base.json --out %TEMP%\\rw-l1-verify",
  43       "timeout": 900
  44     },
  45     {
  46       "id": "C6",
  47       "text": "Headless Godot 4.7.2 look audit of the home base environment and sun (R1): sky background with a PhysicalSkyMaterial, ambient and reflected light from the sky, filmic tone map, SSAO, SDFGI, glow and fog on with fog density at most 0.01, sun shadows on with angular distance above 0 (soft shadows); one control per setting turns it off or changes it and each raises its own finding",
  48       "recipe": "\"C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe\" --headless --path client --script res://harness/look_audit.gd -- --control",
  49       "timeout": 600
  50     },
  51     {
  52       "id": "C7",
  53       "text": "Mesh inventory (R2): every kit and equipment .glb is in its manifest with matching sha256 and triangle count derived from the file; kit and equipment primitives carry UVs; each equipment piece's size, read from the GLB position bounds, is within 10 percent of its recorded real class dimensions on every axis; every closed part of every equipment piece has its faces pointing outward (positive signed volume); controls (unlisted file, wrong hash, wrong triangle count, missing UVs, equipment swap, piece at half scale, inside-out part, equipment without UVs) are each caught",
  54       "recipe": "\"C:/Program Files/Python311/python.exe\" tools/check_kit.py --control",
  55       "timeout": 300
  56     },
  57     {
  58       "id": "C8",
  59       "text": "Filmed R4 photo run against the isolated test service: run file l1-photo.json creates the fictional business and is ACCEPTED by check_completion against the service attempt log; one checkpoint frame per named view (wide, office, dispatch, equipment-bay, drying-storage, vehicle-area, equipment-close, storage-close) exists at 1920x1080 and is not blank; every film frame decodes; the display snapshot equals the service state at every checkpoint; the film controls are each rejected",
  60       "recipe": "\"C:/Program Files/Python311/python.exe\" tools/run_level.py client/harness/runs/l1-photo.json --out %TEMP%\rw-r4-verify",
  61       "timeout": 600
  62     }
  63   ]
  64 }

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command 'git diff dbe0f00 -- client tools .claude/done
$r4Line=0; Get-Content -LiteralPath '"'client/harness/runs/l1-photo.json' | ForEach-Object { "'$r4Line++; '"'{0,4} {1}' -f "'$r4Line, $_ }
$r4Line=0; Get-Content -LiteralPath '"'client/harness/runs/l1-home-base.json' | ForEach-Object { "'$r4Line++; '"'{0,4} {1}' -f "'$r4Line, $_ }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 389ms:
diff --git a/.claude/done/ACTIVE.json b/.claude/done/ACTIVE.json
index 3488e8f..a04ffce 100644
--- a/.claude/done/ACTIVE.json
+++ b/.claude/done/ACTIVE.json
@@ -1,7 +1,7 @@
 {
   "schema": "done/1",
   "by_identity": {
-    "main@C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.git": "w_0aff42f806d3"
+    "main@C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.git": "w_30d324a55062"
   },
   "created_at_utc": "2026-10-11T01:11:17Z"
 }
\ No newline at end of file
diff --git a/.claude/done/work/w_30d324a55062/contract.json b/.claude/done/work/w_30d324a55062/contract.json
new file mode 100644
index 0000000..7726f72
--- /dev/null
+++ b/.claude/done/work/w_30d324a55062/contract.json
@@ -0,0 +1,64 @@
+{
+  "schema": "done/1",
+  "work_id": "w_30d324a55062",
+  "version": 9,
+  "supersedes": "w_0aff42f806d3",
+  "goal": "R4 photo mode on the L1 home base (docs/REALISM-GROWTH-PLAN.md, step R4): named camera views for review frames: the wide view, one view per area (office, dispatch, equipment bay, drying storage, vehicle area) and close-ups inside the equipment bay and drying storage at standing eye height; a separate photo run (client/harness/runs/l1-photo.json) creates the fictional business and saves one checkpoint frame per view, filmed and accepted with the display equal to the service state at every frame; the cleared L1 run, its checks and every other R1/R2 check pass unchanged; frames per view kept in receipts/R4. Camera poses only: no rule, service, HUD, mesh, material or lighting change. Local only, nothing pushed, no spend.",
+  "created_at_utc": "2026-10-11T21:49:24Z",
+  "identity_key": "main@C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.git",
+  "baseline_observed": {
+    "head": "dbe0f00e19d124d94b32d570d48a050963afa049",
+    "branch": "main",
+    "dirty_count": 0
+  },
+  "criteria": [
+    {
+      "id": "C1",
+      "text": "Service worktree D:/ug-wt-rw-service: vitest for restoration-world passes (scenario incl. create-business accept/refuse with reason, service owner-role check and attempt-log reason, schema parity) and the strict type check passes",
+      "recipe": "\"C:/Program Files/Python311/python.exe\" tools/service_check.py",
+      "timeout": 600
+    },
+    {
+      "id": "C2",
+      "text": "client/core/rw_types.gd equals a fresh generation from world.schema.json byte for byte (business, homeBase, country, currency, area and address-reason enums included)",
+      "recipe": "\"C:/Program Files/Python311/python.exe\" tools/check_types.py",
+      "timeout": 300
+    },
+    {
+      "id": "C3",
+      "text": "Headless Godot 4.7.2 material audit: every material under res://assets/materials audited (textured kit materials bound to canonical textures, 1024 px, uv1_scale = 1 / physical size, normal_scale 1, tiling on; untextured equipment paint has empty slots); single-defect controls each raise their own finding",
+      "recipe": "\"C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe\" --headless --path client --script res://harness/material_audit.gd -- --control",
+      "timeout": 600
+    },
+    {
+      "id": "C4",
+      "text": "Headless Godot 4.7.2 scene audit of the home base: every MeshInstance3D comes from an audited kit or equipment .glb (no primitive placeholder meshes), every surface carries the audited material for its kind, kit and equipment surfaces carry metre UVs (every triangle edge as long in UV as in metres), on-screen triangle total under 150000, five area labels present; single-defect controls each raise their own finding",
+      "recipe": "\"C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe\" --headless --path client --script res://harness/scene_audit.gd -- --control",
+      "timeout": 600
+    },
+    {
+      "id": "C5",
+      "text": "Filmed L1 run against the isolated test service: run file l1-home-base.json with 4 actions and the ACC-1a..NEG-1 assertions is ACCEPTED by check_completion against the service attempt log; run.avi has frames; checkpoint PNGs wide, office, equipment-bay exist and are not blank; the HUD display snapshot equals the service state at every checkpoint; controls (altered display, missing PNG, blank PNG) are each rejected",
+      "recipe": "\"C:/Program Files/Python311/python.exe\" tools/run_level.py client/harness/runs/l1-home-base.json --out %TEMP%\\rw-l1-verify",
+      "timeout": 900
+    },
+    {
+      "id": "C6",
+      "text": "Headless Godot 4.7.2 look audit of the home base environment and sun (R1): sky background with a PhysicalSkyMaterial, ambient and reflected light from the sky, filmic tone map, SSAO, SDFGI, glow and fog on with fog density at most 0.01, sun shadows on with angular distance above 0 (soft shadows); one control per setting turns it off or changes it and each raises its own finding",
+      "recipe": "\"C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe\" --headless --path client --script res://harness/look_audit.gd -- --control",
+      "timeout": 600
+    },
+    {
+      "id": "C7",
+      "text": "Mesh inventory (R2): every kit and equipment .glb is in its manifest with matching sha256 and triangle count derived from the file; kit and equipment primitives carry UVs; each equipment piece's size, read from the GLB position bounds, is within 10 percent of its recorded real class dimensions on every axis; every closed part of every equipment piece has its faces pointing outward (positive signed volume); controls (unlisted file, wrong hash, wrong triangle count, missing UVs, equipment swap, piece at half scale, inside-out part, equipment without UVs) are each caught",
+      "recipe": "\"C:/Program Files/Python311/python.exe\" tools/check_kit.py --control",
+      "timeout": 300
+    },
+    {
+      "id": "C8",
+      "text": "Filmed R4 photo run against the isolated test service: run file l1-photo.json creates the fictional business and is ACCEPTED by check_completion against the service attempt log; one checkpoint frame per named view (wide, office, dispatch, equipment-bay, drying-storage, vehicle-area, equipment-close, storage-close) exists at 1920x1080 and is not blank; every film frame decodes; the display snapshot equals the service state at every checkpoint; the film controls are each rejected",
+      "recipe": "\"C:/Program Files/Python311/python.exe\" tools/run_level.py client/harness/runs/l1-photo.json --out %TEMP%\rw-r4-verify",
+      "timeout": 600
+    }
+  ]
+}
\ No newline at end of file
diff --git a/.claude/done/work/w_30d324a55062/lock.json b/.claude/done/work/w_30d324a55062/lock.json
new file mode 100644
index 0000000..15a2f3a
--- /dev/null
+++ b/.claude/done/work/w_30d324a55062/lock.json
@@ -0,0 +1,9 @@
+{
+  "schema": "done/1",
+  "work_id": "w_30d324a55062",
+  "contract_digest": "d230c7c93b580a8817faf2f7944f54c1b10e93536ceaeacc07927b4e91e2bebc",
+  "baseline_head": "dbe0f00e19d124d94b32d570d48a050963afa049",
+  "identity_key": "main@C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.git",
+  "locked_at_utc": "2026-10-11T21:49:32Z",
+  "criteria_count": 8
+}
\ No newline at end of file
diff --git a/client/debug/run_executor.gd b/client/debug/run_executor.gd
index 0076b2f..325703c 100644
--- a/client/debug/run_executor.gd
+++ b/client/debug/run_executor.gd
@@ -20,13 +20,62 @@ extends Node
 var _record := {}
 var _display := {}
 var _checkpoint_dir := ""
+var _beat: Thread
+var _beat_stop := false
 
 
 func run(run_file: String, record_path: String) -> void:
+	_to_background()
+	_beat = Thread.new()
+	_beat.start(_heartbeat)
 	var exit_code := await _run(run_file, record_path)
+	_beat_stop = true
+	_beat.wait_to_finish()
 	get_tree().quit(exit_code)
 
 
+## The film window must stay drawable without getting in the founder's way. During filmed runs it came to the front, was
+## minimised, and the engine stopped drawing (12 Oct: RUN WINDOW showed mode=1, can_draw=false), so a capture waited for
+## a frame that never came. In Movie Maker mode the window takes no focus (project.godot, no_focus.movie) and
+## _to_background() moves it past the right edge of every screen with its minimise button off. If it is still minimised,
+## it is restored on the next frame (off-screen) and the restore is printed.
+func _process(_delta: float) -> void:
+	if DisplayServer.get_name() != "headless" and DisplayServer.window_get_mode() == DisplayServer.WINDOW_MODE_MINIMIZED:
+		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
+		_step("film window was minimised; restored")
+
+
+func _to_background() -> void:
+	if DisplayServer.get_name() == "headless" or Engine.get_write_movie_path() == "":
+		return
+	var right := 0
+	for i in DisplayServer.get_screen_count():
+		right = maxi(right, DisplayServer.screen_get_position(i).x + DisplayServer.screen_get_size(i).x)
+	DisplayServer.window_set_flag(DisplayServer.WINDOW_FLAG_MINIMIZE_DISABLED, true)
+	DisplayServer.window_set_position(Vector2i(right + 200, 0))
+	_step("film window moved off-screen to x=%d" % (right + 200))
+
+
+## A second thread prints the engine's process and drawn frame counts every 5 s. If a filmed run stalls and the
+## counts stop moving, the main loop itself is stuck (inside drawing); if they keep moving, a wait missed its signal.
+func _heartbeat() -> void:
+	var last := Time.get_ticks_msec()
+	while not _beat_stop:
+		OS.delay_msec(100)
+		if Time.get_ticks_msec() - last >= 5000:
+			last = Time.get_ticks_msec()
+			print("RUN BEAT t=%d f=%d drawn=%d" % [last, Engine.get_process_frames(), Engine.get_frames_drawn()])
+			_window_beat.call_deferred()
+
+
+## Main-thread half of the heartbeat: the window state that decides whether the engine draws a frame.
+func _window_beat() -> void:
+	print("RUN WINDOW mode=%d can_draw=%s focused=%s render_loop=%s low_cpu=%s pos=%s no_focus=%s" % [
+		DisplayServer.window_get_mode(), DisplayServer.window_can_draw(), DisplayServer.window_is_focused(),
+		RenderingServer.render_loop_enabled, OS.low_processor_usage_mode, DisplayServer.window_get_position(),
+		DisplayServer.window_get_flag(DisplayServer.WINDOW_FLAG_NO_FOCUS)])
+
+
 func _run(run_file: String, record_path: String) -> int:
 	var text := FileAccess.get_file_as_string(run_file)
 	var spec: Variant = JSON.parse_string(text)
diff --git a/client/harness/runs/l1-photo.json b/client/harness/runs/l1-photo.json
new file mode 100644
index 0000000..419f2be
--- /dev/null
+++ b/client/harness/runs/l1-photo.json
@@ -0,0 +1,29 @@
+{
+  "run_id": "l1-photo",
+  "purpose": "R4 photo mode (docs/REALISM-GROWTH-PLAN.md): the owner creates the fictional business, then the camera visits every named view of the home base and one frame is saved per view for review. The L1 checks stay in l1-home-base.json; this run only re-asserts what the frames depend on.",
+  "setup": {"goto": "briefing"},
+  "actions": [
+    {"raw": {"id": "photo-create", "expectedRevision": 0, "type": "create-business", "name": "Fictional Restorers Pty Ltd",
+             "address": {"line1": "12 Fictional Road", "suburb": "Fortitude Valley", "region": "QLD", "postcode": "4006", "country": "AU"}}}
+  ],
+  "assertions": [
+    {"after_action": 0, "path": "business", "equals": null},
+    {"after_action": 1, "response": "status", "equals": 200},
+    {"after_action": 1, "path": "business.name", "equals": "Fictional Restorers Pty Ltd"},
+    {"after_action": 1, "path": "homeBase.areas", "equals": [
+      {"id": "office", "label": "Office"}, {"id": "dispatch", "label": "Dispatch"}, {"id": "equipment-bay", "label": "Equipment bay"},
+      {"id": "vehicle-area", "label": "Vehicle area"}, {"id": "drying-storage", "label": "Drying storage"}]},
+    {"after_action": 1, "path": "revision", "equals": 1},
+    {"after_action": 1, "path": "source", "equals": "simulation"}
+  ],
+  "checkpoints": [
+    {"name": "wide", "after_action": 1, "camera": "wide"},
+    {"name": "office", "after_action": 1, "camera": "office"},
+    {"name": "dispatch", "after_action": 1, "camera": "dispatch"},
+    {"name": "equipment-bay", "after_action": 1, "camera": "equipment-bay"},
+    {"name": "drying-storage", "after_action": 1, "camera": "drying-storage"},
+    {"name": "vehicle-area", "after_action": 1, "camera": "vehicle-area"},
+    {"name": "equipment-close", "after_action": 1, "camera": "equipment-close"},
+    {"name": "storage-close", "after_action": 1, "camera": "storage-close"}
+  ]
+}
diff --git a/client/levels/l1_home_base/home_base.gd b/client/levels/l1_home_base/home_base.gd
index 6ecf55a..870321f 100644
--- a/client/levels/l1_home_base/home_base.gd
+++ b/client/levels/l1_home_base/home_base.gd
@@ -47,6 +47,12 @@ const VIEWS := {
 	"wide": [Vector3(7.0, 9.0, 14.0), Vector3(7.0, 0.5, 3.0), 45.0],
 	"office": [Vector3(2.0, 9.0, 6.5), Vector3(2.0, 0.0, 2.0), 50.0],
 	"equipment-bay": [Vector3(6.0, 8.0, 6.5), Vector3(6.0, 0.0, 2.0), 50.0],
+	## R4 photo mode: one view per remaining area, and close-ups from standing eye height inside two rooms (walls are 3 m).
+	"dispatch": [Vector3(2.0, 8.0, 9.5), Vector3(2.0, 0.0, 5.0), 50.0],
+	"drying-storage": [Vector3(6.0, 8.0, 9.5), Vector3(6.0, 0.0, 5.0), 50.0],
+	"vehicle-area": [Vector3(11.0, 9.0, 8.5), Vector3(11.0, 0.0, 2.0), 50.0],
+	"equipment-close": [Vector3(6.0, 1.9, 3.75), Vector3(6.0, 0.0, 1.7), 60.0],
+	"storage-close": [Vector3(5.1, 1.6, 7.2), Vector3(5.1, 0.6, 5.2), 60.0],
 }
 const ENVIRONMENT := "res://assets/environment/training_room_env.tres"
 const TILT_ZOOM_S := 3.0
diff --git a/client/project.godot b/client/project.godot
index cb8d1a9..ef3b30d 100644
--- a/client/project.godot
+++ b/client/project.godot
@@ -17,6 +17,7 @@ Boot="*res://core/boot.gd"
 
 window/size/viewport_width=1920
 window/size/viewport_height=1080
+window/size/no_focus.movie=true
 
 [rendering]
 
diff --git a/tools/run_level.py b/tools/run_level.py
index 386aeca..8134900 100644
--- a/tools/run_level.py
+++ b/tools/run_level.py
@@ -397,8 +397,12 @@ def main():
                     "checkpoints": {str(c.get("name")): os.path.join("checkpoints", f"{c.get('name')}.png") for c in spec.get("checkpoints", [])}})
     accepted = not problems
     print(("ACCEPTED " if accepted else "REJECTED ") + name, problems or "")
+    # The whole client output is kept beside the summary, so a stalled run's RUN STEP, RUN BEAT and RUN WINDOW lines survive.
+    with open(os.path.join(a.out, "client-output.txt"), "w", encoding="utf-8") as f:
+        f.write(r.stdout + r.stderr)
     if r.returncode != 0:
         print("client output (tail):", (r.stdout + r.stderr)[-1500:])
+        print("full client output:", os.path.join(a.out, "client-output.txt"))
 
     ok_controls = True
     if accepted:
   1 {
   2   "run_id": "l1-photo",
   3   "purpose": "R4 photo mode (docs/REALISM-GROWTH-PLAN.md): the owner creates the fictional business, then the camera visits every named view of the home base and one frame is saved per view for review. The L1 checks stay in l1-home-base.json; this run only re-asserts what the frames depend on.",
   4   "setup": {"goto": "briefing"},
   5   "actions": [
   6     {"raw": {"id": "photo-create", "expectedRevision": 0, "type": "create-business", "name": "Fictional Restorers Pty Ltd",
   7              "address": {"line1": "12 Fictional Road", "suburb": "Fortitude Valley", "region": "QLD", "postcode": "4006", "country": "AU"}}}
   8   ],
   9   "assertions": [
  10     {"after_action": 0, "path": "business", "equals": null},
  11     {"after_action": 1, "response": "status", "equals": 200},
  12     {"after_action": 1, "path": "business.name", "equals": "Fictional Restorers Pty Ltd"},
  13     {"after_action": 1, "path": "homeBase.areas", "equals": [
  14       {"id": "office", "label": "Office"}, {"id": "dispatch", "label": "Dispatch"}, {"id": "equipment-bay", "label": "Equipment bay"},
  15       {"id": "vehicle-area", "label": "Vehicle area"}, {"id": "drying-storage", "label": "Drying storage"}]},
  16     {"after_action": 1, "path": "revision", "equals": 1},
  17     {"after_action": 1, "path": "source", "equals": "simulation"}
  18   ],
  19   "checkpoints": [
  20     {"name": "wide", "after_action": 1, "camera": "wide"},
  21     {"name": "office", "after_action": 1, "camera": "office"},
  22     {"name": "dispatch", "after_action": 1, "camera": "dispatch"},
  23     {"name": "equipment-bay", "after_action": 1, "camera": "equipment-bay"},
  24     {"name": "drying-storage", "after_action": 1, "camera": "drying-storage"},
  25     {"name": "vehicle-area", "after_action": 1, "camera": "vehicle-area"},
  26     {"name": "equipment-close", "after_action": 1, "camera": "equipment-close"},
  27     {"name": "storage-close", "after_action": 1, "camera": "storage-close"}
  28   ]
  29 }
   1 {
   2   "run_id": "l1-home-base",
   3   "purpose": "L1 (UNI-2953): the owner creates a fictional business profile. The service owns the address rule (Australia or New Zealand only), the currency, the time zone, the four separate stats and the five home-base areas; the client displays them. Checks ACC-1a, ACC-1b, NEG-1 and RUL-1 of docs/checks/L1-exact-checks.md; ACC-1c and ACC-1d are read from the film and the display snapshots.",
   4   "setup": {"goto": "briefing"},
   5   "actions": [
   6     {"raw": {"id": "l1-create", "expectedRevision": 0, "type": "create-business", "name": "Fictional Restorers Pty Ltd",
   7              "address": {"line1": "12 Fictional Road", "suburb": "Fortitude Valley", "region": "QLD", "postcode": "4006", "country": "AU"}}},
   8     {"raw": {"id": "l1-abroad", "expectedRevision": 1, "type": "create-business", "name": "Offshore Restorers",
   9              "address": {"line1": "1 Example Street", "suburb": "Springfield", "region": "OR", "postcode": "97477", "country": "US"}}},
  10     {"raw": {"id": "l1-missing", "expectedRevision": 1, "type": "create-business", "name": "Incomplete Restorers",
  11              "address": {"line1": "3 Fictional Lane", "suburb": "Newmarket", "region": "QLD", "country": "AU"}}},
  12     {"raw": {"id": "l1-second", "expectedRevision": 1, "type": "create-business", "name": "Second Restorers",
  13              "address": {"line1": "9 Fictional Street", "suburb": "Ponsonby", "region": "Auckland", "postcode": "1011", "country": "NZ"}}}
  14   ],
  15   "assertions": [
  16     {"after_action": 0, "path": "business", "equals": null},
  17     {"after_action": 0, "path": "homeBase", "equals": null},
  18     {"after_action": 1, "response": "status", "equals": 200},
  19     {"after_action": 1, "path": "business.name", "equals": "Fictional Restorers Pty Ltd"},
  20     {"after_action": 1, "path": "business.address.country", "equals": "AU"},
  21     {"after_action": 1, "path": "business.address.region", "equals": "QLD"},
  22     {"after_action": 1, "path": "business.address.postcode", "equals": "4006"},
  23     {"after_action": 1, "path": "business.currency", "equals": "AUD"},
  24     {"after_action": 1, "path": "business.timeZone", "equals": "Australia/Brisbane"},
  25     {"after_action": 1, "path": "business.stats.reputation", "equals": 0},
  26     {"after_action": 1, "path": "business.stats.businessCredits", "equals": 0},
  27     {"after_action": 1, "path": "business.stats.capability", "equals": 0},
  28     {"after_action": 1, "path": "business.stats.industryContribution", "equals": 0},
  29     {"after_action": 1, "path": "homeBase.areas", "equals": [
  30       {"id": "office", "label": "Office"}, {"id": "dispatch", "label": "Dispatch"}, {"id": "equipment-bay", "label": "Equipment bay"},
  31       {"id": "vehicle-area", "label": "Vehicle area"}, {"id": "drying-storage", "label": "Drying storage"}]},
  32     {"after_action": 1, "path": "revision", "equals": 1},
  33     {"after_action": 1, "path": "stage", "equals": "briefing"},
  34     {"after_action": 2, "response": "status", "equals": 400},
  35     {"after_action": 2, "response": "code", "equals": "invalid-address"},
  36     {"after_action": 2, "response": "reason", "equals": "country-outside-au-nz"},
  37     {"after_action": 2, "path": "revision", "equals": 1},
  38     {"after_action": 2, "path": "business.name", "equals": "Fictional Restorers Pty Ltd"},
  39     {"after_action": 3, "response": "status", "equals": 400},
  40     {"after_action": 3, "response": "code", "equals": "invalid-command"},
  41     {"after_action": 3, "path": "revision", "equals": 1},
  42     {"after_action": 4, "response": "status", "equals": 409},
  43     {"after_action": 4, "response": "code", "equals": "invalid-stage"},
  44     {"after_action": 4, "path": "revision", "equals": 1},
  45     {"after_action": 4, "path": "business.address.country", "equals": "AU"},
  46     {"after_action": 4, "path": "source", "equals": "simulation"},
  47     {"after_action": 4, "path": "professionalEvidence", "equals": "not-assessed"}
  48   ],
  49   "checkpoints": [
  50     {"name": "wide", "after_action": 1, "camera": "wide"},
  51     {"name": "office", "after_action": 3, "camera": "office"},
  52     {"name": "equipment-bay", "after_action": 4, "camera": "equipment-bay"}
  53   ]
  54 }

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$r4Line=0; Get-Content -LiteralPath '"'client/levels/l1_home_base/home_base.gd' | ForEach-Object { "'$r4Line++; '"'{0,4} {1}' -f "'$r4Line, $_ }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 259ms:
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
  14 ## The material every mesh file takes. The scene audit refuses a mesh whose file is not listed here.
  15 const KIND := {
  16 	"floor_2x2.glb": "floor", "ceiling_2x2.glb": "floor", "wall_2.glb": "wall", "wall_door_2.glb": "wall", "corner_post.glb": "wall",
  17 	"air_mover.glb": "equipment", "dehumidifier.glb": "equipment", "moisture_meter.glb": "equipment",
  18 }
  19 ## Metres on the kit's 2 m grid, y up, z toward the camera. Area ids are the service's (RWTypes.AREAID_*).
  20 ## Building: office and equipment bay at the back (z 0..4), dispatch and drying storage at the front (z 4..6),
  21 ## vehicle area an open slab east of the bay (x 8..14).
  22 const AREAS := {
  23 	"office": {"floors": [[1, 1], [3, 1], [1, 3], [3, 3]], "anchor": [2, 2]},
  24 	"dispatch": {"floors": [[1, 5], [3, 5]], "anchor": [2, 5]},
  25 	"equipment-bay": {"floors": [[5, 1], [7, 1], [5, 3], [7, 3]], "anchor": [6, 2]},
  26 	"drying-storage": {"floors": [[5, 5], [7, 5]], "anchor": [6, 5]},
  27 	"vehicle-area": {"floors": [[9, 1], [11, 1], [13, 1], [9, 3], [11, 3], [13, 3]], "anchor": [11, 2]},
  28 }
  29 ## [file, x, z, rotation about y in degrees]. Walls along x have rotation 0; walls along z have 90.
  30 const WALLS := [
  31 	["wall_2.glb", 1, 0, 0], ["wall_2.glb", 3, 0, 0], ["wall_2.glb", 5, 0, 0], ["wall_2.glb", 7, 0, 0],
  32 	["wall_door_2.glb", 1, 6, 0], ["wall_2.glb", 3, 6, 0], ["wall_door_2.glb", 5, 6, 0], ["wall_2.glb", 7, 6, 0],
  33 	["wall_door_2.glb", 1, 4, 0], ["wall_2.glb", 3, 4, 0], ["wall_2.glb", 5, 4, 0], ["wall_door_2.glb", 7, 4, 0],
  34 	["wall_2.glb", 0, 1, 90], ["wall_2.glb", 0, 3, 90], ["wall_2.glb", 0, 5, 90],
  35 	["wall_door_2.glb", 8, 1, 90], ["wall_2.glb", 8, 3, 90], ["wall_2.glb", 8, 5, 90],
  36 	["wall_door_2.glb", 4, 1, 90], ["wall_2.glb", 4, 3, 90], ["wall_2.glb", 4, 5, 90],
  37 ]
  38 const POSTS := [[0, 0], [4, 0], [8, 0], [0, 4], [4, 4], [8, 4], [0, 6], [4, 6], [8, 6]]
  39 ## [file, x, z, rotation]. Equipment bay holds the working set; drying storage holds the spares.
  40 const EQUIPMENT_PLACES := [
  41 	["air_mover.glb", 4.7, 0.8, 0], ["air_mover.glb", 5.5, 0.8, 30], ["dehumidifier.glb", 7.3, 1.0, 0], ["moisture_meter.glb", 6.0, 2.6, 0],
  42 	["dehumidifier.glb", 4.75, 5.2, 0], ["dehumidifier.glb", 5.45, 5.2, 0], ["air_mover.glb", 7.2, 5.0, 90],
  43 ]
  44 ## Camera poses: [position, look-at target, fov]. The owner camera opens on wide-start and tilts and zooms to wide.
  45 const VIEWS := {
  46 	"wide-start": [Vector3(7.0, 18.0, 28.0), Vector3(7.0, 0.0, 3.0), 70.0],
  47 	"wide": [Vector3(7.0, 9.0, 14.0), Vector3(7.0, 0.5, 3.0), 45.0],
  48 	"office": [Vector3(2.0, 9.0, 6.5), Vector3(2.0, 0.0, 2.0), 50.0],
  49 	"equipment-bay": [Vector3(6.0, 8.0, 6.5), Vector3(6.0, 0.0, 2.0), 50.0],
  50 	## R4 photo mode: one view per remaining area, and close-ups from standing eye height inside two rooms (walls are 3 m).
  51 	"dispatch": [Vector3(2.0, 8.0, 9.5), Vector3(2.0, 0.0, 5.0), 50.0],
  52 	"drying-storage": [Vector3(6.0, 8.0, 9.5), Vector3(6.0, 0.0, 5.0), 50.0],
  53 	"vehicle-area": [Vector3(11.0, 9.0, 8.5), Vector3(11.0, 0.0, 2.0), 50.0],
  54 	"equipment-close": [Vector3(6.0, 1.9, 3.75), Vector3(6.0, 0.0, 1.7), 60.0],
  55 	"storage-close": [Vector3(5.1, 1.6, 7.2), Vector3(5.1, 0.6, 5.2), 60.0],
  56 }
  57 const ENVIRONMENT := "res://assets/environment/training_room_env.tres"
  58 const TILT_ZOOM_S := 3.0
  59 const VIEW_MOVE_S := 1.0
  60 const REFRESH_S := 1.0
  61 
  62 signal camera_arrived
  63 
  64 var _client: RWServiceClient
  65 var _hud: RWHud
  66 var _cam: Camera3D
  67 var _labels := {}
  68 var _from: Array = []
  69 var _to: Array = []
  70 var _t := 0.0
  71 var _dur := 0.0
  72 var _moving := false
  73 
  74 
  75 func _ready() -> void:
  76 	add_child(build_world())
  77 	add_child(build_environment())
  78 	add_child(build_sun())
  79 	_cam = Camera3D.new()
  80 	add_child(_cam)
  81 	_cam.make_current()
  82 	_set_pose(VIEWS["wide-start"])
  83 	_hud = RWHud.new()
  84 	add_child(_hud)
  85 	var url: String = load("res://core/boot.gd").user_arg("--rw-service=")
  86 	_client = RWServiceClient.new(url)
  87 	add_child(_client)
  88 	_client.state_changed.connect(_show)
  89 	var timer := Timer.new()
  90 	timer.wait_time = REFRESH_S
  91 	timer.autostart = true
  92 	timer.timeout.connect(func() -> void: _client.refresh())
  93 	add_child(timer)
  94 	await refresh()
  95 	await show_view("wide", TILT_ZOOM_S)
  96 
  97 
  98 ## The sky, ambient light, tone map and post effects (R1 lighting pass). The look audit (harness/look_audit.gd) checks it.
  99 static func build_environment() -> WorldEnvironment:
 100 	var env := WorldEnvironment.new()
 101 	env.name = "Environment"
 102 	env.environment = load(ENVIRONMENT)
 103 	return env
 104 
 105 
 106 ## Late-morning Queensland sun: warm, soft-edged shadows (angular distance), shadows out to the vehicle area.
 107 ## The physical sky takes its sun position and colour from this light.
 108 static func build_sun() -> DirectionalLight3D:
 109 	var sun := DirectionalLight3D.new()
 110 	sun.name = "Sun"
 111 	sun.rotation_degrees = Vector3(-55, 35, 0)
 112 	sun.light_color = Color(1.0, 0.96, 0.9)
 113 	sun.light_energy = 1.3
 114 	sun.light_angular_distance = 0.5
 115 	sun.shadow_enabled = true
 116 	sun.directional_shadow_max_distance = 60.0
 117 	return sun
 118 
 119 
 120 ## Builds the geometry and the five area anchors with their labels. Deterministic; needs no scene tree or service.
 121 func build_world() -> Node3D:
 122 	var world := Node3D.new()
 123 	world.name = "World"
 124 	for id in AREAS:
 125 		var area := Node3D.new()
 126 		area.name = "area_" + id  # ":" is not allowed in a node name
 127 		var anchor: Array = AREAS[id]["anchor"]
 128 		area.position = Vector3(anchor[0], 0, anchor[1])
 129 		world.add_child(area)
 130 		for cell in AREAS[id]["floors"]:
 131 			world.add_child(_place("floor_2x2.glb", cell[0], cell[1], 0))
 132 		var label := Label3D.new()
 133 		label.name = "label_" + id
 134 		label.text = ""
 135 		label.font_size = 64
 136 		label.pixel_size = 0.005
 137 		label.outline_size = 12
 138 		label.billboard = BaseMaterial3D.BILLBOARD_ENABLED
 139 		label.position = Vector3(anchor[0], 1.5 if id == "vehicle-area" else 3.4, anchor[1])
 140 		world.add_child(label)
 141 	for w in WALLS:
 142 		world.add_child(_place(w[0], w[1], w[2], w[3]))
 143 	for p in POSTS:
 144 		world.add_child(_place("corner_post.glb", p[0], p[1], 0))
 145 	for e in EQUIPMENT_PLACES:
 146 		world.add_child(_place(e[0], e[1], e[2], e[3]))
 147 	return world
 148 
 149 
 150 ## One kit or equipment piece at (x, z) on the floor, with the audited material for its kind on every surface.
 151 func _place(file: String, x: float, z: float, rot_deg: float) -> Node3D:
 152 	var dir := EQUIPMENT if KIND[file] == "equipment" else KIT
 153 	var piece: Node3D = (load(dir + file) as PackedScene).instantiate()
 154 	piece.position = Vector3(x, 0, z)
 155 	piece.rotation_degrees = Vector3(0, rot_deg, 0)
 156 	var mat: Material = load(MATERIALS[KIND[file]])
 157 	for mi in _meshes(piece, []):
 158 		for i in mi.mesh.get_surface_count():
 159 			mi.set_surface_override_material(i, mat)
 160 	return piece
 161 
 162 
 163 static func _meshes(node: Node, out: Array) -> Array:
 164 	if node is MeshInstance3D:
 165 		out.append(node)
 166 	for child in node.get_children():
 167 		_meshes(child, out)
 168 	return out
 169 
 170 
 171 ## Reads the service and renders what it returned.
 172 func refresh() -> Dictionary:
 173 	return await _client.refresh()
 174 
 175 
 176 func _show(state: Dictionary) -> void:
 177 	_hud.show_state(state)
 178 	var areas: Array = []
 179 	if typeof(state.get("homeBase")) == TYPE_DICTIONARY:
 180 		areas = state.homeBase.get("areas", [])
 181 	for id in AREAS:
 182 		var text := ""
 183 		for a in areas:
 184 			if typeof(a) == TYPE_DICTIONARY and a.get("id") == id:
 185 				text = String(a.get("label", ""))
 186 		var label: Label3D = get_node_or_null("World/label_" + id)
 187 		if label != null:
 188 			label.text = text
 189 
 190 
 191 ## Exactly what is on screen: HUD values plus the five area labels. A checker compares this with the service state.
 192 func displayed_state() -> Dictionary:
 193 	var shown := _hud.displayed()
 194 	var labels := {}
 195 	for id in AREAS:
 196 		var label: Label3D = get_node_or_null("World/label_" + id)
 197 		labels[id] = label.text if label != null else ""
 198 	shown["area_labels"] = labels
 199 	return shown
 200 
 201 
 202 ## Moves the owner camera to a named view over `seconds`, then returns.
 203 func show_view(view: String, seconds: float = VIEW_MOVE_S) -> void:
 204 	if not VIEWS.has(view):
 205 		push_error("unknown camera view: " + view)
 206 		return
 207 	_from = [_cam.position, _target(), _cam.fov]
 208 	_to = VIEWS[view]
 209 	_t = 0.0
 210 	_dur = maxf(seconds, 0.001)
 211 	_moving = true
 212 	await camera_arrived
 213 
 214 
 215 ## Returns once the opening tilt-and-zoom (or any camera move) has finished.
 216 func camera_ready() -> void:
 217 	if _moving:
 218 		await camera_arrived
 219 
 220 
 221 func _process(delta: float) -> void:
 222 	if not _moving:
 223 		return
 224 	_t = minf(_t + delta, _dur)
 225 	var k := smoothstep(0.0, 1.0, _t / _dur)
 226 	_set_pose([_from[0].lerp(_to[0], k), _from[1].lerp(_to[1], k), lerpf(_from[2], _to[2], k)])
 227 	if _t >= _dur:
 228 		_moving = false
 229 		camera_arrived.emit()
 230 
 231 
 232 func _set_pose(pose: Array) -> void:
 233 	_cam.position = pose[0]
 234 	_cam.look_at(pose[1])
 235 	_cam.fov = pose[2]
 236 	set_meta("look_target", pose[1])
 237 
 238 
 239 func _target() -> Vector3:
 240 	return get_meta("look_target", Vector3.ZERO)

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-ChildItem -LiteralPath 'docs/research' -File | Select-Object Name,Length
"'$r4Line=0; Get-Content -LiteralPath '"'docs/research/IICRC-S500-facts.md' -Encoding UTF8 | ForEach-Object { "'$r4Line++; '"'{0,4} {1}' -f "'$r4Line, $_ }
$r4Line=0; Get-Content -LiteralPath '"'docs/research/IICRC-school-media.md' -Encoding UTF8 | ForEach-Object { "'$r4Line++; '"'{0,4} {1}' -f "'$r4Line, $_ }
$r4Line=0; Get-Content -LiteralPath '"'docs/research/competitor-scan.md' -Encoding UTF8 | ForEach-Object { "'$r4Line++; '"'{0,4} {1}' -f "'$r4Line, $_ }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 350ms:

Name                  Length
----                  ------
competitor-scan.md     16897
IICRC-S500-facts.md    16846
IICRC-school-media.md   4778
   1 # IICRC S500 (2021): facts for the game
   2 
   3 Source: ANSI/IICRC S500:2021, split PDFs in the founder's Google Drive (folder id 1-AmfB2cGkIYsQ8CP5nLjtei0qBmUhRBW).
   4 Read 12 Oct 2026: 006 Definitions, 007 Principles, 011 Psychrometry, 012 Equipment, 014 Safety, 016 Inspections (section 10), 018 Structural Restoration (section 12), 027 Appendix B.
   5 
   6 The standard is copyrighted. This file states facts in our own words, with section references.
   7 Do not paste standard text into the game, the service or the docs. Point players at the standard itself.
   8 
   9 ## 1. The five principles (S500 section 1.2)
  10 
  11 A job follows five principles. Fast response is needed for all of them.
  12 
  13 1. Keep workers and occupants safe (1.2.1). Workers use PPE (personal protective equipment). Occupants are told about hazards.
  14 2. Inspect and document (1.2.2). Find the water Category, the Class, the wet materials and the damage. Record all of it.
  15    - First visit (1.2.2.1): measure the air inside and outside, and moisture in wet and dry areas. Record the source, the time of loss, pre-existing damage and visible mould. Set drying goals early and get them agreed if possible.
  16    - Every day after (1.2.2.2): take readings, ideally at the same time each day, until the goals are met. If progress stalls, find the cause and change the setup.
  17    - Finish (1.2.2.3): equipment stays until readings prove the goals are met.
  18 3. Stop further damage (1.2.3). Contain contamination near its source. If contaminants are present, clean first, then dry. Fixing the water source is the owner's job unless agreed otherwise.
  19 4. Clean and dry (1.2.4). Drying means: remove bulk water, increase evaporation, dehumidify or ventilate, and manage temperature.
  20 5. Finish restoration and repairs (1.2.5). Check the scope again. Licensed trades do the repairs.
  21 
  22 Game use: the five principles map to a job's phases. A level can score each one.
  23 
  24 ## 2. Category of water: how dirty (S500 definitions)
  25 
  26 | Category | Meaning | Example sources S500 names |
  27 |---|---|---|
  28 | 1 | From a clean source; no real risk from touch, swallowing or breathing | burst supply line, clean sink or bath overflow, appliance supply line, rain, melted snow, clean toilet tank |
  29 | 2 | Significant contamination; can make people sick | dishwasher or washing machine discharge, toilet overflow with urine but no faeces, hydrostatic seepage, aquarium, waterbed |
  30 | 3 | Grossly contaminated; can carry pathogens or toxins | sewage, backflow from beyond a trap, sea water, rising river or stream water, storm-driven rain |
  31 
  32 Rules a game can enforce:
  33 - Category can get worse with time and warmth. Category 1 can become 2 or 3; Category 2 can become 3.
  34 - Clean water that enters a contaminated building can change category at once.
  35 - An odour can show that Category 1 water has gone bad.
  36 - Regulated materials (asbestos, lead, PCBs, fuels and others) and mould do not change the Category by themselves. They need qualified people. Mould work follows the S520 standard.
  37 
  38 ## 3. Class of water intrusion: how much evaporation (S500 definitions)
  39 
  40 Class estimates the evaporation load when drying starts. It uses the share of wet porous surface (floor plus walls plus ceiling) in the space.
  41 
  42 | Class | Wet porous surface | Notes |
  43 |---|---|---|
  44 | 1 | under about 5% | least load |
  45 | 2 | about 5% to 40% | significant load |
  46 | 3 | over about 40% | greatest load |
  47 | 4 | any | water deep in low-evaporation materials or assemblies (plaster, timber, concrete, masonry, multilayer floors and walls); needs special methods and more time |
  48 
  49 Classes 1 to 3 assume the low-evaporation materials took up little water.
  50 One project can have several drying chambers. Each chamber can have its own Category and Class.
  51 
  52 ## 4. Terms worth teaching (S500 definitions)
  53 
  54 - Drying goal: the target moisture reading for a material at the end. Dry standard: a reasonable estimate of the material before the loss, often taken from an unaffected area.
  55 - Moisture content vs moisture level: say "content" only with a meter calibrated for that material. Otherwise say "level" (a relative reading).
  56 - Moisture map: a record of the wet areas and the dry areas next to them.
  57 - Moisture sensor: shows wet or not, with no number. Moisture meter: gives a number.
  58 - Thermo-hygrometer: measures at least air temperature and relative humidity (RH).
  59 - Humidity ratio (HR): grams of water vapour per kilogram of dry air (gpk), or grains per pound (gpp).
  60 - Dew point: the temperature at which air reaches 100% RH and water condenses.
  61 - EMC (equilibrium moisture content): the moisture a material settles at for a given air temperature and RH.
  62 - Free water must all be removed. Some bound water is normal and stays. Timber and paper fibres saturate at about 25-30% moisture content.
  63 - Water activity: a surface RH of 80% equals a water activity of 0.8.
  64 - Containment: usually 6-mil polyethylene sheet, often with an air pressure difference.
  65 - AFD (air filtration device): fan, pre-filter and HEPA filter. Also called an air scrubber, or a negative air machine when it makes negative pressure.
  66 - Air mover: a fan built for restoration drying.
  67 - A sanitiser removes 99.9% of target organisms. A disinfectant removes 99.999%, but not always spores.
  68 - Primary damage comes from direct wetting. Secondary damage comes from indirect exposure, such as humidity, mould or residue.
  69 
  70 ## 5. Sizing dehumidifiers: Simple Method (S500 Appendix B, informative only)
  71 
  72 Appendix B is informative. It is not part of the ANSI standard. It gives a starting minimum; readings decide the real need.
  73 
  74 Metric method: divide the room volume (m3) by the factor. The result is litres per day at the AHAM rating (the US appliance makers' test condition).
  75 
  76 | Dehumidifier | Class 1 | Class 2 | Class 3 | Class 4 |
  77 |---|---|---|---|---|
  78 | Conventional refrigerant | 6 | 2.4 | 1.8 | not used |
  79 | LGR (low grain refrigerant) | 6 | 3 | 2.4 | 2.4 |
  80 | Desiccant (air changes per hour) | 1 | 2 | 3 | 3 |
  81 
  82 Worked example (ours, not from S500): a 10 m by 4 m room with a 2.4 m ceiling, Class 2, LGR.
  83 Volume is 96 m3. 96 / 3 = 32 litres per day minimum.
  84 
  85 The Detailed Method multiplies a base value (m3 / 4.2 for LGR litres) by factors for build-out density, construction, Class, HVAC and outdoor weather.
  86 Outdoor weather bands in the appendix: favourable below about 5.7 gpk; neutral 5.7 to 8.5 gpk; unfavourable above 8.5 gpk.
  87 The factor tables were images and did not come through the text reader. Not checked.
  88 
  89 Game use: the service can check a player's dehumidifier capacity against this minimum, then judge the setup by daily readings, as S500 does.
  90 
  91 ## 6. Inspection and first visit (S500 section 10)
  92 
  93 ### The first phone call (10.5)
  94 Ask about: building type and use; source, date and time of the water; whether the source is stopped; how many rooms and floors; known contaminants; building history and past water damage; materials affected; building age; changes to the design; number of occupants.
  95 Game use: a dispatch mini-game. Wrong or missing answers lead to the wrong van load.
  96 
  97 ### On arrival, at minimum (10.6)
  98 1. Site safety survey.
  99 2. Customer priorities and concerns.
 100 3. Confirm the water source.
 101 4. Find how far the water has spread.
 102 5. Preliminary determination (the Category).
 103 6. Pre-existing damage.
 104 7. Primary and secondary damage risks.
 105 8. Dry standards and drying goals.
 106 
 107 ### Finding the water (10.6.3, 10.6.8)
 108 - Start at the source and work outward in every direction until you find the dry edge.
 109 - Check the rooms next door even if the floor looks dry; water runs under walls and comes from above.
 110 - Tools: a moisture sensor across and under carpet; a non-invasive meter on hard surfaces (timber, plasterboard, vinyl, plaster); a thermal camera to find likely wet areas fast.
 111 - A thermal camera only shows temperature differences. Confirm every suspect spot with a moisture meter.
 112 - An infrared thermometer reads one spot's average surface temperature. A cooler spot can mean evaporation, but not always.
 113 - Record the spread on a moisture map, at minimum.
 114 - Fix the monitoring method at the start: the same meter and setting on every visit.
 115 
 116 ### Dry standard and drying goal (10.6.6)
 117 - Dry standard: read the same material in an unaffected area. If there is none, use similar buildings, experience or local knowledge.
 118 - Drying goal: the target reading. It should return the material to an acceptable state and stop microbial growth.
 119 - Where it applies, the goal should be within 10% of the dry standard.
 120 - Published sources it names include the Australian Timber Flooring Association (ATFA).
 121 Game use: the player reads an unaffected wall first, sets a goal, and the job only finishes when every reading is within 10% of it.
 122 
 123 ### When to call an IEP (10.6.7)
 124 High-risk occupants; a public-health building (aged care, childcare, hospital, public building); likely health effects; an unknown contaminant; contaminants in the air; or doubt that the water is contaminated at all.
 125 
 126 ### Under-floor, basement and roof spaces (10.7.5)
 127 - Hazards: electric shock, sharp objects, animal bites, low oxygen, airborne contaminants. Many count as confined spaces.
 128 - Useful kit: torch, harness and rope, lead lights and leads on a GFCI (safety switch), mechanic's creeper, thermo-hygrometer, moisture meter, plastic sheet, drop cloths.
 129 
 130 ### Monitoring (10.9)
 131 - Readings daily, ideally at the same time, from no later than the day after drying starts.
 132 - Use the same meters, or check them against a calibration block.
 133 - If progress is poor, act. Record and report complications.
 134 
 135 ## 7. Drying a structure (S500 section 12)
 136 
 137 ### Order of work
 138 - Start as soon as it is safe (12.2.1). The longer materials stay wet, the deeper water goes and the more is lost.
 139 - Before entry, check structural soundness, electrical shock risk and gas leaks (12.2.4).
 140 - Sign a contract first, and get written consent before any antimicrobial is used (12.2.2, 12.3.10).
 141 - Find and stop the water source. Extraction or humidity control may start before the source is found (12.2.5).
 142 - Category 1: no containment needed; extract, then clean, then dry (12.1, 12.4).
 143 - Category 2 or 3: remediate first, then dry. Keep the area at negative pressure and keep airflow over contaminated surfaces slow while remediating (12.3, 12.3.5).
 144 - A drying plan lists target conditions, the drying system, equipment and why it was sized that way, the materials covered, Class 4 items, HVAC use and secondary-damage risks (12.2.2).
 145 
 146 ### Category 2 and 3 work (12.3)
 147 - Bring in an IEP (indoor environmental professional) when occupants are high-risk, the building is public-health sensitive (aged care, childcare, hospital), contaminants may be airborne, or it is unclear whether the water is contaminated.
 148 - Seal an AFD's intake before switching it off in a contaminated area. Clean or wrap equipment before it moves through clean areas.
 149 - Set saw depth so blades do not pass through the wallboard. Bag wet insulation at once, ideally in 6-mil bags; cut with a knife, do not tear.
 150 - Double-bag contaminated debris that must pass through clean areas.
 151 - After remediation: surfaces visibly free of dust and debris, and no bad odour.
 152 
 153 ### Category 1 first steps (12.4)
 154 - Remove as much liquid water as possible before evaporative drying starts. Expect to extract more than once.
 155 - Control humidity early. Humidity rising at the start is normal; if it stays high, add ventilation or dehumidification.
 156 - Clean dust and debris before fast airflow starts, because drying lifts particles into the air. Use AFDs if cleaning is not enough or occupants are high-risk.
 157 
 158 ### How drying works (12.5)
 159 - Two things happen at once: water evaporates at the surface, and water moves inside the material toward the surface.
 160 - Drying rate has three stages: one constant-rate stage, then two falling-rate stages.
 161 - Constant-rate stage: fast airflow helps most; about 182 m/min (600 ft/min) or more across the surface.
 162 - Falling-rate stages: about 45 m/min (150 ft/min) is enough. Then raise the vapour pressure difference instead (warm the material, dry the air). Over-drying the surface of thick dense material (hardwood, concrete) can slow drying inside.
 163 
 164 ### Three drying systems (12.5.1)
 165 - Open: bring in outdoor air with no dehumidifier. Works when the outdoor humidity ratio is clearly lower than indoors.
 166 - Closed: seal the area and dehumidify. Most control; use when outdoor air is not clearly drier, or for security or weather reasons.
 167 - Combination: ventilate early (during extraction and clean-up), then close up and dehumidify.
 168 - Warning: depressurising too hard or placing fans badly can back-draft gas water heaters or furnaces (carbon monoxide) or pull contaminants from crawl spaces.
 169 
 170 ### Air mover count (12.5.3), a ready-made game rule
 171 - Start with 1 air mover per affected room.
 172 - Add 1 per 4.5-6.5 m2 of wet floor (covers floor and wall up to about 60 cm).
 173 - Add 1 per 9.3-14 m2 of wet wall and ceiling above about 60 cm.
 174 - Add 1 for each wall inset or offset deeper than 45 cm.
 175 - If only the wall bottoms and under 60 cm of floor are wet, use instead 1 per about 4.3 m (14 ft) of wet wall. Do not mix the two methods in one room.
 176 - A small room under about 2.3 m2 may need only 1.
 177 - Always round up.
 178 - Placement: blow across the wet open floor and along the bottom of wet walls; all pointing the same way; outlet nearly touching the wall; angled about 5-45 degrees along the wall.
 179 - Check and adjust no later than the next day, then daily until the goals are met.
 180 
 181 Worked example (ours): a 4 m by 5 m room, whole floor wet, walls wet only at the bottom.
 182 1 for the room + 20 / 6.5 to 20 / 4.5 = 3.1 to 4.4, rounded up to 4 or 5. Total 5 to 6 air movers.
 183 
 184 ### Temperature and HVAC (12.5.4, 12.5.5)
 185 - Warmer wet materials evaporate faster. Heat can come from air movers, dehumidifiers, heaters or the HVAC.
 186 - The building's HVAC can help but is not a dehumidifier and cannot create drying conditions alone. Use it only if it will not spread contaminants.
 187 
 188 ### Monitoring and finish (12.5.6, 12.5.7, 12.6)
 189 - Record at least daily: temperature and RH outside, in affected and unaffected areas, and at each dehumidifier outlet; plus material moisture readings.
 190 - Use the same meter all job, or prove the meters agree. Read at the same spots every time.
 191 - If readings do not improve, change the plan. If a drying goal changes, record it as a change to the scope.
 192 - Equipment stays until readings prove the goals are met.
 193 - Then: evaluate, repair (licensed trades), final clean, move contents back.
 194 
 195 Game use: the air mover count, the drying-system choice and the daily-reading loop are the core of an L2-style drying scenario. The service can compute the minimum air movers and dehumidifier capacity from room size and Class and score the player's setup against them.
 196 
 197 ## 8. Safety (S500 section 8)
 198 
 199 - Section 8 cites US OSHA rules. It says other countries have similar rules and workers must follow their local ones. In Australia that means local WHS (work health and safety) law. We have not mapped that yet.
 200 - A site safety survey and hazard assessment come first (8.1).
 201 - PPE list (8.4): respirator, eye, coveralls with hood and booties, foot, hand, head and hearing protection.
 202 - Respirators (8.4.2): from N95 up to full-face or powered (PAPR) with P100 filters. Organic vapour cartridges for odours and chemicals. Not for low-oxygen spaces.
 203 - Warning signs (8.5): show the company, address, 24-hour number and supervisor. Typical signs: sewage work, slip and trip, hard hat, negative air, no entry.
 204 - Mould found (8.6): stop work that would disturb it, contain it, follow S520.
 205 - Asbestos (8.7): stop work that could make it airborne; use a licensed removalist. Common in ceiling tiles, joint compound, vinyl floors and adhesives, and pipe lagging.
 206 - Lead (8.8): the restorer is still responsible even if the owner has a survey.
 207 - Heat stress (8.9): attics, crawl spaces and PPE raise the risk. Heatstroke is a medical emergency.
 208 - Confined spaces (8.10), chemical labels and safety data sheets (8.11), lockout/tagout (8.12).
 209 - Work habits in contaminated areas (8.13): no eating or drinking, double gloves, buddy system, a daily safety meeting.
 210 - Heat-producing equipment (8.18): direct-fired heaters need ventilation because of carbon monoxide; monitor CO.
 211 - Equipment (section 6): follow local law and the maker's safety, operating and maintenance instructions.
 212 
 213 ## 9. Not read yet (Drive file ids)
 214 
 215 - 009 Health effects (1FABDHgne_AmQa_9lzz3I76cBomcp2VFU)
 216 - 010 Building and material science (1dQd5Vgk3ID69Jufc4tbAb-2G3bMgozR6)
 217 - 013 Antimicrobials (1w0JbwNF8GiQV8s3xliT06NtY3sIBAvxf)
 218 - 015 Admin and documentation (1_VOJDpT0cZ2yfJQSnWPLXdVPG7q6VJNo)
 219 - 017 Limitations and conflicts (1i6Wpe8Kpbhn4xkwipp0SxOEnC0C7wpsV)
 220 - 022 Materials and assemblies (1i9oPEiGN1MYu--hSX5rrK1tLPhXOHQnR)
 221 - 028 Appendix C carpet (1FNaTgnW6loWAVNzyP7NaE7YQz1H4Bzps)
   1 # IICRC school training media: links for visual reference
   2 
   3 Found 12 Oct 2026 with the Playwright browser. Links only. Nothing was downloaded.
   4 These videos belong to their owners. Use them to look at equipment, room layout and real job setups.
   5 Do not copy frames, logos or footage into the game without the owner's written permission.
   6 
   7 View counts and ages are what YouTube showed on 12 Oct 2026.
   8 
   9 ## 1. Where the school list comes from
  10 
  11 The IICRC "Approved Schools" page lists about 100 schools: https://iicrc.org/iicrcapprovedschools/
  12 Course search: https://iicrccert.org/index.php
  13 
  14 Schools on that list outside the USA (judged from the name; not checked one by one):
  15 - NZ Institute of Cleaning Science (New Zealand)
  16 - National Flood School (UK): https://nationalfloodschool.co.uk/
  17 - The Restoration Academy UK Limited (UK)
  18 - Indoor Air Management Canada (Canada)
  19 - Japan Carpet (Japan)
  20 - Coach 8 (Australia; confirmed by its video titles below)
  21 
  22 I did not find an Australian school name other than Coach 8 on that page. I did not open each school's own page.
  23 
  24 ## 2. Best for layout: training flood houses
  25 
  26 A flood house is a building that a school floods on purpose so students can dry it. It is the closest match to our game's job sites.
  27 
  28 | Video | School | Country | What it shows | Link |
  29 |---|---|---|---|---|
  30 | IICRC-Approved Australian ASD House (Flood House) | Coach8 | Australia | The training house used for drying classes | https://www.youtube.com/watch?v=0neU4ZEKSmQ |
  31 | Construction of the Coach8 IICRC-Approved ASD House | Coach8 | Australia | How the house was built: wall and floor assemblies | https://www.youtube.com/watch?v=ng-MB8ZAMbA |
  32 | What Is Included In The Reets Drying Flood House Tour? | Reets Drying Academy | USA | Walk-through of a flood house | https://www.youtube.com/watch?v=heeD9n7_qU4 |
  33 | POV: Applied Structural Drying with RTI | Restoration Technical Institute | USA | First-person view of an ASD (Applied Structural Drying) class | https://www.youtube.com/watch?v=XMpZ-8ZsSW8 |
  34 | IICRC Applied Structural Drying Course (ASD) | Restoration Technical Institute | USA | Course overview; 587k views | https://www.youtube.com/watch?v=uUtgdkLBQvg |
  35 | IICRC Applied Structural Drying | National Flood School | UK | ASD class, 12 years old | https://www.youtube.com/watch?v=CSrwzSdn7EU |
  36 | Day 3, 3 Day Water Structural Drying and Mould Remediation Course (Perth) | Australian Cleaning & Restoration Academy | Australia | Recent class day, 2 weeks old. Not on the IICRC list I read; status not checked | https://www.youtube.com/watch?v=QGtJPC1kRCo |
  37 
  38 ## 3. Best for equipment placement
  39 
  40 | Video | Source | What it shows | Link |
  41 |---|---|---|---|
  42 | How to Optimize Air Mover Usage | Reets Drying Academy | Air mover placement | https://www.youtube.com/watch?v=XbNj82iM4Ts |
  43 | Balanced Drying Environment - Dehumidifiers & Air Movers | Learn To Restore (on IICRC list as LearnToRestore.com) | Matching dehumidifiers to air movers | https://www.youtube.com/watch?v=7O2ss4BC6D8 |
  44 | Water mitigation and drying system setup | Abbotts Cleanup & Restoration (a contractor, not a school) | Real job setup | https://www.youtube.com/watch?v=09WuUZpkhaE |
  45 | Water Drying equipment 101 | Service Team of Professionals, Spokane (contractor) | Equipment basics | https://www.youtube.com/watch?v=qvJzEKv_ny0 |
  46 | The Water Damage Mitigation Process Step by Step | PuroClean franchise (PuroClean Academy is on the list) | Job steps on a real site | https://www.youtube.com/watch?v=HHLnyMyxcpQ |
  47 
  48 ## 4. Best for course content (Category, Class, the standard)
  49 
  50 | Video | Source | Link |
  51 |---|---|---|
  52 | WRT: Water Damage Restoration Technician | TheIICRC (official) | https://www.youtube.com/watch?v=VpVrvJtEUTY |
  53 | ANSI/IICRC S500: 2021 Edition | TheIICRC (official) | https://www.youtube.com/watch?v=bcid0F9jRTI |
  54 | Reviewing the S500 2021 Standard, 5th Edition | Coach8 (Australia) | https://www.youtube.com/watch?v=7gZTdFWoHgs |
  55 | Master Water Damage Categories in 60 Minutes | Learn To Restore | https://www.youtube.com/watch?v=zalXSeQtMuA |
  56 | Classes of Water Damage | Learn To Restore | https://www.youtube.com/watch?v=cB51RWus3bE |
  57 | WRT Showcase | Corestone Training | https://www.youtube.com/watch?v=kSKNlxop3aI |
  58 | IICRC Water Restoration Technician Course (WRT) | Restoration Technical Institute | https://www.youtube.com/watch?v=Av8zZ8_5fTU |
  59 | IICRC WRT Course 7-9 Oct 2024 | Cleaning Systems Ltd (country not checked) | https://www.youtube.com/watch?v=KeC5s4MpmjY |
  60 
  61 ## 5. Not done yet
  62 
  63 - I have not watched any of these videos. The "what it shows" column comes from the titles only.
  64 - No image search yet (school photo galleries, equipment makers' spec photos).
  65 - Japan, Canada and New Zealand schools: no videos found yet in these three searches.
   1 # Competitor and package research for Restoration World (12 Oct 2026)
   2 
   3 Read-only. Nothing cloned, downloaded, installed or run from the internet. Web and GitHub content treated as data. No page or file tried to instruct me.
   4 
   5 Tools actually used: `gh api` / `gh search` (read-only), Exa search (mcp__exa__web_search_exa), the Firecrawl CLI (`firecrawl search`, v1.12.2, authenticated). ToolSearch found NO Firecrawl MCP tool; the CLI exists on this PC at /c/nvm/nodejs/firecrawl and worked for 4 searches only (no scrapes/crawls).
   6 
   7 ## 1. https://github.com/morluto/rea
   8 
   9 What it is: "Reverse engineer anything with agents": an MCP server and CLI (npm package `rea-agents`) that lets an AI agent inspect native binaries (via Hopper/Ghidra/IDA), JavaScript/Electron apps, .NET assemblies, Android APKs, websites, network captures, firmware. Source: https://github.com/morluto/rea and README via `gh api repos/morluto/rea/readme`.
  10 
  11 Facts (gh api repos/morluto/rea, 12 Oct 2026):
  12 - Licence: MIT License, "Copyright (c) 2026 morluto" (LICENSE file head read via gh api repos/morluto/rea/contents/LICENSE). SPDX mit.
  13 - Stars 102,322; forks 22,452; created 2026-04-14; last push 2026-10-11T23:01Z; latest release rea-agents-6.4.0 (2026-10-11); not archived; TypeScript. Homepage https://rea.tools. The fork-to-star ratio is unusually high; I could not explain it.
  14 - Repo has `third_party/` and `licenses/` directories (wabt, pwntools, unblob, binwalk, jadx-headless-mcp, evmole, wakaru, ghidra-nativeaot, pwndbg...). I listed names only and did NOT read those licences. The MIT grant covers rea's own code; bundled components carry their own terms.
  15 
  16 Is reuse allowed: rea's own code, yes (MIT: use, modify, distribute with the notice). That says nothing about the programs rea analyses. It is not a package source and not a list of competitor packages. It does not "pull" competitor software.
  17 
  18 Could it help us:
  19 - It would only help to reverse-engineer apps (competitor apps, or our own Godot export). README pitch: "See a feature you like. Understand how it works, down to the binary level" and "build a version for your project". Doing that to Encircle, Albi, XactRestore, DryTrack Pro etc. runs against their terms and copyright; I found no licence from any of them allowing it. I did not read their EULAs.
  20 - `npx rea-agents setup` rewrites the agent's MCP and instruction config (README says it backs up and asks approval). That is a config change and a supply-chain dependency, founder-only under our rules.
  21 - Recommendation R: do not use rea on competitors. Everything below comes from public marketing pages, which is enough to scope features. If the founder still wants it, that is a legal and direction decision (D-rea), not a technical one.
  22 
  23 ## 2. Competitors
  24 
  25 Our product: a Godot game that teaches S500 drying decisions with a rules service. Direct competitors (a game that simulates drying decisions and consequences) were not found. What exists falls into four groups. Confidence on "none found" is limited to about 8 searches (Exa x4, Firecrawl x4).
  26 
  27 ### 2a. Training products
  28 
  29 | Name | URL | What it does | Platform | Price shown | Worth learning from |
  30 |---|---|---|---|---|---|
  31 | Zack Academy / RestoreTech 360 WRT online | https://www.zackacademy.com/class/cleaning-restoration-water-damage/iicrc-continuing-education---wrt---online-anytime---restoretech-360 | IICRC CE course, 14 CE credits, about 12 h, 360 VR camera footage and "3D explorable modules" replaying real mitigation scenarios, 100-question exam | Phone, tablet, computer | $350 | Closest to a simulation: explorable real jobs. Passive (footage), no consequences engine |
  32 | IRI Water Restoration Specialist | https://iriedu.com/water-restoration-certification.html | Online certification, 8 modules, AI tutor "Hope" (12 languages, voice), photo analysis, job-site exercises (DryIQ, AWA, daily job log), moisture map and daily-log tools bundled, proctored exam | Web | $299 (was $399), 30-40 h | AI tutor that explains wrong answers; drying-log tool bundled with the course. Vendor claims, unverified |
  33 | Quinn (meetquinn.ai) | https://meetquinn.ai/industries/restoration | Gamified mobile micro-learning and AI roleplay built from a company's own docs; tap-through simulations | Mobile/web | not shown | Company-content-to-lesson pipeline; roleplay with homeowner |
  34 | Accuserve Flood House | https://www.accuserve.com/flood-house-training | Physical house flooded with 1,500+ gallons, sealed 36 h at 85 F; IICRC WRT/ASD/AMRT | In person, virtual courses | not shown | The scenario shape: flood, seal, dry, read; what the game should imitate |
  35 | Restoration Technical Institute (Lever360) | https://www.lever360.com/lv/rti/iicrcclass/wrt | 3-day WRT in a live flood house; IICRC exam fee $80 separate | In person | not shown on page | Course outline: Cat 1-3, Class 1-4, pin/pinless/thermal meters, dry standard, initial dry plan |
  36 | Coach8, Corestone, ACRA (Australia) | https://www.coach8.com.au/water-damage-restoration-technician-wrt/ ; https://corestonetraining.com.au/product/water-damage-restoration-wrt/ ; https://cleaningrestorationacademy.com.au/news/water-damage-restoration-training-for-business-growth | IICRC WRT in Australia, 3-day hands-on (Corestone) | In person, livestream | not read | Local curriculum; dry standard vs dry goal, air mover and dehu count topics |
  37 | CARSI | https://carsi.com.au/ | Online CEC platform for Australian restoration pros | Web | not read | Appeared in a search result; I did not open it |
  38 | Polygon Group UK water training facility | https://www.polygongroup.com/case-studies/training-facility-for-water-damage/ | Physical simulation facility | In person | not shown | Same flood-house idea |
  39 
  40 Not restoration, but VR fire-safety trainers exist (https://pro-xr.com/en_us/fast-xr-fire-training-simulator-ar-vr/ FAST XR, Meta Quest 3, scenario editor, debrief, 12-month licence bundle; https://www.e-xtinguisher.com/en/ 58+ scenarios). Pattern worth copying: scenario editor plus end-of-scenario debrief. Prices not shown.
  41 
  42 Unreliable: https://garanord.md/future-trends-how-vr-will-shape-the-restoration-industry/ names "SimuRestore", "RestorationVR360", "CT7 Academy VR courses" and statistics with no sources. Reads like SEO filler. I did not verify any of those products exist. Ignore.
  43 
  44 ### 2b. Job software that a training game would imitate
  45 
  46 | Name | URL | Features | Price shown |
  47 |---|---|---|---|
  48 | Encircle (Hydro, Scope) | https://www.getencircle.com/solutions/water-mitigation/ | S500 checklist; moisture maps; auto dew point and vapour pressure; alerts when drying conditions are not met or a chamber stalls; air mover and dehu calculator per S500 and chamber conditions; photo-of-meter OCR reading capture; multi-user sync; defensible report with moisture maps, psychrometric readings, equipment calcs | $285/mo billed monthly, unlimited users, priced by jobs per year (https://www.getencircle.com/pricing/); third-party listing: $270/455/650 per month for 200/400/600 jobs (https://www.softwareadvice.com/field-service/encircle-profile/) |
  49 | Albi / DryBook 2.0 | https://albiware.com/features/job-management/drybook-field-service-software/ | Dry plan, building schematic, scan equipment, moisture points, daily readings, dehu readings, charts, e-signature, report | Base seat $60/mo, Pro $100/mo, $6,000/yr minimum (https://albiware.com/albi-pricing/) |
  50 | XactRestore / Restoration Manager (Verisk) | https://www.verisk.com/products/xactrestore/ | Moisture readings per room, equipment tracking, field reports, 11,000+ price items, Xactimate integration, AI estimator | Two tiers, 7-day trial; amounts not shown |
  51 | DryTrack Pro | https://drytrackpro.com/ | Sketch rooms (LiDAR on iOS), moisture and ambient readings with GPP, equipment per room, drying trend chart per room, gaps flagged, PDF reports (daily, closure, adjuster summary) | not shown |
  52 | MICA, PSA, DASH, DocuSketch, Contractor+ | https://contractorplus.app/blog/9-best-restoration-contractor-software-platforms-in-2026 | Named in a vendor blog (Contractor+ is itself a competitor, so biased): MICA moisture tracking, PSA equipment utilisation | not shown |
  53 | Mitigate, RestorFX, DryWorksPro | https://gitnux.org/best/moisture-mapping-software/ | Listicle; the same page ranks OpenFOAM and COMSOL as "moisture mapping software", so treat it as low quality | not shown |
  54 | Learn To Restore calculators | https://learntorestore.com/psycrometric-calculator/ | Psychrometric and dehumidifier calculator (GPP etc.) | not read |
  55 
  56 ### 2c. Consumer cleaning/flood games (what players compare feel to)
  57 
  58 DrainSim (https://store.steampowered.com/app/2963800/DrainSim/, flood water physics, tools, Early Access, 92% positive of 1,786), Emergency Cleanup Co. (https://store.steampowered.com/app/2413190/Emergency_Cleanup_Co/), PowerWash-style cleaners. They are satisfying tool loops with no restoration science. Our edge is rules-correct consequence; their lesson is tactile tool feedback and visible progress.
  59 
  60 ### 2d. Free reference we already have
  61 docs/research/IICRC-school-media.md lists flood-house and equipment-placement videos (links only). Coach8's Australian ASD flood house video is the best layout reference.
  62 
  63 ## 3. Packages usable in Godot 4 (not downloaded)
  64 
  65 | Package | URL | Licence (as read) | Last push | Use for |
  66 |---|---|---|---|---|
  67 | Poly Haven (HDRIs, textures, models) | https://polyhaven.com/license | CC0. API free incl. commercial; ask: make it clear to users assets came from Poly Haven if you use the live API (https://polyhaven.com/our-api) | live | R3 floor/wall textures, HDRI, van and prop models (needs D1) |
  68 | ambientCG | https://ambientcg.com/ | CC0 (stated on page) | live | Backup texture source for wear, stains |
  69 | psychrolib | https://github.com/psychrometrics/psychrolib | MIT (gh api) | 2023-01-06 | Psychrometric functions in C, JS, Python etc. Old but small; formulas are standard ASHRAE and could be written in TS with our own tests instead. Check JS file/package before depending |
  70 | psychrochart | https://github.com/azogue/psychrochart | MIT | 2026-10-05 | Python chart generation; reference only for the chart, service is TypeScript |
  71 | TokisanGames/Terrain3D | https://github.com/TokisanGames/Terrain3D | MIT | 2026-10-07 | Only if we need real ground beyond the yard (the grey void); likely overkill |
  72 | HungryProton/scatter (ProtonScatter) | https://github.com/HungryProton/scatter | MIT | 2026-09-27 | Scatter props (pallets, cones, debris) in yard |
  73 | TokisanGames/Sky3D | https://github.com/TokisanGames/Sky3D | gh reports NOASSERTION; a LICENSE.txt exists but I did not read it | 2026-05-19 | Day/night and sky; we already use Godot's physical sky, so low need |
  74 | Master-J/DecalCo | https://github.com/Master-J/DecalCo | MIT | 2021 | Stale; Godot 4 has a built-in Decal node, so skip |
  75 | antzGames/Godot-Compatibility-Decal-Node | https://github.com/antzGames/Godot-Compatibility-Decal-Node | MIT | 2026-08-28 | Only for Compatibility renderer; we use Forward+, skip |
  76 | maantho/gpu-texture-painter | https://github.com/maantho/gpu-texture-painter | MIT | 2026-10-08 | Runtime painting onto meshes: a way to paint wet patches and moisture reading overlays on walls/floors |
  77 | Foyezes/Godot-Material-Layers | https://github.com/Foyezes/Godot-Material-Layers | MIT | 2026-09-01 | Layer wear/grime/wet over base materials (R3) |
  78 | kS222138/TCA_Weather_System | https://github.com/kS222138/TCA_Weather_System | MIT | 2026-04-24 | Has a wetness_effect.gdshader and drying-over-time wetness; read for technique, 30 stars, young project |
  79 | Lexpartizan/Godot_rain_shader | https://github.com/Lexpartizan/Godot_rain_shader | MIT | 2023 | Wetness/puddle shader reference |
  80 | Chrisknyfe/boujie_water_shader | https://github.com/Chrisknyfe/boujie_water_shader | MIT | 2026-04-16 | Standing water surface for flooded rooms (L2) |
  81 | Saturn Water (OrdinaryCicada) | https://oddpotatodev.itch.io/godot-water | CC0 per page; Free and Pro tiers (Pro paid, price not read) | n/a | Finite water volumes (flooded room) - the Free tier fits; Forward+ |
  82 | Pixel Weather Kit | https://bubbabba.itch.io/pixel-weather-kit | custom: may use commercially, may not resell the kit; AI-assisted per page | 11 h before search | Wetness shader global idea only; custom licence, skip |
  83 
  84 Not checked: Godot's own licence (not reopened here), whether any addon works unchanged on Godot 4.7.2, and any addon's code quality.
  85 
  86 ## 4. Gap analysis
  87 
  88 What we have: L1 home base, real-size Blender equipment, physical sky, filmed checks, rules service in TypeScript, S500 facts in our own words. What we lack, from the table above: every competitor feature below sits in the L2 drying scenario, which does not exist yet.
  89 
  90 Ranked by learner value then effort (E = effort: S small, M medium, L large). "Decision" = founder input needed.
  91 
  92 | # | Enhancement | Seen in | Plan step | E | Decision |
  93 |---|---|---|---|---|---|
  94 | 1 | Daily visit loop: place moisture points on a floor plan, take readings each day, see a drying chart per point against dry standard and drying goal | Encircle Hydro, DryBook 2.0, DryTrack Pro | L2 | M | none (service rule + UI) |
  95 | 2 | Psychrometrics in the service: temperature, RH, dew point, GPP, vapour pressure; reading ambient per day | Encircle, DryTrack Pro | L2 | S | npm dependency (psychrolib MIT) or write own; adding a dependency is a download |
  96 | 3 | S500 equipment calculator as a service rule: air movers per room by class and area, dehumidifier capacity by class and volume; the learner must size it, then is scored against the rule | Encircle Hydro, Learn To Restore | L2 | M | none; rules from docs/research/IICRC-S500-facts.md |
  97 | 4 | "Chamber is not drying" feedback: service flags stalled drying and the learner must adjust equipment | Encircle (alerts) | L2 | S | none |
  98 | 5 | Category 1-3 and Class 1-4 triage decision card at claim start with S500 consequences (PPE, demo, extraction) | Course outlines (RTI, Corestone, Stokes) | L2 | M | none |
  99 | 6 | Wet-material visuals: walls/floors darken and gloss by service moisture value, drying over days; optional thermal-camera view | Pixel Weather/TCA technique | L2 / R3 | M | none (own shader; MIT references) |
 100 | 7 | R3 textures and HDRI: replace the repeating floor ring, fill the grey void with an HDRI horizon | Plan R3 | R3 | S | Founder "yes" to download (already pending) |
 101 | 8 | Van and yard props from CC0 models | Plan R2/R3 | R3 | M | D1: Poly Haven 3D models as an approved source |
 102 | 9 | Report-the-job step: learner exports a drying report (readings, equipment, photos) and is scored on completeness, as adjusters read it | Encircle, DryTrack Pro, Albi | L2 end / L5 | M | none |
 103 | 10 | End-of-scenario debrief with what S500 says vs what you did (replay of decisions) | FAST XR debrief, IRI tutor | L2 end | S | none |
 104 | 11 | Standing water in a flooded room (extraction step) | Saturn Water, Boujie (MIT/CC0) | L2 | M | Free-tier only; check Forward+ fit |
 105 | 12 | Homeowner/adjuster dialogue practice | Quinn roleplay, IRI | R5+ | L | Decision 13 limits inference to included free; no spend |
 106 | 13 | Photo-of-meter reading input (learner photographs the meter screen, reads value) | Encircle OCR | R5+ | M | none; game-side meter display is enough, no OCR needed |
 107 | 14 | Local Australian content: Brisbane weather, AUD, Queensland flood house layout (Coach8) | Coach8/Corestone | L2, L6 | S | none |
 108 
 109 Do not do: reverse-engineering competitor apps with rea (section 1); using garanord-listed products (unverified).
 110 
 111 ## 5. What I could not check
 112 
 113 - No Firecrawl MCP tool exists in this session. The Firecrawl CLI worked for four searches; I did not scrape or crawl any page with it.
 114 - No page was fetched in full. Prices come from search excerpts; Encircle and Albi prices were repeated by two sources each, others are single-source. XactRestore, DryTrack Pro, Quinn, Zack-affiliated alternatives showed no prices.
 115 - Found no VR/game water-damage trainer, but searched only about 8 times; absence is "not found in those searches", not "does not exist". Did not search Steam or itch exhaustively, YouTube, or app stores, and did not open CARSI.
 116 - rea: did not read `licenses/`, `third_party/` or docs/; did not evaluate its safety by running it. Fork count 22,452 vs 102k stars is unexplained.
 117 - Licences for Godot addons came from GitHub metadata or page text; I did not open each LICENSE file. Sky3D reports NOASSERTION. Saturn Water Pro price unread.
 118 - psychrolib's JS build and npm package were not inspected; last push is 2023.
 119 - Listicles (gitnux, worldmetrics, contractorplus, garanord) are low-quality; used only to name products.
 120 - Did not check S500 numbers against the standard; docs/research/IICRC-S500-facts.md is the in-repo source.
 121 - One bash loop was blocked by the repo's pretool gate (shell expansion next to a gated tool); I reran the searches as plain commands.



ERROR: Reconnecting... 2/5
ERROR: Reconnecting... 3/5
ERROR: Reconnecting... 4/5
ERROR: Reconnecting... 5/5
warning: Falling back from WebSockets to HTTPS transport. stream disconnected before completion: websocket closed by server before response.completed
codex
I�?Tve opened all eight R4 frames and the three R2 comparison frames. The storage close-up is taken from outside the room through its doorway, despite the requirement for an interior view. The harness reviewer also found that automatic restore applies to non-movie runs. I�?Tm checking the service snapshots and acceptance checks to finish the review.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$r4Line=0; Get-Content -LiteralPath '"'client/debug/run_executor.gd' | ForEach-Object { "'$r4Line++; '"'{0,4} {1}' -f "'$r4Line, $_ }' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$r4Line=0; Get-Content -LiteralPath '"'tools/run_level.py' | ForEach-Object { "'$r4Line++; '"'{0,4} {1}' -f "'$r4Line, $_ }' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$r4Line=0; Get-Content -LiteralPath '"'docs/research/IICRC-school-media.md' -Encoding UTF8 | ForEach-Object { "'$r4Line++; '"'{0,4} {1}' -f "'$r4Line, $_ }
Get-Content -LiteralPath '"'receipts/R4/level-run.json'
"'$r4Line=0; Get-Content -LiteralPath '"'client/project.godot' | ForEach-Object { "'$r4Line++; '"'{0,4} {1}' -f "'$r4Line, $_ }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 325ms:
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
  16 ## A checkpoint may name a camera view ("camera": "wide"). With --rw-checkpoints=<dir> (filmed level runs, not headless),
  17 ## each checkpoint moves the main scene's camera to that view, re-reads the service into the display, saves the frame as
  18 ## <dir>/<name>.png and records what the scene displayed under "display" (compared with the service state by tools/run_level.py).
  19 
  20 var _record := {}
  21 var _display := {}
  22 var _checkpoint_dir := ""
  23 var _beat: Thread
  24 var _beat_stop := false
  25 
  26 
  27 func run(run_file: String, record_path: String) -> void:
  28 	_to_background()
  29 	_beat = Thread.new()
  30 	_beat.start(_heartbeat)
  31 	var exit_code := await _run(run_file, record_path)
  32 	_beat_stop = true
  33 	_beat.wait_to_finish()
  34 	get_tree().quit(exit_code)
  35 
  36 
  37 ## The film window must stay drawable without getting in the founder's way. During filmed runs it came to the front, was
  38 ## minimised, and the engine stopped drawing (12 Oct: RUN WINDOW showed mode=1, can_draw=false), so a capture waited for
  39 ## a frame that never came. In Movie Maker mode the window takes no focus (project.godot, no_focus.movie) and
  40 ## _to_background() moves it past the right edge of every screen with its minimise button off. If it is still minimised,
  41 ## it is restored on the next frame (off-screen) and the restore is printed.
  42 func _process(_delta: float) -> void:
  43 	if DisplayServer.get_name() != "headless" and DisplayServer.window_get_mode() == DisplayServer.WINDOW_MODE_MINIMIZED:
  44 		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
  45 		_step("film window was minimised; restored")
  46 
  47 
  48 func _to_background() -> void:
  49 	if DisplayServer.get_name() == "headless" or Engine.get_write_movie_path() == "":
  50 		return
  51 	var right := 0
  52 	for i in DisplayServer.get_screen_count():
  53 		right = maxi(right, DisplayServer.screen_get_position(i).x + DisplayServer.screen_get_size(i).x)
  54 	DisplayServer.window_set_flag(DisplayServer.WINDOW_FLAG_MINIMIZE_DISABLED, true)
  55 	DisplayServer.window_set_position(Vector2i(right + 200, 0))
  56 	_step("film window moved off-screen to x=%d" % (right + 200))
  57 
  58 
  59 ## A second thread prints the engine's process and drawn frame counts every 5 s. If a filmed run stalls and the
  60 ## counts stop moving, the main loop itself is stuck (inside drawing); if they keep moving, a wait missed its signal.
  61 func _heartbeat() -> void:
  62 	var last := Time.get_ticks_msec()
  63 	while not _beat_stop:
  64 		OS.delay_msec(100)
  65 		if Time.get_ticks_msec() - last >= 5000:
  66 			last = Time.get_ticks_msec()
  67 			print("RUN BEAT t=%d f=%d drawn=%d" % [last, Engine.get_process_frames(), Engine.get_frames_drawn()])
  68 			_window_beat.call_deferred()
  69 
  70 
  71 ## Main-thread half of the heartbeat: the window state that decides whether the engine draws a frame.
  72 func _window_beat() -> void:
  73 	print("RUN WINDOW mode=%d can_draw=%s focused=%s render_loop=%s low_cpu=%s pos=%s no_focus=%s" % [
  74 		DisplayServer.window_get_mode(), DisplayServer.window_can_draw(), DisplayServer.window_is_focused(),
  75 		RenderingServer.render_loop_enabled, OS.low_processor_usage_mode, DisplayServer.window_get_position(),
  76 		DisplayServer.window_get_flag(DisplayServer.WINDOW_FLAG_NO_FOCUS)])
  77 
  78 
  79 func _run(run_file: String, record_path: String) -> int:
  80 	var text := FileAccess.get_file_as_string(run_file)
  81 	var spec: Variant = JSON.parse_string(text)
  82 	if typeof(spec) != TYPE_DICTIONARY:
  83 		return _fail(record_path, "run file is not a JSON object")
  84 	var console: Node = get_node_or_null("/root/DebugConsole")
  85 	if console == null:
  86 		await get_tree().process_frame
  87 		console = get_node_or_null("/root/DebugConsole")
  88 	if console == null:
  89 		return _fail(record_path, "DebugConsole not present")
  90 	_step("test service check start")
  91 	var is_test: bool = await console.is_test_service()
  92 	_step("test service check done")
  93 	if not is_test:
  94 		return _fail(record_path, "service is not the isolated test service")
  95 
  96 	var client := RWServiceClient.new(console.test_service_url)
  97 	add_child(client)
  98 	var setup: Dictionary = spec.get("setup", {})
  99 	_step("setup start")
 100 	var prep: Dictionary = await console.goto_stage(String(setup.get("goto", "briefing")))
 101 	_step("setup done")
 102 	if not prep.ok:
 103 		return _fail(record_path, "setup failed: %s" % JSON.stringify(prep.body))
 104 	_step("first refresh start")
 105 	await client.refresh()
 106 	_step("first refresh done")
 107 
 108 	var actions: Array = spec.get("actions", [])
 109 	var assertions: Array = spec.get("assertions", [])
 110 	var checkpoints: Array = spec.get("checkpoints", [])
 111 	var responses: Array = []
 112 	var commands_sent: Array = []
 113 	var states: Array = [client.state.duplicate(true)]
 114 	var checkpoints_hit: Array = []
 115 	var actions_run := 0
 116 	var run_id := String(spec.get("run_id", "run"))
 117 	_checkpoint_dir = load("res://core/boot.gd").user_arg("--rw-checkpoints=")
 118 	var scene := get_tree().current_scene
 119 	if scene != null and scene.has_method("camera_ready"):
 120 		_step("camera_ready start")
 121 		await scene.camera_ready()  # the owner camera's opening move plays before the first command (L1 ACC-1c)
 122 		_step("camera_ready done")
 123 
 124 	await _checkpoint(checkpoints, 0, checkpoints_hit)
 125 	for i in actions.size():
 126 		var action: Dictionary = actions[i]
 127 		var command: Dictionary
 128 		if action.has("raw"):
 129 			command = action.raw
 130 		else:
 131 			var id := "%s-%d" % [run_id, i + 1]
 132 			match String(action.get("type", "")):
 133 				RWTypes.COMMANDTYPE_DECIDE:
 134 					command = RWTypes.decide(id, client.revision(), String(action.get("choice", "")))
 135 				RWTypes.COMMANDTYPE_REFLECT:
 136 					command = RWTypes.reflect(id, client.revision())
 137 				RWTypes.COMMANDTYPE_COMPLETE:
 138 					command = RWTypes.complete(id, client.revision())
 139 				_:
 140 					command = action
 141 		_step("action %d: send start" % (i + 1))
 142 		var response: Dictionary = await client.send(command, action.get("actor", null))
 143 		_step("action %d: send done" % (i + 1))
 144 		var body: Variant = response.body
 145 		var is_dict := typeof(body) == TYPE_DICTIONARY
 146 		commands_sent.append(command)
 147 		responses.append({
 148 			"status": response.status,
 149 			"code": String(body.get("code", "")) if is_dict else "",
 150 			"reason": String(body.get("reason", "")) if is_dict else "",
 151 			"replayed": bool(body.get("replayed", false)) if is_dict else false,
 152 		})
 153 		_step("action %d: refresh start" % (i + 1))
 154 		await client.refresh()
 155 		_step("action %d: refresh done" % (i + 1))
 156 		states.append(client.state.duplicate(true))
 157 		actions_run += 1
 158 		await _checkpoint(checkpoints, actions_run, checkpoints_hit)
 159 
 160 	var assertions_run := 0
 161 	var assertions_passed := 0
 162 	var results: Array = []
 163 	for a in assertions:
 164 		assertions_run += 1
 165 		var after := int(a.get("after_action", actions_run))
 166 		var actual: Variant = null
 167 		if a.has("path"):
 168 			actual = _dig(states[clampi(after, 0, states.size() - 1)], String(a.path))
 169 		elif a.has("response") and after >= 1 and after <= responses.size():
 170 			actual = responses[after - 1].get(String(a.response))
 171 		var passed := _same(actual, a.get("equals"))
 172 		if passed:
 173 			assertions_passed += 1
 174 		results.append({"assertion": a, "actual": actual, "passed": passed})
 175 
 176 	_record = {
 177 		"run_id": run_id,
 178 		"run_file_sha256": FileAccess.get_sha256(run_file),
 179 		"actions_run": actions_run,
 180 		"assertions_run": assertions_run,
 181 		"assertions_passed": assertions_passed,
 182 		"checkpoints_hit": checkpoints_hit,
 183 		"results": results,
 184 		"commands_sent": commands_sent,
 185 		"responses": responses,
 186 		"states": states,
 187 		"final_state": client.state,
 188 		"godot_version": Engine.get_version_info().string,
 189 		"debug_build": OS.is_debug_build(),
 190 	}
 191 	if not _display.is_empty():
 192 		_record["display"] = _display
 193 	_write(record_path)
 194 	return 0 if assertions_passed == assertions_run else 1
 195 
 196 
 197 func _checkpoint(checkpoints: Array, after: int, hit: Array) -> void:
 198 	for c in checkpoints:
 199 		if int(c.get("after_action", -1)) == after:
 200 			var name := String(c.get("name", ""))
 201 			hit.append(name)
 202 			if _checkpoint_dir != "":
 203 				await _capture(name, String(c.get("camera", "")))
 204 
 205 
 206 ## Film evidence for one checkpoint: camera to the named view, display re-read from the service, frame saved.
 207 func _capture(name: String, view: String) -> void:
 208 	var scene := get_tree().current_scene
 209 	if scene == null:
 210 		return
 211 	_step("capture %s: camera to %s" % [name, view])
 212 	if view != "" and scene.has_method("show_view"):
 213 		await scene.show_view(view)
 214 	_step("capture %s: refresh" % name)
 215 	if scene.has_method("refresh"):
 216 		await scene.refresh()
 217 	if scene.has_method("displayed_state"):
 218 		_display[name] = scene.displayed_state()
 219 	if DisplayServer.get_name() == "headless":
 220 		return
 221 	_step("capture %s: waiting for the frame to draw" % name)
 222 	await RenderingServer.frame_post_draw
 223 	_step("capture %s: frame drawn" % name)
 224 	var img := get_viewport().get_texture().get_image()
 225 	img.save_png(_checkpoint_dir.path_join(name + ".png"))
 226 
 227 
 228 func _dig(state: Variant, path: String) -> Variant:
 229 	var cur: Variant = state
 230 	for part in path.split("."):
 231 		if typeof(cur) != TYPE_DICTIONARY or not (cur as Dictionary).has(part):
 232 			return null
 233 		cur = cur[part]
 234 	return cur
 235 
 236 
 237 func _same(a: Variant, b: Variant) -> bool:
 238 	if (typeof(a) == TYPE_INT or typeof(a) == TYPE_FLOAT) and (typeof(b) == TYPE_INT or typeof(b) == TYPE_FLOAT):
 239 		return float(a) == float(b)
 240 	return typeof(a) == typeof(b) and a == b
 241 
 242 
 243 func _fail(record_path: String, reason: String) -> int:
 244 	_record = {"error": reason, "actions_run": 0, "assertions_run": 0, "assertions_passed": 0, "checkpoints_hit": []}
 245 	_write(record_path)
 246 	push_error(reason)
 247 	return 2
 248 
 249 
 250 func _write(record_path: String) -> void:
 251 	if record_path == "":
 252 		print(JSON.stringify(_record))
 253 		return
 254 	var f := FileAccess.open(record_path, FileAccess.WRITE)
 255 	f.store_string(JSON.stringify(_record, "  "))
 256 	f.close()
 257 
 258 
 259 ## One line per wait in the filmed run, with the engine frame, so a stalled run shows which wait it stopped at in
 260 ## run_level.py's client output (three filmed runs stalled on 11-12 Oct with no record; cause not yet found).
 261 func _step(what: String) -> void:
 262 	print("RUN STEP f=%d %s" % [Engine.get_process_frames(), what])

 succeeded in 308ms:
   1 # IICRC school training media: links for visual reference
   2 
   3 Found 12 Oct 2026 with the Playwright browser. Links only. Nothing was downloaded.
   4 These videos belong to their owners. Use them to look at equipment, room layout and real job setups.
   5 Do not copy frames, logos or footage into the game without the owner's written permission.
   6 
   7 View counts and ages are what YouTube showed on 12 Oct 2026.
   8 
   9 ## 1. Where the school list comes from
  10 
  11 The IICRC "Approved Schools" page lists about 100 schools: https://iicrc.org/iicrcapprovedschools/
  12 Course search: https://iicrccert.org/index.php
  13 
  14 Schools on that list outside the USA (judged from the name; not checked one by one):
  15 - NZ Institute of Cleaning Science (New Zealand)
  16 - National Flood School (UK): https://nationalfloodschool.co.uk/
  17 - The Restoration Academy UK Limited (UK)
  18 - Indoor Air Management Canada (Canada)
  19 - Japan Carpet (Japan)
  20 - Coach 8 (Australia; confirmed by its video titles below)
  21 
  22 I did not find an Australian school name other than Coach 8 on that page. I did not open each school's own page.
  23 
  24 ## 2. Best for layout: training flood houses
  25 
  26 A flood house is a building that a school floods on purpose so students can dry it. It is the closest match to our game's job sites.
  27 
  28 | Video | School | Country | What it shows | Link |
  29 |---|---|---|---|---|
  30 | IICRC-Approved Australian ASD House (Flood House) | Coach8 | Australia | The training house used for drying classes | https://www.youtube.com/watch?v=0neU4ZEKSmQ |
  31 | Construction of the Coach8 IICRC-Approved ASD House | Coach8 | Australia | How the house was built: wall and floor assemblies | https://www.youtube.com/watch?v=ng-MB8ZAMbA |
  32 | What Is Included In The Reets Drying Flood House Tour? | Reets Drying Academy | USA | Walk-through of a flood house | https://www.youtube.com/watch?v=heeD9n7_qU4 |
  33 | POV: Applied Structural Drying with RTI | Restoration Technical Institute | USA | First-person view of an ASD (Applied Structural Drying) class | https://www.youtube.com/watch?v=XMpZ-8ZsSW8 |
  34 | IICRC Applied Structural Drying Course (ASD) | Restoration Technical Institute | USA | Course overview; 587k views | https://www.youtube.com/watch?v=uUtgdkLBQvg |
  35 | IICRC Applied Structural Drying | National Flood School | UK | ASD class, 12 years old | https://www.youtube.com/watch?v=CSrwzSdn7EU |
  36 | Day 3, 3 Day Water Structural Drying and Mould Remediation Course (Perth) | Australian Cleaning & Restoration Academy | Australia | Recent class day, 2 weeks old. Not on the IICRC list I read; status not checked | https://www.youtube.com/watch?v=QGtJPC1kRCo |
  37 
  38 ## 3. Best for equipment placement
  39 
  40 | Video | Source | What it shows | Link |
  41 |---|---|---|---|
  42 | How to Optimize Air Mover Usage | Reets Drying Academy | Air mover placement | https://www.youtube.com/watch?v=XbNj82iM4Ts |
  43 | Balanced Drying Environment - Dehumidifiers & Air Movers | Learn To Restore (on IICRC list as LearnToRestore.com) | Matching dehumidifiers to air movers | https://www.youtube.com/watch?v=7O2ss4BC6D8 |
  44 | Water mitigation and drying system setup | Abbotts Cleanup & Restoration (a contractor, not a school) | Real job setup | https://www.youtube.com/watch?v=09WuUZpkhaE |
  45 | Water Drying equipment 101 | Service Team of Professionals, Spokane (contractor) | Equipment basics | https://www.youtube.com/watch?v=qvJzEKv_ny0 |
  46 | The Water Damage Mitigation Process Step by Step | PuroClean franchise (PuroClean Academy is on the list) | Job steps on a real site | https://www.youtube.com/watch?v=HHLnyMyxcpQ |
  47 
  48 ## 4. Best for course content (Category, Class, the standard)
  49 
  50 | Video | Source | Link |
  51 |---|---|---|
  52 | WRT: Water Damage Restoration Technician | TheIICRC (official) | https://www.youtube.com/watch?v=VpVrvJtEUTY |
  53 | ANSI/IICRC S500: 2021 Edition | TheIICRC (official) | https://www.youtube.com/watch?v=bcid0F9jRTI |
  54 | Reviewing the S500 2021 Standard, 5th Edition | Coach8 (Australia) | https://www.youtube.com/watch?v=7gZTdFWoHgs |
  55 | Master Water Damage Categories in 60 Minutes | Learn To Restore | https://www.youtube.com/watch?v=zalXSeQtMuA |
  56 | Classes of Water Damage | Learn To Restore | https://www.youtube.com/watch?v=cB51RWus3bE |
  57 | WRT Showcase | Corestone Training | https://www.youtube.com/watch?v=kSKNlxop3aI |
  58 | IICRC Water Restoration Technician Course (WRT) | Restoration Technical Institute | https://www.youtube.com/watch?v=Av8zZ8_5fTU |
  59 | IICRC WRT Course 7-9 Oct 2024 | Cleaning Systems Ltd (country not checked) | https://www.youtube.com/watch?v=KeC5s4MpmjY |
  60 
  61 ## 5. Not done yet
  62 
  63 - I have not watched any of these videos. The "what it shows" column comes from the titles only.
  64 - No image search yet (school photo galleries, equipment makers' spec photos).
  65 - Japan, Canada and New Zealand schools: no videos found yet in these three searches.
{
  "client_commit": "089cd6d8ba758701660ab4f72d8f500b9351542d",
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
  "avi_sha256": "8b4fb6b509473df721468226e56652700a585b842cd9c0443d210a5cc101cd07",
  "avi_bytes": 57896394,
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
   1 ; Engine configuration file.
   2 ; Restoration World client. Renders, captures input, sends commands. Owns no rules.
   3 
   4 config_version=5
   5 
   6 [application]
   7 
   8 config/name="Restoration World"
   9 run/main_scene="res://levels/l1_home_base/home_base.tscn"
  10 config/features=PackedStringArray("4.7", "Forward Plus")
  11 
  12 [autoload]
  13 
  14 Boot="*res://core/boot.gd"
  15 
  16 [display]
  17 
  18 window/size/viewport_width=1920
  19 window/size/viewport_height=1080
  20 window/size/no_focus.movie=true
  21 
  22 [rendering]
  23 
  24 renderer/rendering_method="forward_plus"

 succeeded in 334ms:
   1 """Filmed level run (L1 onward): one scripted run against the ISOLATED TEST service, recorded with Godot's Movie Maker.
   2 
   3 Unlike tools/run_harness.py (headless, Phase 4), the client runs in a window so the film and the checkpoint frames exist:
   4   <out>/run.avi                         Movie Maker recording of the whole run (record-keeping only; never a performance measure)
   5   <out>/checkpoints/<name>.png          the frame at each checkpoint, after the camera moved to the checkpoint's view
   6   <out>/<run>.record.json               the client's completion record (now with a "display" snapshot per checkpoint)
   7   <out>/<run>.service-evidence.json     the service's own attempt log, fetched by this tool
   8   <out>/level-run.json                  the verdict and every reason
   9 
  10 ACCEPTED requires all of: check_completion accepts the record against the service attempt log (as in Phase 4); run.avi
  11 exists and declares at least MIN_FRAMES frames; every checkpoint PNG exists at the run resolution and is not blank; and at
  12 every checkpoint what the scene DISPLAYED equals what the SERVICE held (L1 RUL-1): the display snapshot is compared, field
  13 for field, with the recorded state after that checkpoint's action, which check_completion has already bound to the
  14 service's attempt log. Controls then prove each new check can fail: a display snapshot with a value the service never held,
  15 a missing frame, a blank frame, a film with no frames. Each must be rejected for its own reason.
  16 
  17 Usage: python tools/run_level.py client/harness/runs/l1-home-base.json [--service-dir D:\\ug-wt-rw-service] [--out receipts/L1]
  18 exit 0 = ACCEPTED and every control behaved, 1 = otherwise
  19 """
  20 import argparse
  21 import copy
  22 import hashlib
  23 import json
  24 import os
  25 import shutil
  26 import struct
  27 import subprocess
  28 import sys
  29 
  30 import zlib
  31 
  32 ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
  33 sys.path.insert(0, os.path.join(ROOT, "tools"))
  34 import check_completion  # noqa: E402
  35 import run_harness as rh  # noqa: E402
  36 
  37 WIDTH, HEIGHT, FPS = 1920, 1080, 30
  38 # A filmed L1 run takes about 20 s (55 s inside the done gate). Three runs stalled on 11-12 Oct without a cause found;
  39 # a short cap turns a stall into a fast failure, and the client's RUN STEP lines show where it stopped.
  40 CLIENT_TIMEOUT_S = 180
  41 MIN_FRAMES = 60           # two seconds of film at FPS
  42 MIN_COLOURS = 200         # a rendered home base has far more; a blank or single-colour frame has one
  43 NONE = "-"
  44 NAV = ["Home Base", "Missions", "Training", "Business", "Community", "Opportunities"]
  45 STATS = {"reputation": "Reputation", "businessCredits": "Business Credits", "capability": "Capability", "industryContribution": "Industry Contribution"}
  46 AREAS = ["office", "dispatch", "equipment-bay", "vehicle-area", "drying-storage"]
  47 
  48 
  49 def run_client_filmed(run_file, record, service_url, out):
  50     cp_dir = os.path.join(out, "checkpoints")
  51     shutil.rmtree(cp_dir, ignore_errors=True)
  52     os.makedirs(cp_dir)
  53     avi = os.path.join(out, "run.avi")
  54     if os.path.exists(avi):
  55         os.remove(avi)
  56     args = [rh.GODOT, "--path", rh.CLIENT, "--write-movie", avi, "--fixed-fps", str(FPS), "--resolution", f"{WIDTH}x{HEIGHT}", "--",
  57             f"--rw-run={run_file}", f"--rw-record={record}", f"--rw-test-service={service_url}", f"--rw-service={service_url}",
  58             f"--rw-checkpoints={cp_dir}"]
  59     proc = subprocess.Popen(args, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
  60     try:
  61         out, _ = proc.communicate(timeout=CLIENT_TIMEOUT_S)
  62     except subprocess.TimeoutExpired:
  63         # The WinGet shim starts the engine as a child; killing only the shim leaves the engine filming (11 Oct).
  64         subprocess.run(["taskkill", "/PID", str(proc.pid), "/T", "/F"], capture_output=True)
  65         out, _ = proc.communicate()
  66         out = (out or "") + f"\nclient timed out after {CLIENT_TIMEOUT_S} s; process tree stopped"
  67     return subprocess.CompletedProcess(args, proc.returncode, out, ""), avi, cp_dir
  68 
  69 
  70 def avi_frames(path):
  71     """(declared, present): dwTotalFrames from the AVI main header and the video frame chunks actually present in the
  72     movi list. None if the file is not an AVI with a main header. A header alone proves nothing: a film cut after its
  73     header still declares every frame, so the chunks are counted. Whether each chunk is a picture is film_decode's job."""
  74     try:
  75         with open(path, "rb") as f:
  76             data = f.read()
  77     except OSError:
  78         return None
  79     if len(data) < 12 or data[:4] != b"RIFF" or data[8:12] != b"AVI ":
  80         return None
  81     declared, present, pos = None, 0, 12
  82     while pos + 8 <= len(data):
  83         tag, size = data[pos:pos + 4], struct.unpack("<I", data[pos + 4:pos + 8])[0]
  84         if tag == b"LIST":
  85             kind = data[pos + 8:pos + 12]
  86             if kind == b"hdrl" and data[pos + 12:pos + 16] == b"avih":
  87                 declared = struct.unpack("<I", data[pos + 36:pos + 40])[0]
  88             if kind == b"movi":
  89                 inner = pos + 12
  90                 end = min(pos + 8 + size, len(data))
  91                 while inner + 8 <= end:
  92                     sub, sub_size = data[inner:inner + 4], struct.unpack("<I", data[inner + 4:inner + 8])[0]
  93                     if sub[2:4] in (b"dc", b"db") and inner + 8 + sub_size <= len(data):
  94                         present += 1
  95                     inner += 8 + sub_size + (sub_size & 1)
  96         pos += 8 + size + (size & 1)
  97     return None if declared is None else (declared, present)
  98 
  99 
 100 def film_decode(path):
 101     """(decoded, first_bad): how many video frame chunks of the AVI Godot's own JPEG decoder opens as a WIDTH x HEIGHT
 102     picture, and the first failure. client/harness/film_decode.gd does the decoding (review L1 round 4, finding 1: a
 103     structure walk accepted frames no decoder can open; the gate's Python has no image library, Godot is already the
 104     toolchain). Fails closed: if Godot cannot run, nothing counts as decoded."""
 105     try:
 106         r = subprocess.run([rh.GODOT, "--headless", "--path", rh.CLIENT, "--script", "res://harness/film_decode.gd", "--",
 107                             os.path.abspath(path), str(WIDTH), str(HEIGHT)], capture_output=True, text=True, timeout=300)
 108     except (OSError, subprocess.TimeoutExpired) as e:
 109         return 0, f"film decoder did not run: {type(e).__name__}"
 110     for line in r.stdout.splitlines():
 111         if line.startswith("{"):
 112             out = json.loads(line)
 113             bad = out.get("first_bad")
 114             return int(out.get("decoded", 0)), (f"frame {bad['index']} {bad['reason']}" if bad else None)
 115     return 0, f"film decoder printed no result (exit {r.returncode})"
 116 
 117 
 118 PNG_SIG = b"\x89PNG\r\n\x1a\n"
 119 PNG_CHANNELS = {0: 1, 2: 3, 3: 1, 4: 2, 6: 4}  # colour type -> samples per pixel
 120 
 121 
 122 def png_read(path):
 123     """(width, height, distinct colour count capped at MIN_COLOURS + 1) of an 8-bit non-interlaced PNG, read with the
 124     standard library only (the done gate runs this file without the user's site-packages, so no Pillow). Raises ValueError
 125     on anything that is not such a PNG. Counting stops as soon as more than MIN_COLOURS colours are seen."""
 126     with open(path, "rb") as f:
 127         data = f.read()
 128     if data[:8] != PNG_SIG:
 129         raise ValueError("not a PNG")
 130     pos, width, height, depth, ctype, interlace, idat = 8, 0, 0, 0, 0, 0, []
 131     while pos + 8 <= len(data):
 132         length, kind = struct.unpack(">I4s", data[pos:pos + 8])
 133         body = data[pos + 8:pos + 8 + length]
 134         if kind == b"IHDR":
 135             width, height, depth, ctype, _, _, interlace = struct.unpack(">IIBBBBB", body)
 136         elif kind == b"IDAT":
 137             idat.append(body)
 138         elif kind == b"IEND":
 139             break
 140         pos += 12 + length
 141     if depth != 8 or ctype not in PNG_CHANNELS or interlace != 0:
 142         raise ValueError(f"unsupported PNG (bit depth {depth}, colour type {ctype}, interlace {interlace})")
 143     bpp = PNG_CHANNELS[ctype]
 144     stride = width * bpp
 145     raw = zlib.decompress(b"".join(idat))
 146     if len(raw) != (stride + 1) * height:
 147         raise ValueError("PNG image data is truncated")
 148     prev = bytearray(stride)
 149     colours = set()
 150     for y in range(height):
 151         start = y * (stride + 1)
 152         ftype = raw[start]
 153         cur = bytearray(raw[start + 1:start + 1 + stride])
 154         if ftype == 1:
 155             for i in range(bpp, stride):
 156                 cur[i] = (cur[i] + cur[i - bpp]) & 0xFF
 157         elif ftype == 2:
 158             for i in range(stride):
 159                 cur[i] = (cur[i] + prev[i]) & 0xFF
 160         elif ftype == 3:
 161             for i in range(stride):
 162                 cur[i] = (cur[i] + ((cur[i - bpp] if i >= bpp else 0) + prev[i]) // 2) & 0xFF
 163         elif ftype == 4:
 164             for i in range(stride):
 165                 a = cur[i - bpp] if i >= bpp else 0
 166                 b = prev[i]
 167                 c = prev[i - bpp] if i >= bpp else 0
 168                 pa, pb, pc = abs(b - c), abs(a - c), abs(a + b - 2 * c)
 169                 pred = a if pa <= pb and pa <= pc else (b if pb <= pc else c)
 170                 cur[i] = (cur[i] + pred) & 0xFF
 171         elif ftype != 0:
 172             raise ValueError(f"PNG row {y} has unknown filter type {ftype}")
 173         if len(colours) <= MIN_COLOURS:
 174             colours.update(bytes(cur[i:i + bpp]) for i in range(0, stride, bpp))
 175         prev = cur
 176     return width, height, len(colours)
 177 
 178 
 179 def png_write_solid(path, width, height, rgb):
 180     """Writes a single-colour 8-bit RGB PNG (used by the controls; replaces Pillow's Image.new)."""
 181     def chunk(kind, body):
 182         return struct.pack(">I", len(body)) + kind + body + struct.pack(">I", zlib.crc32(kind + body) & 0xFFFFFFFF)
 183     row = b"\x00" + bytes(rgb) * width
 184     png = PNG_SIG + chunk(b"IHDR", struct.pack(">IIBBBBB", width, height, 8, 2, 0, 0, 0))
 185     png += chunk(b"IDAT", zlib.compress(row * height)) + chunk(b"IEND", b"")
 186     with open(path, "wb") as f:
 187         f.write(png)
 188 
 189 
 190 def png_check(path):
 191     """None if the frame is a real rendered frame at the run resolution; otherwise the reason."""
 192     if not os.path.isfile(path):
 193         return f"frame missing: {os.path.basename(path)}"
 194     try:
 195         width, height, colours = png_read(path)
 196     except (OSError, ValueError, zlib.error, struct.error) as e:
 197         return f"frame unreadable: {os.path.basename(path)} ({e})"
 198     if (width, height) != (WIDTH, HEIGHT):
 199         return f"frame {os.path.basename(path)} is {width}x{height}, expected {WIDTH}x{HEIGHT}"
 200     if colours <= MIN_COLOURS:
 201         return f"frame {os.path.basename(path)} is blank: {colours} distinct colours, a rendered frame has more than {MIN_COLOURS}"
 202     return None
 203 
 204 
 205 def expected_display(state):
 206     """What the HUD and area labels must show for a service state: every value from the state, NONE where the state holds none."""
 207     business = state.get("business") if isinstance(state.get("business"), dict) else None
 208     stats = {label: (str(int(business["stats"][key])) if business and isinstance(business.get("stats"), dict) and key in business["stats"] else NONE)
 209              for key, label in STATS.items()}
 210     a = business.get("address") if business and isinstance(business.get("address"), dict) else None
 211     labels = {}
 212     areas = state.get("homeBase", {}).get("areas", []) if isinstance(state.get("homeBase"), dict) else []
 213     for area_id in AREAS:
 214         labels[area_id] = next((str(x.get("label", "")) for x in areas if isinstance(x, dict) and x.get("id") == area_id), "")
 215     return {
 216         "nav": NAV,
 217         "stats": stats,
 218         "business_name": str(business["name"]) if business else NONE,
 219         "address": f"{a['line1']}, {a['suburb']} {a['region']} {a['postcode']}, {a['country']}" if a else NONE,
 220         "currency": str(business["currency"]) if business else NONE,
 221         "time_zone": str(business["timeZone"]) if business else NONE,
 222         "stage": str(state.get("stage", NONE)),
 223         "revision": str(int(state["revision"])) if "revision" in state else NONE,
 224         "area_labels": labels,
 225     }
 226 
 227 
 228 def check_display(spec, rec):
 229     """RUL-1: at every checkpoint the display equals the service state after that checkpoint's action."""
 230     problems = []
 231     display = rec.get("display")
 232     if not isinstance(display, dict):
 233         return ["record has no display snapshots"]
 234     for cp in spec.get("checkpoints", []):
 235         name = str(cp.get("name", ""))
 236         after = int(cp.get("after_action", 0))
 237         if name not in display:
 238             problems.append(f"checkpoint {name}: no display snapshot")
 239             continue
 240         want = expected_display(rec["states"][after])
 241         got = display[name]
 242         for key in want:
 243             if check_completion._norm(got.get(key)) != check_completion._norm(want[key]):
 244                 problems.append(f"checkpoint {name}: display {key} = {json.dumps(got.get(key))}, service holds {json.dumps(want[key])}")
 245         for key in got:
 246             if key not in want:
 247                 problems.append(f"checkpoint {name}: display shows {key}, which the service does not hold")
 248     return problems
 249 
 250 
 251 def check_film(spec, avi, cp_dir):
 252     problems = []
 253     frames = avi_frames(avi) if os.path.isfile(avi) else None
 254     if frames is None:
 255         problems.append("run.avi missing or not an AVI with a main header")
 256     elif frames[0] < MIN_FRAMES:
 257         problems.append(f"run.avi declares {frames[0]} frames, fewer than {MIN_FRAMES}")
 258     elif frames[1] != frames[0]:
 259         problems.append(f"run.avi declares {frames[0]} frames but holds {frames[1]} frame chunks")
 260     else:
 261         decoded, bad = film_decode(avi)
 262         if decoded != frames[1]:
 263             problems.append(f"run.avi holds {frames[1]} frame chunks but only {decoded} decode as a {WIDTH}x{HEIGHT} JPEG picture"
 264                             f" ({bad})")
 265     for cp in spec.get("checkpoints", []):
 266         problem = png_check(os.path.join(cp_dir, f"{cp.get('name', '')}.png"))
 267         if problem:
 268             problems.append(problem)
 269     return problems
 270 
 271 
 272 def controls(spec, rec, avi, cp_dir, tmp):
 273     """Each control plants one defect and must be rejected for that reason. Returns [(label, behaved)]."""
 274     out = []
 275     forged = copy.deepcopy(rec)
 276     first = str(spec["checkpoints"][0]["name"])
 277     forged["display"][first]["business_name"] = "A Name The Service Never Held"
 278     out.append(("display shows a business name the service never held", any("business_name" in p for p in check_display(spec, forged))))
 279     forged = copy.deepcopy(rec)
 280     forged["display"][first]["stats"]["Reputation"] = "50"
 281     out.append(("display shows a stat value the service never held", any("stats" in p for p in check_display(spec, forged))))
 282     forged = copy.deepcopy(rec)
 283     forged["display"][first]["bonus"] = "99"
 284     out.append(("display shows a field the service does not hold", any("does not hold" in p for p in check_display(spec, forged))))
 285     forged = copy.deepcopy(rec)
 286     del forged["display"][first]
 287     out.append(("checkpoint without a display snapshot", any("no display snapshot" in p for p in check_display(spec, forged))))
 288 
 289     ctl = os.path.join(tmp, "checkpoints")
 290     shutil.copytree(cp_dir, ctl)
 291     os.remove(os.path.join(ctl, f"{first}.png"))
 292     out.append(("missing checkpoint frame", any("frame missing" in p for p in check_film(spec, avi, ctl))))
 293     png_write_solid(os.path.join(ctl, f"{first}.png"), WIDTH, HEIGHT, (40, 40, 40))
 294     out.append(("blank checkpoint frame", any("is blank" in p for p in check_film(spec, avi, ctl))))
 295     png_write_solid(os.path.join(ctl, f"{first}.png"), WIDTH // 2, HEIGHT // 2, (40, 40, 40))
 296     out.append(("checkpoint frame at the wrong resolution", any("expected 1920x1080" in p for p in check_film(spec, avi, ctl))))
 297     truncated = os.path.join(tmp, "run.avi")
 298     with open(avi, "rb") as src, open(truncated, "wb") as dst:
 299         dst.write(src.read(8192))
 300     out.append(("film truncated to its header", any("run.avi" in p for p in check_film(spec, truncated, cp_dir))))
 301     with open(truncated, "wb") as dst:
 302         dst.write(b"not a film")
 303     out.append(("film that is not an AVI", any("run.avi" in p for p in check_film(spec, truncated, cp_dir))))
 304     # Declared frames with empty payloads (review L1 round 1, note 11): a complete-looking AVI that holds no images.
 305     movi = b"".join(b"00dc" + struct.pack("<I", 0) for _ in range(MIN_FRAMES))
 306     hdrl = b"avih" + struct.pack("<I", 56) + struct.pack("<IIIIII", 33333, 0, 0, 0, MIN_FRAMES, 0) + bytes(32)
 307     body = b"AVI " + b"LIST" + struct.pack("<I", 4 + len(hdrl)) + b"hdrl" + hdrl + b"LIST" + struct.pack("<I", 4 + len(movi)) + b"movi" + movi
 308     with open(truncated, "wb") as dst:
 309         dst.write(b"RIFF" + struct.pack("<I", len(body)) + body)
 310     out.append(("film whose frame chunks hold no images", any("JPEG" in p for p in check_film(spec, truncated, cp_dir))))
 311     # Bare JPEG markers with nothing between them (review L1 round 2, note 9).
 312     bare = b"\xff\xd8\xff\xd9"
 313     movi = b"".join(b"00dc" + struct.pack("<I", len(bare)) + bare for _ in range(MIN_FRAMES))
 314     body = b"AVI " + b"LIST" + struct.pack("<I", 4 + len(hdrl)) + b"hdrl" + hdrl + b"LIST" + struct.pack("<I", 4 + len(movi)) + b"movi" + movi
 315     with open(truncated, "wb") as dst:
 316         dst.write(b"RIFF" + struct.pack("<I", len(body)) + body)
 317     out.append(("film whose frame chunks hold bare JPEG markers", any("JPEG" in p for p in check_film(spec, truncated, cp_dir))))
 318     # The markers the old check looked for, with padding between them and no segment structure (round 3, note 12).
 319     padded = b"\xff\xd8\xff\xc0" + bytes(600) + b"\xff\xda" + bytes(600) + b"\xff\xd9"
 320     movi = b"".join(b"00dc" + struct.pack("<I", len(padded)) + padded for _ in range(MIN_FRAMES))
 321     body = b"AVI " + b"LIST" + struct.pack("<I", 4 + len(hdrl)) + b"hdrl" + hdrl + b"LIST" + struct.pack("<I", 4 + len(movi)) + b"movi" + movi
 322     with open(truncated, "wb") as dst:
 323         dst.write(b"RIFF" + struct.pack("<I", len(body)) + body)
 324     out.append(("film whose frames hold JPEG markers around padding", any("JPEG" in p for p in check_film(spec, truncated, cp_dir))))
 325     # Segments that chain but hold nothing: empty tables, a size-only frame header, padding for a scan (round 4, finding 1).
 326     hollow = (b"\xff\xd8\xff\xdb\x00\x02\xff\xc4\x00\x02\xff\xc0\x00\x07\x08" + struct.pack(">HH", HEIGHT, WIDTH)
 327               + b"\xff\xda\x00\x02" + bytes([0x55] * 1100) + b"\xff\xd9")
 328     write_film(truncated, hdrl, hollow)
 329     out.append(("film whose frames are hollow JPEG segments", any("JPEG" in p for p in check_film(spec, truncated, cp_dir))))
 330     # A JPEG that decodes, at half the run resolution.
 331     write_film(truncated, hdrl, fake_jpeg(WIDTH // 2, HEIGHT // 2))
 332     out.append(("film whose frames are JPEGs at half the run resolution", any("JPEG" in p for p in check_film(spec, truncated, cp_dir))))
 333     # A JPEG that decodes at the run resolution but whose scan is padding: no picture.
 334     write_film(truncated, hdrl, fake_jpeg(WIDTH, HEIGHT))
 335     out.append(("film whose frames decode but show no picture", any("JPEG" in p for p in check_film(spec, truncated, cp_dir))))
 336     return out
 337 
 338 
 339 def write_film(path, hdrl, payload):
 340     """An AVI of MIN_FRAMES copies of one frame payload; odd chunks are padded (RIFF rule)."""
 341     movi = b"".join(b"00dc" + struct.pack("<I", len(payload)) + payload + bytes(len(payload) & 1) for _ in range(MIN_FRAMES))
 342     body = b"AVI " + b"LIST" + struct.pack("<I", 4 + len(hdrl)) + b"hdrl" + hdrl + b"LIST" + struct.pack("<I", 4 + len(movi)) + b"movi" + movi
 343     with open(path, "wb") as dst:
 344         dst.write(b"RIFF" + struct.pack("<I", len(body)) + body)
 345 
 346 
 347 def fake_jpeg(width, height):
 348     """A baseline JPEG (tables, frame header, one scan of 1,100 padding bytes) that Godot decodes to a near-flat image; it
 349     shows the decoder check fails on size, and on content when the size is right."""
 350     dqt = b"\xff\xdb" + struct.pack(">H", 67) + b"\x00" + bytes([16] * 64)
 351     dht = b"\xff\xc4" + struct.pack(">H", 19) + b"\x00" + bytes(16)
 352     sof = b"\xff\xc0" + struct.pack(">HBHHB", 11, 8, height, width, 1) + b"\x01\x11\x00"
 353     sos = b"\xff\xda" + struct.pack(">HB", 8, 1) + b"\x01\x00\x00\x3f\x00"
 354     return b"\xff\xd8" + dqt + dht + sof + sos + bytes([0x55] * 1100) + b"\xff\xd9"
 355 
 356 
 357 def main():
 358     ap = argparse.ArgumentParser()
 359     ap.add_argument("--service-dir", default=r"D:\ug-wt-rw-service")
 360     ap.add_argument("--out", default=os.path.join(ROOT, "receipts", "L1"))
 361     ap.add_argument("run")
 362     a = ap.parse_args()
 363     a.out = os.path.abspath(os.path.expandvars(a.out))
 364     os.makedirs(a.out, exist_ok=True)
 365     run_file = os.path.abspath(a.run)
 366     name = os.path.splitext(os.path.basename(run_file))[0]
 367     with open(run_file, encoding="utf-8") as f:
 368         spec = json.load(f)
 369     summary = {"client_commit": rh.git_head(ROOT), "client_tree_clean": rh.tree_clean(ROOT),
 370                "service_commit": rh.git_head(a.service_dir), "service_tree_clean": rh.tree_clean(a.service_dir), "run": name,
 371                "film": {"fps": FPS, "resolution": f"{WIDTH}x{HEIGHT}", "note": "Movie Maker recording; record-keeping only, never a performance measure"}}
 372 
 373     proc, url = rh.start_service(a.service_dir, "test", 8788)
 374     try:
 375         record = os.path.join(a.out, f"{name}.record.json")
 376         if os.path.exists(record):
 377             os.remove(record)
 378         attempts_before = len(json.loads(rh.fetch_evidence(url))["attempts"])
 379         r, avi, cp_dir = run_client_filmed(run_file, record, url, a.out)
 380         evidence = os.path.join(a.out, f"{name}.service-evidence.json")
 381         with open(evidence, "wb") as f:
 382             f.write(rh.fetch_evidence(url))
 383     finally:
 384         rh.stop(proc)
 385 
 386     problems = (check_completion.check(run_file, record, evidence, r.returncode, attempts_before=attempts_before)
 387                 if os.path.exists(record) else ["no record written"])
 388     rec = json.load(open(record, encoding="utf-8")) if os.path.exists(record) else {}
 389     if not problems:
 390         problems += check_display(spec, rec)
 391     problems += check_film(spec, avi, cp_dir)
 392     # The film is kept on disk beside this summary, not in git (tens of MB); its hash and size bind it to this run.
 393     summary.update({"client_exit": r.returncode, "attempts_before": attempts_before, "problems": problems,
 394                     "avi_frames": avi_frames(avi) if os.path.isfile(avi) else None,
 395                     "avi_sha256": hashlib.sha256(open(avi, "rb").read()).hexdigest() if os.path.isfile(avi) else None,
 396                     "avi_bytes": os.path.getsize(avi) if os.path.isfile(avi) else None,
 397                     "checkpoints": {str(c.get("name")): os.path.join("checkpoints", f"{c.get('name')}.png") for c in spec.get("checkpoints", [])}})
 398     accepted = not problems
 399     print(("ACCEPTED " if accepted else "REJECTED ") + name, problems or "")
 400     # The whole client output is kept beside the summary, so a stalled run's RUN STEP, RUN BEAT and RUN WINDOW lines survive.
 401     with open(os.path.join(a.out, "client-output.txt"), "w", encoding="utf-8") as f:
 402         f.write(r.stdout + r.stderr)
 403     if r.returncode != 0:
 404         print("client output (tail):", (r.stdout + r.stderr)[-1500:])
 405         print("full client output:", os.path.join(a.out, "client-output.txt"))
 406 
 407     ok_controls = True
 408     if accepted:
 409         tmp = os.path.join(a.out, "control")
 410         shutil.rmtree(tmp, ignore_errors=True)
 411         os.makedirs(tmp)
 412         results = controls(spec, rec, avi, cp_dir, tmp)
 413         summary["controls"] = {label: behaved for label, behaved in results}
 414         for label, behaved in results:
 415             print(("PASS control: " if behaved else "FAIL control: ") + label)
 416             ok_controls &= behaved
 417         shutil.rmtree(tmp, ignore_errors=True)
 418     summary["verdict"] = "PASS" if accepted and ok_controls else "FAIL"
 419     with open(os.path.join(a.out, "level-run.json"), "w", encoding="utf-8") as f:
 420         json.dump(summary, f, indent=2)
 421     print("LEVEL RUN:", summary["verdict"])
 422     return 0 if summary["verdict"] == "PASS" else 1
 423 
 424 
 425 if __name__ == "__main__":
 426     sys.exit(main())

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$r4Line=0; Get-Content -LiteralPath '"'tools/run_level.py' | ForEach-Object { "'$r4Line++; if ($r4Line -ge 105 -and $r4Line -le 270) { '"'{0,4} {1}' -f "'$r4Line, $_ } }
$r4Line=0; Get-Content -LiteralPath '"'receipts/R4/l1-photo.record.json' | ForEach-Object { "'$r4Line++; if ($r4Line -le 35 -or $_ -match '"'\"display\"|\"equipment-close\"|\"storage-close\"') { '{0,4} {1}' -f "'$r4Line, $_ } }
git diff --name-status dbe0f00
git diff 089cd6d HEAD -- client tools .claude/done' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 481ms:
 105     try:
 106         r = subprocess.run([rh.GODOT, "--headless", "--path", rh.CLIENT, "--script", "res://harness/film_decode.gd", "--",
 107                             os.path.abspath(path), str(WIDTH), str(HEIGHT)], capture_output=True, text=True, timeout=300)
 108     except (OSError, subprocess.TimeoutExpired) as e:
 109         return 0, f"film decoder did not run: {type(e).__name__}"
 110     for line in r.stdout.splitlines():
 111         if line.startswith("{"):
 112             out = json.loads(line)
 113             bad = out.get("first_bad")
 114             return int(out.get("decoded", 0)), (f"frame {bad['index']} {bad['reason']}" if bad else None)
 115     return 0, f"film decoder printed no result (exit {r.returncode})"
 116 
 117 
 118 PNG_SIG = b"\x89PNG\r\n\x1a\n"
 119 PNG_CHANNELS = {0: 1, 2: 3, 3: 1, 4: 2, 6: 4}  # colour type -> samples per pixel
 120 
 121 
 122 def png_read(path):
 123     """(width, height, distinct colour count capped at MIN_COLOURS + 1) of an 8-bit non-interlaced PNG, read with the
 124     standard library only (the done gate runs this file without the user's site-packages, so no Pillow). Raises ValueError
 125     on anything that is not such a PNG. Counting stops as soon as more than MIN_COLOURS colours are seen."""
 126     with open(path, "rb") as f:
 127         data = f.read()
 128     if data[:8] != PNG_SIG:
 129         raise ValueError("not a PNG")
 130     pos, width, height, depth, ctype, interlace, idat = 8, 0, 0, 0, 0, 0, []
 131     while pos + 8 <= len(data):
 132         length, kind = struct.unpack(">I4s", data[pos:pos + 8])
 133         body = data[pos + 8:pos + 8 + length]
 134         if kind == b"IHDR":
 135             width, height, depth, ctype, _, _, interlace = struct.unpack(">IIBBBBB", body)
 136         elif kind == b"IDAT":
 137             idat.append(body)
 138         elif kind == b"IEND":
 139             break
 140         pos += 12 + length
 141     if depth != 8 or ctype not in PNG_CHANNELS or interlace != 0:
 142         raise ValueError(f"unsupported PNG (bit depth {depth}, colour type {ctype}, interlace {interlace})")
 143     bpp = PNG_CHANNELS[ctype]
 144     stride = width * bpp
 145     raw = zlib.decompress(b"".join(idat))
 146     if len(raw) != (stride + 1) * height:
 147         raise ValueError("PNG image data is truncated")
 148     prev = bytearray(stride)
 149     colours = set()
 150     for y in range(height):
 151         start = y * (stride + 1)
 152         ftype = raw[start]
 153         cur = bytearray(raw[start + 1:start + 1 + stride])
 154         if ftype == 1:
 155             for i in range(bpp, stride):
 156                 cur[i] = (cur[i] + cur[i - bpp]) & 0xFF
 157         elif ftype == 2:
 158             for i in range(stride):
 159                 cur[i] = (cur[i] + prev[i]) & 0xFF
 160         elif ftype == 3:
 161             for i in range(stride):
 162                 cur[i] = (cur[i] + ((cur[i - bpp] if i >= bpp else 0) + prev[i]) // 2) & 0xFF
 163         elif ftype == 4:
 164             for i in range(stride):
 165                 a = cur[i - bpp] if i >= bpp else 0
 166                 b = prev[i]
 167                 c = prev[i - bpp] if i >= bpp else 0
 168                 pa, pb, pc = abs(b - c), abs(a - c), abs(a + b - 2 * c)
 169                 pred = a if pa <= pb and pa <= pc else (b if pb <= pc else c)
 170                 cur[i] = (cur[i] + pred) & 0xFF
 171         elif ftype != 0:
 172             raise ValueError(f"PNG row {y} has unknown filter type {ftype}")
 173         if len(colours) <= MIN_COLOURS:
 174             colours.update(bytes(cur[i:i + bpp]) for i in range(0, stride, bpp))
 175         prev = cur
 176     return width, height, len(colours)
 177 
 178 
 179 def png_write_solid(path, width, height, rgb):
 180     """Writes a single-colour 8-bit RGB PNG (used by the controls; replaces Pillow's Image.new)."""
 181     def chunk(kind, body):
 182         return struct.pack(">I", len(body)) + kind + body + struct.pack(">I", zlib.crc32(kind + body) & 0xFFFFFFFF)
 183     row = b"\x00" + bytes(rgb) * width
 184     png = PNG_SIG + chunk(b"IHDR", struct.pack(">IIBBBBB", width, height, 8, 2, 0, 0, 0))
 185     png += chunk(b"IDAT", zlib.compress(row * height)) + chunk(b"IEND", b"")
 186     with open(path, "wb") as f:
 187         f.write(png)
 188 
 189 
 190 def png_check(path):
 191     """None if the frame is a real rendered frame at the run resolution; otherwise the reason."""
 192     if not os.path.isfile(path):
 193         return f"frame missing: {os.path.basename(path)}"
 194     try:
 195         width, height, colours = png_read(path)
 196     except (OSError, ValueError, zlib.error, struct.error) as e:
 197         return f"frame unreadable: {os.path.basename(path)} ({e})"
 198     if (width, height) != (WIDTH, HEIGHT):
 199         return f"frame {os.path.basename(path)} is {width}x{height}, expected {WIDTH}x{HEIGHT}"
 200     if colours <= MIN_COLOURS:
 201         return f"frame {os.path.basename(path)} is blank: {colours} distinct colours, a rendered frame has more than {MIN_COLOURS}"
 202     return None
 203 
 204 
 205 def expected_display(state):
 206     """What the HUD and area labels must show for a service state: every value from the state, NONE where the state holds none."""
 207     business = state.get("business") if isinstance(state.get("business"), dict) else None
 208     stats = {label: (str(int(business["stats"][key])) if business and isinstance(business.get("stats"), dict) and key in business["stats"] else NONE)
 209              for key, label in STATS.items()}
 210     a = business.get("address") if business and isinstance(business.get("address"), dict) else None
 211     labels = {}
 212     areas = state.get("homeBase", {}).get("areas", []) if isinstance(state.get("homeBase"), dict) else []
 213     for area_id in AREAS:
 214         labels[area_id] = next((str(x.get("label", "")) for x in areas if isinstance(x, dict) and x.get("id") == area_id), "")
 215     return {
 216         "nav": NAV,
 217         "stats": stats,
 218         "business_name": str(business["name"]) if business else NONE,
 219         "address": f"{a['line1']}, {a['suburb']} {a['region']} {a['postcode']}, {a['country']}" if a else NONE,
 220         "currency": str(business["currency"]) if business else NONE,
 221         "time_zone": str(business["timeZone"]) if business else NONE,
 222         "stage": str(state.get("stage", NONE)),
 223         "revision": str(int(state["revision"])) if "revision" in state else NONE,
 224         "area_labels": labels,
 225     }
 226 
 227 
 228 def check_display(spec, rec):
 229     """RUL-1: at every checkpoint the display equals the service state after that checkpoint's action."""
 230     problems = []
 231     display = rec.get("display")
 232     if not isinstance(display, dict):
 233         return ["record has no display snapshots"]
 234     for cp in spec.get("checkpoints", []):
 235         name = str(cp.get("name", ""))
 236         after = int(cp.get("after_action", 0))
 237         if name not in display:
 238             problems.append(f"checkpoint {name}: no display snapshot")
 239             continue
 240         want = expected_display(rec["states"][after])
 241         got = display[name]
 242         for key in want:
 243             if check_completion._norm(got.get(key)) != check_completion._norm(want[key]):
 244                 problems.append(f"checkpoint {name}: display {key} = {json.dumps(got.get(key))}, service holds {json.dumps(want[key])}")
 245         for key in got:
 246             if key not in want:
 247                 problems.append(f"checkpoint {name}: display shows {key}, which the service does not hold")
 248     return problems
 249 
 250 
 251 def check_film(spec, avi, cp_dir):
 252     problems = []
 253     frames = avi_frames(avi) if os.path.isfile(avi) else None
 254     if frames is None:
 255         problems.append("run.avi missing or not an AVI with a main header")
 256     elif frames[0] < MIN_FRAMES:
 257         problems.append(f"run.avi declares {frames[0]} frames, fewer than {MIN_FRAMES}")
 258     elif frames[1] != frames[0]:
 259         problems.append(f"run.avi declares {frames[0]} frames but holds {frames[1]} frame chunks")
 260     else:
 261         decoded, bad = film_decode(avi)
 262         if decoded != frames[1]:
 263             problems.append(f"run.avi holds {frames[1]} frame chunks but only {decoded} decode as a {WIDTH}x{HEIGHT} JPEG picture"
 264                             f" ({bad})")
 265     for cp in spec.get("checkpoints", []):
 266         problem = png_check(os.path.join(cp_dir, f"{cp.get('name', '')}.png"))
 267         if problem:
 268             problems.append(problem)
 269     return problems
 270 
   1 {
   2   "actions_run": 1,
   3   "assertions_passed": 6,
   4   "assertions_run": 6,
   5   "checkpoints_hit": [
   6     "wide",
   7     "office",
   8     "dispatch",
   9     "equipment-bay",
  10     "drying-storage",
  11     "vehicle-area",
  12     "equipment-close",
  13     "storage-close"
  14   ],
  15   "commands_sent": [
  16     {
  17       "address": {
  18         "country": "AU",
  19         "line1": "12 Fictional Road",
  20         "postcode": "4006",
  21         "region": "QLD",
  22         "suburb": "Fortitude Valley"
  23       },
  24       "expectedRevision": 0.0,
  25       "id": "photo-create",
  26       "name": "Fictional Restorers Pty Ltd",
  27       "type": "create-business"
  28     }
  29   ],
  30   "debug_build": true,
  31   "display": {
  32     "dispatch": {
  33       "address": "12 Fictional Road, Fortitude Valley QLD 4006, AU",
  34       "area_labels": {
  35         "dispatch": "Dispatch",
 119     "equipment-close": {
 177     "storage-close": {
M	.claude/done/ACTIVE.json
A	.claude/done/work/w_30d324a55062/contract.json
A	.claude/done/work/w_30d324a55062/lock.json
M	client/debug/run_executor.gd
A	client/harness/runs/l1-photo.json
M	client/levels/l1_home_base/home_base.gd
M	client/project.godot
M	docs/HANDOFF.md
A	docs/checks/R4-REVIEW-PROMPT.md
A	docs/research/IICRC-S500-facts.md
A	docs/research/IICRC-school-media.md
A	docs/research/competitor-scan.md
A	receipts/R4/checkpoints/dispatch.png
A	receipts/R4/checkpoints/drying-storage.png
A	receipts/R4/checkpoints/equipment-bay.png
A	receipts/R4/checkpoints/equipment-close.png
A	receipts/R4/checkpoints/office.png
A	receipts/R4/checkpoints/storage-close.png
A	receipts/R4/checkpoints/vehicle-area.png
A	receipts/R4/checkpoints/wide.png
A	receipts/R4/client-output.txt
A	receipts/R4/l1-photo.record.json
A	receipts/R4/l1-photo.service-evidence.json
A	receipts/R4/level-run.json
M	receipts/phase4/bench-selftest.json
M	receipts/phase4/control/run-harness.json
M	receipts/phase4/export-check.json
M	receipts/phase4/phase4-check.json
M	receipts/phase4/phase4-check.txt
M	receipts/phase4/run-harness.json
M	tools/run_level.py

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "& 'C:/Program Files/Python311/python.exe' -B -c \"import sys; sys.path.insert(0, 'tools'); import run_level; print('checker import OK'); import PIL; print('Pillow available')\"" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 369ms:
checker import OK
Pillow available

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$r4Check = @'"'
import sys, json, hashlib, struct, io
from pathlib import Path
from PIL import Image
sys.path.insert(0, 'tools')
import run_level as rl
root = Path('receipts/R4')
spec = json.loads(Path('client/harness/runs/l1-photo.json').read_text())
rec = json.loads((root / 'l1-photo.record.json').read_text())
ev = json.loads((root / 'l1-photo.service-evidence.json').read_text())
summary = json.loads((root / 'level-run.json').read_text())
print('COMPLETION', rl.check_completion.check('client/harness/runs/l1-photo.json', str(root / 'l1-photo.record.json'), str(root / 'l1-photo.service-evidence.json'), summary['client_exit'], attempts_before=summary['attempts_before']))
print('DISPLAY', rl.check_display(spec, rec))
print('SERVICE FINAL MATCH', rl.check_completion._norm(rec['final_state']) == rl.check_completion._norm(ev['state']))
print('RUN HASH MATCH', hashlib.sha256(Path('client/harness/runs/l1-photo.json').read_bytes()).hexdigest() == rec['run_file_sha256'])
print('PNG inventory match', {p.stem for p in (root / 'checkpoints').glob('*.png')} == {c['name'] for c in spec['checkpoints']})
for cp in spec['checkpoints']:
    p = root / 'checkpoints' / (cp['name'] + '.png')
    im = Image.open(p); im.load()
    print('PNG', cp['name'], im.size, 'checker=', rl.png_check(str(p)), 'sha=', hashlib.sha256(p.read_bytes()).hexdigest()[:12])
data = (root / 'run.avi').read_bytes()
print('FILM', rl.avi_frames(str(root / 'run.avi')), 'bytes_match=', len(data) == summary['avi_bytes'], 'sha_match=', hashlib.sha256(data).hexdigest() == summary['avi_sha256'])
frames=[]; pos=12
while pos + 8 <= len(data):
    tag,size=struct.unpack_from('<4sI', data, pos)
    if tag == b'LIST' and data[pos+8:pos+12] == b'movi':
        inner=pos+12; end=min(pos+8+size,len(data))
        while inner+8 <= end:
            sub,n=struct.unpack_from('<4sI',data,inner)
            if sub[2:4] in (b'dc',b'db'):
                im=Image.open(io.BytesIO(data[inner+8:inner+8+n])); im.load()
                assert im.size == (1920,1080), (len(frames), im.size)
                frames.append(im.size)
            inner+=8+n+(n&1)
    pos+=8+size+(size&1)
print('FILM independently decoded frames=', len(frames))
print('RECORDED CONTROLS', len(summary['controls']), 'all pass=', all(summary['controls'].values()))
'@
& 'C:/Program Files/Python311/python.exe' -B -c "'$r4Check' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 12673ms:
COMPLETION []
DISPLAY []
SERVICE FINAL MATCH True
RUN HASH MATCH True
PNG inventory match True
PNG wide (1920, 1080) checker= None sha= 5e86dbd9cf3d
PNG office (1920, 1080) checker= None sha= ae1780de00c2
PNG dispatch (1920, 1080) checker= None sha= f0008162d739
PNG equipment-bay (1920, 1080) checker= None sha= 5db50b853253
PNG drying-storage (1920, 1080) checker= None sha= da5c9ec9453b
PNG vehicle-area (1920, 1080) checker= None sha= b0591012fe5c
PNG equipment-close (1920, 1080) checker= None sha= 029d553b5631
PNG storage-close (1920, 1080) checker= None sha= e74bc3fdc3dc
FILM (428, 428) bytes_match= True sha_match= True
FILM independently decoded frames= 428
RECORDED CONTROLS 15 all pass= True

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "& 'C:/Program Files/Python311/python.exe' -B -c \"import json; from pathlib import Path; c=json.loads(Path('.claude/done/work/w_30d324a55062/contract.json').read_text()); print([(x['id'],repr(x['recipe']),[(i,ord(ch)) for i,ch in enumerate(x['recipe']) if ord(ch)<32]) for x in c['criteria'] if x['id'] in ('C5','C8')])\"
git rev-parse HEAD
git status --short" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 549ms:
[('C5', '\'"C:/Program Files/Python311/python.exe" tools/run_level.py client/harness/runs/l1-home-base.json --out %TEMP%\\\\rw-l1-verify\'', []), ('C8', '\'"C:/Program Files/Python311/python.exe" tools/run_level.py client/harness/runs/l1-photo.json --out %TEMP%\\rw-r4-verify\'', [(105, 13)])]
380497890d163cb5191307319aa47e2d815f19c1
?? receipts/R4/round1-codex.md

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$r4Line=0; Get-Content -LiteralPath '"'.claude/done/work/w_30d324a55062/contract.json' | ForEach-Object { "'$r4Line++; if ($r4Line -ge 54) { '"'{0,4} {1}' -f "'$r4Line, $_ } }
& '"'C:/Program Files/Python311/python.exe' -B -c \"import json, shlex; from pathlib import Path; c=json.loads(Path('.claude/done/work/w_30d324a55062/contract.json').read_text()); r=c['criteria'][-1]['recipe']; print('C8 shlex tokens:',shlex.split(r)); print('C8 escape codepoints:', [(ord(x)) for x in r[r.index('%TEMP%')+6:r.index('%TEMP%')+9]])\"" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 343ms:
  54       "recipe": "\"C:/Program Files/Python311/python.exe\" tools/check_kit.py --control",
  55       "timeout": 300
  56     },
  57     {
  58       "id": "C8",
  59       "text": "Filmed R4 photo run against the isolated test service: run file l1-photo.json creates the fictional business and is ACCEPTED by check_completion against the service attempt log; one checkpoint frame per named view (wide, office, dispatch, equipment-bay, drying-storage, vehicle-area, equipment-close, storage-close) exists at 1920x1080 and is not blank; every film frame decodes; the display snapshot equals the service state at every checkpoint; the film controls are each rejected",
  60       "recipe": "\"C:/Program Files/Python311/python.exe\" tools/run_level.py client/harness/runs/l1-photo.json --out %TEMP%\rw-r4-verify",
  61       "timeout": 600
  62     }
  63   ]
  64 }
C8 shlex tokens: ['C:/Program Files/Python311/python.exe', 'tools/run_level.py', 'client/harness/runs/l1-photo.json', '--out', '%TEMP%', 'w-r4-verify']
C8 escape codepoints: [13, 119, 45]

codex
The read-only checks pass: all eight PNGs are distinct 1920�-1080 images, every display snapshot matches the service state, and all 428 film frames decode. I also found a third blocker: C8�?Ts output-path string decodes `\r` as a carriage return instead of a Windows path separator. I�?Tm finishing the report with those three defects and the remaining evidence limits.
codex
Read-only review completed. I opened all 11 requested PNGs, recomputed completion and display checks, verified the film hash, and independently decoded all 428 film frames. No files were changed. Three blocking findings remain.

1. **BLOCKING �?" Storage close-up is outside the room.** Input: select `storage-close`. Expected: a camera at standing eye height inside drying storage. Actual: [home_base.gd:55](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/levels/l1_home_base/home_base.gd:55>) places it at `(5.1, 1.6, 7.2)`, while drying storage occupies `z=4..6` (lines 20�?"26). The PNG confirms an exterior view through the doorway, with walls obstructing the equipment. The equipment close-up satisfies the interior-position requirement. Move the storage camera inside and replace its evidence.

2. **BLOCKING �?" Automatic restore affects non-movie runs.** Input: minimise a windowed debug scripted run started without `--write-movie`. Expected: the Movie Maker fix leaves ordinary runs unchanged. Actual: [run_executor.gd:43](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/debug/run_executor.gd:43>) restores every non-headless minimised window. It lacks the movie-path guard used by `_to_background()`. This is established by control-flow inspection; I did not reproduce it interactively. Add the same guard.

3. **BLOCKING �?" C8�?Ts verification recipe contains a carriage return.** Input: JSON-decode C8�?Ts command in [contract.json:60](<C:/Users/Disaster Recovery 4/restoration-world-r0/.claude/done/work/w_30d324a55062/contract.json:60>). Expected: the output argument `%TEMP%\rw-r4-verify`. Actual: the single JSON `\r` becomes U+000D. Read-only validation confirmed it; `shlex.split()` produces separate `%TEMP%` and `w-r4-verify` arguments, which the run parser would reject. Escape the backslash and verify the corrected contract. This identifies a malformed current recipe, without establishing what happened during historical verification.

4. **NOTE �?" Photo inventory and service parity pass.** Input: the retained `l1-photo` run. Expected: eight named checkpoint images at 1920�-1080, with displayed values equal to service state. Actual: all eight images exist, are distinct and nonblank, and match the requested names. Completion and display checks returned no problems; final state matches service evidence. See [l1-photo.json:19](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/runs/l1-photo.json:19>) and [run_level.py:228](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/run_level.py:228>). Camera placement remains defective as finding 1 describes.

5. **NOTE �?" Changes otherwise stay within the declared scope.** Input: compare against `dbe0f00`. Expected: camera poses, photo run, contract metadata, harness fix, documentation and receipts only. Actual: the diff contains those categories; no rule, HUD, mesh, material or lighting change was found. The retained receipt reports the unchanged service commit `b21b932255ce41049cf503cf0b06f58804323dae`. The `.movie` setting at [project.godot:20](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/project.godot:20>) is movie-specific; finding 2 concerns the separate script logic. Phase 4�?Ts export receipt reports the executor excluded from the player.

6. **NOTE �?" Minimisation diagnosis is supported by reported controls.** Input: the stalled runs described in [HANDOFF.md:12](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/HANDOFF.md:12>). Expected: advancing process frames, stopped drawing, and a minimised window. Actual: HANDOFF reports those observations and a failing/passing forced-minimise control. The retained successful trace independently shows `can_draw=true`, `focused=false`, `no_focus=true` and position `(5320, 0)` at [client-output.txt:16](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/R4/client-output.txt:16>). The raw failing control trace is absent from the supplied evidence.

7. **NOTE �?" Other drawing failures can still suspend capture.** Input: drawing stops for a reason other than minimisation, or restoration fails. Expected: bounded failure. Actual: [run_executor.gd:222](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/debug/run_executor.gd:222>) still awaits `frame_post_draw` without a deadline. The wrapper�?Ts existing 180-second timeout stops and rejects the client. Additional windows are not covered by the main-window restore. This is an inherited limitation, with no evidence that the retained film was captured incorrectly.

8. **NOTE �?" Pixel correctness requires manual review.** Input: substitute one valid wide-view PNG for every named checkpoint while retaining the original display records. Expected: a check proving named views rejects the substitution. Actual: [run_level.py:265](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/run_level.py:265>) checks image validity, dimensions and colour diversity; service parity checks separate JSON snapshots. Inspection establishes this acceptance gap; I did not execute the substitution.

9. **NOTE �?" Background behaviour is demonstrated after startup.** Input: the retained movie run. Expected: drawable, off-screen and unfocused. Actual: the trace supports all three. However, [run_executor.gd:28](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/debug/run_executor.gd:28>) moves the window after creation, and periodic logs cannot exclude a startup appearance or later display-layout change. No focus interruption was demonstrated in the supplied run.

10. **NOTE �?" Diagnostics preserve acceptance and orderly shutdown.** Input: `_run()` returns success or failure. Expected: diagnostics do not change acceptance and the heartbeat stops before quit. Actual: [run_executor.gd:32](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/debug/run_executor.gd:32>) stops and joins the thread before quitting. [run_level.py:398](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/run_level.py:398>) computes acceptance before writing client output; it does not parse diagnostic lines.

11. **NOTE �?" Realism issues remain visible.** Input: inspect the eight views against the plan�?Ts photographic goal at [REALISM-GROWTH-PLAN.md:23](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/REALISM-GROWTH-PLAN.md:23>). Expected: a recognisable working restoration yard. Actual: repeating floor rings dominate both close-ups; equipment has uniform paint and solid-looking inlets; office and dispatch lack furnishings; vehicle-area contains no vehicle; wide and vehicle-area end in grey surroundings. Wide hides most equipment, drying-storage mainly shows walls and doorway, and office crops the neighbouring storage label. These are follow-up observations beyond the three blockers.

12. **NOTE �?" Research remains separate from game content.** Input: inspect the research documents and game evidence. Expected: factual summaries with references, no extended copied standard text or unapproved imported content. Actual: [IICRC-S500-facts.md:6](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/research/IICRC-S500-facts.md:6>) presents summaries, numerical facts and section references; no extended quotation was apparent. Exact textual independence could not be verified without the original standard. Media documents contain links. No added downloaded asset, credential, real person or real business appears in the inspected game evidence. Spending cannot be independently established from these files.

VERDICT: BLOCKED
REVIEWED-HEAD: 380497890d163cb5191307319aa47e2d815f19c1
tokens used
113,880
Read-only review completed. I opened all 11 requested PNGs, recomputed completion and display checks, verified the film hash, and independently decoded all 428 film frames. No files were changed. Three blocking findings remain.

1. **BLOCKING �?" Storage close-up is outside the room.** Input: select `storage-close`. Expected: a camera at standing eye height inside drying storage. Actual: [home_base.gd:55](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/levels/l1_home_base/home_base.gd:55>) places it at `(5.1, 1.6, 7.2)`, while drying storage occupies `z=4..6` (lines 20�?"26). The PNG confirms an exterior view through the doorway, with walls obstructing the equipment. The equipment close-up satisfies the interior-position requirement. Move the storage camera inside and replace its evidence.

2. **BLOCKING �?" Automatic restore affects non-movie runs.** Input: minimise a windowed debug scripted run started without `--write-movie`. Expected: the Movie Maker fix leaves ordinary runs unchanged. Actual: [run_executor.gd:43](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/debug/run_executor.gd:43>) restores every non-headless minimised window. It lacks the movie-path guard used by `_to_background()`. This is established by control-flow inspection; I did not reproduce it interactively. Add the same guard.

3. **BLOCKING �?" C8�?Ts verification recipe contains a carriage return.** Input: JSON-decode C8�?Ts command in [contract.json:60](<C:/Users/Disaster Recovery 4/restoration-world-r0/.claude/done/work/w_30d324a55062/contract.json:60>). Expected: the output argument `%TEMP%\rw-r4-verify`. Actual: the single JSON `\r` becomes U+000D. Read-only validation confirmed it; `shlex.split()` produces separate `%TEMP%` and `w-r4-verify` arguments, which the run parser would reject. Escape the backslash and verify the corrected contract. This identifies a malformed current recipe, without establishing what happened during historical verification.

4. **NOTE �?" Photo inventory and service parity pass.** Input: the retained `l1-photo` run. Expected: eight named checkpoint images at 1920�-1080, with displayed values equal to service state. Actual: all eight images exist, are distinct and nonblank, and match the requested names. Completion and display checks returned no problems; final state matches service evidence. See [l1-photo.json:19](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/runs/l1-photo.json:19>) and [run_level.py:228](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/run_level.py:228>). Camera placement remains defective as finding 1 describes.

5. **NOTE �?" Changes otherwise stay within the declared scope.** Input: compare against `dbe0f00`. Expected: camera poses, photo run, contract metadata, harness fix, documentation and receipts only. Actual: the diff contains those categories; no rule, HUD, mesh, material or lighting change was found. The retained receipt reports the unchanged service commit `b21b932255ce41049cf503cf0b06f58804323dae`. The `.movie` setting at [project.godot:20](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/project.godot:20>) is movie-specific; finding 2 concerns the separate script logic. Phase 4�?Ts export receipt reports the executor excluded from the player.

6. **NOTE �?" Minimisation diagnosis is supported by reported controls.** Input: the stalled runs described in [HANDOFF.md:12](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/HANDOFF.md:12>). Expected: advancing process frames, stopped drawing, and a minimised window. Actual: HANDOFF reports those observations and a failing/passing forced-minimise control. The retained successful trace independently shows `can_draw=true`, `focused=false`, `no_focus=true` and position `(5320, 0)` at [client-output.txt:16](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/R4/client-output.txt:16>). The raw failing control trace is absent from the supplied evidence.

7. **NOTE �?" Other drawing failures can still suspend capture.** Input: drawing stops for a reason other than minimisation, or restoration fails. Expected: bounded failure. Actual: [run_executor.gd:222](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/debug/run_executor.gd:222>) still awaits `frame_post_draw` without a deadline. The wrapper�?Ts existing 180-second timeout stops and rejects the client. Additional windows are not covered by the main-window restore. This is an inherited limitation, with no evidence that the retained film was captured incorrectly.

8. **NOTE �?" Pixel correctness requires manual review.** Input: substitute one valid wide-view PNG for every named checkpoint while retaining the original display records. Expected: a check proving named views rejects the substitution. Actual: [run_level.py:265](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/run_level.py:265>) checks image validity, dimensions and colour diversity; service parity checks separate JSON snapshots. Inspection establishes this acceptance gap; I did not execute the substitution.

9. **NOTE �?" Background behaviour is demonstrated after startup.** Input: the retained movie run. Expected: drawable, off-screen and unfocused. Actual: the trace supports all three. However, [run_executor.gd:28](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/debug/run_executor.gd:28>) moves the window after creation, and periodic logs cannot exclude a startup appearance or later display-layout change. No focus interruption was demonstrated in the supplied run.

10. **NOTE �?" Diagnostics preserve acceptance and orderly shutdown.** Input: `_run()` returns success or failure. Expected: diagnostics do not change acceptance and the heartbeat stops before quit. Actual: [run_executor.gd:32](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/debug/run_executor.gd:32>) stops and joins the thread before quitting. [run_level.py:398](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/run_level.py:398>) computes acceptance before writing client output; it does not parse diagnostic lines.

11. **NOTE �?" Realism issues remain visible.** Input: inspect the eight views against the plan�?Ts photographic goal at [REALISM-GROWTH-PLAN.md:23](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/REALISM-GROWTH-PLAN.md:23>). Expected: a recognisable working restoration yard. Actual: repeating floor rings dominate both close-ups; equipment has uniform paint and solid-looking inlets; office and dispatch lack furnishings; vehicle-area contains no vehicle; wide and vehicle-area end in grey surroundings. Wide hides most equipment, drying-storage mainly shows walls and doorway, and office crops the neighbouring storage label. These are follow-up observations beyond the three blockers.

12. **NOTE �?" Research remains separate from game content.** Input: inspect the research documents and game evidence. Expected: factual summaries with references, no extended copied standard text or unapproved imported content. Actual: [IICRC-S500-facts.md:6](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/research/IICRC-S500-facts.md:6>) presents summaries, numerical facts and section references; no extended quotation was apparent. Exact textual independence could not be verified without the original standard. Media documents contain links. No added downloaded asset, credential, real person or real business appears in the inspected game evidence. Spending cannot be independently established from these files.

VERDICT: BLOCKED
REVIEWED-HEAD: 380497890d163cb5191307319aa47e2d815f19c1

REVIEWED-HEAD: 380497890d163cb5191307319aa47e2d815f19c1
{
  "client_commit": "5770ce75b3119d7f2f8873098a0c2e62bb0e9c41",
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
  "avi_sha256": "d71c434389e35fbdd5c78d3df1f095ca63a7055e95e54ae8d17c1f9361b8bf1f",
  "avi_bytes": 57634098,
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

codex
All eight R4 views show their named areas, and the revised storage close-up is visibly inside the room. The records also match the service state at every checkpoint. I’m checking the remaining stall and focus limits, and the research documents.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$i=0; Get-Content -LiteralPath '"'docs/research/IICRC-school-media.md' | ForEach-Object { "'$i++; "${i}: $_" }; $i=0; Get-Content -LiteralPath '"'docs/research/competitor-scan.md' | ForEach-Object { "'$i++; "${i}: $_" }' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$i=0; Get-Content -LiteralPath '"'client/debug/run_executor.gd' | ForEach-Object { "'$i++; "${i}: $_" }; $i=0; Get-Content -LiteralPath '"'tools/run_level.py' | ForEach-Object { "'$i++; if ($i -ge 220) { "${i}: $_" } }; Get-Content -LiteralPath '"'receipts/R4/client-output.txt'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 447ms:
1: # IICRC school training media: links for visual reference
2: 
3: Found 12 Oct 2026 with the Playwright browser. Links only. Nothing was downloaded.
4: These videos belong to their owners. Use them to look at equipment, room layout and real job setups.
5: Do not copy frames, logos or footage into the game without the owner's written permission.
6: 
7: View counts and ages are what YouTube showed on 12 Oct 2026.
8: 
9: ## 1. Where the school list comes from
10: 
11: The IICRC "Approved Schools" page lists about 100 schools: https://iicrc.org/iicrcapprovedschools/
12: Course search: https://iicrccert.org/index.php
13: 
14: Schools on that list outside the USA (judged from the name; not checked one by one):
15: - NZ Institute of Cleaning Science (New Zealand)
16: - National Flood School (UK): https://nationalfloodschool.co.uk/
17: - The Restoration Academy UK Limited (UK)
18: - Indoor Air Management Canada (Canada)
19: - Japan Carpet (Japan)
20: - Coach 8 (Australia; confirmed by its video titles below)
21: 
22: I did not find an Australian school name other than Coach 8 on that page. I did not open each school's own page.
23: 
24: ## 2. Best for layout: training flood houses
25: 
26: A flood house is a building that a school floods on purpose so students can dry it. It is the closest match to our game's job sites.
27: 
28: | Video | School | Country | What it shows | Link |
29: |---|---|---|---|---|
30: | IICRC-Approved Australian ASD House (Flood House) | Coach8 | Australia | The training house used for drying classes | https://www.youtube.com/watch?v=0neU4ZEKSmQ |
31: | Construction of the Coach8 IICRC-Approved ASD House | Coach8 | Australia | How the house was built: wall and floor assemblies | https://www.youtube.com/watch?v=ng-MB8ZAMbA |
32: | What Is Included In The Reets Drying Flood House Tour? | Reets Drying Academy | USA | Walk-through of a flood house | https://www.youtube.com/watch?v=heeD9n7_qU4 |
33: | POV: Applied Structural Drying with RTI | Restoration Technical Institute | USA | First-person view of an ASD (Applied Structural Drying) class | https://www.youtube.com/watch?v=XMpZ-8ZsSW8 |
34: | IICRC Applied Structural Drying Course (ASD) | Restoration Technical Institute | USA | Course overview; 587k views | https://www.youtube.com/watch?v=uUtgdkLBQvg |
35: | IICRC Applied Structural Drying | National Flood School | UK | ASD class, 12 years old | https://www.youtube.com/watch?v=CSrwzSdn7EU |
36: | Day 3, 3 Day Water Structural Drying and Mould Remediation Course (Perth) | Australian Cleaning & Restoration Academy | Australia | Recent class day, 2 weeks old. Not on the IICRC list I read; status not checked | https://www.youtube.com/watch?v=QGtJPC1kRCo |
37: 
38: ## 3. Best for equipment placement
39: 
40: | Video | Source | What it shows | Link |
41: |---|---|---|---|
42: | How to Optimize Air Mover Usage | Reets Drying Academy | Air mover placement | https://www.youtube.com/watch?v=XbNj82iM4Ts |
43: | Balanced Drying Environment - Dehumidifiers & Air Movers | Learn To Restore (on IICRC list as LearnToRestore.com) | Matching dehumidifiers to air movers | https://www.youtube.com/watch?v=7O2ss4BC6D8 |
44: | Water mitigation and drying system setup | Abbotts Cleanup & Restoration (a contractor, not a school) | Real job setup | https://www.youtube.com/watch?v=09WuUZpkhaE |
45: | Water Drying equipment 101 | Service Team of Professionals, Spokane (contractor) | Equipment basics | https://www.youtube.com/watch?v=qvJzEKv_ny0 |
46: | The Water Damage Mitigation Process Step by Step | PuroClean franchise (PuroClean Academy is on the list) | Job steps on a real site | https://www.youtube.com/watch?v=HHLnyMyxcpQ |
47: 
48: ## 4. Best for course content (Category, Class, the standard)
49: 
50: | Video | Source | Link |
51: |---|---|---|
52: | WRT: Water Damage Restoration Technician | TheIICRC (official) | https://www.youtube.com/watch?v=VpVrvJtEUTY |
53: | ANSI/IICRC S500: 2021 Edition | TheIICRC (official) | https://www.youtube.com/watch?v=bcid0F9jRTI |
54: | Reviewing the S500 2021 Standard, 5th Edition | Coach8 (Australia) | https://www.youtube.com/watch?v=7gZTdFWoHgs |
55: | Master Water Damage Categories in 60 Minutes | Learn To Restore | https://www.youtube.com/watch?v=zalXSeQtMuA |
56: | Classes of Water Damage | Learn To Restore | https://www.youtube.com/watch?v=cB51RWus3bE |
57: | WRT Showcase | Corestone Training | https://www.youtube.com/watch?v=kSKNlxop3aI |
58: | IICRC Water Restoration Technician Course (WRT) | Restoration Technical Institute | https://www.youtube.com/watch?v=Av8zZ8_5fTU |
59: | IICRC WRT Course 7-9 Oct 2024 | Cleaning Systems Ltd (country not checked) | https://www.youtube.com/watch?v=KeC5s4MpmjY |
60: 
61: ## 5. Not done yet
62: 
63: - I have not watched any of these videos. The "what it shows" column comes from the titles only.
64: - No image search yet (school photo galleries, equipment makers' spec photos).
65: - Japan, Canada and New Zealand schools: no videos found yet in these three searches.
1: # Competitor and package research for Restoration World (12 Oct 2026)
2: 
3: Read-only. Nothing cloned, downloaded, installed or run from the internet. Web and GitHub content treated as data. No page or file tried to instruct me.
4: 
5: Tools actually used: `gh api` / `gh search` (read-only), Exa search (mcp__exa__web_search_exa), the Firecrawl CLI (`firecrawl search`, v1.12.2, authenticated). ToolSearch found NO Firecrawl MCP tool; the CLI exists on this PC at /c/nvm/nodejs/firecrawl and worked for 4 searches only (no scrapes/crawls).
6: 
7: ## 1. https://github.com/morluto/rea
8: 
9: What it is: "Reverse engineer anything with agents": an MCP server and CLI (npm package `rea-agents`) that lets an AI agent inspect native binaries (via Hopper/Ghidra/IDA), JavaScript/Electron apps, .NET assemblies, Android APKs, websites, network captures, firmware. Source: https://github.com/morluto/rea and README via `gh api repos/morluto/rea/readme`.
10: 
11: Facts (gh api repos/morluto/rea, 12 Oct 2026):
12: - Licence: MIT License, "Copyright (c) 2026 morluto" (LICENSE file head read via gh api repos/morluto/rea/contents/LICENSE). SPDX mit.
13: - Stars 102,322; forks 22,452; created 2026-04-14; last push 2026-10-11T23:01Z; latest release rea-agents-6.4.0 (2026-10-11); not archived; TypeScript. Homepage https://rea.tools. The fork-to-star ratio is unusually high; I could not explain it.
14: - Repo has `third_party/` and `licenses/` directories (wabt, pwntools, unblob, binwalk, jadx-headless-mcp, evmole, wakaru, ghidra-nativeaot, pwndbg...). I listed names only and did NOT read those licences. The MIT grant covers rea's own code; bundled components carry their own terms.
15: 
16: Is reuse allowed: rea's own code, yes (MIT: use, modify, distribute with the notice). That says nothing about the programs rea analyses. It is not a package source and not a list of competitor packages. It does not "pull" competitor software.
17: 
18: Could it help us:
19: - It would only help to reverse-engineer apps (competitor apps, or our own Godot export). README pitch: "See a feature you like. Understand how it works, down to the binary level" and "build a version for your project". Doing that to Encircle, Albi, XactRestore, DryTrack Pro etc. runs against their terms and copyright; I found no licence from any of them allowing it. I did not read their EULAs.
20: - `npx rea-agents setup` rewrites the agent's MCP and instruction config (README says it backs up and asks approval). That is a config change and a supply-chain dependency, founder-only under our rules.
21: - Recommendation R: do not use rea on competitors. Everything below comes from public marketing pages, which is enough to scope features. If the founder still wants it, that is a legal and direction decision (D-rea), not a technical one.
22: 
23: ## 2. Competitors
24: 
25: Our product: a Godot game that teaches S500 drying decisions with a rules service. Direct competitors (a game that simulates drying decisions and consequences) were not found. What exists falls into four groups. Confidence on "none found" is limited to about 8 searches (Exa x4, Firecrawl x4).
26: 
27: ### 2a. Training products
28: 
29: | Name | URL | What it does | Platform | Price shown | Worth learning from |
30: |---|---|---|---|---|---|
31: | Zack Academy / RestoreTech 360 WRT online | https://www.zackacademy.com/class/cleaning-restoration-water-damage/iicrc-continuing-education---wrt---online-anytime---restoretech-360 | IICRC CE course, 14 CE credits, about 12 h, 360 VR camera footage and "3D explorable modules" replaying real mitigation scenarios, 100-question exam | Phone, tablet, computer | $350 | Closest to a simulation: explorable real jobs. Passive (footage), no consequences engine |
32: | IRI Water Restoration Specialist | https://iriedu.com/water-restoration-certification.html | Online certification, 8 modules, AI tutor "Hope" (12 languages, voice), photo analysis, job-site exercises (DryIQ, AWA, daily job log), moisture map and daily-log tools bundled, proctored exam | Web | $299 (was $399), 30-40 h | AI tutor that explains wrong answers; drying-log tool bundled with the course. Vendor claims, unverified |
33: | Quinn (meetquinn.ai) | https://meetquinn.ai/industries/restoration | Gamified mobile micro-learning and AI roleplay built from a company's own docs; tap-through simulations | Mobile/web | not shown | Company-content-to-lesson pipeline; roleplay with homeowner |
34: | Accuserve Flood House | https://www.accuserve.com/flood-house-training | Physical house flooded with 1,500+ gallons, sealed 36 h at 85 F; IICRC WRT/ASD/AMRT | In person, virtual courses | not shown | The scenario shape: flood, seal, dry, read; what the game should imitate |
35: | Restoration Technical Institute (Lever360) | https://www.lever360.com/lv/rti/iicrcclass/wrt | 3-day WRT in a live flood house; IICRC exam fee $80 separate | In person | not shown on page | Course outline: Cat 1-3, Class 1-4, pin/pinless/thermal meters, dry standard, initial dry plan |
36: | Coach8, Corestone, ACRA (Australia) | https://www.coach8.com.au/water-damage-restoration-technician-wrt/ ; https://corestonetraining.com.au/product/water-damage-restoration-wrt/ ; https://cleaningrestorationacademy.com.au/news/water-damage-restoration-training-for-business-growth | IICRC WRT in Australia, 3-day hands-on (Corestone) | In person, livestream | not read | Local curriculum; dry standard vs dry goal, air mover and dehu count topics |
37: | CARSI | https://carsi.com.au/ | Online CEC platform for Australian restoration pros | Web | not read | Appeared in a search result; I did not open it |
38: | Polygon Group UK water training facility | https://www.polygongroup.com/case-studies/training-facility-for-water-damage/ | Physical simulation facility | In person | not shown | Same flood-house idea |
39: 
40: Not restoration, but VR fire-safety trainers exist (https://pro-xr.com/en_us/fast-xr-fire-training-simulator-ar-vr/ FAST XR, Meta Quest 3, scenario editor, debrief, 12-month licence bundle; https://www.e-xtinguisher.com/en/ 58+ scenarios). Pattern worth copying: scenario editor plus end-of-scenario debrief. Prices not shown.
41: 
42: Unreliable: https://garanord.md/future-trends-how-vr-will-shape-the-restoration-industry/ names "SimuRestore", "RestorationVR360", "CT7 Academy VR courses" and statistics with no sources. Reads like SEO filler. I did not verify any of those products exist. Ignore.
43: 
44: ### 2b. Job software that a training game would imitate
45: 
46: | Name | URL | Features | Price shown |
47: |---|---|---|---|
48: | Encircle (Hydro, Scope) | https://www.getencircle.com/solutions/water-mitigation/ | S500 checklist; moisture maps; auto dew point and vapour pressure; alerts when drying conditions are not met or a chamber stalls; air mover and dehu calculator per S500 and chamber conditions; photo-of-meter OCR reading capture; multi-user sync; defensible report with moisture maps, psychrometric readings, equipment calcs | $285/mo billed monthly, unlimited users, priced by jobs per year (https://www.getencircle.com/pricing/); third-party listing: $270/455/650 per month for 200/400/600 jobs (https://www.softwareadvice.com/field-service/encircle-profile/) |
49: | Albi / DryBook 2.0 | https://albiware.com/features/job-management/drybook-field-service-software/ | Dry plan, building schematic, scan equipment, moisture points, daily readings, dehu readings, charts, e-signature, report | Base seat $60/mo, Pro $100/mo, $6,000/yr minimum (https://albiware.com/albi-pricing/) |
50: | XactRestore / Restoration Manager (Verisk) | https://www.verisk.com/products/xactrestore/ | Moisture readings per room, equipment tracking, field reports, 11,000+ price items, Xactimate integration, AI estimator | Two tiers, 7-day trial; amounts not shown |
51: | DryTrack Pro | https://drytrackpro.com/ | Sketch rooms (LiDAR on iOS), moisture and ambient readings with GPP, equipment per room, drying trend chart per room, gaps flagged, PDF reports (daily, closure, adjuster summary) | not shown |
52: | MICA, PSA, DASH, DocuSketch, Contractor+ | https://contractorplus.app/blog/9-best-restoration-contractor-software-platforms-in-2026 | Named in a vendor blog (Contractor+ is itself a competitor, so biased): MICA moisture tracking, PSA equipment utilisation | not shown |
53: | Mitigate, RestorFX, DryWorksPro | https://gitnux.org/best/moisture-mapping-software/ | Listicle; the same page ranks OpenFOAM and COMSOL as "moisture mapping software", so treat it as low quality | not shown |
54: | Learn To Restore calculators | https://learntorestore.com/psycrometric-calculator/ | Psychrometric and dehumidifier calculator (GPP etc.) | not read |
55: 
56: ### 2c. Consumer cleaning/flood games (what players compare feel to)
57: 
58: DrainSim (https://store.steampowered.com/app/2963800/DrainSim/, flood water physics, tools, Early Access, 92% positive of 1,786), Emergency Cleanup Co. (https://store.steampowered.com/app/2413190/Emergency_Cleanup_Co/), PowerWash-style cleaners. They are satisfying tool loops with no restoration science. Our edge is rules-correct consequence; their lesson is tactile tool feedback and visible progress.
59: 
60: ### 2d. Free reference we already have
61: docs/research/IICRC-school-media.md lists flood-house and equipment-placement videos (links only). Coach8's Australian ASD flood house video is the best layout reference.
62: 
63: ## 3. Packages usable in Godot 4 (not downloaded)
64: 
65: | Package | URL | Licence (as read) | Last push | Use for |
66: |---|---|---|---|---|
67: | Poly Haven (HDRIs, textures, models) | https://polyhaven.com/license | CC0. API free incl. commercial; ask: make it clear to users assets came from Poly Haven if you use the live API (https://polyhaven.com/our-api) | live | R3 floor/wall textures, HDRI, van and prop models (needs D1) |
68: | ambientCG | https://ambientcg.com/ | CC0 (stated on page) | live | Backup texture source for wear, stains |
69: | psychrolib | https://github.com/psychrometrics/psychrolib | MIT (gh api) | 2023-01-06 | Psychrometric functions in C, JS, Python etc. Old but small; formulas are standard ASHRAE and could be written in TS with our own tests instead. Check JS file/package before depending |
70: | psychrochart | https://github.com/azogue/psychrochart | MIT | 2026-10-05 | Python chart generation; reference only for the chart, service is TypeScript |
71: | TokisanGames/Terrain3D | https://github.com/TokisanGames/Terrain3D | MIT | 2026-10-07 | Only if we need real ground beyond the yard (the grey void); likely overkill |
72: | HungryProton/scatter (ProtonScatter) | https://github.com/HungryProton/scatter | MIT | 2026-09-27 | Scatter props (pallets, cones, debris) in yard |
73: | TokisanGames/Sky3D | https://github.com/TokisanGames/Sky3D | gh reports NOASSERTION; a LICENSE.txt exists but I did not read it | 2026-05-19 | Day/night and sky; we already use Godot's physical sky, so low need |
74: | Master-J/DecalCo | https://github.com/Master-J/DecalCo | MIT | 2021 | Stale; Godot 4 has a built-in Decal node, so skip |
75: | antzGames/Godot-Compatibility-Decal-Node | https://github.com/antzGames/Godot-Compatibility-Decal-Node | MIT | 2026-08-28 | Only for Compatibility renderer; we use Forward+, skip |
76: | maantho/gpu-texture-painter | https://github.com/maantho/gpu-texture-painter | MIT | 2026-10-08 | Runtime painting onto meshes: a way to paint wet patches and moisture reading overlays on walls/floors |
77: | Foyezes/Godot-Material-Layers | https://github.com/Foyezes/Godot-Material-Layers | MIT | 2026-09-01 | Layer wear/grime/wet over base materials (R3) |
78: | kS222138/TCA_Weather_System | https://github.com/kS222138/TCA_Weather_System | MIT | 2026-04-24 | Has a wetness_effect.gdshader and drying-over-time wetness; read for technique, 30 stars, young project |
79: | Lexpartizan/Godot_rain_shader | https://github.com/Lexpartizan/Godot_rain_shader | MIT | 2023 | Wetness/puddle shader reference |
80: | Chrisknyfe/boujie_water_shader | https://github.com/Chrisknyfe/boujie_water_shader | MIT | 2026-04-16 | Standing water surface for flooded rooms (L2) |
81: | Saturn Water (OrdinaryCicada) | https://oddpotatodev.itch.io/godot-water | CC0 per page; Free and Pro tiers (Pro paid, price not read) | n/a | Finite water volumes (flooded room) - the Free tier fits; Forward+ |
82: | Pixel Weather Kit | https://bubbabba.itch.io/pixel-weather-kit | custom: may use commercially, may not resell the kit; AI-assisted per page | 11 h before search | Wetness shader global idea only; custom licence, skip |
83: 
84: Not checked: Godot's own licence (not reopened here), whether any addon works unchanged on Godot 4.7.2, and any addon's code quality.
85: 
86: ## 4. Gap analysis
87: 
88: What we have: L1 home base, real-size Blender equipment, physical sky, filmed checks, rules service in TypeScript, S500 facts in our own words. What we lack, from the table above: every competitor feature below sits in the L2 drying scenario, which does not exist yet.
89: 
90: Ranked by learner value then effort (E = effort: S small, M medium, L large). "Decision" = founder input needed.
91: 
92: | # | Enhancement | Seen in | Plan step | E | Decision |
93: |---|---|---|---|---|---|
94: | 1 | Daily visit loop: place moisture points on a floor plan, take readings each day, see a drying chart per point against dry standard and drying goal | Encircle Hydro, DryBook 2.0, DryTrack Pro | L2 | M | none (service rule + UI) |
95: | 2 | Psychrometrics in the service: temperature, RH, dew point, GPP, vapour pressure; reading ambient per day | Encircle, DryTrack Pro | L2 | S | npm dependency (psychrolib MIT) or write own; adding a dependency is a download |
96: | 3 | S500 equipment calculator as a service rule: air movers per room by class and area, dehumidifier capacity by class and volume; the learner must size it, then is scored against the rule | Encircle Hydro, Learn To Restore | L2 | M | none; rules from docs/research/IICRC-S500-facts.md |
97: | 4 | "Chamber is not drying" feedback: service flags stalled drying and the learner must adjust equipment | Encircle (alerts) | L2 | S | none |
98: | 5 | Category 1-3 and Class 1-4 triage decision card at claim start with S500 consequences (PPE, demo, extraction) | Course outlines (RTI, Corestone, Stokes) | L2 | M | none |
99: | 6 | Wet-material visuals: walls/floors darken and gloss by service moisture value, drying over days; optional thermal-camera view | Pixel Weather/TCA technique | L2 / R3 | M | none (own shader; MIT references) |
100: | 7 | R3 textures and HDRI: replace the repeating floor ring, fill the grey void with an HDRI horizon | Plan R3 | R3 | S | Founder "yes" to download (already pending) |
101: | 8 | Van and yard props from CC0 models | Plan R2/R3 | R3 | M | D1: Poly Haven 3D models as an approved source |
102: | 9 | Report-the-job step: learner exports a drying report (readings, equipment, photos) and is scored on completeness, as adjusters read it | Encircle, DryTrack Pro, Albi | L2 end / L5 | M | none |
103: | 10 | End-of-scenario debrief with what S500 says vs what you did (replay of decisions) | FAST XR debrief, IRI tutor | L2 end | S | none |
104: | 11 | Standing water in a flooded room (extraction step) | Saturn Water, Boujie (MIT/CC0) | L2 | M | Free-tier only; check Forward+ fit |
105: | 12 | Homeowner/adjuster dialogue practice | Quinn roleplay, IRI | R5+ | L | Decision 13 limits inference to included free; no spend |
106: | 13 | Photo-of-meter reading input (learner photographs the meter screen, reads value) | Encircle OCR | R5+ | M | none; game-side meter display is enough, no OCR needed |
107: | 14 | Local Australian content: Brisbane weather, AUD, Queensland flood house layout (Coach8) | Coach8/Corestone | L2, L6 | S | none |
108: 
109: Do not do: reverse-engineering competitor apps with rea (section 1); using garanord-listed products (unverified).
110: 
111: ## 5. What I could not check
112: 
113: - No Firecrawl MCP tool exists in this session. The Firecrawl CLI worked for four searches; I did not scrape or crawl any page with it.
114: - No page was fetched in full. Prices come from search excerpts; Encircle and Albi prices were repeated by two sources each, others are single-source. XactRestore, DryTrack Pro, Quinn, Zack-affiliated alternatives showed no prices.
115: - Found no VR/game water-damage trainer, but searched only about 8 times; absence is "not found in those searches", not "does not exist". Did not search Steam or itch exhaustively, YouTube, or app stores, and did not open CARSI.
116: - rea: did not read `licenses/`, `third_party/` or docs/; did not evaluate its safety by running it. Fork count 22,452 vs 102k stars is unexplained.
117: - Licences for Godot addons came from GitHub metadata or page text; I did not open each LICENSE file. Sky3D reports NOASSERTION. Saturn Water Pro price unread.
118: - psychrolib's JS build and npm package were not inspected; last push is 2023.
119: - Listicles (gitnux, worldmetrics, contractorplus, garanord) are low-quality; used only to name products.
120: - Did not check S500 numbers against the standard; docs/research/IICRC-S500-facts.md is the in-repo source.
121: - One bash loop was blocked by the repo's pretool gate (shell expansion next to a gated tool); I reran the searches as plain commands.

 succeeded in 667ms:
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
16: ## A checkpoint may name a camera view ("camera": "wide"). With --rw-checkpoints=<dir> (filmed level runs, not headless),
17: ## each checkpoint moves the main scene's camera to that view, re-reads the service into the display, saves the frame as
18: ## <dir>/<name>.png and records what the scene displayed under "display" (compared with the service state by tools/run_level.py).
19: 
20: var _record := {}
21: var _display := {}
22: var _checkpoint_dir := ""
23: var _beat: Thread
24: var _beat_stop := false
25: 
26: 
27: func run(run_file: String, record_path: String) -> void:
28: 	_to_background()
29: 	_beat = Thread.new()
30: 	_beat.start(_heartbeat)
31: 	var exit_code := await _run(run_file, record_path)
32: 	_beat_stop = true
33: 	_beat.wait_to_finish()
34: 	get_tree().quit(exit_code)
35: 
36: 
37: ## The film window must stay drawable without getting in the founder's way. During filmed runs it came to the front, was
38: ## minimised, and the engine stopped drawing (12 Oct: RUN WINDOW showed mode=1, can_draw=false), so a capture waited for
39: ## a frame that never came. In Movie Maker mode the window takes no focus (project.godot, no_focus.movie) and
40: ## _to_background() moves it past the right edge of every screen with its minimise button off. If it is still minimised,
41: ## it is restored on the next frame (off-screen) and the restore is printed.
42: func _process(_delta: float) -> void:
43: 	if Engine.get_write_movie_path() == "" or DisplayServer.get_name() == "headless":
44: 		return  # ordinary and headless runs are left alone (review R4 round 1, finding 2)
45: 	if DisplayServer.window_get_mode() == DisplayServer.WINDOW_MODE_MINIMIZED:
46: 		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
47: 		_step("film window was minimised; restored")
48: 
49: 
50: func _to_background() -> void:
51: 	if DisplayServer.get_name() == "headless" or Engine.get_write_movie_path() == "":
52: 		return
53: 	var right := 0
54: 	for i in DisplayServer.get_screen_count():
55: 		right = maxi(right, DisplayServer.screen_get_position(i).x + DisplayServer.screen_get_size(i).x)
56: 	DisplayServer.window_set_flag(DisplayServer.WINDOW_FLAG_MINIMIZE_DISABLED, true)
57: 	DisplayServer.window_set_position(Vector2i(right + 200, 0))
58: 	_step("film window moved off-screen to x=%d" % (right + 200))
59: 
60: 
61: ## A second thread prints the engine's process and drawn frame counts every 5 s. If a filmed run stalls and the
62: ## counts stop moving, the main loop itself is stuck (inside drawing); if they keep moving, a wait missed its signal.
63: func _heartbeat() -> void:
64: 	var last := Time.get_ticks_msec()
65: 	while not _beat_stop:
66: 		OS.delay_msec(100)
67: 		if Time.get_ticks_msec() - last >= 5000:
68: 			last = Time.get_ticks_msec()
69: 			print("RUN BEAT t=%d f=%d drawn=%d" % [last, Engine.get_process_frames(), Engine.get_frames_drawn()])
70: 			_window_beat.call_deferred()
71: 
72: 
73: ## Main-thread half of the heartbeat: the window state that decides whether the engine draws a frame.
74: func _window_beat() -> void:
75: 	print("RUN WINDOW mode=%d can_draw=%s focused=%s render_loop=%s low_cpu=%s pos=%s no_focus=%s" % [
76: 		DisplayServer.window_get_mode(), DisplayServer.window_can_draw(), DisplayServer.window_is_focused(),
77: 		RenderingServer.render_loop_enabled, OS.low_processor_usage_mode, DisplayServer.window_get_position(),
78: 		DisplayServer.window_get_flag(DisplayServer.WINDOW_FLAG_NO_FOCUS)])
79: 
80: 
81: func _run(run_file: String, record_path: String) -> int:
82: 	var text := FileAccess.get_file_as_string(run_file)
83: 	var spec: Variant = JSON.parse_string(text)
84: 	if typeof(spec) != TYPE_DICTIONARY:
85: 		return _fail(record_path, "run file is not a JSON object")
86: 	var console: Node = get_node_or_null("/root/DebugConsole")
87: 	if console == null:
88: 		await get_tree().process_frame
89: 		console = get_node_or_null("/root/DebugConsole")
90: 	if console == null:
91: 		return _fail(record_path, "DebugConsole not present")
92: 	_step("test service check start")
93: 	var is_test: bool = await console.is_test_service()
94: 	_step("test service check done")
95: 	if not is_test:
96: 		return _fail(record_path, "service is not the isolated test service")
97: 
98: 	var client := RWServiceClient.new(console.test_service_url)
99: 	add_child(client)
100: 	var setup: Dictionary = spec.get("setup", {})
101: 	_step("setup start")
102: 	var prep: Dictionary = await console.goto_stage(String(setup.get("goto", "briefing")))
103: 	_step("setup done")
104: 	if not prep.ok:
105: 		return _fail(record_path, "setup failed: %s" % JSON.stringify(prep.body))
106: 	_step("first refresh start")
107: 	await client.refresh()
108: 	_step("first refresh done")
109: 
110: 	var actions: Array = spec.get("actions", [])
111: 	var assertions: Array = spec.get("assertions", [])
112: 	var checkpoints: Array = spec.get("checkpoints", [])
113: 	var responses: Array = []
114: 	var commands_sent: Array = []
115: 	var states: Array = [client.state.duplicate(true)]
116: 	var checkpoints_hit: Array = []
117: 	var actions_run := 0
118: 	var run_id := String(spec.get("run_id", "run"))
119: 	_checkpoint_dir = load("res://core/boot.gd").user_arg("--rw-checkpoints=")
120: 	var scene := get_tree().current_scene
121: 	if scene != null and scene.has_method("camera_ready"):
122: 		_step("camera_ready start")
123: 		await scene.camera_ready()  # the owner camera's opening move plays before the first command (L1 ACC-1c)
124: 		_step("camera_ready done")
125: 
126: 	await _checkpoint(checkpoints, 0, checkpoints_hit)
127: 	for i in actions.size():
128: 		var action: Dictionary = actions[i]
129: 		var command: Dictionary
130: 		if action.has("raw"):
131: 			command = action.raw
132: 		else:
133: 			var id := "%s-%d" % [run_id, i + 1]
134: 			match String(action.get("type", "")):
135: 				RWTypes.COMMANDTYPE_DECIDE:
136: 					command = RWTypes.decide(id, client.revision(), String(action.get("choice", "")))
137: 				RWTypes.COMMANDTYPE_REFLECT:
138: 					command = RWTypes.reflect(id, client.revision())
139: 				RWTypes.COMMANDTYPE_COMPLETE:
140: 					command = RWTypes.complete(id, client.revision())
141: 				_:
142: 					command = action
143: 		_step("action %d: send start" % (i + 1))
144: 		var response: Dictionary = await client.send(command, action.get("actor", null))
145: 		_step("action %d: send done" % (i + 1))
146: 		var body: Variant = response.body
147: 		var is_dict := typeof(body) == TYPE_DICTIONARY
148: 		commands_sent.append(command)
149: 		responses.append({
150: 			"status": response.status,
151: 			"code": String(body.get("code", "")) if is_dict else "",
152: 			"reason": String(body.get("reason", "")) if is_dict else "",
153: 			"replayed": bool(body.get("replayed", false)) if is_dict else false,
154: 		})
155: 		_step("action %d: refresh start" % (i + 1))
156: 		await client.refresh()
157: 		_step("action %d: refresh done" % (i + 1))
158: 		states.append(client.state.duplicate(true))
159: 		actions_run += 1
160: 		await _checkpoint(checkpoints, actions_run, checkpoints_hit)
161: 
162: 	var assertions_run := 0
163: 	var assertions_passed := 0
164: 	var results: Array = []
165: 	for a in assertions:
166: 		assertions_run += 1
167: 		var after := int(a.get("after_action", actions_run))
168: 		var actual: Variant = null
169: 		if a.has("path"):
170: 			actual = _dig(states[clampi(after, 0, states.size() - 1)], String(a.path))
171: 		elif a.has("response") and after >= 1 and after <= responses.size():
172: 			actual = responses[after - 1].get(String(a.response))
173: 		var passed := _same(actual, a.get("equals"))
174: 		if passed:
175: 			assertions_passed += 1
176: 		results.append({"assertion": a, "actual": actual, "passed": passed})
177: 
178: 	_record = {
179: 		"run_id": run_id,
180: 		"run_file_sha256": FileAccess.get_sha256(run_file),
181: 		"actions_run": actions_run,
182: 		"assertions_run": assertions_run,
183: 		"assertions_passed": assertions_passed,
184: 		"checkpoints_hit": checkpoints_hit,
185: 		"results": results,
186: 		"commands_sent": commands_sent,
187: 		"responses": responses,
188: 		"states": states,
189: 		"final_state": client.state,
190: 		"godot_version": Engine.get_version_info().string,
191: 		"debug_build": OS.is_debug_build(),
192: 	}
193: 	if not _display.is_empty():
194: 		_record["display"] = _display
195: 	_write(record_path)
196: 	return 0 if assertions_passed == assertions_run else 1
197: 
198: 
199: func _checkpoint(checkpoints: Array, after: int, hit: Array) -> void:
200: 	for c in checkpoints:
201: 		if int(c.get("after_action", -1)) == after:
202: 			var name := String(c.get("name", ""))
203: 			hit.append(name)
204: 			if _checkpoint_dir != "":
205: 				await _capture(name, String(c.get("camera", "")))
206: 
207: 
208: ## Film evidence for one checkpoint: camera to the named view, display re-read from the service, frame saved.
209: func _capture(name: String, view: String) -> void:
210: 	var scene := get_tree().current_scene
211: 	if scene == null:
212: 		return
213: 	_step("capture %s: camera to %s" % [name, view])
214: 	if view != "" and scene.has_method("show_view"):
215: 		await scene.show_view(view)
216: 	_step("capture %s: refresh" % name)
217: 	if scene.has_method("refresh"):
218: 		await scene.refresh()
219: 	if scene.has_method("displayed_state"):
220: 		_display[name] = scene.displayed_state()
221: 	if DisplayServer.get_name() == "headless":
222: 		return
223: 	_step("capture %s: waiting for the frame to draw" % name)
224: 	await RenderingServer.frame_post_draw
225: 	_step("capture %s: frame drawn" % name)
226: 	var img := get_viewport().get_texture().get_image()
227: 	img.save_png(_checkpoint_dir.path_join(name + ".png"))
228: 
229: 
230: func _dig(state: Variant, path: String) -> Variant:
231: 	var cur: Variant = state
232: 	for part in path.split("."):
233: 		if typeof(cur) != TYPE_DICTIONARY or not (cur as Dictionary).has(part):
234: 			return null
235: 		cur = cur[part]
236: 	return cur
237: 
238: 
239: func _same(a: Variant, b: Variant) -> bool:
240: 	if (typeof(a) == TYPE_INT or typeof(a) == TYPE_FLOAT) and (typeof(b) == TYPE_INT or typeof(b) == TYPE_FLOAT):
241: 		return float(a) == float(b)
242: 	return typeof(a) == typeof(b) and a == b
243: 
244: 
245: func _fail(record_path: String, reason: String) -> int:
246: 	_record = {"error": reason, "actions_run": 0, "assertions_run": 0, "assertions_passed": 0, "checkpoints_hit": []}
247: 	_write(record_path)
248: 	push_error(reason)
249: 	return 2
250: 
251: 
252: func _write(record_path: String) -> void:
253: 	if record_path == "":
254: 		print(JSON.stringify(_record))
255: 		return
256: 	var f := FileAccess.open(record_path, FileAccess.WRITE)
257: 	f.store_string(JSON.stringify(_record, "  "))
258: 	f.close()
259: 
260: 
261: ## One line per wait in the filmed run, with the engine frame, so a stalled run shows which wait it stopped at in
262: ## run_level.py's client output (three filmed runs stalled on 11-12 Oct with no record; cause not yet found).
263: func _step(what: String) -> void:
264: 	print("RUN STEP f=%d %s" % [Engine.get_process_frames(), what])
220:         "currency": str(business["currency"]) if business else NONE,
221:         "time_zone": str(business["timeZone"]) if business else NONE,
222:         "stage": str(state.get("stage", NONE)),
223:         "revision": str(int(state["revision"])) if "revision" in state else NONE,
224:         "area_labels": labels,
225:     }
226: 
227: 
228: def check_display(spec, rec):
229:     """RUL-1: at every checkpoint the display equals the service state after that checkpoint's action."""
230:     problems = []
231:     display = rec.get("display")
232:     if not isinstance(display, dict):
233:         return ["record has no display snapshots"]
234:     for cp in spec.get("checkpoints", []):
235:         name = str(cp.get("name", ""))
236:         after = int(cp.get("after_action", 0))
237:         if name not in display:
238:             problems.append(f"checkpoint {name}: no display snapshot")
239:             continue
240:         want = expected_display(rec["states"][after])
241:         got = display[name]
242:         for key in want:
243:             if check_completion._norm(got.get(key)) != check_completion._norm(want[key]):
244:                 problems.append(f"checkpoint {name}: display {key} = {json.dumps(got.get(key))}, service holds {json.dumps(want[key])}")
245:         for key in got:
246:             if key not in want:
247:                 problems.append(f"checkpoint {name}: display shows {key}, which the service does not hold")
248:     return problems
249: 
250: 
251: def check_film(spec, avi, cp_dir):
252:     problems = []
253:     frames = avi_frames(avi) if os.path.isfile(avi) else None
254:     if frames is None:
255:         problems.append("run.avi missing or not an AVI with a main header")
256:     elif frames[0] < MIN_FRAMES:
257:         problems.append(f"run.avi declares {frames[0]} frames, fewer than {MIN_FRAMES}")
258:     elif frames[1] != frames[0]:
259:         problems.append(f"run.avi declares {frames[0]} frames but holds {frames[1]} frame chunks")
260:     else:
261:         decoded, bad = film_decode(avi)
262:         if decoded != frames[1]:
263:             problems.append(f"run.avi holds {frames[1]} frame chunks but only {decoded} decode as a {WIDTH}x{HEIGHT} JPEG picture"
264:                             f" ({bad})")
265:     for cp in spec.get("checkpoints", []):
266:         problem = png_check(os.path.join(cp_dir, f"{cp.get('name', '')}.png"))
267:         if problem:
268:             problems.append(problem)
269:     return problems
270: 
271: 
272: def controls(spec, rec, avi, cp_dir, tmp):
273:     """Each control plants one defect and must be rejected for that reason. Returns [(label, behaved)]."""
274:     out = []
275:     forged = copy.deepcopy(rec)
276:     first = str(spec["checkpoints"][0]["name"])
277:     forged["display"][first]["business_name"] = "A Name The Service Never Held"
278:     out.append(("display shows a business name the service never held", any("business_name" in p for p in check_display(spec, forged))))
279:     forged = copy.deepcopy(rec)
280:     forged["display"][first]["stats"]["Reputation"] = "50"
281:     out.append(("display shows a stat value the service never held", any("stats" in p for p in check_display(spec, forged))))
282:     forged = copy.deepcopy(rec)
283:     forged["display"][first]["bonus"] = "99"
284:     out.append(("display shows a field the service does not hold", any("does not hold" in p for p in check_display(spec, forged))))
285:     forged = copy.deepcopy(rec)
286:     del forged["display"][first]
287:     out.append(("checkpoint without a display snapshot", any("no display snapshot" in p for p in check_display(spec, forged))))
288: 
289:     ctl = os.path.join(tmp, "checkpoints")
290:     shutil.copytree(cp_dir, ctl)
291:     os.remove(os.path.join(ctl, f"{first}.png"))
292:     out.append(("missing checkpoint frame", any("frame missing" in p for p in check_film(spec, avi, ctl))))
293:     png_write_solid(os.path.join(ctl, f"{first}.png"), WIDTH, HEIGHT, (40, 40, 40))
294:     out.append(("blank checkpoint frame", any("is blank" in p for p in check_film(spec, avi, ctl))))
295:     png_write_solid(os.path.join(ctl, f"{first}.png"), WIDTH // 2, HEIGHT // 2, (40, 40, 40))
296:     out.append(("checkpoint frame at the wrong resolution", any("expected 1920x1080" in p for p in check_film(spec, avi, ctl))))
297:     truncated = os.path.join(tmp, "run.avi")
298:     with open(avi, "rb") as src, open(truncated, "wb") as dst:
299:         dst.write(src.read(8192))
300:     out.append(("film truncated to its header", any("run.avi" in p for p in check_film(spec, truncated, cp_dir))))
301:     with open(truncated, "wb") as dst:
302:         dst.write(b"not a film")
303:     out.append(("film that is not an AVI", any("run.avi" in p for p in check_film(spec, truncated, cp_dir))))
304:     # Declared frames with empty payloads (review L1 round 1, note 11): a complete-looking AVI that holds no images.
305:     movi = b"".join(b"00dc" + struct.pack("<I", 0) for _ in range(MIN_FRAMES))
306:     hdrl = b"avih" + struct.pack("<I", 56) + struct.pack("<IIIIII", 33333, 0, 0, 0, MIN_FRAMES, 0) + bytes(32)
307:     body = b"AVI " + b"LIST" + struct.pack("<I", 4 + len(hdrl)) + b"hdrl" + hdrl + b"LIST" + struct.pack("<I", 4 + len(movi)) + b"movi" + movi
308:     with open(truncated, "wb") as dst:
309:         dst.write(b"RIFF" + struct.pack("<I", len(body)) + body)
310:     out.append(("film whose frame chunks hold no images", any("JPEG" in p for p in check_film(spec, truncated, cp_dir))))
311:     # Bare JPEG markers with nothing between them (review L1 round 2, note 9).
312:     bare = b"\xff\xd8\xff\xd9"
313:     movi = b"".join(b"00dc" + struct.pack("<I", len(bare)) + bare for _ in range(MIN_FRAMES))
314:     body = b"AVI " + b"LIST" + struct.pack("<I", 4 + len(hdrl)) + b"hdrl" + hdrl + b"LIST" + struct.pack("<I", 4 + len(movi)) + b"movi" + movi
315:     with open(truncated, "wb") as dst:
316:         dst.write(b"RIFF" + struct.pack("<I", len(body)) + body)
317:     out.append(("film whose frame chunks hold bare JPEG markers", any("JPEG" in p for p in check_film(spec, truncated, cp_dir))))
318:     # The markers the old check looked for, with padding between them and no segment structure (round 3, note 12).
319:     padded = b"\xff\xd8\xff\xc0" + bytes(600) + b"\xff\xda" + bytes(600) + b"\xff\xd9"
320:     movi = b"".join(b"00dc" + struct.pack("<I", len(padded)) + padded for _ in range(MIN_FRAMES))
321:     body = b"AVI " + b"LIST" + struct.pack("<I", 4 + len(hdrl)) + b"hdrl" + hdrl + b"LIST" + struct.pack("<I", 4 + len(movi)) + b"movi" + movi
322:     with open(truncated, "wb") as dst:
323:         dst.write(b"RIFF" + struct.pack("<I", len(body)) + body)
324:     out.append(("film whose frames hold JPEG markers around padding", any("JPEG" in p for p in check_film(spec, truncated, cp_dir))))
325:     # Segments that chain but hold nothing: empty tables, a size-only frame header, padding for a scan (round 4, finding 1).
326:     hollow = (b"\xff\xd8\xff\xdb\x00\x02\xff\xc4\x00\x02\xff\xc0\x00\x07\x08" + struct.pack(">HH", HEIGHT, WIDTH)
327:               + b"\xff\xda\x00\x02" + bytes([0x55] * 1100) + b"\xff\xd9")
328:     write_film(truncated, hdrl, hollow)
329:     out.append(("film whose frames are hollow JPEG segments", any("JPEG" in p for p in check_film(spec, truncated, cp_dir))))
330:     # A JPEG that decodes, at half the run resolution.
331:     write_film(truncated, hdrl, fake_jpeg(WIDTH // 2, HEIGHT // 2))
332:     out.append(("film whose frames are JPEGs at half the run resolution", any("JPEG" in p for p in check_film(spec, truncated, cp_dir))))
333:     # A JPEG that decodes at the run resolution but whose scan is padding: no picture.
334:     write_film(truncated, hdrl, fake_jpeg(WIDTH, HEIGHT))
335:     out.append(("film whose frames decode but show no picture", any("JPEG" in p for p in check_film(spec, truncated, cp_dir))))
336:     return out
337: 
338: 
339: def write_film(path, hdrl, payload):
340:     """An AVI of MIN_FRAMES copies of one frame payload; odd chunks are padded (RIFF rule)."""
341:     movi = b"".join(b"00dc" + struct.pack("<I", len(payload)) + payload + bytes(len(payload) & 1) for _ in range(MIN_FRAMES))
342:     body = b"AVI " + b"LIST" + struct.pack("<I", 4 + len(hdrl)) + b"hdrl" + hdrl + b"LIST" + struct.pack("<I", 4 + len(movi)) + b"movi" + movi
343:     with open(path, "wb") as dst:
344:         dst.write(b"RIFF" + struct.pack("<I", len(body)) + body)
345: 
346: 
347: def fake_jpeg(width, height):
348:     """A baseline JPEG (tables, frame header, one scan of 1,100 padding bytes) that Godot decodes to a near-flat image; it
349:     shows the decoder check fails on size, and on content when the size is right."""
350:     dqt = b"\xff\xdb" + struct.pack(">H", 67) + b"\x00" + bytes([16] * 64)
351:     dht = b"\xff\xc4" + struct.pack(">H", 19) + b"\x00" + bytes(16)
352:     sof = b"\xff\xc0" + struct.pack(">HBHHB", 11, 8, height, width, 1) + b"\x01\x11\x00"
353:     sos = b"\xff\xda" + struct.pack(">HB", 8, 1) + b"\x01\x00\x00\x3f\x00"
354:     return b"\xff\xd8" + dqt + dht + sof + sos + bytes([0x55] * 1100) + b"\xff\xd9"
355: 
356: 
357: def main():
358:     ap = argparse.ArgumentParser()
359:     ap.add_argument("--service-dir", default=r"D:\ug-wt-rw-service")
360:     ap.add_argument("--out", default=os.path.join(ROOT, "receipts", "L1"))
361:     ap.add_argument("run")
362:     a = ap.parse_args()
363:     a.out = os.path.abspath(os.path.expandvars(a.out))
364:     os.makedirs(a.out, exist_ok=True)
365:     run_file = os.path.abspath(a.run)
366:     name = os.path.splitext(os.path.basename(run_file))[0]
367:     with open(run_file, encoding="utf-8") as f:
368:         spec = json.load(f)
369:     summary = {"client_commit": rh.git_head(ROOT), "client_tree_clean": rh.tree_clean(ROOT),
370:                "service_commit": rh.git_head(a.service_dir), "service_tree_clean": rh.tree_clean(a.service_dir), "run": name,
371:                "film": {"fps": FPS, "resolution": f"{WIDTH}x{HEIGHT}", "note": "Movie Maker recording; record-keeping only, never a performance measure"}}
372: 
373:     proc, url = rh.start_service(a.service_dir, "test", 8788)
374:     try:
375:         record = os.path.join(a.out, f"{name}.record.json")
376:         if os.path.exists(record):
377:             os.remove(record)
378:         attempts_before = len(json.loads(rh.fetch_evidence(url))["attempts"])
379:         r, avi, cp_dir = run_client_filmed(run_file, record, url, a.out)
380:         evidence = os.path.join(a.out, f"{name}.service-evidence.json")
381:         with open(evidence, "wb") as f:
382:             f.write(rh.fetch_evidence(url))
383:     finally:
384:         rh.stop(proc)
385: 
386:     problems = (check_completion.check(run_file, record, evidence, r.returncode, attempts_before=attempts_before)
387:                 if os.path.exists(record) else ["no record written"])
388:     rec = json.load(open(record, encoding="utf-8")) if os.path.exists(record) else {}
389:     if not problems:
390:         problems += check_display(spec, rec)
391:     problems += check_film(spec, avi, cp_dir)
392:     # The film is kept on disk beside this summary, not in git (tens of MB); its hash and size bind it to this run.
393:     summary.update({"client_exit": r.returncode, "attempts_before": attempts_before, "problems": problems,
394:                     "avi_frames": avi_frames(avi) if os.path.isfile(avi) else None,
395:                     "avi_sha256": hashlib.sha256(open(avi, "rb").read()).hexdigest() if os.path.isfile(avi) else None,
396:                     "avi_bytes": os.path.getsize(avi) if os.path.isfile(avi) else None,
397:                     "checkpoints": {str(c.get("name")): os.path.join("checkpoints", f"{c.get('name')}.png") for c in spec.get("checkpoints", [])}})
398:     accepted = not problems
399:     print(("ACCEPTED " if accepted else "REJECTED ") + name, problems or "")
400:     # The whole client output is kept beside the summary, so a stalled run's RUN STEP, RUN BEAT and RUN WINDOW lines survive.
401:     with open(os.path.join(a.out, "client-output.txt"), "w", encoding="utf-8") as f:
402:         f.write(r.stdout + r.stderr)
403:     if r.returncode != 0:
404:         print("client output (tail):", (r.stdout + r.stderr)[-1500:])
405:         print("full client output:", os.path.join(a.out, "client-output.txt"))
406: 
407:     ok_controls = True
408:     if accepted:
409:         tmp = os.path.join(a.out, "control")
410:         shutil.rmtree(tmp, ignore_errors=True)
411:         os.makedirs(tmp)
412:         results = controls(spec, rec, avi, cp_dir, tmp)
413:         summary["controls"] = {label: behaved for label, behaved in results}
414:         for label, behaved in results:
415:             print(("PASS control: " if behaved else "FAIL control: ") + label)
416:             ok_controls &= behaved
417:         shutil.rmtree(tmp, ignore_errors=True)
418:     summary["verdict"] = "PASS" if accepted and ok_controls else "FAIL"
419:     with open(os.path.join(a.out, "level-run.json"), "w", encoding="utf-8") as f:
420:         json.dump(summary, f, indent=2)
421:     print("LEVEL RUN:", summary["verdict"])
422:     return 0 if summary["verdict"] == "PASS" else 1
423: 
424: 
425: if __name__ == "__main__":
426:     sys.exit(main())
Godot Engine v4.7.2.stable.official.ed1daf0bf - https://godotengine.org
Vulkan 1.4.303 - Forward+ - Using Device #0: NVIDIA - NVIDIA GeForce GTX 1050

Movie Maker mode enabled, recording movie in 1920�-1080 @ 30 FPS...
RUN STEP f=0 film window moved off-screen to x=5320
RUN STEP f=0 test service check start
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
RUN STEP f=7 test service check done
RUN STEP f=7 setup start
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
RUN STEP f=23 setup done
RUN STEP f=23 first refresh start
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
RUN STEP f=31 first refresh done
RUN STEP f=31 camera_ready start
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
RUN BEAT t=6401 f=73 drawn=73
RUN WINDOW mode=0 can_draw=true focused=false render_loop=true low_cpu=false pos=(5320, 0) no_focus=true
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
RUN STEP f=98 camera_ready done
RUN STEP f=98 action 1: send start
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
RUN STEP f=106 action 1: send done
RUN STEP f=106 action 1: refresh start
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
RUN STEP f=114 action 1: refresh done
RUN STEP f=114 capture wide: camera to wide
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
RUN STEP f=145 capture wide: refresh
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
RUN STEP f=153 capture wide: waiting for the frame to draw
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
RUN STEP f=153 capture wide: frame drawn
RUN STEP f=153 capture office: camera to office
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
RUN BEAT t=11429 f=155 drawn=155
RUN WINDOW mode=0 can_draw=true focused=false render_loop=true low_cpu=false pos=(5320, 0) no_focus=true
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
RUN STEP f=184 capture office: refresh
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
RUN STEP f=192 capture office: waiting for the frame to draw
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
RUN STEP f=192 capture office: frame drawn
RUN STEP f=192 capture dispatch: camera to dispatch
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
RUN STEP f=223 capture dispatch: refresh
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
RUN BEAT t=16458 f=225 drawn=225
RUN WINDOW mode=0 can_draw=true focused=false render_loop=true low_cpu=false pos=(5320, 0) no_focus=true
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
RUN STEP f=231 capture dispatch: waiting for the frame to draw
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
RUN STEP f=231 capture dispatch: frame drawn
RUN STEP f=231 capture equipment-bay: camera to equipment-bay
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
RUN STEP f=262 capture equipment-bay: refresh
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
RUN STEP f=270 capture equipment-bay: waiting for the frame to draw
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
RUN STEP f=270 capture equipment-bay: frame drawn
RUN STEP f=270 capture drying-storage: camera to drying-storage
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
RUN BEAT t=21483 f=286 drawn=286
RUN WINDOW mode=0 can_draw=true focused=false render_loop=true low_cpu=false pos=(5320, 0) no_focus=true
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
RUN STEP f=301 capture drying-storage: refresh
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
RUN STEP f=309 capture drying-storage: waiting for the frame to draw
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
RUN STEP f=309 capture drying-storage: frame drawn
RUN STEP f=309 capture vehicle-area: camera to vehicle-area
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
RUN STEP f=340 capture vehicle-area: refresh
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
RUN STEP f=348 capture vehicle-area: waiting for the frame to draw
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
RUN STEP f=348 capture vehicle-area: frame drawn
RUN STEP f=348 capture equipment-close: camera to equipment-close
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
RUN BEAT t=26510 f=353 drawn=353
RUN WINDOW mode=0 can_draw=true focused=false render_loop=true low_cpu=false pos=(5320, 0) no_focus=true
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
RUN STEP f=379 capture equipment-close: refresh
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
RUN STEP f=387 capture equipment-close: waiting for the frame to draw
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
RUN STEP f=387 capture equipment-close: frame drawn
RUN STEP f=387 capture storage-close: camera to storage-close
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
RUN BEAT t=31535 f=412 drawn=412
RUN WINDOW mode=0 can_draw=true focused=false render_loop=true low_cpu=false pos=(5320, 0) no_focus=true
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
RUN STEP f=418 capture storage-close: refresh
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
RUN STEP f=426 capture storage-close: waiting for the frame to draw
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
RUN STEP f=426 capture storage-close: frame drawn
ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)
--------------------------------------------------------------------------------
Done recording movie at path: C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\R4\run.avi
428 frames at 30 FPS (movie length: 00:00:14:08), recorded in 00:00:33 (42% of real-time speed).
CPU render time: 0.20 seconds (average: 0.47 ms/frame)
GPU render time: 12.00 seconds (average: 28.04 ms/frame)
Encoding time: 9.46 seconds (average: 22.10 ms/frame)
--------------------------------------------------------------------------------

ERROR: Reconnecting... 2/5
ERROR: Reconnecting... 3/5
ERROR: Reconnecting... 4/5
ERROR: Reconnecting... 5/5
warning: Falling back from WebSockets to HTTPS transport. stream disconnected before completion: websocket closed by server before response.completed
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$i=0; Get-Content -LiteralPath '"'client/debug/run_executor.gd' | ForEach-Object { "'$i++; if ($i -le 105 -or ($i -ge 195 -and $i -le 242)) { "${i}: $_" } }; $i=0; Get-Content -LiteralPath '"'tools/run_level.py' | ForEach-Object { "'$i++; if (($i -ge 220 -and $i -le 296) -or ($i -ge 320 -and $i -le 410)) { "${i}: $_" } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 413ms:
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
16: ## A checkpoint may name a camera view ("camera": "wide"). With --rw-checkpoints=<dir> (filmed level runs, not headless),
17: ## each checkpoint moves the main scene's camera to that view, re-reads the service into the display, saves the frame as
18: ## <dir>/<name>.png and records what the scene displayed under "display" (compared with the service state by tools/run_level.py).
19: 
20: var _record := {}
21: var _display := {}
22: var _checkpoint_dir := ""
23: var _beat: Thread
24: var _beat_stop := false
25: 
26: 
27: func run(run_file: String, record_path: String) -> void:
28: 	_to_background()
29: 	_beat = Thread.new()
30: 	_beat.start(_heartbeat)
31: 	var exit_code := await _run(run_file, record_path)
32: 	_beat_stop = true
33: 	_beat.wait_to_finish()
34: 	get_tree().quit(exit_code)
35: 
36: 
37: ## The film window must stay drawable without getting in the founder's way. During filmed runs it came to the front, was
38: ## minimised, and the engine stopped drawing (12 Oct: RUN WINDOW showed mode=1, can_draw=false), so a capture waited for
39: ## a frame that never came. In Movie Maker mode the window takes no focus (project.godot, no_focus.movie) and
40: ## _to_background() moves it past the right edge of every screen with its minimise button off. If it is still minimised,
41: ## it is restored on the next frame (off-screen) and the restore is printed.
42: func _process(_delta: float) -> void:
43: 	if Engine.get_write_movie_path() == "" or DisplayServer.get_name() == "headless":
44: 		return  # ordinary and headless runs are left alone (review R4 round 1, finding 2)
45: 	if DisplayServer.window_get_mode() == DisplayServer.WINDOW_MODE_MINIMIZED:
46: 		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
47: 		_step("film window was minimised; restored")
48: 
49: 
50: func _to_background() -> void:
51: 	if DisplayServer.get_name() == "headless" or Engine.get_write_movie_path() == "":
52: 		return
53: 	var right := 0
54: 	for i in DisplayServer.get_screen_count():
55: 		right = maxi(right, DisplayServer.screen_get_position(i).x + DisplayServer.screen_get_size(i).x)
56: 	DisplayServer.window_set_flag(DisplayServer.WINDOW_FLAG_MINIMIZE_DISABLED, true)
57: 	DisplayServer.window_set_position(Vector2i(right + 200, 0))
58: 	_step("film window moved off-screen to x=%d" % (right + 200))
59: 
60: 
61: ## A second thread prints the engine's process and drawn frame counts every 5 s. If a filmed run stalls and the
62: ## counts stop moving, the main loop itself is stuck (inside drawing); if they keep moving, a wait missed its signal.
63: func _heartbeat() -> void:
64: 	var last := Time.get_ticks_msec()
65: 	while not _beat_stop:
66: 		OS.delay_msec(100)
67: 		if Time.get_ticks_msec() - last >= 5000:
68: 			last = Time.get_ticks_msec()
69: 			print("RUN BEAT t=%d f=%d drawn=%d" % [last, Engine.get_process_frames(), Engine.get_frames_drawn()])
70: 			_window_beat.call_deferred()
71: 
72: 
73: ## Main-thread half of the heartbeat: the window state that decides whether the engine draws a frame.
74: func _window_beat() -> void:
75: 	print("RUN WINDOW mode=%d can_draw=%s focused=%s render_loop=%s low_cpu=%s pos=%s no_focus=%s" % [
76: 		DisplayServer.window_get_mode(), DisplayServer.window_can_draw(), DisplayServer.window_is_focused(),
77: 		RenderingServer.render_loop_enabled, OS.low_processor_usage_mode, DisplayServer.window_get_position(),
78: 		DisplayServer.window_get_flag(DisplayServer.WINDOW_FLAG_NO_FOCUS)])
79: 
80: 
81: func _run(run_file: String, record_path: String) -> int:
82: 	var text := FileAccess.get_file_as_string(run_file)
83: 	var spec: Variant = JSON.parse_string(text)
84: 	if typeof(spec) != TYPE_DICTIONARY:
85: 		return _fail(record_path, "run file is not a JSON object")
86: 	var console: Node = get_node_or_null("/root/DebugConsole")
87: 	if console == null:
88: 		await get_tree().process_frame
89: 		console = get_node_or_null("/root/DebugConsole")
90: 	if console == null:
91: 		return _fail(record_path, "DebugConsole not present")
92: 	_step("test service check start")
93: 	var is_test: bool = await console.is_test_service()
94: 	_step("test service check done")
95: 	if not is_test:
96: 		return _fail(record_path, "service is not the isolated test service")
97: 
98: 	var client := RWServiceClient.new(console.test_service_url)
99: 	add_child(client)
100: 	var setup: Dictionary = spec.get("setup", {})
101: 	_step("setup start")
102: 	var prep: Dictionary = await console.goto_stage(String(setup.get("goto", "briefing")))
103: 	_step("setup done")
104: 	if not prep.ok:
105: 		return _fail(record_path, "setup failed: %s" % JSON.stringify(prep.body))
195: 	_write(record_path)
196: 	return 0 if assertions_passed == assertions_run else 1
197: 
198: 
199: func _checkpoint(checkpoints: Array, after: int, hit: Array) -> void:
200: 	for c in checkpoints:
201: 		if int(c.get("after_action", -1)) == after:
202: 			var name := String(c.get("name", ""))
203: 			hit.append(name)
204: 			if _checkpoint_dir != "":
205: 				await _capture(name, String(c.get("camera", "")))
206: 
207: 
208: ## Film evidence for one checkpoint: camera to the named view, display re-read from the service, frame saved.
209: func _capture(name: String, view: String) -> void:
210: 	var scene := get_tree().current_scene
211: 	if scene == null:
212: 		return
213: 	_step("capture %s: camera to %s" % [name, view])
214: 	if view != "" and scene.has_method("show_view"):
215: 		await scene.show_view(view)
216: 	_step("capture %s: refresh" % name)
217: 	if scene.has_method("refresh"):
218: 		await scene.refresh()
219: 	if scene.has_method("displayed_state"):
220: 		_display[name] = scene.displayed_state()
221: 	if DisplayServer.get_name() == "headless":
222: 		return
223: 	_step("capture %s: waiting for the frame to draw" % name)
224: 	await RenderingServer.frame_post_draw
225: 	_step("capture %s: frame drawn" % name)
226: 	var img := get_viewport().get_texture().get_image()
227: 	img.save_png(_checkpoint_dir.path_join(name + ".png"))
228: 
229: 
230: func _dig(state: Variant, path: String) -> Variant:
231: 	var cur: Variant = state
232: 	for part in path.split("."):
233: 		if typeof(cur) != TYPE_DICTIONARY or not (cur as Dictionary).has(part):
234: 			return null
235: 		cur = cur[part]
236: 	return cur
237: 
238: 
239: func _same(a: Variant, b: Variant) -> bool:
240: 	if (typeof(a) == TYPE_INT or typeof(a) == TYPE_FLOAT) and (typeof(b) == TYPE_INT or typeof(b) == TYPE_FLOAT):
241: 		return float(a) == float(b)
242: 	return typeof(a) == typeof(b) and a == b
220:         "currency": str(business["currency"]) if business else NONE,
221:         "time_zone": str(business["timeZone"]) if business else NONE,
222:         "stage": str(state.get("stage", NONE)),
223:         "revision": str(int(state["revision"])) if "revision" in state else NONE,
224:         "area_labels": labels,
225:     }
226: 
227: 
228: def check_display(spec, rec):
229:     """RUL-1: at every checkpoint the display equals the service state after that checkpoint's action."""
230:     problems = []
231:     display = rec.get("display")
232:     if not isinstance(display, dict):
233:         return ["record has no display snapshots"]
234:     for cp in spec.get("checkpoints", []):
235:         name = str(cp.get("name", ""))
236:         after = int(cp.get("after_action", 0))
237:         if name not in display:
238:             problems.append(f"checkpoint {name}: no display snapshot")
239:             continue
240:         want = expected_display(rec["states"][after])
241:         got = display[name]
242:         for key in want:
243:             if check_completion._norm(got.get(key)) != check_completion._norm(want[key]):
244:                 problems.append(f"checkpoint {name}: display {key} = {json.dumps(got.get(key))}, service holds {json.dumps(want[key])}")
245:         for key in got:
246:             if key not in want:
247:                 problems.append(f"checkpoint {name}: display shows {key}, which the service does not hold")
248:     return problems
249: 
250: 
251: def check_film(spec, avi, cp_dir):
252:     problems = []
253:     frames = avi_frames(avi) if os.path.isfile(avi) else None
254:     if frames is None:
255:         problems.append("run.avi missing or not an AVI with a main header")
256:     elif frames[0] < MIN_FRAMES:
257:         problems.append(f"run.avi declares {frames[0]} frames, fewer than {MIN_FRAMES}")
258:     elif frames[1] != frames[0]:
259:         problems.append(f"run.avi declares {frames[0]} frames but holds {frames[1]} frame chunks")
260:     else:
261:         decoded, bad = film_decode(avi)
262:         if decoded != frames[1]:
263:             problems.append(f"run.avi holds {frames[1]} frame chunks but only {decoded} decode as a {WIDTH}x{HEIGHT} JPEG picture"
264:                             f" ({bad})")
265:     for cp in spec.get("checkpoints", []):
266:         problem = png_check(os.path.join(cp_dir, f"{cp.get('name', '')}.png"))
267:         if problem:
268:             problems.append(problem)
269:     return problems
270: 
271: 
272: def controls(spec, rec, avi, cp_dir, tmp):
273:     """Each control plants one defect and must be rejected for that reason. Returns [(label, behaved)]."""
274:     out = []
275:     forged = copy.deepcopy(rec)
276:     first = str(spec["checkpoints"][0]["name"])
277:     forged["display"][first]["business_name"] = "A Name The Service Never Held"
278:     out.append(("display shows a business name the service never held", any("business_name" in p for p in check_display(spec, forged))))
279:     forged = copy.deepcopy(rec)
280:     forged["display"][first]["stats"]["Reputation"] = "50"
281:     out.append(("display shows a stat value the service never held", any("stats" in p for p in check_display(spec, forged))))
282:     forged = copy.deepcopy(rec)
283:     forged["display"][first]["bonus"] = "99"
284:     out.append(("display shows a field the service does not hold", any("does not hold" in p for p in check_display(spec, forged))))
285:     forged = copy.deepcopy(rec)
286:     del forged["display"][first]
287:     out.append(("checkpoint without a display snapshot", any("no display snapshot" in p for p in check_display(spec, forged))))
288: 
289:     ctl = os.path.join(tmp, "checkpoints")
290:     shutil.copytree(cp_dir, ctl)
291:     os.remove(os.path.join(ctl, f"{first}.png"))
292:     out.append(("missing checkpoint frame", any("frame missing" in p for p in check_film(spec, avi, ctl))))
293:     png_write_solid(os.path.join(ctl, f"{first}.png"), WIDTH, HEIGHT, (40, 40, 40))
294:     out.append(("blank checkpoint frame", any("is blank" in p for p in check_film(spec, avi, ctl))))
295:     png_write_solid(os.path.join(ctl, f"{first}.png"), WIDTH // 2, HEIGHT // 2, (40, 40, 40))
296:     out.append(("checkpoint frame at the wrong resolution", any("expected 1920x1080" in p for p in check_film(spec, avi, ctl))))
320:     movi = b"".join(b"00dc" + struct.pack("<I", len(padded)) + padded for _ in range(MIN_FRAMES))
321:     body = b"AVI " + b"LIST" + struct.pack("<I", 4 + len(hdrl)) + b"hdrl" + hdrl + b"LIST" + struct.pack("<I", 4 + len(movi)) + b"movi" + movi
322:     with open(truncated, "wb") as dst:
323:         dst.write(b"RIFF" + struct.pack("<I", len(body)) + body)
324:     out.append(("film whose frames hold JPEG markers around padding", any("JPEG" in p for p in check_film(spec, truncated, cp_dir))))
325:     # Segments that chain but hold nothing: empty tables, a size-only frame header, padding for a scan (round 4, finding 1).
326:     hollow = (b"\xff\xd8\xff\xdb\x00\x02\xff\xc4\x00\x02\xff\xc0\x00\x07\x08" + struct.pack(">HH", HEIGHT, WIDTH)
327:               + b"\xff\xda\x00\x02" + bytes([0x55] * 1100) + b"\xff\xd9")
328:     write_film(truncated, hdrl, hollow)
329:     out.append(("film whose frames are hollow JPEG segments", any("JPEG" in p for p in check_film(spec, truncated, cp_dir))))
330:     # A JPEG that decodes, at half the run resolution.
331:     write_film(truncated, hdrl, fake_jpeg(WIDTH // 2, HEIGHT // 2))
332:     out.append(("film whose frames are JPEGs at half the run resolution", any("JPEG" in p for p in check_film(spec, truncated, cp_dir))))
333:     # A JPEG that decodes at the run resolution but whose scan is padding: no picture.
334:     write_film(truncated, hdrl, fake_jpeg(WIDTH, HEIGHT))
335:     out.append(("film whose frames decode but show no picture", any("JPEG" in p for p in check_film(spec, truncated, cp_dir))))
336:     return out
337: 
338: 
339: def write_film(path, hdrl, payload):
340:     """An AVI of MIN_FRAMES copies of one frame payload; odd chunks are padded (RIFF rule)."""
341:     movi = b"".join(b"00dc" + struct.pack("<I", len(payload)) + payload + bytes(len(payload) & 1) for _ in range(MIN_FRAMES))
342:     body = b"AVI " + b"LIST" + struct.pack("<I", 4 + len(hdrl)) + b"hdrl" + hdrl + b"LIST" + struct.pack("<I", 4 + len(movi)) + b"movi" + movi
343:     with open(path, "wb") as dst:
344:         dst.write(b"RIFF" + struct.pack("<I", len(body)) + body)
345: 
346: 
347: def fake_jpeg(width, height):
348:     """A baseline JPEG (tables, frame header, one scan of 1,100 padding bytes) that Godot decodes to a near-flat image; it
349:     shows the decoder check fails on size, and on content when the size is right."""
350:     dqt = b"\xff\xdb" + struct.pack(">H", 67) + b"\x00" + bytes([16] * 64)
351:     dht = b"\xff\xc4" + struct.pack(">H", 19) + b"\x00" + bytes(16)
352:     sof = b"\xff\xc0" + struct.pack(">HBHHB", 11, 8, height, width, 1) + b"\x01\x11\x00"
353:     sos = b"\xff\xda" + struct.pack(">HB", 8, 1) + b"\x01\x00\x00\x3f\x00"
354:     return b"\xff\xd8" + dqt + dht + sof + sos + bytes([0x55] * 1100) + b"\xff\xd9"
355: 
356: 
357: def main():
358:     ap = argparse.ArgumentParser()
359:     ap.add_argument("--service-dir", default=r"D:\ug-wt-rw-service")
360:     ap.add_argument("--out", default=os.path.join(ROOT, "receipts", "L1"))
361:     ap.add_argument("run")
362:     a = ap.parse_args()
363:     a.out = os.path.abspath(os.path.expandvars(a.out))
364:     os.makedirs(a.out, exist_ok=True)
365:     run_file = os.path.abspath(a.run)
366:     name = os.path.splitext(os.path.basename(run_file))[0]
367:     with open(run_file, encoding="utf-8") as f:
368:         spec = json.load(f)
369:     summary = {"client_commit": rh.git_head(ROOT), "client_tree_clean": rh.tree_clean(ROOT),
370:                "service_commit": rh.git_head(a.service_dir), "service_tree_clean": rh.tree_clean(a.service_dir), "run": name,
371:                "film": {"fps": FPS, "resolution": f"{WIDTH}x{HEIGHT}", "note": "Movie Maker recording; record-keeping only, never a performance measure"}}
372: 
373:     proc, url = rh.start_service(a.service_dir, "test", 8788)
374:     try:
375:         record = os.path.join(a.out, f"{name}.record.json")
376:         if os.path.exists(record):
377:             os.remove(record)
378:         attempts_before = len(json.loads(rh.fetch_evidence(url))["attempts"])
379:         r, avi, cp_dir = run_client_filmed(run_file, record, url, a.out)
380:         evidence = os.path.join(a.out, f"{name}.service-evidence.json")
381:         with open(evidence, "wb") as f:
382:             f.write(rh.fetch_evidence(url))
383:     finally:
384:         rh.stop(proc)
385: 
386:     problems = (check_completion.check(run_file, record, evidence, r.returncode, attempts_before=attempts_before)
387:                 if os.path.exists(record) else ["no record written"])
388:     rec = json.load(open(record, encoding="utf-8")) if os.path.exists(record) else {}
389:     if not problems:
390:         problems += check_display(spec, rec)
391:     problems += check_film(spec, avi, cp_dir)
392:     # The film is kept on disk beside this summary, not in git (tens of MB); its hash and size bind it to this run.
393:     summary.update({"client_exit": r.returncode, "attempts_before": attempts_before, "problems": problems,
394:                     "avi_frames": avi_frames(avi) if os.path.isfile(avi) else None,
395:                     "avi_sha256": hashlib.sha256(open(avi, "rb").read()).hexdigest() if os.path.isfile(avi) else None,
396:                     "avi_bytes": os.path.getsize(avi) if os.path.isfile(avi) else None,
397:                     "checkpoints": {str(c.get("name")): os.path.join("checkpoints", f"{c.get('name')}.png") for c in spec.get("checkpoints", [])}})
398:     accepted = not problems
399:     print(("ACCEPTED " if accepted else "REJECTED ") + name, problems or "")
400:     # The whole client output is kept beside the summary, so a stalled run's RUN STEP, RUN BEAT and RUN WINDOW lines survive.
401:     with open(os.path.join(a.out, "client-output.txt"), "w", encoding="utf-8") as f:
402:         f.write(r.stdout + r.stderr)
403:     if r.returncode != 0:
404:         print("client output (tail):", (r.stdout + r.stderr)[-1500:])
405:         print("full client output:", os.path.join(a.out, "client-output.txt"))
406: 
407:     ok_controls = True
408:     if accepted:
409:         tmp = os.path.join(a.out, "control")
410:         shutil.rmtree(tmp, ignore_errors=True)

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$i=0; Get-Content -LiteralPath '"'tools/run_level.py' | ForEach-Object { "'$i++; if ($i -le 213) { "${i}: $_" } }; $i=0; Get-Content -LiteralPath '"'docs/research/competitor-scan.md' | ForEach-Object { "'$i++; if ($i -ge 37 -and $i -le 44 -or $i -ge 111) { "${i}: $_" } }; $i=0; Get-Content -LiteralPath '"'.claude/done/work/w_2a248b5175ae/contract.json' | ForEach-Object { "'$i++; "${i}: $_" }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 352ms:
1: """Filmed level run (L1 onward): one scripted run against the ISOLATED TEST service, recorded with Godot's Movie Maker.
2: 
3: Unlike tools/run_harness.py (headless, Phase 4), the client runs in a window so the film and the checkpoint frames exist:
4:   <out>/run.avi                         Movie Maker recording of the whole run (record-keeping only; never a performance measure)
5:   <out>/checkpoints/<name>.png          the frame at each checkpoint, after the camera moved to the checkpoint's view
6:   <out>/<run>.record.json               the client's completion record (now with a "display" snapshot per checkpoint)
7:   <out>/<run>.service-evidence.json     the service's own attempt log, fetched by this tool
8:   <out>/level-run.json                  the verdict and every reason
9: 
10: ACCEPTED requires all of: check_completion accepts the record against the service attempt log (as in Phase 4); run.avi
11: exists and declares at least MIN_FRAMES frames; every checkpoint PNG exists at the run resolution and is not blank; and at
12: every checkpoint what the scene DISPLAYED equals what the SERVICE held (L1 RUL-1): the display snapshot is compared, field
13: for field, with the recorded state after that checkpoint's action, which check_completion has already bound to the
14: service's attempt log. Controls then prove each new check can fail: a display snapshot with a value the service never held,
15: a missing frame, a blank frame, a film with no frames. Each must be rejected for its own reason.
16: 
17: Usage: python tools/run_level.py client/harness/runs/l1-home-base.json [--service-dir D:\\ug-wt-rw-service] [--out receipts/L1]
18: exit 0 = ACCEPTED and every control behaved, 1 = otherwise
19: """
20: import argparse
21: import copy
22: import hashlib
23: import json
24: import os
25: import shutil
26: import struct
27: import subprocess
28: import sys
29: 
30: import zlib
31: 
32: ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
33: sys.path.insert(0, os.path.join(ROOT, "tools"))
34: import check_completion  # noqa: E402
35: import run_harness as rh  # noqa: E402
36: 
37: WIDTH, HEIGHT, FPS = 1920, 1080, 30
38: # A filmed L1 run takes about 20 s (55 s inside the done gate). Three runs stalled on 11-12 Oct without a cause found;
39: # a short cap turns a stall into a fast failure, and the client's RUN STEP lines show where it stopped.
40: CLIENT_TIMEOUT_S = 180
41: MIN_FRAMES = 60           # two seconds of film at FPS
42: MIN_COLOURS = 200         # a rendered home base has far more; a blank or single-colour frame has one
43: NONE = "-"
44: NAV = ["Home Base", "Missions", "Training", "Business", "Community", "Opportunities"]
45: STATS = {"reputation": "Reputation", "businessCredits": "Business Credits", "capability": "Capability", "industryContribution": "Industry Contribution"}
46: AREAS = ["office", "dispatch", "equipment-bay", "vehicle-area", "drying-storage"]
47: 
48: 
49: def run_client_filmed(run_file, record, service_url, out):
50:     cp_dir = os.path.join(out, "checkpoints")
51:     shutil.rmtree(cp_dir, ignore_errors=True)
52:     os.makedirs(cp_dir)
53:     avi = os.path.join(out, "run.avi")
54:     if os.path.exists(avi):
55:         os.remove(avi)
56:     args = [rh.GODOT, "--path", rh.CLIENT, "--write-movie", avi, "--fixed-fps", str(FPS), "--resolution", f"{WIDTH}x{HEIGHT}", "--",
57:             f"--rw-run={run_file}", f"--rw-record={record}", f"--rw-test-service={service_url}", f"--rw-service={service_url}",
58:             f"--rw-checkpoints={cp_dir}"]
59:     proc = subprocess.Popen(args, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
60:     try:
61:         out, _ = proc.communicate(timeout=CLIENT_TIMEOUT_S)
62:     except subprocess.TimeoutExpired:
63:         # The WinGet shim starts the engine as a child; killing only the shim leaves the engine filming (11 Oct).
64:         subprocess.run(["taskkill", "/PID", str(proc.pid), "/T", "/F"], capture_output=True)
65:         out, _ = proc.communicate()
66:         out = (out or "") + f"\nclient timed out after {CLIENT_TIMEOUT_S} s; process tree stopped"
67:     return subprocess.CompletedProcess(args, proc.returncode, out, ""), avi, cp_dir
68: 
69: 
70: def avi_frames(path):
71:     """(declared, present): dwTotalFrames from the AVI main header and the video frame chunks actually present in the
72:     movi list. None if the file is not an AVI with a main header. A header alone proves nothing: a film cut after its
73:     header still declares every frame, so the chunks are counted. Whether each chunk is a picture is film_decode's job."""
74:     try:
75:         with open(path, "rb") as f:
76:             data = f.read()
77:     except OSError:
78:         return None
79:     if len(data) < 12 or data[:4] != b"RIFF" or data[8:12] != b"AVI ":
80:         return None
81:     declared, present, pos = None, 0, 12
82:     while pos + 8 <= len(data):
83:         tag, size = data[pos:pos + 4], struct.unpack("<I", data[pos + 4:pos + 8])[0]
84:         if tag == b"LIST":
85:             kind = data[pos + 8:pos + 12]
86:             if kind == b"hdrl" and data[pos + 12:pos + 16] == b"avih":
87:                 declared = struct.unpack("<I", data[pos + 36:pos + 40])[0]
88:             if kind == b"movi":
89:                 inner = pos + 12
90:                 end = min(pos + 8 + size, len(data))
91:                 while inner + 8 <= end:
92:                     sub, sub_size = data[inner:inner + 4], struct.unpack("<I", data[inner + 4:inner + 8])[0]
93:                     if sub[2:4] in (b"dc", b"db") and inner + 8 + sub_size <= len(data):
94:                         present += 1
95:                     inner += 8 + sub_size + (sub_size & 1)
96:         pos += 8 + size + (size & 1)
97:     return None if declared is None else (declared, present)
98: 
99: 
100: def film_decode(path):
101:     """(decoded, first_bad): how many video frame chunks of the AVI Godot's own JPEG decoder opens as a WIDTH x HEIGHT
102:     picture, and the first failure. client/harness/film_decode.gd does the decoding (review L1 round 4, finding 1: a
103:     structure walk accepted frames no decoder can open; the gate's Python has no image library, Godot is already the
104:     toolchain). Fails closed: if Godot cannot run, nothing counts as decoded."""
105:     try:
106:         r = subprocess.run([rh.GODOT, "--headless", "--path", rh.CLIENT, "--script", "res://harness/film_decode.gd", "--",
107:                             os.path.abspath(path), str(WIDTH), str(HEIGHT)], capture_output=True, text=True, timeout=300)
108:     except (OSError, subprocess.TimeoutExpired) as e:
109:         return 0, f"film decoder did not run: {type(e).__name__}"
110:     for line in r.stdout.splitlines():
111:         if line.startswith("{"):
112:             out = json.loads(line)
113:             bad = out.get("first_bad")
114:             return int(out.get("decoded", 0)), (f"frame {bad['index']} {bad['reason']}" if bad else None)
115:     return 0, f"film decoder printed no result (exit {r.returncode})"
116: 
117: 
118: PNG_SIG = b"\x89PNG\r\n\x1a\n"
119: PNG_CHANNELS = {0: 1, 2: 3, 3: 1, 4: 2, 6: 4}  # colour type -> samples per pixel
120: 
121: 
122: def png_read(path):
123:     """(width, height, distinct colour count capped at MIN_COLOURS + 1) of an 8-bit non-interlaced PNG, read with the
124:     standard library only (the done gate runs this file without the user's site-packages, so no Pillow). Raises ValueError
125:     on anything that is not such a PNG. Counting stops as soon as more than MIN_COLOURS colours are seen."""
126:     with open(path, "rb") as f:
127:         data = f.read()
128:     if data[:8] != PNG_SIG:
129:         raise ValueError("not a PNG")
130:     pos, width, height, depth, ctype, interlace, idat = 8, 0, 0, 0, 0, 0, []
131:     while pos + 8 <= len(data):
132:         length, kind = struct.unpack(">I4s", data[pos:pos + 8])
133:         body = data[pos + 8:pos + 8 + length]
134:         if kind == b"IHDR":
135:             width, height, depth, ctype, _, _, interlace = struct.unpack(">IIBBBBB", body)
136:         elif kind == b"IDAT":
137:             idat.append(body)
138:         elif kind == b"IEND":
139:             break
140:         pos += 12 + length
141:     if depth != 8 or ctype not in PNG_CHANNELS or interlace != 0:
142:         raise ValueError(f"unsupported PNG (bit depth {depth}, colour type {ctype}, interlace {interlace})")
143:     bpp = PNG_CHANNELS[ctype]
144:     stride = width * bpp
145:     raw = zlib.decompress(b"".join(idat))
146:     if len(raw) != (stride + 1) * height:
147:         raise ValueError("PNG image data is truncated")
148:     prev = bytearray(stride)
149:     colours = set()
150:     for y in range(height):
151:         start = y * (stride + 1)
152:         ftype = raw[start]
153:         cur = bytearray(raw[start + 1:start + 1 + stride])
154:         if ftype == 1:
155:             for i in range(bpp, stride):
156:                 cur[i] = (cur[i] + cur[i - bpp]) & 0xFF
157:         elif ftype == 2:
158:             for i in range(stride):
159:                 cur[i] = (cur[i] + prev[i]) & 0xFF
160:         elif ftype == 3:
161:             for i in range(stride):
162:                 cur[i] = (cur[i] + ((cur[i - bpp] if i >= bpp else 0) + prev[i]) // 2) & 0xFF
163:         elif ftype == 4:
164:             for i in range(stride):
165:                 a = cur[i - bpp] if i >= bpp else 0
166:                 b = prev[i]
167:                 c = prev[i - bpp] if i >= bpp else 0
168:                 pa, pb, pc = abs(b - c), abs(a - c), abs(a + b - 2 * c)
169:                 pred = a if pa <= pb and pa <= pc else (b if pb <= pc else c)
170:                 cur[i] = (cur[i] + pred) & 0xFF
171:         elif ftype != 0:
172:             raise ValueError(f"PNG row {y} has unknown filter type {ftype}")
173:         if len(colours) <= MIN_COLOURS:
174:             colours.update(bytes(cur[i:i + bpp]) for i in range(0, stride, bpp))
175:         prev = cur
176:     return width, height, len(colours)
177: 
178: 
179: def png_write_solid(path, width, height, rgb):
180:     """Writes a single-colour 8-bit RGB PNG (used by the controls; replaces Pillow's Image.new)."""
181:     def chunk(kind, body):
182:         return struct.pack(">I", len(body)) + kind + body + struct.pack(">I", zlib.crc32(kind + body) & 0xFFFFFFFF)
183:     row = b"\x00" + bytes(rgb) * width
184:     png = PNG_SIG + chunk(b"IHDR", struct.pack(">IIBBBBB", width, height, 8, 2, 0, 0, 0))
185:     png += chunk(b"IDAT", zlib.compress(row * height)) + chunk(b"IEND", b"")
186:     with open(path, "wb") as f:
187:         f.write(png)
188: 
189: 
190: def png_check(path):
191:     """None if the frame is a real rendered frame at the run resolution; otherwise the reason."""
192:     if not os.path.isfile(path):
193:         return f"frame missing: {os.path.basename(path)}"
194:     try:
195:         width, height, colours = png_read(path)
196:     except (OSError, ValueError, zlib.error, struct.error) as e:
197:         return f"frame unreadable: {os.path.basename(path)} ({e})"
198:     if (width, height) != (WIDTH, HEIGHT):
199:         return f"frame {os.path.basename(path)} is {width}x{height}, expected {WIDTH}x{HEIGHT}"
200:     if colours <= MIN_COLOURS:
201:         return f"frame {os.path.basename(path)} is blank: {colours} distinct colours, a rendered frame has more than {MIN_COLOURS}"
202:     return None
203: 
204: 
205: def expected_display(state):
206:     """What the HUD and area labels must show for a service state: every value from the state, NONE where the state holds none."""
207:     business = state.get("business") if isinstance(state.get("business"), dict) else None
208:     stats = {label: (str(int(business["stats"][key])) if business and isinstance(business.get("stats"), dict) and key in business["stats"] else NONE)
209:              for key, label in STATS.items()}
210:     a = business.get("address") if business and isinstance(business.get("address"), dict) else None
211:     labels = {}
212:     areas = state.get("homeBase", {}).get("areas", []) if isinstance(state.get("homeBase"), dict) else []
213:     for area_id in AREAS:
37: | CARSI | https://carsi.com.au/ | Online CEC platform for Australian restoration pros | Web | not read | Appeared in a search result; I did not open it |
38: | Polygon Group UK water training facility | https://www.polygongroup.com/case-studies/training-facility-for-water-damage/ | Physical simulation facility | In person | not shown | Same flood-house idea |
39: 
40: Not restoration, but VR fire-safety trainers exist (https://pro-xr.com/en_us/fast-xr-fire-training-simulator-ar-vr/ FAST XR, Meta Quest 3, scenario editor, debrief, 12-month licence bundle; https://www.e-xtinguisher.com/en/ 58+ scenarios). Pattern worth copying: scenario editor plus end-of-scenario debrief. Prices not shown.
41: 
42: Unreliable: https://garanord.md/future-trends-how-vr-will-shape-the-restoration-industry/ names "SimuRestore", "RestorationVR360", "CT7 Academy VR courses" and statistics with no sources. Reads like SEO filler. I did not verify any of those products exist. Ignore.
43: 
44: ### 2b. Job software that a training game would imitate
111: ## 5. What I could not check
112: 
113: - No Firecrawl MCP tool exists in this session. The Firecrawl CLI worked for four searches; I did not scrape or crawl any page with it.
114: - No page was fetched in full. Prices come from search excerpts; Encircle and Albi prices were repeated by two sources each, others are single-source. XactRestore, DryTrack Pro, Quinn, Zack-affiliated alternatives showed no prices.
115: - Found no VR/game water-damage trainer, but searched only about 8 times; absence is "not found in those searches", not "does not exist". Did not search Steam or itch exhaustively, YouTube, or app stores, and did not open CARSI.
116: - rea: did not read `licenses/`, `third_party/` or docs/; did not evaluate its safety by running it. Fork count 22,452 vs 102k stars is unexplained.
117: - Licences for Godot addons came from GitHub metadata or page text; I did not open each LICENSE file. Sky3D reports NOASSERTION. Saturn Water Pro price unread.
118: - psychrolib's JS build and npm package were not inspected; last push is 2023.
119: - Listicles (gitnux, worldmetrics, contractorplus, garanord) are low-quality; used only to name products.
120: - Did not check S500 numbers against the standard; docs/research/IICRC-S500-facts.md is the in-repo source.
121: - One bash loop was blocked by the repo's pretool gate (shell expansion next to a gated tool); I reran the searches as plain commands.
1: {
2:   "schema": "done/1",
3:   "work_id": "w_2a248b5175ae",
4:   "version": 10,
5:   "supersedes": "w_30d324a55062",
6:   "goal": "R4 photo mode on the L1 home base (docs/REALISM-GROWTH-PLAN.md, step R4): named camera views for review frames: the wide view, one view per area (office, dispatch, equipment bay, drying storage, vehicle area) and close-ups inside the equipment bay and drying storage at standing eye height; a separate photo run (client/harness/runs/l1-photo.json) creates the fictional business and saves one checkpoint frame per view, filmed and accepted with the display equal to the service state at every frame; the cleared L1 run, its checks and every other R1/R2 check pass unchanged; frames per view kept in receipts/R4. Camera poses only: no rule, service, HUD, mesh, material or lighting change. Local only, nothing pushed, no spend.",
7:   "created_at_utc": "2026-10-11T23:30:33Z",
8:   "identity_key": "main@C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.git",
9:   "baseline_observed": {
10:     "head": "4b2ebe8f28963fb92e8799ab520efa61278bc030",
11:     "branch": "main",
12:     "dirty_count": 2
13:   },
14:   "criteria": [
15:     {
16:       "id": "C1",
17:       "text": "Service worktree D:/ug-wt-rw-service: vitest for restoration-world passes (scenario incl. create-business accept/refuse with reason, service owner-role check and attempt-log reason, schema parity) and the strict type check passes",
18:       "recipe": "\"C:/Program Files/Python311/python.exe\" tools/service_check.py",
19:       "timeout": 600
20:     },
21:     {
22:       "id": "C2",
23:       "text": "client/core/rw_types.gd equals a fresh generation from world.schema.json byte for byte (business, homeBase, country, currency, area and address-reason enums included)",
24:       "recipe": "\"C:/Program Files/Python311/python.exe\" tools/check_types.py",
25:       "timeout": 300
26:     },
27:     {
28:       "id": "C3",
29:       "text": "Headless Godot 4.7.2 material audit: every material under res://assets/materials audited (textured kit materials bound to canonical textures, 1024 px, uv1_scale = 1 / physical size, normal_scale 1, tiling on; untextured equipment paint has empty slots); single-defect controls each raise their own finding",
30:       "recipe": "\"C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe\" --headless --path client --script res://harness/material_audit.gd -- --control",
31:       "timeout": 600
32:     },
33:     {
34:       "id": "C4",
35:       "text": "Headless Godot 4.7.2 scene audit of the home base: every MeshInstance3D comes from an audited kit or equipment .glb (no primitive placeholder meshes), every surface carries the audited material for its kind, kit and equipment surfaces carry metre UVs (every triangle edge as long in UV as in metres), on-screen triangle total under 150000, five area labels present; single-defect controls each raise their own finding",
36:       "recipe": "\"C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe\" --headless --path client --script res://harness/scene_audit.gd -- --control",
37:       "timeout": 600
38:     },
39:     {
40:       "id": "C5",
41:       "text": "Filmed L1 run against the isolated test service: run file l1-home-base.json with 4 actions and the ACC-1a..NEG-1 assertions is ACCEPTED by check_completion against the service attempt log; run.avi has frames; checkpoint PNGs wide, office, equipment-bay exist and are not blank; the HUD display snapshot equals the service state at every checkpoint; controls (altered display, missing PNG, blank PNG) are each rejected",
42:       "recipe": "\"C:/Program Files/Python311/python.exe\" tools/run_level.py client/harness/runs/l1-home-base.json --out %TEMP%\\rw-l1-verify",
43:       "timeout": 900
44:     },
45:     {
46:       "id": "C6",
47:       "text": "Headless Godot 4.7.2 look audit of the home base environment and sun (R1): sky background with a PhysicalSkyMaterial, ambient and reflected light from the sky, filmic tone map, SSAO, SDFGI, glow and fog on with fog density at most 0.01, sun shadows on with angular distance above 0 (soft shadows); one control per setting turns it off or changes it and each raises its own finding",
48:       "recipe": "\"C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe\" --headless --path client --script res://harness/look_audit.gd -- --control",
49:       "timeout": 600
50:     },
51:     {
52:       "id": "C7",
53:       "text": "Mesh inventory (R2): every kit and equipment .glb is in its manifest with matching sha256 and triangle count derived from the file; kit and equipment primitives carry UVs; each equipment piece's size, read from the GLB position bounds, is within 10 percent of its recorded real class dimensions on every axis; every closed part of every equipment piece has its faces pointing outward (positive signed volume); controls (unlisted file, wrong hash, wrong triangle count, missing UVs, equipment swap, piece at half scale, inside-out part, equipment without UVs) are each caught",
54:       "recipe": "\"C:/Program Files/Python311/python.exe\" tools/check_kit.py --control",
55:       "timeout": 300
56:     },
57:     {
58:       "id": "C8",
59:       "text": "Filmed R4 photo run against the isolated test service: run file l1-photo.json creates the fictional business and is ACCEPTED by check_completion against the service attempt log; one checkpoint frame per named view (wide, office, dispatch, equipment-bay, drying-storage, vehicle-area, equipment-close, storage-close) exists at 1920x1080 and is not blank; every film frame decodes; the display snapshot equals the service state at every checkpoint; the film controls are each rejected",
60:       "recipe": "\"C:/Program Files/Python311/python.exe\" tools/run_level.py client/harness/runs/l1-photo.json --out %TEMP%/rw-r4-verify",
61:       "timeout": 600
62:     }
63:   ]
64: }

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Command ffmpeg -ErrorAction SilentlyContinue | Select-Object -ExpandProperty Source; & 'C:/Program Files/Python311/python.exe' -B -c 'import importlib.util; print(\"Pillow:\", bool(importlib.util.find_spec(\"PIL\")))'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 exited 1 in 419ms:
C:\Users\Disaster Recovery 4\AppData\Local\Microsoft\WinGet\Links\ffmpeg.exe
  File "<string>", line 1
    import importlib.util; print(Pillow:, bool(importlib.util.find_spec(PIL)))
                                       ^
SyntaxError: invalid syntax

codex
The three Round 1 fixes hold in the current code and receipts. One new issue appears in the successful trace: 425 Vulkan presentation errors, despite completed captures. I’m decoding the retained film independently to check whether those errors affected the saved frames.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "& 'C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Links/ffmpeg.exe' -hide_banner -v error -xerror -i 'receipts/R4/run.avi' -map 0:v:0 -f null -" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 2044ms:
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
import sys, json, hashlib, pathlib, subprocess
sys.path.insert(0, 'tools')
import run_level as r
p=pathlib.Path('receipts/R4')
spec=json.loads(pathlib.Path('client/harness/runs/l1-photo.json').read_text())
rec=json.loads((p/'l1-photo.record.json').read_text())
s=json.loads((p/'level-run.json').read_text())
print('completion:', r.check_completion.check('client/harness/runs/l1-photo.json', str(p/'l1-photo.record.json'), str(p/'l1-photo.service-evidence.json'), s['client_exit'], attempts_before=s['attempts_before']))
print('display:',r.check_display(spec,rec))
for cp in spec['checkpoints']:
    path=p/'checkpoints'/(cp['name']+'.png')
    print(cp['name'],r.png_read(str(path)),r.png_check(str(path)))
print('film frames:',r.avi_frames(str(p/'run.avi')))
print('film hash matches:',hashlib.sha256((p/'run.avi').read_bytes()).hexdigest()==s['avi_sha256'])
c=json.loads(pathlib.Path('.claude/done/work/w_2a248b5175ae/contract.json').read_text())
b=json.loads(subprocess.check_output(['git','show','3804978:.claude/done/work/w_30d324a55062/contract.json'],text=True))
print('C1-C7 unchanged:', c['criteria'][:7]==b['criteria'][:7])
print('C8 control chars:',[ord(x) for x in c['criteria'][7]['recipe'] if ord(x)<32])
'@ | & 'C:/Program Files/Python311/python.exe' -B -" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$i=0; Get-Content -LiteralPath '"'client/levels/l1_home_base/home_base.gd' | ForEach-Object { "'$i++; "${i}: $_" }; Get-Content -LiteralPath '"'client/harness/runs/l1-photo.json'; Get-Content -LiteralPath 'client/harness/runs/l1-home-base.json'; Get-Content -LiteralPath 'client/project.godot'; git diff 3804978 -- client tools .claude/done" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 412ms:
1: class_name RWHomeBase
2: extends Node3D
3: ## L1 home base (UNI-2953). Builds the owner's home base from the audited room kit and materials, shows the state
4: ## the service holds (and nothing else), and plays the owner camera: a wide shot that tilts and zooms to the building.
5: ## Rules live in the service; this scene renders. The scene audit (harness/scene_audit.gd) walks build_world().
6: 
7: const KIT := "res://assets/kit/"
8: const EQUIPMENT := "res://assets/equipment/"
9: const MATERIALS := {
10: 	"floor": "res://assets/materials/concrete_floor.tres",
11: 	"wall": "res://assets/materials/beige_wall.tres",
12: 	"equipment": "res://assets/materials/equipment_paint.tres",
13: }
14: ## The material every mesh file takes. The scene audit refuses a mesh whose file is not listed here.
15: const KIND := {
16: 	"floor_2x2.glb": "floor", "ceiling_2x2.glb": "floor", "wall_2.glb": "wall", "wall_door_2.glb": "wall", "corner_post.glb": "wall",
17: 	"air_mover.glb": "equipment", "dehumidifier.glb": "equipment", "moisture_meter.glb": "equipment",
18: }
19: ## Metres on the kit's 2 m grid, y up, z toward the camera. Area ids are the service's (RWTypes.AREAID_*).
20: ## Building: office and equipment bay at the back (z 0..4), dispatch and drying storage at the front (z 4..6),
21: ## vehicle area an open slab east of the bay (x 8..14).
22: const AREAS := {
23: 	"office": {"floors": [[1, 1], [3, 1], [1, 3], [3, 3]], "anchor": [2, 2]},
24: 	"dispatch": {"floors": [[1, 5], [3, 5]], "anchor": [2, 5]},
25: 	"equipment-bay": {"floors": [[5, 1], [7, 1], [5, 3], [7, 3]], "anchor": [6, 2]},
26: 	"drying-storage": {"floors": [[5, 5], [7, 5]], "anchor": [6, 5]},
27: 	"vehicle-area": {"floors": [[9, 1], [11, 1], [13, 1], [9, 3], [11, 3], [13, 3]], "anchor": [11, 2]},
28: }
29: ## [file, x, z, rotation about y in degrees]. Walls along x have rotation 0; walls along z have 90.
30: const WALLS := [
31: 	["wall_2.glb", 1, 0, 0], ["wall_2.glb", 3, 0, 0], ["wall_2.glb", 5, 0, 0], ["wall_2.glb", 7, 0, 0],
32: 	["wall_door_2.glb", 1, 6, 0], ["wall_2.glb", 3, 6, 0], ["wall_door_2.glb", 5, 6, 0], ["wall_2.glb", 7, 6, 0],
33: 	["wall_door_2.glb", 1, 4, 0], ["wall_2.glb", 3, 4, 0], ["wall_2.glb", 5, 4, 0], ["wall_door_2.glb", 7, 4, 0],
34: 	["wall_2.glb", 0, 1, 90], ["wall_2.glb", 0, 3, 90], ["wall_2.glb", 0, 5, 90],
35: 	["wall_door_2.glb", 8, 1, 90], ["wall_2.glb", 8, 3, 90], ["wall_2.glb", 8, 5, 90],
36: 	["wall_door_2.glb", 4, 1, 90], ["wall_2.glb", 4, 3, 90], ["wall_2.glb", 4, 5, 90],
37: ]
38: const POSTS := [[0, 0], [4, 0], [8, 0], [0, 4], [4, 4], [8, 4], [0, 6], [4, 6], [8, 6]]
39: ## [file, x, z, rotation]. Equipment bay holds the working set; drying storage holds the spares.
40: const EQUIPMENT_PLACES := [
41: 	["air_mover.glb", 4.7, 0.8, 0], ["air_mover.glb", 5.5, 0.8, 30], ["dehumidifier.glb", 7.3, 1.0, 0], ["moisture_meter.glb", 6.0, 2.6, 0],
42: 	["dehumidifier.glb", 4.75, 5.2, 0], ["dehumidifier.glb", 5.45, 5.2, 0], ["air_mover.glb", 7.2, 5.0, 90],
43: ]
44: ## Camera poses: [position, look-at target, fov]. The owner camera opens on wide-start and tilts and zooms to wide.
45: const VIEWS := {
46: 	"wide-start": [Vector3(7.0, 18.0, 28.0), Vector3(7.0, 0.0, 3.0), 70.0],
47: 	"wide": [Vector3(7.0, 9.0, 14.0), Vector3(7.0, 0.5, 3.0), 45.0],
48: 	"office": [Vector3(2.0, 9.0, 6.5), Vector3(2.0, 0.0, 2.0), 50.0],
49: 	"equipment-bay": [Vector3(6.0, 8.0, 6.5), Vector3(6.0, 0.0, 2.0), 50.0],
50: 	## R4 photo mode: one view per remaining area, and close-ups from standing eye height inside two rooms (walls are 3 m).
51: 	"dispatch": [Vector3(2.0, 8.0, 9.5), Vector3(2.0, 0.0, 5.0), 50.0],
52: 	"drying-storage": [Vector3(6.0, 8.0, 9.5), Vector3(6.0, 0.0, 5.0), 50.0],
53: 	"vehicle-area": [Vector3(11.0, 9.0, 8.5), Vector3(11.0, 0.0, 2.0), 50.0],
54: 	"equipment-close": [Vector3(6.0, 1.9, 3.75), Vector3(6.0, 0.0, 1.7), 60.0],
55: 	"storage-close": [Vector3(7.7, 1.6, 5.5), Vector3(5.1, 0.6, 5.1), 60.0],
56: }
57: const ENVIRONMENT := "res://assets/environment/training_room_env.tres"
58: const TILT_ZOOM_S := 3.0
59: const VIEW_MOVE_S := 1.0
60: const REFRESH_S := 1.0
61: 
62: signal camera_arrived
63: 
64: var _client: RWServiceClient
65: var _hud: RWHud
66: var _cam: Camera3D
67: var _labels := {}
68: var _from: Array = []
69: var _to: Array = []
70: var _t := 0.0
71: var _dur := 0.0
72: var _moving := false
73: 
74: 
75: func _ready() -> void:
76: 	add_child(build_world())
77: 	add_child(build_environment())
78: 	add_child(build_sun())
79: 	_cam = Camera3D.new()
80: 	add_child(_cam)
81: 	_cam.make_current()
82: 	_set_pose(VIEWS["wide-start"])
83: 	_hud = RWHud.new()
84: 	add_child(_hud)
85: 	var url: String = load("res://core/boot.gd").user_arg("--rw-service=")
86: 	_client = RWServiceClient.new(url)
87: 	add_child(_client)
88: 	_client.state_changed.connect(_show)
89: 	var timer := Timer.new()
90: 	timer.wait_time = REFRESH_S
91: 	timer.autostart = true
92: 	timer.timeout.connect(func() -> void: _client.refresh())
93: 	add_child(timer)
94: 	await refresh()
95: 	await show_view("wide", TILT_ZOOM_S)
96: 
97: 
98: ## The sky, ambient light, tone map and post effects (R1 lighting pass). The look audit (harness/look_audit.gd) checks it.
99: static func build_environment() -> WorldEnvironment:
100: 	var env := WorldEnvironment.new()
101: 	env.name = "Environment"
102: 	env.environment = load(ENVIRONMENT)
103: 	return env
104: 
105: 
106: ## Late-morning Queensland sun: warm, soft-edged shadows (angular distance), shadows out to the vehicle area.
107: ## The physical sky takes its sun position and colour from this light.
108: static func build_sun() -> DirectionalLight3D:
109: 	var sun := DirectionalLight3D.new()
110: 	sun.name = "Sun"
111: 	sun.rotation_degrees = Vector3(-55, 35, 0)
112: 	sun.light_color = Color(1.0, 0.96, 0.9)
113: 	sun.light_energy = 1.3
114: 	sun.light_angular_distance = 0.5
115: 	sun.shadow_enabled = true
116: 	sun.directional_shadow_max_distance = 60.0
117: 	return sun
118: 
119: 
120: ## Builds the geometry and the five area anchors with their labels. Deterministic; needs no scene tree or service.
121: func build_world() -> Node3D:
122: 	var world := Node3D.new()
123: 	world.name = "World"
124: 	for id in AREAS:
125: 		var area := Node3D.new()
126: 		area.name = "area_" + id  # ":" is not allowed in a node name
127: 		var anchor: Array = AREAS[id]["anchor"]
128: 		area.position = Vector3(anchor[0], 0, anchor[1])
129: 		world.add_child(area)
130: 		for cell in AREAS[id]["floors"]:
131: 			world.add_child(_place("floor_2x2.glb", cell[0], cell[1], 0))
132: 		var label := Label3D.new()
133: 		label.name = "label_" + id
134: 		label.text = ""
135: 		label.font_size = 64
136: 		label.pixel_size = 0.005
137: 		label.outline_size = 12
138: 		label.billboard = BaseMaterial3D.BILLBOARD_ENABLED
139: 		label.position = Vector3(anchor[0], 1.5 if id == "vehicle-area" else 3.4, anchor[1])
140: 		world.add_child(label)
141: 	for w in WALLS:
142: 		world.add_child(_place(w[0], w[1], w[2], w[3]))
143: 	for p in POSTS:
144: 		world.add_child(_place("corner_post.glb", p[0], p[1], 0))
145: 	for e in EQUIPMENT_PLACES:
146: 		world.add_child(_place(e[0], e[1], e[2], e[3]))
147: 	return world
148: 
149: 
150: ## One kit or equipment piece at (x, z) on the floor, with the audited material for its kind on every surface.
151: func _place(file: String, x: float, z: float, rot_deg: float) -> Node3D:
152: 	var dir := EQUIPMENT if KIND[file] == "equipment" else KIT
153: 	var piece: Node3D = (load(dir + file) as PackedScene).instantiate()
154: 	piece.position = Vector3(x, 0, z)
155: 	piece.rotation_degrees = Vector3(0, rot_deg, 0)
156: 	var mat: Material = load(MATERIALS[KIND[file]])
157: 	for mi in _meshes(piece, []):
158: 		for i in mi.mesh.get_surface_count():
159: 			mi.set_surface_override_material(i, mat)
160: 	return piece
161: 
162: 
163: static func _meshes(node: Node, out: Array) -> Array:
164: 	if node is MeshInstance3D:
165: 		out.append(node)
166: 	for child in node.get_children():
167: 		_meshes(child, out)
168: 	return out
169: 
170: 
171: ## Reads the service and renders what it returned.
172: func refresh() -> Dictionary:
173: 	return await _client.refresh()
174: 
175: 
176: func _show(state: Dictionary) -> void:
177: 	_hud.show_state(state)
178: 	var areas: Array = []
179: 	if typeof(state.get("homeBase")) == TYPE_DICTIONARY:
180: 		areas = state.homeBase.get("areas", [])
181: 	for id in AREAS:
182: 		var text := ""
183: 		for a in areas:
184: 			if typeof(a) == TYPE_DICTIONARY and a.get("id") == id:
185: 				text = String(a.get("label", ""))
186: 		var label: Label3D = get_node_or_null("World/label_" + id)
187: 		if label != null:
188: 			label.text = text
189: 
190: 
191: ## Exactly what is on screen: HUD values plus the five area labels. A checker compares this with the service state.
192: func displayed_state() -> Dictionary:
193: 	var shown := _hud.displayed()
194: 	var labels := {}
195: 	for id in AREAS:
196: 		var label: Label3D = get_node_or_null("World/label_" + id)
197: 		labels[id] = label.text if label != null else ""
198: 	shown["area_labels"] = labels
199: 	return shown
200: 
201: 
202: ## Moves the owner camera to a named view over `seconds`, then returns.
203: func show_view(view: String, seconds: float = VIEW_MOVE_S) -> void:
204: 	if not VIEWS.has(view):
205: 		push_error("unknown camera view: " + view)
206: 		return
207: 	_from = [_cam.position, _target(), _cam.fov]
208: 	_to = VIEWS[view]
209: 	_t = 0.0
210: 	_dur = maxf(seconds, 0.001)
211: 	_moving = true
212: 	await camera_arrived
213: 
214: 
215: ## Returns once the opening tilt-and-zoom (or any camera move) has finished.
216: func camera_ready() -> void:
217: 	if _moving:
218: 		await camera_arrived
219: 
220: 
221: func _process(delta: float) -> void:
222: 	if not _moving:
223: 		return
224: 	_t = minf(_t + delta, _dur)
225: 	var k := smoothstep(0.0, 1.0, _t / _dur)
226: 	_set_pose([_from[0].lerp(_to[0], k), _from[1].lerp(_to[1], k), lerpf(_from[2], _to[2], k)])
227: 	if _t >= _dur:
228: 		_moving = false
229: 		camera_arrived.emit()
230: 
231: 
232: func _set_pose(pose: Array) -> void:
233: 	_cam.position = pose[0]
234: 	_cam.look_at(pose[1])
235: 	_cam.fov = pose[2]
236: 	set_meta("look_target", pose[1])
237: 
238: 
239: func _target() -> Vector3:
240: 	return get_meta("look_target", Vector3.ZERO)
{
  "run_id": "l1-photo",
  "purpose": "R4 photo mode (docs/REALISM-GROWTH-PLAN.md): the owner creates the fictional business, then the camera visits every named view of the home base and one frame is saved per view for review. The L1 checks stay in l1-home-base.json; this run only re-asserts what the frames depend on.",
  "setup": {"goto": "briefing"},
  "actions": [
    {"raw": {"id": "photo-create", "expectedRevision": 0, "type": "create-business", "name": "Fictional Restorers Pty Ltd",
             "address": {"line1": "12 Fictional Road", "suburb": "Fortitude Valley", "region": "QLD", "postcode": "4006", "country": "AU"}}}
  ],
  "assertions": [
    {"after_action": 0, "path": "business", "equals": null},
    {"after_action": 1, "response": "status", "equals": 200},
    {"after_action": 1, "path": "business.name", "equals": "Fictional Restorers Pty Ltd"},
    {"after_action": 1, "path": "homeBase.areas", "equals": [
      {"id": "office", "label": "Office"}, {"id": "dispatch", "label": "Dispatch"}, {"id": "equipment-bay", "label": "Equipment bay"},
      {"id": "vehicle-area", "label": "Vehicle area"}, {"id": "drying-storage", "label": "Drying storage"}]},
    {"after_action": 1, "path": "revision", "equals": 1},
    {"after_action": 1, "path": "source", "equals": "simulation"}
  ],
  "checkpoints": [
    {"name": "wide", "after_action": 1, "camera": "wide"},
    {"name": "office", "after_action": 1, "camera": "office"},
    {"name": "dispatch", "after_action": 1, "camera": "dispatch"},
    {"name": "equipment-bay", "after_action": 1, "camera": "equipment-bay"},
    {"name": "drying-storage", "after_action": 1, "camera": "drying-storage"},
    {"name": "vehicle-area", "after_action": 1, "camera": "vehicle-area"},
    {"name": "equipment-close", "after_action": 1, "camera": "equipment-close"},
    {"name": "storage-close", "after_action": 1, "camera": "storage-close"}
  ]
}
{
  "run_id": "l1-home-base",
  "purpose": "L1 (UNI-2953): the owner creates a fictional business profile. The service owns the address rule (Australia or New Zealand only), the currency, the time zone, the four separate stats and the five home-base areas; the client displays them. Checks ACC-1a, ACC-1b, NEG-1 and RUL-1 of docs/checks/L1-exact-checks.md; ACC-1c and ACC-1d are read from the film and the display snapshots.",
  "setup": {"goto": "briefing"},
  "actions": [
    {"raw": {"id": "l1-create", "expectedRevision": 0, "type": "create-business", "name": "Fictional Restorers Pty Ltd",
             "address": {"line1": "12 Fictional Road", "suburb": "Fortitude Valley", "region": "QLD", "postcode": "4006", "country": "AU"}}},
    {"raw": {"id": "l1-abroad", "expectedRevision": 1, "type": "create-business", "name": "Offshore Restorers",
             "address": {"line1": "1 Example Street", "suburb": "Springfield", "region": "OR", "postcode": "97477", "country": "US"}}},
    {"raw": {"id": "l1-missing", "expectedRevision": 1, "type": "create-business", "name": "Incomplete Restorers",
             "address": {"line1": "3 Fictional Lane", "suburb": "Newmarket", "region": "QLD", "country": "AU"}}},
    {"raw": {"id": "l1-second", "expectedRevision": 1, "type": "create-business", "name": "Second Restorers",
             "address": {"line1": "9 Fictional Street", "suburb": "Ponsonby", "region": "Auckland", "postcode": "1011", "country": "NZ"}}}
  ],
  "assertions": [
    {"after_action": 0, "path": "business", "equals": null},
    {"after_action": 0, "path": "homeBase", "equals": null},
    {"after_action": 1, "response": "status", "equals": 200},
    {"after_action": 1, "path": "business.name", "equals": "Fictional Restorers Pty Ltd"},
    {"after_action": 1, "path": "business.address.country", "equals": "AU"},
    {"after_action": 1, "path": "business.address.region", "equals": "QLD"},
    {"after_action": 1, "path": "business.address.postcode", "equals": "4006"},
    {"after_action": 1, "path": "business.currency", "equals": "AUD"},
    {"after_action": 1, "path": "business.timeZone", "equals": "Australia/Brisbane"},
    {"after_action": 1, "path": "business.stats.reputation", "equals": 0},
    {"after_action": 1, "path": "business.stats.businessCredits", "equals": 0},
    {"after_action": 1, "path": "business.stats.capability", "equals": 0},
    {"after_action": 1, "path": "business.stats.industryContribution", "equals": 0},
    {"after_action": 1, "path": "homeBase.areas", "equals": [
      {"id": "office", "label": "Office"}, {"id": "dispatch", "label": "Dispatch"}, {"id": "equipment-bay", "label": "Equipment bay"},
      {"id": "vehicle-area", "label": "Vehicle area"}, {"id": "drying-storage", "label": "Drying storage"}]},
    {"after_action": 1, "path": "revision", "equals": 1},
    {"after_action": 1, "path": "stage", "equals": "briefing"},
    {"after_action": 2, "response": "status", "equals": 400},
    {"after_action": 2, "response": "code", "equals": "invalid-address"},
    {"after_action": 2, "response": "reason", "equals": "country-outside-au-nz"},
    {"after_action": 2, "path": "revision", "equals": 1},
    {"after_action": 2, "path": "business.name", "equals": "Fictional Restorers Pty Ltd"},
    {"after_action": 3, "response": "status", "equals": 400},
    {"after_action": 3, "response": "code", "equals": "invalid-command"},
    {"after_action": 3, "path": "revision", "equals": 1},
    {"after_action": 4, "response": "status", "equals": 409},
    {"after_action": 4, "response": "code", "equals": "invalid-stage"},
    {"after_action": 4, "path": "revision", "equals": 1},
    {"after_action": 4, "path": "business.address.country", "equals": "AU"},
    {"after_action": 4, "path": "source", "equals": "simulation"},
    {"after_action": 4, "path": "professionalEvidence", "equals": "not-assessed"}
  ],
  "checkpoints": [
    {"name": "wide", "after_action": 1, "camera": "wide"},
    {"name": "office", "after_action": 3, "camera": "office"},
    {"name": "equipment-bay", "after_action": 4, "camera": "equipment-bay"}
  ]
}
; Engine configuration file.
; Restoration World client. Renders, captures input, sends commands. Owns no rules.

config_version=5

[application]

config/name="Restoration World"
run/main_scene="res://levels/l1_home_base/home_base.tscn"
config/features=PackedStringArray("4.7", "Forward Plus")

[autoload]

Boot="*res://core/boot.gd"

[display]

window/size/viewport_width=1920
window/size/viewport_height=1080
window/size/no_focus.movie=true

[rendering]

renderer/rendering_method="forward_plus"
diff --git a/.claude/done/ACTIVE.json b/.claude/done/ACTIVE.json
index a04ffce..b1f03e3 100644
--- a/.claude/done/ACTIVE.json
+++ b/.claude/done/ACTIVE.json
@@ -1,7 +1,7 @@
 {
   "schema": "done/1",
   "by_identity": {
-    "main@C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.git": "w_30d324a55062"
+    "main@C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.git": "w_2a248b5175ae"
   },
   "created_at_utc": "2026-10-11T01:11:17Z"
 }
\ No newline at end of file
diff --git a/.claude/done/work/w_2a248b5175ae/contract.json b/.claude/done/work/w_2a248b5175ae/contract.json
new file mode 100644
index 0000000..47c27fb
--- /dev/null
+++ b/.claude/done/work/w_2a248b5175ae/contract.json
@@ -0,0 +1,64 @@
+{
+  "schema": "done/1",
+  "work_id": "w_2a248b5175ae",
+  "version": 10,
+  "supersedes": "w_30d324a55062",
+  "goal": "R4 photo mode on the L1 home base (docs/REALISM-GROWTH-PLAN.md, step R4): named camera views for review frames: the wide view, one view per area (office, dispatch, equipment bay, drying storage, vehicle area) and close-ups inside the equipment bay and drying storage at standing eye height; a separate photo run (client/harness/runs/l1-photo.json) creates the fictional business and saves one checkpoint frame per view, filmed and accepted with the display equal to the service state at every frame; the cleared L1 run, its checks and every other R1/R2 check pass unchanged; frames per view kept in receipts/R4. Camera poses only: no rule, service, HUD, mesh, material or lighting change. Local only, nothing pushed, no spend.",
+  "created_at_utc": "2026-10-11T23:30:33Z",
+  "identity_key": "main@C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.git",
+  "baseline_observed": {
+    "head": "4b2ebe8f28963fb92e8799ab520efa61278bc030",
+    "branch": "main",
+    "dirty_count": 2
+  },
+  "criteria": [
+    {
+      "id": "C1",
+      "text": "Service worktree D:/ug-wt-rw-service: vitest for restoration-world passes (scenario incl. create-business accept/refuse with reason, service owner-role check and attempt-log reason, schema parity) and the strict type check passes",
+      "recipe": "\"C:/Program Files/Python311/python.exe\" tools/service_check.py",
+      "timeout": 600
+    },
+    {
+      "id": "C2",
+      "text": "client/core/rw_types.gd equals a fresh generation from world.schema.json byte for byte (business, homeBase, country, currency, area and address-reason enums included)",
+      "recipe": "\"C:/Program Files/Python311/python.exe\" tools/check_types.py",
+      "timeout": 300
+    },
+    {
+      "id": "C3",
+      "text": "Headless Godot 4.7.2 material audit: every material under res://assets/materials audited (textured kit materials bound to canonical textures, 1024 px, uv1_scale = 1 / physical size, normal_scale 1, tiling on; untextured equipment paint has empty slots); single-defect controls each raise their own finding",
+      "recipe": "\"C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe\" --headless --path client --script res://harness/material_audit.gd -- --control",
+      "timeout": 600
+    },
+    {
+      "id": "C4",
+      "text": "Headless Godot 4.7.2 scene audit of the home base: every MeshInstance3D comes from an audited kit or equipment .glb (no primitive placeholder meshes), every surface carries the audited material for its kind, kit and equipment surfaces carry metre UVs (every triangle edge as long in UV as in metres), on-screen triangle total under 150000, five area labels present; single-defect controls each raise their own finding",
+      "recipe": "\"C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe\" --headless --path client --script res://harness/scene_audit.gd -- --control",
+      "timeout": 600
+    },
+    {
+      "id": "C5",
+      "text": "Filmed L1 run against the isolated test service: run file l1-home-base.json with 4 actions and the ACC-1a..NEG-1 assertions is ACCEPTED by check_completion against the service attempt log; run.avi has frames; checkpoint PNGs wide, office, equipment-bay exist and are not blank; the HUD display snapshot equals the service state at every checkpoint; controls (altered display, missing PNG, blank PNG) are each rejected",
+      "recipe": "\"C:/Program Files/Python311/python.exe\" tools/run_level.py client/harness/runs/l1-home-base.json --out %TEMP%\\rw-l1-verify",
+      "timeout": 900
+    },
+    {
+      "id": "C6",
+      "text": "Headless Godot 4.7.2 look audit of the home base environment and sun (R1): sky background with a PhysicalSkyMaterial, ambient and reflected light from the sky, filmic tone map, SSAO, SDFGI, glow and fog on with fog density at most 0.01, sun shadows on with angular distance above 0 (soft shadows); one control per setting turns it off or changes it and each raises its own finding",
+      "recipe": "\"C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe\" --headless --path client --script res://harness/look_audit.gd -- --control",
+      "timeout": 600
+    },
+    {
+      "id": "C7",
+      "text": "Mesh inventory (R2): every kit and equipment .glb is in its manifest with matching sha256 and triangle count derived from the file; kit and equipment primitives carry UVs; each equipment piece's size, read from the GLB position bounds, is within 10 percent of its recorded real class dimensions on every axis; every closed part of every equipment piece has its faces pointing outward (positive signed volume); controls (unlisted file, wrong hash, wrong triangle count, missing UVs, equipment swap, piece at half scale, inside-out part, equipment without UVs) are each caught",
+      "recipe": "\"C:/Program Files/Python311/python.exe\" tools/check_kit.py --control",
+      "timeout": 300
+    },
+    {
+      "id": "C8",
+      "text": "Filmed R4 photo run against the isolated test service: run file l1-photo.json creates the fictional business and is ACCEPTED by check_completion against the service attempt log; one checkpoint frame per named view (wide, office, dispatch, equipment-bay, drying-storage, vehicle-area, equipment-close, storage-close) exists at 1920x1080 and is not blank; every film frame decodes; the display snapshot equals the service state at every checkpoint; the film controls are each rejected",
+      "recipe": "\"C:/Program Files/Python311/python.exe\" tools/run_level.py client/harness/runs/l1-photo.json --out %TEMP%/rw-r4-verify",
+      "timeout": 600
+    }
+  ]
+}
\ No newline at end of file
diff --git a/.claude/done/work/w_2a248b5175ae/lock.json b/.claude/done/work/w_2a248b5175ae/lock.json
new file mode 100644
index 0000000..796b497
--- /dev/null
+++ b/.claude/done/work/w_2a248b5175ae/lock.json
@@ -0,0 +1,9 @@
+{
+  "schema": "done/1",
+  "work_id": "w_2a248b5175ae",
+  "contract_digest": "966a8b358c11f43fe48b71510bb974bca5cf2dda1309b4b2954f4109885a586f",
+  "baseline_head": "4b2ebe8f28963fb92e8799ab520efa61278bc030",
+  "identity_key": "main@C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.git",
+  "locked_at_utc": "2026-10-11T23:30:40Z",
+  "criteria_count": 8
+}
\ No newline at end of file
diff --git a/client/debug/run_executor.gd b/client/debug/run_executor.gd
index 325703c..c45c069 100644
--- a/client/debug/run_executor.gd
+++ b/client/debug/run_executor.gd
@@ -40,7 +40,9 @@ func run(run_file: String, record_path: String) -> void:
 ## _to_background() moves it past the right edge of every screen with its minimise button off. If it is still minimised,
 ## it is restored on the next frame (off-screen) and the restore is printed.
 func _process(_delta: float) -> void:
-	if DisplayServer.get_name() != "headless" and DisplayServer.window_get_mode() == DisplayServer.WINDOW_MODE_MINIMIZED:
+	if Engine.get_write_movie_path() == "" or DisplayServer.get_name() == "headless":
+		return  # ordinary and headless runs are left alone (review R4 round 1, finding 2)
+	if DisplayServer.window_get_mode() == DisplayServer.WINDOW_MODE_MINIMIZED:
 		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
 		_step("film window was minimised; restored")
 
diff --git a/client/levels/l1_home_base/home_base.gd b/client/levels/l1_home_base/home_base.gd
index 870321f..9ca9268 100644
--- a/client/levels/l1_home_base/home_base.gd
+++ b/client/levels/l1_home_base/home_base.gd
@@ -52,7 +52,7 @@ const VIEWS := {
 	"drying-storage": [Vector3(6.0, 8.0, 9.5), Vector3(6.0, 0.0, 5.0), 50.0],
 	"vehicle-area": [Vector3(11.0, 9.0, 8.5), Vector3(11.0, 0.0, 2.0), 50.0],
 	"equipment-close": [Vector3(6.0, 1.9, 3.75), Vector3(6.0, 0.0, 1.7), 60.0],
-	"storage-close": [Vector3(5.1, 1.6, 7.2), Vector3(5.1, 0.6, 5.2), 60.0],
+	"storage-close": [Vector3(7.7, 1.6, 5.5), Vector3(5.1, 0.6, 5.1), 60.0],
 }
 const ENVIRONMENT := "res://assets/environment/training_room_env.tres"
 const TILT_ZOOM_S := 3.0

 succeeded in 24117ms:
completion: []
display: []
wide (1920, 1080, 205) None
office (1920, 1080, 205) None
dispatch (1920, 1080, 208) None
equipment-bay (1920, 1080, 205) None
drying-storage (1920, 1080, 210) None
vehicle-area (1920, 1080, 205) None
equipment-close (1920, 1080, 223) None
storage-close (1920, 1080, 223) None
film frames: (428, 428)
film hash matches: True
C1-C7 unchanged: True
C8 control chars: []

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "& 'C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Links/ffmpeg.exe' -hide_banner -i 'receipts/R4/run.avi' -map 0:v:0 -f null - 2>&1 | Select-Object -Last 4; git status --short; git rev-parse HEAD" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 2079ms:
frame=  190 fps=0.0 q=-0.0 size=N/A time=00:00:06.33 bitrate=N/A speed=12.2x elapsed=0:00:00.52    
frame=  340 fps=329 q=-0.0 size=N/A time=00:00:11.33 bitrate=N/A speed=  11x elapsed=0:00:01.03    
[out#0/null @ 000001d806080ac0] video:177KiB audio:0KiB subtitle:0KiB other streams:0KiB global headers:0KiB muxing 
overhead: unknown
frame=  428 fps=312 q=-0.0 Lsize=N/A time=00:00:14.26 bitrate=N/A speed=10.4x elapsed=0:00:01.37    
?? receipts/R4/round2-codex.md
480ea281a3c8b086f14f5e444d472d989a6380b7

codex
Read-only Round 2 review completed. No blocking finding remains. I opened all 11 requested PNGs, recomputed completion and display checks, verified the film hash, and independently decoded all 428 film frames with FFmpeg. No files were changed. The forced-minimise controls were assessed from the supplied reports and code; I did not rerun them.

1. **NOTE — Photo views and F1 pass.** Input: the eight named photo checkpoints. Expected: one nonblank 1920×1080 frame per view, with close-ups inside their rooms at standing eye height. Actual: all eight images pass and show their named areas. [home_base.gd:54](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/levels/l1_home_base/home_base.gd:54>) places equipment-close inside its room at 1.9 m; line 55 places storage-close at `(7.7, 1.6, 5.5)`, inside drying storage. The revised PNG confirms the interior view, although the nearer dehumidifier partly obscures the second.

2. **NOTE — Service parity passes at every checkpoint.** Input: retained photo record and service attempt log. Expected: completion accepted and displayed values equal the service state. Actual: fresh completion and display checks return no problems; all eight snapshots match the service evidence. Visible business, address, currency, time zone, stage, revision and stats agree with the PNGs. See [run_level.py:228](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/run_level.py:228>).

3. **NOTE — Scope and F2 pass.** Input: diffs against `dbe0f00` and `3804978`, plus an ordinary or headless run. Expected: only the declared changes, with movie window handling confined to Movie Maker. Actual: the diffs contain camera poses, photo run, contract metadata, harness fix and documentation; no rule, HUD, mesh, material or lighting change was found. [run_executor.gd:43](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/debug/run_executor.gd:43>) now returns immediately outside non-headless Movie Maker runs. The `.movie` setting at [project.godot:20](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/project.godot:20>) applies only in movie mode. Supplied Phase 4 export evidence reports the executor excluded from the player; the receipt identifies the unchanged service commit.

4. **NOTE — F3 is resolved.** Input: JSON-decode the v10 contract. Expected: C8 has a valid output argument and C1–C7 remain unchanged. Actual: C8 contains `%TEMP%/rw-r4-verify`, with zero control characters; C1–C7 compare exactly equal to the prior contract. See [contract.json:60](<C:/Users/Disaster Recovery 4/restoration-world-r0/.claude/done/work/w_2a248b5175ae/contract.json:60>). This verifies the recipe correction, without independently repeating the entire done gate.

5. **NOTE — Minimisation diagnosis is supported, with an evidence limit.** Input: the stalled and forced-minimise runs described in [HANDOFF.md:12](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/HANDOFF.md:12>). Expected: process frames advance while drawing stops in minimised mode; restoration resumes capture. Actual: the reports describe that sequence and the failing/passing control. The retained successful trace independently shows drawable, unfocused, off-screen operation. Raw failing control traces are not present in the supplied receipts.

6. **NOTE — Other drawing failures remain bounded by the wrapper.** Input: drawing stops for another reason, restoration fails, or an additional window needs handling. Expected: failure rather than an indefinitely accepted run. Actual: [run_executor.gd:224](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/debug/run_executor.gd:224>) has no local deadline and the restore handles only the main window. [run_level.py:40](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/run_level.py:40>) limits the client to 180 seconds and stops its process tree. The coroutine can remain suspended until that timeout; incomplete evidence is rejected.

7. **NOTE — Successful capture includes Vulkan presentation errors.** Input: the retained off-screen filmed run. Expected: usable saved frames and film. Actual: [client-output.txt:7](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/R4/client-output.txt:7>) begins 425 `VK_ERROR_OUT_OF_HOST_MEMORY` presentation errors, despite advancing draw counts and completed captures. All checkpoint images are usable, the film hash matches, and FFmpeg decodes all 428 frames without error. These errors warrant investigation; they do not demonstrate corrupted saved evidence.

8. **NOTE — Startup visibility is not established.** Input: launch a movie run. Expected: no focus interruption or appearance over other windows. Actual: no-focus is configured and sampled operation is unfocused and off-screen, but [run_executor.gd:28](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/debug/run_executor.gd:28>) moves the window after creation. The evidence cannot exclude a brief startup appearance or exposure after a screen-layout change.

9. **NOTE — Diagnostics preserve acceptance; image meaning still needs review.** Input: successful or failed execution, or substitution of a valid image under another checkpoint name. Expected: diagnostics preserve acceptance rules and named-view mistakes are detected. Actual: [run_executor.gd:32](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/debug/run_executor.gd:32>) stops and joins the heartbeat before normal quit. Output persistence occurs after acceptance calculation at [run_level.py:398](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/run_level.py:398>). Image checks establish dimensions, decoding and colour diversity, while service parity checks separate snapshots; they do not prove that pixels depict the named view. Manual inspection supplies that evidence here.

10. **NOTE — Realism remains below the plan’s photographic goal.** Input: inspect the eight views against [REALISM-GROWTH-PLAN.md:23](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/REALISM-GROWTH-PLAN.md:23>). Expected: a recognisable working restoration yard. Actual: floor rings repeat conspicuously in both close-ups; equipment has uniform paint and solid-looking inlets; office and dispatch lack furnishings; vehicle-area lacks a vehicle; wide and vehicle-area end in grey surroundings. Wide hides most equipment, drying-storage mainly shows walls and doorway, and office crops the neighbouring storage label. These are follow-up art and framing observations.

11. **NOTE — Research shows summaries and references, with provenance limits.** Input: inspect `docs/research/*` and game evidence. Expected: factual summaries with section references, no extended copied standard text or unapproved imported content. Actual: [IICRC-S500-facts.md:6](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/research/IICRC-S500-facts.md:6>) contains paraphrased explanations, numerical facts and references; no extended quotation is apparent. Exact textual independence cannot be established without the original standard. Media notes contain links, and the inspected changes add no downloaded game asset, credential, real person or real business to the game. These files alone cannot independently establish spending history.

VERDICT: CLEARED FOR USE
REVIEWED-HEAD: 480ea281a3c8b086f14f5e444d472d989a6380b7
tokens used
158,073
Read-only Round 2 review completed. No blocking finding remains. I opened all 11 requested PNGs, recomputed completion and display checks, verified the film hash, and independently decoded all 428 film frames with FFmpeg. No files were changed. The forced-minimise controls were assessed from the supplied reports and code; I did not rerun them.

1. **NOTE — Photo views and F1 pass.** Input: the eight named photo checkpoints. Expected: one nonblank 1920×1080 frame per view, with close-ups inside their rooms at standing eye height. Actual: all eight images pass and show their named areas. [home_base.gd:54](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/levels/l1_home_base/home_base.gd:54>) places equipment-close inside its room at 1.9 m; line 55 places storage-close at `(7.7, 1.6, 5.5)`, inside drying storage. The revised PNG confirms the interior view, although the nearer dehumidifier partly obscures the second.

2. **NOTE — Service parity passes at every checkpoint.** Input: retained photo record and service attempt log. Expected: completion accepted and displayed values equal the service state. Actual: fresh completion and display checks return no problems; all eight snapshots match the service evidence. Visible business, address, currency, time zone, stage, revision and stats agree with the PNGs. See [run_level.py:228](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/run_level.py:228>).

3. **NOTE — Scope and F2 pass.** Input: diffs against `dbe0f00` and `3804978`, plus an ordinary or headless run. Expected: only the declared changes, with movie window handling confined to Movie Maker. Actual: the diffs contain camera poses, photo run, contract metadata, harness fix and documentation; no rule, HUD, mesh, material or lighting change was found. [run_executor.gd:43](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/debug/run_executor.gd:43>) now returns immediately outside non-headless Movie Maker runs. The `.movie` setting at [project.godot:20](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/project.godot:20>) applies only in movie mode. Supplied Phase 4 export evidence reports the executor excluded from the player; the receipt identifies the unchanged service commit.

4. **NOTE — F3 is resolved.** Input: JSON-decode the v10 contract. Expected: C8 has a valid output argument and C1–C7 remain unchanged. Actual: C8 contains `%TEMP%/rw-r4-verify`, with zero control characters; C1–C7 compare exactly equal to the prior contract. See [contract.json:60](<C:/Users/Disaster Recovery 4/restoration-world-r0/.claude/done/work/w_2a248b5175ae/contract.json:60>). This verifies the recipe correction, without independently repeating the entire done gate.

5. **NOTE — Minimisation diagnosis is supported, with an evidence limit.** Input: the stalled and forced-minimise runs described in [HANDOFF.md:12](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/HANDOFF.md:12>). Expected: process frames advance while drawing stops in minimised mode; restoration resumes capture. Actual: the reports describe that sequence and the failing/passing control. The retained successful trace independently shows drawable, unfocused, off-screen operation. Raw failing control traces are not present in the supplied receipts.

6. **NOTE — Other drawing failures remain bounded by the wrapper.** Input: drawing stops for another reason, restoration fails, or an additional window needs handling. Expected: failure rather than an indefinitely accepted run. Actual: [run_executor.gd:224](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/debug/run_executor.gd:224>) has no local deadline and the restore handles only the main window. [run_level.py:40](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/run_level.py:40>) limits the client to 180 seconds and stops its process tree. The coroutine can remain suspended until that timeout; incomplete evidence is rejected.

7. **NOTE — Successful capture includes Vulkan presentation errors.** Input: the retained off-screen filmed run. Expected: usable saved frames and film. Actual: [client-output.txt:7](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/R4/client-output.txt:7>) begins 425 `VK_ERROR_OUT_OF_HOST_MEMORY` presentation errors, despite advancing draw counts and completed captures. All checkpoint images are usable, the film hash matches, and FFmpeg decodes all 428 frames without error. These errors warrant investigation; they do not demonstrate corrupted saved evidence.

8. **NOTE — Startup visibility is not established.** Input: launch a movie run. Expected: no focus interruption or appearance over other windows. Actual: no-focus is configured and sampled operation is unfocused and off-screen, but [run_executor.gd:28](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/debug/run_executor.gd:28>) moves the window after creation. The evidence cannot exclude a brief startup appearance or exposure after a screen-layout change.

9. **NOTE — Diagnostics preserve acceptance; image meaning still needs review.** Input: successful or failed execution, or substitution of a valid image under another checkpoint name. Expected: diagnostics preserve acceptance rules and named-view mistakes are detected. Actual: [run_executor.gd:32](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/debug/run_executor.gd:32>) stops and joins the heartbeat before normal quit. Output persistence occurs after acceptance calculation at [run_level.py:398](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/run_level.py:398>). Image checks establish dimensions, decoding and colour diversity, while service parity checks separate snapshots; they do not prove that pixels depict the named view. Manual inspection supplies that evidence here.

10. **NOTE — Realism remains below the plan’s photographic goal.** Input: inspect the eight views against [REALISM-GROWTH-PLAN.md:23](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/REALISM-GROWTH-PLAN.md:23>). Expected: a recognisable working restoration yard. Actual: floor rings repeat conspicuously in both close-ups; equipment has uniform paint and solid-looking inlets; office and dispatch lack furnishings; vehicle-area lacks a vehicle; wide and vehicle-area end in grey surroundings. Wide hides most equipment, drying-storage mainly shows walls and doorway, and office crops the neighbouring storage label. These are follow-up art and framing observations.

11. **NOTE — Research shows summaries and references, with provenance limits.** Input: inspect `docs/research/*` and game evidence. Expected: factual summaries with section references, no extended copied standard text or unapproved imported content. Actual: [IICRC-S500-facts.md:6](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/research/IICRC-S500-facts.md:6>) contains paraphrased explanations, numerical facts and references; no extended quotation is apparent. Exact textual independence cannot be established without the original standard. Media notes contain links, and the inspected changes add no downloaded game asset, credential, real person or real business to the game. These files alone cannot independently establish spending history.

VERDICT: CLEARED FOR USE
REVIEWED-HEAD: 480ea281a3c8b086f14f5e444d472d989a6380b7

REVIEWED-HEAD: 480ea281a3c8b086f14f5e444d472d989a6380b7
