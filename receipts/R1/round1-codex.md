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
session id: 01a12b6b-0c0a-7012-a41f-a865afd6e795
--------
user
Read docs/checks/R1-REVIEW-PROMPT.md and follow it exactly.
codex
I’ll read the review prompt and follow its scope and verification requirements.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "Get-Content -LiteralPath 'docs/checks/R1-REVIEW-PROMPT.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 618ms:
C:\Users\Disaster Recovery 4\Documents\WindowsPowerShell\Microsoft.PowerShell_profile.ps1 : Cannot dot-source this 
command because it was defined in a different language mode. To invoke this command without importing its contents, 
omit the '.' operator.
At line:1 char:1
+ . 'C:\Users\Disaster Recovery 4\Documents\WindowsPowerShell\Microsoft ...
+ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    + CategoryInfo          : InvalidOperation: (:) [Microsoft.PowerShell_profile.ps1], NotSupportedException
    + FullyQualifiedErrorId : DotSourceNotSupported,Microsoft.PowerShell_profile.ps1
 
# R1 review brief (cross-vendor, lighting pass on the L1 home base)

This is a quality-assurance review of a lighting change: does the evidence prove the R1 step of docs/REALISM-GROWTH-PLAN.md, did anything other than the look change, and can the new checker fail?

You are an independent reviewer. L1 "Business profile and home base" was cleared by cross-vendor review round 5 (receipts/L1/round5-codex.md, reviewed head 71afd2a). R1 is the first realism step and changes only how the home base is lit. Two repositories: this one (Godot 4.7.2 client, tools, receipts) and the service worktree D:/ug-wt-rw-service (TypeScript, branch rw/uni-2951-service, commit b21b9322; unchanged by R1). The rule: ONE WORLD STATE, MANY RENDERERS. Rules live only in the service; the Godot client renders.

