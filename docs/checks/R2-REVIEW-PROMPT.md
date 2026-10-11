# R2 review brief (cross-vendor, equipment at real scale)

This is a quality-assurance review of step R2 of docs/REALISM-GROWTH-PLAN.md: the three equipment props are rebuilt at the real size of their class, and the checkers prove size, face direction and UVs from the files.

You are an independent reviewer. R1 (lighting) was cleared by review round 2 (receipts/R1/round2-codex.md, reviewed head 6ce1729). Two repositories: this one (Godot 4.7.2 client, tools, receipts) and the service worktree D:/ug-wt-rw-service (TypeScript, branch rw/uni-2951-service, commit b21b9322; unchanged by R2). The rule: ONE WORLD STATE, MANY RENDERERS. Rules live only in the service; the Godot client renders.

What changed (compare with a72a096: `git diff a72a096 -- client tools docs`):
- client/assets/equipment/real-dimensions.json (new): the real class size of each prop with its published figures and a source URL. Brand models are size references only and are not shown in the game. tools/build_equipment.py does not read this file.
- tools/build_equipment.py: rebuilds the air mover, dehumidifier and moisture meter in Blender 4.5 at those sizes, with more parts, every part a closed solid, and metre UVs on every triangle (each triangle unfolded flat in its own plane). The three .glb files and equipment-manifest.json are its output.
- tools/check_kit.py: for equipment, reads the size from the vertex positions (not the accessor min/max) and requires every axis within 10 percent of the real size; refuses a node transform; requires every closed part to be wound consistently (each edge once in each direction) with a positive signed volume, and every vertex normal on the outward side; requires UVs. Five new controls.
- client/harness/scene_audit.gd: the metre-UV check now covers equipment as well as the kit; one new control.
- client/levels/l1_home_base/home_base.gd: the two drying-storage dehumidifiers moved apart so the real-width units do not overlap. Nothing else in the scene changed.
- The L1 note said the dehumidifier was inside-out. R2 measured the old file and found it was not; HANDOFF and ASSET_LOG say so.
- Evidence: receipts/R2/ holds the filmed run on the R2 commit (level-run.json, checkpoints/*.png); receipts/R1/checkpoints/*.png are the frames before R2. The Phase 4 gate (receipts/phase4/) and done-gate contract v8 (seven criteria: the six R1 criteria plus the mesh inventory check) ran on this commit.

Round 1 (receipts/R2/round1-codex.md, REVIEWED-HEAD f761fc4) was BLOCKED on two findings in tools/check_kit.py: (1) sparse accessor overrides were not read, so a half-size file passed; (2) closed parts were joined through shared points, so an inward shell touching another part at one vertex passed. Fixes: equipment files may use no extension, no sparse accessor, no morph target and float positions only; parts join through shared edges only; the scene audit also compares each placed equipment mesh, as Godot loaded it, with the real size. Each fix has a control that is reported missed when its fix is removed. Confirm each round 1 finding is resolved.

Read only: docs/REALISM-GROWTH-PLAN.md, docs/HANDOFF.md (top section), client/assets/ASSET_LOG.md, client/assets/equipment/real-dimensions.json, client/assets/equipment/equipment-manifest.json, tools/build_equipment.py, tools/check_kit.py, client/harness/scene_audit.gd, client/levels/l1_home_base/home_base.gd, receipts/R2/* (open every PNG and compare with receipts/R1/checkpoints/*.png), receipts/phase4/phase4-check.txt. You may run the checkers and tools read-only, writing only into a temporary directory. Godot: C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe. Blender 4.5: C:/Program Files/Blender Foundation/Blender 4.5/blender.exe. Do not change tracked files.

Check each requirement and say whether the evidence supports it:
1. Real size: does each recorded size match its cited source, and does each built file match the recorded size? Is the axis mapping right (GLB x width, y height, z depth)? Could a file at the wrong size, or with a node scale, pass check_kit?
2. Face direction: could an inside-out part, a single flipped face, or inward normals pass? Is the claim that the old dehumidifier was not inside-out supported?
3. UVs: do the equipment UVs measure metres, and does the scene audit now check them on equipment? Does each new control fail for its own reason?
4. Look: compare each R2 checkpoint frame with its R1 frame. Is the equipment recognisable by type and at a believable size next to the walls and doors? Is anything harder to read, clipped or overlapping? Name what still makes it read as unreal.
5. Scope: did anything other than the equipment files, the two placements and the checkers change (service, rules, HUD, labels, camera, lighting, kit, materials)? Do all L1 and R1 checks still pass?
6. Assets and spend: was any file downloaded, bought or generated outside the build script? Is ASSET_LOG accurate per file? Any credential, publishing step, or real person or business shown in the game.

Describe each finding as a plain test case: the input state, the expected result and the actual result, with file and line. Report numbered findings, each tagged BLOCKING or NOTE. Finish with exactly two lines: `VERDICT: CLEARED FOR USE` or `VERDICT: BLOCKED`, then `REVIEWED-HEAD: <full sha of git rev-parse HEAD>`.