What changed (compare with 71afd2a: `git diff 71afd2a -- client tools docs`):
- client/assets/environment/training_room_env.tres: from a flat colour background and constant ambient light to Godot's built-in PhysicalSkyMaterial sky (no downloaded file), ambient and reflected light from the sky, filmic tone map with exposure 1.3, SSAO, SDFGI, glow and light fog (density 0.004).
- client/levels/l1_home_base/home_base.gd: the environment and sun moved into `build_environment()` and `build_sun()` so the audit checks the same objects the scene uses; the sun gains a warm colour, energy 1.3, angular distance 0.5 (soft shadows) and a 60 m shadow distance. Nothing else in the scene, HUD, meshes, materials or camera changed.
- client/harness/look_audit.gd (new): checks each setting above and runs twelve controls, one per setting. On the pre-R1 environment it reports seven failures.
- tools/run_level.py and client/debug/run_executor.gd: three filmed runs stalled on 11-12 October with no record (the client sent the first command and saved no frame; the film kept growing with an unchanged picture). The cause was not found; eight capped repeat runs did not stall. The filmed client now times out after 180 s instead of 600 s, its whole process tree is stopped, and the run executor prints a `RUN STEP` line before and after each wait so a stall shows where it stopped.
- Evidence: receipts/R1/ holds the filmed run on the R1 commit (level-run.json, checkpoints/*.png; the film is hashed, not committed) and the benchmark before (l1-before-r1.json) and after (l1-after-r1.json) on the exported player at 1920x1080, record-only before L22 (PRF-22 thresholds 60 fps average, 45 fps 1 percent low). receipts/L1/checkpoints/*.png are the pre-R1 frames for comparison. The Phase 4 gate (receipts/phase4/) and the done-gate contract v7 (six criteria: the five L1 checks unchanged plus the look audit) ran on this commit.

Read only: docs/REALISM-GROWTH-PLAN.md, docs/checks/L1-exact-checks.md, docs/BRIEF.md, docs/HANDOFF.md (top section), client/assets/environment/training_room_env.tres, client/levels/l1_home_base/home_base.gd, client/harness/look_audit.gd, client/harness/scene_audit.gd, client/debug/run_executor.gd, tools/run_level.py, client/assets/ASSET_LOG.md, receipts/R1/* (open every PNG and compare with receipts/L1/checkpoints/*.png), receipts/phase4/phase4-check.txt. You may run the checkers and tools read-only into a temporary directory. Godot: C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe. Do not change tracked files.

Check each requirement and say whether the evidence supports it:
1. Look: compare each R1 checkpoint frame with its L1 frame. Are shadows, ambient occlusion and bounced light visible? Is anything harder to read than before (labels, HUD, areas, equipment), and is any area or label lost? Name what still makes the frame read as unreal.
2. Scope: did anything other than lighting change in the scene (meshes, materials, camera, HUD, labels, service, rules)? Do all L1 checks still pass unchanged on this commit?
3. Look audit: does it check the environment and sun the scene actually uses? Does each control fail for its own reason? Could a scene with a flat background, flat ambient light or hard shadows pass it?
4. Performance: are the before and after numbers measured the same way on the same build settings, and is any interference with the measurement disclosed? Do the after numbers stay above the PRF-22 thresholds?
5. The stall change: does the 180 s cap or the RUN STEP output weaken any check, or change what an accepted run proves? Is anything claimed as found that was not found?
6. Assets and spend: was any file downloaded, bought or generated? Is ASSET_LOG accurate? Any credential, publishing step, or real person or business.

Describe each finding as a plain test case: the input state, the expected result and the actual result, with file and line. Report numbered findings, each tagged BLOCKING or NOTE. Finish with exactly two lines: `VERDICT: CLEARED FOR USE` or `VERDICT: BLOCKED`, then `REVIEWED-HEAD: <full sha of git rev-parse HEAD>`.

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command 'git rev-parse HEAD; git status --short; git diff --stat 71afd2a -- client tools docs; git diff 71afd2a -- client tools docs' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$reviewPaths = @('"'docs/REALISM-GROWTH-PLAN.md','docs/checks/L1-exact-checks.md','docs/BRIEF.md','docs/HANDOFF.md','client/assets/environment/training_room_env.tres','client/levels/l1_home_base/home_base.gd','client/harness/look_audit.gd','client/harness/scene_audit.gd','client/debug/run_executor.gd','tools/run_level.py','client/assets/ASSET_LOG.md','receipts/phase4/phase4-check.txt'); foreach ("'$reviewPath in $reviewPaths) { Write-Output "FILE: $reviewPath"; $reviewLine = 0; Get-Content -LiteralPath $reviewPath | ForEach-Object { $reviewLine++; '"'{0,5} {1}' -f "'$reviewLine, $_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "rg --files receipts/R1 receipts/L1/checkpoints; rg --files --hidden -g SKILL.md .codex/skills .agents/skills 'C:/Users/Disaster Recovery 4/.codex/skills/code-review'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 exited 1 in 419ms:
receipts/L1/checkpoints\wide.png
receipts/L1/checkpoints\office.png
receipts/L1/checkpoints\equipment-bay.png
receipts/R1\l1-home-base.service-evidence.json
receipts/R1\l1-home-base.record.json
receipts/R1\level-run.json
receipts/R1\l1-after-r1.json
receipts/R1\round1-codex.md
receipts/R1\l1-before-r1.json
receipts/R1\checkpoints\wide.png
receipts/R1\checkpoints\office.png
receipts/R1\checkpoints\equipment-bay.png
rg: .codex/skills: The system cannot find the path specified. (os error 3)
rg: .agents/skills: The system cannot find the path specified. (os error 3)
C:/Users/Disaster Recovery 4/.codex/skills/code-review\SKILL.md

 succeeded in 684ms:
2fb38cfc00b1bac6844461d665629aa54bc09b65
?? receipts/R1/round1-codex.md
 client/assets/ASSET_LOG.md                       |   2 +-
 client/assets/environment/training_room_env.tres |  35 ++++++--
 client/debug/run_executor.gd                     |  12 +++
 client/harness/look_audit.gd                     | 106 +++++++++++++++++++++++
 client/harness/look_audit.gd.uid                 |   1 +
 client/levels/l1_home_base/home_base.gd          |  32 +++++--
 docs/HANDOFF.md                                  |  14 ++-
 docs/checks/R1-REVIEW-PROMPT.md                  |  24 +++++
 tools/run_level.py                               |   7 +-
 9 files changed, 216 insertions(+), 17 deletions(-)
diff --git a/client/assets/ASSET_LOG.md b/client/assets/ASSET_LOG.md
index 09cbe93..7855116 100644
--- a/client/assets/ASSET_LOG.md
+++ b/client/assets/ASSET_LOG.md
@@ -7,7 +7,7 @@ Every asset: source, licence, spend. Brief decision 13: free inference only, no
 | client/assets/kit/*.glb (5 room-kit pieces) | tools/build_room_kit.py, Blender 4.5, primitives | project-owned, no third-party content | kit-manifest.json: triangles, sha256 |
 | client/assets/equipment/*.glb (air mover, dehumidifier, moisture meter) | tools/build_equipment.py, Blender 4.5, primitives | project-owned, no third-party content | equipment-manifest.json: triangles, sha256 |
 | client/assets/theme/hud_theme.tres | written by hand | project-owned | loads as Theme in headless Godot |
-| client/assets/environment/training_room_env.tres | written by hand | project-owned | loads as Environment in headless Godot |
+| client/assets/environment/training_room_env.tres | written by hand; R1 (12 Oct 2026): Godot's built-in PhysicalSkyMaterial sky, sky ambient and reflections, filmic tone map, SSAO, SDFGI, glow, light fog | project-owned; no downloaded sky file (a Poly Haven HDRI still needs the founder's word) | client/harness/look_audit.gd checks every setting, twelve controls |
 
 | client/assets/textures/anti_slip_concrete_{diff,nor_gl,arm}_1k.jpg | Poly Haven asset `anti_slip_concrete` (Charlotte Baglioni), 1k jpg, https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/anti_slip_concrete/ | CC0 1.0 | textures-manifest.json: md5 equals the publisher's live md5 (tools/check_textures.py), sha256, bytes; physical size 2.5 m |
 | client/assets/textures/beige_wall_001_{diff,nor_gl,arm}_1k.jpg | Poly Haven asset `beige_wall_001` (Dimitrios Savva photography, Rico Cilliers processing), 1k jpg, https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/beige_wall_001/ | CC0 1.0 | same check; physical size 3 m |
diff --git a/client/assets/environment/training_room_env.tres b/client/assets/environment/training_room_env.tres
index 8b0d75d..bf646bf 100644
--- a/client/assets/environment/training_room_env.tres
+++ b/client/assets/environment/training_room_env.tres
@@ -1,9 +1,32 @@
-[gd_resource type="Environment" format=3]
+[gd_resource type="Environment" load_steps=3 format=3]
+
+[sub_resource type="PhysicalSkyMaterial" id="sky_material"]
+rayleigh_coefficient = 2.0
+mie_coefficient = 0.005
+turbidity = 10.0
+ground_color = Color(0.46, 0.42, 0.35, 1)
+
+[sub_resource type="Sky" id="sky"]
+sky_material = SubResource("sky_material")
 
 [resource]
-background_mode = 1
-background_color = Color(0.55, 0.62, 0.70, 1)
-ambient_light_source = 2
-ambient_light_color = Color(0.85, 0.88, 0.92, 1)
-ambient_light_energy = 0.8
+background_mode = 2
+sky = SubResource("sky")
+ambient_light_source = 3
+reflected_light_source = 2
 tonemap_mode = 2
+tonemap_exposure = 1.3
+tonemap_white = 6.0
+ssao_enabled = true
+ssao_radius = 1.0
+ssao_intensity = 2.0
+sdfgi_enabled = true
+sdfgi_use_occlusion = true
+sdfgi_min_cell_size = 0.2
+glow_enabled = true
+glow_intensity = 0.4
+glow_bloom = 0.05
+fog_enabled = true
+fog_light_color = Color(0.82, 0.84, 0.86, 1)
+fog_density = 0.004
+fog_sky_affect = 0.1
diff --git a/client/debug/run_executor.gd b/client/debug/run_executor.gd
index aa9c154..2a8bceb 100644
--- a/client/debug/run_executor.gd
+++ b/client/debug/run_executor.gd
@@ -61,7 +61,9 @@ func _run(run_file: String, record_path: String) -> int:
 	_checkpoint_dir = load("res://core/boot.gd").user_arg("--rw-checkpoints=")
 	var scene := get_tree().current_scene
 	if scene != null and scene.has_method("camera_ready"):
+		_step("camera_ready start")
 		await scene.camera_ready()  # the owner camera's opening move plays before the first command (L1 ACC-1c)
+		_step("camera_ready done")
 
 	await _checkpoint(checkpoints, 0, checkpoints_hit)
 	for i in actions.size():
@@ -146,15 +148,19 @@ func _capture(name: String, view: String) -> void:
 	var scene := get_tree().current_scene
 	if scene == null:
 		return
+	_step("capture %s: camera to %s" % [name, view])
 	if view != "" and scene.has_method("show_view"):
 		await scene.show_view(view)
+	_step("capture %s: refresh" % name)
 	if scene.has_method("refresh"):
 		await scene.refresh()
 	if scene.has_method("displayed_state"):
 		_display[name] = scene.displayed_state()
 	if DisplayServer.get_name() == "headless":
 		return
+	_step("capture %s: waiting for the frame to draw" % name)
 	await RenderingServer.frame_post_draw
+	_step("capture %s: frame drawn" % name)
 	var img := get_viewport().get_texture().get_image()
 	img.save_png(_checkpoint_dir.path_join(name + ".png"))
 
@@ -188,3 +194,9 @@ func _write(record_path: String) -> void:
 	var f := FileAccess.open(record_path, FileAccess.WRITE)
 	f.store_string(JSON.stringify(_record, "  "))
 	f.close()
+
+
+## One line per wait in the filmed run, with the engine frame, so a stalled run shows which wait it stopped at in
+## run_level.py's client output (three filmed runs stalled on 11-12 Oct with no record; cause not yet found).
+func _step(what: String) -> void:
+	print("RUN STEP f=%d %s" % [Engine.get_process_frames(), what])
diff --git a/client/harness/look_audit.gd b/client/harness/look_audit.gd
new file mode 100644
index 0000000..60f2a18
--- /dev/null
+++ b/client/harness/look_audit.gd
@@ -0,0 +1,106 @@
+extends SceneTree
+## Look audit for the L1 home base lighting (R1, docs/REALISM-GROWTH-PLAN.md). Run:
+##   <godot console exe> --headless --path client --script res://harness/look_audit.gd [-- --control]
+## Checks the environment and sun that RWHomeBase.build_environment() and build_sun() give the scene:
+##   - the background is a sky drawn by a PhysicalSkyMaterial (built in; no downloaded file);
+##   - ambient and reflected light come from that sky, not from a flat colour;
+##   - filmic tone map; SSAO, SDFGI and glow on; fog on and light (density above 0, at most MAX_FOG);
+##   - the sun casts shadows with a soft edge (angular distance above 0).
+## This proves the settings, not the look; the filmed checkpoint frames carry the look.
+## `--control` plants one change per setting and fails unless each raises its own named finding.
+## Exit 0 = pass, 1 = a check failed, 2 = could not run.
+
+const MAX_FOG := 0.01
+
+var fails: Array[String] = []
+
+
+func _fail(msg: String) -> void:
+	fails.append(msg)
+	printerr("FAIL: ", msg)
+
+
+func _init() -> void:
+	var env_node := RWHomeBase.build_environment()
+	var sun := RWHomeBase.build_sun()
+	if env_node.environment == null:
+		printerr("environment missing: ", RWHomeBase.ENVIRONMENT)
+		env_node.free()
+		sun.free()
+		quit(2)
+		return
+	audit(env_node.environment, sun, "home base")
+	if "--control" in OS.get_cmdline_user_args():
+		_controls(env_node.environment, sun)
+	env_node.free()
+	sun.free()
+	if fails.is_empty():
+		print("LOOK AUDIT: PASS")
+		quit(0)
+	else:
+		print("LOOK AUDIT: FAIL (", fails.size(), " problems)")
+		quit(1)
+
+
+func audit(env: Environment, sun: DirectionalLight3D, label: String) -> void:
+	if env.background_mode != Environment.BG_SKY or env.sky == null:
+		_fail("%s: background is not a sky" % label)
+	elif not env.sky.sky_material is PhysicalSkyMaterial:
+		_fail("%s: sky is not drawn by a PhysicalSkyMaterial" % label)
+	if env.ambient_light_source != Environment.AMBIENT_SOURCE_SKY:
+		_fail("%s: ambient light does not come from the sky" % label)
+	if env.reflected_light_source != Environment.REFLECTION_SOURCE_SKY:
+		_fail("%s: reflections do not come from the sky" % label)
+	if env.tonemap_mode != Environment.TONE_MAPPER_FILMIC:
+		_fail("%s: tone map is not filmic" % label)
+	if not env.ssao_enabled:
+		_fail("%s: SSAO is off" % label)
+	if not env.sdfgi_enabled:
+		_fail("%s: SDFGI is off" % label)
+	if not env.glow_enabled:
+		_fail("%s: glow is off" % label)
+	if not env.fog_enabled:
+		_fail("%s: fog is off" % label)
+	elif env.fog_density <= 0.0 or env.fog_density > MAX_FOG:
+		_fail("%s: fog density %.4f is not in (0, %.2f]" % [label, env.fog_density, MAX_FOG])
+	if not sun.shadow_enabled:
+		_fail("%s: sun casts no shadows" % label)
+	if sun.light_angular_distance <= 0.0:
+		_fail("%s: sun shadows have a hard edge (angular distance 0)" % label)
+
+
+func _controls(base_env: Environment, base_sun: DirectionalLight3D) -> void:
+	var before := fails.size()
+	audit(base_env, base_sun, "<control baseline>")
+	if fails.size() != before:
+		_fail("control baseline: the unchanged environment produced findings")
+	var cases := [
+		["flat colour background", func(e: Environment, _s: DirectionalLight3D) -> void: e.background_mode = Environment.BG_COLOR, "background is not a sky"],
+		["procedural sky instead of physical", func(e: Environment, _s: DirectionalLight3D) -> void: e.sky.sky_material = ProceduralSkyMaterial.new(), "PhysicalSkyMaterial"],
+		["flat ambient colour", func(e: Environment, _s: DirectionalLight3D) -> void: e.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR, "ambient light"],
+		["reflections off", func(e: Environment, _s: DirectionalLight3D) -> void: e.reflected_light_source = Environment.REFLECTION_SOURCE_DISABLED, "reflections"],
+		["linear tone map", func(e: Environment, _s: DirectionalLight3D) -> void: e.tonemap_mode = Environment.TONE_MAPPER_LINEAR, "tone map"],
+		["SSAO off", func(e: Environment, _s: DirectionalLight3D) -> void: e.ssao_enabled = false, "SSAO is off"],
+		["SDFGI off", func(e: Environment, _s: DirectionalLight3D) -> void: e.sdfgi_enabled = false, "SDFGI is off"],
+		["glow off", func(e: Environment, _s: DirectionalLight3D) -> void: e.glow_enabled = false, "glow is off"],
+		["fog off", func(e: Environment, _s: DirectionalLight3D) -> void: e.fog_enabled = false, "fog is off"],
+		["fog thick enough to hide the yard", func(e: Environment, _s: DirectionalLight3D) -> void: e.fog_density = 0.05, "fog density"],
+		["sun shadows off", func(_e: Environment, s: DirectionalLight3D) -> void: s.shadow_enabled = false, "no shadows"],
+		["hard-edged sun shadows", func(_e: Environment, s: DirectionalLight3D) -> void: s.light_angular_distance = 0.0, "hard edge"],
+	]
+	for c in cases:
+		var env: Environment = base_env.duplicate(true)
+		var sun: DirectionalLight3D = base_sun.duplicate()
+		(c[1] as Callable).call(env, sun)
+		var from := fails.size()
+		audit(env, sun, "<control: %s>" % c[0])
+		var found := false
+		for i in range(from, fails.size()):
+			if fails[i].contains(c[2]):
+				found = true
+		fails.resize(from)
+		sun.free()
+		if found:
+			print("control %s: caught" % c[0])
+		else:
+			_fail("control not caught: %s (no finding containing '%s')" % [c[0], c[2]])
diff --git a/client/harness/look_audit.gd.uid b/client/harness/look_audit.gd.uid
new file mode 100644
index 0000000..3e86174
--- /dev/null
+++ b/client/harness/look_audit.gd.uid
@@ -0,0 +1 @@
+uid://donasdgwn7cwc
diff --git a/client/levels/l1_home_base/home_base.gd b/client/levels/l1_home_base/home_base.gd
index e13f749..de47afc 100644
--- a/client/levels/l1_home_base/home_base.gd
+++ b/client/levels/l1_home_base/home_base.gd
@@ -48,6 +48,7 @@ const VIEWS := {
 	"office": [Vector3(2.0, 9.0, 6.5), Vector3(2.0, 0.0, 2.0), 50.0],
 	"equipment-bay": [Vector3(6.0, 8.0, 6.5), Vector3(6.0, 0.0, 2.0), 50.0],
 }
+const ENVIRONMENT := "res://assets/environment/training_room_env.tres"
 const TILT_ZOOM_S := 3.0
 const VIEW_MOVE_S := 1.0
 const REFRESH_S := 1.0
@@ -67,13 +68,8 @@ var _moving := false
 
 func _ready() -> void:
 	add_child(build_world())
-	var env := WorldEnvironment.new()
-	env.environment = load("res://assets/environment/training_room_env.tres")
-	add_child(env)
-	var sun := DirectionalLight3D.new()
-	sun.rotation_degrees = Vector3(-55, 35, 0)
-	sun.shadow_enabled = true
-	add_child(sun)
+	add_child(build_environment())
+	add_child(build_sun())
 	_cam = Camera3D.new()
 	add_child(_cam)
 	_cam.make_current()
@@ -93,6 +89,28 @@ func _ready() -> void:
 	await show_view("wide", TILT_ZOOM_S)
 
 
+## The sky, ambient light, tone map and post effects (R1 lighting pass). The look audit (harness/look_audit.gd) checks it.
+static func build_environment() -> WorldEnvironment:
+	var env := WorldEnvironment.new()
+	env.name = "Environment"
+	env.environment = load(ENVIRONMENT)
+	return env
+
+
+## Late-morning Queensland sun: warm, soft-edged shadows (angular distance), shadows out to the vehicle area.
+## The physical sky takes its sun position and colour from this light.
+static func build_sun() -> DirectionalLight3D:
+	var sun := DirectionalLight3D.new()
+	sun.name = "Sun"
+	sun.rotation_degrees = Vector3(-55, 35, 0)
+	sun.light_color = Color(1.0, 0.96, 0.9)
+	sun.light_energy = 1.3
+	sun.light_angular_distance = 0.5
+	sun.shadow_enabled = true
+	sun.directional_shadow_max_distance = 60.0
+	return sun
+
+
 ## Builds the geometry and the five area anchors with their labels. Deterministic; needs no scene tree or service.
 func build_world() -> Node3D:
 	var world := Node3D.new()
diff --git a/docs/HANDOFF.md b/docs/HANDOFF.md
index 5eaf5d0..e051084 100644
--- a/docs/HANDOFF.md
+++ b/docs/HANDOFF.md
@@ -1,6 +1,17 @@
 # HANDOFF — Restoration World
 
-## Session 5, part 2: L1 built (read this first)
+## Session 6: R1 lighting pass (read this first)
+
+Founder goal in force: growth, expansion and realism (docs/REALISM-GROWTH-PLAN.md). L1 is CLEARED (round 5, below). R1, the first realism step, relights the home base only. Done-gate contract v7 (w_207b1d16370b): the five L1 checks unchanged plus C6, the look audit.
+
+- Environment: Godot's built-in physical sky (no download), sky ambient and reflections, filmic tone map (exposure 1.3), SSAO, SDFGI, glow, light fog. Sun: warm, energy 1.3, angular distance 0.5 (soft shadows), 60 m shadow distance. home_base.gd now builds both in build_environment() and build_sun(); nothing else in the scene changed.
+- client/harness/look_audit.gd (new): checks each setting, twelve controls; on the pre-R1 environment it reports seven failures (exit 1).
+- Benchmark before R1, current build, home base scene: 144.9 fps average, 138.2 fps 1 percent low, 0 stalls, worst frame 57.7 ms (two short headless audit runs overlapped the measurement; the average equals the earlier L1 record). After: receipts/R1/l1-after-r1.json.
+- Filmed-run stalls: three runs (23:20, 23:32, 00:11) sent the first command and saved no frame. Cause not found; eight capped repeat runs did not stall. The client timeout is now 180 s and the run executor prints RUN STEP lines around every wait.
+- Follow-ups found: the camera looks down past the yard into a flat grey void (the physical sky's ground); a ground beyond the yard needs an audited kit tile. The R1 review brief is docs/checks/R1-REVIEW-PROMPT.md.
+- L2 exact checks are drafted; they are committed to docs/checks/ separately after the R1 review, for the founder to approve before L2 is built.
+
+## Session 5, part 2: L1 built
 
 Founder decisions this part: all six Poly Haven texture files OK (recorded per file in textures-manifest.json, commit 98ad4dd) and "go ahead with L1". All local; nothing pushed, merged, published or paid for. The shell was locked out once by a cwd drift into client/; the founder made a temporary junction client\docs -> docs, the shell was moved back to the root and the junction was removed (Python os.rmdir; docs/ intact, 39 files).
 
@@ -20,6 +31,7 @@ L1 (UNI-2953) per docs/checks/L1-exact-checks.md, built and checked:
 - Round 3 fixes (client commit after 2b12e91; service b21b9322): (1) scene_audit.gd fails any VisualInstance3D in the world that is not a MeshInstance3D or a Label3D; controls: a CSGBox3D, a MultiMesh of boxes. Notes fixed too: the geometry hash covers the primitive type (control: the floor arrays drawn as lines); run_level.py walks every frame's JPEG marker segments (lengths must chain; quantisation and Huffman tables; frame header at 1920x1080; a scan with at least 1 KiB of data; end marker; controls: markers around padding, a well-formed JPEG at half resolution; the real film still passes); world-service.ts deep-freezes every attempt entry (test writes to input and state, both throw; shown to fail without the fix); counts and the "every mesh" wording corrected here, in L1-exact-checks and ASSET_LOG. Not changed: address and time-zone coverage (notes 3, 4) stays as the manifest words it, AU or NZ only, per-state zones. Scene audit: 15 controls caught; filmed run: 13 controls; 118 service tests. Round 4 follows.
 - Cross-vendor review round 4 (receipts/L1/round4-codex.md, REVIEWED-HEAD 7b4843f; started by the Phase 4 harness session at the founder's request, committed here): `VERDICT: BLOCKED`, one BLOCKING finding: the film check walked JPEG segments without decoding, so 60 hollow payloads (empty tables, size-only frame header, padding for a scan) passed while a decoder rejects them. Notes: the scene controls after the path-takeover control also reported a floor-material mismatch (6); address validation is format only (3); material equality compares texture paths, not pixels (5); RUL-1 is checked at checkpoints (8). Round 3 finding confirmed resolved; 15 scene controls and 13 run controls pass.
 - Round 4 fixes: (1) client/harness/film_decode.gd decodes every frame chunk with Godot's JPEG decoder and requires 1920x1080 and at least 50 colours on a 64 x 36 sample grid (the L1 film's poorest frame shows 106; a decodable JPEG whose scan is padding shows 5); run_level.py uses it in place of the Python structure walk, failing closed if Godot cannot run; controls: the reviewer's hollow payloads, a decodable JPEG at half resolution, a decodable JPEG with no picture (fifteen run controls in all). (2) scene_audit.gd gives the floor path back to the original material after the takeover control and audits an untouched world to prove nothing leaked. (3) run_level.py stops the whole Godot process tree if the filmed client times out (the WinGet shim had left the engine running after a timeout; two verifies hung at 23:20 and 23:32 on 11 Oct, cause not found, a direct run of the same recipe in the gate environment passed in 43.5 s). Round 5 follows.
+- L1 CLEARED. Cross-vendor review round 5 (receipts/L1/round5-codex.md, REVIEWED-HEAD 71afd2a): `VERDICT: CLEARED FOR USE`, no blocking finding. Evidence bound to that head: filmed run on bfc5bc2 (ACCEPTED, 281 frames all decoded, 15 run controls; only receipt files changed after filming), Phase 4 gate 14/14, donectl verify PASS with C1 to C5 PROVEN, service b21b9322 (118 tests). Notes carried as follow-ups, none blocking: address validation is format only (postcode 0000 accepted; the accented NZ region Manawatū-Whanganui is refused); display snapshots are checked at checkpoints, not every frame; the scene audit hash ignores blend shapes (no bypass shown); png_check does not verify PNG checksums (the receipt PNGs decode); one service test title names time-zone, stat and area tampering but exercises currency and homeBase only. Under the manifest DONE rule L1 now has every item; the founder accepting this receipt closes it. Pushing needs ship.py with a review of the exact commit pushed; HEAD carries receipt and HANDOFF commits after 71afd2a, so pushing HEAD needs a fresh review, or 71afd2a is pushed itself.
 - Founder goal set this part: growth, expansion and realism. Plan written at docs/REALISM-GROWTH-PLAN.md (draft v0.1; free lighting pass first, then L2; decisions D1 to D4 listed there). The `/spm` skill is user-invoked only, so the plan was written as ordinary work.
 
 Open from L1: the dehumidifier prop renders dark from every side (faces likely inside-out in tools/build_equipment.py); left as a follow-up because the equipment files are reviewed Phase 5 artefacts. No vehicle mesh exists; the vehicle area is a labelled slab. Equipment props still have no UVs or textures.
diff --git a/docs/checks/R1-REVIEW-PROMPT.md b/docs/checks/R1-REVIEW-PROMPT.md
new file mode 100644
index 0000000..36934c6
--- /dev/null
+++ b/docs/checks/R1-REVIEW-PROMPT.md
@@ -0,0 +1,24 @@
+# R1 review brief (cross-vendor, lighting pass on the L1 home base)
+
+This is a quality-assurance review of a lighting change: does the evidence prove the R1 step of docs/REALISM-GROWTH-PLAN.md, did anything other than the look change, and can the new checker fail?
+
+You are an independent reviewer. L1 "Business profile and home base" was cleared by cross-vendor review round 5 (receipts/L1/round5-codex.md, reviewed head 71afd2a). R1 is the first realism step and changes only how the home base is lit. Two repositories: this one (Godot 4.7.2 client, tools, receipts) and the service worktree D:/ug-wt-rw-service (TypeScript, branch rw/uni-2951-service, commit b21b9322; unchanged by R1). The rule: ONE WORLD STATE, MANY RENDERERS. Rules live only in the service; the Godot client renders.
+
+What changed (compare with 71afd2a: `git diff 71afd2a -- client tools docs`):
+- client/assets/environment/training_room_env.tres: from a flat colour background and constant ambient light to Godot's built-in PhysicalSkyMaterial sky (no downloaded file), ambient and reflected light from the sky, filmic tone map with exposure 1.3, SSAO, SDFGI, glow and light fog (density 0.004).
+- client/levels/l1_home_base/home_base.gd: the environment and sun moved into `build_environment()` and `build_sun()` so the audit checks the same objects the scene uses; the sun gains a warm colour, energy 1.3, angular distance 0.5 (soft shadows) and a 60 m shadow distance. Nothing else in the scene, HUD, meshes, materials or camera changed.
+- client/harness/look_audit.gd (new): checks each setting above and runs twelve controls, one per setting. On the pre-R1 environment it reports seven failures.
+- tools/run_level.py and client/debug/run_executor.gd: three filmed runs stalled on 11-12 October with no record (the client sent the first command and saved no frame; the film kept growing with an unchanged picture). The cause was not found; eight capped repeat runs did not stall. The filmed client now times out after 180 s instead of 600 s, its whole process tree is stopped, and the run executor prints a `RUN STEP` line before and after each wait so a stall shows where it stopped.
+- Evidence: receipts/R1/ holds the filmed run on the R1 commit (level-run.json, checkpoints/*.png; the film is hashed, not committed) and the benchmark before (l1-before-r1.json) and after (l1-after-r1.json) on the exported player at 1920x1080, record-only before L22 (PRF-22 thresholds 60 fps average, 45 fps 1 percent low). receipts/L1/checkpoints/*.png are the pre-R1 frames for comparison. The Phase 4 gate (receipts/phase4/) and the done-gate contract v7 (six criteria: the five L1 checks unchanged plus the look audit) ran on this commit.
+
+Read only: docs/REALISM-GROWTH-PLAN.md, docs/checks/L1-exact-checks.md, docs/BRIEF.md, docs/HANDOFF.md (top section), client/assets/environment/training_room_env.tres, client/levels/l1_home_base/home_base.gd, client/harness/look_audit.gd, client/harness/scene_audit.gd, client/debug/run_executor.gd, tools/run_level.py, client/assets/ASSET_LOG.md, receipts/R1/* (open every PNG and compare with receipts/L1/checkpoints/*.png), receipts/phase4/phase4-check.txt. You may run the checkers and tools read-only into a temporary directory. Godot: C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe. Do not change tracked files.
+
+Check each requirement and say whether the evidence supports it:
+1. Look: compare each R1 checkpoint frame with its L1 frame. Are shadows, ambient occlusion and bounced light visible? Is anything harder to read than before (labels, HUD, areas, equipment), and is any area or label lost? Name what still makes the frame read as unreal.
+2. Scope: did anything other than lighting change in the scene (meshes, materials, camera, HUD, labels, service, rules)? Do all L1 checks still pass unchanged on this commit?
+3. Look audit: does it check the environment and sun the scene actually uses? Does each control fail for its own reason? Could a scene with a flat background, flat ambient light or hard shadows pass it?
+4. Performance: are the before and after numbers measured the same way on the same build settings, and is any interference with the measurement disclosed? Do the after numbers stay above the PRF-22 thresholds?
+5. The stall change: does the 180 s cap or the RUN STEP output weaken any check, or change what an accepted run proves? Is anything claimed as found that was not found?
+6. Assets and spend: was any file downloaded, bought or generated? Is ASSET_LOG accurate? Any credential, publishing step, or real person or business.
+
+Describe each finding as a plain test case: the input state, the expected result and the actual result, with file and line. Report numbered findings, each tagged BLOCKING or NOTE. Finish with exactly two lines: `VERDICT: CLEARED FOR USE` or `VERDICT: BLOCKED`, then `REVIEWED-HEAD: <full sha of git rev-parse HEAD>`.
diff --git a/tools/run_level.py b/tools/run_level.py
index 25bf999..386aeca 100644
--- a/tools/run_level.py
+++ b/tools/run_level.py
@@ -35,6 +35,9 @@ import check_completion  # noqa: E402
 import run_harness as rh  # noqa: E402
 
 WIDTH, HEIGHT, FPS = 1920, 1080, 30
+# A filmed L1 run takes about 20 s (55 s inside the done gate). Three runs stalled on 11-12 Oct without a cause found;
+# a short cap turns a stall into a fast failure, and the client's RUN STEP lines show where it stopped.
+CLIENT_TIMEOUT_S = 180
 MIN_FRAMES = 60           # two seconds of film at FPS
 MIN_COLOURS = 200         # a rendered home base has far more; a blank or single-colour frame has one
 NONE = "-"
@@ -55,12 +58,12 @@ def run_client_filmed(run_file, record, service_url, out):
             f"--rw-checkpoints={cp_dir}"]
     proc = subprocess.Popen(args, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
     try:
-        out, _ = proc.communicate(timeout=600)
+        out, _ = proc.communicate(timeout=CLIENT_TIMEOUT_S)
     except subprocess.TimeoutExpired:
         # The WinGet shim starts the engine as a child; killing only the shim leaves the engine filming (11 Oct).
         subprocess.run(["taskkill", "/PID", str(proc.pid), "/T", "/F"], capture_output=True)
         out, _ = proc.communicate()
-        out = (out or "") + "\nclient timed out after 600 s; process tree stopped"
+        out = (out or "") + f"\nclient timed out after {CLIENT_TIMEOUT_S} s; process tree stopped"
     return subprocess.CompletedProcess(args, proc.returncode, out, ""), avi, cp_dir
 
 

 succeeded in 947ms:
FILE: docs/REALISM-GROWTH-PLAN.md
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
   17 - The equipment props are procedural stand-ins (boxes); the dehumidifier renders dark (faces inside-out).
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
   46 | R2 Equipment to real scale | Blender-built air mover, dehumidifier, moisture meter at real dimensions, with UVs and the kit material rule; fix the inside-out dehumidifier | check_kit and scene audit pass; triangle count recorded; ASSET_LOG per file |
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
FILE: docs/checks/L1-exact-checks.md
    1 # L1 �?" Business profile and home base: exact checks
    2 
    3 Approved by the founder ("go ahead with L1", 11 October 2026) and built in session 5. Evidence per check is in receipts/L1/ (frames, level-run.json, record, service evidence) and docs/HANDOFF.md; the cross-vendor review brief is checks/L1-REVIEW-PROMPT.md. Nothing here is DONE until the filmed run is ACCEPTED and the review returns CLEARED FOR USE.
    4 
    5 ## Setup
    6 - Fictional business profile only: name, Australian address, AUD, local time (Australia/Brisbane).
    7 - Test identity only. No real person, no real business.
    8 
    9 ## Checks
   10 - ACC-1a Create profile. Pass: profile saved with an Australian address; currency AUD; time zone set. Fail: any missing field, or a non-AU/NZ address is accepted.
   11 - ACC-1b Open home base. Pass: office, dispatch, equipment bay, vehicle area and drying storage all visible in the film at the first checkpoint. Fail: any of the five missing or shown as placeholder cubes.
   12 - ACC-1c Owner camera. Pass: a wide shot tilts and zooms to the building within the run. Fail: camera stays fixed or cuts.
   13 - ACC-1d HUD. Pass: six-item top nav (Home Base, Missions, Training, Business, Community, Opportunities) and four-stat header visible. Fail: any item missing or renamed.
   14 - RUL-1 Service owns state. Pass: home base state read from the service matches the client display. Fail: the client shows a value the service does not hold.
   15 - NEG-1 Bad address. Pass: a profile with an address outside both Australia and New Zealand is refused with a reason. Fail: it is accepted.
   16 
   17 ## Evidence required
   18 - Run recording (run.avi) and checkpoint PNGs at: wide view, office, equipment bay.
   19 - Completion record: actions run = 4, assertions run = all of ACC-1a to NEG-1. Mismatch fails the run.
   20 - Material audit (semantic) on every mesh in the home base. The scene audit allows no renderer other than MeshInstance3D and Label3D (a CSG shape, MultiMesh, particles, sprite or decal fails), so every mesh is every node that draws.
   21 - Performance: record numbers only for L1; pass conditions apply from L22.
   22 - Cross-vendor review of frames and code: no blocking finding.
   23 
   24 ## Prerequisites
   25 - None. L1 is the first level.
   26 
   27 ## Blocked until
   28 - Governance gates G1 (enforcer) and G2 (manifest ratified) are approved. See PLAN.md.
FILE: docs/BRIEF.md
    1 # RESTORATION WORLD �?" BRIEF v1.4 (Godot 4.7 client, staged build)
    2 
    3 Change from v1.3: decision 12 (onboarding count) updated to 21 and applied in LEVEL_MANIFEST v0.5; open list updated. Nothing else changed.
    4 
    5 ## AUTHORITY
    6 - Authorised: every step PLAN allows, done by the agent on this machine (installs, branches, draft PRs, running, filming, reading frames). The founder does not run commands or edit files.
    7 - Source order, highest first:
    8   1. Legal, safety and security rules (any source).
    9   2. Founder Master Intent v1.2 (Google Drive).
   10   3. Linear "Project $3B Spec 03".
   11   4. Spec 06.
   12   5. Linear UNI-2774.
   13   6. This brief and LEVEL_MANIFEST.md.
   14 - A conflict stops only the affected unit and is written to DECISION_REGISTER.md. Independent units continue.
   15 - Scoped blocking: a decision blocks only the levels that declare it as a prerequisite. Global gates (governance, manifest ratification, protected actions) block everything.
   16 
   17 ## FOUNDER DECISIONS RECORDED (9 October)
   18 1. Blocking model: split. Global gates stop everything; scoped deferrals stop only dependent levels. Legal, safety and security rules rank highest.
   19 2. Governance: canonical copies in this repo under docs/governance/, fingerprinted. Desktop copies are mirrors and must match or the run stops. Only the founder approves rule changes.
   20 3. Governance replacements: self-improvement charter adopted with the sandbox swapped for a local folder; enforcer-v1 brief to be read and adapted from Pi-Dev-Ops (provisional); standing-loop doctrine with the blocked-level rule added (provisional).
   21 4. Level manifest: levels 1�?"22 structure approved; exact checks written before each level is built.
   22 5. Spec 03 gaps: temporary worker, non-game dashboard, engagement-trap rules and unsafe-shortcut limits go into tier B. External provider, creator, scenario publishing and XR are deferred with founder approval (decision 5).
   23 6. Professional evidence: simulation never reaches DEMONSTRATED or VERIFIED on its own. DEMONSTRATED needs a named practical assessor's sign-off. VERIFIED needs a qualification record or employer sign-off. All evidence expires and can be revoked. Assessors are not yet named.
   24 7. Engine: Godot 4.7.
   25 8. Build order: ahead of the Founder Master's order, playable slice only, fictional data.
   26 9. Identity: one local test identity. Real identity model not decided; levels 23�?"24 blocked.
   27 10. First player: owner first. Technician claim kept only as level 2 as the loop proof; the rest of the technician pathway belongs to CARSI.
   28 11. Scope: this game covers Business Coaching, the Staff pathways and NRPG onboarding.
   29 12. Onboarding count: build to 21, per Spec 03 section 9.5 (founder answer recorded in GOVERNANCE.md). The founder's earlier figure of 24 (Founder Master) is unverified; logged as DR-001 in DECISION_REGISTER.md. Applied in LEVEL_MANIFEST v0.5.
   30 13. Asset generation: included free inference only, with no overage. Metered or rented compute banned. Each asset logged with source and licence.
   31 
   32 ## OPEN (blocking)
   33 - Assessor names for DEMONSTRATED and VERIFIED sign-off (decision 6).
   34 - Governance files: enforcer-v1 brief to be read and adapted; standing-loop doctrine to be confirmed.
   35 - Approval of listed GAP rows (gate G3). The LEVEL_MANIFEST.md v0.5 onboarding change is ratified (gate G2).
   36 
   37 ## ROUND 0 / ROUND 1 / ROUND 2 �?" CROSS-VENDOR REVIEW GATE
   38 - Review files: docs/BRIEF.md, docs/PLAN.md, docs/LEVEL_MANIFEST.md, docs/GOVERNANCE.md.
   39 - Run: `codex exec` with stdin closed. Output to receipts/roundN-codex.md.
   40 - Blocking findings halt the next phase. Up to three rounds. Still blocking after three: stop and report.
   41 - The review gates the next phase only. It does not certify the build.
   42 
   43 ## ARCHITECTURE RULE
   44 - ONE WORLD STATE, MANY RENDERERS. Rules live in a headless, deterministic, event-sourced service (TypeScript, Unite-Group apps/web, fictional data, test identity). Godot renders, captures input and sends commands. It never owns a rule.
   45 - The service reproduces scenario.ts semantics (command, expectedRevision, replay). Parity tested end to end, including revision conflicts and replay.
   46 - Mission Control's World tab reads the same state.
   47 - JSON schema defined once; GDScript types generated from it.
   48 
   49 ## PLAYTEST HARNESS
   50 - DebugConsole autoload, compiled out of player builds. Verified by an export scan AND a smoke test on the exported client that attempts debug controls; the build fails if any succeed.
   51 - Privileged controls (state, equipment, goto) target an isolated test service only. Normal commands still pass server-side permission and revision checks; negative tests cover both.
   52 - Scripted runs end with a completion record listing actions run and assertions run. The runner rejects any run whose counts don't match the file or that lacks required checkpoints.
   53 - Filming with Movie Maker is record-keeping only. Performance is a separate live wall-clock benchmark: warm-up, fixed duration, identical settings, average plus 1% low frame time, and a stall threshold stated in advance.
   54 - Material audit is semantic: correct roughness channel, normal orientation, scale and tiling, not just presence of a map.
   55 
   56 ## LEVELS
   57 - Defined only in LEVEL_MANIFEST.md. Do not reorder or invent levels outside it.
   58 - Each level declares prerequisites. A blocked prerequisite marks the level BLOCKED with the reason; dependent levels are BLOCKED too.
   59 - A level is DONE only when every manifest rule passes. Receipts name both repositories (client and service) and the exact commit of each, the schema, scenario data, asset and settings digests, the acceptance script identity and the exported build identity. Any change to those makes DONE stale until revalidated.
   60 - Continuation: after each DONE, select the next unblocked level. Never cross a blocked prerequisite.
   61 
   62 ## EVIDENCE AND LANGUAGE
   63 - Ladder: LEARNED ��' REMEMBERED ��' SIMULATED ��' DEMONSTRATED ��' VERIFIED. Simulation cannot reach DEMONSTRATED or VERIFIED alone (decision 6).
   64 - Never "certified" or "ready for certification" against a person.
   65 - Simulation values are labelled simulation. Reputation, Business Credits, Capability and Industry Contribution are four separate values. Simulated scores never create professional status.
   66 - Australian and New Zealand addresses, AUD and local time.
   67 
   68 ## ASSETS
   69 - Textures and skies: Poly Haven (CC0), licence recorded per file.
   70 - Buildings and rooms: modular kit modelled in Blender.
   71 - Equipment and props: included free inference only, no overage (decision 13). Metered or rented compute banned. Each asset logged with provider terms, output licence and source.
   72 - Blender headless cleanup; gltf-transform optimisation. Budget: under 150,000 triangles on screen, under 2 GB textures resident.
   73 
   74 ## RECEIPTS AND REPORTING
   75 - receipts/<level>/ holds the run recording, checkpoints, completion record, test results, material and performance reports, and the cross-vendor review.
   76 - One draft PR per tier with receipts linked. Never marked ready. Never auto-merged.
   77 - After each level: update docs/RECEIPTS.md and docs/HANDOFF.md.
   78 
   79 ## STOP CONDITIONS
   80 1. Money: any purchase, rented compute, credits beyond plan balance, paid asset or plugin.
   81 2. Credentials: any sign-in the agent doesn't already hold.
   82 3. Identity: levels 23�?"24 wait for the identity ruling.
   83 4. Production: nothing published, promoted, merged or sent to players. Staging sign-off does not authorise the Paying Clients release; that is a separate founder action.
   84 5. Founder intent: a conflict goes to DECISION_REGISTER.md; the affected unit stops.
   85 6. A blocking review finding not cleared in three rounds.
   86 7. Governance not in place (see GOVERNANCE.md): no protected action runs.
FILE: docs/HANDOFF.md
    1 # HANDOFF �?" Restoration World
    2 
    3 ## Session 6: R1 lighting pass (read this first)
    4 
    5 Founder goal in force: growth, expansion and realism (docs/REALISM-GROWTH-PLAN.md). L1 is CLEARED (round 5, below). R1, the first realism step, relights the home base only. Done-gate contract v7 (w_207b1d16370b): the five L1 checks unchanged plus C6, the look audit.
    6 
    7 - Environment: Godot's built-in physical sky (no download), sky ambient and reflections, filmic tone map (exposure 1.3), SSAO, SDFGI, glow, light fog. Sun: warm, energy 1.3, angular distance 0.5 (soft shadows), 60 m shadow distance. home_base.gd now builds both in build_environment() and build_sun(); nothing else in the scene changed.
    8 - client/harness/look_audit.gd (new): checks each setting, twelve controls; on the pre-R1 environment it reports seven failures (exit 1).
    9 - Benchmark before R1, current build, home base scene: 144.9 fps average, 138.2 fps 1 percent low, 0 stalls, worst frame 57.7 ms (two short headless audit runs overlapped the measurement; the average equals the earlier L1 record). After: receipts/R1/l1-after-r1.json.
   10 - Filmed-run stalls: three runs (23:20, 23:32, 00:11) sent the first command and saved no frame. Cause not found; eight capped repeat runs did not stall. The client timeout is now 180 s and the run executor prints RUN STEP lines around every wait.
   11 - Follow-ups found: the camera looks down past the yard into a flat grey void (the physical sky's ground); a ground beyond the yard needs an audited kit tile. The R1 review brief is docs/checks/R1-REVIEW-PROMPT.md.
   12 - L2 exact checks are drafted; they are committed to docs/checks/ separately after the R1 review, for the founder to approve before L2 is built.
   13 
   14 ## Session 5, part 2: L1 built
   15 
   16 Founder decisions this part: all six Poly Haven texture files OK (recorded per file in textures-manifest.json, commit 98ad4dd) and "go ahead with L1". All local; nothing pushed, merged, published or paid for. The shell was locked out once by a cwd drift into client/; the founder made a temporary junction client\docs -> docs, the shell was moved back to the root and the junction was removed (Python os.rmdir; docs/ intact, 39 files).
   17 
   18 L1 (UNI-2953) per docs/checks/L1-exact-checks.md, built and checked:
   19 - Service (worktree D:/ug-wt-rw-service, branch rw/uni-2951-service, commit b21b9322 on top of 29974287, 36e1e6d7, 1d982737 and 8deff5f5): `create-business` command (exact key set; address line1/suburb/region/postcode/country). The service owns the address rule: country AU or NZ, region an AU state/territory code or an NZ region name, postcode four digits; a refused address returns `invalid-address` with a reason (`country-outside-au-nz`, `region-unknown`, `postcode-invalid`), HTTP 400, and the attempt log now carries that reason. Currency (AUD/NZD), time zone (per AU state; Pacific/Auckland), four separate zero stats (Reputation, Business Credits, Capability, Industry Contribution) and the five home-base areas are set by the service; a client-supplied currency, stat or area is an invalid command; one business only; the address check runs before the "already exists" check. The command needs the `owner` role; the single local test identity holds `technician` and `owner`. Schema v1 extended (business, homeBase, Country, Currency, AreaId, AddressReason); rw_types.gd regenerated (gains `create_business`). check.cmd: 118 vitest tests and strict tsc pass, exit 0 (106 at 1d982737; rounds 1 to 3 added the region regression, enum reachability, frozen-event and frozen-attempt cases).
   20 - Client: client/levels/l1_home_base/home_base.gd (main scene; the Phase 4 placeholder client/main was removed) builds the home base from the kit: 18 floor slabs, 21 walls (6 with doors), 9 posts, 7 equipment props with a new untextured material client/assets/materials/equipment_paint.tres; five areas (office, dispatch, equipment bay, drying storage; vehicle area is an open slab) labelled from the service's homeBase.areas; owner camera tilts and zooms from a wide start to the wide shot over 3 s; client/ui/hud.gd shows the six-item nav, the four-stat header and a service panel, every value from the service state ("-" when the service holds none); `displayed_state()` returns what is on screen. 8 gdUnit tests pass (three new: create_business wire shape; HUD shows only service values; HUD snapshot reads the labels, not a cache).
   21 - Filmed run: client/harness/runs/l1-home-base.json, four raw commands (valid AU profile accepted; US address refused `invalid-address`/`country-outside-au-nz`; profile missing its postcode refused `invalid-command`; second NZ profile refused `invalid-stage`), 30 assertions, checkpoints wide (after action 1), office (after 3), equipment-bay (after 4). tools/run_level.py (new) films with Movie Maker at 30 fps 1920x1080, saves a frame per checkpoint after moving the camera to that view, accepts the record with check_completion against the service attempt log, compares the display snapshot at each checkpoint with the recorded service state (RUL-1), checks the film (declared frames must equal frame chunks present) and the frames (resolution, not blank), and runs fifteen controls. Result: ACCEPTED, 30/30, 281 frames, LEVEL RUN: PASS (receipts/L1/level-run.json, record, service evidence, checkpoints/*.png). run.avi (size and sha256 recorded in level-run.json for the current film) stays on disk and is gitignored.
   22 - Audits: client/harness/scene_audit.gd (new): nothing draws except MeshInstance3D and Label3D nodes (a CSG shape, MultiMesh, particles, sprite or decal fails); every mesh is from an audited kit/equipment .glb (a primitive is a placeholder), has geometry, carries the audited material for its kind, metre UVs (every triangle edge as long in UV as in metres), five area anchors and labels, on-screen triangles under 150,000. Result: 55 meshes, 1,032 triangles, PASS, 15 controls caught. material_audit.gd now also checks normal_scale = 1 and the untextured material: PASS, 3 materials, 12 controls caught. These close review A2 notes 3, 4, 5 and 6.
   23 - Phase 4 gate: 14/14 PASS including 6 controls (receipts/phase4/, re-run after the round 1 fixes; the receipts name the client commit they were run on).
   24 - Performance: tools/bench.py on the exported player with the home base scene, record-only (receipts/L1/l1-bench.json; numbers vary with desktop load). A defect found on the way: with a relative `--out` (as `--out receipts/L1`) the release player ran the whole measurement and then crashed with exit 3221225477 (0xC0000005) writing its report, 5 runs of 5; with an absolute path it passed 5 of 5. Cause: FileAccess.open fails on a relative OS path in the exported player and the report was written through the null handle. Fix: bench.py makes the path absolute, benchmark.gd refuses a relative path and checks the file handle (exit 4 with an error on stderr instead of a crash); the player was re-exported and the gate re-run; control: the new player given a relative path exits 4 with no file and no crash. Official run with the live service: 43,479 frames, 144.9 avg fps, 141.5 one-percent-low fps, 0 stalls (receipts/L1/l1-bench.json). An earlier guess (an HTTP read in flight during the scene swap, in client/core/http_json.gd) was reverted: it did not change the outcome.
   25 - Done-gate contract w_bf94c672e16a (v6, supersedes v5 w_53cfabe1dcef; 5 criteria: service checks via tools/service_check.py, types current, material audit, scene audit, filmed run). v5 could never pass: donectl runs recipes with a System32-only PATH and no APPDATA, so node, godot_console, the version-control binary and the per-user Pillow were all invisible (C1, C2, C5 failed at 35d62ef and 76b03c4). Fixed in 76b03c4 (frame check reads PNGs with the standard library) and a523837 (tools fall back to the WinGet link under USERPROFILE and the standard Node and Git install directories). verify at a523837: C1..C5 all exit 0 (logs under ~/.cache/donectl/w_bf94c672e16a/). The gate state file .claude/done/work/*/state.json is now untracked (verify rewrites it, which dirtied the tree); the result for the final commit is re-run there.
   26 - Cross-vendor review round 1 (receipts/L1/round1-codex.md, REVIEWED-HEAD 7814ce6): `VERDICT: BLOCKED`, six BLOCKING findings: (1) AU region membership used `in` on a plain object, so `toString`/`constructor`/`__proto__` pass as regions, the service commits revision 1 and then throws with no attempt logged (scenario.ts:142, world-service.ts:171); (2) scene audit ignores `material_override` (scene_audit.gd:69); (3) a procedural ArrayMesh given an audited resource path passes as kit (scene_audit.gd:59); (4) HUD `displayed()` returns the cached `_shown`, not the label text (hud.gd:73/89); (5) schema parity tests check AU/AUD membership, not the complete reachable sets (schema.test.ts:66); (6) level-run.json names client 98ad4dd (dirty tree at filming), not the reviewed code (BRIEF.md:59). Notes (not blocking): address check is format only; film checker does not decode frame payloads; instance scale escapes the UV check; world-service.test.ts:339 compares two JSON copies; material audit checks three texture slots while ASSET_LOG says every slot; ASSET_LOG still said texture approval pending. Round 2 follows the fixes.
   27 - Round 1 fixes (client commit after dfafee6; service 36e1e6d7): (1) addressReason uses Object.hasOwn; regression cases for toString/constructor/__proto__/hasOwnProperty/valueOf in scenario.test.ts and world-service.test.ts (refused region-unknown, logged 400, nothing committed; they fail with the old check). (2) scene_audit.gd fails any instance with material_override or material_overlay; control: material_override on a floor. (3) scene_audit.gd loads every audited .glb from disk, hashes each surface's arrays and requires every placed surface to match one of its file's hashes; control: a BoxMesh ArrayMesh given the path floor_2x2.glb::forged and the floor material. (4) hud.gd displayed() reads the nav buttons, stat labels and the service-panel value labels back from the controls (the service panel is now a two-column grid of labels); gdUnit test test_hud_displayed_reads_the_labels_not_a_cache edits a label behind the HUD's back and expects the snapshot to follow it; 8/8 tests pass. (5) schema.test.ts compares the complete Country and Currency sets produced by the AU and NZ paths with the enums. (6) run_level.py records client_tree_clean and service_tree_clean (porcelain status, receipts and .claude/done excluded) beside the commit hashes, and receipts/L1 is re-filmed on committed code so level-run.json names the reviewed client commit with a clean tree. Notes fixed too: film frame chunks must carry JPEG images (control: sixty empty chunks); instance scale is a scene-audit finding (control: floor scaled by two); the untextured material check covers every texture slot; world-service.test.ts:339 compares with the original attempts; ASSET_LOG records the founder's texture OK. Scene audit: 55 meshes, 1,032 triangles, 10 controls caught; material audit 12 controls caught. Not re-done: receipts/L1/l1-bench.json (record-only) was recorded on the pre-round-1 player build; the Phase 4 gate re-exports the player and records its own benchmark.
   28 - Cross-vendor review round 2 (receipts/L1/round2-codex.md, REVIEWED-HEAD eb1b569): `VERDICT: BLOCKED`, two BLOCKING findings: (1) the scene audit accepts a material by its resource path, so a ShaderMaterial that takes over the canonical floor path passes (scene_audit.gd:82); it must compare the attached material with the one on disk. (2) schema parity has no whole-set reachability test for CommandType, Choice and ServiceMode (schema.test.ts:21). Notes: film check accepts JPEG markers with no image between them; accepted events are mutable in process through service.events (scenario.ts:103); the scale check skips the World root (scene_audit.gd:149); HANDOFF counts in the first bullets were stale (now corrected). All six round 1 findings were confirmed resolved: 55 meshes, 1,032 triangles, 10 scene controls and 12 material controls caught; 4 actions, 30 assertions, 10 run controls; 281 frames decode; the film hash matches. Round 3 follows the fixes.
   29 - Round 2 fixes (client commit after e54b929; service 29974287): (1) scene_audit.gd loads each audited material from disk past the resource cache (CACHE_MODE_IGNORE) and requires the attached material to equal it property by property, resources compared by path; control: a ShaderMaterial that takes over the floor path, caught. (2) schema.test.ts proves CommandType, Choice and ServiceMode are exactly the accepted sets (an extra enum value fails). Notes: frame chunks must hold a JPEG with a frame header and a scan, at least 1 KiB (control: bare markers, caught); the scale check includes the World root (control: root scaled by two, caught); accepted events are frozen through their address (tests assert the TypeError). Scene audit: 12 controls caught; filmed run: 11 controls.
   30 - Cross-vendor review round 3 (receipts/L1/round3-codex.md, REVIEWED-HEAD 95fbc62): `VERDICT: BLOCKED`, one BLOCKING finding: a CSGBox3D or a MultiMeshInstance3D added to the world is never collected (home_base.gd _meshes gathers MeshInstance3D only), so it escapes every check and the triangle count. Notes: the film checker accepted JPEG markers with padding between them (12); attempt entries were frozen one level deep (13); HANDOFF first bullets still said ten run controls and seven scene controls, and "every mesh" was too broad (14); the geometry hash ignored the primitive type and nested resources compare by path (6); the address and time-zone rules cover AU states and NZ regions, not Broken Hill or the Chatham Islands (3, 4; the L1 fixture is Brisbane, no change). All round 2 findings confirmed resolved; 117/117 service tests; all 281 frames decoded independently.
   31 - Round 3 fixes (client commit after 2b12e91; service b21b9322): (1) scene_audit.gd fails any VisualInstance3D in the world that is not a MeshInstance3D or a Label3D; controls: a CSGBox3D, a MultiMesh of boxes. Notes fixed too: the geometry hash covers the primitive type (control: the floor arrays drawn as lines); run_level.py walks every frame's JPEG marker segments (lengths must chain; quantisation and Huffman tables; frame header at 1920x1080; a scan with at least 1 KiB of data; end marker; controls: markers around padding, a well-formed JPEG at half resolution; the real film still passes); world-service.ts deep-freezes every attempt entry (test writes to input and state, both throw; shown to fail without the fix); counts and the "every mesh" wording corrected here, in L1-exact-checks and ASSET_LOG. Not changed: address and time-zone coverage (notes 3, 4) stays as the manifest words it, AU or NZ only, per-state zones. Scene audit: 15 controls caught; filmed run: 13 controls; 118 service tests. Round 4 follows.
   32 - Cross-vendor review round 4 (receipts/L1/round4-codex.md, REVIEWED-HEAD 7b4843f; started by the Phase 4 harness session at the founder's request, committed here): `VERDICT: BLOCKED`, one BLOCKING finding: the film check walked JPEG segments without decoding, so 60 hollow payloads (empty tables, size-only frame header, padding for a scan) passed while a decoder rejects them. Notes: the scene controls after the path-takeover control also reported a floor-material mismatch (6); address validation is format only (3); material equality compares texture paths, not pixels (5); RUL-1 is checked at checkpoints (8). Round 3 finding confirmed resolved; 15 scene controls and 13 run controls pass.
   33 - Round 4 fixes: (1) client/harness/film_decode.gd decodes every frame chunk with Godot's JPEG decoder and requires 1920x1080 and at least 50 colours on a 64 x 36 sample grid (the L1 film's poorest frame shows 106; a decodable JPEG whose scan is padding shows 5); run_level.py uses it in place of the Python structure walk, failing closed if Godot cannot run; controls: the reviewer's hollow payloads, a decodable JPEG at half resolution, a decodable JPEG with no picture (fifteen run controls in all). (2) scene_audit.gd gives the floor path back to the original material after the takeover control and audits an untouched world to prove nothing leaked. (3) run_level.py stops the whole Godot process tree if the filmed client times out (the WinGet shim had left the engine running after a timeout; two verifies hung at 23:20 and 23:32 on 11 Oct, cause not found, a direct run of the same recipe in the gate environment passed in 43.5 s). Round 5 follows.
   34 - L1 CLEARED. Cross-vendor review round 5 (receipts/L1/round5-codex.md, REVIEWED-HEAD 71afd2a): `VERDICT: CLEARED FOR USE`, no blocking finding. Evidence bound to that head: filmed run on bfc5bc2 (ACCEPTED, 281 frames all decoded, 15 run controls; only receipt files changed after filming), Phase 4 gate 14/14, donectl verify PASS with C1 to C5 PROVEN, service b21b9322 (118 tests). Notes carried as follow-ups, none blocking: address validation is format only (postcode 0000 accepted; the accented NZ region Manawat��-Whanganui is refused); display snapshots are checked at checkpoints, not every frame; the scene audit hash ignores blend shapes (no bypass shown); png_check does not verify PNG checksums (the receipt PNGs decode); one service test title names time-zone, stat and area tampering but exercises currency and homeBase only. Under the manifest DONE rule L1 now has every item; the founder accepting this receipt closes it. Pushing needs ship.py with a review of the exact commit pushed; HEAD carries receipt and HANDOFF commits after 71afd2a, so pushing HEAD needs a fresh review, or 71afd2a is pushed itself.
   35 - Founder goal set this part: growth, expansion and realism. Plan written at docs/REALISM-GROWTH-PLAN.md (draft v0.1; free lighting pass first, then L2; decisions D1 to D4 listed there). The `/spm` skill is user-invoked only, so the plan was written as ordinary work.
   36 
   37 Open from L1: the dehumidifier prop renders dark from every side (faces likely inside-out in tools/build_equipment.py); left as a follow-up because the equipment files are reviewed Phase 5 artefacts. No vehicle mesh exists; the vehicle area is a labelled slab. Equipment props still have no UVs or textures.
   38 
   39 Founder decisions open: sending commits to the remote (unchanged from Session 4; a review binds to the exact commit, and the service branch now carries 1d982737, 36e1e6d7, 29974287 and b21b9322 unpushed). Next: L2 (technician claim) and L3 (workforce) both list L1 as their only prerequisite; write their exact checks and show them before building.
   40 
   41 ---
   42 
   43 ## Session 5 update
   44 
   45 Phase 5 (UNI-2952) continued, textures step. All local; nothing pushed, merged, published or paid for.
   46 
   47 Found at start: six Poly Haven jpg files already in client/assets/textures (written 11 Oct 19:11-19:12, no log entry, no founder OK recorded, not committed), and receipts/roundP12-codex.md uncommitted: review P12 returned `VERDICT: CLEARED FOR USE`, REVIEWED-HEAD 1b193f6 (Phase 5 start commit; Phase 4 harness re-checked, no blocker, notes unchanged). Also .claude/settings.json.bak-20261011, an untracked backup of the hook settings whose only difference is `${CLAUDE_PROJECT_DIR}/` in front of the two hook script paths; the tracked settings.json is unchanged. Left in place.
   48 
   49 Done this session, commit 61562b5 (done-gate contract w_414f5155ae49 v3, 3 criteria, `donectl verify` PASS bound to 61562b5: C1 check_textures, C2 check_kit, C3 material_audit with control, all exit 0; v1/v2 were superseded only to fix the Godot executable path in the C3 recipe, since cmd.exe does not resolve the WinGet link; two local-only lines were added to .git/info/exclude for the settings backup and the Godot log folder a headless run creates under client/Godot/):
   50 - Provenance: each texture's md5 equals the md5 Poly Haven publishes (api.polyhaven.com/files), licence CC0 1.0, 2,911,397 bytes total. Logged per file in client/assets/textures/textures-manifest.json and ASSET_LOG.md. Checker tools/check_textures.py re-fetches the publisher md5 live; a network failure is UNPROVEN (exit 2), never a pass. Control: a stray file in the folder makes it FAIL.
   51 - Kit rebuilt with UVs in world metres (tools/build_room_kit.py `uv_metres`); tools/check_kit.py checks TEXCOORD_0, sha256 vs manifest, triangle budget. Control: the previous .glb files have no TEXCOORD_0.
   52 - Two ORMMaterial3D materials (concrete_floor, beige_wall), audited in headless Godot by client/harness/material_audit.gd (slots, 1024 px, GL normal, uv1_scale = 1 / physical size). Control (`-- --control`): a broken material raises 6 findings.
   53 - gltf-transform re-run on the rebuilt kit: 48 to 52 bytes saved per file, originals kept.
   54 - Phase 4 gate re-run on client 61562b5 / service 8deff5f5: 14/14 PASS including 6 controls (receipts/phase4/, exit 0), so the new assets did not break the export scan, smoke probe or benchmark.
   55 - Cross-vendor review A1 (receipts/roundA1-codex.md, REVIEWED-HEAD e4658ff): `VERDICT: BLOCKED`, four BLOCKING findings, all checker gaps, none about the assets: (1) equipment .glb files never opened or inventoried; (2) triangle counts read from the manifest, not the files; (3) material slots matched by file name, so a renamed map passes; (4) roughness channel remap, normal Y inversion and tiling never checked. Notes: fixed material list, control not per-check, file totals are not scene budgets, sha256/authors/physical size unchecked, live provenance UNPROVEN in the reviewer's offline sandbox.
   56 - Review A2 (receipts/roundA2-codex.md, REVIEWED-HEAD ddd7823): `VERDICT: CLEARED FOR USE`. All four A1 findings resolved with file and line. The reviewer independently decoded all eight GLBs (212 triangles, hashes match, UVs match the metre projection) and confirmed the ARM/ORM channel order and +Y normals against Godot's documentation. Six NOTES, none blocking: (1) live publisher provenance stays UNPROVEN inside the reviewer's offline sandbox, and `--control` there exits 1 because the publisher-mismatch control needs fetched data (on this PC with network it passes); (2) authors and physical size are checked for presence, not correctness; (3) a UV-scale regression inside a GLB would pass check_kit (only presence of TEXCOORD_0 is checked); (4) a GLB with its BIN chunk removed would pass check_kit; (5) normal_scale 0 would pass the material audit; (6) scene budgets stay deferred to L1. Carry (3), (4), (5) into the L1 checks when a scene first uses the kit.
   57 - Phase 4 gate re-run on client ddd7823 / service 8deff5f5: 14/14 PASS including 6 controls (receipts/phase4/, exit 0).
   58 - Round A2 fixes (this session): tools/check_kit.py hashes, parses and counts both kit and equipment from the GLB accessors and compares to the manifests, inventory both ways, `--control` plants five defects; tools/check_textures.py checks sha256, authors, physical size and that the file name matches the entry's asset and map, `--control` plants six defects; client/harness/material_audit.gd binds each slot to the canonical path and manifest asset+map, checks texture_repeat, reads each texture's .import (identity channel remap, normal_map_invert_y false, roughness/src_normal empty, size_limit 0, mipmaps on, compress/mode 2 VRAM) and reconciles the materials folder against the audited set, `--control` plants ten defects each asserted by its own finding. The six .import files were switched to mipmaps on and VRAM compression (what Godot's detect_3d would do on first 3D use) and re-imported. ASSET_LOG now calls the sums inventory totals.
   59 - Line endings: a Python patch step wrote CRLF into files that are LF in this repo; they were converted back. receipts/roundP12-codex.md (captured Codex output, mixed CRLF/LF like roundP11) was caught by that sweep and is now uniformly CRLF; its text, including the verdict and REVIEWED-HEAD lines, is unchanged. kit-manifest.json stays CRLF as Blender writes it (same as HEAD and equipment-manifest.json).
   60 
   61 Founder decisions open: (1) OK or reject each of the six texture files (name, source, size in textures-manifest.json; all CC0, no spend); until then every entry says `founder_ok: pending`. (2) Go-ahead for L1 (UNI-2953), not started. (3) The Session 4 remote-publishing decisions are unchanged. Sending this commit to the remote needs a fresh gate run, review and receipt first (a review binds to the exact commit; P12 covers 1b193f6 only).
   62 
   63 Next in Phase 5: apply the two materials to kit pieces when the first scene uses the kit (L1); equipment textures or "included free inference" props; then L1 per checks/L1-exact-checks.md.
   64 
   65 ---
   66 
   67 ## Session 4 update
   68 
   69 PHASE 4 REVIEW CLEARED. Round P11 returned `VERDICT: CLEARED FOR USE` with no blocking findings (receipts/roundP11-codex.md, reviewed head 6f5ff9ea9a6d4beedf488ca94b4c5b988a3e7af2; the gate PASS at 14/14 was run on the same code, commit 231fcfa, receipts committed as 6f5ff9e). The founder answered the Session 3 question by telling the agent to keep going ("continue"), which this session treated as approval of more Phase 4 fix rounds. All local; nothing pushed, merged, published or paid for.
   70 
   71 Founder decisions now open: (1) go-ahead for Phase 5 assets (UNI-2952) and L1 (UNI-2953), neither started; (2) whether to push branch rw/uni-2951-service (service worktree, 8deff5f5 and earlier) and this repo via `python docs/governance/enforcer/ship.py push --remote <remote> --branch <branch>` (needs a signed receipt for the exact commit; merges and publishes are founder-only). Nothing was pushed.
   72 
   73 Sweep wf_b27b4c54-f96 finished (22 agents, 0 errors). Its final critic judged another round on number scanners and JSON parsers unlikely to find a blocker. Two of its gaps were closed by reading code: run_harness.py:90-91 writes the service's evidence response as raw bytes (nothing re-serialised before the checker reads it), and scenario.ts:70-74 accepts only an exact key set whose only number is expectedRevision, with state numbers set to constants (scenario.ts:103), so no command number reaches state arithmetic. Angles the critic named that nobody has tested, in case a P12 is wanted: a lost or retried response in the Godot client, string classifiers in the checker (id and stage tests), run-file change between the client's read and the checker's read, evidence from a different listener than the client used, Python/Node/Godot version differences, replaying events through an independent reducer, numbers and strings the service puts in responses, live mode.
   74 
   75 Open P11 notes (none blocking): a missing run file path still raises FileNotFoundError instead of returning a reason (check_completion.py, the run-file open); the service keeps the last of a duplicated key in a direct HTTP command (the checker refuses duplicate-key files, Godot never writes them); checkpoint timing has no independent evidence; non-ASCII actor names are refused (service decodes the header as Latin-1); sign of zero not kept; fixed-port listener check; probe omissions; benchmark raw samples.
   76 
   77 Review rounds and what cleared them:
   78 - P4 findings 1 and 2: RESOLVED (P5). P5 finding 3, invented response fields: RESOLVED (P6). P6 finding 2, nested bool vs number: RESOLVED (P7c).
   79 - P7c finding 2, a number JSON cannot carry (1e400): RESOLVED (P9). P9 finding 2, 1e-400 reads as 0 and 0.10000000000000001 as 0.1: RESOLVED in the service (P10 confirmed, service 8deff5f5).
   80 - P10 finding 2, a run file declaring 100.000000000000001 (Python and Godot read it as 100.0): fixed in the checker (tools/check_completion.py, commit 81f0dd6); RESOLVED (P11, forgery control F20).
   81 - Pattern: every round finds one more spelling of one class, "what the client sent vs what the evidence holds". The service reader (http-server.ts readJson) and the checker (_read) now share one rule: a number's written digits must equal its value. An independent sweep (workflow numeric-fidelity-sweep, run wf_b27b4c54-f96: 5 read-only lenses plus skeptics) ran before round P11. Fixed from it (commits 04eda96, 90cd69f): the checker now reads checkpoint after_action (reachable whole number, hits in the client's order), finds setup events by position instead of the goto- id prefix, and refuses unreadable, non-object, repeated-key and over-nested files with a reason instead of raising. Sweep notes left open (fail-closed, not fixed): non-ASCII actor names are logged as Latin-1 by the service and the run is refused; the Godot client keeps about 15 significant digits; sign of zero is not kept; run_harness.py does not catch a checker error.
   82 
   83 State: client repo reviewed at 6f5ff9e; service worktree D:/ug-wt-rw-service branch rw/uni-2951-service at 8deff5f5 (unchanged since P10). Last full gate PASS: 14/14 on code 231fcfa / service 8deff5f5, 36 checker unit tests, forgery controls F8-F22.
   84 
   85 Do not change tracked code without a new gate run and review: a review binds to the exact commit.
   86 
   87 Lesson: never leave the shell in a subfolder. The tool hook paths in .claude/settings.json are relative to the repo root, so a shell left in tools\ blocked every tool call until the founder made a temporary folder link (tools\docs to docs\) and removed it again; verified removed, docs\ intact (38 files).
   88 
   89 Same notes still open as Session 3, plus: checkpoint positions and order are now checked, but their timing has no independent evidence; a missing path and an explicit null are conflated in an assertion; the harness accepts any listener on its fixed port; P3 notes 6, 11, 12, 14.
   90 
   91 ---
   92 
   93 ## Session 3 update
   94 
   95 STOPPED again: Phase 4 review P4 returned BLOCKED (receipts/roundP4-codex.md, reviewed head 040789f). Do not start a 5th round or Phase 5 / L1 without a founder go-ahead.
   96 
   97 Done this session (all local; nothing pushed, merged or published, nothing paid for):
   98 - Manifest v0.5 RATIFIED by the founder (UNI-2949): commit 85636d5. DR-001 closed. Gate G2 is fully ratified. Remaining open gate: G3 (GAP rows).
   99 - Phase 4 gate re-run on c8e41f0 / service bac4ccc0: 70 service tests + strict tsc pass, 20 checker tests pass, phase4_check 14/14 PASS incl. 6 controls. Receipts committed: 040789f.
  100 - Review P4: P3 findings 8 and 9 RESOLVED. Finding 10 only partly resolved. Two BLOCKING findings:
  101   1. Privileged control requests that fail transport checks (malformed /test/reset, /test/fixture, /test/goto return 400; oversized /test/goto returns 413) are rejected in http-server.ts:119 before logging, so the attempt log shows zero attempts. Fix: log them, add negative controls.
  102   2. check_completion.py:98 uses only the last control and ignores earlier attempts. A real sequence (goto, rejected hidden reflect, goto, three smoke actions) passed. Fix: run_harness.py:70 shares one service across runs, so capture an attempt-sequence baseline before each client launch and validate every attempt after it, including exactly the declared setup.
  103 - Notes (not blocking): checkpoint positions (after_action) not verified; attempt snapshots mutable in-process (world-service.ts:122/179); probe.gd does not exercise --rw-run or reset/goto/fixture (P3 note 11); debug_console.gd:56 reads /world without a test-mode check; gen-gdscript.ts:36 hardcodes schema version 1; bench raw samples not kept.
  104 - This is review round 4 on Phase 4 (P1, P3, P4 returned verdicts; P2 had none). BRIEF stop condition 6 (blocking finding not cleared in three rounds) still applies.
  105 
  106 Founder decision needed: approve a 5th round to fix the two blocking findings (recommended, both are small and the fix is specified above), or change the approach.
  107 
  108 Not started: Phase 5 assets (UNI-2952), L1 (UNI-2953).
  109 
  110 ---
  111 
  112 ## Session 2 update
  113 
  114 STOPPED on BRIEF stop condition 6: a blocking review finding not cleared in three rounds (Phase 4, UNI-2951).
  115 
  116 Done this session (all local; nothing pushed, merged or published):
  117 - Manifest v0.5 (UNI-2949): onboarding = 21 modules (Spec 03 ��9.5); DR-001 logged in DECISION_REGISTER.md; BRIEF v1.4, PLAN v1.5. Review D3 BLOCKED, fixed; D4 CLEARED. Awaiting founder ratification of v0.5.
  118 - Enforcer hook (UNI-2950, Done): .claude/settings.json, PreToolUse gate on every tool with onFailure=block, SessionStart injects PRODUCTION-RULES.md; PowerShell tool and codex/artlist/higgsfield/minimax MCP servers denied in this repo. Review H1 BLOCKED, fixed; H2 CLEARED. Enforcer classifier itself still NOT cleared.
  119 - Phase 4 harness (UNI-2951, NOT cleared):
  120   - Service: local worktree D:\ug-wt-rw-service of CleanExpo/Unite-Group, local branch rw/uni-2951-service (from origin/codex/uni-2774-world-playtest), commits 4e901d44, 427c138b. Event-sourced WorldService around scenario.ts, service-owned permission check with denial audit, loopback HTTP, test-only privileged controls, JSON schema + GDScript generator. 66 vitest tests + strict tsc pass. node_modules is a junction to D:\Unite-Group\Unite-Group\apps\web\node_modules. The main Unite-Group checkout was not touched.
  121   - Client: client/ (Godot 4.7.2). DebugConsole and run executor under client/debug/, excluded from the player export. Export scan + exported smoke probe, completion-record checker, run driver, live benchmark (record-only), gdUnit4 v6.2.2 (works on 4.7.2; its README lists up to 4.6). Godot 4.7.2 export templates installed after SHA-512 match.
  122   - Gate: python tools/phase4_check.py -> 14/14 PASS incl. 6 controls (receipts/phase4/).
  123   - Reviews: P1 BLOCKED (4 findings); P2 NO VERDICT (reviewer provider content flag); P3 BLOCKED. P1 findings 1, 3, 4 resolved. Still open: completion records are not fully bound to service evidence (P3 findings 8-10): typed actions not bound to recorded commands; intermediate state contents not verified against the service; rejected attempts (invalid, stale, conflict, replay) not logged by the service.
  124 - Recommended fix (needs founder go-ahead for a 4th review round): test service keeps an attempt log of every command (actor, command, result code, returned state); checker compares the record's commands, responses and states field-for-field against that log and binds each declared action to its command and actor. Then P4 review.
  125 
  126 Not started (halted by the stop): Phase 5 assets (UNI-2952), L1 (UNI-2953).
  127 
  128 ---
  129 
  130 # Session 1 handoff (original)
  131 
  132 ## Who and what
  133 - Phill McGurk, Founder/CEO Unite-Group. Not an engineer: plain English, dot points, give a recommendation. Hands-off: the agent does every step; he only pastes one block. No dates or calendars ("AI time frames"). Output ONLY the block when he asks for a paste block. Any agent that changes browser zoom sets it back to 80%.
  134 - Restoration World: persistent restoration-industry game, Godot 4.7 desktop client. One world state, many renderers: rules live in a headless deterministic event-sourced service (TypeScript, Unite-Group apps/web). Godot renders, captures input, sends commands, owns no rules. Fictional data, one local test identity.
  135 - Source order: legal/safety/security; Founder Master Intent v1.2; Linear "Project $3B Spec 03"; Spec 06; Linear UNI-2774; BRIEF.md and LEVEL_MANIFEST.md.
  136 
  137 ## Standing constraints (do not relax)
  138 - No self-certification. Every brief/gate needs a visible cross-vendor review (codex exec, stdin closed, output to receipts\).
  139 - No spend, rented compute, paid asset or credential without approval. Nothing published, promoted, merged or sent to players. Paying Clients release is a separate founder action.
  140 - Levels 23-24 blocked on identity. Never write "certified" against a person.
  141 
  142 ## Where the work is
  143 - Local repo (git, branch main, NOT pushed): C:\Users\Disaster Recovery 4\restoration-world-r0 on Phill's desktop. Latest commit 0c43d2d.
  144 - GitHub target: CleanExpo/Restoration-World (private). Push is blocked until the founder turns on branch protection and confirms no agent push credentials.
  145 - Docs: docs\BRIEF.md v1.3, PLAN.md v1.4, LEVEL_MANIFEST.md v0.4 (draft, not ratified), GOVERNANCE.md, five design docs (BLUEPRINT, PLAYER_PATHWAY_MAP, GAME_SYSTEMS_CONTRACT, PROGRESSION_EVIDENCE_MODEL, SCENARIO_AUTHORING_SPEC; review round D2 CLEARED), checks\L1-exact-checks.md (draft).
  146 - Toolchain installed: Godot 4.7.2, Blender 4.5.10 LTS portable (C:\Users\Disaster Recovery 4\Tools\blender-4.5.10-windows-x64), gltf-transform 4.5.1, FFmpeg 8.1.1, Python 3.11, Node. gdUnit4 to be added inside the Godot project.
  147 
  148 ## Governance state
  149 - Enforcer (docs\governance\enforcer): default-deny hook with ONE gated door ship.py (HMAC-signed receipt, committed checks re-run, review stamped for HEAD, pushes only the receipt SHA to the one verified URL). 34 tests; red-then-green proof passed (receipts\proof-r10.txt).
  150 - Cross-vendor review of the enforcer: rounds 0-8 BLOCKED and fixed. Round 9 returned NO VERDICT (provider cyber filter). Enforcer is NOT marked cleared. Real boundary = GitHub branch protection + no agent credentials + founder-only merges. Hook is not yet installed in a settings file.
  151 - Founder gates: G1 approved (new enforcer written); G2 ratified "as written" (manifest v0.4 structure); G3 no GAP rows approved.
  152 
  153 ## Founder decisions from the grill
  154 - Standing loop: continue to next unit; stop after 3 zero-progress units.
  155 - Onboarding count: build to 21 per Spec 03 (Founder Master says 24, unverified). NOT yet applied to BRIEF/MANIFEST; L18/L19 still show D-onboarding. Recommended: issue manifest v0.5 applying it and ratify.
  156 - Assessors: two independent CARSI instructors (not yet named; blocks L24).
  157 - Identity: test identity only for the build; real model undecided (blocks L23-L24).
  158 - TradeHall: check repo deploy config first (CleanExpo/CleanExpo247-Coastal-Pavilion; read only; Vercel scope unite-group).
  159 
  160 ## Open items
  161 - Founder: confirm branch protection on Restoration-World; name two CARSI assessors; real identity model; approve/defer each GAP row; confirm PRF-22 (avg >=60 fps, 1% low >=45 fps, 60 s warm-up, 300 s run, stall >100 ms).
  162 - Unverified: CI status of CleanExpo/Unite-Group main.
  163 - Hook install: add PreToolUse hook setting in the repo and inject PRODUCTION-RULES.md.
  164 - Phase 4 harness not started.
  165 
  166 ## Next steps, in order
  167 1. Manifest v0.5: apply 21-module decision; re-run design review.
  168 2. Phase 4 harness: DebugConsole autoload (compiled out of player builds) + export scan + exported-client smoke test; isolated test service; run files end with completion record, runner rejects mismatched counts; separate live performance benchmark.
  169 3. Phase 5 foundation assets (UNI-2952). DONE: Blender kit (5 pieces), equipment (3), HUD theme, shared environment, `client/assets/ASSET_LOG.md` (212 triangles, no spend), gltf-transform run (no gain on bare meshes). Phase 4 pushed to CleanExpo/Restoration-World as `rw/uni-2951-phase4` (no PR). OPEN: Poly Haven CC0 textures, one founder OK per file (name, source, size), licence logged per file; then re-run gltf-transform and check the 2 GB texture budget. Any new commit needs a fresh gate run, review and receipt before another push.
  170 4. L1 per approved exact checks (checks\L1-exact-checks.md), shown to the founder before build.
  171 5. Continue levels in manifest order; blocked prerequisites mark dependents BLOCKED.
  172 
  173 ## Stop conditions
  174 Money; credentials; identity; production release; founder-intent conflict (log to DECISION_REGISTER.md); blocking review finding not cleared in three rounds; governance not in place.
FILE: client/assets/environment/training_room_env.tres
    1 [gd_resource type="Environment" load_steps=3 format=3]
    2 
    3 [sub_resource type="PhysicalSkyMaterial" id="sky_material"]
    4 rayleigh_coefficient = 2.0
    5 mie_coefficient = 0.005
    6 turbidity = 10.0
    7 ground_color = Color(0.46, 0.42, 0.35, 1)
    8 
    9 [sub_resource type="Sky" id="sky"]
   10 sky_material = SubResource("sky_material")
   11 
   12 [resource]
   13 background_mode = 2
   14 sky = SubResource("sky")
   15 ambient_light_source = 3
   16 reflected_light_source = 2
   17 tonemap_mode = 2
   18 tonemap_exposure = 1.3
   19 tonemap_white = 6.0
   20 ssao_enabled = true
   21 ssao_radius = 1.0
   22 ssao_intensity = 2.0
   23 sdfgi_enabled = true
   24 sdfgi_use_occlusion = true
   25 sdfgi_min_cell_size = 0.2
   26 glow_enabled = true
   27 glow_intensity = 0.4
   28 glow_bloom = 0.05
   29 fog_enabled = true
   30 fog_light_color = Color(0.82, 0.84, 0.86, 1)
   31 fog_density = 0.004
   32 fog_sky_affect = 0.1
FILE: client/levels/l1_home_base/home_base.gd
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
   42 	["dehumidifier.glb", 4.8, 5.2, 0], ["dehumidifier.glb", 5.4, 5.2, 0], ["air_mover.glb", 7.2, 5.0, 90],
   43 ]
   44 ## Camera poses: [position, look-at target, fov]. The owner camera opens on wide-start and tilts and zooms to wide.
   45 const VIEWS := {
   46 	"wide-start": [Vector3(7.0, 18.0, 28.0), Vector3(7.0, 0.0, 3.0), 70.0],
   47 	"wide": [Vector3(7.0, 9.0, 14.0), Vector3(7.0, 0.5, 3.0), 45.0],
   48 	"office": [Vector3(2.0, 9.0, 6.5), Vector3(2.0, 0.0, 2.0), 50.0],
   49 	"equipment-bay": [Vector3(6.0, 8.0, 6.5), Vector3(6.0, 0.0, 2.0), 50.0],
   50 }
   51 const ENVIRONMENT := "res://assets/environment/training_room_env.tres"
   52 const TILT_ZOOM_S := 3.0
   53 const VIEW_MOVE_S := 1.0
   54 const REFRESH_S := 1.0
   55 
   56 signal camera_arrived
   57 
   58 var _client: RWServiceClient
   59 var _hud: RWHud
   60 var _cam: Camera3D
   61 var _labels := {}
   62 var _from: Array = []
   63 var _to: Array = []
   64 var _t := 0.0
   65 var _dur := 0.0
   66 var _moving := false
   67 
   68 
   69 func _ready() -> void:
   70 	add_child(build_world())
   71 	add_child(build_environment())
   72 	add_child(build_sun())
   73 	_cam = Camera3D.new()
   74 	add_child(_cam)
   75 	_cam.make_current()
   76 	_set_pose(VIEWS["wide-start"])
   77 	_hud = RWHud.new()
   78 	add_child(_hud)
   79 	var url: String = load("res://core/boot.gd").user_arg("--rw-service=")
   80 	_client = RWServiceClient.new(url)
   81 	add_child(_client)
   82 	_client.state_changed.connect(_show)
   83 	var timer := Timer.new()
   84 	timer.wait_time = REFRESH_S
   85 	timer.autostart = true
   86 	timer.timeout.connect(func() -> void: _client.refresh())
   87 	add_child(timer)
   88 	await refresh()
   89 	await show_view("wide", TILT_ZOOM_S)
   90 
   91 
   92 ## The sky, ambient light, tone map and post effects (R1 lighting pass). The look audit (harness/look_audit.gd) checks it.
   93 static func build_environment() -> WorldEnvironment:
   94 	var env := WorldEnvironment.new()
   95 	env.name = "Environment"
   96 	env.environment = load(ENVIRONMENT)
   97 	return env
   98 
   99 
  100 ## Late-morning Queensland sun: warm, soft-edged shadows (angular distance), shadows out to the vehicle area.
  101 ## The physical sky takes its sun position and colour from this light.
  102 static func build_sun() -> DirectionalLight3D:
  103 	var sun := DirectionalLight3D.new()
  104 	sun.name = "Sun"
  105 	sun.rotation_degrees = Vector3(-55, 35, 0)
  106 	sun.light_color = Color(1.0, 0.96, 0.9)
  107 	sun.light_energy = 1.3
  108 	sun.light_angular_distance = 0.5
  109 	sun.shadow_enabled = true
  110 	sun.directional_shadow_max_distance = 60.0
  111 	return sun
  112 
  113 
  114 ## Builds the geometry and the five area anchors with their labels. Deterministic; needs no scene tree or service.
  115 func build_world() -> Node3D:
  116 	var world := Node3D.new()
  117 	world.name = "World"
  118 	for id in AREAS:
  119 		var area := Node3D.new()
  120 		area.name = "area_" + id  # ":" is not allowed in a node name
  121 		var anchor: Array = AREAS[id]["anchor"]
  122 		area.position = Vector3(anchor[0], 0, anchor[1])
  123 		world.add_child(area)
  124 		for cell in AREAS[id]["floors"]:
  125 			world.add_child(_place("floor_2x2.glb", cell[0], cell[1], 0))
  126 		var label := Label3D.new()
  127 		label.name = "label_" + id
  128 		label.text = ""
  129 		label.font_size = 64
  130 		label.pixel_size = 0.005
  131 		label.outline_size = 12
  132 		label.billboard = BaseMaterial3D.BILLBOARD_ENABLED
  133 		label.position = Vector3(anchor[0], 1.5 if id == "vehicle-area" else 3.4, anchor[1])
  134 		world.add_child(label)
  135 	for w in WALLS:
  136 		world.add_child(_place(w[0], w[1], w[2], w[3]))
  137 	for p in POSTS:
  138 		world.add_child(_place("corner_post.glb", p[0], p[1], 0))
  139 	for e in EQUIPMENT_PLACES:
  140 		world.add_child(_place(e[0], e[1], e[2], e[3]))
  141 	return world
  142 
  143 
  144 ## One kit or equipment piece at (x, z) on the floor, with the audited material for its kind on every surface.
  145 func _place(file: String, x: float, z: float, rot_deg: float) -> Node3D:
  146 	var dir := EQUIPMENT if KIND[file] == "equipment" else KIT
  147 	var piece: Node3D = (load(dir + file) as PackedScene).instantiate()
  148 	piece.position = Vector3(x, 0, z)
  149 	piece.rotation_degrees = Vector3(0, rot_deg, 0)
  150 	var mat: Material = load(MATERIALS[KIND[file]])
  151 	for mi in _meshes(piece, []):
  152 		for i in mi.mesh.get_surface_count():
  153 			mi.set_surface_override_material(i, mat)
  154 	return piece
  155 
  156 
  157 static func _meshes(node: Node, out: Array) -> Array:
  158 	if node is MeshInstance3D:
  159 		out.append(node)
  160 	for child in node.get_children():
  161 		_meshes(child, out)
  162 	return out
  163 
  164 
  165 ## Reads the service and renders what it returned.
  166 func refresh() -> Dictionary:
  167 	return await _client.refresh()
  168 
  169 
  170 func _show(state: Dictionary) -> void:
  171 	_hud.show_state(state)
  172 	var areas: Array = []
  173 	if typeof(state.get("homeBase")) == TYPE_DICTIONARY:
  174 		areas = state.homeBase.get("areas", [])
  175 	for id in AREAS:
  176 		var text := ""
  177 		for a in areas:
  178 			if typeof(a) == TYPE_DICTIONARY and a.get("id") == id:
  179 				text = String(a.get("label", ""))
  180 		var label: Label3D = get_node_or_null("World/label_" + id)
  181 		if label != null:
  182 			label.text = text
  183 
  184 
  185 ## Exactly what is on screen: HUD values plus the five area labels. A checker compares this with the service state.
  186 func displayed_state() -> Dictionary:
  187 	var shown := _hud.displayed()
  188 	var labels := {}
  189 	for id in AREAS:
  190 		var label: Label3D = get_node_or_null("World/label_" + id)
  191 		labels[id] = label.text if label != null else ""
  192 	shown["area_labels"] = labels
  193 	return shown
  194 
  195 
  196 ## Moves the owner camera to a named view over `seconds`, then returns.
  197 func show_view(view: String, seconds: float = VIEW_MOVE_S) -> void:
  198 	if not VIEWS.has(view):
  199 		push_error("unknown camera view: " + view)
  200 		return
  201 	_from = [_cam.position, _target(), _cam.fov]
  202 	_to = VIEWS[view]
  203 	_t = 0.0
  204 	_dur = maxf(seconds, 0.001)
  205 	_moving = true
  206 	await camera_arrived
  207 
  208 
  209 ## Returns once the opening tilt-and-zoom (or any camera move) has finished.
  210 func camera_ready() -> void:
  211 	if _moving:
  212 		await camera_arrived
  213 
  214 
  215 func _process(delta: float) -> void:
  216 	if not _moving:
  217 		return
  218 	_t = minf(_t + delta, _dur)
  219 	var k := smoothstep(0.0, 1.0, _t / _dur)
  220 	_set_pose([_from[0].lerp(_to[0], k), _from[1].lerp(_to[1], k), lerpf(_from[2], _to[2], k)])
  221 	if _t >= _dur:
  222 		_moving = false
  223 		camera_arrived.emit()
  224 
  225 
  226 func _set_pose(pose: Array) -> void:
  227 	_cam.position = pose[0]
  228 	_cam.look_at(pose[1])
  229 	_cam.fov = pose[2]
  230 	set_meta("look_target", pose[1])
  231 
  232 
  233 func _target() -> Vector3:
  234 	return get_meta("look_target", Vector3.ZERO)
FILE: client/harness/look_audit.gd
    1 extends SceneTree
    2 ## Look audit for the L1 home base lighting (R1, docs/REALISM-GROWTH-PLAN.md). Run:
    3 ##   <godot console exe> --headless --path client --script res://harness/look_audit.gd [-- --control]
    4 ## Checks the environment and sun that RWHomeBase.build_environment() and build_sun() give the scene:
    5 ##   - the background is a sky drawn by a PhysicalSkyMaterial (built in; no downloaded file);
    6 ##   - ambient and reflected light come from that sky, not from a flat colour;
    7 ##   - filmic tone map; SSAO, SDFGI and glow on; fog on and light (density above 0, at most MAX_FOG);
    8 ##   - the sun casts shadows with a soft edge (angular distance above 0).
    9 ## This proves the settings, not the look; the filmed checkpoint frames carry the look.
   10 ## `--control` plants one change per setting and fails unless each raises its own named finding.
   11 ## Exit 0 = pass, 1 = a check failed, 2 = could not run.
   12 
   13 const MAX_FOG := 0.01
   14 
   15 var fails: Array[String] = []
   16 
   17 
   18 func _fail(msg: String) -> void:
   19 	fails.append(msg)
   20 	printerr("FAIL: ", msg)
   21 
   22 
   23 func _init() -> void:
   24 	var env_node := RWHomeBase.build_environment()
   25 	var sun := RWHomeBase.build_sun()
   26 	if env_node.environment == null:
   27 		printerr("environment missing: ", RWHomeBase.ENVIRONMENT)
   28 		env_node.free()
   29 		sun.free()
   30 		quit(2)
   31 		return
   32 	audit(env_node.environment, sun, "home base")
   33 	if "--control" in OS.get_cmdline_user_args():
   34 		_controls(env_node.environment, sun)
   35 	env_node.free()
   36 	sun.free()
   37 	if fails.is_empty():
   38 		print("LOOK AUDIT: PASS")
   39 		quit(0)
   40 	else:
   41 		print("LOOK AUDIT: FAIL (", fails.size(), " problems)")
   42 		quit(1)
   43 
   44 
   45 func audit(env: Environment, sun: DirectionalLight3D, label: String) -> void:
   46 	if env.background_mode != Environment.BG_SKY or env.sky == null:
   47 		_fail("%s: background is not a sky" % label)
   48 	elif not env.sky.sky_material is PhysicalSkyMaterial:
   49 		_fail("%s: sky is not drawn by a PhysicalSkyMaterial" % label)
   50 	if env.ambient_light_source != Environment.AMBIENT_SOURCE_SKY:
   51 		_fail("%s: ambient light does not come from the sky" % label)
   52 	if env.reflected_light_source != Environment.REFLECTION_SOURCE_SKY:
   53 		_fail("%s: reflections do not come from the sky" % label)
   54 	if env.tonemap_mode != Environment.TONE_MAPPER_FILMIC:
   55 		_fail("%s: tone map is not filmic" % label)
   56 	if not env.ssao_enabled:
   57 		_fail("%s: SSAO is off" % label)
   58 	if not env.sdfgi_enabled:
   59 		_fail("%s: SDFGI is off" % label)
   60 	if not env.glow_enabled:
   61 		_fail("%s: glow is off" % label)
   62 	if not env.fog_enabled:
   63 		_fail("%s: fog is off" % label)
   64 	elif env.fog_density <= 0.0 or env.fog_density > MAX_FOG:
   65 		_fail("%s: fog density %.4f is not in (0, %.2f]" % [label, env.fog_density, MAX_FOG])
   66 	if not sun.shadow_enabled:
   67 		_fail("%s: sun casts no shadows" % label)
   68 	if sun.light_angular_distance <= 0.0:
   69 		_fail("%s: sun shadows have a hard edge (angular distance 0)" % label)
   70 
   71 
   72 func _controls(base_env: Environment, base_sun: DirectionalLight3D) -> void:
   73 	var before := fails.size()
   74 	audit(base_env, base_sun, "<control baseline>")
   75 	if fails.size() != before:
   76 		_fail("control baseline: the unchanged environment produced findings")
   77 	var cases := [
   78 		["flat colour background", func(e: Environment, _s: DirectionalLight3D) -> void: e.background_mode = Environment.BG_COLOR, "background is not a sky"],
   79 		["procedural sky instead of physical", func(e: Environment, _s: DirectionalLight3D) -> void: e.sky.sky_material = ProceduralSkyMaterial.new(), "PhysicalSkyMaterial"],
   80 		["flat ambient colour", func(e: Environment, _s: DirectionalLight3D) -> void: e.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR, "ambient light"],
   81 		["reflections off", func(e: Environment, _s: DirectionalLight3D) -> void: e.reflected_light_source = Environment.REFLECTION_SOURCE_DISABLED, "reflections"],
   82 		["linear tone map", func(e: Environment, _s: DirectionalLight3D) -> void: e.tonemap_mode = Environment.TONE_MAPPER_LINEAR, "tone map"],
   83 		["SSAO off", func(e: Environment, _s: DirectionalLight3D) -> void: e.ssao_enabled = false, "SSAO is off"],
   84 		["SDFGI off", func(e: Environment, _s: DirectionalLight3D) -> void: e.sdfgi_enabled = false, "SDFGI is off"],
   85 		["glow off", func(e: Environment, _s: DirectionalLight3D) -> void: e.glow_enabled = false, "glow is off"],
   86 		["fog off", func(e: Environment, _s: DirectionalLight3D) -> void: e.fog_enabled = false, "fog is off"],
   87 		["fog thick enough to hide the yard", func(e: Environment, _s: DirectionalLight3D) -> void: e.fog_density = 0.05, "fog density"],
   88 		["sun shadows off", func(_e: Environment, s: DirectionalLight3D) -> void: s.shadow_enabled = false, "no shadows"],
   89 		["hard-edged sun shadows", func(_e: Environment, s: DirectionalLight3D) -> void: s.light_angular_distance = 0.0, "hard edge"],
   90 	]
   91 	for c in cases:
   92 		var env: Environment = base_env.duplicate(true)
   93 		var sun: DirectionalLight3D = base_sun.duplicate()
   94 		(c[1] as Callable).call(env, sun)
   95 		var from := fails.size()
   96 		audit(env, sun, "<control: %s>" % c[0])
   97 		var found := false
   98 		for i in range(from, fails.size()):
   99 			if fails[i].contains(c[2]):
  100 				found = true
  101 		fails.resize(from)
  102 		sun.free()
  103 		if found:
  104 			print("control %s: caught" % c[0])
  105 		else:
  106 			_fail("control not caught: %s (no finding containing '%s')" % [c[0], c[2]])
FILE: client/harness/scene_audit.gd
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
   14 ##   - every surface carries the audited material for the file's kind (home_base.gd KIND -> MATERIALS), nothing else, and the
   15 ##     attached material equals the file parsed from disk property by property, so a material that merely took over the
   16 ##     audited path (take_over_path) is refused (review L1 round 2, finding 1);
   17 ##   - kit pieces keep metre UVs: every triangle edge is as long in UV space as in metres (review A2 note 3);
   18 ##   - the five area anchors and their labels exist;
   19 ##   - the on-screen triangle total (every placed instance) is under the 150,000 budget. This is the real scene budget the
   20 ##     Phase 5 inventory totals deferred to L1.
   21 ## `--control` plants single defects and fails unless each raises its own named finding.
   22 ## Exit 0 = pass, 1 = a check failed, 2 = could not run.
   23 
   24 const SCENE := "res://levels/l1_home_base/home_base.tscn"
   25 const BUDGET := 150000
   26 const UV_TOL := 0.002
   27 
   28 var fails: Array[String] = []
   29 ## file name -> sha256 of every surface's arrays, loaded from the audited .glb files themselves (the reference).
   30 var _reference := {}
   31 ## material path -> the material parsed from disk, bypassing the resource cache (what the material audit audited).
   32 var _disk := {}
   33 
   34 
   35 func _fail(msg: String) -> void:
   36 	fails.append(msg)
   37 	printerr("FAIL: ", msg)
   38 
   39 
   40 func _init() -> void:
   41 	if not ResourceLoader.exists(SCENE):
   42 		printerr("scene missing: ", SCENE)
   43 		quit(2)
   44 		return
   45 	var scene: RWHomeBase = (load(SCENE) as PackedScene).instantiate()
   46 	_load_reference()
   47 	var world := scene.build_world()
   48 	var triangles := audit(world, "home base")
   49 	print("SCENE AUDIT: %d meshes, %d triangles on screen (budget %d)" % [RWHomeBase._meshes(world, []).size(), triangles, BUDGET])
   50 	world.free()
   51 	if "--control" in OS.get_cmdline_user_args():
   52 		_controls(scene)
   53 	scene.free()
   54 	if fails.is_empty():
   55 		print("SCENE AUDIT: PASS")
   56 		quit(0)
   57 	else:
   58 		print("SCENE AUDIT: FAIL (", fails.size(), " problems)")
   59 		quit(1)
   60 
   61 
   62 ## Audits one built world. Returns the on-screen triangle total.
   63 func audit(world: Node, label: String) -> int:
   64 	var total := 0
   65 	var meshes: Array = RWHomeBase._meshes(world, [])
   66 	if meshes.is_empty():
   67 		_fail("%s: no meshes" % label)
   68 	for node: Node in _visuals(world, []):
   69 		if not (node is MeshInstance3D or node is Label3D):
   70 			_fail("%s: %s renders with %s, which the audit cannot check (only MeshInstance3D and Label3D may render)" % [label, node.get_path() if node.is_inside_tree() else node.name, node.get_class()])
   71 	for mi: MeshInstance3D in meshes:
   72 		var where := "%s: %s" % [label, mi.get_path() if mi.is_inside_tree() else mi.name]
   73 		if mi.mesh == null:
   74 			_fail("%s: no mesh" % where)
   75 			continue
   76 		if mi.material_override != null or mi.material_overlay != null:
   77 			_fail("%s: material_override or material_overlay is set (%s); only the audited surface materials may render" % [where,
   78 				mi.material_override.resource_path if mi.material_override else mi.material_overlay.resource_path])
   79 		var scale := _world_basis(mi, world).get_scale()
   80 		if not scale.is_equal_approx(Vector3.ONE):
   81 			_fail("%s: instance is scaled %s; kit UVs are metres only at scale 1" % [where, scale])
   82 		var src := String(mi.mesh.resource_path).get_slice("::", 0)
   83 		var file := src.get_file()
   84 		if not ((src.begins_with(RWHomeBase.KIT) or src.begins_with(RWHomeBase.EQUIPMENT)) and RWHomeBase.KIND.has(file)):
   85 			_fail("%s: mesh %s is not from the audited kit or equipment files (placeholder?)" % [where, mi.mesh.resource_path])
   86 			continue
   87 		var want: String = RWHomeBase.MATERIALS[RWHomeBase.KIND[file]]
   88 		if mi.mesh.get_surface_count() == 0:
   89 			_fail("%s: %s has no geometry" % [where, file])
   90 			continue
   91 		for s in mi.mesh.get_surface_count():
   92 			var mat := mi.get_surface_override_material(s)
   93 			if mat == null or not RWHomeBase.MATERIALS.values().has(mat.resource_path):
   94 				_fail("%s: %s surface %d material %s is not an audited material" % [where, file, s, mat.resource_path if mat else "<none>"])
   95 			elif mat.resource_path != want:
   96 				_fail("%s: %s surface %d has the wrong material %s, expected %s" % [where, file, s, mat.resource_path, want])
   97 			elif not _same_material(mat, _from_disk(want)):
   98 				_fail("%s: %s surface %d material does not equal the audited material on disk at %s (took over the path?)" % [where, file, s, want])
   99 			var arrays := mi.mesh.surface_get_arrays(s)
  100 			if not (_reference.get(file, []) as Array).has(_arrays_hash(mi.mesh, s)):
  101 				_fail("%s: %s surface %d geometry does not match the audited file (placeholder carrying an audited path?)" % [where, file, s])
  102 			var verts: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
  103 			var idx: PackedInt32Array = arrays[Mesh.ARRAY_INDEX]
  104 			if verts.is_empty():
  105 				_fail("%s: %s surface %d has no vertices" % [where, file, s])
  106 				continue
  107 			total += (idx.size() if not idx.is_empty() else verts.size()) / 3
  108 			if src.begins_with(RWHomeBase.KIT):
  109 				_check_uv(arrays, "%s: %s surface %d" % [where, file, s])
  110 	for id in RWTypes.AREAID_ALL:
  111 		if world.find_child("area_" + id, true, false) == null:
  112 			_fail("%s: area %s missing" % [label, id])
  113 		if world.find_child("label_" + id, true, false) == null:
  114 			_fail("%s: label for area %s missing" % [label, id])
  115 	if total >= BUDGET:
  116 		_fail("%s: %d triangles on screen, budget %d" % [label, total, BUDGET])
  117 	return total
  118 
  119 
  120 ## Metre UVs: for every triangle edge, UV length equals 3D length (box projection along the face's axis keeps lengths).
  121 func _check_uv(arrays: Array, where: String) -> void:
  122 	var verts: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
  123 	var uvs: PackedVector2Array = arrays[Mesh.ARRAY_TEX_UV] if arrays[Mesh.ARRAY_TEX_UV] != null else PackedVector2Array()
  124 	var idx: PackedInt32Array = arrays[Mesh.ARRAY_INDEX]
  125 	if uvs.size() != verts.size():
  126 		_fail("%s: no UVs (%d uv for %d vertices)" % [where, uvs.size(), verts.size()])
  127 		return
  128 	var n := idx.size() if not idx.is_empty() else verts.size()
  129 	for t in range(0, n - 2, 3):
  130 		for e in 3:
  131 			var a := idx[t + e] if not idx.is_empty() else t + e
  132 			var b := idx[t + (e + 1) % 3] if not idx.is_empty() else t + (e + 1) % 3
  133 			var metres := verts[a].distance_to(verts[b])
  134 			var uv := uvs[a].distance_to(uvs[b])
  135 			if absf(metres - uv) > UV_TOL:
  136 				_fail("%s: UV edge %.4f != %.4f m (UVs not in metres)" % [where, uv, metres])
  137 				return
  138 
  139 
  140 ## Loads every audited .glb from disk and records the hash of each surface's arrays.
  141 func _load_reference() -> void:
  142 	for file in RWHomeBase.KIND:
  143 		var dir: String = RWHomeBase.EQUIPMENT if RWHomeBase.KIND[file] == "equipment" else RWHomeBase.KIT
  144 		var hashes: Array = []
  145 		var piece: Node = (load(dir + file) as PackedScene).instantiate()
  146 		for mi: MeshInstance3D in RWHomeBase._meshes(piece, []):
  147 			for s in mi.mesh.get_surface_count():
  148 				hashes.append(_arrays_hash(mi.mesh, s))
  149 		piece.free()
  150 		_reference[file] = hashes
  151 
  152 
  153 ## sha256 of a surface's primitive type and arrays: the same arrays drawn as lines or points are a different surface
  154 ## (review L1 round 3, note 6).
  155 static func _arrays_hash(mesh: Mesh, s: int) -> String:
  156 	var ctx := HashingContext.new()
  157 	ctx.start(HashingContext.HASH_SHA256)
  158 	ctx.update(var_to_bytes([mesh.surface_get_primitive_type(s), mesh.surface_get_arrays(s)]))
  159 	return ctx.finish().hex_encode()
  160 
  161 
  162 ## Every node that draws, whatever its class.
  163 static func _visuals(node: Node, out: Array) -> Array:
  164 	if node is VisualInstance3D:
  165 		out.append(node)
  166 	for child in node.get_children():
  167 		_visuals(child, out)
  168 	return out
  169 
  170 
  171 ## The material as the file on disk defines it, loaded past the cache so a take_over_path forgery cannot answer for it.
  172 func _from_disk(path: String) -> Material:
  173 	if not _disk.has(path):
  174 		_disk[path] = ResourceLoader.load(path, "", ResourceLoader.CACHE_MODE_IGNORE)
  175 	return _disk[path]
  176 
  177 
  178 ## Same class and every stored property equal (resources compared by their path).
  179 static func _same_material(a: Material, b: Material) -> bool:
  180 	if a == null or b == null or a.get_class() != b.get_class():
  181 		return false
  182 	for prop in b.get_property_list():
  183 		var name: String = prop.name
  184 		if not (prop.usage & PROPERTY_USAGE_STORAGE) or name in ["resource_path", "resource_name", "resource_local_to_scene", "resource_scene_unique_id", "script"]:
  185 			continue
  186 		if _comparable(a.get(name)) != _comparable(b.get(name)):
  187 			return false
  188 	return true
  189 
  190 
  191 static func _comparable(v: Variant) -> Variant:
  192 	if v is Resource:
  193 		return (v as Resource).resource_path
  194 	return v
  195 
  196 
  197 ## The instance's basis in world space, the World root included (review L1 round 2, note 11); the root is not in a
  198 ## scene tree, so this walks the parents by hand.
  199 static func _world_basis(node: Node3D, _world: Node) -> Basis:
  200 	var basis := node.transform.basis
  201 	var p := node.get_parent()
  202 	while p != null:
  203 		if p is Node3D:
  204 			basis = (p as Node3D).transform.basis * basis
  205 		p = p.get_parent()
  206 	return basis
  207 
  208 
  209 func _control(label: String, world: Node, needle: String) -> void:
  210 	var before := fails.size()
  211 	audit(world, "<control: %s>" % label)
  212 	var found := false
  213 	for i in range(before, fails.size()):
  214 		if fails[i].contains(needle):
  215 			found = true
  216 	fails.resize(before)
  217 	world.free()
  218 	if found:
  219 		print("control %s: caught" % label)
  220 	else:
  221 		_fail("control not caught: %s (no finding containing '%s')" % [label, needle])
  222 
  223 
  224 func _first(world: Node, file: String) -> MeshInstance3D:
  225 	for mi: MeshInstance3D in RWHomeBase._meshes(world, []):
  226 		if String(mi.mesh.resource_path).get_slice("::", 0).get_file() == file:
  227 			return mi
  228 	return null
  229 
  230 
  231 func _controls(scene: RWHomeBase) -> void:
  232 	var w := scene.build_world()
  233 	var before := fails.size()
  234 	audit(w, "<control: untouched world>")
  235 	if fails.size() != before:
  236 		_fail("control baseline: the untouched world produced findings")
  237 	w.free()
  238 
  239 	w = scene.build_world()
  240 	var cube := MeshInstance3D.new()
  241 	cube.mesh = BoxMesh.new()
  242 	w.add_child(cube)
  243 	_control("placeholder cube", w, "not from the audited kit")
  244 
  245 	# Renderers that are not MeshInstance3D escaped the mesh walk entirely (round 3, finding 1).
  246 	w = scene.build_world()
  247 	w.add_child(CSGBox3D.new())
  248 	_control("CSG box in the world", w, "cannot check")
  249 
  250 	w = scene.build_world()
  251 	var mmi := MultiMeshInstance3D.new()
  252 	var mm := MultiMesh.new()
  253 	mm.transform_format = MultiMesh.TRANSFORM_3D
  254 	mm.mesh = BoxMesh.new()
  255 	mm.instance_count = 1
  256 	mmi.multimesh = mm
  257 	w.add_child(mmi)
  258 	_control("MultiMesh of boxes in the world", w, "cannot check")
  259 
  260 	# The audited floor arrays drawn as lines instead of triangles (round 3, note 6).
  261 	w = scene.build_world()
  262 	var lines := MeshInstance3D.new()
  263 	var lm := ArrayMesh.new()
  264 	lm.add_surface_from_arrays(Mesh.PRIMITIVE_LINES, _first(w, "floor_2x2.glb").mesh.surface_get_arrays(0))
  265 	lm.take_over_path(RWHomeBase.KIT + "floor_2x2.glb::lines")
  266 	lines.mesh = lm
  267 	lines.set_surface_override_material(0, load(RWHomeBase.MATERIALS["floor"]))
  268 	w.add_child(lines)
  269 	_control("audited floor arrays drawn as lines", w, "does not match the audited file")
  270 
  271 	w = scene.build_world()
  272 	var floor := _first(w, "floor_2x2.glb")
  273 	floor.set_surface_override_material(0, load(RWHomeBase.MATERIALS["wall"]))
  274 	_control("floor with the wall material", w, "wrong material")
  275 
  276 	w = scene.build_world()
  277 	_first(w, "wall_2.glb").set_surface_override_material(0, StandardMaterial3D.new())
  278 	_control("unaudited material on a wall", w, "not an audited material")
  279 
  280 	w = scene.build_world()
  281 	_first(w, "corner_post.glb").set_surface_override_material(0, null)
  282 	_control("no material on a post", w, "not an audited material")
  283 
  284 	w = scene.build_world()
  285 	_first(w, "floor_2x2.glb").material_override = StandardMaterial3D.new()
  286 	_control("material_override on a floor", w, "material_override")
  287 
  288 	# A procedural mesh with the floor material and an unused resource path under the audited file (round 1, finding 3).
  289 	w = scene.build_world()
  290 	var forged := MeshInstance3D.new()
  291 	var am := ArrayMesh.new()
  292 	am.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, BoxMesh.new().get_mesh_arrays())
  293 	am.take_over_path(RWHomeBase.KIT + "floor_2x2.glb::forged")
  294 	forged.mesh = am
  295 	forged.set_surface_override_material(0, load(RWHomeBase.MATERIALS["floor"]))
  296 	w.add_child(forged)
  297 	_control("procedural mesh carrying an audited path", w, "does not match the audited file")
  298 
  299 	w = scene.build_world()
  300 	_first(w, "floor_2x2.glb").scale = Vector3(2, 2, 2)
  301 	_control("kit instance scaled by two", w, "is scaled")
  302 
  303 	w = scene.build_world()
  304 	w.scale = Vector3(2, 2, 2)
  305 	_control("World root scaled by two", w, "is scaled")
  306 
  307 	# A ShaderMaterial that takes over the audited floor path (round 2, finding 1). take_over_path replaces the
  308 	# cached material, so the cache entry is reloaded from disk right after, before the next control builds a world.
  309 	w = scene.build_world()
  310 	var real_floor: Material = load(RWHomeBase.MATERIALS["floor"])
  311 	var forged_mat := ShaderMaterial.new()
  312 	forged_mat.take_over_path(RWHomeBase.MATERIALS["floor"])
  313 	_first(w, "floor_2x2.glb").set_surface_override_material(0, forged_mat)
  314 	_control("ShaderMaterial that took over the audited floor path", w, "does not equal the audited material on disk")
  315 	# Give the path back to the original object, so later worlds load the real floor (round 4, note 6), and prove it.
  316 	real_floor.take_over_path(RWHomeBase.MATERIALS["floor"])
  317 	w = scene.build_world()
  318 	var clean_from := fails.size()
  319 	audit(w, "<control aftermath: untouched world after the path takeover>")
  320 	w.free()
  321 	if fails.size() != clean_from:
  322 		_fail("control aftermath: the path takeover leaked into later worlds")
  323 
  324 	w = scene.build_world()
  325 	w.find_child("area_office", true, false).free()
  326 	_control("office anchor removed", w, "area office missing")
  327 
  328 	w = scene.build_world()
  329 	var post := _first(w, "corner_post.glb")
  330 	var empty := ArrayMesh.new()
  331 	empty.take_over_path(post.mesh.resource_path)
  332 	post.mesh = empty
  333 	_control("kit mesh with no geometry", w, "has no geometry")
  334 
  335 	# UV scale regression inside a kit mesh (review A2 note 3): the same arrays with UVs at half scale.
  336 	w = scene.build_world()
  337 	var arrays := _first(w, "wall_2.glb").mesh.surface_get_arrays(0)
  338 	var scaled := PackedVector2Array()
  339 	for uv in arrays[Mesh.ARRAY_TEX_UV]:
  340 		scaled.append(uv * 0.5)
  341 	arrays[Mesh.ARRAY_TEX_UV] = scaled
  342 	var before2 := fails.size()
  343 	_check_uv(arrays, "<control: UVs at half scale>")
  344 	var hit := false
  345 	for i in range(before2, fails.size()):
  346 		if fails[i].contains("not in metres"):
  347 			hit = true
  348 	fails.resize(before2)
  349 	w.free()
  350 	if hit:
  351 		print("control UVs at half scale: caught")
  352 	else:
  353 		_fail("control not caught: UVs at half scale")
FILE: client/debug/run_executor.gd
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
   23 
   24 
   25 func run(run_file: String, record_path: String) -> void:
   26 	var exit_code := await _run(run_file, record_path)
   27 	get_tree().quit(exit_code)
   28 
   29 
   30 func _run(run_file: String, record_path: String) -> int:
   31 	var text := FileAccess.get_file_as_string(run_file)
   32 	var spec: Variant = JSON.parse_string(text)
   33 	if typeof(spec) != TYPE_DICTIONARY:
   34 		return _fail(record_path, "run file is not a JSON object")
   35 	var console: Node = get_node_or_null("/root/DebugConsole")
   36 	if console == null:
   37 		await get_tree().process_frame
   38 		console = get_node_or_null("/root/DebugConsole")
   39 	if console == null:
   40 		return _fail(record_path, "DebugConsole not present")
   41 	if not await console.is_test_service():
   42 		return _fail(record_path, "service is not the isolated test service")
   43 
   44 	var client := RWServiceClient.new(console.test_service_url)
   45 	add_child(client)
   46 	var setup: Dictionary = spec.get("setup", {})
   47 	var prep: Dictionary = await console.goto_stage(String(setup.get("goto", "briefing")))
   48 	if not prep.ok:
   49 		return _fail(record_path, "setup failed: %s" % JSON.stringify(prep.body))
   50 	await client.refresh()
   51 
   52 	var actions: Array = spec.get("actions", [])
   53 	var assertions: Array = spec.get("assertions", [])
   54 	var checkpoints: Array = spec.get("checkpoints", [])
   55 	var responses: Array = []
   56 	var commands_sent: Array = []
   57 	var states: Array = [client.state.duplicate(true)]
   58 	var checkpoints_hit: Array = []
   59 	var actions_run := 0
   60 	var run_id := String(spec.get("run_id", "run"))
   61 	_checkpoint_dir = load("res://core/boot.gd").user_arg("--rw-checkpoints=")
   62 	var scene := get_tree().current_scene
   63 	if scene != null and scene.has_method("camera_ready"):
   64 		_step("camera_ready start")
   65 		await scene.camera_ready()  # the owner camera's opening move plays before the first command (L1 ACC-1c)
   66 		_step("camera_ready done")
   67 
   68 	await _checkpoint(checkpoints, 0, checkpoints_hit)
   69 	for i in actions.size():
   70 		var action: Dictionary = actions[i]
   71 		var command: Dictionary
   72 		if action.has("raw"):
   73 			command = action.raw
   74 		else:
   75 			var id := "%s-%d" % [run_id, i + 1]
   76 			match String(action.get("type", "")):
   77 				RWTypes.COMMANDTYPE_DECIDE:
   78 					command = RWTypes.decide(id, client.revision(), String(action.get("choice", "")))
   79 				RWTypes.COMMANDTYPE_REFLECT:
   80 					command = RWTypes.reflect(id, client.revision())
   81 				RWTypes.COMMANDTYPE_COMPLETE:
   82 					command = RWTypes.complete(id, client.revision())
   83 				_:
   84 					command = action
   85 		var response: Dictionary = await client.send(command, action.get("actor", null))
   86 		var body: Variant = response.body
   87 		var is_dict := typeof(body) == TYPE_DICTIONARY
   88 		commands_sent.append(command)
   89 		responses.append({
   90 			"status": response.status,
   91 			"code": String(body.get("code", "")) if is_dict else "",
   92 			"reason": String(body.get("reason", "")) if is_dict else "",
   93 			"replayed": bool(body.get("replayed", false)) if is_dict else false,
   94 		})
   95 		await client.refresh()
   96 		states.append(client.state.duplicate(true))
   97 		actions_run += 1
   98 		await _checkpoint(checkpoints, actions_run, checkpoints_hit)
   99 
  100 	var assertions_run := 0
  101 	var assertions_passed := 0
  102 	var results: Array = []
  103 	for a in assertions:
  104 		assertions_run += 1
  105 		var after := int(a.get("after_action", actions_run))
  106 		var actual: Variant = null
  107 		if a.has("path"):
  108 			actual = _dig(states[clampi(after, 0, states.size() - 1)], String(a.path))
  109 		elif a.has("response") and after >= 1 and after <= responses.size():
  110 			actual = responses[after - 1].get(String(a.response))
  111 		var passed := _same(actual, a.get("equals"))
  112 		if passed:
  113 			assertions_passed += 1
  114 		results.append({"assertion": a, "actual": actual, "passed": passed})
  115 
  116 	_record = {
  117 		"run_id": run_id,
  118 		"run_file_sha256": FileAccess.get_sha256(run_file),
  119 		"actions_run": actions_run,
  120 		"assertions_run": assertions_run,
  121 		"assertions_passed": assertions_passed,
  122 		"checkpoints_hit": checkpoints_hit,
  123 		"results": results,
  124 		"commands_sent": commands_sent,
  125 		"responses": responses,
  126 		"states": states,
  127 		"final_state": client.state,
  128 		"godot_version": Engine.get_version_info().string,
  129 		"debug_build": OS.is_debug_build(),
  130 	}
  131 	if not _display.is_empty():
  132 		_record["display"] = _display
  133 	_write(record_path)
  134 	return 0 if assertions_passed == assertions_run else 1
  135 
  136 
  137 func _checkpoint(checkpoints: Array, after: int, hit: Array) -> void:
  138 	for c in checkpoints:
  139 		if int(c.get("after_action", -1)) == after:
  140 			var name := String(c.get("name", ""))
  141 			hit.append(name)
  142 			if _checkpoint_dir != "":
  143 				await _capture(name, String(c.get("camera", "")))
  144 
  145 
  146 ## Film evidence for one checkpoint: camera to the named view, display re-read from the service, frame saved.
  147 func _capture(name: String, view: String) -> void:
  148 	var scene := get_tree().current_scene
  149 	if scene == null:
  150 		return
  151 	_step("capture %s: camera to %s" % [name, view])
  152 	if view != "" and scene.has_method("show_view"):
  153 		await scene.show_view(view)
  154 	_step("capture %s: refresh" % name)
  155 	if scene.has_method("refresh"):
  156 		await scene.refresh()
  157 	if scene.has_method("displayed_state"):
  158 		_display[name] = scene.displayed_state()
  159 	if DisplayServer.get_name() == "headless":
  160 		return
  161 	_step("capture %s: waiting for the frame to draw" % name)
  162 	await RenderingServer.frame_post_draw
  163 	_step("capture %s: frame drawn" % name)
  164 	var img := get_viewport().get_texture().get_image()
  165 	img.save_png(_checkpoint_dir.path_join(name + ".png"))
  166 
  167 
  168 func _dig(state: Variant, path: String) -> Variant:
  169 	var cur: Variant = state
  170 	for part in path.split("."):
  171 		if typeof(cur) != TYPE_DICTIONARY or not (cur as Dictionary).has(part):
  172 			return null
  173 		cur = cur[part]
  174 	return cur
  175 
  176 
  177 func _same(a: Variant, b: Variant) -> bool:
  178 	if (typeof(a) == TYPE_INT or typeof(a) == TYPE_FLOAT) and (typeof(b) == TYPE_INT or typeof(b) == TYPE_FLOAT):
  179 		return float(a) == float(b)
  180 	return typeof(a) == typeof(b) and a == b
  181 
  182 
  183 func _fail(record_path: String, reason: String) -> int:
  184 	_record = {"error": reason, "actions_run": 0, "assertions_run": 0, "assertions_passed": 0, "checkpoints_hit": []}
  185 	_write(record_path)
  186 	push_error(reason)
  187 	return 2
  188 
  189 
  190 func _write(record_path: String) -> void:
  191 	if record_path == "":
  192 		print(JSON.stringify(_record))
  193 		return
  194 	var f := FileAccess.open(record_path, FileAccess.WRITE)
  195 	f.store_string(JSON.stringify(_record, "  "))
  196 	f.close()
  197 
  198 
  199 ## One line per wait in the filmed run, with the engine frame, so a stalled run shows which wait it stopped at in
  200 ## run_level.py's client output (three filmed runs stalled on 11-12 Oct with no record; cause not yet found).
  201 func _step(what: String) -> void:
  202 	print("RUN STEP f=%d %s" % [Engine.get_process_frames(), what])
FILE: tools/run_level.py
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
  400     if r.returncode != 0:
  401         print("client output (tail):", (r.stdout + r.stderr)[-1500:])
  402 
  403     ok_controls = True
  404     if accepted:
  405         tmp = os.path.join(a.out, "control")
  406         shutil.rmtree(tmp, ignore_errors=True)
  407         os.makedirs(tmp)
  408         results = controls(spec, rec, avi, cp_dir, tmp)
  409         summary["controls"] = {label: behaved for label, behaved in results}
  410         for label, behaved in results:
  411             print(("PASS control: " if behaved else "FAIL control: ") + label)
  412             ok_controls &= behaved
  413         shutil.rmtree(tmp, ignore_errors=True)
  414     summary["verdict"] = "PASS" if accepted and ok_controls else "FAIL"
  415     with open(os.path.join(a.out, "level-run.json"), "w", encoding="utf-8") as f:
  416         json.dump(summary, f, indent=2)
  417     print("LEVEL RUN:", summary["verdict"])
  418     return 0 if summary["verdict"] == "PASS" else 1
  419 
  420 
  421 if __name__ == "__main__":
  422     sys.exit(main())
FILE: client/assets/ASSET_LOG.md
    1 # Asset log (Phase 5, UNI-2952)
    2 
    3 Every asset: source, licence, spend. Brief decision 13: free inference only, no overage, no metered or rented compute. Nothing here cost money.
    4 
    5 | Asset | Source | Licence | Check |
    6 |---|---|---|---|
    7 | client/assets/kit/*.glb (5 room-kit pieces) | tools/build_room_kit.py, Blender 4.5, primitives | project-owned, no third-party content | kit-manifest.json: triangles, sha256 |
    8 | client/assets/equipment/*.glb (air mover, dehumidifier, moisture meter) | tools/build_equipment.py, Blender 4.5, primitives | project-owned, no third-party content | equipment-manifest.json: triangles, sha256 |
    9 | client/assets/theme/hud_theme.tres | written by hand | project-owned | loads as Theme in headless Godot |
   10 | client/assets/environment/training_room_env.tres | written by hand; R1 (12 Oct 2026): Godot's built-in PhysicalSkyMaterial sky, sky ambient and reflections, filmic tone map, SSAO, SDFGI, glow, light fog | project-owned; no downloaded sky file (a Poly Haven HDRI still needs the founder's word) | client/harness/look_audit.gd checks every setting, twelve controls |
   11 
   12 | client/assets/textures/anti_slip_concrete_{diff,nor_gl,arm}_1k.jpg | Poly Haven asset `anti_slip_concrete` (Charlotte Baglioni), 1k jpg, https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/anti_slip_concrete/ | CC0 1.0 | textures-manifest.json: md5 equals the publisher's live md5 (tools/check_textures.py), sha256, bytes; physical size 2.5 m |
   13 | client/assets/textures/beige_wall_001_{diff,nor_gl,arm}_1k.jpg | Poly Haven asset `beige_wall_001` (Dimitrios Savva photography, Rico Cilliers processing), 1k jpg, https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/beige_wall_001/ | CC0 1.0 | same check; physical size 3 m |
   14 | client/assets/materials/equipment_paint.tres (L1) | written by hand (ORMMaterial3D, flat colour, no textures) | project-owned | material_audit.gd UNTEXTURED: every texture slot empty, roughness in 0..1, triplanar off; control: a texture in a slot is caught |
   15 | client/assets/materials/concrete_floor.tres, beige_wall.tres | written by hand (ORMMaterial3D: albedo = diff, ORM = arm, normal = nor_gl, uv1_scale = 1 / physical size, texture_repeat on) | project-owned; textures as above | client/harness/material_audit.gd in headless Godot: each slot bound to the canonical texture path and to the manifest entry's asset and map, 1024 px, UV scale, triplanar off, tiling on; each texture's .import leaves channels alone (identity channel remap, no normal Y inversion, no roughness remap, no size limit) and imports for 3D (mipmaps on, VRAM compressed); material inventory on disk must equal the audited set; `-- --control` plants ten single defects and each must raise its own finding |
   16 
   17 Inventory totals (file sums, not an on-screen or resident-memory measurement; no scene instantiates the kit until L1): 8 meshes, 212 triangles derived from the GLB files by tools/check_kit.py (inventory ceiling 150,000); 6 textures, 2,911,397 bytes of source jpg (inventory ceiling 2 GB). Equipment props are hashed, parsed and counted by the same checker as the kit; they carry no UVs or textures yet.
   18 
   19 Review A1 (receipts/roundA1-codex.md, reviewed head e4658ff) returned BLOCKED on four checker gaps: equipment files unchecked, triangle counts taken from the manifest, material slots bound by file name only, import settings unchecked. All four are closed by the checks described above; round A2 re-reviews them.
   20 
   21 gltf-transform 4.5.1 `optimize` was run on all 8 meshes (compression off, no textures yet). It saved 0 to 4 bytes per file, so the originals stay. Re-run it once textures exist.
   22 
   23 Session 5: the five kit meshes were rebuilt with UVs in world metres (1 UV unit = 1 m, tools/build_room_kit.py `uv_metres`), so one material tiles true to scale on every piece. gltf-transform `optimize` (compression off) re-run on the rebuilt kit saved 48 to 52 bytes per file; the originals stay. Textures are not embedded in the .glb files: Godot materials reference the six shared jpg files once, so nothing is duplicated per mesh.
   24 
   25 Founder OK per texture file: RECORDED (commit 98ad4dd, "all six textures OK", 11 October 2026); textures-manifest.json carries `founder_ok` per file. The six files were present on disk when session 5 started (downloaded 11 Oct 19:11-19:12, no record of who or why); their bytes match Poly Haven's published md5, CC0, no spend.
   26 
   27 L1 (UNI-2953): the home base scene (client/levels/l1_home_base/home_base.gd) places 55 instances of the kit and equipment files: 18 floor slabs, 15 walls, 6 door walls, 9 corner posts, 7 equipment props. On-screen total measured by client/harness/scene_audit.gd from the placed instances: 1,032 triangles (budget 150,000); the audit refuses any renderer other than MeshInstance3D and Label3D, so those instances are everything that draws. Six textures resident, 1024 px each, VRAM compressed. The vehicle area is a concrete slab with a label; no vehicle mesh exists yet. Follow-up found on the L1 frames: the dehumidifier prop renders dark from every side (its faces are likely inside-out in tools/build_equipment.py); not changed here because the equipment files are the reviewed Phase 5 artefacts.
   28 
   29 Not done yet: equipment from "included free inference" (these props are procedural stand-ins); dehumidifier face orientation (above).
FILE: receipts/phase4/phase4-check.txt
    1 PASS service_tests_and_typecheck
    2 deprecated, please use `oxc` instead.[39m
    3 [33mThe plugin "vite-tsconfig-paths" is detected. Vite now supports tsconfig paths resolution natively via the [1mresolve.tsconfigPaths[22m option. You can remove the plugin and set [1mresolve.tsconfigPaths: true[22m in your Vite config instead.[39m
    4 [33m(!) Your Vite config uses features that are unsupported by `configLoader: 'native'`, which is planned to become the default in a future major version of Vite:
    5   - `__dirname` (vitest.config.mts:80:25). Use `import.meta.dirname` instead
    6 Set `VITE_CONFIG_NATIVE_IGNORE_WARNING=true` to suppress this warning.[39m
    7 [2m12:31:28 am[22m [33m[1m[vite][22m[39m [33mwarning: `esbuild` option was specified by "vitest:project" plugin. This option is deprecated, please use `oxc` instead.[39m
    8 [33mThe plugin "vite-tsconfig-paths" is detected. Vite now supports tsconfig paths resolution natively via the [1mresolve.tsconfigPaths[22m option. You can remove the plugin and set [1mresolve.tsconfigPaths: true[22m in your Vite config instead.[39m
    9 [33m(!) Your Vite config uses features that are unsupported by `configLoader: 'native'`, which is planned to become the default in a future major version of Vite:
   10   - `__dirname` (vitest.config.mts:80:25). Use `import.meta.dirname` instead
   11 Set `VITE_CONFIG_NATIVE_IGNORE_WARNING=true` to suppress this warning.[39m
   12 [2m12:31:28 am[22m [33m[1m[vite][22m[39m [33mwarning: `esbuild` option was specified by "vitest:project" plugin. This option is deprecated, please use `oxc` instead.[39m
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
   56  PASSED[0m[38;2;100;149;237m 7ms[0m
   57 [38;2;128;128;128m[0m
   58   [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_hud_displayed_reads_the_labels_not_a_cache[0m[38;2;34;139;34m STARTED[0m[38;2;128;128;128m[0m
   59   [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_hud_displayed_reads_the_labels_not_a_cache[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 8ms[0m
   60 [38;2;128;128;128m[0m
   61   [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_hud_shows_only_values_the_service_holds[0m[38;2;34;139;34m STARTED[0m[38;2;128;128;128m[0m
   62   [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_hud_shows_only_values_the_service_holds[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 5ms[0m
   63 [38;2;128;128;128m[0m
   64 [38;2;30;144;255mStatistics:[0m[38;2;128;128;128m 8 test cases | 0 errors | 0 failures | 0 flaky | 0 skipped | 0 orphans |[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 72ms[0m
   65 [38;2;128;128;128m[0m
   66 [38;2;128;128;128m[0m
   67 [38;2;30;144;255mOverall Summary:[0m[38;2;255;255;255m 8 test cases | 0 errors | 0 failures | 0 flaky | 0 skipped | 0 orphans |[0m
   68 [38;2;233;150;122mExecuted test suites: (1/1)[0m
   69 [38;2;233;150;122mExecuted test cases : (8/8)[0m
   70 [38;2;233;150;122mTotal execution time: 72ms[0m
   71 [38;2;255;255;255m [0m[38;2;100;149;237mOpen XML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_54/results.xml[0m
   72 [38;2;100;149;237mOpen HTML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_54/index.html[0m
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
   95 [38;2;255;255;255m [0m[38;2;100;149;237mOpen XML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_55/results.xml[0m
   96 [38;2;100;149;237mOpen HTML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_55/index.html[0m
   97 [38;2;178;34;34mExit code: 100[0m
   98 Run dispose test resources
   99 
  100 PASS completion_checker_unit_tests
  101 ....................................
  102 ----------------------------------------------------------------------
  103 Ran 36 tests in 0.517s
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
  151 frames=14612 avg_fps=487.1 1%low=304.2 p99=3.17ms max=5.67ms stalls=0 adapter=NVIDIA GeForce GTX 1050 res=1920x1080
  152 BENCH RECORDED (record-only): C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\phase4\bench-selftest.json
  153 
  154 PASS control_missing_bench_scene_refused
  155 BENCH FAILED TO RUN 4 {
  156   "error": "benchmark scene not found: res://harness/does_not_exist.tscn",
  157   "scene": "res://harness/does_not_exist.tscn"
  158 }
  159 
  160 PHASE 4 CHECK: PASS

codex
I’m reviewing the checkpoint comparisons, checker controls, and benchmark evidence separately. The diff shows lighting changes plus timeout and diagnostic changes; I’ll check whether those affect what an accepted run proves. I’m also applying the installed code-review skill for this review.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'C:/Users/Disaster Recovery 4/.codex/skills/code-review/SKILL.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 366ms:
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

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$reviewPaths = @('"'docs/REALISM-GROWTH-PLAN.md','docs/checks/L1-exact-checks.md','docs/BRIEF.md'); foreach ("'$reviewPath in $reviewPaths) { Write-Output "FILE: $reviewPath"; $reviewLine=0; Get-Content -LiteralPath $reviewPath | ForEach-Object { $reviewLine++; '"'{0,5} {1}' -f "'$reviewLine, $_ } }; Write-Output '"'FILE: docs/HANDOFF.md top'; "'$reviewLine=0; Get-Content -LiteralPath '"'docs/HANDOFF.md' -TotalCount 34 | ForEach-Object { "'$reviewLine++; '"'{0,5} {1}' -f "'$reviewLine, $_ }' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$reviewPaths = @('"'receipts/R1/level-run.json','receipts/R1/l1-before-r1.json','receipts/R1/l1-after-r1.json'); foreach ("'$reviewPath in $reviewPaths) { Write-Output "FILE: $reviewPath"; $reviewLine=0; Get-Content -LiteralPath $reviewPath | ForEach-Object { $reviewLine++; '"'{0,5} {1}' -f "'$reviewLine, $_ } }; git log -5 --format='"'%H %s'; git -C 'D:/ug-wt-rw-service' rev-parse HEAD; git -C 'D:/ug-wt-rw-service' status --short; git -C 'D:/ug-wt-rw-service' branch --show-current" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 459ms:
FILE: docs/REALISM-GROWTH-PLAN.md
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
   17 - The equipment props are procedural stand-ins (boxes); the dehumidifier renders dark (faces inside-out).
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
   46 | R2 Equipment to real scale | Blender-built air mover, dehumidifier, moisture meter at real dimensions, with UVs and the kit material rule; fix the inside-out dehumidifier | check_kit and scene audit pass; triangle count recorded; ASSET_LOG per file |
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
FILE: docs/checks/L1-exact-checks.md
    1 # L1 �?" Business profile and home base: exact checks
    2 
    3 Approved by the founder ("go ahead with L1", 11 October 2026) and built in session 5. Evidence per check is in receipts/L1/ (frames, level-run.json, record, service evidence) and docs/HANDOFF.md; the cross-vendor review brief is checks/L1-REVIEW-PROMPT.md. Nothing here is DONE until the filmed run is ACCEPTED and the review returns CLEARED FOR USE.
    4 
    5 ## Setup
    6 - Fictional business profile only: name, Australian address, AUD, local time (Australia/Brisbane).
    7 - Test identity only. No real person, no real business.
    8 
    9 ## Checks
   10 - ACC-1a Create profile. Pass: profile saved with an Australian address; currency AUD; time zone set. Fail: any missing field, or a non-AU/NZ address is accepted.
   11 - ACC-1b Open home base. Pass: office, dispatch, equipment bay, vehicle area and drying storage all visible in the film at the first checkpoint. Fail: any of the five missing or shown as placeholder cubes.
   12 - ACC-1c Owner camera. Pass: a wide shot tilts and zooms to the building within the run. Fail: camera stays fixed or cuts.
   13 - ACC-1d HUD. Pass: six-item top nav (Home Base, Missions, Training, Business, Community, Opportunities) and four-stat header visible. Fail: any item missing or renamed.
   14 - RUL-1 Service owns state. Pass: home base state read from the service matches the client display. Fail: the client shows a value the service does not hold.
   15 - NEG-1 Bad address. Pass: a profile with an address outside both Australia and New Zealand is refused with a reason. Fail: it is accepted.
   16 
   17 ## Evidence required
   18 - Run recording (run.avi) and checkpoint PNGs at: wide view, office, equipment bay.
   19 - Completion record: actions run = 4, assertions run = all of ACC-1a to NEG-1. Mismatch fails the run.
   20 - Material audit (semantic) on every mesh in the home base. The scene audit allows no renderer other than MeshInstance3D and Label3D (a CSG shape, MultiMesh, particles, sprite or decal fails), so every mesh is every node that draws.
   21 - Performance: record numbers only for L1; pass conditions apply from L22.
   22 - Cross-vendor review of frames and code: no blocking finding.
   23 
   24 ## Prerequisites
   25 - None. L1 is the first level.
   26 
   27 ## Blocked until
   28 - Governance gates G1 (enforcer) and G2 (manifest ratified) are approved. See PLAN.md.
FILE: docs/BRIEF.md
    1 # RESTORATION WORLD �?" BRIEF v1.4 (Godot 4.7 client, staged build)
    2 
    3 Change from v1.3: decision 12 (onboarding count) updated to 21 and applied in LEVEL_MANIFEST v0.5; open list updated. Nothing else changed.
    4 
    5 ## AUTHORITY
    6 - Authorised: every step PLAN allows, done by the agent on this machine (installs, branches, draft PRs, running, filming, reading frames). The founder does not run commands or edit files.
    7 - Source order, highest first:
    8   1. Legal, safety and security rules (any source).
    9   2. Founder Master Intent v1.2 (Google Drive).
   10   3. Linear "Project $3B Spec 03".
   11   4. Spec 06.
   12   5. Linear UNI-2774.
   13   6. This brief and LEVEL_MANIFEST.md.
   14 - A conflict stops only the affected unit and is written to DECISION_REGISTER.md. Independent units continue.
   15 - Scoped blocking: a decision blocks only the levels that declare it as a prerequisite. Global gates (governance, manifest ratification, protected actions) block everything.
   16 
   17 ## FOUNDER DECISIONS RECORDED (9 October)
   18 1. Blocking model: split. Global gates stop everything; scoped deferrals stop only dependent levels. Legal, safety and security rules rank highest.
   19 2. Governance: canonical copies in this repo under docs/governance/, fingerprinted. Desktop copies are mirrors and must match or the run stops. Only the founder approves rule changes.
   20 3. Governance replacements: self-improvement charter adopted with the sandbox swapped for a local folder; enforcer-v1 brief to be read and adapted from Pi-Dev-Ops (provisional); standing-loop doctrine with the blocked-level rule added (provisional).
   21 4. Level manifest: levels 1�?"22 structure approved; exact checks written before each level is built.
   22 5. Spec 03 gaps: temporary worker, non-game dashboard, engagement-trap rules and unsafe-shortcut limits go into tier B. External provider, creator, scenario publishing and XR are deferred with founder approval (decision 5).
   23 6. Professional evidence: simulation never reaches DEMONSTRATED or VERIFIED on its own. DEMONSTRATED needs a named practical assessor's sign-off. VERIFIED needs a qualification record or employer sign-off. All evidence expires and can be revoked. Assessors are not yet named.
   24 7. Engine: Godot 4.7.
   25 8. Build order: ahead of the Founder Master's order, playable slice only, fictional data.
   26 9. Identity: one local test identity. Real identity model not decided; levels 23�?"24 blocked.
   27 10. First player: owner first. Technician claim kept only as level 2 as the loop proof; the rest of the technician pathway belongs to CARSI.
   28 11. Scope: this game covers Business Coaching, the Staff pathways and NRPG onboarding.
   29 12. Onboarding count: build to 21, per Spec 03 section 9.5 (founder answer recorded in GOVERNANCE.md). The founder's earlier figure of 24 (Founder Master) is unverified; logged as DR-001 in DECISION_REGISTER.md. Applied in LEVEL_MANIFEST v0.5.
   30 13. Asset generation: included free inference only, with no overage. Metered or rented compute banned. Each asset logged with source and licence.
   31 
   32 ## OPEN (blocking)
   33 - Assessor names for DEMONSTRATED and VERIFIED sign-off (decision 6).
   34 - Governance files: enforcer-v1 brief to be read and adapted; standing-loop doctrine to be confirmed.
   35 - Approval of listed GAP rows (gate G3). The LEVEL_MANIFEST.md v0.5 onboarding change is ratified (gate G2).
   36 
   37 ## ROUND 0 / ROUND 1 / ROUND 2 �?" CROSS-VENDOR REVIEW GATE
   38 - Review files: docs/BRIEF.md, docs/PLAN.md, docs/LEVEL_MANIFEST.md, docs/GOVERNANCE.md.
   39 - Run: `codex exec` with stdin closed. Output to receipts/roundN-codex.md.
   40 - Blocking findings halt the next phase. Up to three rounds. Still blocking after three: stop and report.
   41 - The review gates the next phase only. It does not certify the build.
   42 
   43 ## ARCHITECTURE RULE
   44 - ONE WORLD STATE, MANY RENDERERS. Rules live in a headless, deterministic, event-sourced service (TypeScript, Unite-Group apps/web, fictional data, test identity). Godot renders, captures input and sends commands. It never owns a rule.
   45 - The service reproduces scenario.ts semantics (command, expectedRevision, replay). Parity tested end to end, including revision conflicts and replay.
   46 - Mission Control's World tab reads the same state.
   47 - JSON schema defined once; GDScript types generated from it.
   48 
   49 ## PLAYTEST HARNESS
   50 - DebugConsole autoload, compiled out of player builds. Verified by an export scan AND a smoke test on the exported client that attempts debug controls; the build fails if any succeed.
   51 - Privileged controls (state, equipment, goto) target an isolated test service only. Normal commands still pass server-side permission and revision checks; negative tests cover both.
   52 - Scripted runs end with a completion record listing actions run and assertions run. The runner rejects any run whose counts don't match the file or that lacks required checkpoints.
   53 - Filming with Movie Maker is record-keeping only. Performance is a separate live wall-clock benchmark: warm-up, fixed duration, identical settings, average plus 1% low frame time, and a stall threshold stated in advance.
   54 - Material audit is semantic: correct roughness channel, normal orientation, scale and tiling, not just presence of a map.
   55 
   56 ## LEVELS
   57 - Defined only in LEVEL_MANIFEST.md. Do not reorder or invent levels outside it.
   58 - Each level declares prerequisites. A blocked prerequisite marks the level BLOCKED with the reason; dependent levels are BLOCKED too.
   59 - A level is DONE only when every manifest rule passes. Receipts name both repositories (client and service) and the exact commit of each, the schema, scenario data, asset and settings digests, the acceptance script identity and the exported build identity. Any change to those makes DONE stale until revalidated.
   60 - Continuation: after each DONE, select the next unblocked level. Never cross a blocked prerequisite.
   61 
   62 ## EVIDENCE AND LANGUAGE
   63 - Ladder: LEARNED ��' REMEMBERED ��' SIMULATED ��' DEMONSTRATED ��' VERIFIED. Simulation cannot reach DEMONSTRATED or VERIFIED alone (decision 6).
   64 - Never "certified" or "ready for certification" against a person.
   65 - Simulation values are labelled simulation. Reputation, Business Credits, Capability and Industry Contribution are four separate values. Simulated scores never create professional status.
   66 - Australian and New Zealand addresses, AUD and local time.
   67 
   68 ## ASSETS
   69 - Textures and skies: Poly Haven (CC0), licence recorded per file.
   70 - Buildings and rooms: modular kit modelled in Blender.
   71 - Equipment and props: included free inference only, no overage (decision 13). Metered or rented compute banned. Each asset logged with provider terms, output licence and source.
   72 - Blender headless cleanup; gltf-transform optimisation. Budget: under 150,000 triangles on screen, under 2 GB textures resident.
   73 
   74 ## RECEIPTS AND REPORTING
   75 - receipts/<level>/ holds the run recording, checkpoints, completion record, test results, material and performance reports, and the cross-vendor review.
   76 - One draft PR per tier with receipts linked. Never marked ready. Never auto-merged.
   77 - After each level: update docs/RECEIPTS.md and docs/HANDOFF.md.
   78 
   79 ## STOP CONDITIONS
   80 1. Money: any purchase, rented compute, credits beyond plan balance, paid asset or plugin.
   81 2. Credentials: any sign-in the agent doesn't already hold.
   82 3. Identity: levels 23�?"24 wait for the identity ruling.
   83 4. Production: nothing published, promoted, merged or sent to players. Staging sign-off does not authorise the Paying Clients release; that is a separate founder action.
   84 5. Founder intent: a conflict goes to DECISION_REGISTER.md; the affected unit stops.
   85 6. A blocking review finding not cleared in three rounds.
   86 7. Governance not in place (see GOVERNANCE.md): no protected action runs.
FILE: docs/HANDOFF.md top
    1 # HANDOFF �?" Restoration World
    2 
    3 ## Session 6: R1 lighting pass (read this first)
    4 
    5 Founder goal in force: growth, expansion and realism (docs/REALISM-GROWTH-PLAN.md). L1 is CLEARED (round 5, below). R1, the first realism step, relights the home base only. Done-gate contract v7 (w_207b1d16370b): the five L1 checks unchanged plus C6, the look audit.
    6 
    7 - Environment: Godot's built-in physical sky (no download), sky ambient and reflections, filmic tone map (exposure 1.3), SSAO, SDFGI, glow, light fog. Sun: warm, energy 1.3, angular distance 0.5 (soft shadows), 60 m shadow distance. home_base.gd now builds both in build_environment() and build_sun(); nothing else in the scene changed.
    8 - client/harness/look_audit.gd (new): checks each setting, twelve controls; on the pre-R1 environment it reports seven failures (exit 1).
    9 - Benchmark before R1, current build, home base scene: 144.9 fps average, 138.2 fps 1 percent low, 0 stalls, worst frame 57.7 ms (two short headless audit runs overlapped the measurement; the average equals the earlier L1 record). After: receipts/R1/l1-after-r1.json.
   10 - Filmed-run stalls: three runs (23:20, 23:32, 00:11) sent the first command and saved no frame. Cause not found; eight capped repeat runs did not stall. The client timeout is now 180 s and the run executor prints RUN STEP lines around every wait.
   11 - Follow-ups found: the camera looks down past the yard into a flat grey void (the physical sky's ground); a ground beyond the yard needs an audited kit tile. The R1 review brief is docs/checks/R1-REVIEW-PROMPT.md.
   12 - L2 exact checks are drafted; they are committed to docs/checks/ separately after the R1 review, for the founder to approve before L2 is built.
   13 
   14 ## Session 5, part 2: L1 built
   15 
   16 Founder decisions this part: all six Poly Haven texture files OK (recorded per file in textures-manifest.json, commit 98ad4dd) and "go ahead with L1". All local; nothing pushed, merged, published or paid for. The shell was locked out once by a cwd drift into client/; the founder made a temporary junction client\docs -> docs, the shell was moved back to the root and the junction was removed (Python os.rmdir; docs/ intact, 39 files).
   17 
   18 L1 (UNI-2953) per docs/checks/L1-exact-checks.md, built and checked:
   19 - Service (worktree D:/ug-wt-rw-service, branch rw/uni-2951-service, commit b21b9322 on top of 29974287, 36e1e6d7, 1d982737 and 8deff5f5): `create-business` command (exact key set; address line1/suburb/region/postcode/country). The service owns the address rule: country AU or NZ, region an AU state/territory code or an NZ region name, postcode four digits; a refused address returns `invalid-address` with a reason (`country-outside-au-nz`, `region-unknown`, `postcode-invalid`), HTTP 400, and the attempt log now carries that reason. Currency (AUD/NZD), time zone (per AU state; Pacific/Auckland), four separate zero stats (Reputation, Business Credits, Capability, Industry Contribution) and the five home-base areas are set by the service; a client-supplied currency, stat or area is an invalid command; one business only; the address check runs before the "already exists" check. The command needs the `owner` role; the single local test identity holds `technician` and `owner`. Schema v1 extended (business, homeBase, Country, Currency, AreaId, AddressReason); rw_types.gd regenerated (gains `create_business`). check.cmd: 118 vitest tests and strict tsc pass, exit 0 (106 at 1d982737; rounds 1 to 3 added the region regression, enum reachability, frozen-event and frozen-attempt cases).
   20 - Client: client/levels/l1_home_base/home_base.gd (main scene; the Phase 4 placeholder client/main was removed) builds the home base from the kit: 18 floor slabs, 21 walls (6 with doors), 9 posts, 7 equipment props with a new untextured material client/assets/materials/equipment_paint.tres; five areas (office, dispatch, equipment bay, drying storage; vehicle area is an open slab) labelled from the service's homeBase.areas; owner camera tilts and zooms from a wide start to the wide shot over 3 s; client/ui/hud.gd shows the six-item nav, the four-stat header and a service panel, every value from the service state ("-" when the service holds none); `displayed_state()` returns what is on screen. 8 gdUnit tests pass (three new: create_business wire shape; HUD shows only service values; HUD snapshot reads the labels, not a cache).
   21 - Filmed run: client/harness/runs/l1-home-base.json, four raw commands (valid AU profile accepted; US address refused `invalid-address`/`country-outside-au-nz`; profile missing its postcode refused `invalid-command`; second NZ profile refused `invalid-stage`), 30 assertions, checkpoints wide (after action 1), office (after 3), equipment-bay (after 4). tools/run_level.py (new) films with Movie Maker at 30 fps 1920x1080, saves a frame per checkpoint after moving the camera to that view, accepts the record with check_completion against the service attempt log, compares the display snapshot at each checkpoint with the recorded service state (RUL-1), checks the film (declared frames must equal frame chunks present) and the frames (resolution, not blank), and runs fifteen controls. Result: ACCEPTED, 30/30, 281 frames, LEVEL RUN: PASS (receipts/L1/level-run.json, record, service evidence, checkpoints/*.png). run.avi (size and sha256 recorded in level-run.json for the current film) stays on disk and is gitignored.
   22 - Audits: client/harness/scene_audit.gd (new): nothing draws except MeshInstance3D and Label3D nodes (a CSG shape, MultiMesh, particles, sprite or decal fails); every mesh is from an audited kit/equipment .glb (a primitive is a placeholder), has geometry, carries the audited material for its kind, metre UVs (every triangle edge as long in UV as in metres), five area anchors and labels, on-screen triangles under 150,000. Result: 55 meshes, 1,032 triangles, PASS, 15 controls caught. material_audit.gd now also checks normal_scale = 1 and the untextured material: PASS, 3 materials, 12 controls caught. These close review A2 notes 3, 4, 5 and 6.
   23 - Phase 4 gate: 14/14 PASS including 6 controls (receipts/phase4/, re-run after the round 1 fixes; the receipts name the client commit they were run on).
   24 - Performance: tools/bench.py on the exported player with the home base scene, record-only (receipts/L1/l1-bench.json; numbers vary with desktop load). A defect found on the way: with a relative `--out` (as `--out receipts/L1`) the release player ran the whole measurement and then crashed with exit 3221225477 (0xC0000005) writing its report, 5 runs of 5; with an absolute path it passed 5 of 5. Cause: FileAccess.open fails on a relative OS path in the exported player and the report was written through the null handle. Fix: bench.py makes the path absolute, benchmark.gd refuses a relative path and checks the file handle (exit 4 with an error on stderr instead of a crash); the player was re-exported and the gate re-run; control: the new player given a relative path exits 4 with no file and no crash. Official run with the live service: 43,479 frames, 144.9 avg fps, 141.5 one-percent-low fps, 0 stalls (receipts/L1/l1-bench.json). An earlier guess (an HTTP read in flight during the scene swap, in client/core/http_json.gd) was reverted: it did not change the outcome.
   25 - Done-gate contract w_bf94c672e16a (v6, supersedes v5 w_53cfabe1dcef; 5 criteria: service checks via tools/service_check.py, types current, material audit, scene audit, filmed run). v5 could never pass: donectl runs recipes with a System32-only PATH and no APPDATA, so node, godot_console, the version-control binary and the per-user Pillow were all invisible (C1, C2, C5 failed at 35d62ef and 76b03c4). Fixed in 76b03c4 (frame check reads PNGs with the standard library) and a523837 (tools fall back to the WinGet link under USERPROFILE and the standard Node and Git install directories). verify at a523837: C1..C5 all exit 0 (logs under ~/.cache/donectl/w_bf94c672e16a/). The gate state file .claude/done/work/*/state.json is now untracked (verify rewrites it, which dirtied the tree); the result for the final commit is re-run there.
   26 - Cross-vendor review round 1 (receipts/L1/round1-codex.md, REVIEWED-HEAD 7814ce6): `VERDICT: BLOCKED`, six BLOCKING findings: (1) AU region membership used `in` on a plain object, so `toString`/`constructor`/`__proto__` pass as regions, the service commits revision 1 and then throws with no attempt logged (scenario.ts:142, world-service.ts:171); (2) scene audit ignores `material_override` (scene_audit.gd:69); (3) a procedural ArrayMesh given an audited resource path passes as kit (scene_audit.gd:59); (4) HUD `displayed()` returns the cached `_shown`, not the label text (hud.gd:73/89); (5) schema parity tests check AU/AUD membership, not the complete reachable sets (schema.test.ts:66); (6) level-run.json names client 98ad4dd (dirty tree at filming), not the reviewed code (BRIEF.md:59). Notes (not blocking): address check is format only; film checker does not decode frame payloads; instance scale escapes the UV check; world-service.test.ts:339 compares two JSON copies; material audit checks three texture slots while ASSET_LOG says every slot; ASSET_LOG still said texture approval pending. Round 2 follows the fixes.
   27 - Round 1 fixes (client commit after dfafee6; service 36e1e6d7): (1) addressReason uses Object.hasOwn; regression cases for toString/constructor/__proto__/hasOwnProperty/valueOf in scenario.test.ts and world-service.test.ts (refused region-unknown, logged 400, nothing committed; they fail with the old check). (2) scene_audit.gd fails any instance with material_override or material_overlay; control: material_override on a floor. (3) scene_audit.gd loads every audited .glb from disk, hashes each surface's arrays and requires every placed surface to match one of its file's hashes; control: a BoxMesh ArrayMesh given the path floor_2x2.glb::forged and the floor material. (4) hud.gd displayed() reads the nav buttons, stat labels and the service-panel value labels back from the controls (the service panel is now a two-column grid of labels); gdUnit test test_hud_displayed_reads_the_labels_not_a_cache edits a label behind the HUD's back and expects the snapshot to follow it; 8/8 tests pass. (5) schema.test.ts compares the complete Country and Currency sets produced by the AU and NZ paths with the enums. (6) run_level.py records client_tree_clean and service_tree_clean (porcelain status, receipts and .claude/done excluded) beside the commit hashes, and receipts/L1 is re-filmed on committed code so level-run.json names the reviewed client commit with a clean tree. Notes fixed too: film frame chunks must carry JPEG images (control: sixty empty chunks); instance scale is a scene-audit finding (control: floor scaled by two); the untextured material check covers every texture slot; world-service.test.ts:339 compares with the original attempts; ASSET_LOG records the founder's texture OK. Scene audit: 55 meshes, 1,032 triangles, 10 controls caught; material audit 12 controls caught. Not re-done: receipts/L1/l1-bench.json (record-only) was recorded on the pre-round-1 player build; the Phase 4 gate re-exports the player and records its own benchmark.
   28 - Cross-vendor review round 2 (receipts/L1/round2-codex.md, REVIEWED-HEAD eb1b569): `VERDICT: BLOCKED`, two BLOCKING findings: (1) the scene audit accepts a material by its resource path, so a ShaderMaterial that takes over the canonical floor path passes (scene_audit.gd:82); it must compare the attached material with the one on disk. (2) schema parity has no whole-set reachability test for CommandType, Choice and ServiceMode (schema.test.ts:21). Notes: film check accepts JPEG markers with no image between them; accepted events are mutable in process through service.events (scenario.ts:103); the scale check skips the World root (scene_audit.gd:149); HANDOFF counts in the first bullets were stale (now corrected). All six round 1 findings were confirmed resolved: 55 meshes, 1,032 triangles, 10 scene controls and 12 material controls caught; 4 actions, 30 assertions, 10 run controls; 281 frames decode; the film hash matches. Round 3 follows the fixes.
   29 - Round 2 fixes (client commit after e54b929; service 29974287): (1) scene_audit.gd loads each audited material from disk past the resource cache (CACHE_MODE_IGNORE) and requires the attached material to equal it property by property, resources compared by path; control: a ShaderMaterial that takes over the floor path, caught. (2) schema.test.ts proves CommandType, Choice and ServiceMode are exactly the accepted sets (an extra enum value fails). Notes: frame chunks must hold a JPEG with a frame header and a scan, at least 1 KiB (control: bare markers, caught); the scale check includes the World root (control: root scaled by two, caught); accepted events are frozen through their address (tests assert the TypeError). Scene audit: 12 controls caught; filmed run: 11 controls.
   30 - Cross-vendor review round 3 (receipts/L1/round3-codex.md, REVIEWED-HEAD 95fbc62): `VERDICT: BLOCKED`, one BLOCKING finding: a CSGBox3D or a MultiMeshInstance3D added to the world is never collected (home_base.gd _meshes gathers MeshInstance3D only), so it escapes every check and the triangle count. Notes: the film checker accepted JPEG markers with padding between them (12); attempt entries were frozen one level deep (13); HANDOFF first bullets still said ten run controls and seven scene controls, and "every mesh" was too broad (14); the geometry hash ignored the primitive type and nested resources compare by path (6); the address and time-zone rules cover AU states and NZ regions, not Broken Hill or the Chatham Islands (3, 4; the L1 fixture is Brisbane, no change). All round 2 findings confirmed resolved; 117/117 service tests; all 281 frames decoded independently.
   31 - Round 3 fixes (client commit after 2b12e91; service b21b9322): (1) scene_audit.gd fails any VisualInstance3D in the world that is not a MeshInstance3D or a Label3D; controls: a CSGBox3D, a MultiMesh of boxes. Notes fixed too: the geometry hash covers the primitive type (control: the floor arrays drawn as lines); run_level.py walks every frame's JPEG marker segments (lengths must chain; quantisation and Huffman tables; frame header at 1920x1080; a scan with at least 1 KiB of data; end marker; controls: markers around padding, a well-formed JPEG at half resolution; the real film still passes); world-service.ts deep-freezes every attempt entry (test writes to input and state, both throw; shown to fail without the fix); counts and the "every mesh" wording corrected here, in L1-exact-checks and ASSET_LOG. Not changed: address and time-zone coverage (notes 3, 4) stays as the manifest words it, AU or NZ only, per-state zones. Scene audit: 15 controls caught; filmed run: 13 controls; 118 service tests. Round 4 follows.
   32 - Cross-vendor review round 4 (receipts/L1/round4-codex.md, REVIEWED-HEAD 7b4843f; started by the Phase 4 harness session at the founder's request, committed here): `VERDICT: BLOCKED`, one BLOCKING finding: the film check walked JPEG segments without decoding, so 60 hollow payloads (empty tables, size-only frame header, padding for a scan) passed while a decoder rejects them. Notes: the scene controls after the path-takeover control also reported a floor-material mismatch (6); address validation is format only (3); material equality compares texture paths, not pixels (5); RUL-1 is checked at checkpoints (8). Round 3 finding confirmed resolved; 15 scene controls and 13 run controls pass.
   33 - Round 4 fixes: (1) client/harness/film_decode.gd decodes every frame chunk with Godot's JPEG decoder and requires 1920x1080 and at least 50 colours on a 64 x 36 sample grid (the L1 film's poorest frame shows 106; a decodable JPEG whose scan is padding shows 5); run_level.py uses it in place of the Python structure walk, failing closed if Godot cannot run; controls: the reviewer's hollow payloads, a decodable JPEG at half resolution, a decodable JPEG with no picture (fifteen run controls in all). (2) scene_audit.gd gives the floor path back to the original material after the takeover control and audits an untouched world to prove nothing leaked. (3) run_level.py stops the whole Godot process tree if the filmed client times out (the WinGet shim had left the engine running after a timeout; two verifies hung at 23:20 and 23:32 on 11 Oct, cause not found, a direct run of the same recipe in the gate environment passed in 43.5 s). Round 5 follows.
   34 - L1 CLEARED. Cross-vendor review round 5 (receipts/L1/round5-codex.md, REVIEWED-HEAD 71afd2a): `VERDICT: CLEARED FOR USE`, no blocking finding. Evidence bound to that head: filmed run on bfc5bc2 (ACCEPTED, 281 frames all decoded, 15 run controls; only receipt files changed after filming), Phase 4 gate 14/14, donectl verify PASS with C1 to C5 PROVEN, service b21b9322 (118 tests). Notes carried as follow-ups, none blocking: address validation is format only (postcode 0000 accepted; the accented NZ region Manawat��-Whanganui is refused); display snapshots are checked at checkpoints, not every frame; the scene audit hash ignores blend shapes (no bypass shown); png_check does not verify PNG checksums (the receipt PNGs decode); one service test title names time-zone, stat and area tampering but exercises currency and homeBase only. Under the manifest DONE rule L1 now has every item; the founder accepting this receipt closes it. Pushing needs ship.py with a review of the exact commit pushed; HEAD carries receipt and HANDOFF commits after 71afd2a, so pushing HEAD needs a fresh review, or 71afd2a is pushed itself.

 succeeded in 668ms:
FILE: receipts/R1/level-run.json
    1 {
    2   "client_commit": "a4ccdd5515e08675b3a911a9e85bdb2f957fbecf",
    3   "client_tree_clean": true,
    4   "service_commit": "b21b932255ce41049cf503cf0b06f58804323dae",
    5   "service_tree_clean": true,
    6   "run": "l1-home-base",
    7   "film": {
    8     "fps": 30,
    9     "resolution": "1920x1080",
   10     "note": "Movie Maker recording; record-keeping only, never a performance measure"
   11   },
   12   "client_exit": 0,
   13   "attempts_before": 0,
   14   "problems": [],
   15   "avi_frames": [
   16     281,
   17     281
   18   ],
   19   "avi_sha256": "82409290c82acd0994efb7c57b08433416dbb063ee799e02667fe446f84cff4d",
   20   "avi_bytes": 33793604,
   21   "checkpoints": {
   22     "wide": "checkpoints\\wide.png",
   23     "office": "checkpoints\\office.png",
   24     "equipment-bay": "checkpoints\\equipment-bay.png"
   25   },
   26   "controls": {
   27     "display shows a business name the service never held": true,
   28     "display shows a stat value the service never held": true,
   29     "display shows a field the service does not hold": true,
   30     "checkpoint without a display snapshot": true,
   31     "missing checkpoint frame": true,
   32     "blank checkpoint frame": true,
   33     "checkpoint frame at the wrong resolution": true,
   34     "film truncated to its header": true,
   35     "film that is not an AVI": true,
   36     "film whose frame chunks hold no images": true,
   37     "film whose frame chunks hold bare JPEG markers": true,
   38     "film whose frames hold JPEG markers around padding": true,
   39     "film whose frames are hollow JPEG segments": true,
   40     "film whose frames are JPEGs at half the run resolution": true,
   41     "film whose frames decode but show no picture": true
   42   },
   43   "verdict": "PASS"
   44 }
FILE: receipts/R1/l1-before-r1.json
    1 {
    2   "avg_fps": 144.886608712022,
    3   "avg_frame_ms": 6.90194910964899,
    4   "duration_s": 300.0,
    5   "frames": 43466,
    6   "max_frame_ms": 57.724,
    7   "measured_s": 300.00012,
    8   "method": "live wall-clock frame times (Time.get_ticks_usec per frame), vsync off, uncapped",
    9   "one_percent_low_fps": 138.162696580108,
   10   "p99_frame_ms": 6.971,
   11   "scene": "res://levels/l1_home_base/home_base.tscn",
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
   23   "stalls": 0,
   24   "warmup_s": 60.0,
   25   "thresholds_stated_in_advance": {
   26     "avg_fps_min": 60,
   27     "one_percent_low_fps_min": 45,
   28     "stall_threshold_ms": 100,
   29     "allowed_stalls": null
   30   },
   31   "service": "live service on 8787 during the run",
   32   "evaluation": {
   33     "mode": "record-only (before L22)",
   34     "would_pass": {
   35       "avg_fps": true,
   36       "one_percent_low_fps": true
   37     }
   38   }
   39 }
FILE: receipts/R1/l1-after-r1.json
    1 {
    2   "avg_fps": 104.576303438307,
    3   "avg_frame_ms": 9.56239575431095,
    4   "duration_s": 300.0,
    5   "frames": 31373,
    6   "max_frame_ms": 13.714,
    7   "measured_s": 300.001042,
    8   "method": "live wall-clock frame times (Time.get_ticks_usec per frame), vsync off, uncapped",
    9   "one_percent_low_fps": 92.4612295930115,
   10   "p99_frame_ms": 10.7,
   11   "scene": "res://levels/l1_home_base/home_base.tscn",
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
   23   "stalls": 0,
   24   "warmup_s": 60.0,
   25   "thresholds_stated_in_advance": {
   26     "avg_fps_min": 60,
   27     "one_percent_low_fps_min": 45,
   28     "stall_threshold_ms": 100,
   29     "allowed_stalls": null
   30   },
   31   "service": "live service on 8787 during the run",
   32   "evaluation": {
   33     "mode": "record-only (before L22)",
   34     "would_pass": {
   35       "avg_fps": true,
   36       "one_percent_low_fps": true
   37     }
   38   }
   39 }
2fb38cfc00b1bac6844461d665629aa54bc09b65 R1 receipts: filmed run on a4ccdd5 (trees clean, 281 frames decoded, 15 controls), Phase 4 gate 14/14, benchmark after R1 104.6 fps average / 92.5 fps 1 percent low / 0 stalls (before 144.9 / 138.2 / 0), record-only
a4ccdd5515e08675b3a911a9e85bdb2f957fbecf R1 lighting pass on the L1 home base: physical sky, sky ambient and reflections, filmic tone map, SSAO, SDFGI, glow, light fog, soft warm sun; look audit with twelve controls; done-gate contract v7; film timeout 180 s with RUN STEP traces; before benchmark
e06b5d98c18ae6a198b17d4a275616875959fb17 HANDOFF: L1 review round 5 CLEARED FOR USE on 71afd2a; notes recorded as follow-ups (UNI-2953)
ea593edd23278da6ae01f8623023dbc88ac1a8f7 L1 review round 5 receipt (reviewed head 71afd2a): CLEARED FOR USE, no blocking finding (UNI-2953)
71afd2a4a8a86c4ce1c07f4cfffdf096c3780b0b L1 receipts after the round 4 fixes: filmed run on bfc5bc2 (client and service trees clean, 15 controls, every frame decoded), Phase 4 gate 14/14 on bfc5bc2 / service b21b9322 (UNI-2953)
b21b932255ce41049cf503cf0b06f58804323dae
rw/uni-2951-service

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "& 'C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe' --headless --log-file NUL --path client --script res://harness/look_audit.gd -- --control" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$reviewPaths=@('"'receipts/R1/l1-home-base.record.json','receipts/R1/l1-home-base.service-evidence.json'); foreach("'$reviewPath in $reviewPaths){ Write-Output "FILE: $reviewPath"; $reviewLine=0; Get-Content -LiteralPath $reviewPath | ForEach-Object { $reviewLine++; '"'{0,5} {1}' -f "'$reviewLine, $_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$reviewPaths=@('"'client/assets/environment/training_room_env.tres','client/levels/l1_home_base/home_base.gd'); foreach("'$reviewPath in $reviewPaths){ Write-Output "FILE: $reviewPath"; $reviewLine=0; Get-Content -LiteralPath $reviewPath | ForEach-Object { $reviewLine++; '"'{0,5} {1}' -f "'$reviewLine, $_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 633ms:
FILE: client/assets/environment/training_room_env.tres
    1 [gd_resource type="Environment" load_steps=3 format=3]
    2 
    3 [sub_resource type="PhysicalSkyMaterial" id="sky_material"]
    4 rayleigh_coefficient = 2.0
    5 mie_coefficient = 0.005
    6 turbidity = 10.0
    7 ground_color = Color(0.46, 0.42, 0.35, 1)
    8 
    9 [sub_resource type="Sky" id="sky"]
   10 sky_material = SubResource("sky_material")
   11 
   12 [resource]
   13 background_mode = 2
   14 sky = SubResource("sky")
   15 ambient_light_source = 3
   16 reflected_light_source = 2
   17 tonemap_mode = 2
   18 tonemap_exposure = 1.3
   19 tonemap_white = 6.0
   20 ssao_enabled = true
   21 ssao_radius = 1.0
   22 ssao_intensity = 2.0
   23 sdfgi_enabled = true
   24 sdfgi_use_occlusion = true
   25 sdfgi_min_cell_size = 0.2
   26 glow_enabled = true
   27 glow_intensity = 0.4
   28 glow_bloom = 0.05
   29 fog_enabled = true
   30 fog_light_color = Color(0.82, 0.84, 0.86, 1)
   31 fog_density = 0.004
   32 fog_sky_affect = 0.1
FILE: client/levels/l1_home_base/home_base.gd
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
   42 	["dehumidifier.glb", 4.8, 5.2, 0], ["dehumidifier.glb", 5.4, 5.2, 0], ["air_mover.glb", 7.2, 5.0, 90],
   43 ]
   44 ## Camera poses: [position, look-at target, fov]. The owner camera opens on wide-start and tilts and zooms to wide.
   45 const VIEWS := {
   46 	"wide-start": [Vector3(7.0, 18.0, 28.0), Vector3(7.0, 0.0, 3.0), 70.0],
   47 	"wide": [Vector3(7.0, 9.0, 14.0), Vector3(7.0, 0.5, 3.0), 45.0],
   48 	"office": [Vector3(2.0, 9.0, 6.5), Vector3(2.0, 0.0, 2.0), 50.0],
   49 	"equipment-bay": [Vector3(6.0, 8.0, 6.5), Vector3(6.0, 0.0, 2.0), 50.0],
   50 }
   51 const ENVIRONMENT := "res://assets/environment/training_room_env.tres"
   52 const TILT_ZOOM_S := 3.0
   53 const VIEW_MOVE_S := 1.0
   54 const REFRESH_S := 1.0
   55 
   56 signal camera_arrived
   57 
   58 var _client: RWServiceClient
   59 var _hud: RWHud
   60 var _cam: Camera3D
   61 var _labels := {}
   62 var _from: Array = []
   63 var _to: Array = []
   64 var _t := 0.0
   65 var _dur := 0.0
   66 var _moving := false
   67 
   68 
   69 func _ready() -> void:
   70 	add_child(build_world())
   71 	add_child(build_environment())
   72 	add_child(build_sun())
   73 	_cam = Camera3D.new()
   74 	add_child(_cam)
   75 	_cam.make_current()
   76 	_set_pose(VIEWS["wide-start"])
   77 	_hud = RWHud.new()
   78 	add_child(_hud)
   79 	var url: String = load("res://core/boot.gd").user_arg("--rw-service=")
   80 	_client = RWServiceClient.new(url)
   81 	add_child(_client)
   82 	_client.state_changed.connect(_show)
   83 	var timer := Timer.new()
   84 	timer.wait_time = REFRESH_S
   85 	timer.autostart = true
   86 	timer.timeout.connect(func() -> void: _client.refresh())
   87 	add_child(timer)
   88 	await refresh()
   89 	await show_view("wide", TILT_ZOOM_S)
   90 
   91 
   92 ## The sky, ambient light, tone map and post effects (R1 lighting pass). The look audit (harness/look_audit.gd) checks it.
   93 static func build_environment() -> WorldEnvironment:
   94 	var env := WorldEnvironment.new()
   95 	env.name = "Environment"
   96 	env.environment = load(ENVIRONMENT)
   97 	return env
   98 
   99 
  100 ## Late-morning Queensland sun: warm, soft-edged shadows (angular distance), shadows out to the vehicle area.
  101 ## The physical sky takes its sun position and colour from this light.
  102 static func build_sun() -> DirectionalLight3D:
  103 	var sun := DirectionalLight3D.new()
  104 	sun.name = "Sun"
  105 	sun.rotation_degrees = Vector3(-55, 35, 0)
  106 	sun.light_color = Color(1.0, 0.96, 0.9)
  107 	sun.light_energy = 1.3
  108 	sun.light_angular_distance = 0.5
  109 	sun.shadow_enabled = true
  110 	sun.directional_shadow_max_distance = 60.0
  111 	return sun
  112 
  113 
  114 ## Builds the geometry and the five area anchors with their labels. Deterministic; needs no scene tree or service.
  115 func build_world() -> Node3D:
  116 	var world := Node3D.new()
  117 	world.name = "World"
  118 	for id in AREAS:
  119 		var area := Node3D.new()
  120 		area.name = "area_" + id  # ":" is not allowed in a node name
  121 		var anchor: Array = AREAS[id]["anchor"]
  122 		area.position = Vector3(anchor[0], 0, anchor[1])
  123 		world.add_child(area)
  124 		for cell in AREAS[id]["floors"]:
  125 			world.add_child(_place("floor_2x2.glb", cell[0], cell[1], 0))
  126 		var label := Label3D.new()
  127 		label.name = "label_" + id
  128 		label.text = ""
  129 		label.font_size = 64
  130 		label.pixel_size = 0.005
  131 		label.outline_size = 12
  132 		label.billboard = BaseMaterial3D.BILLBOARD_ENABLED
  133 		label.position = Vector3(anchor[0], 1.5 if id == "vehicle-area" else 3.4, anchor[1])
  134 		world.add_child(label)
  135 	for w in WALLS:
  136 		world.add_child(_place(w[0], w[1], w[2], w[3]))
  137 	for p in POSTS:
  138 		world.add_child(_place("corner_post.glb", p[0], p[1], 0))
  139 	for e in EQUIPMENT_PLACES:
  140 		world.add_child(_place(e[0], e[1], e[2], e[3]))
  141 	return world
  142 
  143 
  144 ## One kit or equipment piece at (x, z) on the floor, with the audited material for its kind on every surface.
  145 func _place(file: String, x: float, z: float, rot_deg: float) -> Node3D:
  146 	var dir := EQUIPMENT if KIND[file] == "equipment" else KIT
  147 	var piece: Node3D = (load(dir + file) as PackedScene).instantiate()
  148 	piece.position = Vector3(x, 0, z)
  149 	piece.rotation_degrees = Vector3(0, rot_deg, 0)
  150 	var mat: Material = load(MATERIALS[KIND[file]])
  151 	for mi in _meshes(piece, []):
  152 		for i in mi.mesh.get_surface_count():
  153 			mi.set_surface_override_material(i, mat)
  154 	return piece
  155 
  156 
  157 static func _meshes(node: Node, out: Array) -> Array:
  158 	if node is MeshInstance3D:
  159 		out.append(node)
  160 	for child in node.get_children():
  161 		_meshes(child, out)
  162 	return out
  163 
  164 
  165 ## Reads the service and renders what it returned.
  166 func refresh() -> Dictionary:
  167 	return await _client.refresh()
  168 
  169 
  170 func _show(state: Dictionary) -> void:
  171 	_hud.show_state(state)
  172 	var areas: Array = []
  173 	if typeof(state.get("homeBase")) == TYPE_DICTIONARY:
  174 		areas = state.homeBase.get("areas", [])
  175 	for id in AREAS:
  176 		var text := ""
  177 		for a in areas:
  178 			if typeof(a) == TYPE_DICTIONARY and a.get("id") == id:
  179 				text = String(a.get("label", ""))
  180 		var label: Label3D = get_node_or_null("World/label_" + id)
  181 		if label != null:
  182 			label.text = text
  183 
  184 
  185 ## Exactly what is on screen: HUD values plus the five area labels. A checker compares this with the service state.
  186 func displayed_state() -> Dictionary:
  187 	var shown := _hud.displayed()
  188 	var labels := {}
  189 	for id in AREAS:
  190 		var label: Label3D = get_node_or_null("World/label_" + id)
  191 		labels[id] = label.text if label != null else ""
  192 	shown["area_labels"] = labels
  193 	return shown
  194 
  195 
  196 ## Moves the owner camera to a named view over `seconds`, then returns.
  197 func show_view(view: String, seconds: float = VIEW_MOVE_S) -> void:
  198 	if not VIEWS.has(view):
  199 		push_error("unknown camera view: " + view)
  200 		return
  201 	_from = [_cam.position, _target(), _cam.fov]
  202 	_to = VIEWS[view]
  203 	_t = 0.0
  204 	_dur = maxf(seconds, 0.001)
  205 	_moving = true
  206 	await camera_arrived
  207 
  208 
  209 ## Returns once the opening tilt-and-zoom (or any camera move) has finished.
  210 func camera_ready() -> void:
  211 	if _moving:
  212 		await camera_arrived
  213 
  214 
  215 func _process(delta: float) -> void:
  216 	if not _moving:
  217 		return
  218 	_t = minf(_t + delta, _dur)
  219 	var k := smoothstep(0.0, 1.0, _t / _dur)
  220 	_set_pose([_from[0].lerp(_to[0], k), _from[1].lerp(_to[1], k), lerpf(_from[2], _to[2], k)])
  221 	if _t >= _dur:
  222 		_moving = false
  223 		camera_arrived.emit()
  224 
  225 
  226 func _set_pose(pose: Array) -> void:
  227 	_cam.position = pose[0]
  228 	_cam.look_at(pose[1])
  229 	_cam.fov = pose[2]
  230 	set_meta("look_target", pose[1])
  231 
  232 
  233 func _target() -> Vector3:
  234 	return get_meta("look_target", Vector3.ZERO)

 succeeded in 706ms:
FILE: receipts/R1/l1-home-base.record.json
    1 {
    2   "actions_run": 4,
    3   "assertions_passed": 30,
    4   "assertions_run": 30,
    5   "checkpoints_hit": [
    6     "wide",
    7     "office",
    8     "equipment-bay"
    9   ],
   10   "commands_sent": [
   11     {
   12       "address": {
   13         "country": "AU",
   14         "line1": "12 Fictional Road",
   15         "postcode": "4006",
   16         "region": "QLD",
   17         "suburb": "Fortitude Valley"
   18       },
   19       "expectedRevision": 0.0,
   20       "id": "l1-create",
   21       "name": "Fictional Restorers Pty Ltd",
   22       "type": "create-business"
   23     },
   24     {
   25       "address": {
   26         "country": "US",
   27         "line1": "1 Example Street",
   28         "postcode": "97477",
   29         "region": "OR",
   30         "suburb": "Springfield"
   31       },
   32       "expectedRevision": 1.0,
   33       "id": "l1-abroad",
   34       "name": "Offshore Restorers",
   35       "type": "create-business"
   36     },
   37     {
   38       "address": {
   39         "country": "AU",
   40         "line1": "3 Fictional Lane",
   41         "region": "QLD",
   42         "suburb": "Newmarket"
   43       },
   44       "expectedRevision": 1.0,
   45       "id": "l1-missing",
   46       "name": "Incomplete Restorers",
   47       "type": "create-business"
   48     },
   49     {
   50       "address": {
   51         "country": "NZ",
   52         "line1": "9 Fictional Street",
   53         "postcode": "1011",
   54         "region": "Auckland",
   55         "suburb": "Ponsonby"
   56       },
   57       "expectedRevision": 1.0,
   58       "id": "l1-second",
   59       "name": "Second Restorers",
   60       "type": "create-business"
   61     }
   62   ],
   63   "debug_build": true,
   64   "display": {
   65     "equipment-bay": {
   66       "address": "12 Fictional Road, Fortitude Valley QLD 4006, AU",
   67       "area_labels": {
   68         "dispatch": "Dispatch",
   69         "drying-storage": "Drying storage",
   70         "equipment-bay": "Equipment bay",
   71         "office": "Office",
   72         "vehicle-area": "Vehicle area"
   73       },
   74       "business_name": "Fictional Restorers Pty Ltd",
   75       "currency": "AUD",
   76       "nav": [
   77         "Home Base",
   78         "Missions",
   79         "Training",
   80         "Business",
   81         "Community",
   82         "Opportunities"
   83       ],
   84       "revision": "1",
   85       "stage": "briefing",
   86       "stats": {
   87         "Business Credits": "0",
   88         "Capability": "0",
   89         "Industry Contribution": "0",
   90         "Reputation": "0"
   91       },
   92       "time_zone": "Australia/Brisbane"
   93     },
   94     "office": {
   95       "address": "12 Fictional Road, Fortitude Valley QLD 4006, AU",
   96       "area_labels": {
   97         "dispatch": "Dispatch",
   98         "drying-storage": "Drying storage",
   99         "equipment-bay": "Equipment bay",
  100         "office": "Office",
  101         "vehicle-area": "Vehicle area"
  102       },
  103       "business_name": "Fictional Restorers Pty Ltd",
  104       "currency": "AUD",
  105       "nav": [
  106         "Home Base",
  107         "Missions",
  108         "Training",
  109         "Business",
  110         "Community",
  111         "Opportunities"
  112       ],
  113       "revision": "1",
  114       "stage": "briefing",
  115       "stats": {
  116         "Business Credits": "0",
  117         "Capability": "0",
  118         "Industry Contribution": "0",
  119         "Reputation": "0"
  120       },
  121       "time_zone": "Australia/Brisbane"
  122     },
  123     "wide": {
  124       "address": "12 Fictional Road, Fortitude Valley QLD 4006, AU",
  125       "area_labels": {
  126         "dispatch": "Dispatch",
  127         "drying-storage": "Drying storage",
  128         "equipment-bay": "Equipment bay",
  129         "office": "Office",
  130         "vehicle-area": "Vehicle area"
  131       },
  132       "business_name": "Fictional Restorers Pty Ltd",
  133       "currency": "AUD",
  134       "nav": [
  135         "Home Base",
  136         "Missions",
  137         "Training",
  138         "Business",
  139         "Community",
  140         "Opportunities"
  141       ],
  142       "revision": "1",
  143       "stage": "briefing",
  144       "stats": {
  145         "Business Credits": "0",
  146         "Capability": "0",
  147         "Industry Contribution": "0",
  148         "Reputation": "0"
  149       },
  150       "time_zone": "Australia/Brisbane"
  151     }
  152   },
  153   "final_state": {
  154     "business": {
  155       "address": {
  156         "country": "AU",
  157         "line1": "12 Fictional Road",
  158         "postcode": "4006",
  159         "region": "QLD",
  160         "suburb": "Fortitude Valley"
  161       },
  162       "currency": "AUD",
  163       "name": "Fictional Restorers Pty Ltd",
  164       "stats": {
  165         "businessCredits": 0.0,
  166         "capability": 0.0,
  167         "industryContribution": 0.0,
  168         "reputation": 0.0
  169       },
  170       "timeZone": "Australia/Brisbane"
  171     },
  172     "consequence": null,
  173     "history": [
  174       {
  175         "address": {
  176           "country": "AU",
  177           "line1": "12 Fictional Road",
  178           "postcode": "4006",
  179           "region": "QLD",
  180           "suburb": "Fortitude Valley"
  181         },
  182         "expectedRevision": 0.0,
  183         "id": "l1-create",
  184         "name": "Fictional Restorers Pty Ltd",
  185         "type": "create-business"
  186       }
  187     ],
  188     "homeBase": {
  189       "areas": [
  190         {
  191           "id": "office",
  192           "label": "Office"
  193         },
  194         {
  195           "id": "dispatch",
  196           "label": "Dispatch"
  197         },
  198         {
  199           "id": "equipment-bay",
  200           "label": "Equipment bay"
  201         },
  202         {
  203           "id": "vehicle-area",
  204           "label": "Vehicle area"
  205         },
  206         {
  207           "id": "drying-storage",
  208           "label": "Drying storage"
  209         }
  210       ]
  211     },
  212     "professionalEvidence": "not-assessed",
  213     "progression": {
  214       "completedScenarios": 0.0,
  215       "reflections": 0.0
  216     },
  217     "revision": 1.0,
  218     "role": "technician",
  219     "scenarioVersion": "capacity-pressure-v1",
  220     "schemaVersion": 1.0,
  221     "source": "simulation",
  222     "stage": "briefing",
  223     "warehouse": {
  224       "availableCapacity": 100.0,
  225       "name": "Fictional training warehouse"
  226     }
  227   },
  228   "godot_version": "4.7.2-stable (official)",
  229   "responses": [
  230     {
  231       "code": "",
  232       "reason": "",
  233       "replayed": false,
  234       "status": 200
  235     },
  236     {
  237       "code": "invalid-address",
  238       "reason": "country-outside-au-nz",
  239       "replayed": false,
  240       "status": 400
  241     },
  242     {
  243       "code": "invalid-command",
  244       "reason": "",
  245       "replayed": false,
  246       "status": 400
  247     },
  248     {
  249       "code": "invalid-stage",
  250       "reason": "",
  251       "replayed": false,
  252       "status": 409
  253     }
  254   ],
  255   "results": [
  256     {
  257       "actual": null,
  258       "assertion": {
  259         "after_action": 0.0,
  260         "equals": null,
  261         "path": "business"
  262       },
  263       "passed": true
  264     },
  265     {
  266       "actual": null,
  267       "assertion": {
  268         "after_action": 0.0,
  269         "equals": null,
  270         "path": "homeBase"
  271       },
  272       "passed": true
  273     },
  274     {
  275       "actual": 200,
  276       "assertion": {
  277         "after_action": 1.0,
  278         "equals": 200.0,
  279         "response": "status"
  280       },
  281       "passed": true
  282     },
  283     {
  284       "actual": "Fictional Restorers Pty Ltd",
  285       "assertion": {
  286         "after_action": 1.0,
  287         "equals": "Fictional Restorers Pty Ltd",
  288         "path": "business.name"
  289       },
  290       "passed": true
  291     },
  292     {
  293       "actual": "AU",
  294       "assertion": {
  295         "after_action": 1.0,
  296         "equals": "AU",
  297         "path": "business.address.country"
  298       },
  299       "passed": true
  300     },
  301     {
  302       "actual": "QLD",
  303       "assertion": {
  304         "after_action": 1.0,
  305         "equals": "QLD",
  306         "path": "business.address.region"
  307       },
  308       "passed": true
  309     },
  310     {
  311       "actual": "4006",
  312       "assertion": {
  313         "after_action": 1.0,
  314         "equals": "4006",
  315         "path": "business.address.postcode"
  316       },
  317       "passed": true
  318     },
  319     {
  320       "actual": "AUD",
  321       "assertion": {
  322         "after_action": 1.0,
  323         "equals": "AUD",
  324         "path": "business.currency"
  325       },
  326       "passed": true
  327     },
  328     {
  329       "actual": "Australia/Brisbane",
  330       "assertion": {
  331         "after_action": 1.0,
  332         "equals": "Australia/Brisbane",
  333         "path": "business.timeZone"
  334       },
  335       "passed": true
  336     },
  337     {
  338       "actual": 0.0,
  339       "assertion": {
  340         "after_action": 1.0,
  341         "equals": 0.0,
  342         "path": "business.stats.reputation"
  343       },
  344       "passed": true
  345     },
  346     {
  347       "actual": 0.0,
  348       "assertion": {
  349         "after_action": 1.0,
  350         "equals": 0.0,
  351         "path": "business.stats.businessCredits"
  352       },
  353       "passed": true
  354     },
  355     {
  356       "actual": 0.0,
  357       "assertion": {
  358         "after_action": 1.0,
  359         "equals": 0.0,
  360         "path": "business.stats.capability"
  361       },
  362       "passed": true
  363     },
  364     {
  365       "actual": 0.0,
  366       "assertion": {
  367         "after_action": 1.0,
  368         "equals": 0.0,
  369         "path": "business.stats.industryContribution"
  370       },
  371       "passed": true
  372     },
  373     {
  374       "actual": [
  375         {
  376           "id": "office",
  377           "label": "Office"
  378         },
  379         {
  380           "id": "dispatch",
  381           "label": "Dispatch"
  382         },
  383         {
  384           "id": "equipment-bay",
  385           "label": "Equipment bay"
  386         },
  387         {
  388           "id": "vehicle-area",
  389           "label": "Vehicle area"
  390         },
  391         {
  392           "id": "drying-storage",
  393           "label": "Drying storage"
  394         }
  395       ],
  396       "assertion": {
  397         "after_action": 1.0,
  398         "equals": [
  399           {
  400             "id": "office",
  401             "label": "Office"
  402           },
  403           {
  404             "id": "dispatch",
  405             "label": "Dispatch"
  406           },
  407           {
  408             "id": "equipment-bay",
  409             "label": "Equipment bay"
  410           },
  411           {
  412             "id": "vehicle-area",
  413             "label": "Vehicle area"
  414           },
  415           {
  416             "id": "drying-storage",
  417             "label": "Drying storage"
  418           }
  419         ],
  420         "path": "homeBase.areas"
  421       },
  422       "passed": true
  423     },
  424     {
  425       "actual": 1.0,
  426       "assertion": {
  427         "after_action": 1.0,
  428         "equals": 1.0,
  429         "path": "revision"
  430       },
  431       "passed": true
  432     },
  433     {
  434       "actual": "briefing",
  435       "assertion": {
  436         "after_action": 1.0,
  437         "equals": "briefing",
  438         "path": "stage"
  439       },
  440       "passed": true
  441     },
  442     {
  443       "actual": 400,
  444       "assertion": {
  445         "after_action": 2.0,
  446         "equals": 400.0,
  447         "response": "status"
  448       },
  449       "passed": true
  450     },
  451     {
  452       "actual": "invalid-address",
  453       "assertion": {
  454         "after_action": 2.0,
  455         "equals": "invalid-address",
  456         "response": "code"
  457       },
  458       "passed": true
  459     },
  460     {
  461       "actual": "country-outside-au-nz",
  462       "assertion": {
  463         "after_action": 2.0,
  464         "equals": "country-outside-au-nz",
  465         "response": "reason"
  466       },
  467       "passed": true
  468     },
  469     {
  470       "actual": 1.0,
  471       "assertion": {
  472         "after_action": 2.0,
  473         "equals": 1.0,
  474         "path": "revision"
  475       },
  476       "passed": true
  477     },
  478     {
  479       "actual": "Fictional Restorers Pty Ltd",
  480       "assertion": {
  481         "after_action": 2.0,
  482         "equals": "Fictional Restorers Pty Ltd",
  483         "path": "business.name"
  484       },
  485       "passed": true
  486     },
  487     {
  488       "actual": 400,
  489       "assertion": {
  490         "after_action": 3.0,
  491         "equals": 400.0,
  492         "response": "status"
  493       },
  494       "passed": true
  495     },
  496     {
  497       "actual": "invalid-command",
  498       "assertion": {
  499         "after_action": 3.0,
  500         "equals": "invalid-command",
  501         "response": "code"
  502       },
  503       "passed": true
  504     },
  505     {
  506       "actual": 1.0,
  507       "assertion": {
  508         "after_action": 3.0,
  509         "equals": 1.0,
  510         "path": "revision"
  511       },
  512       "passed": true
  513     },
  514     {
  515       "actual": 409,
  516       "assertion": {
  517         "after_action": 4.0,
  518         "equals": 409.0,
  519         "response": "status"
  520       },
  521       "passed": true
  522     },
  523     {
  524       "actual": "invalid-stage",
  525       "assertion": {
  526         "after_action": 4.0,
  527         "equals": "invalid-stage",
  528         "response": "code"
  529       },
  530       "passed": true
  531     },
  532     {
  533       "actual": 1.0,
  534       "assertion": {
  535         "after_action": 4.0,
  536         "equals": 1.0,
  537         "path": "revision"
  538       },
  539       "passed": true
  540     },
  541     {
  542       "actual": "AU",
  543       "assertion": {
  544         "after_action": 4.0,
  545         "equals": "AU",
  546         "path": "business.address.country"
  547       },
  548       "passed": true
  549     },
  550     {
  551       "actual": "simulation",
  552       "assertion": {
  553         "after_action": 4.0,
  554         "equals": "simulation",
  555         "path": "source"
  556       },
  557       "passed": true
  558     },
  559     {
  560       "actual": "not-assessed",
  561       "assertion": {
  562         "after_action": 4.0,
  563         "equals": "not-assessed",
  564         "path": "professionalEvidence"
  565       },
  566       "passed": true
  567     }
  568   ],
  569   "run_file_sha256": "6a48f42e49ba37005e3b613f78d0b1a9d8e344d606cd0a2fbf79e36d43df3781",
  570   "run_id": "l1-home-base",
  571   "states": [
  572     {
  573       "business": null,
  574       "consequence": null,
  575       "history": [],
  576       "homeBase": null,
  577       "professionalEvidence": "not-assessed",
  578       "progression": {
  579         "completedScenarios": 0.0,
  580         "reflections": 0.0
  581       },
  582       "revision": 0.0,
  583       "role": "technician",
  584       "scenarioVersion": "capacity-pressure-v1",
  585       "schemaVersion": 1.0,
  586       "source": "simulation",
  587       "stage": "briefing",
  588       "warehouse": {
  589         "availableCapacity": 100.0,
  590         "name": "Fictional training warehouse"
  591       }
  592     },
  593     {
  594       "business": {
  595         "address": {
  596           "country": "AU",
  597           "line1": "12 Fictional Road",
  598           "postcode": "4006",
  599           "region": "QLD",
  600           "suburb": "Fortitude Valley"
  601         },
  602         "currency": "AUD",
  603         "name": "Fictional Restorers Pty Ltd",
  604         "stats": {
  605           "businessCredits": 0.0,
  606           "capability": 0.0,
  607           "industryContribution": 0.0,
  608           "reputation": 0.0
  609         },
  610         "timeZone": "Australia/Brisbane"
  611       },
  612       "consequence": null,
  613       "history": [
  614         {
  615           "address": {
  616             "country": "AU",
  617             "line1": "12 Fictional Road",
  618             "postcode": "4006",
  619             "region": "QLD",
  620             "suburb": "Fortitude Valley"
  621           },
  622           "expectedRevision": 0.0,
  623           "id": "l1-create",
  624           "name": "Fictional Restorers Pty Ltd",
  625           "type": "create-business"
  626         }
  627       ],
  628       "homeBase": {
  629         "areas": [
  630           {
  631             "id": "office",
  632             "label": "Office"
  633           },
  634           {
  635             "id": "dispatch",
  636             "label": "Dispatch"
  637           },
  638           {
  639             "id": "equipment-bay",
  640             "label": "Equipment bay"
  641           },
  642           {
  643             "id": "vehicle-area",
  644             "label": "Vehicle area"
  645           },
  646           {
  647             "id": "drying-storage",
  648             "label": "Drying storage"
  649           }
  650         ]
  651       },
  652       "professionalEvidence": "not-assessed",
  653       "progression": {
  654         "completedScenarios": 0.0,
  655         "reflections": 0.0
  656       },
  657       "revision": 1.0,
  658       "role": "technician",
  659       "scenarioVersion": "capacity-pressure-v1",
  660       "schemaVersion": 1.0,
  661       "source": "simulation",
  662       "stage": "briefing",
  663       "warehouse": {
  664         "availableCapacity": 100.0,
  665         "name": "Fictional training warehouse"
  666       }
  667     },
  668     {
  669       "business": {
  670         "address": {
  671           "country": "AU",
  672           "line1": "12 Fictional Road",
  673           "postcode": "4006",
  674           "region": "QLD",
  675           "suburb": "Fortitude Valley"
  676         },
  677         "currency": "AUD",
  678         "name": "Fictional Restorers Pty Ltd",
  679         "stats": {
  680           "businessCredits": 0.0,
  681           "capability": 0.0,
  682           "industryContribution": 0.0,
  683           "reputation": 0.0
  684         },
  685         "timeZone": "Australia/Brisbane"
  686       },
  687       "consequence": null,
  688       "history": [
  689         {
  690           "address": {
  691             "country": "AU",
  692             "line1": "12 Fictional Road",
  693             "postcode": "4006",
  694             "region": "QLD",
  695             "suburb": "Fortitude Valley"
  696           },
  697           "expectedRevision": 0.0,
  698           "id": "l1-create",
  699           "name": "Fictional Restorers Pty Ltd",
  700           "type": "create-business"
  701         }
  702       ],
  703       "homeBase": {
  704         "areas": [
  705           {
  706             "id": "office",
  707             "label": "Office"
  708           },
  709           {
  710             "id": "dispatch",
  711             "label": "Dispatch"
  712           },
  713           {
  714             "id": "equipment-bay",
  715             "label": "Equipment bay"
  716           },
  717           {
  718             "id": "vehicle-area",
  719             "label": "Vehicle area"
  720           },
  721           {
  722             "id": "drying-storage",
  723             "label": "Drying storage"
  724           }
  725         ]
  726       },
  727       "professionalEvidence": "not-assessed",
  728       "progression": {
  729         "completedScenarios": 0.0,
  730         "reflections": 0.0
  731       },
  732       "revision": 1.0,
  733       "role": "technician",
  734       "scenarioVersion": "capacity-pressure-v1",
  735       "schemaVersion": 1.0,
  736       "source": "simulation",
  737       "stage": "briefing",
  738       "warehouse": {
  739         "availableCapacity": 100.0,
  740         "name": "Fictional training warehouse"
  741       }
  742     },
  743     {
  744       "business": {
  745         "address": {
  746           "country": "AU",
  747           "line1": "12 Fictional Road",
  748           "postcode": "4006",
  749           "region": "QLD",
  750           "suburb": "Fortitude Valley"
  751         },
  752         "currency": "AUD",
  753         "name": "Fictional Restorers Pty Ltd",
  754         "stats": {
  755           "businessCredits": 0.0,
  756           "capability": 0.0,
  757           "industryContribution": 0.0,
  758           "reputation": 0.0
  759         },
  760         "timeZone": "Australia/Brisbane"
  761       },
  762       "consequence": null,
  763       "history": [
  764         {
  765           "address": {
  766             "country": "AU",
  767             "line1": "12 Fictional Road",
  768             "postcode": "4006",
  769             "region": "QLD",
  770             "suburb": "Fortitude Valley"
  771           },
  772           "expectedRevision": 0.0,
  773           "id": "l1-create",
  774           "name": "Fictional Restorers Pty Ltd",
  775           "type": "create-business"
  776         }
  777       ],
  778       "homeBase": {
  779         "areas": [
  780           {
  781             "id": "office",
  782             "label": "Office"
  783           },
  784           {
  785             "id": "dispatch",
  786             "label": "Dispatch"
  787           },
  788           {
  789             "id": "equipment-bay",
  790             "label": "Equipment bay"
  791           },
  792           {
  793             "id": "vehicle-area",
  794             "label": "Vehicle area"
  795           },
  796           {
  797             "id": "drying-storage",
  798             "label": "Drying storage"
  799           }
  800         ]
  801       },
  802       "professionalEvidence": "not-assessed",
  803       "progression": {
  804         "completedScenarios": 0.0,
  805         "reflections": 0.0
  806       },
  807       "revision": 1.0,
  808       "role": "technician",
  809       "scenarioVersion": "capacity-pressure-v1",
  810       "schemaVersion": 1.0,
  811       "source": "simulation",
  812       "stage": "briefing",
  813       "warehouse": {
  814         "availableCapacity": 100.0,
  815         "name": "Fictional training warehouse"
  816       }
  817     },
  818     {
  819       "business": {
  820         "address": {
  821           "country": "AU",
  822           "line1": "12 Fictional Road",
  823           "postcode": "4006",
  824           "region": "QLD",
  825           "suburb": "Fortitude Valley"
  826         },
  827         "currency": "AUD",
  828         "name": "Fictional Restorers Pty Ltd",
  829         "stats": {
  830           "businessCredits": 0.0,
  831           "capability": 0.0,
  832           "industryContribution": 0.0,
  833           "reputation": 0.0
  834         },
  835         "timeZone": "Australia/Brisbane"
  836       },
  837       "consequence": null,
  838       "history": [
  839         {
  840           "address": {
  841             "country": "AU",
  842             "line1": "12 Fictional Road",
  843             "postcode": "4006",
  844             "region": "QLD",
  845             "suburb": "Fortitude Valley"
  846           },
  847           "expectedRevision": 0.0,
  848           "id": "l1-create",
  849           "name": "Fictional Restorers Pty Ltd",
  850           "type": "create-business"
  851         }
  852       ],
  853       "homeBase": {
  854         "areas": [
  855           {
  856             "id": "office",
  857             "label": "Office"
  858           },
  859           {
  860             "id": "dispatch",
  861             "label": "Dispatch"
  862           },
  863           {
  864             "id": "equipment-bay",
  865             "label": "Equipment bay"
  866           },
  867           {
  868             "id": "vehicle-area",
  869             "label": "Vehicle area"
  870           },
  871           {
  872             "id": "drying-storage",
  873             "label": "Drying storage"
  874           }
  875         ]
  876       },
  877       "professionalEvidence": "not-assessed",
  878       "progression": {
  879         "completedScenarios": 0.0,
  880         "reflections": 0.0
  881       },
  882       "revision": 1.0,
  883       "role": "technician",
  884       "scenarioVersion": "capacity-pressure-v1",
  885       "schemaVersion": 1.0,
  886       "source": "simulation",
  887       "stage": "briefing",
  888       "warehouse": {
  889         "availableCapacity": 100.0,
  890         "name": "Fictional training warehouse"
  891       }
  892     }
  893   ]
  894 }
FILE: receipts/R1/l1-home-base.service-evidence.json
    1 {"ok":true,"events":[{"id":"l1-create","expectedRevision":0,"type":"create-business","name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"}}],"audit":[],"attempts":[{"seq":1,"kind":"control","actor":null,"input":"briefing","control":"goto","outcome":"accepted","code":null,"reason":null,"status":200,"state":{"schemaVersion":1,"scenarioVersion":"capacity-pressure-v1","source":"simulation","role":"technician","stage":"briefing","revision":0,"warehouse":{"name":"Fictional training warehouse","availableCapacity":100},"consequence":null,"progression":{"reflections":0,"completedScenarios":0},"professionalEvidence":"not-assessed","business":null,"homeBase":null,"history":[]}},{"seq":2,"kind":"command","actor":"local-test-identity","input":{"address":{"country":"AU","line1":"12 Fictional Road","postcode":"4006","region":"QLD","suburb":"Fortitude Valley"},"expectedRevision":0,"id":"l1-create","name":"Fictional Restorers Pty Ltd","type":"create-business"},"control":null,"outcome":"accepted","code":null,"reason":null,"status":200,"state":{"schemaVersion":1,"scenarioVersion":"capacity-pressure-v1","source":"simulation","role":"technician","stage":"briefing","revision":1,"warehouse":{"name":"Fictional training warehouse","availableCapacity":100},"consequence":null,"progression":{"reflections":0,"completedScenarios":0},"professionalEvidence":"not-assessed","business":{"name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"},"currency":"AUD","timeZone":"Australia/Brisbane","stats":{"reputation":0,"businessCredits":0,"capability":0,"industryContribution":0}},"homeBase":{"areas":[{"id":"office","label":"Office"},{"id":"dispatch","label":"Dispatch"},{"id":"equipment-bay","label":"Equipment bay"},{"id":"vehicle-area","label":"Vehicle area"},{"id":"drying-storage","label":"Drying storage"}]},"history":[{"id":"l1-create","expectedRevision":0,"type":"create-business","name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"}}]}},{"seq":3,"kind":"command","actor":"local-test-identity","input":{"address":{"country":"US","line1":"1 Example Street","postcode":"97477","region":"OR","suburb":"Springfield"},"expectedRevision":1,"id":"l1-abroad","name":"Offshore Restorers","type":"create-business"},"control":null,"outcome":"rejected","code":"invalid-address","reason":"country-outside-au-nz","status":400,"state":{"schemaVersion":1,"scenarioVersion":"capacity-pressure-v1","source":"simulation","role":"technician","stage":"briefing","revision":1,"warehouse":{"name":"Fictional training warehouse","availableCapacity":100},"consequence":null,"progression":{"reflections":0,"completedScenarios":0},"professionalEvidence":"not-assessed","business":{"name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"},"currency":"AUD","timeZone":"Australia/Brisbane","stats":{"reputation":0,"businessCredits":0,"capability":0,"industryContribution":0}},"homeBase":{"areas":[{"id":"office","label":"Office"},{"id":"dispatch","label":"Dispatch"},{"id":"equipment-bay","label":"Equipment bay"},{"id":"vehicle-area","label":"Vehicle area"},{"id":"drying-storage","label":"Drying storage"}]},"history":[{"id":"l1-create","expectedRevision":0,"type":"create-business","name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"}}]}},{"seq":4,"kind":"command","actor":"local-test-identity","input":{"address":{"country":"AU","line1":"3 Fictional Lane","region":"QLD","suburb":"Newmarket"},"expectedRevision":1,"id":"l1-missing","name":"Incomplete Restorers","type":"create-business"},"control":null,"outcome":"rejected","code":"invalid-command","reason":null,"status":400,"state":{"schemaVersion":1,"scenarioVersion":"capacity-pressure-v1","source":"simulation","role":"technician","stage":"briefing","revision":1,"warehouse":{"name":"Fictional training warehouse","availableCapacity":100},"consequence":null,"progression":{"reflections":0,"completedScenarios":0},"professionalEvidence":"not-assessed","business":{"name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"},"currency":"AUD","timeZone":"Australia/Brisbane","stats":{"reputation":0,"businessCredits":0,"capability":0,"industryContribution":0}},"homeBase":{"areas":[{"id":"office","label":"Office"},{"id":"dispatch","label":"Dispatch"},{"id":"equipment-bay","label":"Equipment bay"},{"id":"vehicle-area","label":"Vehicle area"},{"id":"drying-storage","label":"Drying storage"}]},"history":[{"id":"l1-create","expectedRevision":0,"type":"create-business","name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"}}]}},{"seq":5,"kind":"command","actor":"local-test-identity","input":{"address":{"country":"NZ","line1":"9 Fictional Street","postcode":"1011","region":"Auckland","suburb":"Ponsonby"},"expectedRevision":1,"id":"l1-second","name":"Second Restorers","type":"create-business"},"control":null,"outcome":"rejected","code":"invalid-stage","reason":null,"status":409,"state":{"schemaVersion":1,"scenarioVersion":"capacity-pressure-v1","source":"simulation","role":"technician","stage":"briefing","revision":1,"warehouse":{"name":"Fictional training warehouse","availableCapacity":100},"consequence":null,"progression":{"reflections":0,"completedScenarios":0},"professionalEvidence":"not-assessed","business":{"name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"},"currency":"AUD","timeZone":"Australia/Brisbane","stats":{"reputation":0,"businessCredits":0,"capability":0,"industryContribution":0}},"homeBase":{"areas":[{"id":"office","label":"Office"},{"id":"dispatch","label":"Dispatch"},{"id":"equipment-bay","label":"Equipment bay"},{"id":"vehicle-area","label":"Vehicle area"},{"id":"drying-storage","label":"Drying storage"}]},"history":[{"id":"l1-create","expectedRevision":0,"type":"create-business","name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"}}]}}],"state":{"schemaVersion":1,"scenarioVersion":"capacity-pressure-v1","source":"simulation","role":"technician","stage":"briefing","revision":1,"warehouse":{"name":"Fictional training warehouse","availableCapacity":100},"consequence":null,"progression":{"reflections":0,"completedScenarios":0},"professionalEvidence":"not-assessed","business":{"name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"},"currency":"AUD","timeZone":"Australia/Brisbane","stats":{"reputation":0,"businessCredits":0,"capability":0,"industryContribution":0}},"homeBase":{"areas":[{"id":"office","label":"Office"},{"id":"dispatch","label":"Dispatch"},{"id":"equipment-bay","label":"Equipment bay"},{"id":"vehicle-area","label":"Vehicle area"},{"id":"drying-storage","label":"Drying storage"}]},"history":[{"id":"l1-create","expectedRevision":0,"type":"create-business","name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"}}]}}

 succeeded in 971ms:
WARNING: The path :NUL is a reserved Windows system pipe, so it can't be used for creating files.
   at: open_internal (drivers/windows/file_access_windows.cpp:105)
ERROR: Failed to open log file for writing: NUL
   at: rotate_file (core/io/logger.cpp:169)
Godot Engine v4.7.2.stable.official.ed1daf0bf - https://godotengine.org

FAIL: <control: flat colour background>: background is not a sky
control flat colour background: caught
FAIL: <control: procedural sky instead of physical>: sky is not drawn by a PhysicalSkyMaterial
control procedural sky instead of physical: caught
FAIL: <control: flat ambient colour>: ambient light does not come from the sky
control flat ambient colour: caught
FAIL: <control: reflections off>: reflections do not come from the sky
control reflections off: caught
FAIL: <control: linear tone map>: tone map is not filmic
control linear tone map: caught
FAIL: <control: SSAO off>: SSAO is off
control SSAO off: caught
FAIL: <control: SDFGI off>: SDFGI is off
control SDFGI off: caught
FAIL: <control: glow off>: glow is off
control glow off: caught
FAIL: <control: fog off>: fog is off
control fog off: caught
FAIL: <control: fog thick enough to hide the yard>: fog density 0.0500 is not in (0, 0.01]
control fog thick enough to hide the yard: caught
FAIL: <control: sun shadows off>: sun casts no shadows
control sun shadows off: caught
FAIL: <control: hard-edged sun shadows>: sun shadows have a hard edge (angular distance 0)
control hard-edged sun shadows: caught
LOOK AUDIT: PASS
ERROR: Failed to read the root certificate store.
   at: get_system_ca_certificates (platform/windows/os_windows.cpp:2582)

codex
The look audit passed and caught all twelve controls for their named reasons. The frames retain the L1 labels and HUD, with stronger shadows and more visible equipment faces. The benchmark fell from 144.9 to 104.6 fps average, still above the stated thresholds. I’m checking the remaining limits in the evidence and audit coverage.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$reviewPaths=@('"'tools/run_level.py','client/debug/run_executor.gd'); foreach("'$reviewPath in $reviewPaths){ Write-Output "FILE: $reviewPath"; $reviewLine=0; Get-Content -LiteralPath $reviewPath | ForEach-Object { $reviewLine++; '"'{0,5} {1}' -f "'$reviewLine, $_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 457ms:
FILE: tools/run_level.py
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
  400     if r.returncode != 0:
  401         print("client output (tail):", (r.stdout + r.stderr)[-1500:])
  402 
  403     ok_controls = True
  404     if accepted:
  405         tmp = os.path.join(a.out, "control")
  406         shutil.rmtree(tmp, ignore_errors=True)
  407         os.makedirs(tmp)
  408         results = controls(spec, rec, avi, cp_dir, tmp)
  409         summary["controls"] = {label: behaved for label, behaved in results}
  410         for label, behaved in results:
  411             print(("PASS control: " if behaved else "FAIL control: ") + label)
  412             ok_controls &= behaved
  413         shutil.rmtree(tmp, ignore_errors=True)
  414     summary["verdict"] = "PASS" if accepted and ok_controls else "FAIL"
  415     with open(os.path.join(a.out, "level-run.json"), "w", encoding="utf-8") as f:
  416         json.dump(summary, f, indent=2)
  417     print("LEVEL RUN:", summary["verdict"])
  418     return 0 if summary["verdict"] == "PASS" else 1
  419 
  420 
  421 if __name__ == "__main__":
  422     sys.exit(main())
FILE: client/debug/run_executor.gd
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
   23 
   24 
   25 func run(run_file: String, record_path: String) -> void:
   26 	var exit_code := await _run(run_file, record_path)
   27 	get_tree().quit(exit_code)
   28 
   29 
   30 func _run(run_file: String, record_path: String) -> int:
   31 	var text := FileAccess.get_file_as_string(run_file)
   32 	var spec: Variant = JSON.parse_string(text)
   33 	if typeof(spec) != TYPE_DICTIONARY:
   34 		return _fail(record_path, "run file is not a JSON object")
   35 	var console: Node = get_node_or_null("/root/DebugConsole")
   36 	if console == null:
   37 		await get_tree().process_frame
   38 		console = get_node_or_null("/root/DebugConsole")
   39 	if console == null:
   40 		return _fail(record_path, "DebugConsole not present")
   41 	if not await console.is_test_service():
   42 		return _fail(record_path, "service is not the isolated test service")
   43 
   44 	var client := RWServiceClient.new(console.test_service_url)
   45 	add_child(client)
   46 	var setup: Dictionary = spec.get("setup", {})
   47 	var prep: Dictionary = await console.goto_stage(String(setup.get("goto", "briefing")))
   48 	if not prep.ok:
   49 		return _fail(record_path, "setup failed: %s" % JSON.stringify(prep.body))
   50 	await client.refresh()
   51 
   52 	var actions: Array = spec.get("actions", [])
   53 	var assertions: Array = spec.get("assertions", [])
   54 	var checkpoints: Array = spec.get("checkpoints", [])
   55 	var responses: Array = []
   56 	var commands_sent: Array = []
   57 	var states: Array = [client.state.duplicate(true)]
   58 	var checkpoints_hit: Array = []
   59 	var actions_run := 0
   60 	var run_id := String(spec.get("run_id", "run"))
   61 	_checkpoint_dir = load("res://core/boot.gd").user_arg("--rw-checkpoints=")
   62 	var scene := get_tree().current_scene
   63 	if scene != null and scene.has_method("camera_ready"):
   64 		_step("camera_ready start")
   65 		await scene.camera_ready()  # the owner camera's opening move plays before the first command (L1 ACC-1c)
   66 		_step("camera_ready done")
   67 
   68 	await _checkpoint(checkpoints, 0, checkpoints_hit)
   69 	for i in actions.size():
   70 		var action: Dictionary = actions[i]
   71 		var command: Dictionary
   72 		if action.has("raw"):
   73 			command = action.raw
   74 		else:
   75 			var id := "%s-%d" % [run_id, i + 1]
   76 			match String(action.get("type", "")):
   77 				RWTypes.COMMANDTYPE_DECIDE:
   78 					command = RWTypes.decide(id, client.revision(), String(action.get("choice", "")))
   79 				RWTypes.COMMANDTYPE_REFLECT:
   80 					command = RWTypes.reflect(id, client.revision())
   81 				RWTypes.COMMANDTYPE_COMPLETE:
   82 					command = RWTypes.complete(id, client.revision())
   83 				_:
   84 					command = action
   85 		var response: Dictionary = await client.send(command, action.get("actor", null))
   86 		var body: Variant = response.body
   87 		var is_dict := typeof(body) == TYPE_DICTIONARY
   88 		commands_sent.append(command)
   89 		responses.append({
   90 			"status": response.status,
   91 			"code": String(body.get("code", "")) if is_dict else "",
   92 			"reason": String(body.get("reason", "")) if is_dict else "",
   93 			"replayed": bool(body.get("replayed", false)) if is_dict else false,
   94 		})
   95 		await client.refresh()
   96 		states.append(client.state.duplicate(true))
   97 		actions_run += 1
   98 		await _checkpoint(checkpoints, actions_run, checkpoints_hit)
   99 
  100 	var assertions_run := 0
  101 	var assertions_passed := 0
  102 	var results: Array = []
  103 	for a in assertions:
  104 		assertions_run += 1
  105 		var after := int(a.get("after_action", actions_run))
  106 		var actual: Variant = null
  107 		if a.has("path"):
  108 			actual = _dig(states[clampi(after, 0, states.size() - 1)], String(a.path))
  109 		elif a.has("response") and after >= 1 and after <= responses.size():
  110 			actual = responses[after - 1].get(String(a.response))
  111 		var passed := _same(actual, a.get("equals"))
  112 		if passed:
  113 			assertions_passed += 1
  114 		results.append({"assertion": a, "actual": actual, "passed": passed})
  115 
  116 	_record = {
  117 		"run_id": run_id,
  118 		"run_file_sha256": FileAccess.get_sha256(run_file),
  119 		"actions_run": actions_run,
  120 		"assertions_run": assertions_run,
  121 		"assertions_passed": assertions_passed,
  122 		"checkpoints_hit": checkpoints_hit,
  123 		"results": results,
  124 		"commands_sent": commands_sent,
  125 		"responses": responses,
  126 		"states": states,
  127 		"final_state": client.state,
  128 		"godot_version": Engine.get_version_info().string,
  129 		"debug_build": OS.is_debug_build(),
  130 	}
  131 	if not _display.is_empty():
  132 		_record["display"] = _display
  133 	_write(record_path)
  134 	return 0 if assertions_passed == assertions_run else 1
  135 
  136 
  137 func _checkpoint(checkpoints: Array, after: int, hit: Array) -> void:
  138 	for c in checkpoints:
  139 		if int(c.get("after_action", -1)) == after:
  140 			var name := String(c.get("name", ""))
  141 			hit.append(name)
  142 			if _checkpoint_dir != "":
  143 				await _capture(name, String(c.get("camera", "")))
  144 
  145 
  146 ## Film evidence for one checkpoint: camera to the named view, display re-read from the service, frame saved.
  147 func _capture(name: String, view: String) -> void:
  148 	var scene := get_tree().current_scene
  149 	if scene == null:
  150 		return
  151 	_step("capture %s: camera to %s" % [name, view])
  152 	if view != "" and scene.has_method("show_view"):
  153 		await scene.show_view(view)
  154 	_step("capture %s: refresh" % name)
  155 	if scene.has_method("refresh"):
  156 		await scene.refresh()
  157 	if scene.has_method("displayed_state"):
  158 		_display[name] = scene.displayed_state()
  159 	if DisplayServer.get_name() == "headless":
  160 		return
  161 	_step("capture %s: waiting for the frame to draw" % name)
  162 	await RenderingServer.frame_post_draw
  163 	_step("capture %s: frame drawn" % name)
  164 	var img := get_viewport().get_texture().get_image()
  165 	img.save_png(_checkpoint_dir.path_join(name + ".png"))
  166 
  167 
  168 func _dig(state: Variant, path: String) -> Variant:
  169 	var cur: Variant = state
  170 	for part in path.split("."):
  171 		if typeof(cur) != TYPE_DICTIONARY or not (cur as Dictionary).has(part):
  172 			return null
  173 		cur = cur[part]
  174 	return cur
  175 
  176 
  177 func _same(a: Variant, b: Variant) -> bool:
  178 	if (typeof(a) == TYPE_INT or typeof(a) == TYPE_FLOAT) and (typeof(b) == TYPE_INT or typeof(b) == TYPE_FLOAT):
  179 		return float(a) == float(b)
  180 	return typeof(a) == typeof(b) and a == b
  181 
  182 
  183 func _fail(record_path: String, reason: String) -> int:
  184 	_record = {"error": reason, "actions_run": 0, "assertions_run": 0, "assertions_passed": 0, "checkpoints_hit": []}
  185 	_write(record_path)
  186 	push_error(reason)
  187 	return 2
  188 
  189 
  190 func _write(record_path: String) -> void:
  191 	if record_path == "":
  192 		print(JSON.stringify(_record))
  193 		return
  194 	var f := FileAccess.open(record_path, FileAccess.WRITE)
  195 	f.store_string(JSON.stringify(_record, "  "))
  196 	f.close()
  197 
  198 
  199 ## One line per wait in the filmed run, with the engine frame, so a stalled run shows which wait it stopped at in
  200 ## run_level.py's client output (three filmed runs stalled on 11-12 Oct with no record; cause not yet found).
  201 func _step(what: String) -> void:
  202 	print("RUN STEP f=%d %s" % [Engine.get_process_frames(), what])

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-ChildItem -LiteralPath 'receipts/R1' -File | Select-Object Name,Length; git diff --name-only a4ccdd5515e08675b3a911a9e85bdb2f957fbecf HEAD; git diff --name-only 71afd2a HEAD; git diff --exit-code a4ccdd5515e08675b3a911a9e85bdb2f957fbecf HEAD -- client tools docs; "'$reviewLine=0; Get-Content -LiteralPath '"'client/harness/scene_audit.gd' | ForEach-Object { "'$reviewLine++; '"'{0,5} {1}' -f "'$reviewLine,$_ }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 799ms:

receipts/R1/checkpoints/equipment-bay.png
receipts/R1/checkpoints/office.png
receipts/R1/checkpoints/wide.png
receipts/R1/l1-after-r1.json
receipts/R1/l1-home-base.record.json
receipts/R1/l1-home-base.service-evidence.json
receipts/R1/level-run.json
receipts/phase4/bench-selftest.json
receipts/phase4/control/run-harness.json
receipts/phase4/export-check.json
receipts/phase4/phase4-check.json
receipts/phase4/phase4-check.txt
receipts/phase4/run-harness.json
.claude/done/ACTIVE.json
.claude/done/work/w_207b1d16370b/contract.json
.claude/done/work/w_207b1d16370b/lock.json
client/assets/ASSET_LOG.md
client/assets/environment/training_room_env.tres
client/debug/run_executor.gd
client/harness/look_audit.gd
client/harness/look_audit.gd.uid
client/levels/l1_home_base/home_base.gd
docs/HANDOFF.md
docs/checks/R1-REVIEW-PROMPT.md
receipts/L1/round5-codex.md
receipts/R1/checkpoints/equipment-bay.png
receipts/R1/checkpoints/office.png
receipts/R1/checkpoints/wide.png
receipts/R1/l1-after-r1.json
receipts/R1/l1-before-r1.json
receipts/R1/l1-home-base.record.json
receipts/R1/l1-home-base.service-evidence.json
receipts/R1/level-run.json
receipts/phase4/bench-selftest.json
receipts/phase4/control/run-harness.json
receipts/phase4/export-check.json
receipts/phase4/phase4-check.json
receipts/phase4/phase4-check.txt
receipts/phase4/run-harness.json
tools/run_level.py
Name                                 Length
----                                 ------
l1-after-r1.json                       1124
l1-before-r1.json                      1124
l1-home-base.record.json              20725
l1-home-base.service-evidence.json     7679
level-run.json                         1619
round1-codex.md                         372
run.avi                            33793604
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
   14 ##   - every surface carries the audited material for the file's kind (home_base.gd KIND -> MATERIALS), nothing else, and the
   15 ##     attached material equals the file parsed from disk property by property, so a material that merely took over the
   16 ##     audited path (take_over_path) is refused (review L1 round 2, finding 1);
   17 ##   - kit pieces keep metre UVs: every triangle edge is as long in UV space as in metres (review A2 note 3);
   18 ##   - the five area anchors and their labels exist;
   19 ##   - the on-screen triangle total (every placed instance) is under the 150,000 budget. This is the real scene budget the
   20 ##     Phase 5 inventory totals deferred to L1.
   21 ## `--control` plants single defects and fails unless each raises its own named finding.
   22 ## Exit 0 = pass, 1 = a check failed, 2 = could not run.
   23 
   24 const SCENE := "res://levels/l1_home_base/home_base.tscn"
   25 const BUDGET := 150000
   26 const UV_TOL := 0.002
   27 
   28 var fails: Array[String] = []
   29 ## file name -> sha256 of every surface's arrays, loaded from the audited .glb files themselves (the reference).
   30 var _reference := {}
   31 ## material path -> the material parsed from disk, bypassing the resource cache (what the material audit audited).
   32 var _disk := {}
   33 
   34 
   35 func _fail(msg: String) -> void:
   36 	fails.append(msg)
   37 	printerr("FAIL: ", msg)
   38 
   39 
   40 func _init() -> void:
   41 	if not ResourceLoader.exists(SCENE):
   42 		printerr("scene missing: ", SCENE)
   43 		quit(2)
   44 		return
   45 	var scene: RWHomeBase = (load(SCENE) as PackedScene).instantiate()
   46 	_load_reference()
   47 	var world := scene.build_world()
   48 	var triangles := audit(world, "home base")
   49 	print("SCENE AUDIT: %d meshes, %d triangles on screen (budget %d)" % [RWHomeBase._meshes(world, []).size(), triangles, BUDGET])
   50 	world.free()
   51 	if "--control" in OS.get_cmdline_user_args():
   52 		_controls(scene)
   53 	scene.free()
   54 	if fails.is_empty():
   55 		print("SCENE AUDIT: PASS")
   56 		quit(0)
   57 	else:
   58 		print("SCENE AUDIT: FAIL (", fails.size(), " problems)")
   59 		quit(1)
   60 
   61 
   62 ## Audits one built world. Returns the on-screen triangle total.
   63 func audit(world: Node, label: String) -> int:
   64 	var total := 0
   65 	var meshes: Array = RWHomeBase._meshes(world, [])
   66 	if meshes.is_empty():
   67 		_fail("%s: no meshes" % label)
   68 	for node: Node in _visuals(world, []):
   69 		if not (node is MeshInstance3D or node is Label3D):
   70 			_fail("%s: %s renders with %s, which the audit cannot check (only MeshInstance3D and Label3D may render)" % [label, node.get_path() if node.is_inside_tree() else node.name, node.get_class()])
   71 	for mi: MeshInstance3D in meshes:
   72 		var where := "%s: %s" % [label, mi.get_path() if mi.is_inside_tree() else mi.name]
   73 		if mi.mesh == null:
   74 			_fail("%s: no mesh" % where)
   75 			continue
   76 		if mi.material_override != null or mi.material_overlay != null:
   77 			_fail("%s: material_override or material_overlay is set (%s); only the audited surface materials may render" % [where,
   78 				mi.material_override.resource_path if mi.material_override else mi.material_overlay.resource_path])
   79 		var scale := _world_basis(mi, world).get_scale()
   80 		if not scale.is_equal_approx(Vector3.ONE):
   81 			_fail("%s: instance is scaled %s; kit UVs are metres only at scale 1" % [where, scale])
   82 		var src := String(mi.mesh.resource_path).get_slice("::", 0)
   83 		var file := src.get_file()
   84 		if not ((src.begins_with(RWHomeBase.KIT) or src.begins_with(RWHomeBase.EQUIPMENT)) and RWHomeBase.KIND.has(file)):
   85 			_fail("%s: mesh %s is not from the audited kit or equipment files (placeholder?)" % [where, mi.mesh.resource_path])
   86 			continue
   87 		var want: String = RWHomeBase.MATERIALS[RWHomeBase.KIND[file]]
   88 		if mi.mesh.get_surface_count() == 0:
   89 			_fail("%s: %s has no geometry" % [where, file])
   90 			continue
   91 		for s in mi.mesh.get_surface_count():
   92 			var mat := mi.get_surface_override_material(s)
   93 			if mat == null or not RWHomeBase.MATERIALS.values().has(mat.resource_path):
   94 				_fail("%s: %s surface %d material %s is not an audited material" % [where, file, s, mat.resource_path if mat else "<none>"])
   95 			elif mat.resource_path != want:
   96 				_fail("%s: %s surface %d has the wrong material %s, expected %s" % [where, file, s, mat.resource_path, want])
   97 			elif not _same_material(mat, _from_disk(want)):
   98 				_fail("%s: %s surface %d material does not equal the audited material on disk at %s (took over the path?)" % [where, file, s, want])
   99 			var arrays := mi.mesh.surface_get_arrays(s)
  100 			if not (_reference.get(file, []) as Array).has(_arrays_hash(mi.mesh, s)):
  101 				_fail("%s: %s surface %d geometry does not match the audited file (placeholder carrying an audited path?)" % [where, file, s])
  102 			var verts: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
  103 			var idx: PackedInt32Array = arrays[Mesh.ARRAY_INDEX]
  104 			if verts.is_empty():
  105 				_fail("%s: %s surface %d has no vertices" % [where, file, s])
  106 				continue
  107 			total += (idx.size() if not idx.is_empty() else verts.size()) / 3
  108 			if src.begins_with(RWHomeBase.KIT):
  109 				_check_uv(arrays, "%s: %s surface %d" % [where, file, s])
  110 	for id in RWTypes.AREAID_ALL:
  111 		if world.find_child("area_" + id, true, false) == null:
  112 			_fail("%s: area %s missing" % [label, id])
  113 		if world.find_child("label_" + id, true, false) == null:
  114 			_fail("%s: label for area %s missing" % [label, id])
  115 	if total >= BUDGET:
  116 		_fail("%s: %d triangles on screen, budget %d" % [label, total, BUDGET])
  117 	return total
  118 
  119 
  120 ## Metre UVs: for every triangle edge, UV length equals 3D length (box projection along the face's axis keeps lengths).
  121 func _check_uv(arrays: Array, where: String) -> void:
  122 	var verts: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
  123 	var uvs: PackedVector2Array = arrays[Mesh.ARRAY_TEX_UV] if arrays[Mesh.ARRAY_TEX_UV] != null else PackedVector2Array()
  124 	var idx: PackedInt32Array = arrays[Mesh.ARRAY_INDEX]
  125 	if uvs.size() != verts.size():
  126 		_fail("%s: no UVs (%d uv for %d vertices)" % [where, uvs.size(), verts.size()])
  127 		return
  128 	var n := idx.size() if not idx.is_empty() else verts.size()
  129 	for t in range(0, n - 2, 3):
  130 		for e in 3:
  131 			var a := idx[t + e] if not idx.is_empty() else t + e
  132 			var b := idx[t + (e + 1) % 3] if not idx.is_empty() else t + (e + 1) % 3
  133 			var metres := verts[a].distance_to(verts[b])
  134 			var uv := uvs[a].distance_to(uvs[b])
  135 			if absf(metres - uv) > UV_TOL:
  136 				_fail("%s: UV edge %.4f != %.4f m (UVs not in metres)" % [where, uv, metres])
  137 				return
  138 
  139 
  140 ## Loads every audited .glb from disk and records the hash of each surface's arrays.
  141 func _load_reference() -> void:
  142 	for file in RWHomeBase.KIND:
  143 		var dir: String = RWHomeBase.EQUIPMENT if RWHomeBase.KIND[file] == "equipment" else RWHomeBase.KIT
  144 		var hashes: Array = []
  145 		var piece: Node = (load(dir + file) as PackedScene).instantiate()
  146 		for mi: MeshInstance3D in RWHomeBase._meshes(piece, []):
  147 			for s in mi.mesh.get_surface_count():
  148 				hashes.append(_arrays_hash(mi.mesh, s))
  149 		piece.free()
  150 		_reference[file] = hashes
  151 
  152 
  153 ## sha256 of a surface's primitive type and arrays: the same arrays drawn as lines or points are a different surface
  154 ## (review L1 round 3, note 6).
  155 static func _arrays_hash(mesh: Mesh, s: int) -> String:
  156 	var ctx := HashingContext.new()
  157 	ctx.start(HashingContext.HASH_SHA256)
  158 	ctx.update(var_to_bytes([mesh.surface_get_primitive_type(s), mesh.surface_get_arrays(s)]))
  159 	return ctx.finish().hex_encode()
  160 
  161 
  162 ## Every node that draws, whatever its class.
  163 static func _visuals(node: Node, out: Array) -> Array:
  164 	if node is VisualInstance3D:
  165 		out.append(node)
  166 	for child in node.get_children():
  167 		_visuals(child, out)
  168 	return out
  169 
  170 
  171 ## The material as the file on disk defines it, loaded past the cache so a take_over_path forgery cannot answer for it.
  172 func _from_disk(path: String) -> Material:
  173 	if not _disk.has(path):
  174 		_disk[path] = ResourceLoader.load(path, "", ResourceLoader.CACHE_MODE_IGNORE)
  175 	return _disk[path]
  176 
  177 
  178 ## Same class and every stored property equal (resources compared by their path).
  179 static func _same_material(a: Material, b: Material) -> bool:
  180 	if a == null or b == null or a.get_class() != b.get_class():
  181 		return false
  182 	for prop in b.get_property_list():
  183 		var name: String = prop.name
  184 		if not (prop.usage & PROPERTY_USAGE_STORAGE) or name in ["resource_path", "resource_name", "resource_local_to_scene", "resource_scene_unique_id", "script"]:
  185 			continue
  186 		if _comparable(a.get(name)) != _comparable(b.get(name)):
  187 			return false
  188 	return true
  189 
  190 
  191 static func _comparable(v: Variant) -> Variant:
  192 	if v is Resource:
  193 		return (v as Resource).resource_path
  194 	return v
  195 
  196 
  197 ## The instance's basis in world space, the World root included (review L1 round 2, note 11); the root is not in a
  198 ## scene tree, so this walks the parents by hand.
  199 static func _world_basis(node: Node3D, _world: Node) -> Basis:
  200 	var basis := node.transform.basis
  201 	var p := node.get_parent()
  202 	while p != null:
  203 		if p is Node3D:
  204 			basis = (p as Node3D).transform.basis * basis
  205 		p = p.get_parent()
  206 	return basis
  207 
  208 
  209 func _control(label: String, world: Node, needle: String) -> void:
  210 	var before := fails.size()
  211 	audit(world, "<control: %s>" % label)
  212 	var found := false
  213 	for i in range(before, fails.size()):
  214 		if fails[i].contains(needle):
  215 			found = true
  216 	fails.resize(before)
  217 	world.free()
  218 	if found:
  219 		print("control %s: caught" % label)
  220 	else:
  221 		_fail("control not caught: %s (no finding containing '%s')" % [label, needle])
  222 
  223 
  224 func _first(world: Node, file: String) -> MeshInstance3D:
  225 	for mi: MeshInstance3D in RWHomeBase._meshes(world, []):
  226 		if String(mi.mesh.resource_path).get_slice("::", 0).get_file() == file:
  227 			return mi
  228 	return null
  229 
  230 
  231 func _controls(scene: RWHomeBase) -> void:
  232 	var w := scene.build_world()
  233 	var before := fails.size()
  234 	audit(w, "<control: untouched world>")
  235 	if fails.size() != before:
  236 		_fail("control baseline: the untouched world produced findings")
  237 	w.free()
  238 
  239 	w = scene.build_world()
  240 	var cube := MeshInstance3D.new()
  241 	cube.mesh = BoxMesh.new()
  242 	w.add_child(cube)
  243 	_control("placeholder cube", w, "not from the audited kit")
  244 
  245 	# Renderers that are not MeshInstance3D escaped the mesh walk entirely (round 3, finding 1).
  246 	w = scene.build_world()
  247 	w.add_child(CSGBox3D.new())
  248 	_control("CSG box in the world", w, "cannot check")
  249 
  250 	w = scene.build_world()
  251 	var mmi := MultiMeshInstance3D.new()
  252 	var mm := MultiMesh.new()
  253 	mm.transform_format = MultiMesh.TRANSFORM_3D
  254 	mm.mesh = BoxMesh.new()
  255 	mm.instance_count = 1
  256 	mmi.multimesh = mm
  257 	w.add_child(mmi)
  258 	_control("MultiMesh of boxes in the world", w, "cannot check")
  259 
  260 	# The audited floor arrays drawn as lines instead of triangles (round 3, note 6).
  261 	w = scene.build_world()
  262 	var lines := MeshInstance3D.new()
  263 	var lm := ArrayMesh.new()
  264 	lm.add_surface_from_arrays(Mesh.PRIMITIVE_LINES, _first(w, "floor_2x2.glb").mesh.surface_get_arrays(0))
  265 	lm.take_over_path(RWHomeBase.KIT + "floor_2x2.glb::lines")
  266 	lines.mesh = lm
  267 	lines.set_surface_override_material(0, load(RWHomeBase.MATERIALS["floor"]))
  268 	w.add_child(lines)
  269 	_control("audited floor arrays drawn as lines", w, "does not match the audited file")
  270 
  271 	w = scene.build_world()
  272 	var floor := _first(w, "floor_2x2.glb")
  273 	floor.set_surface_override_material(0, load(RWHomeBase.MATERIALS["wall"]))
  274 	_control("floor with the wall material", w, "wrong material")
  275 
  276 	w = scene.build_world()
  277 	_first(w, "wall_2.glb").set_surface_override_material(0, StandardMaterial3D.new())
  278 	_control("unaudited material on a wall", w, "not an audited material")
  279 
  280 	w = scene.build_world()
  281 	_first(w, "corner_post.glb").set_surface_override_material(0, null)
  282 	_control("no material on a post", w, "not an audited material")
  283 
  284 	w = scene.build_world()
  285 	_first(w, "floor_2x2.glb").material_override = StandardMaterial3D.new()
  286 	_control("material_override on a floor", w, "material_override")
  287 
  288 	# A procedural mesh with the floor material and an unused resource path under the audited file (round 1, finding 3).
  289 	w = scene.build_world()
  290 	var forged := MeshInstance3D.new()
  291 	var am := ArrayMesh.new()
  292 	am.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, BoxMesh.new().get_mesh_arrays())
  293 	am.take_over_path(RWHomeBase.KIT + "floor_2x2.glb::forged")
  294 	forged.mesh = am
  295 	forged.set_surface_override_material(0, load(RWHomeBase.MATERIALS["floor"]))
  296 	w.add_child(forged)
  297 	_control("procedural mesh carrying an audited path", w, "does not match the audited file")
  298 
  299 	w = scene.build_world()
  300 	_first(w, "floor_2x2.glb").scale = Vector3(2, 2, 2)
  301 	_control("kit instance scaled by two", w, "is scaled")
  302 
  303 	w = scene.build_world()
  304 	w.scale = Vector3(2, 2, 2)
  305 	_control("World root scaled by two", w, "is scaled")
  306 
  307 	# A ShaderMaterial that takes over the audited floor path (round 2, finding 1). take_over_path replaces the
  308 	# cached material, so the cache entry is reloaded from disk right after, before the next control builds a world.
  309 	w = scene.build_world()
  310 	var real_floor: Material = load(RWHomeBase.MATERIALS["floor"])
  311 	var forged_mat := ShaderMaterial.new()
  312 	forged_mat.take_over_path(RWHomeBase.MATERIALS["floor"])
  313 	_first(w, "floor_2x2.glb").set_surface_override_material(0, forged_mat)
  314 	_control("ShaderMaterial that took over the audited floor path", w, "does not equal the audited material on disk")
  315 	# Give the path back to the original object, so later worlds load the real floor (round 4, note 6), and prove it.
  316 	real_floor.take_over_path(RWHomeBase.MATERIALS["floor"])
  317 	w = scene.build_world()
  318 	var clean_from := fails.size()
  319 	audit(w, "<control aftermath: untouched world after the path takeover>")
  320 	w.free()
  321 	if fails.size() != clean_from:
  322 		_fail("control aftermath: the path takeover leaked into later worlds")
  323 
  324 	w = scene.build_world()
  325 	w.find_child("area_office", true, false).free()
  326 	_control("office anchor removed", w, "area office missing")
  327 
  328 	w = scene.build_world()
  329 	var post := _first(w, "corner_post.glb")
  330 	var empty := ArrayMesh.new()
  331 	empty.take_over_path(post.mesh.resource_path)
  332 	post.mesh = empty
  333 	_control("kit mesh with no geometry", w, "has no geometry")
  334 
  335 	# UV scale regression inside a kit mesh (review A2 note 3): the same arrays with UVs at half scale.
  336 	w = scene.build_world()
  337 	var arrays := _first(w, "wall_2.glb").mesh.surface_get_arrays(0)
  338 	var scaled := PackedVector2Array()
  339 	for uv in arrays[Mesh.ARRAY_TEX_UV]:
  340 		scaled.append(uv * 0.5)
  341 	arrays[Mesh.ARRAY_TEX_UV] = scaled
  342 	var before2 := fails.size()
  343 	_check_uv(arrays, "<control: UVs at half scale>")
  344 	var hit := false
  345 	for i in range(before2, fails.size()):
  346 		if fails[i].contains("not in metres"):
  347 			hit = true
  348 	fails.resize(before2)
  349 	w.free()
  350 	if hit:
  351 		print("control UVs at half scale: caught")
  352 	else:
  353 		_fail("control not caught: UVs at half scale")



exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "& 'C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe' --headless --log-file NUL --path client --script res://harness/film_decode.gd -- 'C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/R1/run.avi' 1920 1080" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-FileHash -LiteralPath 'receipts/R1/run.avi' -Algorithm SHA256; "'$reviewLine=0; Get-Content -LiteralPath '"'docs/HANDOFF.md' -TotalCount 14 | ForEach-Object { "'$reviewLine++; '"'{0,5} {1}' -f "'$reviewLine,$_ }; $reviewLine=0; Get-Content -LiteralPath '"'client/harness/look_audit.gd' | ForEach-Object { "'$reviewLine++; '"'{0,5} {1}' -f "'$reviewLine,$_ }' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$env:PYTHONDONTWRITEBYTECODE='"'1'; @'
import ast, json, pathlib, math
base = pathlib.Path.cwd()
before=json.loads((base/'receipts/R1/l1-before-r1.json').read_text())
after=json.loads((base/'receipts/R1/l1-after-r1.json').read_text())
for field in ['settings','method','scene','scene_verified_running','duration_s','warmup_s','stall_threshold_ms','thresholds_stated_in_advance','service']:
    print('IDENTICAL',field,before[field] == after[field])
print('average drop pct',100*(1-after['avg_fps']/before['avg_fps']))
print('1% low drop pct',100*(1-after['one_percent_low_fps']/before['one_percent_low_fps']))
for label,r in [('before',before),('after',after)]:
    print(label,'frames/measured',r['frames']/r['measured_s'],'avg',r['avg_fps'],'threshold pass',r['avg_fps']>=60 and r['one_percent_low_fps']>=45)
rec=json.loads((base/'receipts/R1/l1-home-base.record.json').read_text())
svc=json.loads((base/'receipts/R1/l1-home-base.service-evidence.json').read_text())
print('record counters',rec['actions_run'],rec['assertions_run'],rec['assertions_passed'],'all assertions pass',all(x['passed'] for x in rec['results']))
print('record keys',list(rec))
print('service attempt summary',[(a['seq'],a['kind'],a['outcome'],a['code'],a['reason']) for a in svc['attempts']])
print('commands exact',rec['commands_sent']==[a['input'] for a in svc['attempts'] if a['kind']=='command'])
print('final state exact',rec['final_state']==svc['state'])
print('state count',len(rec['states']))
for view,idx in [('wide',1),('office',3),('equipment-bay',4)]:
    print(view,'snapshot nav',rec['display'][view]['nav'],'areas',rec['display'][view]['area_labels'],'state matches service',rec['states'][idx]==svc['state'])
'@ | python -B -" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 389ms:
IDENTICAL settings True
IDENTICAL method True
IDENTICAL scene True
IDENTICAL scene_verified_running True
IDENTICAL duration_s True
IDENTICAL warmup_s True
IDENTICAL stall_threshold_ms True
IDENTICAL thresholds_stated_in_advance True
IDENTICAL service True
average drop pct 27.82196755935957
1% low drop pct 33.078007391523634
before frames/measured 144.8866087120232 avg 144.886608712022 threshold pass True
after frames/measured 104.57630343830607 avg 104.576303438307 threshold pass True
record counters 4 30 30 all assertions pass True
record keys ['actions_run', 'assertions_passed', 'assertions_run', 'checkpoints_hit', 'commands_sent', 'debug_build', 'display', 'final_state', 'godot_version', 'responses', 'results', 'run_file_sha256', 'run_id', 'states']
service attempt summary [(1, 'control', 'accepted', None, None), (2, 'command', 'accepted', None, None), (3, 'command', 'rejected', 'invalid-address', 'country-outside-au-nz'), (4, 'command', 'rejected', 'invalid-command', None), (5, 'command', 'rejected', 'invalid-stage', None)]
commands exact True
final state exact True
state count 5
wide snapshot nav ['Home Base', 'Missions', 'Training', 'Business', 'Community', 'Opportunities'] areas {'dispatch': 'Dispatch', 'drying-storage': 'Drying storage', 'equipment-bay': 'Equipment bay', 'office': 'Office', 'vehicle-area': 'Vehicle area'} state matches service True
office snapshot nav ['Home Base', 'Missions', 'Training', 'Business', 'Community', 'Opportunities'] areas {'dispatch': 'Dispatch', 'drying-storage': 'Drying storage', 'equipment-bay': 'Equipment bay', 'office': 'Office', 'vehicle-area': 'Vehicle area'} state matches service True
equipment-bay snapshot nav ['Home Base', 'Missions', 'Training', 'Business', 'Community', 'Opportunities'] areas {'dispatch': 'Dispatch', 'drying-storage': 'Drying storage', 'equipment-bay': 'Equipment bay', 'office': 'Office', 'vehicle-area': 'Vehicle area'} state matches service True

 succeeded in 549ms:

Algorithm       Hash                                                                   Path                            
---------       ----                                                                   ----                            
SHA256          82409290C82ACD0994EFB7C57B08433416DBB063EE799E02667FE446F84CFF4D       C:\Users\Disaster Recovery 4\...
    1 # HANDOFF �?" Restoration World
    2 
    3 ## Session 6: R1 lighting pass (read this first)
    4 
    5 Founder goal in force: growth, expansion and realism (docs/REALISM-GROWTH-PLAN.md). L1 is CLEARED (round 5, below). R1, the first realism step, relights the home base only. Done-gate contract v7 (w_207b1d16370b): the five L1 checks unchanged plus C6, the look audit.
    6 
    7 - Environment: Godot's built-in physical sky (no download), sky ambient and reflections, filmic tone map (exposure 1.3), SSAO, SDFGI, glow, light fog. Sun: warm, energy 1.3, angular distance 0.5 (soft shadows), 60 m shadow distance. home_base.gd now builds both in build_environment() and build_sun(); nothing else in the scene changed.
    8 - client/harness/look_audit.gd (new): checks each setting, twelve controls; on the pre-R1 environment it reports seven failures (exit 1).
    9 - Benchmark before R1, current build, home base scene: 144.9 fps average, 138.2 fps 1 percent low, 0 stalls, worst frame 57.7 ms (two short headless audit runs overlapped the measurement; the average equals the earlier L1 record). After: receipts/R1/l1-after-r1.json.
   10 - Filmed-run stalls: three runs (23:20, 23:32, 00:11) sent the first command and saved no frame. Cause not found; eight capped repeat runs did not stall. The client timeout is now 180 s and the run executor prints RUN STEP lines around every wait.
   11 - Follow-ups found: the camera looks down past the yard into a flat grey void (the physical sky's ground); a ground beyond the yard needs an audited kit tile. The R1 review brief is docs/checks/R1-REVIEW-PROMPT.md.
   12 - L2 exact checks are drafted; they are committed to docs/checks/ separately after the R1 review, for the founder to approve before L2 is built.
   13 
   14 ## Session 5, part 2: L1 built
    1 extends SceneTree
    2 ## Look audit for the L1 home base lighting (R1, docs/REALISM-GROWTH-PLAN.md). Run:
    3 ##   <godot console exe> --headless --path client --script res://harness/look_audit.gd [-- --control]
    4 ## Checks the environment and sun that RWHomeBase.build_environment() and build_sun() give the scene:
    5 ##   - the background is a sky drawn by a PhysicalSkyMaterial (built in; no downloaded file);
    6 ##   - ambient and reflected light come from that sky, not from a flat colour;
    7 ##   - filmic tone map; SSAO, SDFGI and glow on; fog on and light (density above 0, at most MAX_FOG);
    8 ##   - the sun casts shadows with a soft edge (angular distance above 0).
    9 ## This proves the settings, not the look; the filmed checkpoint frames carry the look.
   10 ## `--control` plants one change per setting and fails unless each raises its own named finding.
   11 ## Exit 0 = pass, 1 = a check failed, 2 = could not run.
   12 
   13 const MAX_FOG := 0.01
   14 
   15 var fails: Array[String] = []
   16 
   17 
   18 func _fail(msg: String) -> void:
   19 	fails.append(msg)
   20 	printerr("FAIL: ", msg)
   21 
   22 
   23 func _init() -> void:
   24 	var env_node := RWHomeBase.build_environment()
   25 	var sun := RWHomeBase.build_sun()
   26 	if env_node.environment == null:
   27 		printerr("environment missing: ", RWHomeBase.ENVIRONMENT)
   28 		env_node.free()
   29 		sun.free()
   30 		quit(2)
   31 		return
   32 	audit(env_node.environment, sun, "home base")
   33 	if "--control" in OS.get_cmdline_user_args():
   34 		_controls(env_node.environment, sun)
   35 	env_node.free()
   36 	sun.free()
   37 	if fails.is_empty():
   38 		print("LOOK AUDIT: PASS")
   39 		quit(0)
   40 	else:
   41 		print("LOOK AUDIT: FAIL (", fails.size(), " problems)")
   42 		quit(1)
   43 
   44 
   45 func audit(env: Environment, sun: DirectionalLight3D, label: String) -> void:
   46 	if env.background_mode != Environment.BG_SKY or env.sky == null:
   47 		_fail("%s: background is not a sky" % label)
   48 	elif not env.sky.sky_material is PhysicalSkyMaterial:
   49 		_fail("%s: sky is not drawn by a PhysicalSkyMaterial" % label)
   50 	if env.ambient_light_source != Environment.AMBIENT_SOURCE_SKY:
   51 		_fail("%s: ambient light does not come from the sky" % label)
   52 	if env.reflected_light_source != Environment.REFLECTION_SOURCE_SKY:
   53 		_fail("%s: reflections do not come from the sky" % label)
   54 	if env.tonemap_mode != Environment.TONE_MAPPER_FILMIC:
   55 		_fail("%s: tone map is not filmic" % label)
   56 	if not env.ssao_enabled:
   57 		_fail("%s: SSAO is off" % label)
   58 	if not env.sdfgi_enabled:
   59 		_fail("%s: SDFGI is off" % label)
   60 	if not env.glow_enabled:
   61 		_fail("%s: glow is off" % label)
   62 	if not env.fog_enabled:
   63 		_fail("%s: fog is off" % label)
   64 	elif env.fog_density <= 0.0 or env.fog_density > MAX_FOG:
   65 		_fail("%s: fog density %.4f is not in (0, %.2f]" % [label, env.fog_density, MAX_FOG])
   66 	if not sun.shadow_enabled:
   67 		_fail("%s: sun casts no shadows" % label)
   68 	if sun.light_angular_distance <= 0.0:
   69 		_fail("%s: sun shadows have a hard edge (angular distance 0)" % label)
   70 
   71 
   72 func _controls(base_env: Environment, base_sun: DirectionalLight3D) -> void:
   73 	var before := fails.size()
   74 	audit(base_env, base_sun, "<control baseline>")
   75 	if fails.size() != before:
   76 		_fail("control baseline: the unchanged environment produced findings")
   77 	var cases := [
   78 		["flat colour background", func(e: Environment, _s: DirectionalLight3D) -> void: e.background_mode = Environment.BG_COLOR, "background is not a sky"],
   79 		["procedural sky instead of physical", func(e: Environment, _s: DirectionalLight3D) -> void: e.sky.sky_material = ProceduralSkyMaterial.new(), "PhysicalSkyMaterial"],
   80 		["flat ambient colour", func(e: Environment, _s: DirectionalLight3D) -> void: e.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR, "ambient light"],
   81 		["reflections off", func(e: Environment, _s: DirectionalLight3D) -> void: e.reflected_light_source = Environment.REFLECTION_SOURCE_DISABLED, "reflections"],
   82 		["linear tone map", func(e: Environment, _s: DirectionalLight3D) -> void: e.tonemap_mode = Environment.TONE_MAPPER_LINEAR, "tone map"],
   83 		["SSAO off", func(e: Environment, _s: DirectionalLight3D) -> void: e.ssao_enabled = false, "SSAO is off"],
   84 		["SDFGI off", func(e: Environment, _s: DirectionalLight3D) -> void: e.sdfgi_enabled = false, "SDFGI is off"],
   85 		["glow off", func(e: Environment, _s: DirectionalLight3D) -> void: e.glow_enabled = false, "glow is off"],
   86 		["fog off", func(e: Environment, _s: DirectionalLight3D) -> void: e.fog_enabled = false, "fog is off"],
   87 		["fog thick enough to hide the yard", func(e: Environment, _s: DirectionalLight3D) -> void: e.fog_density = 0.05, "fog density"],
   88 		["sun shadows off", func(_e: Environment, s: DirectionalLight3D) -> void: s.shadow_enabled = false, "no shadows"],
   89 		["hard-edged sun shadows", func(_e: Environment, s: DirectionalLight3D) -> void: s.light_angular_distance = 0.0, "hard edge"],
   90 	]
   91 	for c in cases:
   92 		var env: Environment = base_env.duplicate(true)
   93 		var sun: DirectionalLight3D = base_sun.duplicate()
   94 		(c[1] as Callable).call(env, sun)
   95 		var from := fails.size()
   96 		audit(env, sun, "<control: %s>" % c[0])
   97 		var found := false
   98 		for i in range(from, fails.size()):
   99 			if fails[i].contains(c[2]):
  100 				found = true
  101 		fails.resize(from)
  102 		sun.free()
  103 		if found:
  104 			print("control %s: caught" % c[0])
  105 		else:
  106 			_fail("control not caught: %s (no finding containing '%s')" % [c[0], c[2]])



 succeeded in 3219ms:
WARNING: The path :NUL is a reserved Windows system pipe, so it can't be used for creating files.
   at: open_internal (drivers/windows/file_access_windows.cpp:105)
ERROR: Failed to open log file for writing: NUL
   at: rotate_file (core/io/logger.cpp:169)
Godot Engine v4.7.2.stable.official.ed1daf0bf - https://godotengine.org

{"chunks":281,"decoded":281,"first_bad":null,"min_colours":116}
ERROR: Failed to read the root certificate store.
   at: get_system_ca_certificates (platform/windows/os_windows.cpp:2582)

web search: 
web search: site.docs.godotengine.org ambient_light_sky_contribution 0 ambient_light_color Environment sky
web search: 
web search: https://docs.godotengine.org/en/stable/classes/class_environment.html#class-environment-property-ambient-light-sky-contribution
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$env:PYTHONDONTWRITEBYTECODE='"'1'; @'
import sys, json, pathlib
sys.path.insert(0, str(pathlib.Path.cwd()/'tools'))
import run_level as rl
base=pathlib.Path.cwd()
run=str(base/'client/harness/runs/l1-home-base.json')
record=str(base/'receipts/R1/l1-home-base.record.json')
evidence=str(base/'receipts/R1/l1-home-base.service-evidence.json')
problems=rl.check_completion.check(run,record,evidence,0,attempts_before=0)
print('COMPLETION:', 'PASS' if not problems else problems)
rec=json.loads(pathlib.Path(record).read_text())
spec=json.loads(pathlib.Path(run).read_text())
problems=rl.check_display(spec,rec)
print('DISPLAY:', 'PASS' if not problems else problems)
for cp in spec['checkpoints']:
    p=base/'receipts/R1/checkpoints'/f\"{cp['name']}.png\"
    print('PNG',cp['name'],rl.png_check(str(p)))
print('AVI FRAME COUNTS',rl.avi_frames(str(base/'receipts/R1/run.avi')))
code=(base/'client/harness/look_audit.gd').read_text()
body=code[code.index('func audit('):code.index('func _controls(')]
for prop in ['ambient_light_sky_contribution','ambient_light_color','tonemap_exposure','ssao_intensity','light_energy','directional_shadow_max_distance']:
    print('AUDIT READS',prop,prop in body)
'@ | python -B -" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "& 'C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe' --headless --log-file NUL --path client --script res://harness/material_audit.gd -- --control" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 696ms:
WARNING: The path :NUL is a reserved Windows system pipe, so it can't be used for creating files.
   at: open_internal (drivers/windows/file_access_windows.cpp:105)
ERROR: Failed to open log file for writing: NUL
   at: rotate_file (core/io/logger.cpp:169)
Godot Engine v4.7.2.stable.official.ed1daf0bf - https://godotengine.org

checked res://assets/materials/concrete_floor.tres
checked res://assets/materials/beige_wall.tres
checked res://assets/materials/equipment_paint.tres (untextured)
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
FAIL: <control: untextured material with a texture>: untextured material has a texture in its slot 0
checked <control: untextured material with a texture> (untextured)
control untextured material with a texture: caught
FAIL: <control: normal map Y inverted on import>: normal import process/normal_map_invert_y is true, expected false
control normal map Y inverted on import: caught
FAIL: <control: roughness channel remapped on import>: normal import process/channel_remap/green is 2, expected 1
control roughness channel remapped on import: caught
FAIL: <control: mipmaps off on import>: normal import mipmaps/generate is false, expected true
control mipmaps off on import: caught
MATERIAL AUDIT: PASS (3 materials)
ERROR: Failed to read the root certificate store.
   at: get_system_ca_certificates (platform/windows/os_windows.cpp:2582)

 succeeded in 3832ms:
COMPLETION: PASS
DISPLAY: PASS
PNG wide None
PNG office None
PNG equipment-bay None
AVI FRAME COUNTS (281, 281)
AUDIT READS ambient_light_sky_contribution False
AUDIT READS ambient_light_color False
AUDIT READS tonemap_exposure False
AUDIT READS ssao_intensity False
AUDIT READS light_energy False
AUDIT READS directional_shadow_max_distance False

codex
I found a checker bypass: the audit checks the ambient-light source enum, but not the sky-contribution setting. Godot allows zero sky contribution to use constant ambient color while the enum stays “Sky,” so that case passes the audit by source inspection. The committed configuration passes the existing controls, completion and display checks, and all 281 film frames decode. I’ll report the bypass as blocking and keep the visual and diagnostic limits separate.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$env:PYTHONDONTWRITEBYTECODE='"'1'; @'
import pathlib,json
r=json.loads(pathlib.Path('receipts/R1/l1-home-base.record.json').read_text())
for i,x in enumerate(r['results'],1):
    print(i,json.dumps(x))
print('responses',json.dumps(r['responses']))
print('run identity',r['run_id'],r['run_file_sha256'],r['godot_version'])
'@ | python -B -; git rev-parse HEAD; git status --short" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 416ms:
1 {"actual": null, "assertion": {"after_action": 0.0, "equals": null, "path": "business"}, "passed": true}
2 {"actual": null, "assertion": {"after_action": 0.0, "equals": null, "path": "homeBase"}, "passed": true}
3 {"actual": 200, "assertion": {"after_action": 1.0, "equals": 200.0, "response": "status"}, "passed": true}
4 {"actual": "Fictional Restorers Pty Ltd", "assertion": {"after_action": 1.0, "equals": "Fictional Restorers Pty Ltd", "path": "business.name"}, "passed": true}
5 {"actual": "AU", "assertion": {"after_action": 1.0, "equals": "AU", "path": "business.address.country"}, "passed": true}
6 {"actual": "QLD", "assertion": {"after_action": 1.0, "equals": "QLD", "path": "business.address.region"}, "passed": true}
7 {"actual": "4006", "assertion": {"after_action": 1.0, "equals": "4006", "path": "business.address.postcode"}, "passed": true}
8 {"actual": "AUD", "assertion": {"after_action": 1.0, "equals": "AUD", "path": "business.currency"}, "passed": true}
9 {"actual": "Australia/Brisbane", "assertion": {"after_action": 1.0, "equals": "Australia/Brisbane", "path": "business.timeZone"}, "passed": true}
10 {"actual": 0.0, "assertion": {"after_action": 1.0, "equals": 0.0, "path": "business.stats.reputation"}, "passed": true}
11 {"actual": 0.0, "assertion": {"after_action": 1.0, "equals": 0.0, "path": "business.stats.businessCredits"}, "passed": true}
12 {"actual": 0.0, "assertion": {"after_action": 1.0, "equals": 0.0, "path": "business.stats.capability"}, "passed": true}
13 {"actual": 0.0, "assertion": {"after_action": 1.0, "equals": 0.0, "path": "business.stats.industryContribution"}, "passed": true}
14 {"actual": [{"id": "office", "label": "Office"}, {"id": "dispatch", "label": "Dispatch"}, {"id": "equipment-bay", "label": "Equipment bay"}, {"id": "vehicle-area", "label": "Vehicle area"}, {"id": "drying-storage", "label": "Drying storage"}], "assertion": {"after_action": 1.0, "equals": [{"id": "office", "label": "Office"}, {"id": "dispatch", "label": "Dispatch"}, {"id": "equipment-bay", "label": "Equipment bay"}, {"id": "vehicle-area", "label": "Vehicle area"}, {"id": "drying-storage", "label": "Drying storage"}], "path": "homeBase.areas"}, "passed": true}
15 {"actual": 1.0, "assertion": {"after_action": 1.0, "equals": 1.0, "path": "revision"}, "passed": true}
16 {"actual": "briefing", "assertion": {"after_action": 1.0, "equals": "briefing", "path": "stage"}, "passed": true}
17 {"actual": 400, "assertion": {"after_action": 2.0, "equals": 400.0, "response": "status"}, "passed": true}
18 {"actual": "invalid-address", "assertion": {"after_action": 2.0, "equals": "invalid-address", "response": "code"}, "passed": true}
19 {"actual": "country-outside-au-nz", "assertion": {"after_action": 2.0, "equals": "country-outside-au-nz", "response": "reason"}, "passed": true}
20 {"actual": 1.0, "assertion": {"after_action": 2.0, "equals": 1.0, "path": "revision"}, "passed": true}
21 {"actual": "Fictional Restorers Pty Ltd", "assertion": {"after_action": 2.0, "equals": "Fictional Restorers Pty Ltd", "path": "business.name"}, "passed": true}
22 {"actual": 400, "assertion": {"after_action": 3.0, "equals": 400.0, "response": "status"}, "passed": true}
23 {"actual": "invalid-command", "assertion": {"after_action": 3.0, "equals": "invalid-command", "response": "code"}, "passed": true}
24 {"actual": 1.0, "assertion": {"after_action": 3.0, "equals": 1.0, "path": "revision"}, "passed": true}
25 {"actual": 409, "assertion": {"after_action": 4.0, "equals": 409.0, "response": "status"}, "passed": true}
26 {"actual": "invalid-stage", "assertion": {"after_action": 4.0, "equals": "invalid-stage", "response": "code"}, "passed": true}
27 {"actual": 1.0, "assertion": {"after_action": 4.0, "equals": 1.0, "path": "revision"}, "passed": true}
28 {"actual": "AU", "assertion": {"after_action": 4.0, "equals": "AU", "path": "business.address.country"}, "passed": true}
29 {"actual": "simulation", "assertion": {"after_action": 4.0, "equals": "simulation", "path": "source"}, "passed": true}
30 {"actual": "not-assessed", "assertion": {"after_action": 4.0, "equals": "not-assessed", "path": "professionalEvidence"}, "passed": true}
responses [{"code": "", "reason": "", "replayed": false, "status": 200}, {"code": "invalid-address", "reason": "country-outside-au-nz", "replayed": false, "status": 400}, {"code": "invalid-command", "reason": "", "replayed": false, "status": 400}, {"code": "invalid-stage", "reason": "", "replayed": false, "status": 409}]
run identity l1-home-base 6a48f42e49ba37005e3b613f78d0b1a9d8e344d606cd0a2fbf79e36d43df3781 4.7.2-stable (official)
2fb38cfc00b1bac6844461d665629aa54bc09b65
?? receipts/R1/round1-codex.md

codex
1. **BLOCKING — Flat ambient lighting can pass the look audit.**  
   **Input:** Keep `ambient_light_source = AMBIENT_SOURCE_SKY`, but set `ambient_light_sky_contribution = 0.0` and a nonzero `ambient_light_color`.  
   **Expected:** Reject ambient illumination supplied entirely by constant color.  
   **Actual:** [look_audit.gd:50](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/look_audit.gd:50>) checks only the source enum; neither changed property is inspected, so the audit still passes by source inspection. [Godot documents](https://docs.godotengine.org/en/stable/classes/class_environment.html#class-environment-property-ambient-light-sky-contribution) that zero sky contribution supplies ambient illumination from the constant ambient light. The mutated Godot case was not executed. Require positive sky contribution and add its own control.

2. **NOTE — Wide checkpoint preserves readability but remains visibly artificial.**  
   **Input:** `receipts/R1/checkpoints/wide.png` compared with `receipts/L1/checkpoints/wide.png`.  
   **Expected:** Improved lighting with all five areas, labels and HUD readable.  
   **Actual:** Doorway and interior shadows are stronger; all five labels survive. Their fill is grayer, but outlines remain readable, and the HUD remains clear. The roofless cutaway floats against nearly uniform gray rather than a recognizable sky. Empty areas, repeated floor texture and primitive equipment still make it read as a diagram. This supports incremental lighting improvement, not the photographic expectation in [REALISM-GROWTH-PLAN.md:33](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/REALISM-GROWTH-PLAN.md:33>).

3. **NOTE — Office checkpoint gains depth without a new visibility loss.**  
   **Input:** Corresponding R1 and L1 `office.png` frames, using the unchanged view at [home_base.gd:48](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/levels/l1_home_base/home_base.gd:48>).  
   **Expected:** Stronger lighting without hiding labels or equipment.  
   **Actual:** Wall shadows separate illuminated and shaded floor more clearly. Previously black equipment silhouettes gain visible faces. Shaded areas are darker but distinguishable. Drying storage remains cropped at the right edge in both versions; this is an existing framing limitation.

4. **NOTE — Equipment checkpoint improves prop faces; effect attribution remains limited.**  
   **Input:** Corresponding R1 and L1 `equipment-bay.png` frames, using [home_base.gd:49](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/levels/l1_home_base/home_base.gd:49>).  
   **Expected:** Readable equipment, visible shadows, occlusion and indirect illumination.  
   **Actual:** Yellow air movers remain clear; formerly black props acquire distinct faces and top details. Drying-storage props have low contrast against the darker floor. Dispatch is clipped in both versions. Contact darkening is consistent with AO and brighter prop faces with indirect fill, but these PNGs cannot isolate SSAO or SDFGI. Broad shadow edges still look fairly sharp.

5. **NOTE — Existing controls work, but “each setting” overstates coverage.**  
   **Input:** Run `look_audit.gd --control` on the committed configuration.  
   **Expected:** Clean baseline and twelve defects caught for their own reasons.  
   **Actual:** Exit 0, twelve named defects caught. Flat-background mode, color-source ambient and zero-angular-distance shadows are rejected. The audit uses the same factories the scene adds at [home_base.gd:71](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/levels/l1_home_base/home_base.gd:71>). However, [look_audit.gd:45](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/look_audit.gd:45>) does not check exposure, effect intensities, sun color/energy or shadow distance. Those values can change without a finding; the flat-ambient bypass is finding 1.

6. **NOTE — Scene scope and unchanged L1 checks are supported.**  
   **Input:** Diff against `71afd2a`, current audits and R1 run evidence.  
   **Expected:** Lighting changes preserve geometry, materials, camera, HUD, labels and service rules.  
   **Actual:** Those scene components are unchanged. The service is clean at `b21b932255ce41049cf503cf0b06f58804323dae`. Scene audit passes with 55 meshes, 1,032 triangles and fifteen controls; material audit passes with twelve controls. Completion, display and PNG checks pass: four actions, thirty assertions and three checkpoints. All 281 film frames decode, and the film hash matches [level-run.json:19](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/R1/level-run.json:19>). Filming used `a4ccdd5`; only receipt files changed afterward. The supplied [phase4-check.txt:160](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/phase4-check.txt:160>) records PASS; the full gate was not independently rerun.

7. **NOTE — Performance exceeds both thresholds with disclosed baseline interference.**  
   **Input:** Before/after benchmark receipts.  
   **Expected:** Matching measurement settings and after results above 60 fps average / 45 fps one-percent low.  
   **Actual:** Both record the same adapter, release mode, engine, renderer, resolution, uncapped/vsync-off method, 60-second warm-up and 300-second measurement. Results fall from **144.9 / 138.2** to **104.6 / 92.5 fps**, with zero stalls. Two overlapping baseline audits are disclosed at [HANDOFF.md:9](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/HANDOFF.md:9>). Thresholds pass. The receipts omit exported-build digests, limiting independent binary identification.

8. **NOTE — The shorter timeout preserves acceptance requirements.**  
   **Input:** A filmed client stalls beyond 180 seconds.  
   **Expected:** Stop its process tree and reject an incomplete run.  
   **Actual:** A mocked timeout exercised `taskkill /T /F`, collected termination output and returned failure. [run_level.py:386](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/run_level.py:386>) retains completion, display and film validation. No acceptance requirement is weakened. The stall cause remains explicitly undiscovered.

9. **NOTE — “RUN STEP around every wait” is inaccurate.**  
   **Input:** Stall during the first command send or subsequent refresh.  
   **Expected:** The claimed paired diagnostics identify the wait.  
   **Actual:** [run_executor.gd:85](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/debug/run_executor.gd:85>) and line 95 lack paired logging; service verification and setup waits also lack it. Existing traces cover camera/capture waits. Instrument the remaining waits or narrow the claim at [HANDOFF.md:10](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/HANDOFF.md:10>).

10. **NOTE — Asset provenance is supported; the plan’s sky choice differs.**  
    **Input:** R1 asset diff and [ASSET_LOG.md:10](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/assets/ASSET_LOG.md:10>).  
    **Expected:** Accurate provenance, no spend or unauthorized external activity.  
    **Actual:** R1 uses a handwritten resource and Godot’s built-in physical sky; existing meshes and textures are unchanged. No R1 download, purchase, external asset generation, credential or publishing change appears in the evidence. Run data remains fictional. Provenance is accurate, although “checks every setting” needs narrowing. The built-in sky is documented in the review brief but differs from the Poly Haven HDRI specified at plan line 45. No files were changed during this review.

VERDICT: BLOCKED
REVIEWED-HEAD: 2fb38cfc00b1bac6844461d665629aa54bc09b65
tokens used
107,607
1. **BLOCKING — Flat ambient lighting can pass the look audit.**  
   **Input:** Keep `ambient_light_source = AMBIENT_SOURCE_SKY`, but set `ambient_light_sky_contribution = 0.0` and a nonzero `ambient_light_color`.  
   **Expected:** Reject ambient illumination supplied entirely by constant color.  
   **Actual:** [look_audit.gd:50](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/look_audit.gd:50>) checks only the source enum; neither changed property is inspected, so the audit still passes by source inspection. [Godot documents](https://docs.godotengine.org/en/stable/classes/class_environment.html#class-environment-property-ambient-light-sky-contribution) that zero sky contribution supplies ambient illumination from the constant ambient light. The mutated Godot case was not executed. Require positive sky contribution and add its own control.

2. **NOTE — Wide checkpoint preserves readability but remains visibly artificial.**  
   **Input:** `receipts/R1/checkpoints/wide.png` compared with `receipts/L1/checkpoints/wide.png`.  
   **Expected:** Improved lighting with all five areas, labels and HUD readable.  
   **Actual:** Doorway and interior shadows are stronger; all five labels survive. Their fill is grayer, but outlines remain readable, and the HUD remains clear. The roofless cutaway floats against nearly uniform gray rather than a recognizable sky. Empty areas, repeated floor texture and primitive equipment still make it read as a diagram. This supports incremental lighting improvement, not the photographic expectation in [REALISM-GROWTH-PLAN.md:33](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/REALISM-GROWTH-PLAN.md:33>).

3. **NOTE — Office checkpoint gains depth without a new visibility loss.**  
   **Input:** Corresponding R1 and L1 `office.png` frames, using the unchanged view at [home_base.gd:48](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/levels/l1_home_base/home_base.gd:48>).  
   **Expected:** Stronger lighting without hiding labels or equipment.  
   **Actual:** Wall shadows separate illuminated and shaded floor more clearly. Previously black equipment silhouettes gain visible faces. Shaded areas are darker but distinguishable. Drying storage remains cropped at the right edge in both versions; this is an existing framing limitation.

4. **NOTE — Equipment checkpoint improves prop faces; effect attribution remains limited.**  
   **Input:** Corresponding R1 and L1 `equipment-bay.png` frames, using [home_base.gd:49](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/levels/l1_home_base/home_base.gd:49>).  
   **Expected:** Readable equipment, visible shadows, occlusion and indirect illumination.  
   **Actual:** Yellow air movers remain clear; formerly black props acquire distinct faces and top details. Drying-storage props have low contrast against the darker floor. Dispatch is clipped in both versions. Contact darkening is consistent with AO and brighter prop faces with indirect fill, but these PNGs cannot isolate SSAO or SDFGI. Broad shadow edges still look fairly sharp.

5. **NOTE — Existing controls work, but “each setting” overstates coverage.**  
   **Input:** Run `look_audit.gd --control` on the committed configuration.  
   **Expected:** Clean baseline and twelve defects caught for their own reasons.  
   **Actual:** Exit 0, twelve named defects caught. Flat-background mode, color-source ambient and zero-angular-distance shadows are rejected. The audit uses the same factories the scene adds at [home_base.gd:71](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/levels/l1_home_base/home_base.gd:71>). However, [look_audit.gd:45](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/look_audit.gd:45>) does not check exposure, effect intensities, sun color/energy or shadow distance. Those values can change without a finding; the flat-ambient bypass is finding 1.

6. **NOTE — Scene scope and unchanged L1 checks are supported.**  
   **Input:** Diff against `71afd2a`, current audits and R1 run evidence.  
   **Expected:** Lighting changes preserve geometry, materials, camera, HUD, labels and service rules.  
   **Actual:** Those scene components are unchanged. The service is clean at `b21b932255ce41049cf503cf0b06f58804323dae`. Scene audit passes with 55 meshes, 1,032 triangles and fifteen controls; material audit passes with twelve controls. Completion, display and PNG checks pass: four actions, thirty assertions and three checkpoints. All 281 film frames decode, and the film hash matches [level-run.json:19](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/R1/level-run.json:19>). Filming used `a4ccdd5`; only receipt files changed afterward. The supplied [phase4-check.txt:160](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/phase4-check.txt:160>) records PASS; the full gate was not independently rerun.

7. **NOTE — Performance exceeds both thresholds with disclosed baseline interference.**  
   **Input:** Before/after benchmark receipts.  
   **Expected:** Matching measurement settings and after results above 60 fps average / 45 fps one-percent low.  
   **Actual:** Both record the same adapter, release mode, engine, renderer, resolution, uncapped/vsync-off method, 60-second warm-up and 300-second measurement. Results fall from **144.9 / 138.2** to **104.6 / 92.5 fps**, with zero stalls. Two overlapping baseline audits are disclosed at [HANDOFF.md:9](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/HANDOFF.md:9>). Thresholds pass. The receipts omit exported-build digests, limiting independent binary identification.

8. **NOTE — The shorter timeout preserves acceptance requirements.**  
   **Input:** A filmed client stalls beyond 180 seconds.  
   **Expected:** Stop its process tree and reject an incomplete run.  
   **Actual:** A mocked timeout exercised `taskkill /T /F`, collected termination output and returned failure. [run_level.py:386](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/run_level.py:386>) retains completion, display and film validation. No acceptance requirement is weakened. The stall cause remains explicitly undiscovered.

9. **NOTE — “RUN STEP around every wait” is inaccurate.**  
   **Input:** Stall during the first command send or subsequent refresh.  
   **Expected:** The claimed paired diagnostics identify the wait.  
   **Actual:** [run_executor.gd:85](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/debug/run_executor.gd:85>) and line 95 lack paired logging; service verification and setup waits also lack it. Existing traces cover camera/capture waits. Instrument the remaining waits or narrow the claim at [HANDOFF.md:10](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/HANDOFF.md:10>).

10. **NOTE — Asset provenance is supported; the plan’s sky choice differs.**  
    **Input:** R1 asset diff and [ASSET_LOG.md:10](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/assets/ASSET_LOG.md:10>).  
    **Expected:** Accurate provenance, no spend or unauthorized external activity.  
    **Actual:** R1 uses a handwritten resource and Godot’s built-in physical sky; existing meshes and textures are unchanged. No R1 download, purchase, external asset generation, credential or publishing change appears in the evidence. Run data remains fictional. Provenance is accurate, although “checks every setting” needs narrowing. The built-in sky is documented in the review brief but differs from the Poly Haven HDRI specified at plan line 45. No files were changed during this review.

VERDICT: BLOCKED
REVIEWED-HEAD: 2fb38cfc00b1bac6844461d665629aa54bc09b65

REVIEWED-HEAD: 2fb38cfc00b1bac6844461d665629aa54bc09b65
