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
session id: 01a12b78-b137-76a0-ad0a-814a494e5b33
--------
user
Read docs/checks/R1-REVIEW-PROMPT.md and follow it exactly.
codex
I’ll read the review prompt and follow its scope and verification requirements.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "Get-Content -LiteralPath 'docs/checks/R1-REVIEW-PROMPT.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 791ms:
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
- client/harness/look_audit.gd (new): checks the sky background, sky ambient (the sky must give at least 0.75 of it), sky reflections, filmic tone map, SSAO, SDFGI, glow, light fog and soft sun shadows, and runs thirteen controls. It does not check exposure, effect strengths, sun colour or energy, or shadow distance. On the pre-R1 environment it reports seven failures.
- tools/run_level.py and client/debug/run_executor.gd: three filmed runs stalled on 11-12 October with no record (the client sent the first command and saved no frame; the film kept growing with an unchanged picture). The cause was not found; eight capped repeat runs did not stall. The filmed client now times out after 180 s instead of 600 s, its whole process tree is stopped, and the run executor prints a `RUN STEP` line before and after each wait it makes itself (test-service check, setup, first refresh, each command send, each refresh after a command, the camera move, each checkpoint capture) so a stall shows where it stopped.
- Evidence: receipts/R1/ holds the filmed run on the R1 commit (level-run.json, checkpoints/*.png; the film is hashed, not committed) and the benchmark before (l1-before-r1.json) and after (l1-after-r1.json) on the exported player at 1920x1080, record-only before L22 (PRF-22 thresholds 60 fps average, 45 fps 1 percent low). receipts/L1/checkpoints/*.png are the pre-R1 frames for comparison. The Phase 4 gate (receipts/phase4/) and the done-gate contract v7 (six criteria: the five L1 checks unchanged plus the look audit) ran on this commit.

Round 1 (receipts/R1/round1-codex.md, REVIEWED-HEAD 2fb38cf) was BLOCKED on one finding: the look audit passed a sky ambient source with a zero sky share and a flat ambient colour. The fix requires the sky to give at least 0.75 of the ambient light (look_audit.gd MIN_SKY_AMBIENT) and adds a control for that case. Notes 5 and 9 are addressed by narrowing the audit's coverage claim and by tracing the remaining waits. Confirm each round 1 finding is resolved.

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
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command 'git rev-parse HEAD; git status --short; git diff 71afd2a --stat -- client tools docs' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$roots = @('"'.codex/skills/code-review','.agents/skills/code-review','C:/Users/Disaster Recovery 4/.codex/skills/code-review','C:/Users/Disaster Recovery 4/.agents/skills/code-review'); foreach ("'$p in $roots) { if (Test-Path -LiteralPath "$p/SKILL.md") { Get-Content -LiteralPath "$p/SKILL.md" } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command 'rg --files receipts/R1 receipts/L1/checkpoints receipts/phase4' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 316ms:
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
receipts/L1/checkpoints\wide.png
receipts/L1/checkpoints\office.png
receipts/L1/checkpoints\equipment-bay.png
receipts/R1\round2-codex.md
receipts/R1\round1-codex.md
receipts/R1\level-run.json
receipts/R1\l1-home-base.service-evidence.json
receipts/R1\l1-home-base.record.json
receipts/R1\l1-before-r1.json
receipts/R1\l1-after-r1.json
receipts/R1\checkpoints\wide.png
receipts/R1\checkpoints\office.png
receipts/R1\checkpoints\equipment-bay.png

 succeeded in 417ms:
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

 succeeded in 474ms:
6ce1729d262b35d723e5eba97943029434af812c
?? receipts/R1/round2-codex.md
 client/assets/ASSET_LOG.md                       |   2 +-
 client/assets/environment/training_room_env.tres |  35 +++++--
 client/debug/run_executor.gd                     |  25 ++++-
 client/harness/look_audit.gd                     | 114 +++++++++++++++++++++++
 client/harness/look_audit.gd.uid                 |   1 +
 client/levels/l1_home_base/home_base.gd          |  32 +++++--
 docs/HANDOFF.md                                  |  15 ++-
 docs/checks/R1-REVIEW-PROMPT.md                  |  26 ++++++
 tools/run_level.py                               |   7 +-
 9 files changed, 239 insertions(+), 18 deletions(-)

codex
I’m applying the code-review skill. I’ll compare all three checkpoint pairs and inspect the receipts, with independent review of the lighting checker and stall-handling changes. The current head is `6ce1729d262b35d723e5eba97943029434af812c`; I’ll leave tracked files unchanged.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths=@('"'docs/REALISM-GROWTH-PLAN.md','docs/checks/L1-exact-checks.md','docs/BRIEF.md'); foreach("'$p in $paths){ Write-Output "FILE: $p"; $n=0; Get-Content -LiteralPath $p | ForEach-Object { $n++; '"'{0,4}: {1}' -f "'$n,$_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths=@('"'docs/HANDOFF.md','client/assets/ASSET_LOG.md','receipts/R1/round1-codex.md','receipts/phase4/phase4-check.txt'); foreach("'$p in $paths){ Write-Output "FILE: $p"; $n=0; Get-Content -LiteralPath $p | Select-Object -First 180 | ForEach-Object { $n++; '"'{0,4}: {1}' -f "'$n,$_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command 'git diff 71afd2a -- client tools docs' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 359ms:
diff --git a/client/assets/ASSET_LOG.md b/client/assets/ASSET_LOG.md
index 09cbe93..195fba4 100644
--- a/client/assets/ASSET_LOG.md
+++ b/client/assets/ASSET_LOG.md
@@ -7,7 +7,7 @@ Every asset: source, licence, spend. Brief decision 13: free inference only, no
 | client/assets/kit/*.glb (5 room-kit pieces) | tools/build_room_kit.py, Blender 4.5, primitives | project-owned, no third-party content | kit-manifest.json: triangles, sha256 |
 | client/assets/equipment/*.glb (air mover, dehumidifier, moisture meter) | tools/build_equipment.py, Blender 4.5, primitives | project-owned, no third-party content | equipment-manifest.json: triangles, sha256 |
 | client/assets/theme/hud_theme.tres | written by hand | project-owned | loads as Theme in headless Godot |
-| client/assets/environment/training_room_env.tres | written by hand | project-owned | loads as Environment in headless Godot |
+| client/assets/environment/training_room_env.tres | written by hand; R1 (12 Oct 2026): Godot's built-in PhysicalSkyMaterial sky, sky ambient and reflections, filmic tone map, SSAO, SDFGI, glow, light fog | project-owned; no downloaded sky file (a Poly Haven HDRI still needs the founder's word) | client/harness/look_audit.gd checks the sky, sky ambient share, reflections, tone map, SSAO, SDFGI, glow, fog and soft sun shadows (not exposure, strengths, sun colour or energy, shadow distance), thirteen controls |
 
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
index aa9c154..0076b2f 100644
--- a/client/debug/run_executor.gd
+++ b/client/debug/run_executor.gd
@@ -38,16 +38,23 @@ func _run(run_file: String, record_path: String) -> int:
 		console = get_node_or_null("/root/DebugConsole")
 	if console == null:
 		return _fail(record_path, "DebugConsole not present")
-	if not await console.is_test_service():
+	_step("test service check start")
+	var is_test: bool = await console.is_test_service()
+	_step("test service check done")
+	if not is_test:
 		return _fail(record_path, "service is not the isolated test service")
 
 	var client := RWServiceClient.new(console.test_service_url)
 	add_child(client)
 	var setup: Dictionary = spec.get("setup", {})
+	_step("setup start")
 	var prep: Dictionary = await console.goto_stage(String(setup.get("goto", "briefing")))
+	_step("setup done")
 	if not prep.ok:
 		return _fail(record_path, "setup failed: %s" % JSON.stringify(prep.body))
+	_step("first refresh start")
 	await client.refresh()
+	_step("first refresh done")
 
 	var actions: Array = spec.get("actions", [])
 	var assertions: Array = spec.get("assertions", [])
@@ -61,7 +68,9 @@ func _run(run_file: String, record_path: String) -> int:
 	_checkpoint_dir = load("res://core/boot.gd").user_arg("--rw-checkpoints=")
 	var scene := get_tree().current_scene
 	if scene != null and scene.has_method("camera_ready"):
+		_step("camera_ready start")
 		await scene.camera_ready()  # the owner camera's opening move plays before the first command (L1 ACC-1c)
+		_step("camera_ready done")
 
 	await _checkpoint(checkpoints, 0, checkpoints_hit)
 	for i in actions.size():
@@ -80,7 +89,9 @@ func _run(run_file: String, record_path: String) -> int:
 					command = RWTypes.complete(id, client.revision())
 				_:
 					command = action
+		_step("action %d: send start" % (i + 1))
 		var response: Dictionary = await client.send(command, action.get("actor", null))
+		_step("action %d: send done" % (i + 1))
 		var body: Variant = response.body
 		var is_dict := typeof(body) == TYPE_DICTIONARY
 		commands_sent.append(command)
@@ -90,7 +101,9 @@ func _run(run_file: String, record_path: String) -> int:
 			"reason": String(body.get("reason", "")) if is_dict else "",
 			"replayed": bool(body.get("replayed", false)) if is_dict else false,
 		})
+		_step("action %d: refresh start" % (i + 1))
 		await client.refresh()
+		_step("action %d: refresh done" % (i + 1))
 		states.append(client.state.duplicate(true))
 		actions_run += 1
 		await _checkpoint(checkpoints, actions_run, checkpoints_hit)
@@ -146,15 +159,19 @@ func _capture(name: String, view: String) -> void:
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
 
@@ -188,3 +205,9 @@ func _write(record_path: String) -> void:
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
index 0000000..1ecf10d
--- /dev/null
+++ b/client/harness/look_audit.gd
@@ -0,0 +1,114 @@
+extends SceneTree
+## Look audit for the L1 home base lighting (R1, docs/REALISM-GROWTH-PLAN.md). Run:
+##   <godot console exe> --headless --path client --script res://harness/look_audit.gd [-- --control]
+## Checks the environment and sun that RWHomeBase.build_environment() and build_sun() give the scene:
+##   - the background is a sky drawn by a PhysicalSkyMaterial (built in; no downloaded file);
+##   - ambient and reflected light come from that sky, and the sky gives at least MIN_SKY_AMBIENT of the ambient light;
+##   - filmic tone map; SSAO, SDFGI and glow on; fog on and light (density above 0, at most MAX_FOG);
+##   - the sun casts shadows with a soft edge (angular distance above 0).
+## It does not check exposure, effect strengths, sun colour or energy, or shadow distance; those can change freely.
+## This proves the settings, not the look; the filmed checkpoint frames carry the look.
+## `--control` plants one change per setting and fails unless each raises its own named finding.
+## Exit 0 = pass, 1 = a check failed, 2 = could not run.
+
+const MAX_FOG := 0.01
+## Share of ambient light the sky must give; below it, the constant ambient colour lights the scene flat.
+const MIN_SKY_AMBIENT := 0.75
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
+	elif env.ambient_light_sky_contribution < MIN_SKY_AMBIENT:
+		_fail("%s: sky gives %.2f of the ambient light (below %.2f); the rest is a flat colour" % [label, env.ambient_light_sky_contribution, MIN_SKY_AMBIENT])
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
+		["sky source but zero sky share, flat colour", func(e: Environment, _s: DirectionalLight3D) -> void:
+			e.ambient_light_sky_contribution = 0.0
+			e.ambient_light_color = Color(0.6, 0.6, 0.6), "flat colour"],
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
index 5eaf5d0..28900c4 100644
--- a/docs/HANDOFF.md
+++ b/docs/HANDOFF.md
@@ -1,6 +1,18 @@
 # HANDOFF — Restoration World
 
-## Session 5, part 2: L1 built (read this first)
+## Session 6: R1 lighting pass (read this first)
+
+Founder goal in force: growth, expansion and realism (docs/REALISM-GROWTH-PLAN.md). L1 is CLEARED (round 5, below). R1, the first realism step, relights the home base only. Done-gate contract v7 (w_207b1d16370b): the five L1 checks unchanged plus C6, the look audit.
+
+- Environment: Godot's built-in physical sky (no download), sky ambient and reflections, filmic tone map (exposure 1.3), SSAO, SDFGI, glow, light fog. Sun: warm, energy 1.3, angular distance 0.5 (soft shadows), 60 m shadow distance. home_base.gd now builds both in build_environment() and build_sun(); nothing else in the scene changed.
+- client/harness/look_audit.gd (new): checks the sky background, sky ambient (the sky gives at least 0.75 of it) and sky reflections, filmic tone map, SSAO, SDFGI, glow, light fog, sun shadows with a soft edge; thirteen controls. It does not check exposure, effect strengths, sun colour or energy, or shadow distance. On the pre-R1 environment it reports seven failures (exit 1).
+- Benchmark before R1, current build, home base scene: 144.9 fps average, 138.2 fps 1 percent low, 0 stalls, worst frame 57.7 ms (two short headless audit runs overlapped the measurement; the average equals the earlier L1 record). After: receipts/R1/l1-after-r1.json.
+- Filmed-run stalls: three runs (23:20, 23:32, 00:11) sent the first command and saved no frame. Cause not found; eight capped repeat runs did not stall. The client timeout is now 180 s and the run executor prints a RUN STEP line before and after each wait it makes itself: the test-service check, the setup, the first refresh, each command send, each refresh after a command, the camera move and each checkpoint capture (waits inside those calls are not traced).
+- Cross-vendor review round 1 (receipts/R1/round1-codex.md, REVIEWED-HEAD 2fb38cf): VERDICT BLOCKED, one BLOCKING finding: the look audit checked only the ambient source, so the sky source with a zero sky share and a flat ambient colour passed. Fix: the sky must give at least 0.75 of the ambient light; new control (sky source, share 0, flat colour) caught; with the check removed the control is reported not caught (exit 1). Notes acted on: the audit's coverage claim is narrowed (5), and RUN STEP lines now cover the test-service check, setup, first refresh, each send and each refresh (9). Notes kept as follow-ups: the frame still reads as a diagram (2), drying storage and dispatch are cropped in the close views (3, 4), the benchmark receipts carry no build digest (7), the plan named a Poly Haven HDRI and R1 used the built-in sky (10).
+- Follow-ups found: the camera looks down past the yard into a flat grey void (the physical sky's ground); a ground beyond the yard needs an audited kit tile. The R1 review brief is docs/checks/R1-REVIEW-PROMPT.md.
+- L2 exact checks are drafted; they are committed to docs/checks/ separately after the R1 review, for the founder to approve before L2 is built.
+
+## Session 5, part 2: L1 built
 
 Founder decisions this part: all six Poly Haven texture files OK (recorded per file in textures-manifest.json, commit 98ad4dd) and "go ahead with L1". All local; nothing pushed, merged, published or paid for. The shell was locked out once by a cwd drift into client/; the founder made a temporary junction client\docs -> docs, the shell was moved back to the root and the junction was removed (Python os.rmdir; docs/ intact, 39 files).
 
@@ -20,6 +32,7 @@ L1 (UNI-2953) per docs/checks/L1-exact-checks.md, built and checked:
 - Round 3 fixes (client commit after 2b12e91; service b21b9322): (1) scene_audit.gd fails any VisualInstance3D in the world that is not a MeshInstance3D or a Label3D; controls: a CSGBox3D, a MultiMesh of boxes. Notes fixed too: the geometry hash covers the primitive type (control: the floor arrays drawn as lines); run_level.py walks every frame's JPEG marker segments (lengths must chain; quantisation and Huffman tables; frame header at 1920x1080; a scan with at least 1 KiB of data; end marker; controls: markers around padding, a well-formed JPEG at half resolution; the real film still passes); world-service.ts deep-freezes every attempt entry (test writes to input and state, both throw; shown to fail without the fix); counts and the "every mesh" wording corrected here, in L1-exact-checks and ASSET_LOG. Not changed: address and time-zone coverage (notes 3, 4) stays as the manifest words it, AU or NZ only, per-state zones. Scene audit: 15 controls caught; filmed run: 13 controls; 118 service tests. Round 4 follows.
 - Cross-vendor review round 4 (receipts/L1/round4-codex.md, REVIEWED-HEAD 7b4843f; started by the Phase 4 harness session at the founder's request, committed here): `VERDICT: BLOCKED`, one BLOCKING finding: the film check walked JPEG segments without decoding, so 60 hollow payloads (empty tables, size-only frame header, padding for a scan) passed while a decoder rejects them. Notes: the scene controls after the path-takeover control also reported a floor-material mismatch (6); address validation is format only (3); material equality compares texture paths, not pixels (5); RUL-1 is checked at checkpoints (8). Round 3 finding confirmed resolved; 15 scene controls and 13 run controls pass.
 - Round 4 fixes: (1) client/harness/film_decode.gd decodes every frame chunk with Godot's JPEG decoder and requires 1920x1080 and at least 50 colours on a 64 x 36 sample grid (the L1 film's poorest frame shows 106; a decodable JPEG whose scan is padding shows 5); run_level.py uses it in place of the Python structure walk, failing closed if Godot cannot run; controls: the reviewer's hollow payloads, a decodable JPEG at half resolution, a decodable JPEG with no picture (fifteen run controls in all). (2) scene_audit.gd gives the floor path back to the original material after the takeover control and audits an untouched world to prove nothing leaked. (3) run_level.py stops the whole Godot process tree if the filmed client times out (the WinGet shim had left the engine running after a timeout; two verifies hung at 23:20 and 23:32 on 11 Oct, cause not found, a direct run of the same recipe in the gate environment passed in 43.5 s). Round 5 follows.
+- L1 CLEARED. Cross-vendor review round 5 (receipts/L1/round5-codex.md, REVIEWED-HEAD 71afd2a): `VERDICT: CLEARED FOR USE`, no blocking finding. Evidence bound to that head: filmed run on bfc5bc2 (ACCEPTED, 281 frames all decoded, 15 run controls; only receipt files changed after filming), Phase 4 gate 14/14, donectl verify PASS with C1 to C5 PROVEN, service b21b9322 (118 tests). Notes carried as follow-ups, none blocking: address validation is format only (postcode 0000 accepted; the accented NZ region Manawatū-Whanganui is refused); display snapshots are checked at checkpoints, not every frame; the scene audit hash ignores blend shapes (no bypass shown); png_check does not verify PNG checksums (the receipt PNGs decode); one service test title names time-zone, stat and area tampering but exercises currency and homeBase only. Under the manifest DONE rule L1 now has every item; the founder accepting this receipt closes it. Pushing needs ship.py with a review of the exact commit pushed; HEAD carries receipt and HANDOFF commits after 71afd2a, so pushing HEAD needs a fresh review, or 71afd2a is pushed itself.
 - Founder goal set this part: growth, expansion and realism. Plan written at docs/REALISM-GROWTH-PLAN.md (draft v0.1; free lighting pass first, then L2; decisions D1 to D4 listed there). The `/spm` skill is user-invoked only, so the plan was written as ordinary work.
 
 Open from L1: the dehumidifier prop renders dark from every side (faces likely inside-out in tools/build_equipment.py); left as a follow-up because the equipment files are reviewed Phase 5 artefacts. No vehicle mesh exists; the vehicle area is a labelled slab. Equipment props still have no UVs or textures.
diff --git a/docs/checks/R1-REVIEW-PROMPT.md b/docs/checks/R1-REVIEW-PROMPT.md
new file mode 100644
index 0000000..7027410
--- /dev/null
+++ b/docs/checks/R1-REVIEW-PROMPT.md
@@ -0,0 +1,26 @@
+# R1 review brief (cross-vendor, lighting pass on the L1 home base)
+
+This is a quality-assurance review of a lighting change: does the evidence prove the R1 step of docs/REALISM-GROWTH-PLAN.md, did anything other than the look change, and can the new checker fail?
+
+You are an independent reviewer. L1 "Business profile and home base" was cleared by cross-vendor review round 5 (receipts/L1/round5-codex.md, reviewed head 71afd2a). R1 is the first realism step and changes only how the home base is lit. Two repositories: this one (Godot 4.7.2 client, tools, receipts) and the service worktree D:/ug-wt-rw-service (TypeScript, branch rw/uni-2951-service, commit b21b9322; unchanged by R1). The rule: ONE WORLD STATE, MANY RENDERERS. Rules live only in the service; the Godot client renders.
+
+What changed (compare with 71afd2a: `git diff 71afd2a -- client tools docs`):
+- client/assets/environment/training_room_env.tres: from a flat colour background and constant ambient light to Godot's built-in PhysicalSkyMaterial sky (no downloaded file), ambient and reflected light from the sky, filmic tone map with exposure 1.3, SSAO, SDFGI, glow and light fog (density 0.004).
+- client/levels/l1_home_base/home_base.gd: the environment and sun moved into `build_environment()` and `build_sun()` so the audit checks the same objects the scene uses; the sun gains a warm colour, energy 1.3, angular distance 0.5 (soft shadows) and a 60 m shadow distance. Nothing else in the scene, HUD, meshes, materials or camera changed.
+- client/harness/look_audit.gd (new): checks the sky background, sky ambient (the sky must give at least 0.75 of it), sky reflections, filmic tone map, SSAO, SDFGI, glow, light fog and soft sun shadows, and runs thirteen controls. It does not check exposure, effect strengths, sun colour or energy, or shadow distance. On the pre-R1 environment it reports seven failures.
+- tools/run_level.py and client/debug/run_executor.gd: three filmed runs stalled on 11-12 October with no record (the client sent the first command and saved no frame; the film kept growing with an unchanged picture). The cause was not found; eight capped repeat runs did not stall. The filmed client now times out after 180 s instead of 600 s, its whole process tree is stopped, and the run executor prints a `RUN STEP` line before and after each wait it makes itself (test-service check, setup, first refresh, each command send, each refresh after a command, the camera move, each checkpoint capture) so a stall shows where it stopped.
+- Evidence: receipts/R1/ holds the filmed run on the R1 commit (level-run.json, checkpoints/*.png; the film is hashed, not committed) and the benchmark before (l1-before-r1.json) and after (l1-after-r1.json) on the exported player at 1920x1080, record-only before L22 (PRF-22 thresholds 60 fps average, 45 fps 1 percent low). receipts/L1/checkpoints/*.png are the pre-R1 frames for comparison. The Phase 4 gate (receipts/phase4/) and the done-gate contract v7 (six criteria: the five L1 checks unchanged plus the look audit) ran on this commit.
+
+Round 1 (receipts/R1/round1-codex.md, REVIEWED-HEAD 2fb38cf) was BLOCKED on one finding: the look audit passed a sky ambient source with a zero sky share and a flat ambient colour. The fix requires the sky to give at least 0.75 of the ambient light (look_audit.gd MIN_SKY_AMBIENT) and adds a control for that case. Notes 5 and 9 are addressed by narrowing the audit's coverage claim and by tracing the remaining waits. Confirm each round 1 finding is resolved.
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
 
 

 succeeded in 543ms:
FILE: docs/REALISM-GROWTH-PLAN.md
   1: # Realism, growth and expansion plan (draft v0.1, 11 October 2026)
   2: 
   3: Founder ask (goal set in session 5): growth, expansion, and graphic updates toward realism, so the game becomes
   4: something people want to play and make part of their learning journey.
   5: 
   6: This is a plan, not a build. It changes no level, no rule and no asset. Everything below stays inside the BRIEF:
   7: one world state, many renderers (the service owns every rule); fictional data; included free inference only,
   8: no spend, no metered or rented compute (decision 13); under 150,000 triangles on screen and 2 GB of textures
   9: resident; levels only as the manifest defines them. Where a step needs a founder decision it is marked D-n.
  10: 
  11: ## Where we are (facts from the receipts)
  12: 
  13: - L1 is built and filmed: a textured concrete and beige-wall home base, five labelled areas, seven equipment
  14:   props, HUD with six nav items and four stats, owner camera tilt-and-zoom. Scene budget used: 1,032 of
  15:   150,000 triangles. Frame rate on this PC at 1080p: 144.9 fps average, 0 stalls (record-only).
  16: - Review round 1 returned BLOCKED on checker gaps, not on look. Round 2 is running on eb1b569.
  17: - The equipment props are procedural stand-ins (boxes); the dehumidifier renders dark (faces inside-out).
  18:   No vehicle mesh. No sky, no shadows from a real sky, flat ambient light. This is why the game reads as a
  19:   diagram, not a place.
  20: 
  21: ## What "realism" means here, in plain words
  22: 
  23: A frame should look like a photo of a real Queensland restoration yard on a weekday: sunlight with soft
  24: shadows, a sky, worn concrete, equipment with real proportions and labels, a van, dust in the air, and a HUD
  25: that looks like a business tool. Players should recognise the equipment from their own job.
  26: 
  27: Three things make that happen, in order of effect per hour of work:
  28: 
  29: 1. Light and sky (biggest change, lowest cost). Today: flat colour background, constant ambient. Godot 4.7
  30:    can do, for free, with no new assets: a sun with soft shadows, sky-based ambient light from an HDRI, screen
  31:    space ambient occlusion (corners get dark), SDFGI (light bounces off the walls), glow, a filmic tone map,
  32:    and a touch of fog. One Poly Haven HDRI sky (CC0, same licence as our textures) gives real reflections and
  33:    sky light. Expected result: the same L1 scene looks like a photo instead of a drawing.
  34: 2. Real props (medium cost, biggest recognition win). Replace the box stand-ins with CC0 models (Poly Haven
  35:    has 3D models under the same CC0 terms as its textures) and Blender-built equipment to real dimensions,
  36:    then add decals and labels (brand-free). A van for the vehicle area. Worn-edge and dirt layers on the kit.
  37: 3. Detail and life (ongoing). Signage, pallets, hoses, cables, a whiteboard with the day's jobs from the
  38:    service state, moisture-map boards, weather from the service's time zone (rain in Brisbane at 3 pm).
  39:    Every visible fact must come from the service, so each of these is a renderer of state, never a rule.
  40: 
  41: ## The free path (no decision needed, no spend)
  42: 
  43: | Step | What changes | Evidence that it worked |
  44: |---|---|---|
  45: | R1 Lighting pass on L1 | New Environment: HDRI sky (Poly Haven, CC0), sun shadows, SSAO, SDFGI, filmic tone map, light fog; camera exposure | Same filmed run; checkpoint PNGs re-filmed; benchmark stays over PRF-22 (60 fps avg, 45 fps 1 percent low) |
  46: | R2 Equipment to real scale | Blender-built air mover, dehumidifier, moisture meter at real dimensions, with UVs and the kit material rule; fix the inside-out dehumidifier | check_kit and scene audit pass; triangle count recorded; ASSET_LOG per file |
  47: | R3 Kit wear | Second texture set per surface (edge wear, grime) from Poly Haven; material audit extended to the new slots | material audit controls caught |
  48: | R4 Photo mode | Camera views for the review frames: wide, each area, close-up; already in home_base.gd VIEWS | Frames per view in receipts |
  49: 
  50: ## Steps that need a founder decision
  51: 
  52: - D1 Poly Haven 3D models as an approved source. BRIEF lists Poly Haven for textures and skies only.
  53:   Recommendation: approve, same CC0 licence, logged per file like the textures.
  54: - D2 The seven art quality-bar points. The manifest and blueprint cite them for L18, L19 and L21, but no
  55:   document in this repo lists them. They must be written down before any art is judged. Recommendation:
  56:   draft them from Spec 03 next session and ratify as a manifest wording change (no level change).
  57: - D3 Included free inference for props. Decision 13 allows it; this repo denies the generation MCP servers
  58:   (artlist, higgsfield, minimax) in its settings, so any generated prop would be made outside this repo and
  59:   imported with its licence logged. Recommendation: Blender and CC0 first; generation only for things
  60:   Blender cannot do cheaply (fabric, cluttered shelves), each logged with provider terms.
  61: - D4 Anything paid stays banned (stop condition 1). No decision needed unless the founder wants to change it.
  62: 
  63: ## Growth and expansion: what to build next, in manifest order
  64: 
  65: The manifest is ratified; growth means finishing Tier A (the owner slice, L1 to L8) so there is a game loop
  66: to play, then the levels that make the world bigger.
  67: 
  68: 1. L2 Technician claim (prerequisite L1). The first job: a water-loss site, moisture zones on film, a
  69:    decision card with four options, consequences from the service, return to home base with the change
  70:    visible. This is the moment the game becomes a game.
  71: 2. L3 Workforce and recruitment, L4 baseline and first resource decision, L5 claim management.
  72: 3. L6 Regional map, Queensland: zoom from Australia to Queensland, claims as markers from service state.
  73:    This is the expansion level: it makes the world feel bigger than one yard.
  74: 4. L8 Business coaching session: the first-session loop (business confirmed, warehouse seen, person invited,
  75:    baseline seen, one decision, growth effect, next step) in one sitting, no registration wall.
  76: 5. L14 Growth, finances, succession and branches; L15 Equipment and supplier bay: the business grows on
  77:    screen (second branch, bigger bay).
  78: 6. L21 Art direction pass and L22 Performance: the formal realism gate. R1 to R4 above are done early so
  79:    L21 is a check, not a rebuild.
  80: 
  81: Learning journey: every level already maps to Spec 03 pathways (PLAYER_PATHWAY_MAP.md). Realism serves it
  82: by making the simulated workplace recognisable; the evidence ladder (LEARNED to VERIFIED) and the rule that
  83: simulation never creates professional status do not change.
  84: 
  85: ## Order of work, next sessions
  86: 
  87: 1. Finish L1: round 2 verdict, receipts, HANDOFF. (In progress.)
  88: 2. R1 lighting pass on L1 as its own commit with the full gate, verify and review (it changes tracked
  89:    code, so it binds a new review). Record frame rate before and after.
  90: 3. Write L2 exact checks (docs/checks/L2-exact-checks.md) and show them before building, per the manifest
  91:    rule. Build L2.
  92: 4. R2 equipment at real scale alongside L2 (the claim site needs the same equipment).
  93: 5. D2 quality-bar points drafted for ratification.
  94: 
  95: ## Risks
  96: 
  97: - R-a Realism features cost frame time. SDFGI and SSAO are the expensive ones; PRF-22 (60 fps average,
  98:   45 fps 1 percent low at 1080p medium) is the limit, measured by the existing benchmark, record-only until
  99:   L22. Mitigation: presets (L22) and measure after every pass.
 100: - R-b Look drifts from the rule "nothing shown that the service does not hold". Mitigation: decorative
 101:   detail is allowed; any number, name, state or weather must come from state (NEG-6 already flags a
 102:   decorative region with no operational data).
 103: - R-c Asset provenance. Every file logged in ASSET_LOG with source and licence, md5 against the publisher
 104:   where one exists (the texture check already does this).
FILE: docs/checks/L1-exact-checks.md
   1: # L1 �?" Business profile and home base: exact checks
   2: 
   3: Approved by the founder ("go ahead with L1", 11 October 2026) and built in session 5. Evidence per check is in receipts/L1/ (frames, level-run.json, record, service evidence) and docs/HANDOFF.md; the cross-vendor review brief is checks/L1-REVIEW-PROMPT.md. Nothing here is DONE until the filmed run is ACCEPTED and the review returns CLEARED FOR USE.
   4: 
   5: ## Setup
   6: - Fictional business profile only: name, Australian address, AUD, local time (Australia/Brisbane).
   7: - Test identity only. No real person, no real business.
   8: 
   9: ## Checks
  10: - ACC-1a Create profile. Pass: profile saved with an Australian address; currency AUD; time zone set. Fail: any missing field, or a non-AU/NZ address is accepted.
  11: - ACC-1b Open home base. Pass: office, dispatch, equipment bay, vehicle area and drying storage all visible in the film at the first checkpoint. Fail: any of the five missing or shown as placeholder cubes.
  12: - ACC-1c Owner camera. Pass: a wide shot tilts and zooms to the building within the run. Fail: camera stays fixed or cuts.
  13: - ACC-1d HUD. Pass: six-item top nav (Home Base, Missions, Training, Business, Community, Opportunities) and four-stat header visible. Fail: any item missing or renamed.
  14: - RUL-1 Service owns state. Pass: home base state read from the service matches the client display. Fail: the client shows a value the service does not hold.
  15: - NEG-1 Bad address. Pass: a profile with an address outside both Australia and New Zealand is refused with a reason. Fail: it is accepted.
  16: 
  17: ## Evidence required
  18: - Run recording (run.avi) and checkpoint PNGs at: wide view, office, equipment bay.
  19: - Completion record: actions run = 4, assertions run = all of ACC-1a to NEG-1. Mismatch fails the run.
  20: - Material audit (semantic) on every mesh in the home base. The scene audit allows no renderer other than MeshInstance3D and Label3D (a CSG shape, MultiMesh, particles, sprite or decal fails), so every mesh is every node that draws.
  21: - Performance: record numbers only for L1; pass conditions apply from L22.
  22: - Cross-vendor review of frames and code: no blocking finding.
  23: 
  24: ## Prerequisites
  25: - None. L1 is the first level.
  26: 
  27: ## Blocked until
  28: - Governance gates G1 (enforcer) and G2 (manifest ratified) are approved. See PLAN.md.
FILE: docs/BRIEF.md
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
  35: - Approval of listed GAP rows (gate G3). The LEVEL_MANIFEST.md v0.5 onboarding change is ratified (gate G2).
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

 succeeded in 616ms:
FILE: docs/HANDOFF.md
   1: # HANDOFF �?" Restoration World
   2: 
   3: ## Session 6: R1 lighting pass (read this first)
   4: 
   5: Founder goal in force: growth, expansion and realism (docs/REALISM-GROWTH-PLAN.md). L1 is CLEARED (round 5, below). R1, the first realism step, relights the home base only. Done-gate contract v7 (w_207b1d16370b): the five L1 checks unchanged plus C6, the look audit.
   6: 
   7: - Environment: Godot's built-in physical sky (no download), sky ambient and reflections, filmic tone map (exposure 1.3), SSAO, SDFGI, glow, light fog. Sun: warm, energy 1.3, angular distance 0.5 (soft shadows), 60 m shadow distance. home_base.gd now builds both in build_environment() and build_sun(); nothing else in the scene changed.
   8: - client/harness/look_audit.gd (new): checks the sky background, sky ambient (the sky gives at least 0.75 of it) and sky reflections, filmic tone map, SSAO, SDFGI, glow, light fog, sun shadows with a soft edge; thirteen controls. It does not check exposure, effect strengths, sun colour or energy, or shadow distance. On the pre-R1 environment it reports seven failures (exit 1).
   9: - Benchmark before R1, current build, home base scene: 144.9 fps average, 138.2 fps 1 percent low, 0 stalls, worst frame 57.7 ms (two short headless audit runs overlapped the measurement; the average equals the earlier L1 record). After: receipts/R1/l1-after-r1.json.
  10: - Filmed-run stalls: three runs (23:20, 23:32, 00:11) sent the first command and saved no frame. Cause not found; eight capped repeat runs did not stall. The client timeout is now 180 s and the run executor prints a RUN STEP line before and after each wait it makes itself: the test-service check, the setup, the first refresh, each command send, each refresh after a command, the camera move and each checkpoint capture (waits inside those calls are not traced).
  11: - Cross-vendor review round 1 (receipts/R1/round1-codex.md, REVIEWED-HEAD 2fb38cf): VERDICT BLOCKED, one BLOCKING finding: the look audit checked only the ambient source, so the sky source with a zero sky share and a flat ambient colour passed. Fix: the sky must give at least 0.75 of the ambient light; new control (sky source, share 0, flat colour) caught; with the check removed the control is reported not caught (exit 1). Notes acted on: the audit's coverage claim is narrowed (5), and RUN STEP lines now cover the test-service check, setup, first refresh, each send and each refresh (9). Notes kept as follow-ups: the frame still reads as a diagram (2), drying storage and dispatch are cropped in the close views (3, 4), the benchmark receipts carry no build digest (7), the plan named a Poly Haven HDRI and R1 used the built-in sky (10).
  12: - Follow-ups found: the camera looks down past the yard into a flat grey void (the physical sky's ground); a ground beyond the yard needs an audited kit tile. The R1 review brief is docs/checks/R1-REVIEW-PROMPT.md.
  13: - L2 exact checks are drafted; they are committed to docs/checks/ separately after the R1 review, for the founder to approve before L2 is built.
  14: 
  15: ## Session 5, part 2: L1 built
  16: 
  17: Founder decisions this part: all six Poly Haven texture files OK (recorded per file in textures-manifest.json, commit 98ad4dd) and "go ahead with L1". All local; nothing pushed, merged, published or paid for. The shell was locked out once by a cwd drift into client/; the founder made a temporary junction client\docs -> docs, the shell was moved back to the root and the junction was removed (Python os.rmdir; docs/ intact, 39 files).
  18: 
  19: L1 (UNI-2953) per docs/checks/L1-exact-checks.md, built and checked:
  20: - Service (worktree D:/ug-wt-rw-service, branch rw/uni-2951-service, commit b21b9322 on top of 29974287, 36e1e6d7, 1d982737 and 8deff5f5): `create-business` command (exact key set; address line1/suburb/region/postcode/country). The service owns the address rule: country AU or NZ, region an AU state/territory code or an NZ region name, postcode four digits; a refused address returns `invalid-address` with a reason (`country-outside-au-nz`, `region-unknown`, `postcode-invalid`), HTTP 400, and the attempt log now carries that reason. Currency (AUD/NZD), time zone (per AU state; Pacific/Auckland), four separate zero stats (Reputation, Business Credits, Capability, Industry Contribution) and the five home-base areas are set by the service; a client-supplied currency, stat or area is an invalid command; one business only; the address check runs before the "already exists" check. The command needs the `owner` role; the single local test identity holds `technician` and `owner`. Schema v1 extended (business, homeBase, Country, Currency, AreaId, AddressReason); rw_types.gd regenerated (gains `create_business`). check.cmd: 118 vitest tests and strict tsc pass, exit 0 (106 at 1d982737; rounds 1 to 3 added the region regression, enum reachability, frozen-event and frozen-attempt cases).
  21: - Client: client/levels/l1_home_base/home_base.gd (main scene; the Phase 4 placeholder client/main was removed) builds the home base from the kit: 18 floor slabs, 21 walls (6 with doors), 9 posts, 7 equipment props with a new untextured material client/assets/materials/equipment_paint.tres; five areas (office, dispatch, equipment bay, drying storage; vehicle area is an open slab) labelled from the service's homeBase.areas; owner camera tilts and zooms from a wide start to the wide shot over 3 s; client/ui/hud.gd shows the six-item nav, the four-stat header and a service panel, every value from the service state ("-" when the service holds none); `displayed_state()` returns what is on screen. 8 gdUnit tests pass (three new: create_business wire shape; HUD shows only service values; HUD snapshot reads the labels, not a cache).
  22: - Filmed run: client/harness/runs/l1-home-base.json, four raw commands (valid AU profile accepted; US address refused `invalid-address`/`country-outside-au-nz`; profile missing its postcode refused `invalid-command`; second NZ profile refused `invalid-stage`), 30 assertions, checkpoints wide (after action 1), office (after 3), equipment-bay (after 4). tools/run_level.py (new) films with Movie Maker at 30 fps 1920x1080, saves a frame per checkpoint after moving the camera to that view, accepts the record with check_completion against the service attempt log, compares the display snapshot at each checkpoint with the recorded service state (RUL-1), checks the film (declared frames must equal frame chunks present) and the frames (resolution, not blank), and runs fifteen controls. Result: ACCEPTED, 30/30, 281 frames, LEVEL RUN: PASS (receipts/L1/level-run.json, record, service evidence, checkpoints/*.png). run.avi (size and sha256 recorded in level-run.json for the current film) stays on disk and is gitignored.
  23: - Audits: client/harness/scene_audit.gd (new): nothing draws except MeshInstance3D and Label3D nodes (a CSG shape, MultiMesh, particles, sprite or decal fails); every mesh is from an audited kit/equipment .glb (a primitive is a placeholder), has geometry, carries the audited material for its kind, metre UVs (every triangle edge as long in UV as in metres), five area anchors and labels, on-screen triangles under 150,000. Result: 55 meshes, 1,032 triangles, PASS, 15 controls caught. material_audit.gd now also checks normal_scale = 1 and the untextured material: PASS, 3 materials, 12 controls caught. These close review A2 notes 3, 4, 5 and 6.
  24: - Phase 4 gate: 14/14 PASS including 6 controls (receipts/phase4/, re-run after the round 1 fixes; the receipts name the client commit they were run on).
  25: - Performance: tools/bench.py on the exported player with the home base scene, record-only (receipts/L1/l1-bench.json; numbers vary with desktop load). A defect found on the way: with a relative `--out` (as `--out receipts/L1`) the release player ran the whole measurement and then crashed with exit 3221225477 (0xC0000005) writing its report, 5 runs of 5; with an absolute path it passed 5 of 5. Cause: FileAccess.open fails on a relative OS path in the exported player and the report was written through the null handle. Fix: bench.py makes the path absolute, benchmark.gd refuses a relative path and checks the file handle (exit 4 with an error on stderr instead of a crash); the player was re-exported and the gate re-run; control: the new player given a relative path exits 4 with no file and no crash. Official run with the live service: 43,479 frames, 144.9 avg fps, 141.5 one-percent-low fps, 0 stalls (receipts/L1/l1-bench.json). An earlier guess (an HTTP read in flight during the scene swap, in client/core/http_json.gd) was reverted: it did not change the outcome.
  26: - Done-gate contract w_bf94c672e16a (v6, supersedes v5 w_53cfabe1dcef; 5 criteria: service checks via tools/service_check.py, types current, material audit, scene audit, filmed run). v5 could never pass: donectl runs recipes with a System32-only PATH and no APPDATA, so node, godot_console, the version-control binary and the per-user Pillow were all invisible (C1, C2, C5 failed at 35d62ef and 76b03c4). Fixed in 76b03c4 (frame check reads PNGs with the standard library) and a523837 (tools fall back to the WinGet link under USERPROFILE and the standard Node and Git install directories). verify at a523837: C1..C5 all exit 0 (logs under ~/.cache/donectl/w_bf94c672e16a/). The gate state file .claude/done/work/*/state.json is now untracked (verify rewrites it, which dirtied the tree); the result for the final commit is re-run there.
  27: - Cross-vendor review round 1 (receipts/L1/round1-codex.md, REVIEWED-HEAD 7814ce6): `VERDICT: BLOCKED`, six BLOCKING findings: (1) AU region membership used `in` on a plain object, so `toString`/`constructor`/`__proto__` pass as regions, the service commits revision 1 and then throws with no attempt logged (scenario.ts:142, world-service.ts:171); (2) scene audit ignores `material_override` (scene_audit.gd:69); (3) a procedural ArrayMesh given an audited resource path passes as kit (scene_audit.gd:59); (4) HUD `displayed()` returns the cached `_shown`, not the label text (hud.gd:73/89); (5) schema parity tests check AU/AUD membership, not the complete reachable sets (schema.test.ts:66); (6) level-run.json names client 98ad4dd (dirty tree at filming), not the reviewed code (BRIEF.md:59). Notes (not blocking): address check is format only; film checker does not decode frame payloads; instance scale escapes the UV check; world-service.test.ts:339 compares two JSON copies; material audit checks three texture slots while ASSET_LOG says every slot; ASSET_LOG still said texture approval pending. Round 2 follows the fixes.
  28: - Round 1 fixes (client commit after dfafee6; service 36e1e6d7): (1) addressReason uses Object.hasOwn; regression cases for toString/constructor/__proto__/hasOwnProperty/valueOf in scenario.test.ts and world-service.test.ts (refused region-unknown, logged 400, nothing committed; they fail with the old check). (2) scene_audit.gd fails any instance with material_override or material_overlay; control: material_override on a floor. (3) scene_audit.gd loads every audited .glb from disk, hashes each surface's arrays and requires every placed surface to match one of its file's hashes; control: a BoxMesh ArrayMesh given the path floor_2x2.glb::forged and the floor material. (4) hud.gd displayed() reads the nav buttons, stat labels and the service-panel value labels back from the controls (the service panel is now a two-column grid of labels); gdUnit test test_hud_displayed_reads_the_labels_not_a_cache edits a label behind the HUD's back and expects the snapshot to follow it; 8/8 tests pass. (5) schema.test.ts compares the complete Country and Currency sets produced by the AU and NZ paths with the enums. (6) run_level.py records client_tree_clean and service_tree_clean (porcelain status, receipts and .claude/done excluded) beside the commit hashes, and receipts/L1 is re-filmed on committed code so level-run.json names the reviewed client commit with a clean tree. Notes fixed too: film frame chunks must carry JPEG images (control: sixty empty chunks); instance scale is a scene-audit finding (control: floor scaled by two); the untextured material check covers every texture slot; world-service.test.ts:339 compares with the original attempts; ASSET_LOG records the founder's texture OK. Scene audit: 55 meshes, 1,032 triangles, 10 controls caught; material audit 12 controls caught. Not re-done: receipts/L1/l1-bench.json (record-only) was recorded on the pre-round-1 player build; the Phase 4 gate re-exports the player and records its own benchmark.
  29: - Cross-vendor review round 2 (receipts/L1/round2-codex.md, REVIEWED-HEAD eb1b569): `VERDICT: BLOCKED`, two BLOCKING findings: (1) the scene audit accepts a material by its resource path, so a ShaderMaterial that takes over the canonical floor path passes (scene_audit.gd:82); it must compare the attached material with the one on disk. (2) schema parity has no whole-set reachability test for CommandType, Choice and ServiceMode (schema.test.ts:21). Notes: film check accepts JPEG markers with no image between them; accepted events are mutable in process through service.events (scenario.ts:103); the scale check skips the World root (scene_audit.gd:149); HANDOFF counts in the first bullets were stale (now corrected). All six round 1 findings were confirmed resolved: 55 meshes, 1,032 triangles, 10 scene controls and 12 material controls caught; 4 actions, 30 assertions, 10 run controls; 281 frames decode; the film hash matches. Round 3 follows the fixes.
  30: - Round 2 fixes (client commit after e54b929; service 29974287): (1) scene_audit.gd loads each audited material from disk past the resource cache (CACHE_MODE_IGNORE) and requires the attached material to equal it property by property, resources compared by path; control: a ShaderMaterial that takes over the floor path, caught. (2) schema.test.ts proves CommandType, Choice and ServiceMode are exactly the accepted sets (an extra enum value fails). Notes: frame chunks must hold a JPEG with a frame header and a scan, at least 1 KiB (control: bare markers, caught); the scale check includes the World root (control: root scaled by two, caught); accepted events are frozen through their address (tests assert the TypeError). Scene audit: 12 controls caught; filmed run: 11 controls.
  31: - Cross-vendor review round 3 (receipts/L1/round3-codex.md, REVIEWED-HEAD 95fbc62): `VERDICT: BLOCKED`, one BLOCKING finding: a CSGBox3D or a MultiMeshInstance3D added to the world is never collected (home_base.gd _meshes gathers MeshInstance3D only), so it escapes every check and the triangle count. Notes: the film checker accepted JPEG markers with padding between them (12); attempt entries were frozen one level deep (13); HANDOFF first bullets still said ten run controls and seven scene controls, and "every mesh" was too broad (14); the geometry hash ignored the primitive type and nested resources compare by path (6); the address and time-zone rules cover AU states and NZ regions, not Broken Hill or the Chatham Islands (3, 4; the L1 fixture is Brisbane, no change). All round 2 findings confirmed resolved; 117/117 service tests; all 281 frames decoded independently.
  32: - Round 3 fixes (client commit after 2b12e91; service b21b9322): (1) scene_audit.gd fails any VisualInstance3D in the world that is not a MeshInstance3D or a Label3D; controls: a CSGBox3D, a MultiMesh of boxes. Notes fixed too: the geometry hash covers the primitive type (control: the floor arrays drawn as lines); run_level.py walks every frame's JPEG marker segments (lengths must chain; quantisation and Huffman tables; frame header at 1920x1080; a scan with at least 1 KiB of data; end marker; controls: markers around padding, a well-formed JPEG at half resolution; the real film still passes); world-service.ts deep-freezes every attempt entry (test writes to input and state, both throw; shown to fail without the fix); counts and the "every mesh" wording corrected here, in L1-exact-checks and ASSET_LOG. Not changed: address and time-zone coverage (notes 3, 4) stays as the manifest words it, AU or NZ only, per-state zones. Scene audit: 15 controls caught; filmed run: 13 controls; 118 service tests. Round 4 follows.
  33: - Cross-vendor review round 4 (receipts/L1/round4-codex.md, REVIEWED-HEAD 7b4843f; started by the Phase 4 harness session at the founder's request, committed here): `VERDICT: BLOCKED`, one BLOCKING finding: the film check walked JPEG segments without decoding, so 60 hollow payloads (empty tables, size-only frame header, padding for a scan) passed while a decoder rejects them. Notes: the scene controls after the path-takeover control also reported a floor-material mismatch (6); address validation is format only (3); material equality compares texture paths, not pixels (5); RUL-1 is checked at checkpoints (8). Round 3 finding confirmed resolved; 15 scene controls and 13 run controls pass.
  34: - Round 4 fixes: (1) client/harness/film_decode.gd decodes every frame chunk with Godot's JPEG decoder and requires 1920x1080 and at least 50 colours on a 64 x 36 sample grid (the L1 film's poorest frame shows 106; a decodable JPEG whose scan is padding shows 5); run_level.py uses it in place of the Python structure walk, failing closed if Godot cannot run; controls: the reviewer's hollow payloads, a decodable JPEG at half resolution, a decodable JPEG with no picture (fifteen run controls in all). (2) scene_audit.gd gives the floor path back to the original material after the takeover control and audits an untouched world to prove nothing leaked. (3) run_level.py stops the whole Godot process tree if the filmed client times out (the WinGet shim had left the engine running after a timeout; two verifies hung at 23:20 and 23:32 on 11 Oct, cause not found, a direct run of the same recipe in the gate environment passed in 43.5 s). Round 5 follows.
  35: - L1 CLEARED. Cross-vendor review round 5 (receipts/L1/round5-codex.md, REVIEWED-HEAD 71afd2a): `VERDICT: CLEARED FOR USE`, no blocking finding. Evidence bound to that head: filmed run on bfc5bc2 (ACCEPTED, 281 frames all decoded, 15 run controls; only receipt files changed after filming), Phase 4 gate 14/14, donectl verify PASS with C1 to C5 PROVEN, service b21b9322 (118 tests). Notes carried as follow-ups, none blocking: address validation is format only (postcode 0000 accepted; the accented NZ region Manawat��-Whanganui is refused); display snapshots are checked at checkpoints, not every frame; the scene audit hash ignores blend shapes (no bypass shown); png_check does not verify PNG checksums (the receipt PNGs decode); one service test title names time-zone, stat and area tampering but exercises currency and homeBase only. Under the manifest DONE rule L1 now has every item; the founder accepting this receipt closes it. Pushing needs ship.py with a review of the exact commit pushed; HEAD carries receipt and HANDOFF commits after 71afd2a, so pushing HEAD needs a fresh review, or 71afd2a is pushed itself.
  36: - Founder goal set this part: growth, expansion and realism. Plan written at docs/REALISM-GROWTH-PLAN.md (draft v0.1; free lighting pass first, then L2; decisions D1 to D4 listed there). The `/spm` skill is user-invoked only, so the plan was written as ordinary work.
  37: 
  38: Open from L1: the dehumidifier prop renders dark from every side (faces likely inside-out in tools/build_equipment.py); left as a follow-up because the equipment files are reviewed Phase 5 artefacts. No vehicle mesh exists; the vehicle area is a labelled slab. Equipment props still have no UVs or textures.
  39: 
  40: Founder decisions open: sending commits to the remote (unchanged from Session 4; a review binds to the exact commit, and the service branch now carries 1d982737, 36e1e6d7, 29974287 and b21b9322 unpushed). Next: L2 (technician claim) and L3 (workforce) both list L1 as their only prerequisite; write their exact checks and show them before building.
  41: 
  42: ---
  43: 
  44: ## Session 5 update
  45: 
  46: Phase 5 (UNI-2952) continued, textures step. All local; nothing pushed, merged, published or paid for.
  47: 
  48: Found at start: six Poly Haven jpg files already in client/assets/textures (written 11 Oct 19:11-19:12, no log entry, no founder OK recorded, not committed), and receipts/roundP12-codex.md uncommitted: review P12 returned `VERDICT: CLEARED FOR USE`, REVIEWED-HEAD 1b193f6 (Phase 5 start commit; Phase 4 harness re-checked, no blocker, notes unchanged). Also .claude/settings.json.bak-20261011, an untracked backup of the hook settings whose only difference is `${CLAUDE_PROJECT_DIR}/` in front of the two hook script paths; the tracked settings.json is unchanged. Left in place.
  49: 
  50: Done this session, commit 61562b5 (done-gate contract w_414f5155ae49 v3, 3 criteria, `donectl verify` PASS bound to 61562b5: C1 check_textures, C2 check_kit, C3 material_audit with control, all exit 0; v1/v2 were superseded only to fix the Godot executable path in the C3 recipe, since cmd.exe does not resolve the WinGet link; two local-only lines were added to .git/info/exclude for the settings backup and the Godot log folder a headless run creates under client/Godot/):
  51: - Provenance: each texture's md5 equals the md5 Poly Haven publishes (api.polyhaven.com/files), licence CC0 1.0, 2,911,397 bytes total. Logged per file in client/assets/textures/textures-manifest.json and ASSET_LOG.md. Checker tools/check_textures.py re-fetches the publisher md5 live; a network failure is UNPROVEN (exit 2), never a pass. Control: a stray file in the folder makes it FAIL.
  52: - Kit rebuilt with UVs in world metres (tools/build_room_kit.py `uv_metres`); tools/check_kit.py checks TEXCOORD_0, sha256 vs manifest, triangle budget. Control: the previous .glb files have no TEXCOORD_0.
  53: - Two ORMMaterial3D materials (concrete_floor, beige_wall), audited in headless Godot by client/harness/material_audit.gd (slots, 1024 px, GL normal, uv1_scale = 1 / physical size). Control (`-- --control`): a broken material raises 6 findings.
  54: - gltf-transform re-run on the rebuilt kit: 48 to 52 bytes saved per file, originals kept.
  55: - Phase 4 gate re-run on client 61562b5 / service 8deff5f5: 14/14 PASS including 6 controls (receipts/phase4/, exit 0), so the new assets did not break the export scan, smoke probe or benchmark.
  56: - Cross-vendor review A1 (receipts/roundA1-codex.md, REVIEWED-HEAD e4658ff): `VERDICT: BLOCKED`, four BLOCKING findings, all checker gaps, none about the assets: (1) equipment .glb files never opened or inventoried; (2) triangle counts read from the manifest, not the files; (3) material slots matched by file name, so a renamed map passes; (4) roughness channel remap, normal Y inversion and tiling never checked. Notes: fixed material list, control not per-check, file totals are not scene budgets, sha256/authors/physical size unchecked, live provenance UNPROVEN in the reviewer's offline sandbox.
  57: - Review A2 (receipts/roundA2-codex.md, REVIEWED-HEAD ddd7823): `VERDICT: CLEARED FOR USE`. All four A1 findings resolved with file and line. The reviewer independently decoded all eight GLBs (212 triangles, hashes match, UVs match the metre projection) and confirmed the ARM/ORM channel order and +Y normals against Godot's documentation. Six NOTES, none blocking: (1) live publisher provenance stays UNPROVEN inside the reviewer's offline sandbox, and `--control` there exits 1 because the publisher-mismatch control needs fetched data (on this PC with network it passes); (2) authors and physical size are checked for presence, not correctness; (3) a UV-scale regression inside a GLB would pass check_kit (only presence of TEXCOORD_0 is checked); (4) a GLB with its BIN chunk removed would pass check_kit; (5) normal_scale 0 would pass the material audit; (6) scene budgets stay deferred to L1. Carry (3), (4), (5) into the L1 checks when a scene first uses the kit.
  58: - Phase 4 gate re-run on client ddd7823 / service 8deff5f5: 14/14 PASS including 6 controls (receipts/phase4/, exit 0).
  59: - Round A2 fixes (this session): tools/check_kit.py hashes, parses and counts both kit and equipment from the GLB accessors and compares to the manifests, inventory both ways, `--control` plants five defects; tools/check_textures.py checks sha256, authors, physical size and that the file name matches the entry's asset and map, `--control` plants six defects; client/harness/material_audit.gd binds each slot to the canonical path and manifest asset+map, checks texture_repeat, reads each texture's .import (identity channel remap, normal_map_invert_y false, roughness/src_normal empty, size_limit 0, mipmaps on, compress/mode 2 VRAM) and reconciles the materials folder against the audited set, `--control` plants ten defects each asserted by its own finding. The six .import files were switched to mipmaps on and VRAM compression (what Godot's detect_3d would do on first 3D use) and re-imported. ASSET_LOG now calls the sums inventory totals.
  60: - Line endings: a Python patch step wrote CRLF into files that are LF in this repo; they were converted back. receipts/roundP12-codex.md (captured Codex output, mixed CRLF/LF like roundP11) was caught by that sweep and is now uniformly CRLF; its text, including the verdict and REVIEWED-HEAD lines, is unchanged. kit-manifest.json stays CRLF as Blender writes it (same as HEAD and equipment-manifest.json).
  61: 
  62: Founder decisions open: (1) OK or reject each of the six texture files (name, source, size in textures-manifest.json; all CC0, no spend); until then every entry says `founder_ok: pending`. (2) Go-ahead for L1 (UNI-2953), not started. (3) The Session 4 remote-publishing decisions are unchanged. Sending this commit to the remote needs a fresh gate run, review and receipt first (a review binds to the exact commit; P12 covers 1b193f6 only).
  63: 
  64: Next in Phase 5: apply the two materials to kit pieces when the first scene uses the kit (L1); equipment textures or "included free inference" props; then L1 per checks/L1-exact-checks.md.
  65: 
  66: ---
  67: 
  68: ## Session 4 update
  69: 
  70: PHASE 4 REVIEW CLEARED. Round P11 returned `VERDICT: CLEARED FOR USE` with no blocking findings (receipts/roundP11-codex.md, reviewed head 6f5ff9ea9a6d4beedf488ca94b4c5b988a3e7af2; the gate PASS at 14/14 was run on the same code, commit 231fcfa, receipts committed as 6f5ff9e). The founder answered the Session 3 question by telling the agent to keep going ("continue"), which this session treated as approval of more Phase 4 fix rounds. All local; nothing pushed, merged, published or paid for.
  71: 
  72: Founder decisions now open: (1) go-ahead for Phase 5 assets (UNI-2952) and L1 (UNI-2953), neither started; (2) whether to push branch rw/uni-2951-service (service worktree, 8deff5f5 and earlier) and this repo via `python docs/governance/enforcer/ship.py push --remote <remote> --branch <branch>` (needs a signed receipt for the exact commit; merges and publishes are founder-only). Nothing was pushed.
  73: 
  74: Sweep wf_b27b4c54-f96 finished (22 agents, 0 errors). Its final critic judged another round on number scanners and JSON parsers unlikely to find a blocker. Two of its gaps were closed by reading code: run_harness.py:90-91 writes the service's evidence response as raw bytes (nothing re-serialised before the checker reads it), and scenario.ts:70-74 accepts only an exact key set whose only number is expectedRevision, with state numbers set to constants (scenario.ts:103), so no command number reaches state arithmetic. Angles the critic named that nobody has tested, in case a P12 is wanted: a lost or retried response in the Godot client, string classifiers in the checker (id and stage tests), run-file change between the client's read and the checker's read, evidence from a different listener than the client used, Python/Node/Godot version differences, replaying events through an independent reducer, numbers and strings the service puts in responses, live mode.
  75: 
  76: Open P11 notes (none blocking): a missing run file path still raises FileNotFoundError instead of returning a reason (check_completion.py, the run-file open); the service keeps the last of a duplicated key in a direct HTTP command (the checker refuses duplicate-key files, Godot never writes them); checkpoint timing has no independent evidence; non-ASCII actor names are refused (service decodes the header as Latin-1); sign of zero not kept; fixed-port listener check; probe omissions; benchmark raw samples.
  77: 
  78: Review rounds and what cleared them:
  79: - P4 findings 1 and 2: RESOLVED (P5). P5 finding 3, invented response fields: RESOLVED (P6). P6 finding 2, nested bool vs number: RESOLVED (P7c).
  80: - P7c finding 2, a number JSON cannot carry (1e400): RESOLVED (P9). P9 finding 2, 1e-400 reads as 0 and 0.10000000000000001 as 0.1: RESOLVED in the service (P10 confirmed, service 8deff5f5).
  81: - P10 finding 2, a run file declaring 100.000000000000001 (Python and Godot read it as 100.0): fixed in the checker (tools/check_completion.py, commit 81f0dd6); RESOLVED (P11, forgery control F20).
  82: - Pattern: every round finds one more spelling of one class, "what the client sent vs what the evidence holds". The service reader (http-server.ts readJson) and the checker (_read) now share one rule: a number's written digits must equal its value. An independent sweep (workflow numeric-fidelity-sweep, run wf_b27b4c54-f96: 5 read-only lenses plus skeptics) ran before round P11. Fixed from it (commits 04eda96, 90cd69f): the checker now reads checkpoint after_action (reachable whole number, hits in the client's order), finds setup events by position instead of the goto- id prefix, and refuses unreadable, non-object, repeated-key and over-nested files with a reason instead of raising. Sweep notes left open (fail-closed, not fixed): non-ASCII actor names are logged as Latin-1 by the service and the run is refused; the Godot client keeps about 15 significant digits; sign of zero is not kept; run_harness.py does not catch a checker error.
  83: 
  84: State: client repo reviewed at 6f5ff9e; service worktree D:/ug-wt-rw-service branch rw/uni-2951-service at 8deff5f5 (unchanged since P10). Last full gate PASS: 14/14 on code 231fcfa / service 8deff5f5, 36 checker unit tests, forgery controls F8-F22.
  85: 
  86: Do not change tracked code without a new gate run and review: a review binds to the exact commit.
  87: 
  88: Lesson: never leave the shell in a subfolder. The tool hook paths in .claude/settings.json are relative to the repo root, so a shell left in tools\ blocked every tool call until the founder made a temporary folder link (tools\docs to docs\) and removed it again; verified removed, docs\ intact (38 files).
  89: 
  90: Same notes still open as Session 3, plus: checkpoint positions and order are now checked, but their timing has no independent evidence; a missing path and an explicit null are conflated in an assertion; the harness accepts any listener on its fixed port; P3 notes 6, 11, 12, 14.
  91: 
  92: ---
  93: 
  94: ## Session 3 update
  95: 
  96: STOPPED again: Phase 4 review P4 returned BLOCKED (receipts/roundP4-codex.md, reviewed head 040789f). Do not start a 5th round or Phase 5 / L1 without a founder go-ahead.
  97: 
  98: Done this session (all local; nothing pushed, merged or published, nothing paid for):
  99: - Manifest v0.5 RATIFIED by the founder (UNI-2949): commit 85636d5. DR-001 closed. Gate G2 is fully ratified. Remaining open gate: G3 (GAP rows).
 100: - Phase 4 gate re-run on c8e41f0 / service bac4ccc0: 70 service tests + strict tsc pass, 20 checker tests pass, phase4_check 14/14 PASS incl. 6 controls. Receipts committed: 040789f.
 101: - Review P4: P3 findings 8 and 9 RESOLVED. Finding 10 only partly resolved. Two BLOCKING findings:
 102:   1. Privileged control requests that fail transport checks (malformed /test/reset, /test/fixture, /test/goto return 400; oversized /test/goto returns 413) are rejected in http-server.ts:119 before logging, so the attempt log shows zero attempts. Fix: log them, add negative controls.
 103:   2. check_completion.py:98 uses only the last control and ignores earlier attempts. A real sequence (goto, rejected hidden reflect, goto, three smoke actions) passed. Fix: run_harness.py:70 shares one service across runs, so capture an attempt-sequence baseline before each client launch and validate every attempt after it, including exactly the declared setup.
 104: - Notes (not blocking): checkpoint positions (after_action) not verified; attempt snapshots mutable in-process (world-service.ts:122/179); probe.gd does not exercise --rw-run or reset/goto/fixture (P3 note 11); debug_console.gd:56 reads /world without a test-mode check; gen-gdscript.ts:36 hardcodes schema version 1; bench raw samples not kept.
 105: - This is review round 4 on Phase 4 (P1, P3, P4 returned verdicts; P2 had none). BRIEF stop condition 6 (blocking finding not cleared in three rounds) still applies.
 106: 
 107: Founder decision needed: approve a 5th round to fix the two blocking findings (recommended, both are small and the fix is specified above), or change the approach.
 108: 
 109: Not started: Phase 5 assets (UNI-2952), L1 (UNI-2953).
 110: 
 111: ---
 112: 
 113: ## Session 2 update
 114: 
 115: STOPPED on BRIEF stop condition 6: a blocking review finding not cleared in three rounds (Phase 4, UNI-2951).
 116: 
 117: Done this session (all local; nothing pushed, merged or published):
 118: - Manifest v0.5 (UNI-2949): onboarding = 21 modules (Spec 03 ��9.5); DR-001 logged in DECISION_REGISTER.md; BRIEF v1.4, PLAN v1.5. Review D3 BLOCKED, fixed; D4 CLEARED. Awaiting founder ratification of v0.5.
 119: - Enforcer hook (UNI-2950, Done): .claude/settings.json, PreToolUse gate on every tool with onFailure=block, SessionStart injects PRODUCTION-RULES.md; PowerShell tool and codex/artlist/higgsfield/minimax MCP servers denied in this repo. Review H1 BLOCKED, fixed; H2 CLEARED. Enforcer classifier itself still NOT cleared.
 120: - Phase 4 harness (UNI-2951, NOT cleared):
 121:   - Service: local worktree D:\ug-wt-rw-service of CleanExpo/Unite-Group, local branch rw/uni-2951-service (from origin/codex/uni-2774-world-playtest), commits 4e901d44, 427c138b. Event-sourced WorldService around scenario.ts, service-owned permission check with denial audit, loopback HTTP, test-only privileged controls, JSON schema + GDScript generator. 66 vitest tests + strict tsc pass. node_modules is a junction to D:\Unite-Group\Unite-Group\apps\web\node_modules. The main Unite-Group checkout was not touched.
 122:   - Client: client/ (Godot 4.7.2). DebugConsole and run executor under client/debug/, excluded from the player export. Export scan + exported smoke probe, completion-record checker, run driver, live benchmark (record-only), gdUnit4 v6.2.2 (works on 4.7.2; its README lists up to 4.6). Godot 4.7.2 export templates installed after SHA-512 match.
 123:   - Gate: python tools/phase4_check.py -> 14/14 PASS incl. 6 controls (receipts/phase4/).
 124:   - Reviews: P1 BLOCKED (4 findings); P2 NO VERDICT (reviewer provider content flag); P3 BLOCKED. P1 findings 1, 3, 4 resolved. Still open: completion records are not fully bound to service evidence (P3 findings 8-10): typed actions not bound to recorded commands; intermediate state contents not verified against the service; rejected attempts (invalid, stale, conflict, replay) not logged by the service.
 125: - Recommended fix (needs founder go-ahead for a 4th review round): test service keeps an attempt log of every command (actor, command, result code, returned state); checker compares the record's commands, responses and states field-for-field against that log and binds each declared action to its command and actor. Then P4 review.
 126: 
 127: Not started (halted by the stop): Phase 5 assets (UNI-2952), L1 (UNI-2953).
 128: 
 129: ---
 130: 
 131: # Session 1 handoff (original)
 132: 
 133: ## Who and what
 134: - Phill McGurk, Founder/CEO Unite-Group. Not an engineer: plain English, dot points, give a recommendation. Hands-off: the agent does every step; he only pastes one block. No dates or calendars ("AI time frames"). Output ONLY the block when he asks for a paste block. Any agent that changes browser zoom sets it back to 80%.
 135: - Restoration World: persistent restoration-industry game, Godot 4.7 desktop client. One world state, many renderers: rules live in a headless deterministic event-sourced service (TypeScript, Unite-Group apps/web). Godot renders, captures input, sends commands, owns no rules. Fictional data, one local test identity.
 136: - Source order: legal/safety/security; Founder Master Intent v1.2; Linear "Project $3B Spec 03"; Spec 06; Linear UNI-2774; BRIEF.md and LEVEL_MANIFEST.md.
 137: 
 138: ## Standing constraints (do not relax)
 139: - No self-certification. Every brief/gate needs a visible cross-vendor review (codex exec, stdin closed, output to receipts\).
 140: - No spend, rented compute, paid asset or credential without approval. Nothing published, promoted, merged or sent to players. Paying Clients release is a separate founder action.
 141: - Levels 23-24 blocked on identity. Never write "certified" against a person.
 142: 
 143: ## Where the work is
 144: - Local repo (git, branch main, NOT pushed): C:\Users\Disaster Recovery 4\restoration-world-r0 on Phill's desktop. Latest commit 0c43d2d.
 145: - GitHub target: CleanExpo/Restoration-World (private). Push is blocked until the founder turns on branch protection and confirms no agent push credentials.
 146: - Docs: docs\BRIEF.md v1.3, PLAN.md v1.4, LEVEL_MANIFEST.md v0.4 (draft, not ratified), GOVERNANCE.md, five design docs (BLUEPRINT, PLAYER_PATHWAY_MAP, GAME_SYSTEMS_CONTRACT, PROGRESSION_EVIDENCE_MODEL, SCENARIO_AUTHORING_SPEC; review round D2 CLEARED), checks\L1-exact-checks.md (draft).
 147: - Toolchain installed: Godot 4.7.2, Blender 4.5.10 LTS portable (C:\Users\Disaster Recovery 4\Tools\blender-4.5.10-windows-x64), gltf-transform 4.5.1, FFmpeg 8.1.1, Python 3.11, Node. gdUnit4 to be added inside the Godot project.
 148: 
 149: ## Governance state
 150: - Enforcer (docs\governance\enforcer): default-deny hook with ONE gated door ship.py (HMAC-signed receipt, committed checks re-run, review stamped for HEAD, pushes only the receipt SHA to the one verified URL). 34 tests; red-then-green proof passed (receipts\proof-r10.txt).
 151: - Cross-vendor review of the enforcer: rounds 0-8 BLOCKED and fixed. Round 9 returned NO VERDICT (provider cyber filter). Enforcer is NOT marked cleared. Real boundary = GitHub branch protection + no agent credentials + founder-only merges. Hook is not yet installed in a settings file.
 152: - Founder gates: G1 approved (new enforcer written); G2 ratified "as written" (manifest v0.4 structure); G3 no GAP rows approved.
 153: 
 154: ## Founder decisions from the grill
 155: - Standing loop: continue to next unit; stop after 3 zero-progress units.
 156: - Onboarding count: build to 21 per Spec 03 (Founder Master says 24, unverified). NOT yet applied to BRIEF/MANIFEST; L18/L19 still show D-onboarding. Recommended: issue manifest v0.5 applying it and ratify.
 157: - Assessors: two independent CARSI instructors (not yet named; blocks L24).
 158: - Identity: test identity only for the build; real model undecided (blocks L23-L24).
 159: - TradeHall: check repo deploy config first (CleanExpo/CleanExpo247-Coastal-Pavilion; read only; Vercel scope unite-group).
 160: 
 161: ## Open items
 162: - Founder: confirm branch protection on Restoration-World; name two CARSI assessors; real identity model; approve/defer each GAP row; confirm PRF-22 (avg >=60 fps, 1% low >=45 fps, 60 s warm-up, 300 s run, stall >100 ms).
 163: - Unverified: CI status of CleanExpo/Unite-Group main.
 164: - Hook install: add PreToolUse hook setting in the repo and inject PRODUCTION-RULES.md.
 165: - Phase 4 harness not started.
 166: 
 167: ## Next steps, in order
 168: 1. Manifest v0.5: apply 21-module decision; re-run design review.
 169: 2. Phase 4 harness: DebugConsole autoload (compiled out of player builds) + export scan + exported-client smoke test; isolated test service; run files end with completion record, runner rejects mismatched counts; separate live performance benchmark.
 170: 3. Phase 5 foundation assets (UNI-2952). DONE: Blender kit (5 pieces), equipment (3), HUD theme, shared environment, `client/assets/ASSET_LOG.md` (212 triangles, no spend), gltf-transform run (no gain on bare meshes). Phase 4 pushed to CleanExpo/Restoration-World as `rw/uni-2951-phase4` (no PR). OPEN: Poly Haven CC0 textures, one founder OK per file (name, source, size), licence logged per file; then re-run gltf-transform and check the 2 GB texture budget. Any new commit needs a fresh gate run, review and receipt before another push.
 171: 4. L1 per approved exact checks (checks\L1-exact-checks.md), shown to the founder before build.
 172: 5. Continue levels in manifest order; blocked prerequisites mark dependents BLOCKED.
 173: 
 174: ## Stop conditions
 175: Money; credentials; identity; production release; founder-intent conflict (log to DECISION_REGISTER.md); blocking review finding not cleared in three rounds; governance not in place.
FILE: client/assets/ASSET_LOG.md
   1: # Asset log (Phase 5, UNI-2952)
   2: 
   3: Every asset: source, licence, spend. Brief decision 13: free inference only, no overage, no metered or rented compute. Nothing here cost money.
   4: 
   5: | Asset | Source | Licence | Check |
   6: |---|---|---|---|
   7: | client/assets/kit/*.glb (5 room-kit pieces) | tools/build_room_kit.py, Blender 4.5, primitives | project-owned, no third-party content | kit-manifest.json: triangles, sha256 |
   8: | client/assets/equipment/*.glb (air mover, dehumidifier, moisture meter) | tools/build_equipment.py, Blender 4.5, primitives | project-owned, no third-party content | equipment-manifest.json: triangles, sha256 |
   9: | client/assets/theme/hud_theme.tres | written by hand | project-owned | loads as Theme in headless Godot |
  10: | client/assets/environment/training_room_env.tres | written by hand; R1 (12 Oct 2026): Godot's built-in PhysicalSkyMaterial sky, sky ambient and reflections, filmic tone map, SSAO, SDFGI, glow, light fog | project-owned; no downloaded sky file (a Poly Haven HDRI still needs the founder's word) | client/harness/look_audit.gd checks the sky, sky ambient share, reflections, tone map, SSAO, SDFGI, glow, fog and soft sun shadows (not exposure, strengths, sun colour or energy, shadow distance), thirteen controls |
  11: 
  12: | client/assets/textures/anti_slip_concrete_{diff,nor_gl,arm}_1k.jpg | Poly Haven asset `anti_slip_concrete` (Charlotte Baglioni), 1k jpg, https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/anti_slip_concrete/ | CC0 1.0 | textures-manifest.json: md5 equals the publisher's live md5 (tools/check_textures.py), sha256, bytes; physical size 2.5 m |
  13: | client/assets/textures/beige_wall_001_{diff,nor_gl,arm}_1k.jpg | Poly Haven asset `beige_wall_001` (Dimitrios Savva photography, Rico Cilliers processing), 1k jpg, https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/beige_wall_001/ | CC0 1.0 | same check; physical size 3 m |
  14: | client/assets/materials/equipment_paint.tres (L1) | written by hand (ORMMaterial3D, flat colour, no textures) | project-owned | material_audit.gd UNTEXTURED: every texture slot empty, roughness in 0..1, triplanar off; control: a texture in a slot is caught |
  15: | client/assets/materials/concrete_floor.tres, beige_wall.tres | written by hand (ORMMaterial3D: albedo = diff, ORM = arm, normal = nor_gl, uv1_scale = 1 / physical size, texture_repeat on) | project-owned; textures as above | client/harness/material_audit.gd in headless Godot: each slot bound to the canonical texture path and to the manifest entry's asset and map, 1024 px, UV scale, triplanar off, tiling on; each texture's .import leaves channels alone (identity channel remap, no normal Y inversion, no roughness remap, no size limit) and imports for 3D (mipmaps on, VRAM compressed); material inventory on disk must equal the audited set; `-- --control` plants ten single defects and each must raise its own finding |
  16: 
  17: Inventory totals (file sums, not an on-screen or resident-memory measurement; no scene instantiates the kit until L1): 8 meshes, 212 triangles derived from the GLB files by tools/check_kit.py (inventory ceiling 150,000); 6 textures, 2,911,397 bytes of source jpg (inventory ceiling 2 GB). Equipment props are hashed, parsed and counted by the same checker as the kit; they carry no UVs or textures yet.
  18: 
  19: Review A1 (receipts/roundA1-codex.md, reviewed head e4658ff) returned BLOCKED on four checker gaps: equipment files unchecked, triangle counts taken from the manifest, material slots bound by file name only, import settings unchecked. All four are closed by the checks described above; round A2 re-reviews them.
  20: 
  21: gltf-transform 4.5.1 `optimize` was run on all 8 meshes (compression off, no textures yet). It saved 0 to 4 bytes per file, so the originals stay. Re-run it once textures exist.
  22: 
  23: Session 5: the five kit meshes were rebuilt with UVs in world metres (1 UV unit = 1 m, tools/build_room_kit.py `uv_metres`), so one material tiles true to scale on every piece. gltf-transform `optimize` (compression off) re-run on the rebuilt kit saved 48 to 52 bytes per file; the originals stay. Textures are not embedded in the .glb files: Godot materials reference the six shared jpg files once, so nothing is duplicated per mesh.
  24: 
  25: Founder OK per texture file: RECORDED (commit 98ad4dd, "all six textures OK", 11 October 2026); textures-manifest.json carries `founder_ok` per file. The six files were present on disk when session 5 started (downloaded 11 Oct 19:11-19:12, no record of who or why); their bytes match Poly Haven's published md5, CC0, no spend.
  26: 
  27: L1 (UNI-2953): the home base scene (client/levels/l1_home_base/home_base.gd) places 55 instances of the kit and equipment files: 18 floor slabs, 15 walls, 6 door walls, 9 corner posts, 7 equipment props. On-screen total measured by client/harness/scene_audit.gd from the placed instances: 1,032 triangles (budget 150,000); the audit refuses any renderer other than MeshInstance3D and Label3D, so those instances are everything that draws. Six textures resident, 1024 px each, VRAM compressed. The vehicle area is a concrete slab with a label; no vehicle mesh exists yet. Follow-up found on the L1 frames: the dehumidifier prop renders dark from every side (its faces are likely inside-out in tools/build_equipment.py); not changed here because the equipment files are the reviewed Phase 5 artefacts.
  28: 
  29: Not done yet: equipment from "included free inference" (these props are procedural stand-ins); dehumidifier face orientation (above).
FILE: receipts/R1/round1-codex.md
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
  11: session id: 01a12b6b-0c0a-7012-a41f-a865afd6e795
  12: --------
  13: user
  14: Read docs/checks/R1-REVIEW-PROMPT.md and follow it exactly.
  15: codex
  16: I�?Tll read the review prompt and follow its scope and verification requirements.
  17: exec
  18: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "Get-Content -LiteralPath 'docs/checks/R1-REVIEW-PROMPT.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0
  19:  succeeded in 618ms:
  20: C:\Users\Disaster Recovery 4\Documents\WindowsPowerShell\Microsoft.PowerShell_profile.ps1 : Cannot dot-source this 
  21: command because it was defined in a different language mode. To invoke this command without importing its contents, 
  22: omit the '.' operator.
  23: At line:1 char:1
  24: + . 'C:\Users\Disaster Recovery 4\Documents\WindowsPowerShell\Microsoft ...
  25: + ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  26:     + CategoryInfo          : InvalidOperation: (:) [Microsoft.PowerShell_profile.ps1], NotSupportedException
  27:     + FullyQualifiedErrorId : DotSourceNotSupported,Microsoft.PowerShell_profile.ps1
  28:  
  29: # R1 review brief (cross-vendor, lighting pass on the L1 home base)
  30: 
  31: This is a quality-assurance review of a lighting change: does the evidence prove the R1 step of docs/REALISM-GROWTH-PLAN.md, did anything other than the look change, and can the new checker fail?
  32: 
  33: You are an independent reviewer. L1 "Business profile and home base" was cleared by cross-vendor review round 5 (receipts/L1/round5-codex.md, reviewed head 71afd2a). R1 is the first realism step and changes only how the home base is lit. Two repositories: this one (Godot 4.7.2 client, tools, receipts) and the service worktree D:/ug-wt-rw-service (TypeScript, branch rw/uni-2951-service, commit b21b9322; unchanged by R1). The rule: ONE WORLD STATE, MANY RENDERERS. Rules live only in the service; the Godot client renders.
  34: 
  35: What changed (compare with 71afd2a: `git diff 71afd2a -- client tools docs`):
  36: - client/assets/environment/training_room_env.tres: from a flat colour background and constant ambient light to Godot's built-in PhysicalSkyMaterial sky (no downloaded file), ambient and reflected light from the sky, filmic tone map with exposure 1.3, SSAO, SDFGI, glow and light fog (density 0.004).
  37: - client/levels/l1_home_base/home_base.gd: the environment and sun moved into `build_environment()` and `build_sun()` so the audit checks the same objects the scene uses; the sun gains a warm colour, energy 1.3, angular distance 0.5 (soft shadows) and a 60 m shadow distance. Nothing else in the scene, HUD, meshes, materials or camera changed.
  38: - client/harness/look_audit.gd (new): checks each setting above and runs twelve controls, one per setting. On the pre-R1 environment it reports seven failures.
  39: - tools/run_level.py and client/debug/run_executor.gd: three filmed runs stalled on 11-12 October with no record (the client sent the first command and saved no frame; the film kept growing with an unchanged picture). The cause was not found; eight capped repeat runs did not stall. The filmed client now times out after 180 s instead of 600 s, its whole process tree is stopped, and the run executor prints a `RUN STEP` line before and after each wait so a stall shows where it stopped.
  40: - Evidence: receipts/R1/ holds the filmed run on the R1 commit (level-run.json, checkpoints/*.png; the film is hashed, not committed) and the benchmark before (l1-before-r1.json) and after (l1-after-r1.json) on the exported player at 1920x1080, record-only before L22 (PRF-22 thresholds 60 fps average, 45 fps 1 percent low). receipts/L1/checkpoints/*.png are the pre-R1 frames for comparison. The Phase 4 gate (receipts/phase4/) and the done-gate contract v7 (six criteria: the five L1 checks unchanged plus the look audit) ran on this commit.
  41: 
  42: Read only: docs/REALISM-GROWTH-PLAN.md, docs/checks/L1-exact-checks.md, docs/BRIEF.md, docs/HANDOFF.md (top section), client/assets/environment/training_room_env.tres, client/levels/l1_home_base/home_base.gd, client/harness/look_audit.gd, client/harness/scene_audit.gd, client/debug/run_executor.gd, tools/run_level.py, client/assets/ASSET_LOG.md, receipts/R1/* (open every PNG and compare with receipts/L1/checkpoints/*.png), receipts/phase4/phase4-check.txt. You may run the checkers and tools read-only into a temporary directory. Godot: C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe. Do not change tracked files.
  43: 
  44: Check each requirement and say whether the evidence supports it:
  45: 1. Look: compare each R1 checkpoint frame with its L1 frame. Are shadows, ambient occlusion and bounced light visible? Is anything harder to read than before (labels, HUD, areas, equipment), and is any area or label lost? Name what still makes the frame read as unreal.
  46: 2. Scope: did anything other than lighting change in the scene (meshes, materials, camera, HUD, labels, service, rules)? Do all L1 checks still pass unchanged on this commit?
  47: 3. Look audit: does it check the environment and sun the scene actually uses? Does each control fail for its own reason? Could a scene with a flat background, flat ambient light or hard shadows pass it?
  48: 4. Performance: are the before and after numbers measured the same way on the same build settings, and is any interference with the measurement disclosed? Do the after numbers stay above the PRF-22 thresholds?
  49: 5. The stall change: does the 180 s cap or the RUN STEP output weaken any check, or change what an accepted run proves? Is anything claimed as found that was not found?
  50: 6. Assets and spend: was any file downloaded, bought or generated? Is ASSET_LOG accurate? Any credential, publishing step, or real person or business.
  51: 
  52: Describe each finding as a plain test case: the input state, the expected result and the actual result, with file and line. Report numbered findings, each tagged BLOCKING or NOTE. Finish with exactly two lines: `VERDICT: CLEARED FOR USE` or `VERDICT: BLOCKED`, then `REVIEWED-HEAD: <full sha of git rev-parse HEAD>`.
  53: 
  54: exec
  55: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command 'git rev-parse HEAD; git status --short; git diff --stat 71afd2a -- client tools docs; git diff 71afd2a -- client tools docs' in C:\Users\Disaster Recovery 4\restoration-world-r0
  56: exec
  57: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$reviewPaths = @('"'docs/REALISM-GROWTH-PLAN.md','docs/checks/L1-exact-checks.md','docs/BRIEF.md','docs/HANDOFF.md','client/assets/environment/training_room_env.tres','client/levels/l1_home_base/home_base.gd','client/harness/look_audit.gd','client/harness/scene_audit.gd','client/debug/run_executor.gd','tools/run_level.py','client/assets/ASSET_LOG.md','receipts/phase4/phase4-check.txt'); foreach ("'$reviewPath in $reviewPaths) { Write-Output "FILE: $reviewPath"; $reviewLine = 0; Get-Content -LiteralPath $reviewPath | ForEach-Object { $reviewLine++; '"'{0,5} {1}' -f "'$reviewLine, $_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
  58: exec
  59: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "rg --files receipts/R1 receipts/L1/checkpoints; rg --files --hidden -g SKILL.md .codex/skills .agents/skills 'C:/Users/Disaster Recovery 4/.codex/skills/code-review'" in C:\Users\Disaster Recovery 4\restoration-world-r0
  60:  exited 1 in 419ms:
  61: receipts/L1/checkpoints\wide.png
  62: receipts/L1/checkpoints\office.png
  63: receipts/L1/checkpoints\equipment-bay.png
  64: receipts/R1\l1-home-base.service-evidence.json
  65: receipts/R1\l1-home-base.record.json
  66: receipts/R1\level-run.json
  67: receipts/R1\l1-after-r1.json
  68: receipts/R1\round1-codex.md
  69: receipts/R1\l1-before-r1.json
  70: receipts/R1\checkpoints\wide.png
  71: receipts/R1\checkpoints\office.png
  72: receipts/R1\checkpoints\equipment-bay.png
  73: rg: .codex/skills: The system cannot find the path specified. (os error 3)
  74: rg: .agents/skills: The system cannot find the path specified. (os error 3)
  75: C:/Users/Disaster Recovery 4/.codex/skills/code-review\SKILL.md
  76: 
  77:  succeeded in 684ms:
  78: 2fb38cfc00b1bac6844461d665629aa54bc09b65
  79: ?? receipts/R1/round1-codex.md
  80:  client/assets/ASSET_LOG.md                       |   2 +-
  81:  client/assets/environment/training_room_env.tres |  35 ++++++--
  82:  client/debug/run_executor.gd                     |  12 +++
  83:  client/harness/look_audit.gd                     | 106 +++++++++++++++++++++++
  84:  client/harness/look_audit.gd.uid                 |   1 +
  85:  client/levels/l1_home_base/home_base.gd          |  32 +++++--
  86:  docs/HANDOFF.md                                  |  14 ++-
  87:  docs/checks/R1-REVIEW-PROMPT.md                  |  24 +++++
  88:  tools/run_level.py                               |   7 +-
  89:  9 files changed, 216 insertions(+), 17 deletions(-)
  90: diff --git a/client/assets/ASSET_LOG.md b/client/assets/ASSET_LOG.md
  91: index 09cbe93..7855116 100644
  92: --- a/client/assets/ASSET_LOG.md
  93: +++ b/client/assets/ASSET_LOG.md
  94: @@ -7,7 +7,7 @@ Every asset: source, licence, spend. Brief decision 13: free inference only, no
  95:  | client/assets/kit/*.glb (5 room-kit pieces) | tools/build_room_kit.py, Blender 4.5, primitives | project-owned, no third-party content | kit-manifest.json: triangles, sha256 |
  96:  | client/assets/equipment/*.glb (air mover, dehumidifier, moisture meter) | tools/build_equipment.py, Blender 4.5, primitives | project-owned, no third-party content | equipment-manifest.json: triangles, sha256 |
  97:  | client/assets/theme/hud_theme.tres | written by hand | project-owned | loads as Theme in headless Godot |
  98: -| client/assets/environment/training_room_env.tres | written by hand | project-owned | loads as Environment in headless Godot |
  99: +| client/assets/environment/training_room_env.tres | written by hand; R1 (12 Oct 2026): Godot's built-in PhysicalSkyMaterial sky, sky ambient and reflections, filmic tone map, SSAO, SDFGI, glow, light fog | project-owned; no downloaded sky file (a Poly Haven HDRI still needs the founder's word) | client/harness/look_audit.gd checks every setting, twelve controls |
 100:  
 101:  | client/assets/textures/anti_slip_concrete_{diff,nor_gl,arm}_1k.jpg | Poly Haven asset `anti_slip_concrete` (Charlotte Baglioni), 1k jpg, https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/anti_slip_concrete/ | CC0 1.0 | textures-manifest.json: md5 equals the publisher's live md5 (tools/check_textures.py), sha256, bytes; physical size 2.5 m |
 102:  | client/assets/textures/beige_wall_001_{diff,nor_gl,arm}_1k.jpg | Poly Haven asset `beige_wall_001` (Dimitrios Savva photography, Rico Cilliers processing), 1k jpg, https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/beige_wall_001/ | CC0 1.0 | same check; physical size 3 m |
 103: diff --git a/client/assets/environment/training_room_env.tres b/client/assets/environment/training_room_env.tres
 104: index 8b0d75d..bf646bf 100644
 105: --- a/client/assets/environment/training_room_env.tres
 106: +++ b/client/assets/environment/training_room_env.tres
 107: @@ -1,9 +1,32 @@
 108: -[gd_resource type="Environment" format=3]
 109: +[gd_resource type="Environment" load_steps=3 format=3]
 110: +
 111: +[sub_resource type="PhysicalSkyMaterial" id="sky_material"]
 112: +rayleigh_coefficient = 2.0
 113: +mie_coefficient = 0.005
 114: +turbidity = 10.0
 115: +ground_color = Color(0.46, 0.42, 0.35, 1)
 116: +
 117: +[sub_resource type="Sky" id="sky"]
 118: +sky_material = SubResource("sky_material")
 119:  
 120:  [resource]
 121: -background_mode = 1
 122: -background_color = Color(0.55, 0.62, 0.70, 1)
 123: -ambient_light_source = 2
 124: -ambient_light_color = Color(0.85, 0.88, 0.92, 1)
 125: -ambient_light_energy = 0.8
 126: +background_mode = 2
 127: +sky = SubResource("sky")
 128: +ambient_light_source = 3
 129: +reflected_light_source = 2
 130:  tonemap_mode = 2
 131: +tonemap_exposure = 1.3
 132: +tonemap_white = 6.0
 133: +ssao_enabled = true
 134: +ssao_radius = 1.0
 135: +ssao_intensity = 2.0
 136: +sdfgi_enabled = true
 137: +sdfgi_use_occlusion = true
 138: +sdfgi_min_cell_size = 0.2
 139: +glow_enabled = true
 140: +glow_intensity = 0.4
 141: +glow_bloom = 0.05
 142: +fog_enabled = true
 143: +fog_light_color = Color(0.82, 0.84, 0.86, 1)
 144: +fog_density = 0.004
 145: +fog_sky_affect = 0.1
 146: diff --git a/client/debug/run_executor.gd b/client/debug/run_executor.gd
 147: index aa9c154..2a8bceb 100644
 148: --- a/client/debug/run_executor.gd
 149: +++ b/client/debug/run_executor.gd
 150: @@ -61,7 +61,9 @@ func _run(run_file: String, record_path: String) -> int:
 151:  	_checkpoint_dir = load("res://core/boot.gd").user_arg("--rw-checkpoints=")
 152:  	var scene := get_tree().current_scene
 153:  	if scene != null and scene.has_method("camera_ready"):
 154: +		_step("camera_ready start")
 155:  		await scene.camera_ready()  # the owner camera's opening move plays before the first command (L1 ACC-1c)
 156: +		_step("camera_ready done")
 157:  
 158:  	await _checkpoint(checkpoints, 0, checkpoints_hit)
 159:  	for i in actions.size():
 160: @@ -146,15 +148,19 @@ func _capture(name: String, view: String) -> void:
 161:  	var scene := get_tree().current_scene
 162:  	if scene == null:
 163:  		return
 164: +	_step("capture %s: camera to %s" % [name, view])
 165:  	if view != "" and scene.has_method("show_view"):
 166:  		await scene.show_view(view)
 167: +	_step("capture %s: refresh" % name)
 168:  	if scene.has_method("refresh"):
 169:  		await scene.refresh()
 170:  	if scene.has_method("displayed_state"):
 171:  		_display[name] = scene.displayed_state()
 172:  	if DisplayServer.get_name() == "headless":
 173:  		return
 174: +	_step("capture %s: waiting for the frame to draw" % name)
 175:  	await RenderingServer.frame_post_draw
 176: +	_step("capture %s: frame drawn" % name)
 177:  	var img := get_viewport().get_texture().get_image()
 178:  	img.save_png(_checkpoint_dir.path_join(name + ".png"))
 179:  
 180: @@ -188,3 +194,9 @@ func _write(record_path: String) -> void:
FILE: receipts/phase4/phase4-check.txt
   1: PASS service_tests_and_typecheck
   2: deprecated, please use `oxc` instead.[39m
   3: [33mThe plugin "vite-tsconfig-paths" is detected. Vite now supports tsconfig paths resolution natively via the [1mresolve.tsconfigPaths[22m option. You can remove the plugin and set [1mresolve.tsconfigPaths: true[22m in your Vite config instead.[39m
   4: [33m(!) Your Vite config uses features that are unsupported by `configLoader: 'native'`, which is planned to become the default in a future major version of Vite:
   5:   - `__dirname` (vitest.config.mts:80:25). Use `import.meta.dirname` instead
   6: Set `VITE_CONFIG_NATIVE_IGNORE_WARNING=true` to suppress this warning.[39m
   7: [2m12:53:51 am[22m [33m[1m[vite][22m[39m [33mwarning: `esbuild` option was specified by "vitest:project" plugin. This option is deprecated, please use `oxc` instead.[39m
   8: [33mThe plugin "vite-tsconfig-paths" is detected. Vite now supports tsconfig paths resolution natively via the [1mresolve.tsconfigPaths[22m option. You can remove the plugin and set [1mresolve.tsconfigPaths: true[22m in your Vite config instead.[39m
   9: [33m(!) Your Vite config uses features that are unsupported by `configLoader: 'native'`, which is planned to become the default in a future major version of Vite:
  10:   - `__dirname` (vitest.config.mts:80:25). Use `import.meta.dirname` instead
  11: Set `VITE_CONFIG_NATIVE_IGNORE_WARNING=true` to suppress this warning.[39m
  12: [2m12:53:52 am[22m [33m[1m[vite][22m[39m [33mwarning: `esbuild` option was specified by "vitest:project" plugin. This option is deprecated, please use `oxc` instead.[39m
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
  32: ok   res://harness/film_decode.gd
  33: ok   res://harness/look_audit.gd
  34: ok   res://harness/material_audit.gd
  35: ok   res://harness/probe.gd
  36: ok   res://harness/scene_audit.gd
  37: ok   res://levels/l1_home_base/home_base.gd
  38: ok   res://tests/test_rw_types.gd
  39: ok   res://tests_control/test_must_fail.gd
  40: ok   res://ui/hud.gd
  41: PARSE CHECK: ALL OK
  42: 
  43: PASS control_broken_script_fails_parse
  44: FAIL res://broken.gd
  45: 
  46: godot_console.exe : SCRIPT ERROR: Parse Error: Expected parameter name.
  47:     + CategoryInfo          : NotSpecified: (SCRIPT ERROR: P...parameter name.:String) [], RemoteException
  48:     + FullyQualifiedErrorId : NativeCommandError
  49: ERROR: Failed to load script "res://broken.gd" with error "Parse error".
  50: 
  51: 
  52: 
  53: PARSE CHECK: 1 FAILED
  54: 
  55: PASS gdunit_client_tests_pass
  56:  PASSED[0m[38;2;100;149;237m 5ms[0m
  57: [38;2;128;128;128m[0m
  58:   [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_hud_displayed_reads_the_labels_not_a_cache[0m[38;2;34;139;34m STARTED[0m[38;2;128;128;128m[0m
  59:   [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_hud_displayed_reads_the_labels_not_a_cache[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 5ms[0m
  60: [38;2;128;128;128m[0m
  61:   [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_hud_shows_only_values_the_service_holds[0m[38;2;34;139;34m STARTED[0m[38;2;128;128;128m[0m
  62:   [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_hud_shows_only_values_the_service_holds[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 5ms[0m
  63: [38;2;128;128;128m[0m
  64: [38;2;30;144;255mStatistics:[0m[38;2;128;128;128m 8 test cases | 0 errors | 0 failures | 0 flaky | 0 skipped | 0 orphans |[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 64ms[0m
  65: [38;2;128;128;128m[0m
  66: [38;2;128;128;128m[0m
  67: [38;2;30;144;255mOverall Summary:[0m[38;2;255;255;255m 8 test cases | 0 errors | 0 failures | 0 flaky | 0 skipped | 0 orphans |[0m
  68: [38;2;233;150;122mExecuted test suites: (1/1)[0m
  69: [38;2;233;150;122mExecuted test cases : (8/8)[0m
  70: [38;2;233;150;122mTotal execution time: 64ms[0m
  71: [38;2;255;255;255m [0m[38;2;100;149;237mOpen XML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_56/results.xml[0m
  72: [38;2;100;149;237mOpen HTML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_56/index.html[0m
  73: [38;2;233;150;122mExit code: 0[0m
  74: Run dispose test resources
  75: 
  76: PASS control_gdunit_reports_failure
  77: hook 'GdUnitHtmlTestReporter' installed.[0m
  78: [38;2;100;149;237mSession hook 'GdUnitXMLTestReporter' installed.[0m
  79: [38;2;0;206;209mRun Test Suite: [0m[38;2;250;235;215mres://tests_control/test_must_fail.gd[0m
  80:   [38;2;250;235;215mres://tests_control/test_must_fail.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_control_deliberately_fails[0m[38;2;34;139;34m STARTED[0m[38;2;128;128;128m[0m
  81:   [38;2;250;235;215mres://tests_control/test_must_fail.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_control_deliberately_fails[0m[38;2;178;34;34m[1m FAILED[0m[38;2;100;149;237m 5ms[0m
  82:   [38;2;0;206;209m[1m[4mReport:[0m
  83:   [38;2;128;128;128m[38;2;255;69;0mExpecting:[0m
  84:  [38;2;30;144;255m3[0m
  85:  but was
  86:  [38;2;30;144;255m2[0m[0m[38;2;173;216;230m	at 'test_control_deliberately_fails' in res://tests_control/test_must_fail.gd:7[0m[38;2;128;128;128m[0m
  87: [38;2;128;128;128m[0m
  88: [38;2;30;144;255mStatistics:[0m[38;2;128;128;128m 1 test cases | 0 errors | 1 failures | 0 flaky | 0 skipped | 0 orphans |[0m[38;2;178;34;34m[1m FAILED[0m[38;2;100;149;237m 11ms[0m
  89: [38;2;128;128;128m[0m
  90: [38;2;128;128;128m[0m
  91: [38;2;30;144;255mOverall Summary:[0m[38;2;255;255;255m 1 test cases | 0 errors | 1 failures | 0 flaky | 0 skipped | 0 orphans |[0m
  92: [38;2;233;150;122mExecuted test suites: (1/1)[0m
  93: [38;2;233;150;122mExecuted test cases : (1/1)[0m
  94: [38;2;233;150;122mTotal execution time: 11ms[0m
  95: [38;2;255;255;255m [0m[38;2;100;149;237mOpen XML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_57/results.xml[0m
  96: [38;2;100;149;237mOpen HTML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_57/index.html[0m
  97: [38;2;178;34;34mExit code: 100[0m
  98: Run dispose test resources
  99: 
 100: PASS completion_checker_unit_tests
 101: ....................................
 102: ----------------------------------------------------------------------
 103: Ran 36 tests in 0.374s
 104: 
 105: OK
 106: 
 107: PASS export_scan_and_exported_smoke_test
 108: PASS types_current_before_export
 109: PASS player_scan_clean
 110: PASS player_probe_ran
 111: PASS player_probe_every_route_failed
 112: PASS control_debug_scan_detects_console
 113: PASS control_debug_probe_reaches_each_route
 114: player probe attempts: {"boot_holds_console": false, "console_node_present": false, "console_script_exists": false, "console_script_loads": false, "debug_build_flag": false, "debug_dir_exists": false, "run_executor_script_exists": false, "toggle_key_opened_console": false}
 115: debug  probe attempts: {"boot_holds_console": true, "console_node_present": true, "console_script_exists": true, "console_script_loads": true, "debug_build_flag": true, "debug_dir_exists": true, "run_executor_script_exists": true, "toggle_key_opened_console": true}
 116: debug scan hits: ['res://debug/debug_console.gd.remap', 'res://debug/debug_console.gdc', 'res://debug/run_executor.gd.remap', 'res://debug/run_executor.gdc'] []
 117: EXPORT CHECK: PASS
 118: 
 119: PASS scripted_runs_accepted_and_live_control_refused
 120: ACCEPTED p4-smoke 
 121: ACCEPTED p4-negative 
 122: PASS control: debug client refuses to run against a live service
 123: RUN HARNESS: PASS
 124: 
 125: PASS control_forged_records_rejected_against_service_attempt_log
 126: PASS original smoke record accepted
 127: PASS original negative record accepted
 128: PASS F8 declared action changed, record rebound to the new file: rejected
 129: PASS F9 fabricated intermediate state: rejected
 130: PASS F10 rejected attempt missing from service evidence: rejected
 131: PASS F11 goto, hidden rejected reflect, second goto, then the run's actions: rejected
 132: PASS F12 a rejected privileged control (malformed /test/reset) logged after setup: rejected
 133: PASS F13 an attempt between the client launch and its setup: rejected
 134: PASS F14 assertion on an invented response field, record and run file rebound: rejected
 135: PASS F15 final_state differs from the service only by a nested true for 1: rejected
 136: PASS F16 assertion expecting a nested true, record rebound to it: rejected
 137: PASS F17 correct numeric expectation, recorded actual fabricated with a nested true: rejected
 138: PASS F18 run file, record and service evidence all hold an overflowing number: rejected
 139: PASS F19 run file, record and service evidence all hold an integer beyond 2^53: rejected
 140: PASS F20 run file writes 100.000000000000001 where the client read and sent 100: rejected
 141: PASS F21 a checkpoint at an action count the run can never reach: rejected
 142: PASS F22 run file repeats an object key: rejected
 143: FORGERY CONTROLS: PASS
 144: 
 145: PASS control_wrong_assertion_rejected
 146: REJECTED control-wrong-assertion ['client exited 1', 'assertion 1 fails on recomputation: {"after_action": 1, "path": "warehouse.availableCapacity", "equals": 60} actual=20.0']
 147: PASS control: debug client refuses to run against a live service
 148: RUN HARNESS: FAIL
 149: 
 150: PASS benchmark_runs_and_records
 151: frames=13659 avg_fps=455.3 1%low=94.4 p99=5.06ms max=45.70ms stalls=0 adapter=NVIDIA GeForce GTX 1050 res=1920x1080
 152: BENCH RECORDED (record-only): C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\phase4\bench-selftest.json
 153: 
 154: PASS control_missing_bench_scene_refused
 155: BENCH FAILED TO RUN 4 {
 156:   "error": "benchmark scene not found: res://harness/does_not_exist.tscn",
 157:   "scene": "res://harness/does_not_exist.tscn"
 158: }
 159: 
 160: PHASE 4 CHECK: PASS

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths=@('"'receipts/R1/round1-codex.md','client/assets/ASSET_LOG.md','receipts/phase4/phase4-check.txt'); foreach("'$p in $paths){ Write-Output "FILE: $p"; $n=0; Get-Content -LiteralPath $p | ForEach-Object { $n++; '"'{0,4}: {1}' -f "'$n,$_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 2287ms:
FILE: receipts/R1/round1-codex.md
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
  11: session id: 01a12b6b-0c0a-7012-a41f-a865afd6e795
  12: --------
  13: user
  14: Read docs/checks/R1-REVIEW-PROMPT.md and follow it exactly.
  15: codex
  16: I�?Tll read the review prompt and follow its scope and verification requirements.
  17: exec
  18: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "Get-Content -LiteralPath 'docs/checks/R1-REVIEW-PROMPT.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0
  19:  succeeded in 618ms:
  20: C:\Users\Disaster Recovery 4\Documents\WindowsPowerShell\Microsoft.PowerShell_profile.ps1 : Cannot dot-source this 
  21: command because it was defined in a different language mode. To invoke this command without importing its contents, 
  22: omit the '.' operator.
  23: At line:1 char:1
  24: + . 'C:\Users\Disaster Recovery 4\Documents\WindowsPowerShell\Microsoft ...
  25: + ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  26:     + CategoryInfo          : InvalidOperation: (:) [Microsoft.PowerShell_profile.ps1], NotSupportedException
  27:     + FullyQualifiedErrorId : DotSourceNotSupported,Microsoft.PowerShell_profile.ps1
  28:  
  29: # R1 review brief (cross-vendor, lighting pass on the L1 home base)
  30: 
  31: This is a quality-assurance review of a lighting change: does the evidence prove the R1 step of docs/REALISM-GROWTH-PLAN.md, did anything other than the look change, and can the new checker fail?
  32: 
  33: You are an independent reviewer. L1 "Business profile and home base" was cleared by cross-vendor review round 5 (receipts/L1/round5-codex.md, reviewed head 71afd2a). R1 is the first realism step and changes only how the home base is lit. Two repositories: this one (Godot 4.7.2 client, tools, receipts) and the service worktree D:/ug-wt-rw-service (TypeScript, branch rw/uni-2951-service, commit b21b9322; unchanged by R1). The rule: ONE WORLD STATE, MANY RENDERERS. Rules live only in the service; the Godot client renders.
  34: 
  35: What changed (compare with 71afd2a: `git diff 71afd2a -- client tools docs`):
  36: - client/assets/environment/training_room_env.tres: from a flat colour background and constant ambient light to Godot's built-in PhysicalSkyMaterial sky (no downloaded file), ambient and reflected light from the sky, filmic tone map with exposure 1.3, SSAO, SDFGI, glow and light fog (density 0.004).
  37: - client/levels/l1_home_base/home_base.gd: the environment and sun moved into `build_environment()` and `build_sun()` so the audit checks the same objects the scene uses; the sun gains a warm colour, energy 1.3, angular distance 0.5 (soft shadows) and a 60 m shadow distance. Nothing else in the scene, HUD, meshes, materials or camera changed.
  38: - client/harness/look_audit.gd (new): checks each setting above and runs twelve controls, one per setting. On the pre-R1 environment it reports seven failures.
  39: - tools/run_level.py and client/debug/run_executor.gd: three filmed runs stalled on 11-12 October with no record (the client sent the first command and saved no frame; the film kept growing with an unchanged picture). The cause was not found; eight capped repeat runs did not stall. The filmed client now times out after 180 s instead of 600 s, its whole process tree is stopped, and the run executor prints a `RUN STEP` line before and after each wait so a stall shows where it stopped.
  40: - Evidence: receipts/R1/ holds the filmed run on the R1 commit (level-run.json, checkpoints/*.png; the film is hashed, not committed) and the benchmark before (l1-before-r1.json) and after (l1-after-r1.json) on the exported player at 1920x1080, record-only before L22 (PRF-22 thresholds 60 fps average, 45 fps 1 percent low). receipts/L1/checkpoints/*.png are the pre-R1 frames for comparison. The Phase 4 gate (receipts/phase4/) and the done-gate contract v7 (six criteria: the five L1 checks unchanged plus the look audit) ran on this commit.
  41: 
  42: Read only: docs/REALISM-GROWTH-PLAN.md, docs/checks/L1-exact-checks.md, docs/BRIEF.md, docs/HANDOFF.md (top section), client/assets/environment/training_room_env.tres, client/levels/l1_home_base/home_base.gd, client/harness/look_audit.gd, client/harness/scene_audit.gd, client/debug/run_executor.gd, tools/run_level.py, client/assets/ASSET_LOG.md, receipts/R1/* (open every PNG and compare with receipts/L1/checkpoints/*.png), receipts/phase4/phase4-check.txt. You may run the checkers and tools read-only into a temporary directory. Godot: C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe. Do not change tracked files.
  43: 
  44: Check each requirement and say whether the evidence supports it:
  45: 1. Look: compare each R1 checkpoint frame with its L1 frame. Are shadows, ambient occlusion and bounced light visible? Is anything harder to read than before (labels, HUD, areas, equipment), and is any area or label lost? Name what still makes the frame read as unreal.
  46: 2. Scope: did anything other than lighting change in the scene (meshes, materials, camera, HUD, labels, service, rules)? Do all L1 checks still pass unchanged on this commit?
  47: 3. Look audit: does it check the environment and sun the scene actually uses? Does each control fail for its own reason? Could a scene with a flat background, flat ambient light or hard shadows pass it?
  48: 4. Performance: are the before and after numbers measured the same way on the same build settings, and is any interference with the measurement disclosed? Do the after numbers stay above the PRF-22 thresholds?
  49: 5. The stall change: does the 180 s cap or the RUN STEP output weaken any check, or change what an accepted run proves? Is anything claimed as found that was not found?
  50: 6. Assets and spend: was any file downloaded, bought or generated? Is ASSET_LOG accurate? Any credential, publishing step, or real person or business.
  51: 
  52: Describe each finding as a plain test case: the input state, the expected result and the actual result, with file and line. Report numbered findings, each tagged BLOCKING or NOTE. Finish with exactly two lines: `VERDICT: CLEARED FOR USE` or `VERDICT: BLOCKED`, then `REVIEWED-HEAD: <full sha of git rev-parse HEAD>`.
  53: 
  54: exec
  55: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command 'git rev-parse HEAD; git status --short; git diff --stat 71afd2a -- client tools docs; git diff 71afd2a -- client tools docs' in C:\Users\Disaster Recovery 4\restoration-world-r0
  56: exec
  57: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$reviewPaths = @('"'docs/REALISM-GROWTH-PLAN.md','docs/checks/L1-exact-checks.md','docs/BRIEF.md','docs/HANDOFF.md','client/assets/environment/training_room_env.tres','client/levels/l1_home_base/home_base.gd','client/harness/look_audit.gd','client/harness/scene_audit.gd','client/debug/run_executor.gd','tools/run_level.py','client/assets/ASSET_LOG.md','receipts/phase4/phase4-check.txt'); foreach ("'$reviewPath in $reviewPaths) { Write-Output "FILE: $reviewPath"; $reviewLine = 0; Get-Content -LiteralPath $reviewPath | ForEach-Object { $reviewLine++; '"'{0,5} {1}' -f "'$reviewLine, $_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
  58: exec
  59: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "rg --files receipts/R1 receipts/L1/checkpoints; rg --files --hidden -g SKILL.md .codex/skills .agents/skills 'C:/Users/Disaster Recovery 4/.codex/skills/code-review'" in C:\Users\Disaster Recovery 4\restoration-world-r0
  60:  exited 1 in 419ms:
  61: receipts/L1/checkpoints\wide.png
  62: receipts/L1/checkpoints\office.png
  63: receipts/L1/checkpoints\equipment-bay.png
  64: receipts/R1\l1-home-base.service-evidence.json
  65: receipts/R1\l1-home-base.record.json
  66: receipts/R1\level-run.json
  67: receipts/R1\l1-after-r1.json
  68: receipts/R1\round1-codex.md
  69: receipts/R1\l1-before-r1.json
  70: receipts/R1\checkpoints\wide.png
  71: receipts/R1\checkpoints\office.png
  72: receipts/R1\checkpoints\equipment-bay.png
  73: rg: .codex/skills: The system cannot find the path specified. (os error 3)
  74: rg: .agents/skills: The system cannot find the path specified. (os error 3)
  75: C:/Users/Disaster Recovery 4/.codex/skills/code-review\SKILL.md
  76: 
  77:  succeeded in 684ms:
  78: 2fb38cfc00b1bac6844461d665629aa54bc09b65
  79: ?? receipts/R1/round1-codex.md
  80:  client/assets/ASSET_LOG.md                       |   2 +-
  81:  client/assets/environment/training_room_env.tres |  35 ++++++--
  82:  client/debug/run_executor.gd                     |  12 +++
  83:  client/harness/look_audit.gd                     | 106 +++++++++++++++++++++++
  84:  client/harness/look_audit.gd.uid                 |   1 +
  85:  client/levels/l1_home_base/home_base.gd          |  32 +++++--
  86:  docs/HANDOFF.md                                  |  14 ++-
  87:  docs/checks/R1-REVIEW-PROMPT.md                  |  24 +++++
  88:  tools/run_level.py                               |   7 +-
  89:  9 files changed, 216 insertions(+), 17 deletions(-)
  90: diff --git a/client/assets/ASSET_LOG.md b/client/assets/ASSET_LOG.md
  91: index 09cbe93..7855116 100644
  92: --- a/client/assets/ASSET_LOG.md
  93: +++ b/client/assets/ASSET_LOG.md
  94: @@ -7,7 +7,7 @@ Every asset: source, licence, spend. Brief decision 13: free inference only, no
  95:  | client/assets/kit/*.glb (5 room-kit pieces) | tools/build_room_kit.py, Blender 4.5, primitives | project-owned, no third-party content | kit-manifest.json: triangles, sha256 |
  96:  | client/assets/equipment/*.glb (air mover, dehumidifier, moisture meter) | tools/build_equipment.py, Blender 4.5, primitives | project-owned, no third-party content | equipment-manifest.json: triangles, sha256 |
  97:  | client/assets/theme/hud_theme.tres | written by hand | project-owned | loads as Theme in headless Godot |
  98: -| client/assets/environment/training_room_env.tres | written by hand | project-owned | loads as Environment in headless Godot |
  99: +| client/assets/environment/training_room_env.tres | written by hand; R1 (12 Oct 2026): Godot's built-in PhysicalSkyMaterial sky, sky ambient and reflections, filmic tone map, SSAO, SDFGI, glow, light fog | project-owned; no downloaded sky file (a Poly Haven HDRI still needs the founder's word) | client/harness/look_audit.gd checks every setting, twelve controls |
 100:  
 101:  | client/assets/textures/anti_slip_concrete_{diff,nor_gl,arm}_1k.jpg | Poly Haven asset `anti_slip_concrete` (Charlotte Baglioni), 1k jpg, https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/anti_slip_concrete/ | CC0 1.0 | textures-manifest.json: md5 equals the publisher's live md5 (tools/check_textures.py), sha256, bytes; physical size 2.5 m |
 102:  | client/assets/textures/beige_wall_001_{diff,nor_gl,arm}_1k.jpg | Poly Haven asset `beige_wall_001` (Dimitrios Savva photography, Rico Cilliers processing), 1k jpg, https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/beige_wall_001/ | CC0 1.0 | same check; physical size 3 m |
 103: diff --git a/client/assets/environment/training_room_env.tres b/client/assets/environment/training_room_env.tres
 104: index 8b0d75d..bf646bf 100644
 105: --- a/client/assets/environment/training_room_env.tres
 106: +++ b/client/assets/environment/training_room_env.tres
 107: @@ -1,9 +1,32 @@
 108: -[gd_resource type="Environment" format=3]
 109: +[gd_resource type="Environment" load_steps=3 format=3]
 110: +
 111: +[sub_resource type="PhysicalSkyMaterial" id="sky_material"]
 112: +rayleigh_coefficient = 2.0
 113: +mie_coefficient = 0.005
 114: +turbidity = 10.0
 115: +ground_color = Color(0.46, 0.42, 0.35, 1)
 116: +
 117: +[sub_resource type="Sky" id="sky"]
 118: +sky_material = SubResource("sky_material")
 119:  
 120:  [resource]
 121: -background_mode = 1
 122: -background_color = Color(0.55, 0.62, 0.70, 1)
 123: -ambient_light_source = 2
 124: -ambient_light_color = Color(0.85, 0.88, 0.92, 1)
 125: -ambient_light_energy = 0.8
 126: +background_mode = 2
 127: +sky = SubResource("sky")
 128: +ambient_light_source = 3
 129: +reflected_light_source = 2
 130:  tonemap_mode = 2
 131: +tonemap_exposure = 1.3
 132: +tonemap_white = 6.0
 133: +ssao_enabled = true
 134: +ssao_radius = 1.0
 135: +ssao_intensity = 2.0
 136: +sdfgi_enabled = true
 137: +sdfgi_use_occlusion = true
 138: +sdfgi_min_cell_size = 0.2
 139: +glow_enabled = true
 140: +glow_intensity = 0.4
 141: +glow_bloom = 0.05
 142: +fog_enabled = true
 143: +fog_light_color = Color(0.82, 0.84, 0.86, 1)
 144: +fog_density = 0.004
 145: +fog_sky_affect = 0.1
 146: diff --git a/client/debug/run_executor.gd b/client/debug/run_executor.gd
 147: index aa9c154..2a8bceb 100644
 148: --- a/client/debug/run_executor.gd
 149: +++ b/client/debug/run_executor.gd
 150: @@ -61,7 +61,9 @@ func _run(run_file: String, record_path: String) -> int:
 151:  	_checkpoint_dir = load("res://core/boot.gd").user_arg("--rw-checkpoints=")
 152:  	var scene := get_tree().current_scene
 153:  	if scene != null and scene.has_method("camera_ready"):
 154: +		_step("camera_ready start")
 155:  		await scene.camera_ready()  # the owner camera's opening move plays before the first command (L1 ACC-1c)
 156: +		_step("camera_ready done")
 157:  
 158:  	await _checkpoint(checkpoints, 0, checkpoints_hit)
 159:  	for i in actions.size():
 160: @@ -146,15 +148,19 @@ func _capture(name: String, view: String) -> void:
 161:  	var scene := get_tree().current_scene
 162:  	if scene == null:
 163:  		return
 164: +	_step("capture %s: camera to %s" % [name, view])
 165:  	if view != "" and scene.has_method("show_view"):
 166:  		await scene.show_view(view)
 167: +	_step("capture %s: refresh" % name)
 168:  	if scene.has_method("refresh"):
 169:  		await scene.refresh()
 170:  	if scene.has_method("displayed_state"):
 171:  		_display[name] = scene.displayed_state()
 172:  	if DisplayServer.get_name() == "headless":
 173:  		return
 174: +	_step("capture %s: waiting for the frame to draw" % name)
 175:  	await RenderingServer.frame_post_draw
 176: +	_step("capture %s: frame drawn" % name)
 177:  	var img := get_viewport().get_texture().get_image()
 178:  	img.save_png(_checkpoint_dir.path_join(name + ".png"))
 179:  
 180: @@ -188,3 +194,9 @@ func _write(record_path: String) -> void:
 181:  	var f := FileAccess.open(record_path, FileAccess.WRITE)
 182:  	f.store_string(JSON.stringify(_record, "  "))
 183:  	f.close()
 184: +
 185: +
 186: +## One line per wait in the filmed run, with the engine frame, so a stalled run shows which wait it stopped at in
 187: +## run_level.py's client output (three filmed runs stalled on 11-12 Oct with no record; cause not yet found).
 188: +func _step(what: String) -> void:
 189: +	print("RUN STEP f=%d %s" % [Engine.get_process_frames(), what])
 190: diff --git a/client/harness/look_audit.gd b/client/harness/look_audit.gd
 191: new file mode 100644
 192: index 0000000..60f2a18
 193: --- /dev/null
 194: +++ b/client/harness/look_audit.gd
 195: @@ -0,0 +1,106 @@
 196: +extends SceneTree
 197: +## Look audit for the L1 home base lighting (R1, docs/REALISM-GROWTH-PLAN.md). Run:
 198: +##   <godot console exe> --headless --path client --script res://harness/look_audit.gd [-- --control]
 199: +## Checks the environment and sun that RWHomeBase.build_environment() and build_sun() give the scene:
 200: +##   - the background is a sky drawn by a PhysicalSkyMaterial (built in; no downloaded file);
 201: +##   - ambient and reflected light come from that sky, not from a flat colour;
 202: +##   - filmic tone map; SSAO, SDFGI and glow on; fog on and light (density above 0, at most MAX_FOG);
 203: +##   - the sun casts shadows with a soft edge (angular distance above 0).
 204: +## This proves the settings, not the look; the filmed checkpoint frames carry the look.
 205: +## `--control` plants one change per setting and fails unless each raises its own named finding.
 206: +## Exit 0 = pass, 1 = a check failed, 2 = could not run.
 207: +
 208: +const MAX_FOG := 0.01
 209: +
 210: +var fails: Array[String] = []
 211: +
 212: +
 213: +func _fail(msg: String) -> void:
 214: +	fails.append(msg)
 215: +	printerr("FAIL: ", msg)
 216: +
 217: +
 218: +func _init() -> void:
 219: +	var env_node := RWHomeBase.build_environment()
 220: +	var sun := RWHomeBase.build_sun()
 221: +	if env_node.environment == null:
 222: +		printerr("environment missing: ", RWHomeBase.ENVIRONMENT)
 223: +		env_node.free()
 224: +		sun.free()
 225: +		quit(2)
 226: +		return
 227: +	audit(env_node.environment, sun, "home base")
 228: +	if "--control" in OS.get_cmdline_user_args():
 229: +		_controls(env_node.environment, sun)
 230: +	env_node.free()
 231: +	sun.free()
 232: +	if fails.is_empty():
 233: +		print("LOOK AUDIT: PASS")
 234: +		quit(0)
 235: +	else:
 236: +		print("LOOK AUDIT: FAIL (", fails.size(), " problems)")
 237: +		quit(1)
 238: +
 239: +
 240: +func audit(env: Environment, sun: DirectionalLight3D, label: String) -> void:
 241: +	if env.background_mode != Environment.BG_SKY or env.sky == null:
 242: +		_fail("%s: background is not a sky" % label)
 243: +	elif not env.sky.sky_material is PhysicalSkyMaterial:
 244: +		_fail("%s: sky is not drawn by a PhysicalSkyMaterial" % label)
 245: +	if env.ambient_light_source != Environment.AMBIENT_SOURCE_SKY:
 246: +		_fail("%s: ambient light does not come from the sky" % label)
 247: +	if env.reflected_light_source != Environment.REFLECTION_SOURCE_SKY:
 248: +		_fail("%s: reflections do not come from the sky" % label)
 249: +	if env.tonemap_mode != Environment.TONE_MAPPER_FILMIC:
 250: +		_fail("%s: tone map is not filmic" % label)
 251: +	if not env.ssao_enabled:
 252: +		_fail("%s: SSAO is off" % label)
 253: +	if not env.sdfgi_enabled:
 254: +		_fail("%s: SDFGI is off" % label)
 255: +	if not env.glow_enabled:
 256: +		_fail("%s: glow is off" % label)
 257: +	if not env.fog_enabled:
 258: +		_fail("%s: fog is off" % label)
 259: +	elif env.fog_density <= 0.0 or env.fog_density > MAX_FOG:
 260: +		_fail("%s: fog density %.4f is not in (0, %.2f]" % [label, env.fog_density, MAX_FOG])
 261: +	if not sun.shadow_enabled:
 262: +		_fail("%s: sun casts no shadows" % label)
 263: +	if sun.light_angular_distance <= 0.0:
 264: +		_fail("%s: sun shadows have a hard edge (angular distance 0)" % label)
 265: +
 266: +
 267: +func _controls(base_env: Environment, base_sun: DirectionalLight3D) -> void:
 268: +	var before := fails.size()
 269: +	audit(base_env, base_sun, "<control baseline>")
 270: +	if fails.size() != before:
 271: +		_fail("control baseline: the unchanged environment produced findings")
 272: +	var cases := [
 273: +		["flat colour background", func(e: Environment, _s: DirectionalLight3D) -> void: e.background_mode = Environment.BG_COLOR, "background is not a sky"],
 274: +		["procedural sky instead of physical", func(e: Environment, _s: DirectionalLight3D) -> void: e.sky.sky_material = ProceduralSkyMaterial.new(), "PhysicalSkyMaterial"],
 275: +		["flat ambient colour", func(e: Environment, _s: DirectionalLight3D) -> void: e.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR, "ambient light"],
 276: +		["reflections off", func(e: Environment, _s: DirectionalLight3D) -> void: e.reflected_light_source = Environment.REFLECTION_SOURCE_DISABLED, "reflections"],
 277: +		["linear tone map", func(e: Environment, _s: DirectionalLight3D) -> void: e.tonemap_mode = Environment.TONE_MAPPER_LINEAR, "tone map"],
 278: +		["SSAO off", func(e: Environment, _s: DirectionalLight3D) -> void: e.ssao_enabled = false, "SSAO is off"],
 279: +		["SDFGI off", func(e: Environment, _s: DirectionalLight3D) -> void: e.sdfgi_enabled = false, "SDFGI is off"],
 280: +		["glow off", func(e: Environment, _s: DirectionalLight3D) -> void: e.glow_enabled = false, "glow is off"],
 281: +		["fog off", func(e: Environment, _s: DirectionalLight3D) -> void: e.fog_enabled = false, "fog is off"],
 282: +		["fog thick enough to hide the yard", func(e: Environment, _s: DirectionalLight3D) -> void: e.fog_density = 0.05, "fog density"],
 283: +		["sun shadows off", func(_e: Environment, s: DirectionalLight3D) -> void: s.shadow_enabled = false, "no shadows"],
 284: +		["hard-edged sun shadows", func(_e: Environment, s: DirectionalLight3D) -> void: s.light_angular_distance = 0.0, "hard edge"],
 285: +	]
 286: +	for c in cases:
 287: +		var env: Environment = base_env.duplicate(true)
 288: +		var sun: DirectionalLight3D = base_sun.duplicate()
 289: +		(c[1] as Callable).call(env, sun)
 290: +		var from := fails.size()
 291: +		audit(env, sun, "<control: %s>" % c[0])
 292: +		var found := false
 293: +		for i in range(from, fails.size()):
 294: +			if fails[i].contains(c[2]):
 295: +				found = true
 296: +		fails.resize(from)
 297: +		sun.free()
 298: +		if found:
 299: +			print("control %s: caught" % c[0])
 300: +		else:
 301: +			_fail("control not caught: %s (no finding containing '%s')" % [c[0], c[2]])
 302: diff --git a/client/harness/look_audit.gd.uid b/client/harness/look_audit.gd.uid
 303: new file mode 100644
 304: index 0000000..3e86174
 305: --- /dev/null
 306: +++ b/client/harness/look_audit.gd.uid
 307: @@ -0,0 +1 @@
 308: +uid://donasdgwn7cwc
 309: diff --git a/client/levels/l1_home_base/home_base.gd b/client/levels/l1_home_base/home_base.gd
 310: index e13f749..de47afc 100644
 311: --- a/client/levels/l1_home_base/home_base.gd
 312: +++ b/client/levels/l1_home_base/home_base.gd
 313: @@ -48,6 +48,7 @@ const VIEWS := {
 314:  	"office": [Vector3(2.0, 9.0, 6.5), Vector3(2.0, 0.0, 2.0), 50.0],
 315:  	"equipment-bay": [Vector3(6.0, 8.0, 6.5), Vector3(6.0, 0.0, 2.0), 50.0],
 316:  }
 317: +const ENVIRONMENT := "res://assets/environment/training_room_env.tres"
 318:  const TILT_ZOOM_S := 3.0
 319:  const VIEW_MOVE_S := 1.0
 320:  const REFRESH_S := 1.0
 321: @@ -67,13 +68,8 @@ var _moving := false
 322:  
 323:  func _ready() -> void:
 324:  	add_child(build_world())
 325: -	var env := WorldEnvironment.new()
 326: -	env.environment = load("res://assets/environment/training_room_env.tres")
 327: -	add_child(env)
 328: -	var sun := DirectionalLight3D.new()
 329: -	sun.rotation_degrees = Vector3(-55, 35, 0)
 330: -	sun.shadow_enabled = true
 331: -	add_child(sun)
 332: +	add_child(build_environment())
 333: +	add_child(build_sun())
 334:  	_cam = Camera3D.new()
 335:  	add_child(_cam)
 336:  	_cam.make_current()
 337: @@ -93,6 +89,28 @@ func _ready() -> void:
 338:  	await show_view("wide", TILT_ZOOM_S)
 339:  
 340:  
 341: +## The sky, ambient light, tone map and post effects (R1 lighting pass). The look audit (harness/look_audit.gd) checks it.
 342: +static func build_environment() -> WorldEnvironment:
 343: +	var env := WorldEnvironment.new()
 344: +	env.name = "Environment"
 345: +	env.environment = load(ENVIRONMENT)
 346: +	return env
 347: +
 348: +
 349: +## Late-morning Queensland sun: warm, soft-edged shadows (angular distance), shadows out to the vehicle area.
 350: +## The physical sky takes its sun position and colour from this light.
 351: +static func build_sun() -> DirectionalLight3D:
 352: +	var sun := DirectionalLight3D.new()
 353: +	sun.name = "Sun"
 354: +	sun.rotation_degrees = Vector3(-55, 35, 0)
 355: +	sun.light_color = Color(1.0, 0.96, 0.9)
 356: +	sun.light_energy = 1.3
 357: +	sun.light_angular_distance = 0.5
 358: +	sun.shadow_enabled = true
 359: +	sun.directional_shadow_max_distance = 60.0
 360: +	return sun
 361: +
 362: +
 363:  ## Builds the geometry and the five area anchors with their labels. Deterministic; needs no scene tree or service.
 364:  func build_world() -> Node3D:
 365:  	var world := Node3D.new()
 366: diff --git a/docs/HANDOFF.md b/docs/HANDOFF.md
 367: index 5eaf5d0..e051084 100644
 368: --- a/docs/HANDOFF.md
 369: +++ b/docs/HANDOFF.md
 370: @@ -1,6 +1,17 @@
 371:  # HANDOFF �?" Restoration World
 372:  
 373: -## Session 5, part 2: L1 built (read this first)
 374: +## Session 6: R1 lighting pass (read this first)
 375: +
 376: +Founder goal in force: growth, expansion and realism (docs/REALISM-GROWTH-PLAN.md). L1 is CLEARED (round 5, below). R1, the first realism step, relights the home base only. Done-gate contract v7 (w_207b1d16370b): the five L1 checks unchanged plus C6, the look audit.
 377: +
 378: +- Environment: Godot's built-in physical sky (no download), sky ambient and reflections, filmic tone map (exposure 1.3), SSAO, SDFGI, glow, light fog. Sun: warm, energy 1.3, angular distance 0.5 (soft shadows), 60 m shadow distance. home_base.gd now builds both in build_environment() and build_sun(); nothing else in the scene changed.
 379: +- client/harness/look_audit.gd (new): checks each setting, twelve controls; on the pre-R1 environment it reports seven failures (exit 1).
 380: +- Benchmark before R1, current build, home base scene: 144.9 fps average, 138.2 fps 1 percent low, 0 stalls, worst frame 57.7 ms (two short headless audit runs overlapped the measurement; the average equals the earlier L1 record). After: receipts/R1/l1-after-r1.json.
 381: +- Filmed-run stalls: three runs (23:20, 23:32, 00:11) sent the first command and saved no frame. Cause not found; eight capped repeat runs did not stall. The client timeout is now 180 s and the run executor prints RUN STEP lines around every wait.
 382: +- Follow-ups found: the camera looks down past the yard into a flat grey void (the physical sky's ground); a ground beyond the yard needs an audited kit tile. The R1 review brief is docs/checks/R1-REVIEW-PROMPT.md.
 383: +- L2 exact checks are drafted; they are committed to docs/checks/ separately after the R1 review, for the founder to approve before L2 is built.
 384: +
 385: +## Session 5, part 2: L1 built
 386:  
 387:  Founder decisions this part: all six Poly Haven texture files OK (recorded per file in textures-manifest.json, commit 98ad4dd) and "go ahead with L1". All local; nothing pushed, merged, published or paid for. The shell was locked out once by a cwd drift into client/; the founder made a temporary junction client\docs -> docs, the shell was moved back to the root and the junction was removed (Python os.rmdir; docs/ intact, 39 files).
 388:  
 389: @@ -20,6 +31,7 @@ L1 (UNI-2953) per docs/checks/L1-exact-checks.md, built and checked:
 390:  - Round 3 fixes (client commit after 2b12e91; service b21b9322): (1) scene_audit.gd fails any VisualInstance3D in the world that is not a MeshInstance3D or a Label3D; controls: a CSGBox3D, a MultiMesh of boxes. Notes fixed too: the geometry hash covers the primitive type (control: the floor arrays drawn as lines); run_level.py walks every frame's JPEG marker segments (lengths must chain; quantisation and Huffman tables; frame header at 1920x1080; a scan with at least 1 KiB of data; end marker; controls: markers around padding, a well-formed JPEG at half resolution; the real film still passes); world-service.ts deep-freezes every attempt entry (test writes to input and state, both throw; shown to fail without the fix); counts and the "every mesh" wording corrected here, in L1-exact-checks and ASSET_LOG. Not changed: address and time-zone coverage (notes 3, 4) stays as the manifest words it, AU or NZ only, per-state zones. Scene audit: 15 controls caught; filmed run: 13 controls; 118 service tests. Round 4 follows.
 391:  - Cross-vendor review round 4 (receipts/L1/round4-codex.md, REVIEWED-HEAD 7b4843f; started by the Phase 4 harness session at the founder's request, committed here): `VERDICT: BLOCKED`, one BLOCKING finding: the film check walked JPEG segments without decoding, so 60 hollow payloads (empty tables, size-only frame header, padding for a scan) passed while a decoder rejects them. Notes: the scene controls after the path-takeover control also reported a floor-material mismatch (6); address validation is format only (3); material equality compares texture paths, not pixels (5); RUL-1 is checked at checkpoints (8). Round 3 finding confirmed resolved; 15 scene controls and 13 run controls pass.
 392:  - Round 4 fixes: (1) client/harness/film_decode.gd decodes every frame chunk with Godot's JPEG decoder and requires 1920x1080 and at least 50 colours on a 64 x 36 sample grid (the L1 film's poorest frame shows 106; a decodable JPEG whose scan is padding shows 5); run_level.py uses it in place of the Python structure walk, failing closed if Godot cannot run; controls: the reviewer's hollow payloads, a decodable JPEG at half resolution, a decodable JPEG with no picture (fifteen run controls in all). (2) scene_audit.gd gives the floor path back to the original material after the takeover control and audits an untouched world to prove nothing leaked. (3) run_level.py stops the whole Godot process tree if the filmed client times out (the WinGet shim had left the engine running after a timeout; two verifies hung at 23:20 and 23:32 on 11 Oct, cause not found, a direct run of the same recipe in the gate environment passed in 43.5 s). Round 5 follows.
 393: +- L1 CLEARED. Cross-vendor review round 5 (receipts/L1/round5-codex.md, REVIEWED-HEAD 71afd2a): `VERDICT: CLEARED FOR USE`, no blocking finding. Evidence bound to that head: filmed run on bfc5bc2 (ACCEPTED, 281 frames all decoded, 15 run controls; only receipt files changed after filming), Phase 4 gate 14/14, donectl verify PASS with C1 to C5 PROVEN, service b21b9322 (118 tests). Notes carried as follow-ups, none blocking: address validation is format only (postcode 0000 accepted; the accented NZ region Manawat��-Whanganui is refused); display snapshots are checked at checkpoints, not every frame; the scene audit hash ignores blend shapes (no bypass shown); png_check does not verify PNG checksums (the receipt PNGs decode); one service test title names time-zone, stat and area tampering but exercises currency and homeBase only. Under the manifest DONE rule L1 now has every item; the founder accepting this receipt closes it. Pushing needs ship.py with a review of the exact commit pushed; HEAD carries receipt and HANDOFF commits after 71afd2a, so pushing HEAD needs a fresh review, or 71afd2a is pushed itself.
 394:  - Founder goal set this part: growth, expansion and realism. Plan written at docs/REALISM-GROWTH-PLAN.md (draft v0.1; free lighting pass first, then L2; decisions D1 to D4 listed there). The `/spm` skill is user-invoked only, so the plan was written as ordinary work.
 395:  
 396:  Open from L1: the dehumidifier prop renders dark from every side (faces likely inside-out in tools/build_equipment.py); left as a follow-up because the equipment files are reviewed Phase 5 artefacts. No vehicle mesh exists; the vehicle area is a labelled slab. Equipment props still have no UVs or textures.
 397: diff --git a/docs/checks/R1-REVIEW-PROMPT.md b/docs/checks/R1-REVIEW-PROMPT.md
 398: new file mode 100644
 399: index 0000000..36934c6
 400: --- /dev/null
 401: +++ b/docs/checks/R1-REVIEW-PROMPT.md
 402: @@ -0,0 +1,24 @@
 403: +# R1 review brief (cross-vendor, lighting pass on the L1 home base)
 404: +
 405: +This is a quality-assurance review of a lighting change: does the evidence prove the R1 step of docs/REALISM-GROWTH-PLAN.md, did anything other than the look change, and can the new checker fail?
 406: +
 407: +You are an independent reviewer. L1 "Business profile and home base" was cleared by cross-vendor review round 5 (receipts/L1/round5-codex.md, reviewed head 71afd2a). R1 is the first realism step and changes only how the home base is lit. Two repositories: this one (Godot 4.7.2 client, tools, receipts) and the service worktree D:/ug-wt-rw-service (TypeScript, branch rw/uni-2951-service, commit b21b9322; unchanged by R1). The rule: ONE WORLD STATE, MANY RENDERERS. Rules live only in the service; the Godot client renders.
 408: +
 409: +What changed (compare with 71afd2a: `git diff 71afd2a -- client tools docs`):
 410: +- client/assets/environment/training_room_env.tres: from a flat colour background and constant ambient light to Godot's built-in PhysicalSkyMaterial sky (no downloaded file), ambient and reflected light from the sky, filmic tone map with exposure 1.3, SSAO, SDFGI, glow and light fog (density 0.004).
 411: +- client/levels/l1_home_base/home_base.gd: the environment and sun moved into `build_environment()` and `build_sun()` so the audit checks the same objects the scene uses; the sun gains a warm colour, energy 1.3, angular distance 0.5 (soft shadows) and a 60 m shadow distance. Nothing else in the scene, HUD, meshes, materials or camera changed.
 412: +- client/harness/look_audit.gd (new): checks each setting above and runs twelve controls, one per setting. On the pre-R1 environment it reports seven failures.
 413: +- tools/run_level.py and client/debug/run_executor.gd: three filmed runs stalled on 11-12 October with no record (the client sent the first command and saved no frame; the film kept growing with an unchanged picture). The cause was not found; eight capped repeat runs did not stall. The filmed client now times out after 180 s instead of 600 s, its whole process tree is stopped, and the run executor prints a `RUN STEP` line before and after each wait so a stall shows where it stopped.
 414: +- Evidence: receipts/R1/ holds the filmed run on the R1 commit (level-run.json, checkpoints/*.png; the film is hashed, not committed) and the benchmark before (l1-before-r1.json) and after (l1-after-r1.json) on the exported player at 1920x1080, record-only before L22 (PRF-22 thresholds 60 fps average, 45 fps 1 percent low). receipts/L1/checkpoints/*.png are the pre-R1 frames for comparison. The Phase 4 gate (receipts/phase4/) and the done-gate contract v7 (six criteria: the five L1 checks unchanged plus the look audit) ran on this commit.
 415: +
 416: +Read only: docs/REALISM-GROWTH-PLAN.md, docs/checks/L1-exact-checks.md, docs/BRIEF.md, docs/HANDOFF.md (top section), client/assets/environment/training_room_env.tres, client/levels/l1_home_base/home_base.gd, client/harness/look_audit.gd, client/harness/scene_audit.gd, client/debug/run_executor.gd, tools/run_level.py, client/assets/ASSET_LOG.md, receipts/R1/* (open every PNG and compare with receipts/L1/checkpoints/*.png), receipts/phase4/phase4-check.txt. You may run the checkers and tools read-only into a temporary directory. Godot: C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe. Do not change tracked files.
 417: +
 418: +Check each requirement and say whether the evidence supports it:
 419: +1. Look: compare each R1 checkpoint frame with its L1 frame. Are shadows, ambient occlusion and bounced light visible? Is anything harder to read than before (labels, HUD, areas, equipment), and is any area or label lost? Name what still makes the frame read as unreal.
 420: +2. Scope: did anything other than lighting change in the scene (meshes, materials, camera, HUD, labels, service, rules)? Do all L1 checks still pass unchanged on this commit?
 421: +3. Look audit: does it check the environment and sun the scene actually uses? Does each control fail for its own reason? Could a scene with a flat background, flat ambient light or hard shadows pass it?
 422: +4. Performance: are the before and after numbers measured the same way on the same build settings, and is any interference with the measurement disclosed? Do the after numbers stay above the PRF-22 thresholds?
 423: +5. The stall change: does the 180 s cap or the RUN STEP output weaken any check, or change what an accepted run proves? Is anything claimed as found that was not found?
 424: +6. Assets and spend: was any file downloaded, bought or generated? Is ASSET_LOG accurate? Any credential, publishing step, or real person or business.
 425: +
 426: +Describe each finding as a plain test case: the input state, the expected result and the actual result, with file and line. Report numbered findings, each tagged BLOCKING or NOTE. Finish with exactly two lines: `VERDICT: CLEARED FOR USE` or `VERDICT: BLOCKED`, then `REVIEWED-HEAD: <full sha of git rev-parse HEAD>`.
 427: diff --git a/tools/run_level.py b/tools/run_level.py
 428: index 25bf999..386aeca 100644
 429: --- a/tools/run_level.py
 430: +++ b/tools/run_level.py
 431: @@ -35,6 +35,9 @@ import check_completion  # noqa: E402
 432:  import run_harness as rh  # noqa: E402
 433:  
 434:  WIDTH, HEIGHT, FPS = 1920, 1080, 30
 435: +# A filmed L1 run takes about 20 s (55 s inside the done gate). Three runs stalled on 11-12 Oct without a cause found;
 436: +# a short cap turns a stall into a fast failure, and the client's RUN STEP lines show where it stopped.
 437: +CLIENT_TIMEOUT_S = 180
 438:  MIN_FRAMES = 60           # two seconds of film at FPS
 439:  MIN_COLOURS = 200         # a rendered home base has far more; a blank or single-colour frame has one
 440:  NONE = "-"
 441: @@ -55,12 +58,12 @@ def run_client_filmed(run_file, record, service_url, out):
 442:              f"--rw-checkpoints={cp_dir}"]
 443:      proc = subprocess.Popen(args, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
 444:      try:
 445: -        out, _ = proc.communicate(timeout=600)
 446: +        out, _ = proc.communicate(timeout=CLIENT_TIMEOUT_S)
 447:      except subprocess.TimeoutExpired:
 448:          # The WinGet shim starts the engine as a child; killing only the shim leaves the engine filming (11 Oct).
 449:          subprocess.run(["taskkill", "/PID", str(proc.pid), "/T", "/F"], capture_output=True)
 450:          out, _ = proc.communicate()
 451: -        out = (out or "") + "\nclient timed out after 600 s; process tree stopped"
 452: +        out = (out or "") + f"\nclient timed out after {CLIENT_TIMEOUT_S} s; process tree stopped"
 453:      return subprocess.CompletedProcess(args, proc.returncode, out, ""), avi, cp_dir
 454:  
 455:  
 456: 
 457:  succeeded in 947ms:
 458: FILE: docs/REALISM-GROWTH-PLAN.md
 459:     1 # Realism, growth and expansion plan (draft v0.1, 11 October 2026)
 460:     2 
 461:     3 Founder ask (goal set in session 5): growth, expansion, and graphic updates toward realism, so the game becomes
 462:     4 something people want to play and make part of their learning journey.
 463:     5 
 464:     6 This is a plan, not a build. It changes no level, no rule and no asset. Everything below stays inside the BRIEF:
 465:     7 one world state, many renderers (the service owns every rule); fictional data; included free inference only,
 466:     8 no spend, no metered or rented compute (decision 13); under 150,000 triangles on screen and 2 GB of textures
 467:     9 resident; levels only as the manifest defines them. Where a step needs a founder decision it is marked D-n.
 468:    10 
 469:    11 ## Where we are (facts from the receipts)
 470:    12 
 471:    13 - L1 is built and filmed: a textured concrete and beige-wall home base, five labelled areas, seven equipment
 472:    14   props, HUD with six nav items and four stats, owner camera tilt-and-zoom. Scene budget used: 1,032 of
 473:    15   150,000 triangles. Frame rate on this PC at 1080p: 144.9 fps average, 0 stalls (record-only).
 474:    16 - Review round 1 returned BLOCKED on checker gaps, not on look. Round 2 is running on eb1b569.
 475:    17 - The equipment props are procedural stand-ins (boxes); the dehumidifier renders dark (faces inside-out).
 476:    18   No vehicle mesh. No sky, no shadows from a real sky, flat ambient light. This is why the game reads as a
 477:    19   diagram, not a place.
 478:    20 
 479:    21 ## What "realism" means here, in plain words
 480:    22 
 481:    23 A frame should look like a photo of a real Queensland restoration yard on a weekday: sunlight with soft
 482:    24 shadows, a sky, worn concrete, equipment with real proportions and labels, a van, dust in the air, and a HUD
 483:    25 that looks like a business tool. Players should recognise the equipment from their own job.
 484:    26 
 485:    27 Three things make that happen, in order of effect per hour of work:
 486:    28 
 487:    29 1. Light and sky (biggest change, lowest cost). Today: flat colour background, constant ambient. Godot 4.7
 488:    30    can do, for free, with no new assets: a sun with soft shadows, sky-based ambient light from an HDRI, screen
 489:    31    space ambient occlusion (corners get dark), SDFGI (light bounces off the walls), glow, a filmic tone map,
 490:    32    and a touch of fog. One Poly Haven HDRI sky (CC0, same licence as our textures) gives real reflections and
 491:    33    sky light. Expected result: the same L1 scene looks like a photo instead of a drawing.
 492:    34 2. Real props (medium cost, biggest recognition win). Replace the box stand-ins with CC0 models (Poly Haven
 493:    35    has 3D models under the same CC0 terms as its textures) and Blender-built equipment to real dimensions,
 494:    36    then add decals and labels (brand-free). A van for the vehicle area. Worn-edge and dirt layers on the kit.
 495:    37 3. Detail and life (ongoing). Signage, pallets, hoses, cables, a whiteboard with the day's jobs from the
 496:    38    service state, moisture-map boards, weather from the service's time zone (rain in Brisbane at 3 pm).
 497:    39    Every visible fact must come from the service, so each of these is a renderer of state, never a rule.
 498:    40 
 499:    41 ## The free path (no decision needed, no spend)
 500:    42 
 501:    43 | Step | What changes | Evidence that it worked |
 502:    44 |---|---|---|
 503:    45 | R1 Lighting pass on L1 | New Environment: HDRI sky (Poly Haven, CC0), sun shadows, SSAO, SDFGI, filmic tone map, light fog; camera exposure | Same filmed run; checkpoint PNGs re-filmed; benchmark stays over PRF-22 (60 fps avg, 45 fps 1 percent low) |
 504:    46 | R2 Equipment to real scale | Blender-built air mover, dehumidifier, moisture meter at real dimensions, with UVs and the kit material rule; fix the inside-out dehumidifier | check_kit and scene audit pass; triangle count recorded; ASSET_LOG per file |
 505:    47 | R3 Kit wear | Second texture set per surface (edge wear, grime) from Poly Haven; material audit extended to the new slots | material audit controls caught |
 506:    48 | R4 Photo mode | Camera views for the review frames: wide, each area, close-up; already in home_base.gd VIEWS | Frames per view in receipts |
 507:    49 
 508:    50 ## Steps that need a founder decision
 509:    51 
 510:    52 - D1 Poly Haven 3D models as an approved source. BRIEF lists Poly Haven for textures and skies only.
 511:    53   Recommendation: approve, same CC0 licence, logged per file like the textures.
 512:    54 - D2 The seven art quality-bar points. The manifest and blueprint cite them for L18, L19 and L21, but no
 513:    55   document in this repo lists them. They must be written down before any art is judged. Recommendation:
 514:    56   draft them from Spec 03 next session and ratify as a manifest wording change (no level change).
 515:    57 - D3 Included free inference for props. Decision 13 allows it; this repo denies the generation MCP servers
 516:    58   (artlist, higgsfield, minimax) in its settings, so any generated prop would be made outside this repo and
 517:    59   imported with its licence logged. Recommendation: Blender and CC0 first; generation only for things
 518:    60   Blender cannot do cheaply (fabric, cluttered shelves), each logged with provider terms.
 519:    61 - D4 Anything paid stays banned (stop condition 1). No decision needed unless the founder wants to change it.
 520:    62 
 521:    63 ## Growth and expansion: what to build next, in manifest order
 522:    64 
 523:    65 The manifest is ratified; growth means finishing Tier A (the owner slice, L1 to L8) so there is a game loop
 524:    66 to play, then the levels that make the world bigger.
 525:    67 
 526:    68 1. L2 Technician claim (prerequisite L1). The first job: a water-loss site, moisture zones on film, a
 527:    69    decision card with four options, consequences from the service, return to home base with the change
 528:    70    visible. This is the moment the game becomes a game.
 529:    71 2. L3 Workforce and recruitment, L4 baseline and first resource decision, L5 claim management.
 530:    72 3. L6 Regional map, Queensland: zoom from Australia to Queensland, claims as markers from service state.
 531:    73    This is the expansion level: it makes the world feel bigger than one yard.
 532:    74 4. L8 Business coaching session: the first-session loop (business confirmed, warehouse seen, person invited,
 533:    75    baseline seen, one decision, growth effect, next step) in one sitting, no registration wall.
 534:    76 5. L14 Growth, finances, succession and branches; L15 Equipment and supplier bay: the business grows on
 535:    77    screen (second branch, bigger bay).
 536:    78 6. L21 Art direction pass and L22 Performance: the formal realism gate. R1 to R4 above are done early so
 537:    79    L21 is a check, not a rebuild.
 538:    80 
 539:    81 Learning journey: every level already maps to Spec 03 pathways (PLAYER_PATHWAY_MAP.md). Realism serves it
 540:    82 by making the simulated workplace recognisable; the evidence ladder (LEARNED to VERIFIED) and the rule that
 541:    83 simulation never creates professional status do not change.
 542:    84 
 543:    85 ## Order of work, next sessions
 544:    86 
 545:    87 1. Finish L1: round 2 verdict, receipts, HANDOFF. (In progress.)
 546:    88 2. R1 lighting pass on L1 as its own commit with the full gate, verify and review (it changes tracked
 547:    89    code, so it binds a new review). Record frame rate before and after.
 548:    90 3. Write L2 exact checks (docs/checks/L2-exact-checks.md) and show them before building, per the manifest
 549:    91    rule. Build L2.
 550:    92 4. R2 equipment at real scale alongside L2 (the claim site needs the same equipment).
 551:    93 5. D2 quality-bar points drafted for ratification.
 552:    94 
 553:    95 ## Risks
 554:    96 
 555:    97 - R-a Realism features cost frame time. SDFGI and SSAO are the expensive ones; PRF-22 (60 fps average,
 556:    98   45 fps 1 percent low at 1080p medium) is the limit, measured by the existing benchmark, record-only until
 557:    99   L22. Mitigation: presets (L22) and measure after every pass.
 558:   100 - R-b Look drifts from the rule "nothing shown that the service does not hold". Mitigation: decorative
 559:   101   detail is allowed; any number, name, state or weather must come from state (NEG-6 already flags a
 560:   102   decorative region with no operational data).
 561:   103 - R-c Asset provenance. Every file logged in ASSET_LOG with source and licence, md5 against the publisher
 562:   104   where one exists (the texture check already does this).
 563: FILE: docs/checks/L1-exact-checks.md
 564:     1 # L1 ���?" Business profile and home base: exact checks
 565:     2 
 566:     3 Approved by the founder ("go ahead with L1", 11 October 2026) and built in session 5. Evidence per check is in receipts/L1/ (frames, level-run.json, record, service evidence) and docs/HANDOFF.md; the cross-vendor review brief is checks/L1-REVIEW-PROMPT.md. Nothing here is DONE until the filmed run is ACCEPTED and the review returns CLEARED FOR USE.
 567:     4 
 568:     5 ## Setup
 569:     6 - Fictional business profile only: name, Australian address, AUD, local time (Australia/Brisbane).
 570:     7 - Test identity only. No real person, no real business.
 571:     8 
 572:     9 ## Checks
 573:    10 - ACC-1a Create profile. Pass: profile saved with an Australian address; currency AUD; time zone set. Fail: any missing field, or a non-AU/NZ address is accepted.
 574:    11 - ACC-1b Open home base. Pass: office, dispatch, equipment bay, vehicle area and drying storage all visible in the film at the first checkpoint. Fail: any of the five missing or shown as placeholder cubes.
 575:    12 - ACC-1c Owner camera. Pass: a wide shot tilts and zooms to the building within the run. Fail: camera stays fixed or cuts.
 576:    13 - ACC-1d HUD. Pass: six-item top nav (Home Base, Missions, Training, Business, Community, Opportunities) and four-stat header visible. Fail: any item missing or renamed.
 577:    14 - RUL-1 Service owns state. Pass: home base state read from the service matches the client display. Fail: the client shows a value the service does not hold.
 578:    15 - NEG-1 Bad address. Pass: a profile with an address outside both Australia and New Zealand is refused with a reason. Fail: it is accepted.
 579:    16 
 580:    17 ## Evidence required
 581:    18 - Run recording (run.avi) and checkpoint PNGs at: wide view, office, equipment bay.
 582:    19 - Completion record: actions run = 4, assertions run = all of ACC-1a to NEG-1. Mismatch fails the run.
 583:    20 - Material audit (semantic) on every mesh in the home base. The scene audit allows no renderer other than MeshInstance3D and Label3D (a CSG shape, MultiMesh, particles, sprite or decal fails), so every mesh is every node that draws.
 584:    21 - Performance: record numbers only for L1; pass conditions apply from L22.
 585:    22 - Cross-vendor review of frames and code: no blocking finding.
 586:    23 
 587:    24 ## Prerequisites
 588:    25 - None. L1 is the first level.
 589:    26 
 590:    27 ## Blocked until
 591:    28 - Governance gates G1 (enforcer) and G2 (manifest ratified) are approved. See PLAN.md.
 592: FILE: docs/BRIEF.md
 593:     1 # RESTORATION WORLD ���?" BRIEF v1.4 (Godot 4.7 client, staged build)
 594:     2 
 595:     3 Change from v1.3: decision 12 (onboarding count) updated to 21 and applied in LEVEL_MANIFEST v0.5; open list updated. Nothing else changed.
 596:     4 
 597:     5 ## AUTHORITY
 598:     6 - Authorised: every step PLAN allows, done by the agent on this machine (installs, branches, draft PRs, running, filming, reading frames). The founder does not run commands or edit files.
 599:     7 - Source order, highest first:
 600:     8   1. Legal, safety and security rules (any source).
 601:     9   2. Founder Master Intent v1.2 (Google Drive).
 602:    10   3. Linear "Project $3B Spec 03".
 603:    11   4. Spec 06.
 604:    12   5. Linear UNI-2774.
 605:    13   6. This brief and LEVEL_MANIFEST.md.
 606:    14 - A conflict stops only the affected unit and is written to DECISION_REGISTER.md. Independent units continue.
 607:    15 - Scoped blocking: a decision blocks only the levels that declare it as a prerequisite. Global gates (governance, manifest ratification, protected actions) block everything.
 608:    16 
 609:    17 ## FOUNDER DECISIONS RECORDED (9 October)
 610:    18 1. Blocking model: split. Global gates stop everything; scoped deferrals stop only dependent levels. Legal, safety and security rules rank highest.
 611:    19 2. Governance: canonical copies in this repo under docs/governance/, fingerprinted. Desktop copies are mirrors and must match or the run stops. Only the founder approves rule changes.
 612:    20 3. Governance replacements: self-improvement charter adopted with the sandbox swapped for a local folder; enforcer-v1 brief to be read and adapted from Pi-Dev-Ops (provisional); standing-loop doctrine with the blocked-level rule added (provisional).
 613:    21 4. Level manifest: levels 1���?"22 structure approved; exact checks written before each level is built.
 614:    22 5. Spec 03 gaps: temporary worker, non-game dashboard, engagement-trap rules and unsafe-shortcut limits go into tier B. External provider, creator, scenario publishing and XR are deferred with founder approval (decision 5).
 615:    23 6. Professional evidence: simulation never reaches DEMONSTRATED or VERIFIED on its own. DEMONSTRATED needs a named practical assessor's sign-off. VERIFIED needs a qualification record or employer sign-off. All evidence expires and can be revoked. Assessors are not yet named.
 616:    24 7. Engine: Godot 4.7.
 617:    25 8. Build order: ahead of the Founder Master's order, playable slice only, fictional data.
 618:    26 9. Identity: one local test identity. Real identity model not decided; levels 23���?"24 blocked.
 619:    27 10. First player: owner first. Technician claim kept only as level 2 as the loop proof; the rest of the technician pathway belongs to CARSI.
 620:    28 11. Scope: this game covers Business Coaching, the Staff pathways and NRPG onboarding.
 621:    29 12. Onboarding count: build to 21, per Spec 03 section 9.5 (founder answer recorded in GOVERNANCE.md). The founder's earlier figure of 24 (Founder Master) is unverified; logged as DR-001 in DECISION_REGISTER.md. Applied in LEVEL_MANIFEST v0.5.
 622:    30 13. Asset generation: included free inference only, with no overage. Metered or rented compute banned. Each asset logged with source and licence.
 623:    31 
 624:    32 ## OPEN (blocking)
 625:    33 - Assessor names for DEMONSTRATED and VERIFIED sign-off (decision 6).
 626:    34 - Governance files: enforcer-v1 brief to be read and adapted; standing-loop doctrine to be confirmed.
 627:    35 - Approval of listed GAP rows (gate G3). The LEVEL_MANIFEST.md v0.5 onboarding change is ratified (gate G2).
 628:    36 
 629:    37 ## ROUND 0 / ROUND 1 / ROUND 2 ���?" CROSS-VENDOR REVIEW GATE
 630:    38 - Review files: docs/BRIEF.md, docs/PLAN.md, docs/LEVEL_MANIFEST.md, docs/GOVERNANCE.md.
 631:    39 - Run: `codex exec` with stdin closed. Output to receipts/roundN-codex.md.
 632:    40 - Blocking findings halt the next phase. Up to three rounds. Still blocking after three: stop and report.
 633:    41 - The review gates the next phase only. It does not certify the build.
 634:    42 
 635:    43 ## ARCHITECTURE RULE
 636:    44 - ONE WORLD STATE, MANY RENDERERS. Rules live in a headless, deterministic, event-sourced service (TypeScript, Unite-Group apps/web, fictional data, test identity). Godot renders, captures input and sends commands. It never owns a rule.
 637:    45 - The service reproduces scenario.ts semantics (command, expectedRevision, replay). Parity tested end to end, including revision conflicts and replay.
 638:    46 - Mission Control's World tab reads the same state.
 639:    47 - JSON schema defined once; GDScript types generated from it.
 640:    48 
 641:    49 ## PLAYTEST HARNESS
 642:    50 - DebugConsole autoload, compiled out of player builds. Verified by an export scan AND a smoke test on the exported client that attempts debug controls; the build fails if any succeed.
 643:    51 - Privileged controls (state, equipment, goto) target an isolated test service only. Normal commands still pass server-side permission and revision checks; negative tests cover both.
 644:    52 - Scripted runs end with a completion record listing actions run and assertions run. The runner rejects any run whose counts don't match the file or that lacks required checkpoints.
 645:    53 - Filming with Movie Maker is record-keeping only. Performance is a separate live wall-clock benchmark: warm-up, fixed duration, identical settings, average plus 1% low frame time, and a stall threshold stated in advance.
 646:    54 - Material audit is semantic: correct roughness channel, normal orientation, scale and tiling, not just presence of a map.
 647:    55 
 648:    56 ## LEVELS
 649:    57 - Defined only in LEVEL_MANIFEST.md. Do not reorder or invent levels outside it.
 650:    58 - Each level declares prerequisites. A blocked prerequisite marks the level BLOCKED with the reason; dependent levels are BLOCKED too.
 651:    59 - A level is DONE only when every manifest rule passes. Receipts name both repositories (client and service) and the exact commit of each, the schema, scenario data, asset and settings digests, the acceptance script identity and the exported build identity. Any change to those makes DONE stale until revalidated.
 652:    60 - Continuation: after each DONE, select the next unblocked level. Never cross a blocked prerequisite.
 653:    61 
 654:    62 ## EVIDENCE AND LANGUAGE
 655:    63 - Ladder: LEARNED ������' REMEMBERED ������' SIMULATED ������' DEMONSTRATED ������' VERIFIED. Simulation cannot reach DEMONSTRATED or VERIFIED alone (decision 6).
 656:    64 - Never "certified" or "ready for certification" against a person.
 657:    65 - Simulation values are labelled simulation. Reputation, Business Credits, Capability and Industry Contribution are four separate values. Simulated scores never create professional status.
 658:    66 - Australian and New Zealand addresses, AUD and local time.
 659:    67 
 660:    68 ## ASSETS
 661:    69 - Textures and skies: Poly Haven (CC0), licence recorded per file.
 662:    70 - Buildings and rooms: modular kit modelled in Blender.
 663:    71 - Equipment and props: included free inference only, no overage (decision 13). Metered or rented compute banned. Each asset logged with provider terms, output licence and source.
 664:    72 - Blender headless cleanup; gltf-transform optimisation. Budget: under 150,000 triangles on screen, under 2 GB textures resident.
 665:    73 
 666:    74 ## RECEIPTS AND REPORTING
 667:    75 - receipts/<level>/ holds the run recording, checkpoints, completion record, test results, material and performance reports, and the cross-vendor review.
 668:    76 - One draft PR per tier with receipts linked. Never marked ready. Never auto-merged.
 669:    77 - After each level: update docs/RECEIPTS.md and docs/HANDOFF.md.
 670:    78 
 671:    79 ## STOP CONDITIONS
 672:    80 1. Money: any purchase, rented compute, credits beyond plan balance, paid asset or plugin.
 673:    81 2. Credentials: any sign-in the agent doesn't already hold.
 674:    82 3. Identity: levels 23���?"24 wait for the identity ruling.
 675:    83 4. Production: nothing published, promoted, merged or sent to players. Staging sign-off does not authorise the Paying Clients release; that is a separate founder action.
 676:    84 5. Founder intent: a conflict goes to DECISION_REGISTER.md; the affected unit stops.
 677:    85 6. A blocking review finding not cleared in three rounds.
 678:    86 7. Governance not in place (see GOVERNANCE.md): no protected action runs.
 679: FILE: docs/HANDOFF.md
 680:     1 # HANDOFF ���?" Restoration World
 681:     2 
 682:     3 ## Session 6: R1 lighting pass (read this first)
 683:     4 
 684:     5 Founder goal in force: growth, expansion and realism (docs/REALISM-GROWTH-PLAN.md). L1 is CLEARED (round 5, below). R1, the first realism step, relights the home base only. Done-gate contract v7 (w_207b1d16370b): the five L1 checks unchanged plus C6, the look audit.
 685:     6 
 686:     7 - Environment: Godot's built-in physical sky (no download), sky ambient and reflections, filmic tone map (exposure 1.3), SSAO, SDFGI, glow, light fog. Sun: warm, energy 1.3, angular distance 0.5 (soft shadows), 60 m shadow distance. home_base.gd now builds both in build_environment() and build_sun(); nothing else in the scene changed.
 687:     8 - client/harness/look_audit.gd (new): checks each setting, twelve controls; on the pre-R1 environment it reports seven failures (exit 1).
 688:     9 - Benchmark before R1, current build, home base scene: 144.9 fps average, 138.2 fps 1 percent low, 0 stalls, worst frame 57.7 ms (two short headless audit runs overlapped the measurement; the average equals the earlier L1 record). After: receipts/R1/l1-after-r1.json.
 689:    10 - Filmed-run stalls: three runs (23:20, 23:32, 00:11) sent the first command and saved no frame. Cause not found; eight capped repeat runs did not stall. The client timeout is now 180 s and the run executor prints RUN STEP lines around every wait.
 690:    11 - Follow-ups found: the camera looks down past the yard into a flat grey void (the physical sky's ground); a ground beyond the yard needs an audited kit tile. The R1 review brief is docs/checks/R1-REVIEW-PROMPT.md.
 691:    12 - L2 exact checks are drafted; they are committed to docs/checks/ separately after the R1 review, for the founder to approve before L2 is built.
 692:    13 
 693:    14 ## Session 5, part 2: L1 built
 694:    15 
 695:    16 Founder decisions this part: all six Poly Haven texture files OK (recorded per file in textures-manifest.json, commit 98ad4dd) and "go ahead with L1". All local; nothing pushed, merged, published or paid for. The shell was locked out once by a cwd drift into client/; the founder made a temporary junction client\docs -> docs, the shell was moved back to the root and the junction was removed (Python os.rmdir; docs/ intact, 39 files).
 696:    17 
 697:    18 L1 (UNI-2953) per docs/checks/L1-exact-checks.md, built and checked:
 698:    19 - Service (worktree D:/ug-wt-rw-service, branch rw/uni-2951-service, commit b21b9322 on top of 29974287, 36e1e6d7, 1d982737 and 8deff5f5): `create-business` command (exact key set; address line1/suburb/region/postcode/country). The service owns the address rule: country AU or NZ, region an AU state/territory code or an NZ region name, postcode four digits; a refused address returns `invalid-address` with a reason (`country-outside-au-nz`, `region-unknown`, `postcode-invalid`), HTTP 400, and the attempt log now carries that reason. Currency (AUD/NZD), time zone (per AU state; Pacific/Auckland), four separate zero stats (Reputation, Business Credits, Capability, Industry Contribution) and the five home-base areas are set by the service; a client-supplied currency, stat or area is an invalid command; one business only; the address check runs before the "already exists" check. The command needs the `owner` role; the single local test identity holds `technician` and `owner`. Schema v1 extended (business, homeBase, Country, Currency, AreaId, AddressReason); rw_types.gd regenerated (gains `create_business`). check.cmd: 118 vitest tests and strict tsc pass, exit 0 (106 at 1d982737; rounds 1 to 3 added the region regression, enum reachability, frozen-event and frozen-attempt cases).
 699:    20 - Client: client/levels/l1_home_base/home_base.gd (main scene; the Phase 4 placeholder client/main was removed) builds the home base from the kit: 18 floor slabs, 21 walls (6 with doors), 9 posts, 7 equipment props with a new untextured material client/assets/materials/equipment_paint.tres; five areas (office, dispatch, equipment bay, drying storage; vehicle area is an open slab) labelled from the service's homeBase.areas; owner camera tilts and zooms from a wide start to the wide shot over 3 s; client/ui/hud.gd shows the six-item nav, the four-stat header and a service panel, every value from the service state ("-" when the service holds none); `displayed_state()` returns what is on screen. 8 gdUnit tests pass (three new: create_business wire shape; HUD shows only service values; HUD snapshot reads the labels, not a cache).
 700:    21 - Filmed run: client/harness/runs/l1-home-base.json, four raw commands (valid AU profile accepted; US address refused `invalid-address`/`country-outside-au-nz`; profile missing its postcode refused `invalid-command`; second NZ profile refused `invalid-stage`), 30 assertions, checkpoints wide (after action 1), office (after 3), equipment-bay (after 4). tools/run_level.py (new) films with Movie Maker at 30 fps 1920x1080, saves a frame per checkpoint after moving the camera to that view, accepts the record with check_completion against the service attempt log, compares the display snapshot at each checkpoint with the recorded service state (RUL-1), checks the film (declared frames must equal frame chunks present) and the frames (resolution, not blank), and runs fifteen controls. Result: ACCEPTED, 30/30, 281 frames, LEVEL RUN: PASS (receipts/L1/level-run.json, record, service evidence, checkpoints/*.png). run.avi (size and sha256 recorded in level-run.json for the current film) stays on disk and is gitignored.
 701:    22 - Audits: client/harness/scene_audit.gd (new): nothing draws except MeshInstance3D and Label3D nodes (a CSG shape, MultiMesh, particles, sprite or decal fails); every mesh is from an audited kit/equipment .glb (a primitive is a placeholder), has geometry, carries the audited material for its kind, metre UVs (every triangle edge as long in UV as in metres), five area anchors and labels, on-screen triangles under 150,000. Result: 55 meshes, 1,032 triangles, PASS, 15 controls caught. material_audit.gd now also checks normal_scale = 1 and the untextured material: PASS, 3 materials, 12 controls caught. These close review A2 notes 3, 4, 5 and 6.
 702:    23 - Phase 4 gate: 14/14 PASS including 6 controls (receipts/phase4/, re-run after the round 1 fixes; the receipts name the client commit they were run on).
 703:    24 - Performance: tools/bench.py on the exported player with the home base scene, record-only (receipts/L1/l1-bench.json; numbers vary with desktop load). A defect found on the way: with a relative `--out` (as `--out receipts/L1`) the release player ran the whole measurement and then crashed with exit 3221225477 (0xC0000005) writing its report, 5 runs of 5; with an absolute path it passed 5 of 5. Cause: FileAccess.open fails on a relative OS path in the exported player and the report was written through the null handle. Fix: bench.py makes the path absolute, benchmark.gd refuses a relative path and checks the file handle (exit 4 with an error on stderr instead of a crash); the player was re-exported and the gate re-run; control: the new player given a relative path exits 4 with no file and no crash. Official run with the live service: 43,479 frames, 144.9 avg fps, 141.5 one-percent-low fps, 0 stalls (receipts/L1/l1-bench.json). An earlier guess (an HTTP read in flight during the scene swap, in client/core/http_json.gd) was reverted: it did not change the outcome.
 704:    25 - Done-gate contract w_bf94c672e16a (v6, supersedes v5 w_53cfabe1dcef; 5 criteria: service checks via tools/service_check.py, types current, material audit, scene audit, filmed run). v5 could never pass: donectl runs recipes with a System32-only PATH and no APPDATA, so node, godot_console, the version-control binary and the per-user Pillow were all invisible (C1, C2, C5 failed at 35d62ef and 76b03c4). Fixed in 76b03c4 (frame check reads PNGs with the standard library) and a523837 (tools fall back to the WinGet link under USERPROFILE and the standard Node and Git install directories). verify at a523837: C1..C5 all exit 0 (logs under ~/.cache/donectl/w_bf94c672e16a/). The gate state file .claude/done/work/*/state.json is now untracked (verify rewrites it, which dirtied the tree); the result for the final commit is re-run there.
 705:    26 - Cross-vendor review round 1 (receipts/L1/round1-codex.md, REVIEWED-HEAD 7814ce6): `VERDICT: BLOCKED`, six BLOCKING findings: (1) AU region membership used `in` on a plain object, so `toString`/`constructor`/`__proto__` pass as regions, the service commits revision 1 and then throws with no attempt logged (scenario.ts:142, world-service.ts:171); (2) scene audit ignores `material_override` (scene_audit.gd:69); (3) a procedural ArrayMesh given an audited resource path passes as kit (scene_audit.gd:59); (4) HUD `displayed()` returns the cached `_shown`, not the label text (hud.gd:73/89); (5) schema parity tests check AU/AUD membership, not the complete reachable sets (schema.test.ts:66); (6) level-run.json names client 98ad4dd (dirty tree at filming), not the reviewed code (BRIEF.md:59). Notes (not blocking): address check is format only; film checker does not decode frame payloads; instance scale escapes the UV check; world-service.test.ts:339 compares two JSON copies; material audit checks three texture slots while ASSET_LOG says every slot; ASSET_LOG still said texture approval pending. Round 2 follows the fixes.
 706:    27 - Round 1 fixes (client commit after dfafee6; service 36e1e6d7): (1) addressReason uses Object.hasOwn; regression cases for toString/constructor/__proto__/hasOwnProperty/valueOf in scenario.test.ts and world-service.test.ts (refused region-unknown, logged 400, nothing committed; they fail with the old check). (2) scene_audit.gd fails any instance with material_override or material_overlay; control: material_override on a floor. (3) scene_audit.gd loads every audited .glb from disk, hashes each surface's arrays and requires every placed surface to match one of its file's hashes; control: a BoxMesh ArrayMesh given the path floor_2x2.glb::forged and the floor material. (4) hud.gd displayed() reads the nav buttons, stat labels and the service-panel value labels back from the controls (the service panel is now a two-column grid of labels); gdUnit test test_hud_displayed_reads_the_labels_not_a_cache edits a label behind the HUD's back and expects the snapshot to follow it; 8/8 tests pass. (5) schema.test.ts compares the complete Country and Currency sets produced by the AU and NZ paths with the enums. (6) run_level.py records client_tree_clean and service_tree_clean (porcelain status, receipts and .claude/done excluded) beside the commit hashes, and receipts/L1 is re-filmed on committed code so level-run.json names the reviewed client commit with a clean tree. Notes fixed too: film frame chunks must carry JPEG images (control: sixty empty chunks); instance scale is a scene-audit finding (control: floor scaled by two); the untextured material check covers every texture slot; world-service.test.ts:339 compares with the original attempts; ASSET_LOG records the founder's texture OK. Scene audit: 55 meshes, 1,032 triangles, 10 controls caught; material audit 12 controls caught. Not re-done: receipts/L1/l1-bench.json (record-only) was recorded on the pre-round-1 player build; the Phase 4 gate re-exports the player and records its own benchmark.
 707:    28 - Cross-vendor review round 2 (receipts/L1/round2-codex.md, REVIEWED-HEAD eb1b569): `VERDICT: BLOCKED`, two BLOCKING findings: (1) the scene audit accepts a material by its resource path, so a ShaderMaterial that takes over the canonical floor path passes (scene_audit.gd:82); it must compare the attached material with the one on disk. (2) schema parity has no whole-set reachability test for CommandType, Choice and ServiceMode (schema.test.ts:21). Notes: film check accepts JPEG markers with no image between them; accepted events are mutable in process through service.events (scenario.ts:103); the scale check skips the World root (scene_audit.gd:149); HANDOFF counts in the first bullets were stale (now corrected). All six round 1 findings were confirmed resolved: 55 meshes, 1,032 triangles, 10 scene controls and 12 material controls caught; 4 actions, 30 assertions, 10 run controls; 281 frames decode; the film hash matches. Round 3 follows the fixes.
 708:    29 - Round 2 fixes (client commit after e54b929; service 29974287): (1) scene_audit.gd loads each audited material from disk past the resource cache (CACHE_MODE_IGNORE) and requires the attached material to equal it property by property, resources compared by path; control: a ShaderMaterial that takes over the floor path, caught. (2) schema.test.ts proves CommandType, Choice and ServiceMode are exactly the accepted sets (an extra enum value fails). Notes: frame chunks must hold a JPEG with a frame header and a scan, at least 1 KiB (control: bare markers, caught); the scale check includes the World root (control: root scaled by two, caught); accepted events are frozen through their address (tests assert the TypeError). Scene audit: 12 controls caught; filmed run: 11 controls.
 709:    30 - Cross-vendor review round 3 (receipts/L1/round3-codex.md, REVIEWED-HEAD 95fbc62): `VERDICT: BLOCKED`, one BLOCKING finding: a CSGBox3D or a MultiMeshInstance3D added to the world is never collected (home_base.gd _meshes gathers MeshInstance3D only), so it escapes every check and the triangle count. Notes: the film checker accepted JPEG markers with padding between them (12); attempt entries were frozen one level deep (13); HANDOFF first bullets still said ten run controls and seven scene controls, and "every mesh" was too broad (14); the geometry hash ignored the primitive type and nested resources compare by path (6); the address and time-zone rules cover AU states and NZ regions, not Broken Hill or the Chatham Islands (3, 4; the L1 fixture is Brisbane, no change). All round 2 findings confirmed resolved; 117/117 service tests; all 281 frames decoded independently.
 710:    31 - Round 3 fixes (client commit after 2b12e91; service b21b9322): (1) scene_audit.gd fails any VisualInstance3D in the world that is not a MeshInstance3D or a Label3D; controls: a CSGBox3D, a MultiMesh of boxes. Notes fixed too: the geometry hash covers the primitive type (control: the floor arrays drawn as lines); run_level.py walks every frame's JPEG marker segments (lengths must chain; quantisation and Huffman tables; frame header at 1920x1080; a scan with at least 1 KiB of data; end marker; controls: markers around padding, a well-formed JPEG at half resolution; the real film still passes); world-service.ts deep-freezes every attempt entry (test writes to input and state, both throw; shown to fail without the fix); counts and the "every mesh" wording corrected here, in L1-exact-checks and ASSET_LOG. Not changed: address and time-zone coverage (notes 3, 4) stays as the manifest words it, AU or NZ only, per-state zones. Scene audit: 15 controls caught; filmed run: 13 controls; 118 service tests. Round 4 follows.
 711:    32 - Cross-vendor review round 4 (receipts/L1/round4-codex.md, REVIEWED-HEAD 7b4843f; started by the Phase 4 harness session at the founder's request, committed here): `VERDICT: BLOCKED`, one BLOCKING finding: the film check walked JPEG segments without decoding, so 60 hollow payloads (empty tables, size-only frame header, padding for a scan) passed while a decoder rejects them. Notes: the scene controls after the path-takeover control also reported a floor-material mismatch (6); address validation is format only (3); material equality compares texture paths, not pixels (5); RUL-1 is checked at checkpoints (8). Round 3 finding confirmed resolved; 15 scene controls and 13 run controls pass.
 712:    33 - Round 4 fixes: (1) client/harness/film_decode.gd decodes every frame chunk with Godot's JPEG decoder and requires 1920x1080 and at least 50 colours on a 64 x 36 sample grid (the L1 film's poorest frame shows 106; a decodable JPEG whose scan is padding shows 5); run_level.py uses it in place of the Python structure walk, failing closed if Godot cannot run; controls: the reviewer's hollow payloads, a decodable JPEG at half resolution, a decodable JPEG with no picture (fifteen run controls in all). (2) scene_audit.gd gives the floor path back to the original material after the takeover control and audits an untouched world to prove nothing leaked. (3) run_level.py stops the whole Godot process tree if the filmed client times out (the WinGet shim had left the engine running after a timeout; two verifies hung at 23:20 and 23:32 on 11 Oct, cause not found, a direct run of the same recipe in the gate environment passed in 43.5 s). Round 5 follows.
 713:    34 - L1 CLEARED. Cross-vendor review round 5 (receipts/L1/round5-codex.md, REVIEWED-HEAD 71afd2a): `VERDICT: CLEARED FOR USE`, no blocking finding. Evidence bound to that head: filmed run on bfc5bc2 (ACCEPTED, 281 frames all decoded, 15 run controls; only receipt files changed after filming), Phase 4 gate 14/14, donectl verify PASS with C1 to C5 PROVEN, service b21b9322 (118 tests). Notes carried as follow-ups, none blocking: address validation is format only (postcode 0000 accepted; the accented NZ region Manawat������-Whanganui is refused); display snapshots are checked at checkpoints, not every frame; the scene audit hash ignores blend shapes (no bypass shown); png_check does not verify PNG checksums (the receipt PNGs decode); one service test title names time-zone, stat and area tampering but exercises currency and homeBase only. Under the manifest DONE rule L1 now has every item; the founder accepting this receipt closes it. Pushing needs ship.py with a review of the exact commit pushed; HEAD carries receipt and HANDOFF commits after 71afd2a, so pushing HEAD needs a fresh review, or 71afd2a is pushed itself.
 714:    35 - Founder goal set this part: growth, expansion and realism. Plan written at docs/REALISM-GROWTH-PLAN.md (draft v0.1; free lighting pass first, then L2; decisions D1 to D4 listed there). The `/spm` skill is user-invoked only, so the plan was written as ordinary work.
 715:    36 
 716:    37 Open from L1: the dehumidifier prop renders dark from every side (faces likely inside-out in tools/build_equipment.py); left as a follow-up because the equipment files are reviewed Phase 5 artefacts. No vehicle mesh exists; the vehicle area is a labelled slab. Equipment props still have no UVs or textures.
 717:    38 
 718:    39 Founder decisions open: sending commits to the remote (unchanged from Session 4; a review binds to the exact commit, and the service branch now carries 1d982737, 36e1e6d7, 29974287 and b21b9322 unpushed). Next: L2 (technician claim) and L3 (workforce) both list L1 as their only prerequisite; write their exact checks and show them before building.
 719:    40 
 720:    41 ---
 721:    42 
 722:    43 ## Session 5 update
 723:    44 
 724:    45 Phase 5 (UNI-2952) continued, textures step. All local; nothing pushed, merged, published or paid for.
 725:    46 
 726:    47 Found at start: six Poly Haven jpg files already in client/assets/textures (written 11 Oct 19:11-19:12, no log entry, no founder OK recorded, not committed), and receipts/roundP12-codex.md uncommitted: review P12 returned `VERDICT: CLEARED FOR USE`, REVIEWED-HEAD 1b193f6 (Phase 5 start commit; Phase 4 harness re-checked, no blocker, notes unchanged). Also .claude/settings.json.bak-20261011, an untracked backup of the hook settings whose only difference is `${CLAUDE_PROJECT_DIR}/` in front of the two hook script paths; the tracked settings.json is unchanged. Left in place.
 727:    48 
 728:    49 Done this session, commit 61562b5 (done-gate contract w_414f5155ae49 v3, 3 criteria, `donectl verify` PASS bound to 61562b5: C1 check_textures, C2 check_kit, C3 material_audit with control, all exit 0; v1/v2 were superseded only to fix the Godot executable path in the C3 recipe, since cmd.exe does not resolve the WinGet link; two local-only lines were added to .git/info/exclude for the settings backup and the Godot log folder a headless run creates under client/Godot/):
 729:    50 - Provenance: each texture's md5 equals the md5 Poly Haven publishes (api.polyhaven.com/files), licence CC0 1.0, 2,911,397 bytes total. Logged per file in client/assets/textures/textures-manifest.json and ASSET_LOG.md. Checker tools/check_textures.py re-fetches the publisher md5 live; a network failure is UNPROVEN (exit 2), never a pass. Control: a stray file in the folder makes it FAIL.
 730:    51 - Kit rebuilt with UVs in world metres (tools/build_room_kit.py `uv_metres`); tools/check_kit.py checks TEXCOORD_0, sha256 vs manifest, triangle budget. Control: the previous .glb files have no TEXCOORD_0.
 731:    52 - Two ORMMaterial3D materials (concrete_floor, beige_wall), audited in headless Godot by client/harness/material_audit.gd (slots, 1024 px, GL normal, uv1_scale = 1 / physical size). Control (`-- --control`): a broken material raises 6 findings.
 732:    53 - gltf-transform re-run on the rebuilt kit: 48 to 52 bytes saved per file, originals kept.
 733:    54 - Phase 4 gate re-run on client 61562b5 / service 8deff5f5: 14/14 PASS including 6 controls (receipts/phase4/, exit 0), so the new assets did not break the export scan, smoke probe or benchmark.
 734:    55 - Cross-vendor review A1 (receipts/roundA1-codex.md, REVIEWED-HEAD e4658ff): `VERDICT: BLOCKED`, four BLOCKING findings, all checker gaps, none about the assets: (1) equipment .glb files never opened or inventoried; (2) triangle counts read from the manifest, not the files; (3) material slots matched by file name, so a renamed map passes; (4) roughness channel remap, normal Y inversion and tiling never checked. Notes: fixed material list, control not per-check, file totals are not scene budgets, sha256/authors/physical size unchecked, live provenance UNPROVEN in the reviewer's offline sandbox.
 735:    56 - Review A2 (receipts/roundA2-codex.md, REVIEWED-HEAD ddd7823): `VERDICT: CLEARED FOR USE`. All four A1 findings resolved with file and line. The reviewer independently decoded all eight GLBs (212 triangles, hashes match, UVs match the metre projection) and confirmed the ARM/ORM channel order and +Y normals against Godot's documentation. Six NOTES, none blocking: (1) live publisher provenance stays UNPROVEN inside the reviewer's offline sandbox, and `--control` there exits 1 because the publisher-mismatch control needs fetched data (on this PC with network it passes); (2) authors and physical size are checked for presence, not correctness; (3) a UV-scale regression inside a GLB would pass check_kit (only presence of TEXCOORD_0 is checked); (4) a GLB with its BIN chunk removed would pass check_kit; (5) normal_scale 0 would pass the material audit; (6) scene budgets stay deferred to L1. Carry (3), (4), (5) into the L1 checks when a scene first uses the kit.
 736:    57 - Phase 4 gate re-run on client ddd7823 / service 8deff5f5: 14/14 PASS including 6 controls (receipts/phase4/, exit 0).
 737:    58 - Round A2 fixes (this session): tools/check_kit.py hashes, parses and counts both kit and equipment from the GLB accessors and compares to the manifests, inventory both ways, `--control` plants five defects; tools/check_textures.py checks sha256, authors, physical size and that the file name matches the entry's asset and map, `--control` plants six defects; client/harness/material_audit.gd binds each slot to the canonical path and manifest asset+map, checks texture_repeat, reads each texture's .import (identity channel remap, normal_map_invert_y false, roughness/src_normal empty, size_limit 0, mipmaps on, compress/mode 2 VRAM) and reconciles the materials folder against the audited set, `--control` plants ten defects each asserted by its own finding. The six .import files were switched to mipmaps on and VRAM compression (what Godot's detect_3d would do on first 3D use) and re-imported. ASSET_LOG now calls the sums inventory totals.
 738:    59 - Line endings: a Python patch step wrote CRLF into files that are LF in this repo; they were converted back. receipts/roundP12-codex.md (captured Codex output, mixed CRLF/LF like roundP11) was caught by that sweep and is now uniformly CRLF; its text, including the verdict and REVIEWED-HEAD lines, is unchanged. kit-manifest.json stays CRLF as Blender writes it (same as HEAD and equipment-manifest.json).
 739:    60 
 740:    61 Founder decisions open: (1) OK or reject each of the six texture files (name, source, size in textures-manifest.json; all CC0, no spend); until then every entry says `founder_ok: pending`. (2) Go-ahead for L1 (UNI-2953), not started. (3) The Session 4 remote-publishing decisions are unchanged. Sending this commit to the remote needs a fresh gate run, review and receipt first (a review binds to the exact commit; P12 covers 1b193f6 only).
 741:    62 
 742:    63 Next in Phase 5: apply the two materials to kit pieces when the first scene uses the kit (L1); equipment textures or "included free inference" props; then L1 per checks/L1-exact-checks.md.
 743:    64 
 744:    65 ---
 745:    66 
 746:    67 ## Session 4 update
 747:    68 
 748:    69 PHASE 4 REVIEW CLEARED. Round P11 returned `VERDICT: CLEARED FOR USE` with no blocking findings (receipts/roundP11-codex.md, reviewed head 6f5ff9ea9a6d4beedf488ca94b4c5b988a3e7af2; the gate PASS at 14/14 was run on the same code, commit 231fcfa, receipts committed as 6f5ff9e). The founder answered the Session 3 question by telling the agent to keep going ("continue"), which this session treated as approval of more Phase 4 fix rounds. All local; nothing pushed, merged, published or paid for.
 749:    70 
 750:    71 Founder decisions now open: (1) go-ahead for Phase 5 assets (UNI-2952) and L1 (UNI-2953), neither started; (2) whether to push branch rw/uni-2951-service (service worktree, 8deff5f5 and earlier) and this repo via `python docs/governance/enforcer/ship.py push --remote <remote> --branch <branch>` (needs a signed receipt for the exact commit; merges and publishes are founder-only). Nothing was pushed.
 751:    72 
 752:    73 Sweep wf_b27b4c54-f96 finished (22 agents, 0 errors). Its final critic judged another round on number scanners and JSON parsers unlikely to find a blocker. Two of its gaps were closed by reading code: run_harness.py:90-91 writes the service's evidence response as raw bytes (nothing re-serialised before the checker reads it), and scenario.ts:70-74 accepts only an exact key set whose only number is expectedRevision, with state numbers set to constants (scenario.ts:103), so no command number reaches state arithmetic. Angles the critic named that nobody has tested, in case a P12 is wanted: a lost or retried response in the Godot client, string classifiers in the checker (id and stage tests), run-file change between the client's read and the checker's read, evidence from a different listener than the client used, Python/Node/Godot version differences, replaying events through an independent reducer, numbers and strings the service puts in responses, live mode.
 753:    74 
 754:    75 Open P11 notes (none blocking): a missing run file path still raises FileNotFoundError instead of returning a reason (check_completion.py, the run-file open); the service keeps the last of a duplicated key in a direct HTTP command (the checker refuses duplicate-key files, Godot never writes them); checkpoint timing has no independent evidence; non-ASCII actor names are refused (service decodes the header as Latin-1); sign of zero not kept; fixed-port listener check; probe omissions; benchmark raw samples.
 755:    76 
 756:    77 Review rounds and what cleared them:
 757:    78 - P4 findings 1 and 2: RESOLVED (P5). P5 finding 3, invented response fields: RESOLVED (P6). P6 finding 2, nested bool vs number: RESOLVED (P7c).
 758:    79 - P7c finding 2, a number JSON cannot carry (1e400): RESOLVED (P9). P9 finding 2, 1e-400 reads as 0 and 0.10000000000000001 as 0.1: RESOLVED in the service (P10 confirmed, service 8deff5f5).
 759:    80 - P10 finding 2, a run file declaring 100.000000000000001 (Python and Godot read it as 100.0): fixed in the checker (tools/check_completion.py, commit 81f0dd6); RESOLVED (P11, forgery control F20).
 760:    81 - Pattern: every round finds one more spelling of one class, "what the client sent vs what the evidence holds". The service reader (http-server.ts readJson) and the checker (_read) now share one rule: a number's written digits must equal its value. An independent sweep (workflow numeric-fidelity-sweep, run wf_b27b4c54-f96: 5 read-only lenses plus skeptics) ran before round P11. Fixed from it (commits 04eda96, 90cd69f): the checker now reads checkpoint after_action (reachable whole number, hits in the client's order), finds setup events by position instead of the goto- id prefix, and refuses unreadable, non-object, repeated-key and over-nested files with a reason instead of raising. Sweep notes left open (fail-closed, not fixed): non-ASCII actor names are logged as Latin-1 by the service and the run is refused; the Godot client keeps about 15 significant digits; sign of zero is not kept; run_harness.py does not catch a checker error.
 761:    82 
 762:    83 State: client repo reviewed at 6f5ff9e; service worktree D:/ug-wt-rw-service branch rw/uni-2951-service at 8deff5f5 (unchanged since P10). Last full gate PASS: 14/14 on code 231fcfa / service 8deff5f5, 36 checker unit tests, forgery controls F8-F22.
 763:    84 
 764:    85 Do not change tracked code without a new gate run and review: a review binds to the exact commit.
 765:    86 
 766:    87 Lesson: never leave the shell in a subfolder. The tool hook paths in .claude/settings.json are relative to the repo root, so a shell left in tools\ blocked every tool call until the founder made a temporary folder link (tools\docs to docs\) and removed it again; verified removed, docs\ intact (38 files).
 767:    88 
 768:    89 Same notes still open as Session 3, plus: checkpoint positions and order are now checked, but their timing has no independent evidence; a missing path and an explicit null are conflated in an assertion; the harness accepts any listener on its fixed port; P3 notes 6, 11, 12, 14.
 769:    90 
 770:    91 ---
 771:    92 
 772:    93 ## Session 3 update
 773:    94 
 774:    95 STOPPED again: Phase 4 review P4 returned BLOCKED (receipts/roundP4-codex.md, reviewed head 040789f). Do not start a 5th round or Phase 5 / L1 without a founder go-ahead.
 775:    96 
 776:    97 Done this session (all local; nothing pushed, merged or published, nothing paid for):
 777:    98 - Manifest v0.5 RATIFIED by the founder (UNI-2949): commit 85636d5. DR-001 closed. Gate G2 is fully ratified. Remaining open gate: G3 (GAP rows).
 778:    99 - Phase 4 gate re-run on c8e41f0 / service bac4ccc0: 70 service tests + strict tsc pass, 20 checker tests pass, phase4_check 14/14 PASS incl. 6 controls. Receipts committed: 040789f.
 779:   100 - Review P4: P3 findings 8 and 9 RESOLVED. Finding 10 only partly resolved. Two BLOCKING findings:
 780:   101   1. Privileged control requests that fail transport checks (malformed /test/reset, /test/fixture, /test/goto return 400; oversized /test/goto returns 413) are rejected in http-server.ts:119 before logging, so the attempt log shows zero attempts. Fix: log them, add negative controls.
 781:   102   2. check_completion.py:98 uses only the last control and ignores earlier attempts. A real sequence (goto, rejected hidden reflect, goto, three smoke actions) passed. Fix: run_harness.py:70 shares one service across runs, so capture an attempt-sequence baseline before each client launch and validate every attempt after it, including exactly the declared setup.
 782:   103 - Notes (not blocking): checkpoint positions (after_action) not verified; attempt snapshots mutable in-process (world-service.ts:122/179); probe.gd does not exercise --rw-run or reset/goto/fixture (P3 note 11); debug_console.gd:56 reads /world without a test-mode check; gen-gdscript.ts:36 hardcodes schema version 1; bench raw samples not kept.
 783:   104 - This is review round 4 on Phase 4 (P1, P3, P4 returned verdicts; P2 had none). BRIEF stop condition 6 (blocking finding not cleared in three rounds) still applies.
 784:   105 
 785:   106 Founder decision needed: approve a 5th round to fix the two blocking findings (recommended, both are small and the fix is specified above), or change the approach.
 786:   107 
 787:   108 Not started: Phase 5 assets (UNI-2952), L1 (UNI-2953).
 788:   109 
 789:   110 ---
 790:   111 
 791:   112 ## Session 2 update
 792:   113 
 793:   114 STOPPED on BRIEF stop condition 6: a blocking review finding not cleared in three rounds (Phase 4, UNI-2951).
 794:   115 
 795:   116 Done this session (all local; nothing pushed, merged or published):
 796:   117 - Manifest v0.5 (UNI-2949): onboarding = 21 modules (Spec 03 ������9.5); DR-001 logged in DECISION_REGISTER.md; BRIEF v1.4, PLAN v1.5. Review D3 BLOCKED, fixed; D4 CLEARED. Awaiting founder ratification of v0.5.
 797:   118 - Enforcer hook (UNI-2950, Done): .claude/settings.json, PreToolUse gate on every tool with onFailure=block, SessionStart injects PRODUCTION-RULES.md; PowerShell tool and codex/artlist/higgsfield/minimax MCP servers denied in this repo. Review H1 BLOCKED, fixed; H2 CLEARED. Enforcer classifier itself still NOT cleared.
 798:   119 - Phase 4 harness (UNI-2951, NOT cleared):
 799:   120   - Service: local worktree D:\ug-wt-rw-service of CleanExpo/Unite-Group, local branch rw/uni-2951-service (from origin/codex/uni-2774-world-playtest), commits 4e901d44, 427c138b. Event-sourced WorldService around scenario.ts, service-owned permission check with denial audit, loopback HTTP, test-only privileged controls, JSON schema + GDScript generator. 66 vitest tests + strict tsc pass. node_modules is a junction to D:\Unite-Group\Unite-Group\apps\web\node_modules. The main Unite-Group checkout was not touched.
 800:   121   - Client: client/ (Godot 4.7.2). DebugConsole and run executor under client/debug/, excluded from the player export. Export scan + exported smoke probe, completion-record checker, run driver, live benchmark (record-only), gdUnit4 v6.2.2 (works on 4.7.2; its README lists up to 4.6). Godot 4.7.2 export templates installed after SHA-512 match.
 801:   122   - Gate: python tools/phase4_check.py -> 14/14 PASS incl. 6 controls (receipts/phase4/).
 802:   123   - Reviews: P1 BLOCKED (4 findings); P2 NO VERDICT (reviewer provider content flag); P3 BLOCKED. P1 findings 1, 3, 4 resolved. Still open: completion records are not fully bound to service evidence (P3 findings 8-10): typed actions not bound to recorded commands; intermediate state contents not verified against the service; rejected attempts (invalid, stale, conflict, replay) not logged by the service.
 803:   124 - Recommended fix (needs founder go-ahead for a 4th review round): test service keeps an attempt log of every command (actor, command, result code, returned state); checker compares the record's commands, responses and states field-for-field against that log and binds each declared action to its command and actor. Then P4 review.
 804:   125 
 805:   126 Not started (halted by the stop): Phase 5 assets (UNI-2952), L1 (UNI-2953).
 806:   127 
 807:   128 ---
 808:   129 
 809:   130 # Session 1 handoff (original)
 810:   131 
 811:   132 ## Who and what
 812:   133 - Phill McGurk, Founder/CEO Unite-Group. Not an engineer: plain English, dot points, give a recommendation. Hands-off: the agent does every step; he only pastes one block. No dates or calendars ("AI time frames"). Output ONLY the block when he asks for a paste block. Any agent that changes browser zoom sets it back to 80%.
 813:   134 - Restoration World: persistent restoration-industry game, Godot 4.7 desktop client. One world state, many renderers: rules live in a headless deterministic event-sourced service (TypeScript, Unite-Group apps/web). Godot renders, captures input, sends commands, owns no rules. Fictional data, one local test identity.
 814:   135 - Source order: legal/safety/security; Founder Master Intent v1.2; Linear "Project $3B Spec 03"; Spec 06; Linear UNI-2774; BRIEF.md and LEVEL_MANIFEST.md.
 815:   136 
 816:   137 ## Standing constraints (do not relax)
 817:   138 - No self-certification. Every brief/gate needs a visible cross-vendor review (codex exec, stdin closed, output to receipts\).
 818:   139 - No spend, rented compute, paid asset or credential without approval. Nothing published, promoted, merged or sent to players. Paying Clients release is a separate founder action.
 819:   140 - Levels 23-24 blocked on identity. Never write "certified" against a person.
 820:   141 
 821:   142 ## Where the work is
 822:   143 - Local repo (git, branch main, NOT pushed): C:\Users\Disaster Recovery 4\restoration-world-r0 on Phill's desktop. Latest commit 0c43d2d.
 823:   144 - GitHub target: CleanExpo/Restoration-World (private). Push is blocked until the founder turns on branch protection and confirms no agent push credentials.
 824:   145 - Docs: docs\BRIEF.md v1.3, PLAN.md v1.4, LEVEL_MANIFEST.md v0.4 (draft, not ratified), GOVERNANCE.md, five design docs (BLUEPRINT, PLAYER_PATHWAY_MAP, GAME_SYSTEMS_CONTRACT, PROGRESSION_EVIDENCE_MODEL, SCENARIO_AUTHORING_SPEC; review round D2 CLEARED), checks\L1-exact-checks.md (draft).
 825:   146 - Toolchain installed: Godot 4.7.2, Blender 4.5.10 LTS portable (C:\Users\Disaster Recovery 4\Tools\blender-4.5.10-windows-x64), gltf-transform 4.5.1, FFmpeg 8.1.1, Python 3.11, Node. gdUnit4 to be added inside the Godot project.
 826:   147 
 827:   148 ## Governance state
 828:   149 - Enforcer (docs\governance\enforcer): default-deny hook with ONE gated door ship.py (HMAC-signed receipt, committed checks re-run, review stamped for HEAD, pushes only the receipt SHA to the one verified URL). 34 tests; red-then-green proof passed (receipts\proof-r10.txt).
 829:   150 - Cross-vendor review of the enforcer: rounds 0-8 BLOCKED and fixed. Round 9 returned NO VERDICT (provider cyber filter). Enforcer is NOT marked cleared. Real boundary = GitHub branch protection + no agent credentials + founder-only merges. Hook is not yet installed in a settings file.
 830:   151 - Founder gates: G1 approved (new enforcer written); G2 ratified "as written" (manifest v0.4 structure); G3 no GAP rows approved.
 831:   152 
 832:   153 ## Founder decisions from the grill
 833:   154 - Standing loop: continue to next unit; stop after 3 zero-progress units.
 834:   155 - Onboarding count: build to 21 per Spec 03 (Founder Master says 24, unverified). NOT yet applied to BRIEF/MANIFEST; L18/L19 still show D-onboarding. Recommended: issue manifest v0.5 applying it and ratify.
 835:   156 - Assessors: two independent CARSI instructors (not yet named; blocks L24).
 836:   157 - Identity: test identity only for the build; real model undecided (blocks L23-L24).
 837:   158 - TradeHall: check repo deploy config first (CleanExpo/CleanExpo247-Coastal-Pavilion; read only; Vercel scope unite-group).
 838:   159 
 839:   160 ## Open items
 840:   161 - Founder: confirm branch protection on Restoration-World; name two CARSI assessors; real identity model; approve/defer each GAP row; confirm PRF-22 (avg >=60 fps, 1% low >=45 fps, 60 s warm-up, 300 s run, stall >100 ms).
 841:   162 - Unverified: CI status of CleanExpo/Unite-Group main.
 842:   163 - Hook install: add PreToolUse hook setting in the repo and inject PRODUCTION-RULES.md.
 843:   164 - Phase 4 harness not started.
 844:   165 
 845:   166 ## Next steps, in order
 846:   167 1. Manifest v0.5: apply 21-module decision; re-run design review.
 847:   168 2. Phase 4 harness: DebugConsole autoload (compiled out of player builds) + export scan + exported-client smoke test; isolated test service; run files end with completion record, runner rejects mismatched counts; separate live performance benchmark.
 848:   169 3. Phase 5 foundation assets (UNI-2952). DONE: Blender kit (5 pieces), equipment (3), HUD theme, shared environment, `client/assets/ASSET_LOG.md` (212 triangles, no spend), gltf-transform run (no gain on bare meshes). Phase 4 pushed to CleanExpo/Restoration-World as `rw/uni-2951-phase4` (no PR). OPEN: Poly Haven CC0 textures, one founder OK per file (name, source, size), licence logged per file; then re-run gltf-transform and check the 2 GB texture budget. Any new commit needs a fresh gate run, review and receipt before another push.
 849:   170 4. L1 per approved exact checks (checks\L1-exact-checks.md), shown to the founder before build.
 850:   171 5. Continue levels in manifest order; blocked prerequisites mark dependents BLOCKED.
 851:   172 
 852:   173 ## Stop conditions
 853:   174 Money; credentials; identity; production release; founder-intent conflict (log to DECISION_REGISTER.md); blocking review finding not cleared in three rounds; governance not in place.
 854: FILE: client/assets/environment/training_room_env.tres
 855:     1 [gd_resource type="Environment" load_steps=3 format=3]
 856:     2 
 857:     3 [sub_resource type="PhysicalSkyMaterial" id="sky_material"]
 858:     4 rayleigh_coefficient = 2.0
 859:     5 mie_coefficient = 0.005
 860:     6 turbidity = 10.0
 861:     7 ground_color = Color(0.46, 0.42, 0.35, 1)
 862:     8 
 863:     9 [sub_resource type="Sky" id="sky"]
 864:    10 sky_material = SubResource("sky_material")
 865:    11 
 866:    12 [resource]
 867:    13 background_mode = 2
 868:    14 sky = SubResource("sky")
 869:    15 ambient_light_source = 3
 870:    16 reflected_light_source = 2
 871:    17 tonemap_mode = 2
 872:    18 tonemap_exposure = 1.3
 873:    19 tonemap_white = 6.0
 874:    20 ssao_enabled = true
 875:    21 ssao_radius = 1.0
 876:    22 ssao_intensity = 2.0
 877:    23 sdfgi_enabled = true
 878:    24 sdfgi_use_occlusion = true
 879:    25 sdfgi_min_cell_size = 0.2
 880:    26 glow_enabled = true
 881:    27 glow_intensity = 0.4
 882:    28 glow_bloom = 0.05
 883:    29 fog_enabled = true
 884:    30 fog_light_color = Color(0.82, 0.84, 0.86, 1)
 885:    31 fog_density = 0.004
 886:    32 fog_sky_affect = 0.1
 887: FILE: client/levels/l1_home_base/home_base.gd
 888:     1 class_name RWHomeBase
 889:     2 extends Node3D
 890:     3 ## L1 home base (UNI-2953). Builds the owner's home base from the audited room kit and materials, shows the state
 891:     4 ## the service holds (and nothing else), and plays the owner camera: a wide shot that tilts and zooms to the building.
 892:     5 ## Rules live in the service; this scene renders. The scene audit (harness/scene_audit.gd) walks build_world().
 893:     6 
 894:     7 const KIT := "res://assets/kit/"
 895:     8 const EQUIPMENT := "res://assets/equipment/"
 896:     9 const MATERIALS := {
 897:    10 	"floor": "res://assets/materials/concrete_floor.tres",
 898:    11 	"wall": "res://assets/materials/beige_wall.tres",
 899:    12 	"equipment": "res://assets/materials/equipment_paint.tres",
 900:    13 }
 901:    14 ## The material every mesh file takes. The scene audit refuses a mesh whose file is not listed here.
 902:    15 const KIND := {
 903:    16 	"floor_2x2.glb": "floor", "ceiling_2x2.glb": "floor", "wall_2.glb": "wall", "wall_door_2.glb": "wall", "corner_post.glb": "wall",
 904:    17 	"air_mover.glb": "equipment", "dehumidifier.glb": "equipment", "moisture_meter.glb": "equipment",
 905:    18 }
 906:    19 ## Metres on the kit's 2 m grid, y up, z toward the camera. Area ids are the service's (RWTypes.AREAID_*).
 907:    20 ## Building: office and equipment bay at the back (z 0..4), dispatch and drying storage at the front (z 4..6),
 908:    21 ## vehicle area an open slab east of the bay (x 8..14).
 909:    22 const AREAS := {
 910:    23 	"office": {"floors": [[1, 1], [3, 1], [1, 3], [3, 3]], "anchor": [2, 2]},
 911:    24 	"dispatch": {"floors": [[1, 5], [3, 5]], "anchor": [2, 5]},
 912:    25 	"equipment-bay": {"floors": [[5, 1], [7, 1], [5, 3], [7, 3]], "anchor": [6, 2]},
 913:    26 	"drying-storage": {"floors": [[5, 5], [7, 5]], "anchor": [6, 5]},
 914:    27 	"vehicle-area": {"floors": [[9, 1], [11, 1], [13, 1], [9, 3], [11, 3], [13, 3]], "anchor": [11, 2]},
 915:    28 }
 916:    29 ## [file, x, z, rotation about y in degrees]. Walls along x have rotation 0; walls along z have 90.
 917:    30 const WALLS := [
 918:    31 	["wall_2.glb", 1, 0, 0], ["wall_2.glb", 3, 0, 0], ["wall_2.glb", 5, 0, 0], ["wall_2.glb", 7, 0, 0],
 919:    32 	["wall_door_2.glb", 1, 6, 0], ["wall_2.glb", 3, 6, 0], ["wall_door_2.glb", 5, 6, 0], ["wall_2.glb", 7, 6, 0],
 920:    33 	["wall_door_2.glb", 1, 4, 0], ["wall_2.glb", 3, 4, 0], ["wall_2.glb", 5, 4, 0], ["wall_door_2.glb", 7, 4, 0],
 921:    34 	["wall_2.glb", 0, 1, 90], ["wall_2.glb", 0, 3, 90], ["wall_2.glb", 0, 5, 90],
 922:    35 	["wall_door_2.glb", 8, 1, 90], ["wall_2.glb", 8, 3, 90], ["wall_2.glb", 8, 5, 90],
 923:    36 	["wall_door_2.glb", 4, 1, 90], ["wall_2.glb", 4, 3, 90], ["wall_2.glb", 4, 5, 90],
 924:    37 ]
 925:    38 const POSTS := [[0, 0], [4, 0], [8, 0], [0, 4], [4, 4], [8, 4], [0, 6], [4, 6], [8, 6]]
 926:    39 ## [file, x, z, rotation]. Equipment bay holds the working set; drying storage holds the spares.
 927:    40 const EQUIPMENT_PLACES := [
 928:    41 	["air_mover.glb", 4.7, 0.8, 0], ["air_mover.glb", 5.5, 0.8, 30], ["dehumidifier.glb", 7.3, 1.0, 0], ["moisture_meter.glb", 6.0, 2.6, 0],
 929:    42 	["dehumidifier.glb", 4.8, 5.2, 0], ["dehumidifier.glb", 5.4, 5.2, 0], ["air_mover.glb", 7.2, 5.0, 90],
 930:    43 ]
 931:    44 ## Camera poses: [position, look-at target, fov]. The owner camera opens on wide-start and tilts and zooms to wide.
 932:    45 const VIEWS := {
 933:    46 	"wide-start": [Vector3(7.0, 18.0, 28.0), Vector3(7.0, 0.0, 3.0), 70.0],
 934:    47 	"wide": [Vector3(7.0, 9.0, 14.0), Vector3(7.0, 0.5, 3.0), 45.0],
 935:    48 	"office": [Vector3(2.0, 9.0, 6.5), Vector3(2.0, 0.0, 2.0), 50.0],
 936:    49 	"equipment-bay": [Vector3(6.0, 8.0, 6.5), Vector3(6.0, 0.0, 2.0), 50.0],
 937:    50 }
 938:    51 const ENVIRONMENT := "res://assets/environment/training_room_env.tres"
 939:    52 const TILT_ZOOM_S := 3.0
 940:    53 const VIEW_MOVE_S := 1.0
 941:    54 const REFRESH_S := 1.0
 942:    55 
 943:    56 signal camera_arrived
 944:    57 
 945:    58 var _client: RWServiceClient
 946:    59 var _hud: RWHud
 947:    60 var _cam: Camera3D
 948:    61 var _labels := {}
 949:    62 var _from: Array = []
 950:    63 var _to: Array = []
 951:    64 var _t := 0.0
 952:    65 var _dur := 0.0
 953:    66 var _moving := false
 954:    67 
 955:    68 
 956:    69 func _ready() -> void:
 957:    70 	add_child(build_world())
 958:    71 	add_child(build_environment())
 959:    72 	add_child(build_sun())
 960:    73 	_cam = Camera3D.new()
 961:    74 	add_child(_cam)
 962:    75 	_cam.make_current()
 963:    76 	_set_pose(VIEWS["wide-start"])
 964:    77 	_hud = RWHud.new()
 965:    78 	add_child(_hud)
 966:    79 	var url: String = load("res://core/boot.gd").user_arg("--rw-service=")
 967:    80 	_client = RWServiceClient.new(url)
 968:    81 	add_child(_client)
 969:    82 	_client.state_changed.connect(_show)
 970:    83 	var timer := Timer.new()
 971:    84 	timer.wait_time = REFRESH_S
 972:    85 	timer.autostart = true
 973:    86 	timer.timeout.connect(func() -> void: _client.refresh())
 974:    87 	add_child(timer)
 975:    88 	await refresh()
 976:    89 	await show_view("wide", TILT_ZOOM_S)
 977:    90 
 978:    91 
 979:    92 ## The sky, ambient light, tone map and post effects (R1 lighting pass). The look audit (harness/look_audit.gd) checks it.
 980:    93 static func build_environment() -> WorldEnvironment:
 981:    94 	var env := WorldEnvironment.new()
 982:    95 	env.name = "Environment"
 983:    96 	env.environment = load(ENVIRONMENT)
 984:    97 	return env
 985:    98 
 986:    99 
 987:   100 ## Late-morning Queensland sun: warm, soft-edged shadows (angular distance), shadows out to the vehicle area.
 988:   101 ## The physical sky takes its sun position and colour from this light.
 989:   102 static func build_sun() -> DirectionalLight3D:
 990:   103 	var sun := DirectionalLight3D.new()
 991:   104 	sun.name = "Sun"
 992:   105 	sun.rotation_degrees = Vector3(-55, 35, 0)
 993:   106 	sun.light_color = Color(1.0, 0.96, 0.9)
 994:   107 	sun.light_energy = 1.3
 995:   108 	sun.light_angular_distance = 0.5
 996:   109 	sun.shadow_enabled = true
 997:   110 	sun.directional_shadow_max_distance = 60.0
 998:   111 	return sun
 999:   112 
1000:   113 
1001:   114 ## Builds the geometry and the five area anchors with their labels. Deterministic; needs no scene tree or service.
1002:   115 func build_world() -> Node3D:
1003:   116 	var world := Node3D.new()
1004:   117 	world.name = "World"
1005:   118 	for id in AREAS:
1006:   119 		var area := Node3D.new()
1007:   120 		area.name = "area_" + id  # ":" is not allowed in a node name
1008:   121 		var anchor: Array = AREAS[id]["anchor"]
1009:   122 		area.position = Vector3(anchor[0], 0, anchor[1])
1010:   123 		world.add_child(area)
1011:   124 		for cell in AREAS[id]["floors"]:
1012:   125 			world.add_child(_place("floor_2x2.glb", cell[0], cell[1], 0))
1013:   126 		var label := Label3D.new()
1014:   127 		label.name = "label_" + id
1015:   128 		label.text = ""
1016:   129 		label.font_size = 64
1017:   130 		label.pixel_size = 0.005
1018:   131 		label.outline_size = 12
1019:   132 		label.billboard = BaseMaterial3D.BILLBOARD_ENABLED
1020:   133 		label.position = Vector3(anchor[0], 1.5 if id == "vehicle-area" else 3.4, anchor[1])
1021:   134 		world.add_child(label)
1022:   135 	for w in WALLS:
1023:   136 		world.add_child(_place(w[0], w[1], w[2], w[3]))
1024:   137 	for p in POSTS:
1025:   138 		world.add_child(_place("corner_post.glb", p[0], p[1], 0))
1026:   139 	for e in EQUIPMENT_PLACES:
1027:   140 		world.add_child(_place(e[0], e[1], e[2], e[3]))
1028:   141 	return world
1029:   142 
1030:   143 
1031:   144 ## One kit or equipment piece at (x, z) on the floor, with the audited material for its kind on every surface.
1032:   145 func _place(file: String, x: float, z: float, rot_deg: float) -> Node3D:
1033:   146 	var dir := EQUIPMENT if KIND[file] == "equipment" else KIT
1034:   147 	var piece: Node3D = (load(dir + file) as PackedScene).instantiate()
1035:   148 	piece.position = Vector3(x, 0, z)
1036:   149 	piece.rotation_degrees = Vector3(0, rot_deg, 0)
1037:   150 	var mat: Material = load(MATERIALS[KIND[file]])
1038:   151 	for mi in _meshes(piece, []):
1039:   152 		for i in mi.mesh.get_surface_count():
1040:   153 			mi.set_surface_override_material(i, mat)
1041:   154 	return piece
1042:   155 
1043:   156 
1044:   157 static func _meshes(node: Node, out: Array) -> Array:
1045:   158 	if node is MeshInstance3D:
1046:   159 		out.append(node)
1047:   160 	for child in node.get_children():
1048:   161 		_meshes(child, out)
1049:   162 	return out
1050:   163 
1051:   164 
1052:   165 ## Reads the service and renders what it returned.
1053:   166 func refresh() -> Dictionary:
1054:   167 	return await _client.refresh()
1055:   168 
1056:   169 
1057:   170 func _show(state: Dictionary) -> void:
1058:   171 	_hud.show_state(state)
1059:   172 	var areas: Array = []
1060:   173 	if typeof(state.get("homeBase")) == TYPE_DICTIONARY:
1061:   174 		areas = state.homeBase.get("areas", [])
1062:   175 	for id in AREAS:
1063:   176 		var text := ""
1064:   177 		for a in areas:
1065:   178 			if typeof(a) == TYPE_DICTIONARY and a.get("id") == id:
1066:   179 				text = String(a.get("label", ""))
1067:   180 		var label: Label3D = get_node_or_null("World/label_" + id)
1068:   181 		if label != null:
1069:   182 			label.text = text
1070:   183 
1071:   184 
1072:   185 ## Exactly what is on screen: HUD values plus the five area labels. A checker compares this with the service state.
1073:   186 func displayed_state() -> Dictionary:
1074:   187 	var shown := _hud.displayed()
1075:   188 	var labels := {}
1076:   189 	for id in AREAS:
1077:   190 		var label: Label3D = get_node_or_null("World/label_" + id)
1078:   191 		labels[id] = label.text if label != null else ""
1079:   192 	shown["area_labels"] = labels
1080:   193 	return shown
1081:   194 
1082:   195 
1083:   196 ## Moves the owner camera to a named view over `seconds`, then returns.
1084:   197 func show_view(view: String, seconds: float = VIEW_MOVE_S) -> void:
1085:   198 	if not VIEWS.has(view):
1086:   199 		push_error("unknown camera view: " + view)
1087:   200 		return
1088:   201 	_from = [_cam.position, _target(), _cam.fov]
1089:   202 	_to = VIEWS[view]
1090:   203 	_t = 0.0
1091:   204 	_dur = maxf(seconds, 0.001)
1092:   205 	_moving = true
1093:   206 	await camera_arrived
1094:   207 
1095:   208 
1096:   209 ## Returns once the opening tilt-and-zoom (or any camera move) has finished.
1097:   210 func camera_ready() -> void:
1098:   211 	if _moving:
1099:   212 		await camera_arrived
1100:   213 
1101:   214 
1102:   215 func _process(delta: float) -> void:
1103:   216 	if not _moving:
1104:   217 		return
1105:   218 	_t = minf(_t + delta, _dur)
1106:   219 	var k := smoothstep(0.0, 1.0, _t / _dur)
1107:   220 	_set_pose([_from[0].lerp(_to[0], k), _from[1].lerp(_to[1], k), lerpf(_from[2], _to[2], k)])
1108:   221 	if _t >= _dur:
1109:   222 		_moving = false
1110:   223 		camera_arrived.emit()
1111:   224 
1112:   225 
1113:   226 func _set_pose(pose: Array) -> void:
1114:   227 	_cam.position = pose[0]
1115:   228 	_cam.look_at(pose[1])
1116:   229 	_cam.fov = pose[2]
1117:   230 	set_meta("look_target", pose[1])
1118:   231 
1119:   232 
1120:   233 func _target() -> Vector3:
1121:   234 	return get_meta("look_target", Vector3.ZERO)
1122: FILE: client/harness/look_audit.gd
1123:     1 extends SceneTree
1124:     2 ## Look audit for the L1 home base lighting (R1, docs/REALISM-GROWTH-PLAN.md). Run:
1125:     3 ##   <godot console exe> --headless --path client --script res://harness/look_audit.gd [-- --control]
1126:     4 ## Checks the environment and sun that RWHomeBase.build_environment() and build_sun() give the scene:
1127:     5 ##   - the background is a sky drawn by a PhysicalSkyMaterial (built in; no downloaded file);
1128:     6 ##   - ambient and reflected light come from that sky, not from a flat colour;
1129:     7 ##   - filmic tone map; SSAO, SDFGI and glow on; fog on and light (density above 0, at most MAX_FOG);
1130:     8 ##   - the sun casts shadows with a soft edge (angular distance above 0).
1131:     9 ## This proves the settings, not the look; the filmed checkpoint frames carry the look.
1132:    10 ## `--control` plants one change per setting and fails unless each raises its own named finding.
1133:    11 ## Exit 0 = pass, 1 = a check failed, 2 = could not run.
1134:    12 
1135:    13 const MAX_FOG := 0.01
1136:    14 
1137:    15 var fails: Array[String] = []
1138:    16 
1139:    17 
1140:    18 func _fail(msg: String) -> void:
1141:    19 	fails.append(msg)
1142:    20 	printerr("FAIL: ", msg)
1143:    21 
1144:    22 
1145:    23 func _init() -> void:
1146:    24 	var env_node := RWHomeBase.build_environment()
1147:    25 	var sun := RWHomeBase.build_sun()
1148:    26 	if env_node.environment == null:
1149:    27 		printerr("environment missing: ", RWHomeBase.ENVIRONMENT)
1150:    28 		env_node.free()
1151:    29 		sun.free()
1152:    30 		quit(2)
1153:    31 		return
1154:    32 	audit(env_node.environment, sun, "home base")
1155:    33 	if "--control" in OS.get_cmdline_user_args():
1156:    34 		_controls(env_node.environment, sun)
1157:    35 	env_node.free()
1158:    36 	sun.free()
1159:    37 	if fails.is_empty():
1160:    38 		print("LOOK AUDIT: PASS")
1161:    39 		quit(0)
1162:    40 	else:
1163:    41 		print("LOOK AUDIT: FAIL (", fails.size(), " problems)")
1164:    42 		quit(1)
1165:    43 
1166:    44 
1167:    45 func audit(env: Environment, sun: DirectionalLight3D, label: String) -> void:
1168:    46 	if env.background_mode != Environment.BG_SKY or env.sky == null:
1169:    47 		_fail("%s: background is not a sky" % label)
1170:    48 	elif not env.sky.sky_material is PhysicalSkyMaterial:
1171:    49 		_fail("%s: sky is not drawn by a PhysicalSkyMaterial" % label)
1172:    50 	if env.ambient_light_source != Environment.AMBIENT_SOURCE_SKY:
1173:    51 		_fail("%s: ambient light does not come from the sky" % label)
1174:    52 	if env.reflected_light_source != Environment.REFLECTION_SOURCE_SKY:
1175:    53 		_fail("%s: reflections do not come from the sky" % label)
1176:    54 	if env.tonemap_mode != Environment.TONE_MAPPER_FILMIC:
1177:    55 		_fail("%s: tone map is not filmic" % label)
1178:    56 	if not env.ssao_enabled:
1179:    57 		_fail("%s: SSAO is off" % label)
1180:    58 	if not env.sdfgi_enabled:
1181:    59 		_fail("%s: SDFGI is off" % label)
1182:    60 	if not env.glow_enabled:
1183:    61 		_fail("%s: glow is off" % label)
1184:    62 	if not env.fog_enabled:
1185:    63 		_fail("%s: fog is off" % label)
1186:    64 	elif env.fog_density <= 0.0 or env.fog_density > MAX_FOG:
1187:    65 		_fail("%s: fog density %.4f is not in (0, %.2f]" % [label, env.fog_density, MAX_FOG])
1188:    66 	if not sun.shadow_enabled:
1189:    67 		_fail("%s: sun casts no shadows" % label)
1190:    68 	if sun.light_angular_distance <= 0.0:
1191:    69 		_fail("%s: sun shadows have a hard edge (angular distance 0)" % label)
1192:    70 
1193:    71 
1194:    72 func _controls(base_env: Environment, base_sun: DirectionalLight3D) -> void:
1195:    73 	var before := fails.size()
1196:    74 	audit(base_env, base_sun, "<control baseline>")
1197:    75 	if fails.size() != before:
1198:    76 		_fail("control baseline: the unchanged environment produced findings")
1199:    77 	var cases := [
1200:    78 		["flat colour background", func(e: Environment, _s: DirectionalLight3D) -> void: e.background_mode = Environment.BG_COLOR, "background is not a sky"],
1201:    79 		["procedural sky instead of physical", func(e: Environment, _s: DirectionalLight3D) -> void: e.sky.sky_material = ProceduralSkyMaterial.new(), "PhysicalSkyMaterial"],
1202:    80 		["flat ambient colour", func(e: Environment, _s: DirectionalLight3D) -> void: e.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR, "ambient light"],
1203:    81 		["reflections off", func(e: Environment, _s: DirectionalLight3D) -> void: e.reflected_light_source = Environment.REFLECTION_SOURCE_DISABLED, "reflections"],
1204:    82 		["linear tone map", func(e: Environment, _s: DirectionalLight3D) -> void: e.tonemap_mode = Environment.TONE_MAPPER_LINEAR, "tone map"],
1205:    83 		["SSAO off", func(e: Environment, _s: DirectionalLight3D) -> void: e.ssao_enabled = false, "SSAO is off"],
1206:    84 		["SDFGI off", func(e: Environment, _s: DirectionalLight3D) -> void: e.sdfgi_enabled = false, "SDFGI is off"],
1207:    85 		["glow off", func(e: Environment, _s: DirectionalLight3D) -> void: e.glow_enabled = false, "glow is off"],
1208:    86 		["fog off", func(e: Environment, _s: DirectionalLight3D) -> void: e.fog_enabled = false, "fog is off"],
1209:    87 		["fog thick enough to hide the yard", func(e: Environment, _s: DirectionalLight3D) -> void: e.fog_density = 0.05, "fog density"],
1210:    88 		["sun shadows off", func(_e: Environment, s: DirectionalLight3D) -> void: s.shadow_enabled = false, "no shadows"],
1211:    89 		["hard-edged sun shadows", func(_e: Environment, s: DirectionalLight3D) -> void: s.light_angular_distance = 0.0, "hard edge"],
1212:    90 	]
1213:    91 	for c in cases:
1214:    92 		var env: Environment = base_env.duplicate(true)
1215:    93 		var sun: DirectionalLight3D = base_sun.duplicate()
1216:    94 		(c[1] as Callable).call(env, sun)
1217:    95 		var from := fails.size()
1218:    96 		audit(env, sun, "<control: %s>" % c[0])
1219:    97 		var found := false
1220:    98 		for i in range(from, fails.size()):
1221:    99 			if fails[i].contains(c[2]):
1222:   100 				found = true
1223:   101 		fails.resize(from)
1224:   102 		sun.free()
1225:   103 		if found:
1226:   104 			print("control %s: caught" % c[0])
1227:   105 		else:
1228:   106 			_fail("control not caught: %s (no finding containing '%s')" % [c[0], c[2]])
1229: FILE: client/harness/scene_audit.gd
1230:     1 extends SceneTree
1231:     2 ## Scene audit for the L1 home base (UNI-2953). Run:
1232:     3 ##   <godot console exe> --headless --path client --script res://harness/scene_audit.gd [-- --control]
1233:     4 ## Walks the geometry RWHomeBase.build_world() produces (no service, no scene tree needed) and checks every mesh:
1234:     5 ##   - it comes from an audited kit or equipment .glb (a primitive or any other mesh is a placeholder and fails, ACC-1b), and its
1235:     6 ##     geometry is byte-identical to a surface of that file loaded from disk, so a mesh that merely carries an audited resource
1236:     7 ##     path is still a placeholder (review L1 round 1, finding 3);
1237:     8 ##   - nothing else renders in its place: no material_override or material_overlay on the instance (round 1, finding 2);
1238:     9 ##   - nothing else renders at all: any VisualInstance3D in the world other than a MeshInstance3D or a Label3D (CSG shapes,
1239:    10 ##     MultiMesh instances, particles, sprites, decals) fails, because the audit cannot read its geometry or material and
1240:    11 ##     the triangle count would miss it (review L1 round 3, finding 1);
1241:    12 ##   - the instance is not scaled, so metre UVs stay metres on screen (round 1, note 12);
1242:    13 ##   - it has geometry (a .glb whose binary chunk was lost has none; review A2 note 4);
1243:    14 ##   - every surface carries the audited material for the file's kind (home_base.gd KIND -> MATERIALS), nothing else, and the
1244:    15 ##     attached material equals the file parsed from disk property by property, so a material that merely took over the
1245:    16 ##     audited path (take_over_path) is refused (review L1 round 2, finding 1);
1246:    17 ##   - kit pieces keep metre UVs: every triangle edge is as long in UV space as in metres (review A2 note 3);
1247:    18 ##   - the five area anchors and their labels exist;
1248:    19 ##   - the on-screen triangle total (every placed instance) is under the 150,000 budget. This is the real scene budget the
1249:    20 ##     Phase 5 inventory totals deferred to L1.
1250:    21 ## `--control` plants single defects and fails unless each raises its own named finding.
1251:    22 ## Exit 0 = pass, 1 = a check failed, 2 = could not run.
1252:    23 
1253:    24 const SCENE := "res://levels/l1_home_base/home_base.tscn"
1254:    25 const BUDGET := 150000
1255:    26 const UV_TOL := 0.002
1256:    27 
1257:    28 var fails: Array[String] = []
1258:    29 ## file name -> sha256 of every surface's arrays, loaded from the audited .glb files themselves (the reference).
1259:    30 var _reference := {}
1260:    31 ## material path -> the material parsed from disk, bypassing the resource cache (what the material audit audited).
1261:    32 var _disk := {}
1262:    33 
1263:    34 
1264:    35 func _fail(msg: String) -> void:
1265:    36 	fails.append(msg)
1266:    37 	printerr("FAIL: ", msg)
1267:    38 
1268:    39 
1269:    40 func _init() -> void:
1270:    41 	if not ResourceLoader.exists(SCENE):
1271:    42 		printerr("scene missing: ", SCENE)
1272:    43 		quit(2)
1273:    44 		return
1274:    45 	var scene: RWHomeBase = (load(SCENE) as PackedScene).instantiate()
1275:    46 	_load_reference()
1276:    47 	var world := scene.build_world()
1277:    48 	var triangles := audit(world, "home base")
1278:    49 	print("SCENE AUDIT: %d meshes, %d triangles on screen (budget %d)" % [RWHomeBase._meshes(world, []).size(), triangles, BUDGET])
1279:    50 	world.free()
1280:    51 	if "--control" in OS.get_cmdline_user_args():
1281:    52 		_controls(scene)
1282:    53 	scene.free()
1283:    54 	if fails.is_empty():
1284:    55 		print("SCENE AUDIT: PASS")
1285:    56 		quit(0)
1286:    57 	else:
1287:    58 		print("SCENE AUDIT: FAIL (", fails.size(), " problems)")
1288:    59 		quit(1)
1289:    60 
1290:    61 
1291:    62 ## Audits one built world. Returns the on-screen triangle total.
1292:    63 func audit(world: Node, label: String) -> int:
1293:    64 	var total := 0
1294:    65 	var meshes: Array = RWHomeBase._meshes(world, [])
1295:    66 	if meshes.is_empty():
1296:    67 		_fail("%s: no meshes" % label)
1297:    68 	for node: Node in _visuals(world, []):
1298:    69 		if not (node is MeshInstance3D or node is Label3D):
1299:    70 			_fail("%s: %s renders with %s, which the audit cannot check (only MeshInstance3D and Label3D may render)" % [label, node.get_path() if node.is_inside_tree() else node.name, node.get_class()])
1300:    71 	for mi: MeshInstance3D in meshes:
1301:    72 		var where := "%s: %s" % [label, mi.get_path() if mi.is_inside_tree() else mi.name]
1302:    73 		if mi.mesh == null:
1303:    74 			_fail("%s: no mesh" % where)
1304:    75 			continue
1305:    76 		if mi.material_override != null or mi.material_overlay != null:
1306:    77 			_fail("%s: material_override or material_overlay is set (%s); only the audited surface materials may render" % [where,
1307:    78 				mi.material_override.resource_path if mi.material_override else mi.material_overlay.resource_path])
1308:    79 		var scale := _world_basis(mi, world).get_scale()
1309:    80 		if not scale.is_equal_approx(Vector3.ONE):
1310:    81 			_fail("%s: instance is scaled %s; kit UVs are metres only at scale 1" % [where, scale])
1311:    82 		var src := String(mi.mesh.resource_path).get_slice("::", 0)
1312:    83 		var file := src.get_file()
1313:    84 		if not ((src.begins_with(RWHomeBase.KIT) or src.begins_with(RWHomeBase.EQUIPMENT)) and RWHomeBase.KIND.has(file)):
1314:    85 			_fail("%s: mesh %s is not from the audited kit or equipment files (placeholder?)" % [where, mi.mesh.resource_path])
1315:    86 			continue
1316:    87 		var want: String = RWHomeBase.MATERIALS[RWHomeBase.KIND[file]]
1317:    88 		if mi.mesh.get_surface_count() == 0:
1318:    89 			_fail("%s: %s has no geometry" % [where, file])
1319:    90 			continue
1320:    91 		for s in mi.mesh.get_surface_count():
1321:    92 			var mat := mi.get_surface_override_material(s)
1322:    93 			if mat == null or not RWHomeBase.MATERIALS.values().has(mat.resource_path):
1323:    94 				_fail("%s: %s surface %d material %s is not an audited material" % [where, file, s, mat.resource_path if mat else "<none>"])
1324:    95 			elif mat.resource_path != want:
1325:    96 				_fail("%s: %s surface %d has the wrong material %s, expected %s" % [where, file, s, mat.resource_path, want])
1326:    97 			elif not _same_material(mat, _from_disk(want)):
1327:    98 				_fail("%s: %s surface %d material does not equal the audited material on disk at %s (took over the path?)" % [where, file, s, want])
1328:    99 			var arrays := mi.mesh.surface_get_arrays(s)
1329:   100 			if not (_reference.get(file, []) as Array).has(_arrays_hash(mi.mesh, s)):
1330:   101 				_fail("%s: %s surface %d geometry does not match the audited file (placeholder carrying an audited path?)" % [where, file, s])
1331:   102 			var verts: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
1332:   103 			var idx: PackedInt32Array = arrays[Mesh.ARRAY_INDEX]
1333:   104 			if verts.is_empty():
1334:   105 				_fail("%s: %s surface %d has no vertices" % [where, file, s])
1335:   106 				continue
1336:   107 			total += (idx.size() if not idx.is_empty() else verts.size()) / 3
1337:   108 			if src.begins_with(RWHomeBase.KIT):
1338:   109 				_check_uv(arrays, "%s: %s surface %d" % [where, file, s])
1339:   110 	for id in RWTypes.AREAID_ALL:
1340:   111 		if world.find_child("area_" + id, true, false) == null:
1341:   112 			_fail("%s: area %s missing" % [label, id])
1342:   113 		if world.find_child("label_" + id, true, false) == null:
1343:   114 			_fail("%s: label for area %s missing" % [label, id])
1344:   115 	if total >= BUDGET:
1345:   116 		_fail("%s: %d triangles on screen, budget %d" % [label, total, BUDGET])
1346:   117 	return total
1347:   118 
1348:   119 
1349:   120 ## Metre UVs: for every triangle edge, UV length equals 3D length (box projection along the face's axis keeps lengths).
1350:   121 func _check_uv(arrays: Array, where: String) -> void:
1351:   122 	var verts: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
1352:   123 	var uvs: PackedVector2Array = arrays[Mesh.ARRAY_TEX_UV] if arrays[Mesh.ARRAY_TEX_UV] != null else PackedVector2Array()
1353:   124 	var idx: PackedInt32Array = arrays[Mesh.ARRAY_INDEX]
1354:   125 	if uvs.size() != verts.size():
1355:   126 		_fail("%s: no UVs (%d uv for %d vertices)" % [where, uvs.size(), verts.size()])
1356:   127 		return
1357:   128 	var n := idx.size() if not idx.is_empty() else verts.size()
1358:   129 	for t in range(0, n - 2, 3):
1359:   130 		for e in 3:
1360:   131 			var a := idx[t + e] if not idx.is_empty() else t + e
1361:   132 			var b := idx[t + (e + 1) % 3] if not idx.is_empty() else t + (e + 1) % 3
1362:   133 			var metres := verts[a].distance_to(verts[b])
1363:   134 			var uv := uvs[a].distance_to(uvs[b])
1364:   135 			if absf(metres - uv) > UV_TOL:
1365:   136 				_fail("%s: UV edge %.4f != %.4f m (UVs not in metres)" % [where, uv, metres])
1366:   137 				return
1367:   138 
1368:   139 
1369:   140 ## Loads every audited .glb from disk and records the hash of each surface's arrays.
1370:   141 func _load_reference() -> void:
1371:   142 	for file in RWHomeBase.KIND:
1372:   143 		var dir: String = RWHomeBase.EQUIPMENT if RWHomeBase.KIND[file] == "equipment" else RWHomeBase.KIT
1373:   144 		var hashes: Array = []
1374:   145 		var piece: Node = (load(dir + file) as PackedScene).instantiate()
1375:   146 		for mi: MeshInstance3D in RWHomeBase._meshes(piece, []):
1376:   147 			for s in mi.mesh.get_surface_count():
1377:   148 				hashes.append(_arrays_hash(mi.mesh, s))
1378:   149 		piece.free()
1379:   150 		_reference[file] = hashes
1380:   151 
1381:   152 
1382:   153 ## sha256 of a surface's primitive type and arrays: the same arrays drawn as lines or points are a different surface
1383:   154 ## (review L1 round 3, note 6).
1384:   155 static func _arrays_hash(mesh: Mesh, s: int) -> String:
1385:   156 	var ctx := HashingContext.new()
1386:   157 	ctx.start(HashingContext.HASH_SHA256)
1387:   158 	ctx.update(var_to_bytes([mesh.surface_get_primitive_type(s), mesh.surface_get_arrays(s)]))
1388:   159 	return ctx.finish().hex_encode()
1389:   160 
1390:   161 
1391:   162 ## Every node that draws, whatever its class.
1392:   163 static func _visuals(node: Node, out: Array) -> Array:
1393:   164 	if node is VisualInstance3D:
1394:   165 		out.append(node)
1395:   166 	for child in node.get_children():
1396:   167 		_visuals(child, out)
1397:   168 	return out
1398:   169 
1399:   170 
1400:   171 ## The material as the file on disk defines it, loaded past the cache so a take_over_path forgery cannot answer for it.
1401:   172 func _from_disk(path: String) -> Material:
1402:   173 	if not _disk.has(path):
1403:   174 		_disk[path] = ResourceLoader.load(path, "", ResourceLoader.CACHE_MODE_IGNORE)
1404:   175 	return _disk[path]
1405:   176 
1406:   177 
1407:   178 ## Same class and every stored property equal (resources compared by their path).
1408:   179 static func _same_material(a: Material, b: Material) -> bool:
1409:   180 	if a == null or b == null or a.get_class() != b.get_class():
1410:   181 		return false
1411:   182 	for prop in b.get_property_list():
1412:   183 		var name: String = prop.name
1413:   184 		if not (prop.usage & PROPERTY_USAGE_STORAGE) or name in ["resource_path", "resource_name", "resource_local_to_scene", "resource_scene_unique_id", "script"]:
1414:   185 			continue
1415:   186 		if _comparable(a.get(name)) != _comparable(b.get(name)):
1416:   187 			return false
1417:   188 	return true
1418:   189 
1419:   190 
1420:   191 static func _comparable(v: Variant) -> Variant:
1421:   192 	if v is Resource:
1422:   193 		return (v as Resource).resource_path
1423:   194 	return v
1424:   195 
1425:   196 
1426:   197 ## The instance's basis in world space, the World root included (review L1 round 2, note 11); the root is not in a
1427:   198 ## scene tree, so this walks the parents by hand.
1428:   199 static func _world_basis(node: Node3D, _world: Node) -> Basis:
1429:   200 	var basis := node.transform.basis
1430:   201 	var p := node.get_parent()
1431:   202 	while p != null:
1432:   203 		if p is Node3D:
1433:   204 			basis = (p as Node3D).transform.basis * basis
1434:   205 		p = p.get_parent()
1435:   206 	return basis
1436:   207 
1437:   208 
1438:   209 func _control(label: String, world: Node, needle: String) -> void:
1439:   210 	var before := fails.size()
1440:   211 	audit(world, "<control: %s>" % label)
1441:   212 	var found := false
1442:   213 	for i in range(before, fails.size()):
1443:   214 		if fails[i].contains(needle):
1444:   215 			found = true
1445:   216 	fails.resize(before)
1446:   217 	world.free()
1447:   218 	if found:
1448:   219 		print("control %s: caught" % label)
1449:   220 	else:
1450:   221 		_fail("control not caught: %s (no finding containing '%s')" % [label, needle])
1451:   222 
1452:   223 
1453:   224 func _first(world: Node, file: String) -> MeshInstance3D:
1454:   225 	for mi: MeshInstance3D in RWHomeBase._meshes(world, []):
1455:   226 		if String(mi.mesh.resource_path).get_slice("::", 0).get_file() == file:
1456:   227 			return mi
1457:   228 	return null
1458:   229 
1459:   230 
1460:   231 func _controls(scene: RWHomeBase) -> void:
1461:   232 	var w := scene.build_world()
1462:   233 	var before := fails.size()
1463:   234 	audit(w, "<control: untouched world>")
1464:   235 	if fails.size() != before:
1465:   236 		_fail("control baseline: the untouched world produced findings")
1466:   237 	w.free()
1467:   238 
1468:   239 	w = scene.build_world()
1469:   240 	var cube := MeshInstance3D.new()
1470:   241 	cube.mesh = BoxMesh.new()
1471:   242 	w.add_child(cube)
1472:   243 	_control("placeholder cube", w, "not from the audited kit")
1473:   244 
1474:   245 	# Renderers that are not MeshInstance3D escaped the mesh walk entirely (round 3, finding 1).
1475:   246 	w = scene.build_world()
1476:   247 	w.add_child(CSGBox3D.new())
1477:   248 	_control("CSG box in the world", w, "cannot check")
1478:   249 
1479:   250 	w = scene.build_world()
1480:   251 	var mmi := MultiMeshInstance3D.new()
1481:   252 	var mm := MultiMesh.new()
1482:   253 	mm.transform_format = MultiMesh.TRANSFORM_3D
1483:   254 	mm.mesh = BoxMesh.new()
1484:   255 	mm.instance_count = 1
1485:   256 	mmi.multimesh = mm
1486:   257 	w.add_child(mmi)
1487:   258 	_control("MultiMesh of boxes in the world", w, "cannot check")
1488:   259 
1489:   260 	# The audited floor arrays drawn as lines instead of triangles (round 3, note 6).
1490:   261 	w = scene.build_world()
1491:   262 	var lines := MeshInstance3D.new()
1492:   263 	var lm := ArrayMesh.new()
1493:   264 	lm.add_surface_from_arrays(Mesh.PRIMITIVE_LINES, _first(w, "floor_2x2.glb").mesh.surface_get_arrays(0))
1494:   265 	lm.take_over_path(RWHomeBase.KIT + "floor_2x2.glb::lines")
1495:   266 	lines.mesh = lm
1496:   267 	lines.set_surface_override_material(0, load(RWHomeBase.MATERIALS["floor"]))
1497:   268 	w.add_child(lines)
1498:   269 	_control("audited floor arrays drawn as lines", w, "does not match the audited file")
1499:   270 
1500:   271 	w = scene.build_world()
1501:   272 	var floor := _first(w, "floor_2x2.glb")
1502:   273 	floor.set_surface_override_material(0, load(RWHomeBase.MATERIALS["wall"]))
1503:   274 	_control("floor with the wall material", w, "wrong material")
1504:   275 
1505:   276 	w = scene.build_world()
1506:   277 	_first(w, "wall_2.glb").set_surface_override_material(0, StandardMaterial3D.new())
1507:   278 	_control("unaudited material on a wall", w, "not an audited material")
1508:   279 
1509:   280 	w = scene.build_world()
1510:   281 	_first(w, "corner_post.glb").set_surface_override_material(0, null)
1511:   282 	_control("no material on a post", w, "not an audited material")
1512:   283 
1513:   284 	w = scene.build_world()
1514:   285 	_first(w, "floor_2x2.glb").material_override = StandardMaterial3D.new()
1515:   286 	_control("material_override on a floor", w, "material_override")
1516:   287 
1517:   288 	# A procedural mesh with the floor material and an unused resource path under the audited file (round 1, finding 3).
1518:   289 	w = scene.build_world()
1519:   290 	var forged := MeshInstance3D.new()
1520:   291 	var am := ArrayMesh.new()
1521:   292 	am.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, BoxMesh.new().get_mesh_arrays())
1522:   293 	am.take_over_path(RWHomeBase.KIT + "floor_2x2.glb::forged")
1523:   294 	forged.mesh = am
1524:   295 	forged.set_surface_override_material(0, load(RWHomeBase.MATERIALS["floor"]))
1525:   296 	w.add_child(forged)
1526:   297 	_control("procedural mesh carrying an audited path", w, "does not match the audited file")
1527:   298 
1528:   299 	w = scene.build_world()
1529:   300 	_first(w, "floor_2x2.glb").scale = Vector3(2, 2, 2)
1530:   301 	_control("kit instance scaled by two", w, "is scaled")
1531:   302 
1532:   303 	w = scene.build_world()
1533:   304 	w.scale = Vector3(2, 2, 2)
1534:   305 	_control("World root scaled by two", w, "is scaled")
1535:   306 
1536:   307 	# A ShaderMaterial that takes over the audited floor path (round 2, finding 1). take_over_path replaces the
1537:   308 	# cached material, so the cache entry is reloaded from disk right after, before the next control builds a world.
1538:   309 	w = scene.build_world()
1539:   310 	var real_floor: Material = load(RWHomeBase.MATERIALS["floor"])
1540:   311 	var forged_mat := ShaderMaterial.new()
1541:   312 	forged_mat.take_over_path(RWHomeBase.MATERIALS["floor"])
1542:   313 	_first(w, "floor_2x2.glb").set_surface_override_material(0, forged_mat)
1543:   314 	_control("ShaderMaterial that took over the audited floor path", w, "does not equal the audited material on disk")
1544:   315 	# Give the path back to the original object, so later worlds load the real floor (round 4, note 6), and prove it.
1545:   316 	real_floor.take_over_path(RWHomeBase.MATERIALS["floor"])
1546:   317 	w = scene.build_world()
1547:   318 	var clean_from := fails.size()
1548:   319 	audit(w, "<control aftermath: untouched world after the path takeover>")
1549:   320 	w.free()
1550:   321 	if fails.size() != clean_from:
1551:   322 		_fail("control aftermath: the path takeover leaked into later worlds")
1552:   323 
1553:   324 	w = scene.build_world()
1554:   325 	w.find_child("area_office", true, false).free()
1555:   326 	_control("office anchor removed", w, "area office missing")
1556:   327 
1557:   328 	w = scene.build_world()
1558:   329 	var post := _first(w, "corner_post.glb")
1559:   330 	var empty := ArrayMesh.new()
1560:   331 	empty.take_over_path(post.mesh.resource_path)
1561:   332 	post.mesh = empty
1562:   333 	_control("kit mesh with no geometry", w, "has no geometry")
1563:   334 
1564:   335 	# UV scale regression inside a kit mesh (review A2 note 3): the same arrays with UVs at half scale.
1565:   336 	w = scene.build_world()
1566:   337 	var arrays := _first(w, "wall_2.glb").mesh.surface_get_arrays(0)
1567:   338 	var scaled := PackedVector2Array()
1568:   339 	for uv in arrays[Mesh.ARRAY_TEX_UV]:
1569:   340 		scaled.append(uv * 0.5)
1570:   341 	arrays[Mesh.ARRAY_TEX_UV] = scaled
1571:   342 	var before2 := fails.size()
1572:   343 	_check_uv(arrays, "<control: UVs at half scale>")
1573:   344 	var hit := false
1574:   345 	for i in range(before2, fails.size()):
1575:   346 		if fails[i].contains("not in metres"):
1576:   347 			hit = true
1577:   348 	fails.resize(before2)
1578:   349 	w.free()
1579:   350 	if hit:
1580:   351 		print("control UVs at half scale: caught")
1581:   352 	else:
1582:   353 		_fail("control not caught: UVs at half scale")
1583: FILE: client/debug/run_executor.gd
1584:     1 extends Node
1585:     2 ## Scripted run executor. DEBUG HARNESS BUILDS ONLY (lives under res://debug/).
1586:     3 ## Reads a run file, prepares the isolated test service, sends each action as an ORDINARY command
1587:     4 ## (the service applies every rule), evaluates assertions against the state the service returns,
1588:     5 ## and writes a completion record. tools/check_completion.py then rejects any record whose counts,
1589:     6 ## checkpoints or file hash do not match the run file.
1590:     7 ##
1591:     8 ## Run file shape (JSON):
1592:     9 ## {"run_id": "...", "setup": {"goto": "briefing"},
1593:    10 ##  "actions": [{"type": "decide", "choice": "seek-support"} | {"type": "reflect"} | {"type": "complete"}
1594:    11 ##              | {"raw": {...}}   (send exactly this payload, for negative tests)
1595:    12 ##              optional "actor": "<id>" sends as another identity; "" sends none (negative tests)],
1596:    13 ##  "assertions": [{"after_action": 1, "path": "stage", "equals": "consequence"}
1597:    14 ##                 | {"after_action": 1, "response": "status", "equals": 409}],
1598:    15 ##  "checkpoints": [{"name": "after-decide", "after_action": 1}]}
1599:    16 ## A checkpoint may name a camera view ("camera": "wide"). With --rw-checkpoints=<dir> (filmed level runs, not headless),
1600:    17 ## each checkpoint moves the main scene's camera to that view, re-reads the service into the display, saves the frame as
1601:    18 ## <dir>/<name>.png and records what the scene displayed under "display" (compared with the service state by tools/run_level.py).
1602:    19 
1603:    20 var _record := {}
1604:    21 var _display := {}
1605:    22 var _checkpoint_dir := ""
1606:    23 
1607:    24 
1608:    25 func run(run_file: String, record_path: String) -> void:
1609:    26 	var exit_code := await _run(run_file, record_path)
1610:    27 	get_tree().quit(exit_code)
1611:    28 
1612:    29 
1613:    30 func _run(run_file: String, record_path: String) -> int:
1614:    31 	var text := FileAccess.get_file_as_string(run_file)
1615:    32 	var spec: Variant = JSON.parse_string(text)
1616:    33 	if typeof(spec) != TYPE_DICTIONARY:
1617:    34 		return _fail(record_path, "run file is not a JSON object")
1618:    35 	var console: Node = get_node_or_null("/root/DebugConsole")
1619:    36 	if console == null:
1620:    37 		await get_tree().process_frame
1621:    38 		console = get_node_or_null("/root/DebugConsole")
1622:    39 	if console == null:
1623:    40 		return _fail(record_path, "DebugConsole not present")
1624:    41 	if not await console.is_test_service():
1625:    42 		return _fail(record_path, "service is not the isolated test service")
1626:    43 
1627:    44 	var client := RWServiceClient.new(console.test_service_url)
1628:    45 	add_child(client)
1629:    46 	var setup: Dictionary = spec.get("setup", {})
1630:    47 	var prep: Dictionary = await console.goto_stage(String(setup.get("goto", "briefing")))
1631:    48 	if not prep.ok:
1632:    49 		return _fail(record_path, "setup failed: %s" % JSON.stringify(prep.body))
1633:    50 	await client.refresh()
1634:    51 
1635:    52 	var actions: Array = spec.get("actions", [])
1636:    53 	var assertions: Array = spec.get("assertions", [])
1637:    54 	var checkpoints: Array = spec.get("checkpoints", [])
1638:    55 	var responses: Array = []
1639:    56 	var commands_sent: Array = []
1640:    57 	var states: Array = [client.state.duplicate(true)]
1641:    58 	var checkpoints_hit: Array = []
1642:    59 	var actions_run := 0
1643:    60 	var run_id := String(spec.get("run_id", "run"))
1644:    61 	_checkpoint_dir = load("res://core/boot.gd").user_arg("--rw-checkpoints=")
1645:    62 	var scene := get_tree().current_scene
1646:    63 	if scene != null and scene.has_method("camera_ready"):
1647:    64 		_step("camera_ready start")
1648:    65 		await scene.camera_ready()  # the owner camera's opening move plays before the first command (L1 ACC-1c)
1649:    66 		_step("camera_ready done")
1650:    67 
1651:    68 	await _checkpoint(checkpoints, 0, checkpoints_hit)
1652:    69 	for i in actions.size():
1653:    70 		var action: Dictionary = actions[i]
1654:    71 		var command: Dictionary
1655:    72 		if action.has("raw"):
1656:    73 			command = action.raw
1657:    74 		else:
1658:    75 			var id := "%s-%d" % [run_id, i + 1]
1659:    76 			match String(action.get("type", "")):
1660:    77 				RWTypes.COMMANDTYPE_DECIDE:
1661:    78 					command = RWTypes.decide(id, client.revision(), String(action.get("choice", "")))
1662:    79 				RWTypes.COMMANDTYPE_REFLECT:
1663:    80 					command = RWTypes.reflect(id, client.revision())
1664:    81 				RWTypes.COMMANDTYPE_COMPLETE:
1665:    82 					command = RWTypes.complete(id, client.revision())
1666:    83 				_:
1667:    84 					command = action
1668:    85 		var response: Dictionary = await client.send(command, action.get("actor", null))
1669:    86 		var body: Variant = response.body
1670:    87 		var is_dict := typeof(body) == TYPE_DICTIONARY
1671:    88 		commands_sent.append(command)
1672:    89 		responses.append({
1673:    90 			"status": response.status,
1674:    91 			"code": String(body.get("code", "")) if is_dict else "",
1675:    92 			"reason": String(body.get("reason", "")) if is_dict else "",
1676:    93 			"replayed": bool(body.get("replayed", false)) if is_dict else false,
1677:    94 		})
1678:    95 		await client.refresh()
1679:    96 		states.append(client.state.duplicate(true))
1680:    97 		actions_run += 1
1681:    98 		await _checkpoint(checkpoints, actions_run, checkpoints_hit)
1682:    99 
1683:   100 	var assertions_run := 0
1684:   101 	var assertions_passed := 0
1685:   102 	var results: Array = []
1686:   103 	for a in assertions:
1687:   104 		assertions_run += 1
1688:   105 		var after := int(a.get("after_action", actions_run))
1689:   106 		var actual: Variant = null
1690:   107 		if a.has("path"):
1691:   108 			actual = _dig(states[clampi(after, 0, states.size() - 1)], String(a.path))
1692:   109 		elif a.has("response") and after >= 1 and after <= responses.size():
1693:   110 			actual = responses[after - 1].get(String(a.response))
1694:   111 		var passed := _same(actual, a.get("equals"))
1695:   112 		if passed:
1696:   113 			assertions_passed += 1
1697:   114 		results.append({"assertion": a, "actual": actual, "passed": passed})
1698:   115 
1699:   116 	_record = {
1700:   117 		"run_id": run_id,
1701:   118 		"run_file_sha256": FileAccess.get_sha256(run_file),
1702:   119 		"actions_run": actions_run,
1703:   120 		"assertions_run": assertions_run,
1704:   121 		"assertions_passed": assertions_passed,
1705:   122 		"checkpoints_hit": checkpoints_hit,
1706:   123 		"results": results,
1707:   124 		"commands_sent": commands_sent,
1708:   125 		"responses": responses,
1709:   126 		"states": states,
1710:   127 		"final_state": client.state,
1711:   128 		"godot_version": Engine.get_version_info().string,
1712:   129 		"debug_build": OS.is_debug_build(),
1713:   130 	}
1714:   131 	if not _display.is_empty():
1715:   132 		_record["display"] = _display
1716:   133 	_write(record_path)
1717:   134 	return 0 if assertions_passed == assertions_run else 1
1718:   135 
1719:   136 
1720:   137 func _checkpoint(checkpoints: Array, after: int, hit: Array) -> void:
1721:   138 	for c in checkpoints:
1722:   139 		if int(c.get("after_action", -1)) == after:
1723:   140 			var name := String(c.get("name", ""))
1724:   141 			hit.append(name)
1725:   142 			if _checkpoint_dir != "":
1726:   143 				await _capture(name, String(c.get("camera", "")))
1727:   144 
1728:   145 
1729:   146 ## Film evidence for one checkpoint: camera to the named view, display re-read from the service, frame saved.
1730:   147 func _capture(name: String, view: String) -> void:
1731:   148 	var scene := get_tree().current_scene
1732:   149 	if scene == null:
1733:   150 		return
1734:   151 	_step("capture %s: camera to %s" % [name, view])
1735:   152 	if view != "" and scene.has_method("show_view"):
1736:   153 		await scene.show_view(view)
1737:   154 	_step("capture %s: refresh" % name)
1738:   155 	if scene.has_method("refresh"):
1739:   156 		await scene.refresh()
1740:   157 	if scene.has_method("displayed_state"):
1741:   158 		_display[name] = scene.displayed_state()
1742:   159 	if DisplayServer.get_name() == "headless":
1743:   160 		return
1744:   161 	_step("capture %s: waiting for the frame to draw" % name)
1745:   162 	await RenderingServer.frame_post_draw
1746:   163 	_step("capture %s: frame drawn" % name)
1747:   164 	var img := get_viewport().get_texture().get_image()
1748:   165 	img.save_png(_checkpoint_dir.path_join(name + ".png"))
1749:   166 
1750:   167 
1751:   168 func _dig(state: Variant, path: String) -> Variant:
1752:   169 	var cur: Variant = state
1753:   170 	for part in path.split("."):
1754:   171 		if typeof(cur) != TYPE_DICTIONARY or not (cur as Dictionary).has(part):
1755:   172 			return null
1756:   173 		cur = cur[part]
1757:   174 	return cur
1758:   175 
1759:   176 
1760:   177 func _same(a: Variant, b: Variant) -> bool:
1761:   178 	if (typeof(a) == TYPE_INT or typeof(a) == TYPE_FLOAT) and (typeof(b) == TYPE_INT or typeof(b) == TYPE_FLOAT):
1762:   179 		return float(a) == float(b)
1763:   180 	return typeof(a) == typeof(b) and a == b
1764:   181 
1765:   182 
1766:   183 func _fail(record_path: String, reason: String) -> int:
1767:   184 	_record = {"error": reason, "actions_run": 0, "assertions_run": 0, "assertions_passed": 0, "checkpoints_hit": []}
1768:   185 	_write(record_path)
1769:   186 	push_error(reason)
1770:   187 	return 2
1771:   188 
1772:   189 
1773:   190 func _write(record_path: String) -> void:
1774:   191 	if record_path == "":
1775:   192 		print(JSON.stringify(_record))
1776:   193 		return
1777:   194 	var f := FileAccess.open(record_path, FileAccess.WRITE)
1778:   195 	f.store_string(JSON.stringify(_record, "  "))
1779:   196 	f.close()
1780:   197 
1781:   198 
1782:   199 ## One line per wait in the filmed run, with the engine frame, so a stalled run shows which wait it stopped at in
1783:   200 ## run_level.py's client output (three filmed runs stalled on 11-12 Oct with no record; cause not yet found).
1784:   201 func _step(what: String) -> void:
1785:   202 	print("RUN STEP f=%d %s" % [Engine.get_process_frames(), what])
1786: FILE: tools/run_level.py
1787:     1 """Filmed level run (L1 onward): one scripted run against the ISOLATED TEST service, recorded with Godot's Movie Maker.
1788:     2 
1789:     3 Unlike tools/run_harness.py (headless, Phase 4), the client runs in a window so the film and the checkpoint frames exist:
1790:     4   <out>/run.avi                         Movie Maker recording of the whole run (record-keeping only; never a performance measure)
1791:     5   <out>/checkpoints/<name>.png          the frame at each checkpoint, after the camera moved to the checkpoint's view
1792:     6   <out>/<run>.record.json               the client's completion record (now with a "display" snapshot per checkpoint)
1793:     7   <out>/<run>.service-evidence.json     the service's own attempt log, fetched by this tool
1794:     8   <out>/level-run.json                  the verdict and every reason
1795:     9 
1796:    10 ACCEPTED requires all of: check_completion accepts the record against the service attempt log (as in Phase 4); run.avi
1797:    11 exists and declares at least MIN_FRAMES frames; every checkpoint PNG exists at the run resolution and is not blank; and at
1798:    12 every checkpoint what the scene DISPLAYED equals what the SERVICE held (L1 RUL-1): the display snapshot is compared, field
1799:    13 for field, with the recorded state after that checkpoint's action, which check_completion has already bound to the
1800:    14 service's attempt log. Controls then prove each new check can fail: a display snapshot with a value the service never held,
1801:    15 a missing frame, a blank frame, a film with no frames. Each must be rejected for its own reason.
1802:    16 
1803:    17 Usage: python tools/run_level.py client/harness/runs/l1-home-base.json [--service-dir D:\\ug-wt-rw-service] [--out receipts/L1]
1804:    18 exit 0 = ACCEPTED and every control behaved, 1 = otherwise
1805:    19 """
1806:    20 import argparse
1807:    21 import copy
1808:    22 import hashlib
1809:    23 import json
1810:    24 import os
1811:    25 import shutil
1812:    26 import struct
1813:    27 import subprocess
1814:    28 import sys
1815:    29 
1816:    30 import zlib
1817:    31 
1818:    32 ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
1819:    33 sys.path.insert(0, os.path.join(ROOT, "tools"))
1820:    34 import check_completion  # noqa: E402
1821:    35 import run_harness as rh  # noqa: E402
1822:    36 
1823:    37 WIDTH, HEIGHT, FPS = 1920, 1080, 30
1824:    38 # A filmed L1 run takes about 20 s (55 s inside the done gate). Three runs stalled on 11-12 Oct without a cause found;
1825:    39 # a short cap turns a stall into a fast failure, and the client's RUN STEP lines show where it stopped.
1826:    40 CLIENT_TIMEOUT_S = 180
1827:    41 MIN_FRAMES = 60           # two seconds of film at FPS
1828:    42 MIN_COLOURS = 200         # a rendered home base has far more; a blank or single-colour frame has one
1829:    43 NONE = "-"
1830:    44 NAV = ["Home Base", "Missions", "Training", "Business", "Community", "Opportunities"]
1831:    45 STATS = {"reputation": "Reputation", "businessCredits": "Business Credits", "capability": "Capability", "industryContribution": "Industry Contribution"}
1832:    46 AREAS = ["office", "dispatch", "equipment-bay", "vehicle-area", "drying-storage"]
1833:    47 
1834:    48 
1835:    49 def run_client_filmed(run_file, record, service_url, out):
1836:    50     cp_dir = os.path.join(out, "checkpoints")
1837:    51     shutil.rmtree(cp_dir, ignore_errors=True)
1838:    52     os.makedirs(cp_dir)
1839:    53     avi = os.path.join(out, "run.avi")
1840:    54     if os.path.exists(avi):
1841:    55         os.remove(avi)
1842:    56     args = [rh.GODOT, "--path", rh.CLIENT, "--write-movie", avi, "--fixed-fps", str(FPS), "--resolution", f"{WIDTH}x{HEIGHT}", "--",
1843:    57             f"--rw-run={run_file}", f"--rw-record={record}", f"--rw-test-service={service_url}", f"--rw-service={service_url}",
1844:    58             f"--rw-checkpoints={cp_dir}"]
1845:    59     proc = subprocess.Popen(args, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
1846:    60     try:
1847:    61         out, _ = proc.communicate(timeout=CLIENT_TIMEOUT_S)
1848:    62     except subprocess.TimeoutExpired:
1849:    63         # The WinGet shim starts the engine as a child; killing only the shim leaves the engine filming (11 Oct).
1850:    64         subprocess.run(["taskkill", "/PID", str(proc.pid), "/T", "/F"], capture_output=True)
1851:    65         out, _ = proc.communicate()
1852:    66         out = (out or "") + f"\nclient timed out after {CLIENT_TIMEOUT_S} s; process tree stopped"
1853:    67     return subprocess.CompletedProcess(args, proc.returncode, out, ""), avi, cp_dir
1854:    68 
1855:    69 
1856:    70 def avi_frames(path):
1857:    71     """(declared, present): dwTotalFrames from the AVI main header and the video frame chunks actually present in the
1858:    72     movi list. None if the file is not an AVI with a main header. A header alone proves nothing: a film cut after its
1859:    73     header still declares every frame, so the chunks are counted. Whether each chunk is a picture is film_decode's job."""
1860:    74     try:
1861:    75         with open(path, "rb") as f:
1862:    76             data = f.read()
1863:    77     except OSError:
1864:    78         return None
1865:    79     if len(data) < 12 or data[:4] != b"RIFF" or data[8:12] != b"AVI ":
1866:    80         return None
1867:    81     declared, present, pos = None, 0, 12
1868:    82     while pos + 8 <= len(data):
1869:    83         tag, size = data[pos:pos + 4], struct.unpack("<I", data[pos + 4:pos + 8])[0]
1870:    84         if tag == b"LIST":
1871:    85             kind = data[pos + 8:pos + 12]
1872:    86             if kind == b"hdrl" and data[pos + 12:pos + 16] == b"avih":
1873:    87                 declared = struct.unpack("<I", data[pos + 36:pos + 40])[0]
1874:    88             if kind == b"movi":
1875:    89                 inner = pos + 12
1876:    90                 end = min(pos + 8 + size, len(data))
1877:    91                 while inner + 8 <= end:
1878:    92                     sub, sub_size = data[inner:inner + 4], struct.unpack("<I", data[inner + 4:inner + 8])[0]
1879:    93                     if sub[2:4] in (b"dc", b"db") and inner + 8 + sub_size <= len(data):
1880:    94                         present += 1
1881:    95                     inner += 8 + sub_size + (sub_size & 1)
1882:    96         pos += 8 + size + (size & 1)
1883:    97     return None if declared is None else (declared, present)
1884:    98 
1885:    99 
1886:   100 def film_decode(path):
1887:   101     """(decoded, first_bad): how many video frame chunks of the AVI Godot's own JPEG decoder opens as a WIDTH x HEIGHT
1888:   102     picture, and the first failure. client/harness/film_decode.gd does the decoding (review L1 round 4, finding 1: a
1889:   103     structure walk accepted frames no decoder can open; the gate's Python has no image library, Godot is already the
1890:   104     toolchain). Fails closed: if Godot cannot run, nothing counts as decoded."""
1891:   105     try:
1892:   106         r = subprocess.run([rh.GODOT, "--headless", "--path", rh.CLIENT, "--script", "res://harness/film_decode.gd", "--",
1893:   107                             os.path.abspath(path), str(WIDTH), str(HEIGHT)], capture_output=True, text=True, timeout=300)
1894:   108     except (OSError, subprocess.TimeoutExpired) as e:
1895:   109         return 0, f"film decoder did not run: {type(e).__name__}"
1896:   110     for line in r.stdout.splitlines():
1897:   111         if line.startswith("{"):
1898:   112             out = json.loads(line)
1899:   113             bad = out.get("first_bad")
1900:   114             return int(out.get("decoded", 0)), (f"frame {bad['index']} {bad['reason']}" if bad else None)
1901:   115     return 0, f"film decoder printed no result (exit {r.returncode})"
1902:   116 
1903:   117 
1904:   118 PNG_SIG = b"\x89PNG\r\n\x1a\n"
1905:   119 PNG_CHANNELS = {0: 1, 2: 3, 3: 1, 4: 2, 6: 4}  # colour type -> samples per pixel
1906:   120 
1907:   121 
1908:   122 def png_read(path):
1909:   123     """(width, height, distinct colour count capped at MIN_COLOURS + 1) of an 8-bit non-interlaced PNG, read with the
1910:   124     standard library only (the done gate runs this file without the user's site-packages, so no Pillow). Raises ValueError
1911:   125     on anything that is not such a PNG. Counting stops as soon as more than MIN_COLOURS colours are seen."""
1912:   126     with open(path, "rb") as f:
1913:   127         data = f.read()
1914:   128     if data[:8] != PNG_SIG:
1915:   129         raise ValueError("not a PNG")
1916:   130     pos, width, height, depth, ctype, interlace, idat = 8, 0, 0, 0, 0, 0, []
1917:   131     while pos + 8 <= len(data):
1918:   132         length, kind = struct.unpack(">I4s", data[pos:pos + 8])
1919:   133         body = data[pos + 8:pos + 8 + length]
1920:   134         if kind == b"IHDR":
1921:   135             width, height, depth, ctype, _, _, interlace = struct.unpack(">IIBBBBB", body)
1922:   136         elif kind == b"IDAT":
1923:   137             idat.append(body)
1924:   138         elif kind == b"IEND":
1925:   139             break
1926:   140         pos += 12 + length
1927:   141     if depth != 8 or ctype not in PNG_CHANNELS or interlace != 0:
1928:   142         raise ValueError(f"unsupported PNG (bit depth {depth}, colour type {ctype}, interlace {interlace})")
1929:   143     bpp = PNG_CHANNELS[ctype]
1930:   144     stride = width * bpp
1931:   145     raw = zlib.decompress(b"".join(idat))
1932:   146     if len(raw) != (stride + 1) * height:
1933:   147         raise ValueError("PNG image data is truncated")
1934:   148     prev = bytearray(stride)
1935:   149     colours = set()
1936:   150     for y in range(height):
1937:   151         start = y * (stride + 1)
1938:   152         ftype = raw[start]
1939:   153         cur = bytearray(raw[start + 1:start + 1 + stride])
1940:   154         if ftype == 1:
1941:   155             for i in range(bpp, stride):
1942:   156                 cur[i] = (cur[i] + cur[i - bpp]) & 0xFF
1943:   157         elif ftype == 2:
1944:   158             for i in range(stride):
1945:   159                 cur[i] = (cur[i] + prev[i]) & 0xFF
1946:   160         elif ftype == 3:
1947:   161             for i in range(stride):
1948:   162                 cur[i] = (cur[i] + ((cur[i - bpp] if i >= bpp else 0) + prev[i]) // 2) & 0xFF
1949:   163         elif ftype == 4:
1950:   164             for i in range(stride):
1951:   165                 a = cur[i - bpp] if i >= bpp else 0
1952:   166                 b = prev[i]
1953:   167                 c = prev[i - bpp] if i >= bpp else 0
1954:   168                 pa, pb, pc = abs(b - c), abs(a - c), abs(a + b - 2 * c)
1955:   169                 pred = a if pa <= pb and pa <= pc else (b if pb <= pc else c)
1956:   170                 cur[i] = (cur[i] + pred) & 0xFF
1957:   171         elif ftype != 0:
1958:   172             raise ValueError(f"PNG row {y} has unknown filter type {ftype}")
1959:   173         if len(colours) <= MIN_COLOURS:
1960:   174             colours.update(bytes(cur[i:i + bpp]) for i in range(0, stride, bpp))
1961:   175         prev = cur
1962:   176     return width, height, len(colours)
1963:   177 
1964:   178 
1965:   179 def png_write_solid(path, width, height, rgb):
1966:   180     """Writes a single-colour 8-bit RGB PNG (used by the controls; replaces Pillow's Image.new)."""
1967:   181     def chunk(kind, body):
1968:   182         return struct.pack(">I", len(body)) + kind + body + struct.pack(">I", zlib.crc32(kind + body) & 0xFFFFFFFF)
1969:   183     row = b"\x00" + bytes(rgb) * width
1970:   184     png = PNG_SIG + chunk(b"IHDR", struct.pack(">IIBBBBB", width, height, 8, 2, 0, 0, 0))
1971:   185     png += chunk(b"IDAT", zlib.compress(row * height)) + chunk(b"IEND", b"")
1972:   186     with open(path, "wb") as f:
1973:   187         f.write(png)
1974:   188 
1975:   189 
1976:   190 def png_check(path):
1977:   191     """None if the frame is a real rendered frame at the run resolution; otherwise the reason."""
1978:   192     if not os.path.isfile(path):
1979:   193         return f"frame missing: {os.path.basename(path)}"
1980:   194     try:
1981:   195         width, height, colours = png_read(path)
1982:   196     except (OSError, ValueError, zlib.error, struct.error) as e:
1983:   197         return f"frame unreadable: {os.path.basename(path)} ({e})"
1984:   198     if (width, height) != (WIDTH, HEIGHT):
1985:   199         return f"frame {os.path.basename(path)} is {width}x{height}, expected {WIDTH}x{HEIGHT}"
1986:   200     if colours <= MIN_COLOURS:
1987:   201         return f"frame {os.path.basename(path)} is blank: {colours} distinct colours, a rendered frame has more than {MIN_COLOURS}"
1988:   202     return None
1989:   203 
1990:   204 
1991:   205 def expected_display(state):
1992:   206     """What the HUD and area labels must show for a service state: every value from the state, NONE where the state holds none."""
1993:   207     business = state.get("business") if isinstance(state.get("business"), dict) else None
1994:   208     stats = {label: (str(int(business["stats"][key])) if business and isinstance(business.get("stats"), dict) and key in business["stats"] else NONE)
1995:   209              for key, label in STATS.items()}
1996:   210     a = business.get("address") if business and isinstance(business.get("address"), dict) else None
1997:   211     labels = {}
1998:   212     areas = state.get("homeBase", {}).get("areas", []) if isinstance(state.get("homeBase"), dict) else []
1999:   213     for area_id in AREAS:
2000:   214         labels[area_id] = next((str(x.get("label", "")) for x in areas if isinstance(x, dict) and x.get("id") == area_id), "")
2001:   215     return {
2002:   216         "nav": NAV,
2003:   217         "stats": stats,
2004:   218         "business_name": str(business["name"]) if business else NONE,
2005:   219         "address": f"{a['line1']}, {a['suburb']} {a['region']} {a['postcode']}, {a['country']}" if a else NONE,
2006:   220         "currency": str(business["currency"]) if business else NONE,
2007:   221         "time_zone": str(business["timeZone"]) if business else NONE,
2008:   222         "stage": str(state.get("stage", NONE)),
2009:   223         "revision": str(int(state["revision"])) if "revision" in state else NONE,
2010:   224         "area_labels": labels,
2011:   225     }
2012:   226 
2013:   227 
2014:   228 def check_display(spec, rec):
2015:   229     """RUL-1: at every checkpoint the display equals the service state after that checkpoint's action."""
2016:   230     problems = []
2017:   231     display = rec.get("display")
2018:   232     if not isinstance(display, dict):
2019:   233         return ["record has no display snapshots"]
2020:   234     for cp in spec.get("checkpoints", []):
2021:   235         name = str(cp.get("name", ""))
2022:   236         after = int(cp.get("after_action", 0))
2023:   237         if name not in display:
2024:   238             problems.append(f"checkpoint {name}: no display snapshot")
2025:   239             continue
2026:   240         want = expected_display(rec["states"][after])
2027:   241         got = display[name]
2028:   242         for key in want:
2029:   243             if check_completion._norm(got.get(key)) != check_completion._norm(want[key]):
2030:   244                 problems.append(f"checkpoint {name}: display {key} = {json.dumps(got.get(key))}, service holds {json.dumps(want[key])}")
2031:   245         for key in got:
2032:   246             if key not in want:
2033:   247                 problems.append(f"checkpoint {name}: display shows {key}, which the service does not hold")
2034:   248     return problems
2035:   249 
2036:   250 
2037:   251 def check_film(spec, avi, cp_dir):
2038:   252     problems = []
2039:   253     frames = avi_frames(avi) if os.path.isfile(avi) else None
2040:   254     if frames is None:
2041:   255         problems.append("run.avi missing or not an AVI with a main header")
2042:   256     elif frames[0] < MIN_FRAMES:
2043:   257         problems.append(f"run.avi declares {frames[0]} frames, fewer than {MIN_FRAMES}")
2044:   258     elif frames[1] != frames[0]:
2045:   259         problems.append(f"run.avi declares {frames[0]} frames but holds {frames[1]} frame chunks")
2046:   260     else:
2047:   261         decoded, bad = film_decode(avi)
2048:   262         if decoded != frames[1]:
2049:   263             problems.append(f"run.avi holds {frames[1]} frame chunks but only {decoded} decode as a {WIDTH}x{HEIGHT} JPEG picture"
2050:   264                             f" ({bad})")
2051:   265     for cp in spec.get("checkpoints", []):
2052:   266         problem = png_check(os.path.join(cp_dir, f"{cp.get('name', '')}.png"))
2053:   267         if problem:
2054:   268             problems.append(problem)
2055:   269     return problems
2056:   270 
2057:   271 
2058:   272 def controls(spec, rec, avi, cp_dir, tmp):
2059:   273     """Each control plants one defect and must be rejected for that reason. Returns [(label, behaved)]."""
2060:   274     out = []
2061:   275     forged = copy.deepcopy(rec)
2062:   276     first = str(spec["checkpoints"][0]["name"])
2063:   277     forged["display"][first]["business_name"] = "A Name The Service Never Held"
2064:   278     out.append(("display shows a business name the service never held", any("business_name" in p for p in check_display(spec, forged))))
2065:   279     forged = copy.deepcopy(rec)
2066:   280     forged["display"][first]["stats"]["Reputation"] = "50"
2067:   281     out.append(("display shows a stat value the service never held", any("stats" in p for p in check_display(spec, forged))))
2068:   282     forged = copy.deepcopy(rec)
2069:   283     forged["display"][first]["bonus"] = "99"
2070:   284     out.append(("display shows a field the service does not hold", any("does not hold" in p for p in check_display(spec, forged))))
2071:   285     forged = copy.deepcopy(rec)
2072:   286     del forged["display"][first]
2073:   287     out.append(("checkpoint without a display snapshot", any("no display snapshot" in p for p in check_display(spec, forged))))
2074:   288 
2075:   289     ctl = os.path.join(tmp, "checkpoints")
2076:   290     shutil.copytree(cp_dir, ctl)
2077:   291     os.remove(os.path.join(ctl, f"{first}.png"))
2078:   292     out.append(("missing checkpoint frame", any("frame missing" in p for p in check_film(spec, avi, ctl))))
2079:   293     png_write_solid(os.path.join(ctl, f"{first}.png"), WIDTH, HEIGHT, (40, 40, 40))
2080:   294     out.append(("blank checkpoint frame", any("is blank" in p for p in check_film(spec, avi, ctl))))
2081:   295     png_write_solid(os.path.join(ctl, f"{first}.png"), WIDTH // 2, HEIGHT // 2, (40, 40, 40))
2082:   296     out.append(("checkpoint frame at the wrong resolution", any("expected 1920x1080" in p for p in check_film(spec, avi, ctl))))
2083:   297     truncated = os.path.join(tmp, "run.avi")
2084:   298     with open(avi, "rb") as src, open(truncated, "wb") as dst:
2085:   299         dst.write(src.read(8192))
2086:   300     out.append(("film truncated to its header", any("run.avi" in p for p in check_film(spec, truncated, cp_dir))))
2087:   301     with open(truncated, "wb") as dst:
2088:   302         dst.write(b"not a film")
2089:   303     out.append(("film that is not an AVI", any("run.avi" in p for p in check_film(spec, truncated, cp_dir))))
2090:   304     # Declared frames with empty payloads (review L1 round 1, note 11): a complete-looking AVI that holds no images.
2091:   305     movi = b"".join(b"00dc" + struct.pack("<I", 0) for _ in range(MIN_FRAMES))
2092:   306     hdrl = b"avih" + struct.pack("<I", 56) + struct.pack("<IIIIII", 33333, 0, 0, 0, MIN_FRAMES, 0) + bytes(32)
2093:   307     body = b"AVI " + b"LIST" + struct.pack("<I", 4 + len(hdrl)) + b"hdrl" + hdrl + b"LIST" + struct.pack("<I", 4 + len(movi)) + b"movi" + movi
2094:   308     with open(truncated, "wb") as dst:
2095:   309         dst.write(b"RIFF" + struct.pack("<I", len(body)) + body)
2096:   310     out.append(("film whose frame chunks hold no images", any("JPEG" in p for p in check_film(spec, truncated, cp_dir))))
2097:   311     # Bare JPEG markers with nothing between them (review L1 round 2, note 9).
2098:   312     bare = b"\xff\xd8\xff\xd9"
2099:   313     movi = b"".join(b"00dc" + struct.pack("<I", len(bare)) + bare for _ in range(MIN_FRAMES))
2100:   314     body = b"AVI " + b"LIST" + struct.pack("<I", 4 + len(hdrl)) + b"hdrl" + hdrl + b"LIST" + struct.pack("<I", 4 + len(movi)) + b"movi" + movi
2101:   315     with open(truncated, "wb") as dst:
2102:   316         dst.write(b"RIFF" + struct.pack("<I", len(body)) + body)
2103:   317     out.append(("film whose frame chunks hold bare JPEG markers", any("JPEG" in p for p in check_film(spec, truncated, cp_dir))))
2104:   318     # The markers the old check looked for, with padding between them and no segment structure (round 3, note 12).
2105:   319     padded = b"\xff\xd8\xff\xc0" + bytes(600) + b"\xff\xda" + bytes(600) + b"\xff\xd9"
2106:   320     movi = b"".join(b"00dc" + struct.pack("<I", len(padded)) + padded for _ in range(MIN_FRAMES))
2107:   321     body = b"AVI " + b"LIST" + struct.pack("<I", 4 + len(hdrl)) + b"hdrl" + hdrl + b"LIST" + struct.pack("<I", 4 + len(movi)) + b"movi" + movi
2108:   322     with open(truncated, "wb") as dst:
2109:   323         dst.write(b"RIFF" + struct.pack("<I", len(body)) + body)
2110:   324     out.append(("film whose frames hold JPEG markers around padding", any("JPEG" in p for p in check_film(spec, truncated, cp_dir))))
2111:   325     # Segments that chain but hold nothing: empty tables, a size-only frame header, padding for a scan (round 4, finding 1).
2112:   326     hollow = (b"\xff\xd8\xff\xdb\x00\x02\xff\xc4\x00\x02\xff\xc0\x00\x07\x08" + struct.pack(">HH", HEIGHT, WIDTH)
2113:   327               + b"\xff\xda\x00\x02" + bytes([0x55] * 1100) + b"\xff\xd9")
2114:   328     write_film(truncated, hdrl, hollow)
2115:   329     out.append(("film whose frames are hollow JPEG segments", any("JPEG" in p for p in check_film(spec, truncated, cp_dir))))
2116:   330     # A JPEG that decodes, at half the run resolution.
2117:   331     write_film(truncated, hdrl, fake_jpeg(WIDTH // 2, HEIGHT // 2))
2118:   332     out.append(("film whose frames are JPEGs at half the run resolution", any("JPEG" in p for p in check_film(spec, truncated, cp_dir))))
2119:   333     # A JPEG that decodes at the run resolution but whose scan is padding: no picture.
2120:   334     write_film(truncated, hdrl, fake_jpeg(WIDTH, HEIGHT))
2121:   335     out.append(("film whose frames decode but show no picture", any("JPEG" in p for p in check_film(spec, truncated, cp_dir))))
2122:   336     return out
2123:   337 
2124:   338 
2125:   339 def write_film(path, hdrl, payload):
2126:   340     """An AVI of MIN_FRAMES copies of one frame payload; odd chunks are padded (RIFF rule)."""
2127:   341     movi = b"".join(b"00dc" + struct.pack("<I", len(payload)) + payload + bytes(len(payload) & 1) for _ in range(MIN_FRAMES))
2128:   342     body = b"AVI " + b"LIST" + struct.pack("<I", 4 + len(hdrl)) + b"hdrl" + hdrl + b"LIST" + struct.pack("<I", 4 + len(movi)) + b"movi" + movi
2129:   343     with open(path, "wb") as dst:
2130:   344         dst.write(b"RIFF" + struct.pack("<I", len(body)) + body)
2131:   345 
2132:   346 
2133:   347 def fake_jpeg(width, height):
2134:   348     """A baseline JPEG (tables, frame header, one scan of 1,100 padding bytes) that Godot decodes to a near-flat image; it
2135:   349     shows the decoder check fails on size, and on content when the size is right."""
2136:   350     dqt = b"\xff\xdb" + struct.pack(">H", 67) + b"\x00" + bytes([16] * 64)
2137:   351     dht = b"\xff\xc4" + struct.pack(">H", 19) + b"\x00" + bytes(16)
2138:   352     sof = b"\xff\xc0" + struct.pack(">HBHHB", 11, 8, height, width, 1) + b"\x01\x11\x00"
2139:   353     sos = b"\xff\xda" + struct.pack(">HB", 8, 1) + b"\x01\x00\x00\x3f\x00"
2140:   354     return b"\xff\xd8" + dqt + dht + sof + sos + bytes([0x55] * 1100) + b"\xff\xd9"
2141:   355 
2142:   356 
2143:   357 def main():
2144:   358     ap = argparse.ArgumentParser()
2145:   359     ap.add_argument("--service-dir", default=r"D:\ug-wt-rw-service")
2146:   360     ap.add_argument("--out", default=os.path.join(ROOT, "receipts", "L1"))
2147:   361     ap.add_argument("run")
2148:   362     a = ap.parse_args()
2149:   363     a.out = os.path.abspath(os.path.expandvars(a.out))
2150:   364     os.makedirs(a.out, exist_ok=True)
2151:   365     run_file = os.path.abspath(a.run)
2152:   366     name = os.path.splitext(os.path.basename(run_file))[0]
2153:   367     with open(run_file, encoding="utf-8") as f:
2154:   368         spec = json.load(f)
2155:   369     summary = {"client_commit": rh.git_head(ROOT), "client_tree_clean": rh.tree_clean(ROOT),
2156:   370                "service_commit": rh.git_head(a.service_dir), "service_tree_clean": rh.tree_clean(a.service_dir), "run": name,
2157:   371                "film": {"fps": FPS, "resolution": f"{WIDTH}x{HEIGHT}", "note": "Movie Maker recording; record-keeping only, never a performance measure"}}
2158:   372 
2159:   373     proc, url = rh.start_service(a.service_dir, "test", 8788)
2160:   374     try:
2161:   375         record = os.path.join(a.out, f"{name}.record.json")
2162:   376         if os.path.exists(record):
2163:   377             os.remove(record)
2164:   378         attempts_before = len(json.loads(rh.fetch_evidence(url))["attempts"])
2165:   379         r, avi, cp_dir = run_client_filmed(run_file, record, url, a.out)
2166:   380         evidence = os.path.join(a.out, f"{name}.service-evidence.json")
2167:   381         with open(evidence, "wb") as f:
2168:   382             f.write(rh.fetch_evidence(url))
2169:   383     finally:
2170:   384         rh.stop(proc)
2171:   385 
2172:   386     problems = (check_completion.check(run_file, record, evidence, r.returncode, attempts_before=attempts_before)
2173:   387                 if os.path.exists(record) else ["no record written"])
2174:   388     rec = json.load(open(record, encoding="utf-8")) if os.path.exists(record) else {}
2175:   389     if not problems:
2176:   390         problems += check_display(spec, rec)
2177:   391     problems += check_film(spec, avi, cp_dir)
2178:   392     # The film is kept on disk beside this summary, not in git (tens of MB); its hash and size bind it to this run.
2179:   393     summary.update({"client_exit": r.returncode, "attempts_before": attempts_before, "problems": problems,
2180:   394                     "avi_frames": avi_frames(avi) if os.path.isfile(avi) else None,
2181:   395                     "avi_sha256": hashlib.sha256(open(avi, "rb").read()).hexdigest() if os.path.isfile(avi) else None,
2182:   396                     "avi_bytes": os.path.getsize(avi) if os.path.isfile(avi) else None,
2183:   397                     "checkpoints": {str(c.get("name")): os.path.join("checkpoints", f"{c.get('name')}.png") for c in spec.get("checkpoints", [])}})
2184:   398     accepted = not problems
2185:   399     print(("ACCEPTED " if accepted else "REJECTED ") + name, problems or "")
2186:   400     if r.returncode != 0:
2187:   401         print("client output (tail):", (r.stdout + r.stderr)[-1500:])
2188:   402 
2189:   403     ok_controls = True
2190:   404     if accepted:
2191:   405         tmp = os.path.join(a.out, "control")
2192:   406         shutil.rmtree(tmp, ignore_errors=True)
2193:   407         os.makedirs(tmp)
2194:   408         results = controls(spec, rec, avi, cp_dir, tmp)
2195:   409         summary["controls"] = {label: behaved for label, behaved in results}
2196:   410         for label, behaved in results:
2197:   411             print(("PASS control: " if behaved else "FAIL control: ") + label)
2198:   412             ok_controls &= behaved
2199:   413         shutil.rmtree(tmp, ignore_errors=True)
2200:   414     summary["verdict"] = "PASS" if accepted and ok_controls else "FAIL"
2201:   415     with open(os.path.join(a.out, "level-run.json"), "w", encoding="utf-8") as f:
2202:   416         json.dump(summary, f, indent=2)
2203:   417     print("LEVEL RUN:", summary["verdict"])
2204:   418     return 0 if summary["verdict"] == "PASS" else 1
2205:   419 
2206:   420 
2207:   421 if __name__ == "__main__":
2208:   422     sys.exit(main())
2209: FILE: client/assets/ASSET_LOG.md
2210:     1 # Asset log (Phase 5, UNI-2952)
2211:     2 
2212:     3 Every asset: source, licence, spend. Brief decision 13: free inference only, no overage, no metered or rented compute. Nothing here cost money.
2213:     4 
2214:     5 | Asset | Source | Licence | Check |
2215:     6 |---|---|---|---|
2216:     7 | client/assets/kit/*.glb (5 room-kit pieces) | tools/build_room_kit.py, Blender 4.5, primitives | project-owned, no third-party content | kit-manifest.json: triangles, sha256 |
2217:     8 | client/assets/equipment/*.glb (air mover, dehumidifier, moisture meter) | tools/build_equipment.py, Blender 4.5, primitives | project-owned, no third-party content | equipment-manifest.json: triangles, sha256 |
2218:     9 | client/assets/theme/hud_theme.tres | written by hand | project-owned | loads as Theme in headless Godot |
2219:    10 | client/assets/environment/training_room_env.tres | written by hand; R1 (12 Oct 2026): Godot's built-in PhysicalSkyMaterial sky, sky ambient and reflections, filmic tone map, SSAO, SDFGI, glow, light fog | project-owned; no downloaded sky file (a Poly Haven HDRI still needs the founder's word) | client/harness/look_audit.gd checks every setting, twelve controls |
2220:    11 
2221:    12 | client/assets/textures/anti_slip_concrete_{diff,nor_gl,arm}_1k.jpg | Poly Haven asset `anti_slip_concrete` (Charlotte Baglioni), 1k jpg, https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/anti_slip_concrete/ | CC0 1.0 | textures-manifest.json: md5 equals the publisher's live md5 (tools/check_textures.py), sha256, bytes; physical size 2.5 m |
2222:    13 | client/assets/textures/beige_wall_001_{diff,nor_gl,arm}_1k.jpg | Poly Haven asset `beige_wall_001` (Dimitrios Savva photography, Rico Cilliers processing), 1k jpg, https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/beige_wall_001/ | CC0 1.0 | same check; physical size 3 m |
2223:    14 | client/assets/materials/equipment_paint.tres (L1) | written by hand (ORMMaterial3D, flat colour, no textures) | project-owned | material_audit.gd UNTEXTURED: every texture slot empty, roughness in 0..1, triplanar off; control: a texture in a slot is caught |
2224:    15 | client/assets/materials/concrete_floor.tres, beige_wall.tres | written by hand (ORMMaterial3D: albedo = diff, ORM = arm, normal = nor_gl, uv1_scale = 1 / physical size, texture_repeat on) | project-owned; textures as above | client/harness/material_audit.gd in headless Godot: each slot bound to the canonical texture path and to the manifest entry's asset and map, 1024 px, UV scale, triplanar off, tiling on; each texture's .import leaves channels alone (identity channel remap, no normal Y inversion, no roughness remap, no size limit) and imports for 3D (mipmaps on, VRAM compressed); material inventory on disk must equal the audited set; `-- --control` plants ten single defects and each must raise its own finding |
2225:    16 
2226:    17 Inventory totals (file sums, not an on-screen or resident-memory measurement; no scene instantiates the kit until L1): 8 meshes, 212 triangles derived from the GLB files by tools/check_kit.py (inventory ceiling 150,000); 6 textures, 2,911,397 bytes of source jpg (inventory ceiling 2 GB). Equipment props are hashed, parsed and counted by the same checker as the kit; they carry no UVs or textures yet.
2227:    18 
2228:    19 Review A1 (receipts/roundA1-codex.md, reviewed head e4658ff) returned BLOCKED on four checker gaps: equipment files unchecked, triangle counts taken from the manifest, material slots bound by file name only, import settings unchecked. All four are closed by the checks described above; round A2 re-reviews them.
2229:    20 
2230:    21 gltf-transform 4.5.1 `optimize` was run on all 8 meshes (compression off, no textures yet). It saved 0 to 4 bytes per file, so the originals stay. Re-run it once textures exist.
2231:    22 
2232:    23 Session 5: the five kit meshes were rebuilt with UVs in world metres (1 UV unit = 1 m, tools/build_room_kit.py `uv_metres`), so one material tiles true to scale on every piece. gltf-transform `optimize` (compression off) re-run on the rebuilt kit saved 48 to 52 bytes per file; the originals stay. Textures are not embedded in the .glb files: Godot materials reference the six shared jpg files once, so nothing is duplicated per mesh.
2233:    24 
2234:    25 Founder OK per texture file: RECORDED (commit 98ad4dd, "all six textures OK", 11 October 2026); textures-manifest.json carries `founder_ok` per file. The six files were present on disk when session 5 started (downloaded 11 Oct 19:11-19:12, no record of who or why); their bytes match Poly Haven's published md5, CC0, no spend.
2235:    26 
2236:    27 L1 (UNI-2953): the home base scene (client/levels/l1_home_base/home_base.gd) places 55 instances of the kit and equipment files: 18 floor slabs, 15 walls, 6 door walls, 9 corner posts, 7 equipment props. On-screen total measured by client/harness/scene_audit.gd from the placed instances: 1,032 triangles (budget 150,000); the audit refuses any renderer other than MeshInstance3D and Label3D, so those instances are everything that draws. Six textures resident, 1024 px each, VRAM compressed. The vehicle area is a concrete slab with a label; no vehicle mesh exists yet. Follow-up found on the L1 frames: the dehumidifier prop renders dark from every side (its faces are likely inside-out in tools/build_equipment.py); not changed here because the equipment files are the reviewed Phase 5 artefacts.
2237:    28 
2238:    29 Not done yet: equipment from "included free inference" (these props are procedural stand-ins); dehumidifier face orientation (above).
2239: FILE: receipts/phase4/phase4-check.txt
2240:     1 PASS service_tests_and_typecheck
2241:     2 deprecated, please use `oxc` instead.[39m
2242:     3 [33mThe plugin "vite-tsconfig-paths" is detected. Vite now supports tsconfig paths resolution natively via the [1mresolve.tsconfigPaths[22m option. You can remove the plugin and set [1mresolve.tsconfigPaths: true[22m in your Vite config instead.[39m
2243:     4 [33m(!) Your Vite config uses features that are unsupported by `configLoader: 'native'`, which is planned to become the default in a future major version of Vite:
2244:     5   - `__dirname` (vitest.config.mts:80:25). Use `import.meta.dirname` instead
2245:     6 Set `VITE_CONFIG_NATIVE_IGNORE_WARNING=true` to suppress this warning.[39m
2246:     7 [2m12:31:28 am[22m [33m[1m[vite][22m[39m [33mwarning: `esbuild` option was specified by "vitest:project" plugin. This option is deprecated, please use `oxc` instead.[39m
2247:     8 [33mThe plugin "vite-tsconfig-paths" is detected. Vite now supports tsconfig paths resolution natively via the [1mresolve.tsconfigPaths[22m option. You can remove the plugin and set [1mresolve.tsconfigPaths: true[22m in your Vite config instead.[39m
2248:     9 [33m(!) Your Vite config uses features that are unsupported by `configLoader: 'native'`, which is planned to become the default in a future major version of Vite:
2249:    10   - `__dirname` (vitest.config.mts:80:25). Use `import.meta.dirname` instead
2250:    11 Set `VITE_CONFIG_NATIVE_IGNORE_WARNING=true` to suppress this warning.[39m
2251:    12 [2m12:31:28 am[22m [33m[1m[vite][22m[39m [33mwarning: `esbuild` option was specified by "vitest:project" plugin. This option is deprecated, please use `oxc` instead.[39m
2252:    13 [33mThe plugin "vite-tsconfig-paths" is detected. Vite now supports tsconfig paths resolution natively via the [1mresolve.tsconfigPaths[22m option. You can remove the plugin and set [1mresolve.tsconfigPaths: true[22m in your Vite config instead.[39m
2253:    14 
2254:    15 PASS generated_types_match_fresh_generation
2255:    16 TYPES CURRENT: rw_types.gd matches a fresh generation byte for byte
2256:    17 
2257:    18 PASS control_edited_types_rejected
2258:    19 STALE TYPES at line 12:
2259:    20   have: const STAGE_CONSEQUENCE := "complete"
2260:    21   want: const STAGE_CONSEQUENCE := "consequence"
2261:    22 
2262:    23 PASS client_scripts_parse
2263:    24 ok   res://core/boot.gd
2264:    25 ok   res://core/http_json.gd
2265:    26 ok   res://core/rw_types.gd
2266:    27 ok   res://core/service_client.gd
2267:    28 ok   res://debug/debug_console.gd
2268:    29 ok   res://debug/run_executor.gd
2269:    30 ok   res://harness/benchmark.gd
2270:    31 ok   res://harness/bench_scene.gd
2271:    32 ok   res://harness/film_decode.gd
2272:    33 ok   res://harness/look_audit.gd
2273:    34 ok   res://harness/material_audit.gd
2274:    35 ok   res://harness/probe.gd
2275:    36 ok   res://harness/scene_audit.gd
2276:    37 ok   res://levels/l1_home_base/home_base.gd
2277:    38 ok   res://tests/test_rw_types.gd
2278:    39 ok   res://tests_control/test_must_fail.gd
2279:    40 ok   res://ui/hud.gd
2280:    41 PARSE CHECK: ALL OK
2281:    42 
2282:    43 PASS control_broken_script_fails_parse
2283:    44 FAIL res://broken.gd
2284:    45 
2285:    46 godot_console.exe : SCRIPT ERROR: Parse Error: Expected parameter name.
2286:    47     + CategoryInfo          : NotSpecified: (SCRIPT ERROR: P...parameter name.:String) [], RemoteException
2287:    48     + FullyQualifiedErrorId : NativeCommandError
2288:    49 ERROR: Failed to load script "res://broken.gd" with error "Parse error".
2289:    50 
2290:    51 
2291:    52 
2292:    53 PARSE CHECK: 1 FAILED
2293:    54 
2294:    55 PASS gdunit_client_tests_pass
2295:    56  PASSED[0m[38;2;100;149;237m 7ms[0m
2296:    57 [38;2;128;128;128m[0m
2297:    58   [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_hud_displayed_reads_the_labels_not_a_cache[0m[38;2;34;139;34m STARTED[0m[38;2;128;128;128m[0m
2298:    59   [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_hud_displayed_reads_the_labels_not_a_cache[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 8ms[0m
2299:    60 [38;2;128;128;128m[0m
2300:    61   [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_hud_shows_only_values_the_service_holds[0m[38;2;34;139;34m STARTED[0m[38;2;128;128;128m[0m
2301:    62   [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_hud_shows_only_values_the_service_holds[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 5ms[0m
2302:    63 [38;2;128;128;128m[0m
2303:    64 [38;2;30;144;255mStatistics:[0m[38;2;128;128;128m 8 test cases | 0 errors | 0 failures | 0 flaky | 0 skipped | 0 orphans |[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 72ms[0m
2304:    65 [38;2;128;128;128m[0m
2305:    66 [38;2;128;128;128m[0m
2306:    67 [38;2;30;144;255mOverall Summary:[0m[38;2;255;255;255m 8 test cases | 0 errors | 0 failures | 0 flaky | 0 skipped | 0 orphans |[0m
2307:    68 [38;2;233;150;122mExecuted test suites: (1/1)[0m
2308:    69 [38;2;233;150;122mExecuted test cases : (8/8)[0m
2309:    70 [38;2;233;150;122mTotal execution time: 72ms[0m
2310:    71 [38;2;255;255;255m [0m[38;2;100;149;237mOpen XML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_54/results.xml[0m
2311:    72 [38;2;100;149;237mOpen HTML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_54/index.html[0m
2312:    73 [38;2;233;150;122mExit code: 0[0m
2313:    74 Run dispose test resources
2314:    75 
2315:    76 PASS control_gdunit_reports_failure
2316:    77 hook 'GdUnitHtmlTestReporter' installed.[0m
2317:    78 [38;2;100;149;237mSession hook 'GdUnitXMLTestReporter' installed.[0m
2318:    79 [38;2;0;206;209mRun Test Suite: [0m[38;2;250;235;215mres://tests_control/test_must_fail.gd[0m
2319:    80   [38;2;250;235;215mres://tests_control/test_must_fail.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_control_deliberately_fails[0m[38;2;34;139;34m STARTED[0m[38;2;128;128;128m[0m
2320:    81   [38;2;250;235;215mres://tests_control/test_must_fail.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_control_deliberately_fails[0m[38;2;178;34;34m[1m FAILED[0m[38;2;100;149;237m 4ms[0m
2321:    82   [38;2;0;206;209m[1m[4mReport:[0m
2322:    83   [38;2;128;128;128m[38;2;255;69;0mExpecting:[0m
2323:    84  [38;2;30;144;255m3[0m
2324:    85  but was
2325:    86  [38;2;30;144;255m2[0m[0m[38;2;173;216;230m	at 'test_control_deliberately_fails' in res://tests_control/test_must_fail.gd:7[0m[38;2;128;128;128m[0m
2326:    87 [38;2;128;128;128m[0m
2327:    88 [38;2;30;144;255mStatistics:[0m[38;2;128;128;128m 1 test cases | 0 errors | 1 failures | 0 flaky | 0 skipped | 0 orphans |[0m[38;2;178;34;34m[1m FAILED[0m[38;2;100;149;237m 11ms[0m
2328:    89 [38;2;128;128;128m[0m
2329:    90 [38;2;128;128;128m[0m
2330:    91 [38;2;30;144;255mOverall Summary:[0m[38;2;255;255;255m 1 test cases | 0 errors | 1 failures | 0 flaky | 0 skipped | 0 orphans |[0m
2331:    92 [38;2;233;150;122mExecuted test suites: (1/1)[0m
2332:    93 [38;2;233;150;122mExecuted test cases : (1/1)[0m
2333:    94 [38;2;233;150;122mTotal execution time: 11ms[0m
2334:    95 [38;2;255;255;255m [0m[38;2;100;149;237mOpen XML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_55/results.xml[0m
2335:    96 [38;2;100;149;237mOpen HTML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_55/index.html[0m
2336:    97 [38;2;178;34;34mExit code: 100[0m
2337:    98 Run dispose test resources
2338:    99 
2339:   100 PASS completion_checker_unit_tests
2340:   101 ....................................
2341:   102 ----------------------------------------------------------------------
2342:   103 Ran 36 tests in 0.517s
2343:   104 
2344:   105 OK
2345:   106 
2346:   107 PASS export_scan_and_exported_smoke_test
2347:   108 PASS types_current_before_export
2348:   109 PASS player_scan_clean
2349:   110 PASS player_probe_ran
2350:   111 PASS player_probe_every_route_failed
2351:   112 PASS control_debug_scan_detects_console
2352:   113 PASS control_debug_probe_reaches_each_route
2353:   114 player probe attempts: {"boot_holds_console": false, "console_node_present": false, "console_script_exists": false, "console_script_loads": false, "debug_build_flag": false, "debug_dir_exists": false, "run_executor_script_exists": false, "toggle_key_opened_console": false}
2354:   115 debug  probe attempts: {"boot_holds_console": true, "console_node_present": true, "console_script_exists": true, "console_script_loads": true, "debug_build_flag": true, "debug_dir_exists": true, "run_executor_script_exists": true, "toggle_key_opened_console": true}
2355:   116 debug scan hits: ['res://debug/debug_console.gd.remap', 'res://debug/debug_console.gdc', 'res://debug/run_executor.gd.remap', 'res://debug/run_executor.gdc'] []
2356:   117 EXPORT CHECK: PASS
2357:   118 
2358:   119 PASS scripted_runs_accepted_and_live_control_refused
2359:   120 ACCEPTED p4-smoke 
2360:   121 ACCEPTED p4-negative 
2361:   122 PASS control: debug client refuses to run against a live service
2362:   123 RUN HARNESS: PASS
2363:   124 
2364:   125 PASS control_forged_records_rejected_against_service_attempt_log
2365:   126 PASS original smoke record accepted
2366:   127 PASS original negative record accepted
2367:   128 PASS F8 declared action changed, record rebound to the new file: rejected
2368:   129 PASS F9 fabricated intermediate state: rejected
2369:   130 PASS F10 rejected attempt missing from service evidence: rejected
2370:   131 PASS F11 goto, hidden rejected reflect, second goto, then the run's actions: rejected
2371:   132 PASS F12 a rejected privileged control (malformed /test/reset) logged after setup: rejected
2372:   133 PASS F13 an attempt between the client launch and its setup: rejected
2373:   134 PASS F14 assertion on an invented response field, record and run file rebound: rejected
2374:   135 PASS F15 final_state differs from the service only by a nested true for 1: rejected
2375:   136 PASS F16 assertion expecting a nested true, record rebound to it: rejected
2376:   137 PASS F17 correct numeric expectation, recorded actual fabricated with a nested true: rejected
2377:   138 PASS F18 run file, record and service evidence all hold an overflowing number: rejected
2378:   139 PASS F19 run file, record and service evidence all hold an integer beyond 2^53: rejected
2379:   140 PASS F20 run file writes 100.000000000000001 where the client read and sent 100: rejected
2380:   141 PASS F21 a checkpoint at an action count the run can never reach: rejected
2381:   142 PASS F22 run file repeats an object key: rejected
2382:   143 FORGERY CONTROLS: PASS
2383:   144 
2384:   145 PASS control_wrong_assertion_rejected
2385:   146 REJECTED control-wrong-assertion ['client exited 1', 'assertion 1 fails on recomputation: {"after_action": 1, "path": "warehouse.availableCapacity", "equals": 60} actual=20.0']
2386:   147 PASS control: debug client refuses to run against a live service
2387:   148 RUN HARNESS: FAIL
2388:   149 
2389:   150 PASS benchmark_runs_and_records
2390:   151 frames=14612 avg_fps=487.1 1%low=304.2 p99=3.17ms max=5.67ms stalls=0 adapter=NVIDIA GeForce GTX 1050 res=1920x1080
2391:   152 BENCH RECORDED (record-only): C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\phase4\bench-selftest.json
2392:   153 
2393:   154 PASS control_missing_bench_scene_refused
2394:   155 BENCH FAILED TO RUN 4 {
2395:   156   "error": "benchmark scene not found: res://harness/does_not_exist.tscn",
2396:   157   "scene": "res://harness/does_not_exist.tscn"
2397:   158 }
2398:   159 
2399:   160 PHASE 4 CHECK: PASS
2400: 
2401: codex
2402: I�?Tm reviewing the checkpoint comparisons, checker controls, and benchmark evidence separately. The diff shows lighting changes plus timeout and diagnostic changes; I�?Tll check whether those affect what an accepted run proves. I�?Tm also applying the installed code-review skill for this review.
2403: exec
2404: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'C:/Users/Disaster Recovery 4/.codex/skills/code-review/SKILL.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0
2405:  succeeded in 366ms:
2406: ---
2407: name: code-review
2408: description: Run a comprehensive code review
2409: ---
2410: 
2411: # Code Review Skill
2412: 
2413: Conduct a thorough code review for quality, security, and maintainability with severity-rated feedback.
2414: 
2415: ## When to Use
2416: 
2417: This skill activates when:
2418: - User requests "review this code", "code review"
2419: - Before merging a pull request
2420: - After implementing a major feature
2421: - User wants quality assessment
2422: 
2423: ## What It Does
2424: 
2425: ## GPT-5.4 Guidance Alignment
2426: 
2427: - Default to concise, evidence-dense progress and completion reporting unless the user or risk level requires more detail.
2428: - Treat newer user task updates as local overrides for the active workflow branch while preserving earlier non-conflicting constraints.
2429: - If correctness depends on additional inspection, retrieval, execution, or verification, keep using the relevant tools until the review is grounded.
2430: - Continue through clear, low-risk, reversible next steps automatically; ask only when the next step is materially branching, destructive, or preference-dependent.
2431: 
2432: Delegates to the `code-reviewer` agent (THOROUGH tier) for deep analysis:
2433: 
2434: 1. **Identify Changes**
2435:    - Run `git diff` to find changed files
2436:    - Determine scope of review (specific files or entire PR)
2437: 
2438: 2. **Review Categories**
2439:    - **Security** - Hardcoded secrets, injection risks, XSS, CSRF
2440:    - **Code Quality** - Function size, complexity, nesting depth
2441:    - **Performance** - Algorithm efficiency, N+1 queries, caching
2442:    - **Best Practices** - Naming, documentation, error handling
2443:    - **Maintainability** - Duplication, coupling, testability
2444: 
2445: 3. **Severity Rating**
2446:    - **CRITICAL** - Security vulnerability (must fix before merge)
2447:    - **HIGH** - Bug or major code smell (should fix before merge)
2448:    - **MEDIUM** - Minor issue (fix when possible)
2449:    - **LOW** - Style/suggestion (consider fixing)
2450: 
2451: 4. **Specific Recommendations**
2452:    - File:line locations for each issue
2453:    - Concrete fix suggestions
2454:    - Code examples where applicable
2455: 
2456: ## Agent Delegation
2457: 
2458: ```
2459: delegate(
2460:   role="code-reviewer",
2461:   tier="THOROUGH",
2462:   prompt="CODE REVIEW TASK
2463: 
2464: Review code changes for quality, security, and maintainability.
2465: 
2466: Scope: [git diff or specific files]
2467: 
2468: Review Checklist:
2469: - Security vulnerabilities (OWASP Top 10)
2470: - Code quality (complexity, duplication)
2471: - Performance issues (N+1, inefficient algorithms)
2472: - Best practices (naming, documentation, error handling)
2473: - Maintainability (coupling, testability)
2474: 
2475: Output: Code review report with:
2476: - Files reviewed count
2477: - Issues by severity (CRITICAL, HIGH, MEDIUM, LOW)
2478: - Specific file:line locations
2479: - Fix recommendations
2480: - Approval recommendation (APPROVE / REQUEST CHANGES / COMMENT)"
2481: )
2482: ```
2483: 
2484: ## External Model Consultation (Preferred)
2485: 
2486: The code-reviewer agent SHOULD consult Codex for cross-validation.
2487: 
2488: ### Protocol
2489: 1. **Form your OWN review FIRST** - Complete the review independently
2490: 2. **Consult for validation** - Cross-check findings with Codex
2491: 3. **Critically evaluate** - Never blindly adopt external findings
2492: 4. **Graceful fallback** - Never block if tools unavailable
2493: 
2494: ### When to Consult
2495: - Security-sensitive code changes
2496: - Complex architectural patterns
2497: - Unfamiliar codebases or languages
2498: - High-stakes production code
2499: 
2500: ### When to Skip
2501: - Simple refactoring
2502: - Well-understood patterns
2503: - Time-critical reviews
2504: - Small, isolated changes
2505: 
2506: ### Tool Usage
2507: Before first MCP tool use, call `ToolSearch("mcp")` to discover deferred MCP tools.
2508: Use `mcp__x__ask_codex` with `agent_role: "code-reviewer"`.
2509: If ToolSearch finds no MCP tools, fall back to the `code-reviewer` agent.
2510: 
2511: **Note:** Codex calls can take up to 1 hour. Consider the review timeline before consulting.
2512: 
2513: ## Output Format
2514: 
2515: ```
2516: CODE REVIEW REPORT
2517: ==================
2518: 
2519: Files Reviewed: 8
2520: Total Issues: 15
2521: 
2522: CRITICAL (0)
2523: -----------
2524: (none)
2525: 
2526: HIGH (3)
2527: --------
2528: 1. src/api/auth.ts:42
2529:    Issue: User input not sanitized before SQL query
2530:    Risk: SQL injection vulnerability
2531:    Fix: Use parameterized queries or ORM
2532: 
2533: 2. src/components/UserProfile.tsx:89
2534:    Issue: Password displayed in plain text in logs
2535:    Risk: Credential exposure
2536:    Fix: Remove password from log statements
2537: 
2538: 3. src/utils/validation.ts:15
2539:    Issue: Email regex allows invalid formats
2540:    Risk: Accepts malformed emails
2541:    Fix: Use proven email validation library
2542: 
2543: MEDIUM (7)
2544: ----------
2545: ...
2546: 
2547: LOW (5)
2548: -------
2549: ...
2550: 
2551: RECOMMENDATION: REQUEST CHANGES
2552: 
2553: Critical security issues must be addressed before merge.
2554: ```
2555: 
2556: ## Review Checklist
2557: 
2558: The code-reviewer agent checks:
2559: 
2560: ### Security
2561: - [ ] No hardcoded secrets (API keys, passwords, tokens)
2562: - [ ] All user inputs sanitized
2563: - [ ] SQL/NoSQL injection prevention
2564: - [ ] XSS prevention (escaped outputs)
2565: - [ ] CSRF protection on state-changing operations
2566: - [ ] Authentication/authorization properly enforced
2567: 
2568: ### Code Quality
2569: - [ ] Functions < 50 lines (guideline)
2570: - [ ] Cyclomatic complexity < 10
2571: - [ ] No deeply nested code (> 4 levels)
2572: - [ ] No duplicate logic (DRY principle)
2573: - [ ] Clear, descriptive naming
2574: 
2575: ### Performance
2576: - [ ] No N+1 query patterns
2577: - [ ] Appropriate caching where applicable
2578: - [ ] Efficient algorithms (avoid O(n������) when O(n) possible)
2579: - [ ] No unnecessary re-renders (React/Vue)
2580: 
2581: ### Best Practices
2582: - [ ] Error handling present and appropriate
2583: - [ ] Logging at appropriate levels
2584: - [ ] Documentation for public APIs
2585: - [ ] Tests for critical paths
2586: - [ ] No commented-out code
2587: 
2588: ## Approval Criteria
2589: 
2590: **APPROVE** - No CRITICAL or HIGH issues, minor improvements only
2591: **REQUEST CHANGES** - CRITICAL or HIGH issues present
2592: **COMMENT** - Only LOW/MEDIUM issues, no blocking concerns
2593: 
2594: 
2595: ## Scenario Examples
2596: 
2597: **Good:** The user says `continue` after the workflow already has a clear next step. Continue the current branch of work instead of restarting or re-asking the same question.
2598: 
2599: **Good:** The user changes only the output shape or downstream delivery step (for example `make a PR`). Preserve earlier non-conflicting workflow constraints and apply the update locally.
2600: 
2601: **Bad:** The user says `continue`, and the workflow restarts discovery or stops before the missing verification/evidence is gathered.
2602: 
2603: ## Use with Other Skills
2604: 
2605: **With Team:**
2606: ```
2607: /team "review recent auth changes and report findings"
2608: ```
2609: Includes coordinated review execution across specialized agents.
2610: 
2611: **With Ralph:**
2612: ```
2613: /ralph code-review then fix all issues
2614: ```
2615: Review code, get feedback, fix until approved.
2616: 
2617: **With Ultrawork:**
2618: ```
2619: /ultrawork review all files in src/
2620: ```
2621: Parallel code review across multiple files.
2622: 
2623: ## Best Practices
2624: 
2625: - **Review early** - Catch issues before they compound
2626: - **Review often** - Small, frequent reviews better than huge ones
2627: - **Address CRITICAL/HIGH first** - Fix security and bugs immediately
2628: - **Consider context** - Some "issues" may be intentional trade-offs
2629: - **Learn from reviews** - Use feedback to improve coding practices
2630: 
2631: exec
2632: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$reviewPaths = @('"'docs/REALISM-GROWTH-PLAN.md','docs/checks/L1-exact-checks.md','docs/BRIEF.md'); foreach ("'$reviewPath in $reviewPaths) { Write-Output "FILE: $reviewPath"; $reviewLine=0; Get-Content -LiteralPath $reviewPath | ForEach-Object { $reviewLine++; '"'{0,5} {1}' -f "'$reviewLine, $_ } }; Write-Output '"'FILE: docs/HANDOFF.md top'; "'$reviewLine=0; Get-Content -LiteralPath '"'docs/HANDOFF.md' -TotalCount 34 | ForEach-Object { "'$reviewLine++; '"'{0,5} {1}' -f "'$reviewLine, $_ }' in C:\Users\Disaster Recovery 4\restoration-world-r0
2633: exec
2634: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$reviewPaths = @('"'receipts/R1/level-run.json','receipts/R1/l1-before-r1.json','receipts/R1/l1-after-r1.json'); foreach ("'$reviewPath in $reviewPaths) { Write-Output "FILE: $reviewPath"; $reviewLine=0; Get-Content -LiteralPath $reviewPath | ForEach-Object { $reviewLine++; '"'{0,5} {1}' -f "'$reviewLine, $_ } }; git log -5 --format='"'%H %s'; git -C 'D:/ug-wt-rw-service' rev-parse HEAD; git -C 'D:/ug-wt-rw-service' status --short; git -C 'D:/ug-wt-rw-service' branch --show-current" in C:\Users\Disaster Recovery 4\restoration-world-r0
2635:  succeeded in 459ms:
2636: FILE: docs/REALISM-GROWTH-PLAN.md
2637:     1 # Realism, growth and expansion plan (draft v0.1, 11 October 2026)
2638:     2 
2639:     3 Founder ask (goal set in session 5): growth, expansion, and graphic updates toward realism, so the game becomes
2640:     4 something people want to play and make part of their learning journey.
2641:     5 
2642:     6 This is a plan, not a build. It changes no level, no rule and no asset. Everything below stays inside the BRIEF:
2643:     7 one world state, many renderers (the service owns every rule); fictional data; included free inference only,
2644:     8 no spend, no metered or rented compute (decision 13); under 150,000 triangles on screen and 2 GB of textures
2645:     9 resident; levels only as the manifest defines them. Where a step needs a founder decision it is marked D-n.
2646:    10 
2647:    11 ## Where we are (facts from the receipts)
2648:    12 
2649:    13 - L1 is built and filmed: a textured concrete and beige-wall home base, five labelled areas, seven equipment
2650:    14   props, HUD with six nav items and four stats, owner camera tilt-and-zoom. Scene budget used: 1,032 of
2651:    15   150,000 triangles. Frame rate on this PC at 1080p: 144.9 fps average, 0 stalls (record-only).
2652:    16 - Review round 1 returned BLOCKED on checker gaps, not on look. Round 2 is running on eb1b569.
2653:    17 - The equipment props are procedural stand-ins (boxes); the dehumidifier renders dark (faces inside-out).
2654:    18   No vehicle mesh. No sky, no shadows from a real sky, flat ambient light. This is why the game reads as a
2655:    19   diagram, not a place.
2656:    20 
2657:    21 ## What "realism" means here, in plain words
2658:    22 
2659:    23 A frame should look like a photo of a real Queensland restoration yard on a weekday: sunlight with soft
2660:    24 shadows, a sky, worn concrete, equipment with real proportions and labels, a van, dust in the air, and a HUD
2661:    25 that looks like a business tool. Players should recognise the equipment from their own job.
2662:    26 
2663:    27 Three things make that happen, in order of effect per hour of work:
2664:    28 
2665:    29 1. Light and sky (biggest change, lowest cost). Today: flat colour background, constant ambient. Godot 4.7
2666:    30    can do, for free, with no new assets: a sun with soft shadows, sky-based ambient light from an HDRI, screen
2667:    31    space ambient occlusion (corners get dark), SDFGI (light bounces off the walls), glow, a filmic tone map,
2668:    32    and a touch of fog. One Poly Haven HDRI sky (CC0, same licence as our textures) gives real reflections and
2669:    33    sky light. Expected result: the same L1 scene looks like a photo instead of a drawing.
2670:    34 2. Real props (medium cost, biggest recognition win). Replace the box stand-ins with CC0 models (Poly Haven
2671:    35    has 3D models under the same CC0 terms as its textures) and Blender-built equipment to real dimensions,
2672:    36    then add decals and labels (brand-free). A van for the vehicle area. Worn-edge and dirt layers on the kit.
2673:    37 3. Detail and life (ongoing). Signage, pallets, hoses, cables, a whiteboard with the day's jobs from the
2674:    38    service state, moisture-map boards, weather from the service's time zone (rain in Brisbane at 3 pm).
2675:    39    Every visible fact must come from the service, so each of these is a renderer of state, never a rule.
2676:    40 
2677:    41 ## The free path (no decision needed, no spend)
2678:    42 
2679:    43 | Step | What changes | Evidence that it worked |
2680:    44 |---|---|---|
2681:    45 | R1 Lighting pass on L1 | New Environment: HDRI sky (Poly Haven, CC0), sun shadows, SSAO, SDFGI, filmic tone map, light fog; camera exposure | Same filmed run; checkpoint PNGs re-filmed; benchmark stays over PRF-22 (60 fps avg, 45 fps 1 percent low) |
2682:    46 | R2 Equipment to real scale | Blender-built air mover, dehumidifier, moisture meter at real dimensions, with UVs and the kit material rule; fix the inside-out dehumidifier | check_kit and scene audit pass; triangle count recorded; ASSET_LOG per file |
2683:    47 | R3 Kit wear | Second texture set per surface (edge wear, grime) from Poly Haven; material audit extended to the new slots | material audit controls caught |
2684:    48 | R4 Photo mode | Camera views for the review frames: wide, each area, close-up; already in home_base.gd VIEWS | Frames per view in receipts |
2685:    49 
2686:    50 ## Steps that need a founder decision
2687:    51 
2688:    52 - D1 Poly Haven 3D models as an approved source. BRIEF lists Poly Haven for textures and skies only.
2689:    53   Recommendation: approve, same CC0 licence, logged per file like the textures.
2690:    54 - D2 The seven art quality-bar points. The manifest and blueprint cite them for L18, L19 and L21, but no
2691:    55   document in this repo lists them. They must be written down before any art is judged. Recommendation:
2692:    56   draft them from Spec 03 next session and ratify as a manifest wording change (no level change).
2693:    57 - D3 Included free inference for props. Decision 13 allows it; this repo denies the generation MCP servers
2694:    58   (artlist, higgsfield, minimax) in its settings, so any generated prop would be made outside this repo and
2695:    59   imported with its licence logged. Recommendation: Blender and CC0 first; generation only for things
2696:    60   Blender cannot do cheaply (fabric, cluttered shelves), each logged with provider terms.
2697:    61 - D4 Anything paid stays banned (stop condition 1). No decision needed unless the founder wants to change it.
2698:    62 
2699:    63 ## Growth and expansion: what to build next, in manifest order
2700:    64 
2701:    65 The manifest is ratified; growth means finishing Tier A (the owner slice, L1 to L8) so there is a game loop
2702:    66 to play, then the levels that make the world bigger.
2703:    67 
2704:    68 1. L2 Technician claim (prerequisite L1). The first job: a water-loss site, moisture zones on film, a
2705:    69    decision card with four options, consequences from the service, return to home base with the change
2706:    70    visible. This is the moment the game becomes a game.
2707:    71 2. L3 Workforce and recruitment, L4 baseline and first resource decision, L5 claim management.
2708:    72 3. L6 Regional map, Queensland: zoom from Australia to Queensland, claims as markers from service state.
2709:    73    This is the expansion level: it makes the world feel bigger than one yard.
2710:    74 4. L8 Business coaching session: the first-session loop (business confirmed, warehouse seen, person invited,
2711:    75    baseline seen, one decision, growth effect, next step) in one sitting, no registration wall.
2712:    76 5. L14 Growth, finances, succession and branches; L15 Equipment and supplier bay: the business grows on
2713:    77    screen (second branch, bigger bay).
2714:    78 6. L21 Art direction pass and L22 Performance: the formal realism gate. R1 to R4 above are done early so
2715:    79    L21 is a check, not a rebuild.
2716:    80 
2717:    81 Learning journey: every level already maps to Spec 03 pathways (PLAYER_PATHWAY_MAP.md). Realism serves it
2718:    82 by making the simulated workplace recognisable; the evidence ladder (LEARNED to VERIFIED) and the rule that
2719:    83 simulation never creates professional status do not change.
2720:    84 
2721:    85 ## Order of work, next sessions
2722:    86 
2723:    87 1. Finish L1: round 2 verdict, receipts, HANDOFF. (In progress.)
2724:    88 2. R1 lighting pass on L1 as its own commit with the full gate, verify and review (it changes tracked
2725:    89    code, so it binds a new review). Record frame rate before and after.
2726:    90 3. Write L2 exact checks (docs/checks/L2-exact-checks.md) and show them before building, per the manifest
2727:    91    rule. Build L2.
2728:    92 4. R2 equipment at real scale alongside L2 (the claim site needs the same equipment).
2729:    93 5. D2 quality-bar points drafted for ratification.
2730:    94 
2731:    95 ## Risks
2732:    96 
2733:    97 - R-a Realism features cost frame time. SDFGI and SSAO are the expensive ones; PRF-22 (60 fps average,
2734:    98   45 fps 1 percent low at 1080p medium) is the limit, measured by the existing benchmark, record-only until
2735:    99   L22. Mitigation: presets (L22) and measure after every pass.
2736:   100 - R-b Look drifts from the rule "nothing shown that the service does not hold". Mitigation: decorative
2737:   101   detail is allowed; any number, name, state or weather must come from state (NEG-6 already flags a
2738:   102   decorative region with no operational data).
2739:   103 - R-c Asset provenance. Every file logged in ASSET_LOG with source and licence, md5 against the publisher
2740:   104   where one exists (the texture check already does this).
2741: FILE: docs/checks/L1-exact-checks.md
2742:     1 # L1 ���?" Business profile and home base: exact checks
2743:     2 
2744:     3 Approved by the founder ("go ahead with L1", 11 October 2026) and built in session 5. Evidence per check is in receipts/L1/ (frames, level-run.json, record, service evidence) and docs/HANDOFF.md; the cross-vendor review brief is checks/L1-REVIEW-PROMPT.md. Nothing here is DONE until the filmed run is ACCEPTED and the review returns CLEARED FOR USE.
2745:     4 
2746:     5 ## Setup
2747:     6 - Fictional business profile only: name, Australian address, AUD, local time (Australia/Brisbane).
2748:     7 - Test identity only. No real person, no real business.
2749:     8 
2750:     9 ## Checks
2751:    10 - ACC-1a Create profile. Pass: profile saved with an Australian address; currency AUD; time zone set. Fail: any missing field, or a non-AU/NZ address is accepted.
2752:    11 - ACC-1b Open home base. Pass: office, dispatch, equipment bay, vehicle area and drying storage all visible in the film at the first checkpoint. Fail: any of the five missing or shown as placeholder cubes.
2753:    12 - ACC-1c Owner camera. Pass: a wide shot tilts and zooms to the building within the run. Fail: camera stays fixed or cuts.
2754:    13 - ACC-1d HUD. Pass: six-item top nav (Home Base, Missions, Training, Business, Community, Opportunities) and four-stat header visible. Fail: any item missing or renamed.
2755:    14 - RUL-1 Service owns state. Pass: home base state read from the service matches the client display. Fail: the client shows a value the service does not hold.
2756:    15 - NEG-1 Bad address. Pass: a profile with an address outside both Australia and New Zealand is refused with a reason. Fail: it is accepted.
2757:    16 
2758:    17 ## Evidence required
2759:    18 - Run recording (run.avi) and checkpoint PNGs at: wide view, office, equipment bay.
2760:    19 - Completion record: actions run = 4, assertions run = all of ACC-1a to NEG-1. Mismatch fails the run.
2761:    20 - Material audit (semantic) on every mesh in the home base. The scene audit allows no renderer other than MeshInstance3D and Label3D (a CSG shape, MultiMesh, particles, sprite or decal fails), so every mesh is every node that draws.
2762:    21 - Performance: record numbers only for L1; pass conditions apply from L22.
2763:    22 - Cross-vendor review of frames and code: no blocking finding.
2764:    23 
2765:    24 ## Prerequisites
2766:    25 - None. L1 is the first level.
2767:    26 
2768:    27 ## Blocked until
2769:    28 - Governance gates G1 (enforcer) and G2 (manifest ratified) are approved. See PLAN.md.
2770: FILE: docs/BRIEF.md
2771:     1 # RESTORATION WORLD ���?" BRIEF v1.4 (Godot 4.7 client, staged build)
2772:     2 
2773:     3 Change from v1.3: decision 12 (onboarding count) updated to 21 and applied in LEVEL_MANIFEST v0.5; open list updated. Nothing else changed.
2774:     4 
2775:     5 ## AUTHORITY
2776:     6 - Authorised: every step PLAN allows, done by the agent on this machine (installs, branches, draft PRs, running, filming, reading frames). The founder does not run commands or edit files.
2777:     7 - Source order, highest first:
2778:     8   1. Legal, safety and security rules (any source).
2779:     9   2. Founder Master Intent v1.2 (Google Drive).
2780:    10   3. Linear "Project $3B Spec 03".
2781:    11   4. Spec 06.
2782:    12   5. Linear UNI-2774.
2783:    13   6. This brief and LEVEL_MANIFEST.md.
2784:    14 - A conflict stops only the affected unit and is written to DECISION_REGISTER.md. Independent units continue.
2785:    15 - Scoped blocking: a decision blocks only the levels that declare it as a prerequisite. Global gates (governance, manifest ratification, protected actions) block everything.
2786:    16 
2787:    17 ## FOUNDER DECISIONS RECORDED (9 October)
2788:    18 1. Blocking model: split. Global gates stop everything; scoped deferrals stop only dependent levels. Legal, safety and security rules rank highest.
2789:    19 2. Governance: canonical copies in this repo under docs/governance/, fingerprinted. Desktop copies are mirrors and must match or the run stops. Only the founder approves rule changes.
2790:    20 3. Governance replacements: self-improvement charter adopted with the sandbox swapped for a local folder; enforcer-v1 brief to be read and adapted from Pi-Dev-Ops (provisional); standing-loop doctrine with the blocked-level rule added (provisional).
2791:    21 4. Level manifest: levels 1���?"22 structure approved; exact checks written before each level is built.
2792:    22 5. Spec 03 gaps: temporary worker, non-game dashboard, engagement-trap rules and unsafe-shortcut limits go into tier B. External provider, creator, scenario publishing and XR are deferred with founder approval (decision 5).
2793:    23 6. Professional evidence: simulation never reaches DEMONSTRATED or VERIFIED on its own. DEMONSTRATED needs a named practical assessor's sign-off. VERIFIED needs a qualification record or employer sign-off. All evidence expires and can be revoked. Assessors are not yet named.
2794:    24 7. Engine: Godot 4.7.
2795:    25 8. Build order: ahead of the Founder Master's order, playable slice only, fictional data.
2796:    26 9. Identity: one local test identity. Real identity model not decided; levels 23���?"24 blocked.
2797:    27 10. First player: owner first. Technician claim kept only as level 2 as the loop proof; the rest of the technician pathway belongs to CARSI.
2798:    28 11. Scope: this game covers Business Coaching, the Staff pathways and NRPG onboarding.
2799:    29 12. Onboarding count: build to 21, per Spec 03 section 9.5 (founder answer recorded in GOVERNANCE.md). The founder's earlier figure of 24 (Founder Master) is unverified; logged as DR-001 in DECISION_REGISTER.md. Applied in LEVEL_MANIFEST v0.5.
2800:    30 13. Asset generation: included free inference only, with no overage. Metered or rented compute banned. Each asset logged with source and licence.
2801:    31 
2802:    32 ## OPEN (blocking)
2803:    33 - Assessor names for DEMONSTRATED and VERIFIED sign-off (decision 6).
2804:    34 - Governance files: enforcer-v1 brief to be read and adapted; standing-loop doctrine to be confirmed.
2805:    35 - Approval of listed GAP rows (gate G3). The LEVEL_MANIFEST.md v0.5 onboarding change is ratified (gate G2).
2806:    36 
2807:    37 ## ROUND 0 / ROUND 1 / ROUND 2 ���?" CROSS-VENDOR REVIEW GATE
2808:    38 - Review files: docs/BRIEF.md, docs/PLAN.md, docs/LEVEL_MANIFEST.md, docs/GOVERNANCE.md.
2809:    39 - Run: `codex exec` with stdin closed. Output to receipts/roundN-codex.md.
2810:    40 - Blocking findings halt the next phase. Up to three rounds. Still blocking after three: stop and report.
2811:    41 - The review gates the next phase only. It does not certify the build.
2812:    42 
2813:    43 ## ARCHITECTURE RULE
2814:    44 - ONE WORLD STATE, MANY RENDERERS. Rules live in a headless, deterministic, event-sourced service (TypeScript, Unite-Group apps/web, fictional data, test identity). Godot renders, captures input and sends commands. It never owns a rule.
2815:    45 - The service reproduces scenario.ts semantics (command, expectedRevision, replay). Parity tested end to end, including revision conflicts and replay.
2816:    46 - Mission Control's World tab reads the same state.
2817:    47 - JSON schema defined once; GDScript types generated from it.
2818:    48 
2819:    49 ## PLAYTEST HARNESS
2820:    50 - DebugConsole autoload, compiled out of player builds. Verified by an export scan AND a smoke test on the exported client that attempts debug controls; the build fails if any succeed.
2821:    51 - Privileged controls (state, equipment, goto) target an isolated test service only. Normal commands still pass server-side permission and revision checks; negative tests cover both.
2822:    52 - Scripted runs end with a completion record listing actions run and assertions run. The runner rejects any run whose counts don't match the file or that lacks required checkpoints.
2823:    53 - Filming with Movie Maker is record-keeping only. Performance is a separate live wall-clock benchmark: warm-up, fixed duration, identical settings, average plus 1% low frame time, and a stall threshold stated in advance.
2824:    54 - Material audit is semantic: correct roughness channel, normal orientation, scale and tiling, not just presence of a map.
2825:    55 
2826:    56 ## LEVELS
2827:    57 - Defined only in LEVEL_MANIFEST.md. Do not reorder or invent levels outside it.
2828:    58 - Each level declares prerequisites. A blocked prerequisite marks the level BLOCKED with the reason; dependent levels are BLOCKED too.
2829:    59 - A level is DONE only when every manifest rule passes. Receipts name both repositories (client and service) and the exact commit of each, the schema, scenario data, asset and settings digests, the acceptance script identity and the exported build identity. Any change to those makes DONE stale until revalidated.
2830:    60 - Continuation: after each DONE, select the next unblocked level. Never cross a blocked prerequisite.
2831:    61 
2832:    62 ## EVIDENCE AND LANGUAGE
2833:    63 - Ladder: LEARNED ������' REMEMBERED ������' SIMULATED ������' DEMONSTRATED ������' VERIFIED. Simulation cannot reach DEMONSTRATED or VERIFIED alone (decision 6).
2834:    64 - Never "certified" or "ready for certification" against a person.
2835:    65 - Simulation values are labelled simulation. Reputation, Business Credits, Capability and Industry Contribution are four separate values. Simulated scores never create professional status.
2836:    66 - Australian and New Zealand addresses, AUD and local time.
2837:    67 
2838:    68 ## ASSETS
2839:    69 - Textures and skies: Poly Haven (CC0), licence recorded per file.
2840:    70 - Buildings and rooms: modular kit modelled in Blender.
2841:    71 - Equipment and props: included free inference only, no overage (decision 13). Metered or rented compute banned. Each asset logged with provider terms, output licence and source.
2842:    72 - Blender headless cleanup; gltf-transform optimisation. Budget: under 150,000 triangles on screen, under 2 GB textures resident.
2843:    73 
2844:    74 ## RECEIPTS AND REPORTING
2845:    75 - receipts/<level>/ holds the run recording, checkpoints, completion record, test results, material and performance reports, and the cross-vendor review.
2846:    76 - One draft PR per tier with receipts linked. Never marked ready. Never auto-merged.
2847:    77 - After each level: update docs/RECEIPTS.md and docs/HANDOFF.md.
2848:    78 
2849:    79 ## STOP CONDITIONS
2850:    80 1. Money: any purchase, rented compute, credits beyond plan balance, paid asset or plugin.
2851:    81 2. Credentials: any sign-in the agent doesn't already hold.
2852:    82 3. Identity: levels 23���?"24 wait for the identity ruling.
2853:    83 4. Production: nothing published, promoted, merged or sent to players. Staging sign-off does not authorise the Paying Clients release; that is a separate founder action.
2854:    84 5. Founder intent: a conflict goes to DECISION_REGISTER.md; the affected unit stops.
2855:    85 6. A blocking review finding not cleared in three rounds.
2856:    86 7. Governance not in place (see GOVERNANCE.md): no protected action runs.
2857: FILE: docs/HANDOFF.md top
2858:     1 # HANDOFF ���?" Restoration World
2859:     2 
2860:     3 ## Session 6: R1 lighting pass (read this first)
2861:     4 
2862:     5 Founder goal in force: growth, expansion and realism (docs/REALISM-GROWTH-PLAN.md). L1 is CLEARED (round 5, below). R1, the first realism step, relights the home base only. Done-gate contract v7 (w_207b1d16370b): the five L1 checks unchanged plus C6, the look audit.
2863:     6 
2864:     7 - Environment: Godot's built-in physical sky (no download), sky ambient and reflections, filmic tone map (exposure 1.3), SSAO, SDFGI, glow, light fog. Sun: warm, energy 1.3, angular distance 0.5 (soft shadows), 60 m shadow distance. home_base.gd now builds both in build_environment() and build_sun(); nothing else in the scene changed.
2865:     8 - client/harness/look_audit.gd (new): checks each setting, twelve controls; on the pre-R1 environment it reports seven failures (exit 1).
2866:     9 - Benchmark before R1, current build, home base scene: 144.9 fps average, 138.2 fps 1 percent low, 0 stalls, worst frame 57.7 ms (two short headless audit runs overlapped the measurement; the average equals the earlier L1 record). After: receipts/R1/l1-after-r1.json.
2867:    10 - Filmed-run stalls: three runs (23:20, 23:32, 00:11) sent the first command and saved no frame. Cause not found; eight capped repeat runs did not stall. The client timeout is now 180 s and the run executor prints RUN STEP lines around every wait.
2868:    11 - Follow-ups found: the camera looks down past the yard into a flat grey void (the physical sky's ground); a ground beyond the yard needs an audited kit tile. The R1 review brief is docs/checks/R1-REVIEW-PROMPT.md.
2869:    12 - L2 exact checks are drafted; they are committed to docs/checks/ separately after the R1 review, for the founder to approve before L2 is built.
2870:    13 
2871:    14 ## Session 5, part 2: L1 built
2872:    15 
2873:    16 Founder decisions this part: all six Poly Haven texture files OK (recorded per file in textures-manifest.json, commit 98ad4dd) and "go ahead with L1". All local; nothing pushed, merged, published or paid for. The shell was locked out once by a cwd drift into client/; the founder made a temporary junction client\docs -> docs, the shell was moved back to the root and the junction was removed (Python os.rmdir; docs/ intact, 39 files).
2874:    17 
2875:    18 L1 (UNI-2953) per docs/checks/L1-exact-checks.md, built and checked:
2876:    19 - Service (worktree D:/ug-wt-rw-service, branch rw/uni-2951-service, commit b21b9322 on top of 29974287, 36e1e6d7, 1d982737 and 8deff5f5): `create-business` command (exact key set; address line1/suburb/region/postcode/country). The service owns the address rule: country AU or NZ, region an AU state/territory code or an NZ region name, postcode four digits; a refused address returns `invalid-address` with a reason (`country-outside-au-nz`, `region-unknown`, `postcode-invalid`), HTTP 400, and the attempt log now carries that reason. Currency (AUD/NZD), time zone (per AU state; Pacific/Auckland), four separate zero stats (Reputation, Business Credits, Capability, Industry Contribution) and the five home-base areas are set by the service; a client-supplied currency, stat or area is an invalid command; one business only; the address check runs before the "already exists" check. The command needs the `owner` role; the single local test identity holds `technician` and `owner`. Schema v1 extended (business, homeBase, Country, Currency, AreaId, AddressReason); rw_types.gd regenerated (gains `create_business`). check.cmd: 118 vitest tests and strict tsc pass, exit 0 (106 at 1d982737; rounds 1 to 3 added the region regression, enum reachability, frozen-event and frozen-attempt cases).
2877:    20 - Client: client/levels/l1_home_base/home_base.gd (main scene; the Phase 4 placeholder client/main was removed) builds the home base from the kit: 18 floor slabs, 21 walls (6 with doors), 9 posts, 7 equipment props with a new untextured material client/assets/materials/equipment_paint.tres; five areas (office, dispatch, equipment bay, drying storage; vehicle area is an open slab) labelled from the service's homeBase.areas; owner camera tilts and zooms from a wide start to the wide shot over 3 s; client/ui/hud.gd shows the six-item nav, the four-stat header and a service panel, every value from the service state ("-" when the service holds none); `displayed_state()` returns what is on screen. 8 gdUnit tests pass (three new: create_business wire shape; HUD shows only service values; HUD snapshot reads the labels, not a cache).
2878:    21 - Filmed run: client/harness/runs/l1-home-base.json, four raw commands (valid AU profile accepted; US address refused `invalid-address`/`country-outside-au-nz`; profile missing its postcode refused `invalid-command`; second NZ profile refused `invalid-stage`), 30 assertions, checkpoints wide (after action 1), office (after 3), equipment-bay (after 4). tools/run_level.py (new) films with Movie Maker at 30 fps 1920x1080, saves a frame per checkpoint after moving the camera to that view, accepts the record with check_completion against the service attempt log, compares the display snapshot at each checkpoint with the recorded service state (RUL-1), checks the film (declared frames must equal frame chunks present) and the frames (resolution, not blank), and runs fifteen controls. Result: ACCEPTED, 30/30, 281 frames, LEVEL RUN: PASS (receipts/L1/level-run.json, record, service evidence, checkpoints/*.png). run.avi (size and sha256 recorded in level-run.json for the current film) stays on disk and is gitignored.
2879:    22 - Audits: client/harness/scene_audit.gd (new): nothing draws except MeshInstance3D and Label3D nodes (a CSG shape, MultiMesh, particles, sprite or decal fails); every mesh is from an audited kit/equipment .glb (a primitive is a placeholder), has geometry, carries the audited material for its kind, metre UVs (every triangle edge as long in UV as in metres), five area anchors and labels, on-screen triangles under 150,000. Result: 55 meshes, 1,032 triangles, PASS, 15 controls caught. material_audit.gd now also checks normal_scale = 1 and the untextured material: PASS, 3 materials, 12 controls caught. These close review A2 notes 3, 4, 5 and 6.
2880:    23 - Phase 4 gate: 14/14 PASS including 6 controls (receipts/phase4/, re-run after the round 1 fixes; the receipts name the client commit they were run on).
2881:    24 - Performance: tools/bench.py on the exported player with the home base scene, record-only (receipts/L1/l1-bench.json; numbers vary with desktop load). A defect found on the way: with a relative `--out` (as `--out receipts/L1`) the release player ran the whole measurement and then crashed with exit 3221225477 (0xC0000005) writing its report, 5 runs of 5; with an absolute path it passed 5 of 5. Cause: FileAccess.open fails on a relative OS path in the exported player and the report was written through the null handle. Fix: bench.py makes the path absolute, benchmark.gd refuses a relative path and checks the file handle (exit 4 with an error on stderr instead of a crash); the player was re-exported and the gate re-run; control: the new player given a relative path exits 4 with no file and no crash. Official run with the live service: 43,479 frames, 144.9 avg fps, 141.5 one-percent-low fps, 0 stalls (receipts/L1/l1-bench.json). An earlier guess (an HTTP read in flight during the scene swap, in client/core/http_json.gd) was reverted: it did not change the outcome.
2882:    25 - Done-gate contract w_bf94c672e16a (v6, supersedes v5 w_53cfabe1dcef; 5 criteria: service checks via tools/service_check.py, types current, material audit, scene audit, filmed run). v5 could never pass: donectl runs recipes with a System32-only PATH and no APPDATA, so node, godot_console, the version-control binary and the per-user Pillow were all invisible (C1, C2, C5 failed at 35d62ef and 76b03c4). Fixed in 76b03c4 (frame check reads PNGs with the standard library) and a523837 (tools fall back to the WinGet link under USERPROFILE and the standard Node and Git install directories). verify at a523837: C1..C5 all exit 0 (logs under ~/.cache/donectl/w_bf94c672e16a/). The gate state file .claude/done/work/*/state.json is now untracked (verify rewrites it, which dirtied the tree); the result for the final commit is re-run there.
2883:    26 - Cross-vendor review round 1 (receipts/L1/round1-codex.md, REVIEWED-HEAD 7814ce6): `VERDICT: BLOCKED`, six BLOCKING findings: (1) AU region membership used `in` on a plain object, so `toString`/`constructor`/`__proto__` pass as regions, the service commits revision 1 and then throws with no attempt logged (scenario.ts:142, world-service.ts:171); (2) scene audit ignores `material_override` (scene_audit.gd:69); (3) a procedural ArrayMesh given an audited resource path passes as kit (scene_audit.gd:59); (4) HUD `displayed()` returns the cached `_shown`, not the label text (hud.gd:73/89); (5) schema parity tests check AU/AUD membership, not the complete reachable sets (schema.test.ts:66); (6) level-run.json names client 98ad4dd (dirty tree at filming), not the reviewed code (BRIEF.md:59). Notes (not blocking): address check is format only; film checker does not decode frame payloads; instance scale escapes the UV check; world-service.test.ts:339 compares two JSON copies; material audit checks three texture slots while ASSET_LOG says every slot; ASSET_LOG still said texture approval pending. Round 2 follows the fixes.
2884:    27 - Round 1 fixes (client commit after dfafee6; service 36e1e6d7): (1) addressReason uses Object.hasOwn; regression cases for toString/constructor/__proto__/hasOwnProperty/valueOf in scenario.test.ts and world-service.test.ts (refused region-unknown, logged 400, nothing committed; they fail with the old check). (2) scene_audit.gd fails any instance with material_override or material_overlay; control: material_override on a floor. (3) scene_audit.gd loads every audited .glb from disk, hashes each surface's arrays and requires every placed surface to match one of its file's hashes; control: a BoxMesh ArrayMesh given the path floor_2x2.glb::forged and the floor material. (4) hud.gd displayed() reads the nav buttons, stat labels and the service-panel value labels back from the controls (the service panel is now a two-column grid of labels); gdUnit test test_hud_displayed_reads_the_labels_not_a_cache edits a label behind the HUD's back and expects the snapshot to follow it; 8/8 tests pass. (5) schema.test.ts compares the complete Country and Currency sets produced by the AU and NZ paths with the enums. (6) run_level.py records client_tree_clean and service_tree_clean (porcelain status, receipts and .claude/done excluded) beside the commit hashes, and receipts/L1 is re-filmed on committed code so level-run.json names the reviewed client commit with a clean tree. Notes fixed too: film frame chunks must carry JPEG images (control: sixty empty chunks); instance scale is a scene-audit finding (control: floor scaled by two); the untextured material check covers every texture slot; world-service.test.ts:339 compares with the original attempts; ASSET_LOG records the founder's texture OK. Scene audit: 55 meshes, 1,032 triangles, 10 controls caught; material audit 12 controls caught. Not re-done: receipts/L1/l1-bench.json (record-only) was recorded on the pre-round-1 player build; the Phase 4 gate re-exports the player and records its own benchmark.
2885:    28 - Cross-vendor review round 2 (receipts/L1/round2-codex.md, REVIEWED-HEAD eb1b569): `VERDICT: BLOCKED`, two BLOCKING findings: (1) the scene audit accepts a material by its resource path, so a ShaderMaterial that takes over the canonical floor path passes (scene_audit.gd:82); it must compare the attached material with the one on disk. (2) schema parity has no whole-set reachability test for CommandType, Choice and ServiceMode (schema.test.ts:21). Notes: film check accepts JPEG markers with no image between them; accepted events are mutable in process through service.events (scenario.ts:103); the scale check skips the World root (scene_audit.gd:149); HANDOFF counts in the first bullets were stale (now corrected). All six round 1 findings were confirmed resolved: 55 meshes, 1,032 triangles, 10 scene controls and 12 material controls caught; 4 actions, 30 assertions, 10 run controls; 281 frames decode; the film hash matches. Round 3 follows the fixes.
2886:    29 - Round 2 fixes (client commit after e54b929; service 29974287): (1) scene_audit.gd loads each audited material from disk past the resource cache (CACHE_MODE_IGNORE) and requires the attached material to equal it property by property, resources compared by path; control: a ShaderMaterial that takes over the floor path, caught. (2) schema.test.ts proves CommandType, Choice and ServiceMode are exactly the accepted sets (an extra enum value fails). Notes: frame chunks must hold a JPEG with a frame header and a scan, at least 1 KiB (control: bare markers, caught); the scale check includes the World root (control: root scaled by two, caught); accepted events are frozen through their address (tests assert the TypeError). Scene audit: 12 controls caught; filmed run: 11 controls.
2887:    30 - Cross-vendor review round 3 (receipts/L1/round3-codex.md, REVIEWED-HEAD 95fbc62): `VERDICT: BLOCKED`, one BLOCKING finding: a CSGBox3D or a MultiMeshInstance3D added to the world is never collected (home_base.gd _meshes gathers MeshInstance3D only), so it escapes every check and the triangle count. Notes: the film checker accepted JPEG markers with padding between them (12); attempt entries were frozen one level deep (13); HANDOFF first bullets still said ten run controls and seven scene controls, and "every mesh" was too broad (14); the geometry hash ignored the primitive type and nested resources compare by path (6); the address and time-zone rules cover AU states and NZ regions, not Broken Hill or the Chatham Islands (3, 4; the L1 fixture is Brisbane, no change). All round 2 findings confirmed resolved; 117/117 service tests; all 281 frames decoded independently.
2888:    31 - Round 3 fixes (client commit after 2b12e91; service b21b9322): (1) scene_audit.gd fails any VisualInstance3D in the world that is not a MeshInstance3D or a Label3D; controls: a CSGBox3D, a MultiMesh of boxes. Notes fixed too: the geometry hash covers the primitive type (control: the floor arrays drawn as lines); run_level.py walks every frame's JPEG marker segments (lengths must chain; quantisation and Huffman tables; frame header at 1920x1080; a scan with at least 1 KiB of data; end marker; controls: markers around padding, a well-formed JPEG at half resolution; the real film still passes); world-service.ts deep-freezes every attempt entry (test writes to input and state, both throw; shown to fail without the fix); counts and the "every mesh" wording corrected here, in L1-exact-checks and ASSET_LOG. Not changed: address and time-zone coverage (notes 3, 4) stays as the manifest words it, AU or NZ only, per-state zones. Scene audit: 15 controls caught; filmed run: 13 controls; 118 service tests. Round 4 follows.
2889:    32 - Cross-vendor review round 4 (receipts/L1/round4-codex.md, REVIEWED-HEAD 7b4843f; started by the Phase 4 harness session at the founder's request, committed here): `VERDICT: BLOCKED`, one BLOCKING finding: the film check walked JPEG segments without decoding, so 60 hollow payloads (empty tables, size-only frame header, padding for a scan) passed while a decoder rejects them. Notes: the scene controls after the path-takeover control also reported a floor-material mismatch (6); address validation is format only (3); material equality compares texture paths, not pixels (5); RUL-1 is checked at checkpoints (8). Round 3 finding confirmed resolved; 15 scene controls and 13 run controls pass.
2890:    33 - Round 4 fixes: (1) client/harness/film_decode.gd decodes every frame chunk with Godot's JPEG decoder and requires 1920x1080 and at least 50 colours on a 64 x 36 sample grid (the L1 film's poorest frame shows 106; a decodable JPEG whose scan is padding shows 5); run_level.py uses it in place of the Python structure walk, failing closed if Godot cannot run; controls: the reviewer's hollow payloads, a decodable JPEG at half resolution, a decodable JPEG with no picture (fifteen run controls in all). (2) scene_audit.gd gives the floor path back to the original material after the takeover control and audits an untouched world to prove nothing leaked. (3) run_level.py stops the whole Godot process tree if the filmed client times out (the WinGet shim had left the engine running after a timeout; two verifies hung at 23:20 and 23:32 on 11 Oct, cause not found, a direct run of the same recipe in the gate environment passed in 43.5 s). Round 5 follows.
2891:    34 - L1 CLEARED. Cross-vendor review round 5 (receipts/L1/round5-codex.md, REVIEWED-HEAD 71afd2a): `VERDICT: CLEARED FOR USE`, no blocking finding. Evidence bound to that head: filmed run on bfc5bc2 (ACCEPTED, 281 frames all decoded, 15 run controls; only receipt files changed after filming), Phase 4 gate 14/14, donectl verify PASS with C1 to C5 PROVEN, service b21b9322 (118 tests). Notes carried as follow-ups, none blocking: address validation is format only (postcode 0000 accepted; the accented NZ region Manawat������-Whanganui is refused); display snapshots are checked at checkpoints, not every frame; the scene audit hash ignores blend shapes (no bypass shown); png_check does not verify PNG checksums (the receipt PNGs decode); one service test title names time-zone, stat and area tampering but exercises currency and homeBase only. Under the manifest DONE rule L1 now has every item; the founder accepting this receipt closes it. Pushing needs ship.py with a review of the exact commit pushed; HEAD carries receipt and HANDOFF commits after 71afd2a, so pushing HEAD needs a fresh review, or 71afd2a is pushed itself.
2892: 
2893:  succeeded in 668ms:
2894: FILE: receipts/R1/level-run.json
2895:     1 {
2896:     2   "client_commit": "a4ccdd5515e08675b3a911a9e85bdb2f957fbecf",
2897:     3   "client_tree_clean": true,
2898:     4   "service_commit": "b21b932255ce41049cf503cf0b06f58804323dae",
2899:     5   "service_tree_clean": true,
2900:     6   "run": "l1-home-base",
2901:     7   "film": {
2902:     8     "fps": 30,
2903:     9     "resolution": "1920x1080",
2904:    10     "note": "Movie Maker recording; record-keeping only, never a performance measure"
2905:    11   },
2906:    12   "client_exit": 0,
2907:    13   "attempts_before": 0,
2908:    14   "problems": [],
2909:    15   "avi_frames": [
2910:    16     281,
2911:    17     281
2912:    18   ],
2913:    19   "avi_sha256": "82409290c82acd0994efb7c57b08433416dbb063ee799e02667fe446f84cff4d",
2914:    20   "avi_bytes": 33793604,
2915:    21   "checkpoints": {
2916:    22     "wide": "checkpoints\\wide.png",
2917:    23     "office": "checkpoints\\office.png",
2918:    24     "equipment-bay": "checkpoints\\equipment-bay.png"
2919:    25   },
2920:    26   "controls": {
2921:    27     "display shows a business name the service never held": true,
2922:    28     "display shows a stat value the service never held": true,
2923:    29     "display shows a field the service does not hold": true,
2924:    30     "checkpoint without a display snapshot": true,
2925:    31     "missing checkpoint frame": true,
2926:    32     "blank checkpoint frame": true,
2927:    33     "checkpoint frame at the wrong resolution": true,
2928:    34     "film truncated to its header": true,
2929:    35     "film that is not an AVI": true,
2930:    36     "film whose frame chunks hold no images": true,
2931:    37     "film whose frame chunks hold bare JPEG markers": true,
2932:    38     "film whose frames hold JPEG markers around padding": true,
2933:    39     "film whose frames are hollow JPEG segments": true,
2934:    40     "film whose frames are JPEGs at half the run resolution": true,
2935:    41     "film whose frames decode but show no picture": true
2936:    42   },
2937:    43   "verdict": "PASS"
2938:    44 }
2939: FILE: receipts/R1/l1-before-r1.json
2940:     1 {
2941:     2   "avg_fps": 144.886608712022,
2942:     3   "avg_frame_ms": 6.90194910964899,
2943:     4   "duration_s": 300.0,
2944:     5   "frames": 43466,
2945:     6   "max_frame_ms": 57.724,
2946:     7   "measured_s": 300.00012,
2947:     8   "method": "live wall-clock frame times (Time.get_ticks_usec per frame), vsync off, uncapped",
2948:     9   "one_percent_low_fps": 138.162696580108,
2949:    10   "p99_frame_ms": 6.971,
2950:    11   "scene": "res://levels/l1_home_base/home_base.tscn",
2951:    12   "scene_verified_running": true,
2952:    13   "settings": {
2953:    14     "adapter": "NVIDIA GeForce GTX 1050",
2954:    15     "debug_build": false,
2955:    16     "driver": "vulkan",
2956:    17     "godot_version": "4.7.2-stable (official)",
2957:    18     "renderer": "forward_plus",
2958:    19     "resolution": "1920x1080",
2959:    20     "vsync": "disabled"
2960:    21   },
2961:    22   "stall_threshold_ms": 100.0,
2962:    23   "stalls": 0,
2963:    24   "warmup_s": 60.0,
2964:    25   "thresholds_stated_in_advance": {
2965:    26     "avg_fps_min": 60,
2966:    27     "one_percent_low_fps_min": 45,
2967:    28     "stall_threshold_ms": 100,
2968:    29     "allowed_stalls": null
2969:    30   },
2970:    31   "service": "live service on 8787 during the run",
2971:    32   "evaluation": {
2972:    33     "mode": "record-only (before L22)",
2973:    34     "would_pass": {
2974:    35       "avg_fps": true,
2975:    36       "one_percent_low_fps": true
2976:    37     }
2977:    38   }
2978:    39 }
2979: FILE: receipts/R1/l1-after-r1.json
2980:     1 {
2981:     2   "avg_fps": 104.576303438307,
2982:     3   "avg_frame_ms": 9.56239575431095,
2983:     4   "duration_s": 300.0,
2984:     5   "frames": 31373,
2985:     6   "max_frame_ms": 13.714,
2986:     7   "measured_s": 300.001042,
2987:     8   "method": "live wall-clock frame times (Time.get_ticks_usec per frame), vsync off, uncapped",
2988:     9   "one_percent_low_fps": 92.4612295930115,
2989:    10   "p99_frame_ms": 10.7,
2990:    11   "scene": "res://levels/l1_home_base/home_base.tscn",
2991:    12   "scene_verified_running": true,
2992:    13   "settings": {
2993:    14     "adapter": "NVIDIA GeForce GTX 1050",
2994:    15     "debug_build": false,
2995:    16     "driver": "vulkan",
2996:    17     "godot_version": "4.7.2-stable (official)",
2997:    18     "renderer": "forward_plus",
2998:    19     "resolution": "1920x1080",
2999:    20     "vsync": "disabled"
3000:    21   },
3001:    22   "stall_threshold_ms": 100.0,
3002:    23   "stalls": 0,
3003:    24   "warmup_s": 60.0,
3004:    25   "thresholds_stated_in_advance": {
3005:    26     "avg_fps_min": 60,
3006:    27     "one_percent_low_fps_min": 45,
3007:    28     "stall_threshold_ms": 100,
3008:    29     "allowed_stalls": null
3009:    30   },
3010:    31   "service": "live service on 8787 during the run",
3011:    32   "evaluation": {
3012:    33     "mode": "record-only (before L22)",
3013:    34     "would_pass": {
3014:    35       "avg_fps": true,
3015:    36       "one_percent_low_fps": true
3016:    37     }
3017:    38   }
3018:    39 }
3019: 2fb38cfc00b1bac6844461d665629aa54bc09b65 R1 receipts: filmed run on a4ccdd5 (trees clean, 281 frames decoded, 15 controls), Phase 4 gate 14/14, benchmark after R1 104.6 fps average / 92.5 fps 1 percent low / 0 stalls (before 144.9 / 138.2 / 0), record-only
3020: a4ccdd5515e08675b3a911a9e85bdb2f957fbecf R1 lighting pass on the L1 home base: physical sky, sky ambient and reflections, filmic tone map, SSAO, SDFGI, glow, light fog, soft warm sun; look audit with twelve controls; done-gate contract v7; film timeout 180 s with RUN STEP traces; before benchmark
3021: e06b5d98c18ae6a198b17d4a275616875959fb17 HANDOFF: L1 review round 5 CLEARED FOR USE on 71afd2a; notes recorded as follow-ups (UNI-2953)
3022: ea593edd23278da6ae01f8623023dbc88ac1a8f7 L1 review round 5 receipt (reviewed head 71afd2a): CLEARED FOR USE, no blocking finding (UNI-2953)
3023: 71afd2a4a8a86c4ce1c07f4cfffdf096c3780b0b L1 receipts after the round 4 fixes: filmed run on bfc5bc2 (client and service trees clean, 15 controls, every frame decoded), Phase 4 gate 14/14 on bfc5bc2 / service b21b9322 (UNI-2953)
3024: b21b932255ce41049cf503cf0b06f58804323dae
3025: rw/uni-2951-service
3026: 
3027: exec
3028: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "& 'C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe' --headless --log-file NUL --path client --script res://harness/look_audit.gd -- --control" in C:\Users\Disaster Recovery 4\restoration-world-r0
3029: exec
3030: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$reviewPaths=@('"'receipts/R1/l1-home-base.record.json','receipts/R1/l1-home-base.service-evidence.json'); foreach("'$reviewPath in $reviewPaths){ Write-Output "FILE: $reviewPath"; $reviewLine=0; Get-Content -LiteralPath $reviewPath | ForEach-Object { $reviewLine++; '"'{0,5} {1}' -f "'$reviewLine, $_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
3031: exec
3032: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$reviewPaths=@('"'client/assets/environment/training_room_env.tres','client/levels/l1_home_base/home_base.gd'); foreach("'$reviewPath in $reviewPaths){ Write-Output "FILE: $reviewPath"; $reviewLine=0; Get-Content -LiteralPath $reviewPath | ForEach-Object { $reviewLine++; '"'{0,5} {1}' -f "'$reviewLine, $_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
3033:  succeeded in 633ms:
3034: FILE: client/assets/environment/training_room_env.tres
3035:     1 [gd_resource type="Environment" load_steps=3 format=3]
3036:     2 
3037:     3 [sub_resource type="PhysicalSkyMaterial" id="sky_material"]
3038:     4 rayleigh_coefficient = 2.0
3039:     5 mie_coefficient = 0.005
3040:     6 turbidity = 10.0
3041:     7 ground_color = Color(0.46, 0.42, 0.35, 1)
3042:     8 
3043:     9 [sub_resource type="Sky" id="sky"]
3044:    10 sky_material = SubResource("sky_material")
3045:    11 
3046:    12 [resource]
3047:    13 background_mode = 2
3048:    14 sky = SubResource("sky")
3049:    15 ambient_light_source = 3
3050:    16 reflected_light_source = 2
3051:    17 tonemap_mode = 2
3052:    18 tonemap_exposure = 1.3
3053:    19 tonemap_white = 6.0
3054:    20 ssao_enabled = true
3055:    21 ssao_radius = 1.0
3056:    22 ssao_intensity = 2.0
3057:    23 sdfgi_enabled = true
3058:    24 sdfgi_use_occlusion = true
3059:    25 sdfgi_min_cell_size = 0.2
3060:    26 glow_enabled = true
3061:    27 glow_intensity = 0.4
3062:    28 glow_bloom = 0.05
3063:    29 fog_enabled = true
3064:    30 fog_light_color = Color(0.82, 0.84, 0.86, 1)
3065:    31 fog_density = 0.004
3066:    32 fog_sky_affect = 0.1
3067: FILE: client/levels/l1_home_base/home_base.gd
3068:     1 class_name RWHomeBase
3069:     2 extends Node3D
3070:     3 ## L1 home base (UNI-2953). Builds the owner's home base from the audited room kit and materials, shows the state
3071:     4 ## the service holds (and nothing else), and plays the owner camera: a wide shot that tilts and zooms to the building.
3072:     5 ## Rules live in the service; this scene renders. The scene audit (harness/scene_audit.gd) walks build_world().
3073:     6 
3074:     7 const KIT := "res://assets/kit/"
3075:     8 const EQUIPMENT := "res://assets/equipment/"
3076:     9 const MATERIALS := {
3077:    10 	"floor": "res://assets/materials/concrete_floor.tres",
3078:    11 	"wall": "res://assets/materials/beige_wall.tres",
3079:    12 	"equipment": "res://assets/materials/equipment_paint.tres",
3080:    13 }
3081:    14 ## The material every mesh file takes. The scene audit refuses a mesh whose file is not listed here.
3082:    15 const KIND := {
3083:    16 	"floor_2x2.glb": "floor", "ceiling_2x2.glb": "floor", "wall_2.glb": "wall", "wall_door_2.glb": "wall", "corner_post.glb": "wall",
3084:    17 	"air_mover.glb": "equipment", "dehumidifier.glb": "equipment", "moisture_meter.glb": "equipment",
3085:    18 }
3086:    19 ## Metres on the kit's 2 m grid, y up, z toward the camera. Area ids are the service's (RWTypes.AREAID_*).
3087:    20 ## Building: office and equipment bay at the back (z 0..4), dispatch and drying storage at the front (z 4..6),
3088:    21 ## vehicle area an open slab east of the bay (x 8..14).
3089:    22 const AREAS := {
3090:    23 	"office": {"floors": [[1, 1], [3, 1], [1, 3], [3, 3]], "anchor": [2, 2]},
3091:    24 	"dispatch": {"floors": [[1, 5], [3, 5]], "anchor": [2, 5]},
3092:    25 	"equipment-bay": {"floors": [[5, 1], [7, 1], [5, 3], [7, 3]], "anchor": [6, 2]},
3093:    26 	"drying-storage": {"floors": [[5, 5], [7, 5]], "anchor": [6, 5]},
3094:    27 	"vehicle-area": {"floors": [[9, 1], [11, 1], [13, 1], [9, 3], [11, 3], [13, 3]], "anchor": [11, 2]},
3095:    28 }
3096:    29 ## [file, x, z, rotation about y in degrees]. Walls along x have rotation 0; walls along z have 90.
3097:    30 const WALLS := [
3098:    31 	["wall_2.glb", 1, 0, 0], ["wall_2.glb", 3, 0, 0], ["wall_2.glb", 5, 0, 0], ["wall_2.glb", 7, 0, 0],
3099:    32 	["wall_door_2.glb", 1, 6, 0], ["wall_2.glb", 3, 6, 0], ["wall_door_2.glb", 5, 6, 0], ["wall_2.glb", 7, 6, 0],
3100:    33 	["wall_door_2.glb", 1, 4, 0], ["wall_2.glb", 3, 4, 0], ["wall_2.glb", 5, 4, 0], ["wall_door_2.glb", 7, 4, 0],
3101:    34 	["wall_2.glb", 0, 1, 90], ["wall_2.glb", 0, 3, 90], ["wall_2.glb", 0, 5, 90],
3102:    35 	["wall_door_2.glb", 8, 1, 90], ["wall_2.glb", 8, 3, 90], ["wall_2.glb", 8, 5, 90],
3103:    36 	["wall_door_2.glb", 4, 1, 90], ["wall_2.glb", 4, 3, 90], ["wall_2.glb", 4, 5, 90],
3104:    37 ]
3105:    38 const POSTS := [[0, 0], [4, 0], [8, 0], [0, 4], [4, 4], [8, 4], [0, 6], [4, 6], [8, 6]]
3106:    39 ## [file, x, z, rotation]. Equipment bay holds the working set; drying storage holds the spares.
3107:    40 const EQUIPMENT_PLACES := [
3108:    41 	["air_mover.glb", 4.7, 0.8, 0], ["air_mover.glb", 5.5, 0.8, 30], ["dehumidifier.glb", 7.3, 1.0, 0], ["moisture_meter.glb", 6.0, 2.6, 0],
3109:    42 	["dehumidifier.glb", 4.8, 5.2, 0], ["dehumidifier.glb", 5.4, 5.2, 0], ["air_mover.glb", 7.2, 5.0, 90],
3110:    43 ]
3111:    44 ## Camera poses: [position, look-at target, fov]. The owner camera opens on wide-start and tilts and zooms to wide.
3112:    45 const VIEWS := {
3113:    46 	"wide-start": [Vector3(7.0, 18.0, 28.0), Vector3(7.0, 0.0, 3.0), 70.0],
3114:    47 	"wide": [Vector3(7.0, 9.0, 14.0), Vector3(7.0, 0.5, 3.0), 45.0],
3115:    48 	"office": [Vector3(2.0, 9.0, 6.5), Vector3(2.0, 0.0, 2.0), 50.0],
3116:    49 	"equipment-bay": [Vector3(6.0, 8.0, 6.5), Vector3(6.0, 0.0, 2.0), 50.0],
3117:    50 }
3118:    51 const ENVIRONMENT := "res://assets/environment/training_room_env.tres"
3119:    52 const TILT_ZOOM_S := 3.0
3120:    53 const VIEW_MOVE_S := 1.0
3121:    54 const REFRESH_S := 1.0
3122:    55 
3123:    56 signal camera_arrived
3124:    57 
3125:    58 var _client: RWServiceClient
3126:    59 var _hud: RWHud
3127:    60 var _cam: Camera3D
3128:    61 var _labels := {}
3129:    62 var _from: Array = []
3130:    63 var _to: Array = []
3131:    64 var _t := 0.0
3132:    65 var _dur := 0.0
3133:    66 var _moving := false
3134:    67 
3135:    68 
3136:    69 func _ready() -> void:
3137:    70 	add_child(build_world())
3138:    71 	add_child(build_environment())
3139:    72 	add_child(build_sun())
3140:    73 	_cam = Camera3D.new()
3141:    74 	add_child(_cam)
3142:    75 	_cam.make_current()
3143:    76 	_set_pose(VIEWS["wide-start"])
3144:    77 	_hud = RWHud.new()
3145:    78 	add_child(_hud)
3146:    79 	var url: String = load("res://core/boot.gd").user_arg("--rw-service=")
3147:    80 	_client = RWServiceClient.new(url)
3148:    81 	add_child(_client)
3149:    82 	_client.state_changed.connect(_show)
3150:    83 	var timer := Timer.new()
3151:    84 	timer.wait_time = REFRESH_S
3152:    85 	timer.autostart = true
3153:    86 	timer.timeout.connect(func() -> void: _client.refresh())
3154:    87 	add_child(timer)
3155:    88 	await refresh()
3156:    89 	await show_view("wide", TILT_ZOOM_S)
3157:    90 
3158:    91 
3159:    92 ## The sky, ambient light, tone map and post effects (R1 lighting pass). The look audit (harness/look_audit.gd) checks it.
3160:    93 static func build_environment() -> WorldEnvironment:
3161:    94 	var env := WorldEnvironment.new()
3162:    95 	env.name = "Environment"
3163:    96 	env.environment = load(ENVIRONMENT)
3164:    97 	return env
3165:    98 
3166:    99 
3167:   100 ## Late-morning Queensland sun: warm, soft-edged shadows (angular distance), shadows out to the vehicle area.
3168:   101 ## The physical sky takes its sun position and colour from this light.
3169:   102 static func build_sun() -> DirectionalLight3D:
3170:   103 	var sun := DirectionalLight3D.new()
3171:   104 	sun.name = "Sun"
3172:   105 	sun.rotation_degrees = Vector3(-55, 35, 0)
3173:   106 	sun.light_color = Color(1.0, 0.96, 0.9)
3174:   107 	sun.light_energy = 1.3
3175:   108 	sun.light_angular_distance = 0.5
3176:   109 	sun.shadow_enabled = true
3177:   110 	sun.directional_shadow_max_distance = 60.0
3178:   111 	return sun
3179:   112 
3180:   113 
3181:   114 ## Builds the geometry and the five area anchors with their labels. Deterministic; needs no scene tree or service.
3182:   115 func build_world() -> Node3D:
3183:   116 	var world := Node3D.new()
3184:   117 	world.name = "World"
3185:   118 	for id in AREAS:
3186:   119 		var area := Node3D.new()
3187:   120 		area.name = "area_" + id  # ":" is not allowed in a node name
3188:   121 		var anchor: Array = AREAS[id]["anchor"]
3189:   122 		area.position = Vector3(anchor[0], 0, anchor[1])
3190:   123 		world.add_child(area)
3191:   124 		for cell in AREAS[id]["floors"]:
3192:   125 			world.add_child(_place("floor_2x2.glb", cell[0], cell[1], 0))
3193:   126 		var label := Label3D.new()
3194:   127 		label.name = "label_" + id
3195:   128 		label.text = ""
3196:   129 		label.font_size = 64
3197:   130 		label.pixel_size = 0.005
3198:   131 		label.outline_size = 12
3199:   132 		label.billboard = BaseMaterial3D.BILLBOARD_ENABLED
3200:   133 		label.position = Vector3(anchor[0], 1.5 if id == "vehicle-area" else 3.4, anchor[1])
3201:   134 		world.add_child(label)
3202:   135 	for w in WALLS:
3203:   136 		world.add_child(_place(w[0], w[1], w[2], w[3]))
3204:   137 	for p in POSTS:
3205:   138 		world.add_child(_place("corner_post.glb", p[0], p[1], 0))
3206:   139 	for e in EQUIPMENT_PLACES:
3207:   140 		world.add_child(_place(e[0], e[1], e[2], e[3]))
3208:   141 	return world
3209:   142 
3210:   143 
3211:   144 ## One kit or equipment piece at (x, z) on the floor, with the audited material for its kind on every surface.
3212:   145 func _place(file: String, x: float, z: float, rot_deg: float) -> Node3D:
3213:   146 	var dir := EQUIPMENT if KIND[file] == "equipment" else KIT
3214:   147 	var piece: Node3D = (load(dir + file) as PackedScene).instantiate()
3215:   148 	piece.position = Vector3(x, 0, z)
3216:   149 	piece.rotation_degrees = Vector3(0, rot_deg, 0)
3217:   150 	var mat: Material = load(MATERIALS[KIND[file]])
3218:   151 	for mi in _meshes(piece, []):
3219:   152 		for i in mi.mesh.get_surface_count():
3220:   153 			mi.set_surface_override_material(i, mat)
3221:   154 	return piece
3222:   155 
3223:   156 
3224:   157 static func _meshes(node: Node, out: Array) -> Array:
3225:   158 	if node is MeshInstance3D:
3226:   159 		out.append(node)
3227:   160 	for child in node.get_children():
3228:   161 		_meshes(child, out)
3229:   162 	return out
3230:   163 
3231:   164 
3232:   165 ## Reads the service and renders what it returned.
3233:   166 func refresh() -> Dictionary:
3234:   167 	return await _client.refresh()
3235:   168 
3236:   169 
3237:   170 func _show(state: Dictionary) -> void:
3238:   171 	_hud.show_state(state)
3239:   172 	var areas: Array = []
3240:   173 	if typeof(state.get("homeBase")) == TYPE_DICTIONARY:
3241:   174 		areas = state.homeBase.get("areas", [])
3242:   175 	for id in AREAS:
3243:   176 		var text := ""
3244:   177 		for a in areas:
3245:   178 			if typeof(a) == TYPE_DICTIONARY and a.get("id") == id:
3246:   179 				text = String(a.get("label", ""))
3247:   180 		var label: Label3D = get_node_or_null("World/label_" + id)
3248:   181 		if label != null:
3249:   182 			label.text = text
3250:   183 
3251:   184 
3252:   185 ## Exactly what is on screen: HUD values plus the five area labels. A checker compares this with the service state.
3253:   186 func displayed_state() -> Dictionary:
3254:   187 	var shown := _hud.displayed()
3255:   188 	var labels := {}
3256:   189 	for id in AREAS:
3257:   190 		var label: Label3D = get_node_or_null("World/label_" + id)
3258:   191 		labels[id] = label.text if label != null else ""
3259:   192 	shown["area_labels"] = labels
3260:   193 	return shown
3261:   194 
3262:   195 
3263:   196 ## Moves the owner camera to a named view over `seconds`, then returns.
3264:   197 func show_view(view: String, seconds: float = VIEW_MOVE_S) -> void:
3265:   198 	if not VIEWS.has(view):
3266:   199 		push_error("unknown camera view: " + view)
3267:   200 		return
3268:   201 	_from = [_cam.position, _target(), _cam.fov]
3269:   202 	_to = VIEWS[view]
3270:   203 	_t = 0.0
3271:   204 	_dur = maxf(seconds, 0.001)
3272:   205 	_moving = true
3273:   206 	await camera_arrived
3274:   207 
3275:   208 
3276:   209 ## Returns once the opening tilt-and-zoom (or any camera move) has finished.
3277:   210 func camera_ready() -> void:
3278:   211 	if _moving:
3279:   212 		await camera_arrived
3280:   213 
3281:   214 
3282:   215 func _process(delta: float) -> void:
3283:   216 	if not _moving:
3284:   217 		return
3285:   218 	_t = minf(_t + delta, _dur)
3286:   219 	var k := smoothstep(0.0, 1.0, _t / _dur)
3287:   220 	_set_pose([_from[0].lerp(_to[0], k), _from[1].lerp(_to[1], k), lerpf(_from[2], _to[2], k)])
3288:   221 	if _t >= _dur:
3289:   222 		_moving = false
3290:   223 		camera_arrived.emit()
3291:   224 
3292:   225 
3293:   226 func _set_pose(pose: Array) -> void:
3294:   227 	_cam.position = pose[0]
3295:   228 	_cam.look_at(pose[1])
3296:   229 	_cam.fov = pose[2]
3297:   230 	set_meta("look_target", pose[1])
3298:   231 
3299:   232 
3300:   233 func _target() -> Vector3:
3301:   234 	return get_meta("look_target", Vector3.ZERO)
3302: 
3303:  succeeded in 706ms:
3304: FILE: receipts/R1/l1-home-base.record.json
3305:     1 {
3306:     2   "actions_run": 4,
3307:     3   "assertions_passed": 30,
3308:     4   "assertions_run": 30,
3309:     5   "checkpoints_hit": [
3310:     6     "wide",
3311:     7     "office",
3312:     8     "equipment-bay"
3313:     9   ],
3314:    10   "commands_sent": [
3315:    11     {
3316:    12       "address": {
3317:    13         "country": "AU",
3318:    14         "line1": "12 Fictional Road",
3319:    15         "postcode": "4006",
3320:    16         "region": "QLD",
3321:    17         "suburb": "Fortitude Valley"
3322:    18       },
3323:    19       "expectedRevision": 0.0,
3324:    20       "id": "l1-create",
3325:    21       "name": "Fictional Restorers Pty Ltd",
3326:    22       "type": "create-business"
3327:    23     },
3328:    24     {
3329:    25       "address": {
3330:    26         "country": "US",
3331:    27         "line1": "1 Example Street",
3332:    28         "postcode": "97477",
3333:    29         "region": "OR",
3334:    30         "suburb": "Springfield"
3335:    31       },
3336:    32       "expectedRevision": 1.0,
3337:    33       "id": "l1-abroad",
3338:    34       "name": "Offshore Restorers",
3339:    35       "type": "create-business"
3340:    36     },
3341:    37     {
3342:    38       "address": {
3343:    39         "country": "AU",
3344:    40         "line1": "3 Fictional Lane",
3345:    41         "region": "QLD",
3346:    42         "suburb": "Newmarket"
3347:    43       },
3348:    44       "expectedRevision": 1.0,
3349:    45       "id": "l1-missing",
3350:    46       "name": "Incomplete Restorers",
3351:    47       "type": "create-business"
3352:    48     },
3353:    49     {
3354:    50       "address": {
3355:    51         "country": "NZ",
3356:    52         "line1": "9 Fictional Street",
3357:    53         "postcode": "1011",
3358:    54         "region": "Auckland",
3359:    55         "suburb": "Ponsonby"
3360:    56       },
3361:    57       "expectedRevision": 1.0,
3362:    58       "id": "l1-second",
3363:    59       "name": "Second Restorers",
3364:    60       "type": "create-business"
3365:    61     }
3366:    62   ],
3367:    63   "debug_build": true,
3368:    64   "display": {
3369:    65     "equipment-bay": {
3370:    66       "address": "12 Fictional Road, Fortitude Valley QLD 4006, AU",
3371:    67       "area_labels": {
3372:    68         "dispatch": "Dispatch",
3373:    69         "drying-storage": "Drying storage",
3374:    70         "equipment-bay": "Equipment bay",
3375:    71         "office": "Office",
3376:    72         "vehicle-area": "Vehicle area"
3377:    73       },
3378:    74       "business_name": "Fictional Restorers Pty Ltd",
3379:    75       "currency": "AUD",
3380:    76       "nav": [
3381:    77         "Home Base",
3382:    78         "Missions",
3383:    79         "Training",
3384:    80         "Business",
3385:    81         "Community",
3386:    82         "Opportunities"
3387:    83       ],
3388:    84       "revision": "1",
3389:    85       "stage": "briefing",
3390:    86       "stats": {
3391:    87         "Business Credits": "0",
3392:    88         "Capability": "0",
3393:    89         "Industry Contribution": "0",
3394:    90         "Reputation": "0"
3395:    91       },
3396:    92       "time_zone": "Australia/Brisbane"
3397:    93     },
3398:    94     "office": {
3399:    95       "address": "12 Fictional Road, Fortitude Valley QLD 4006, AU",
3400:    96       "area_labels": {
3401:    97         "dispatch": "Dispatch",
3402:    98         "drying-storage": "Drying storage",
3403:    99         "equipment-bay": "Equipment bay",
3404:   100         "office": "Office",
3405:   101         "vehicle-area": "Vehicle area"
3406:   102       },
3407:   103       "business_name": "Fictional Restorers Pty Ltd",
3408:   104       "currency": "AUD",
3409:   105       "nav": [
3410:   106         "Home Base",
3411:   107         "Missions",
3412:   108         "Training",
3413:   109         "Business",
3414:   110         "Community",
3415:   111         "Opportunities"
3416:   112       ],
3417:   113       "revision": "1",
3418:   114       "stage": "briefing",
3419:   115       "stats": {
3420:   116         "Business Credits": "0",
3421:   117         "Capability": "0",
3422:   118         "Industry Contribution": "0",
3423:   119         "Reputation": "0"
3424:   120       },
3425:   121       "time_zone": "Australia/Brisbane"
3426:   122     },
3427:   123     "wide": {
3428:   124       "address": "12 Fictional Road, Fortitude Valley QLD 4006, AU",
3429:   125       "area_labels": {
3430:   126         "dispatch": "Dispatch",
3431:   127         "drying-storage": "Drying storage",
3432:   128         "equipment-bay": "Equipment bay",
3433:   129         "office": "Office",
3434:   130         "vehicle-area": "Vehicle area"
3435:   131       },
3436:   132       "business_name": "Fictional Restorers Pty Ltd",
3437:   133       "currency": "AUD",
3438:   134       "nav": [
3439:   135         "Home Base",
3440:   136         "Missions",
3441:   137         "Training",
3442:   138         "Business",
3443:   139         "Community",
3444:   140         "Opportunities"
3445:   141       ],
3446:   142       "revision": "1",
3447:   143       "stage": "briefing",
3448:   144       "stats": {
3449:   145         "Business Credits": "0",
3450:   146         "Capability": "0",
3451:   147         "Industry Contribution": "0",
3452:   148         "Reputation": "0"
3453:   149       },
3454:   150       "time_zone": "Australia/Brisbane"
3455:   151     }
3456:   152   },
3457:   153   "final_state": {
3458:   154     "business": {
3459:   155       "address": {
3460:   156         "country": "AU",
3461:   157         "line1": "12 Fictional Road",
3462:   158         "postcode": "4006",
3463:   159         "region": "QLD",
3464:   160         "suburb": "Fortitude Valley"
3465:   161       },
3466:   162       "currency": "AUD",
3467:   163       "name": "Fictional Restorers Pty Ltd",
3468:   164       "stats": {
3469:   165         "businessCredits": 0.0,
3470:   166         "capability": 0.0,
3471:   167         "industryContribution": 0.0,
3472:   168         "reputation": 0.0
3473:   169       },
3474:   170       "timeZone": "Australia/Brisbane"
3475:   171     },
3476:   172     "consequence": null,
3477:   173     "history": [
3478:   174       {
3479:   175         "address": {
3480:   176           "country": "AU",
3481:   177           "line1": "12 Fictional Road",
3482:   178           "postcode": "4006",
3483:   179           "region": "QLD",
3484:   180           "suburb": "Fortitude Valley"
3485:   181         },
3486:   182         "expectedRevision": 0.0,
3487:   183         "id": "l1-create",
3488:   184         "name": "Fictional Restorers Pty Ltd",
3489:   185         "type": "create-business"
3490:   186       }
3491:   187     ],
3492:   188     "homeBase": {
3493:   189       "areas": [
3494:   190         {
3495:   191           "id": "office",
3496:   192           "label": "Office"
3497:   193         },
3498:   194         {
3499:   195           "id": "dispatch",
3500:   196           "label": "Dispatch"
3501:   197         },
3502:   198         {
3503:   199           "id": "equipment-bay",
3504:   200           "label": "Equipment bay"
3505:   201         },
3506:   202         {
3507:   203           "id": "vehicle-area",
3508:   204           "label": "Vehicle area"
3509:   205         },
3510:   206         {
3511:   207           "id": "drying-storage",
3512:   208           "label": "Drying storage"
3513:   209         }
3514:   210       ]
3515:   211     },
3516:   212     "professionalEvidence": "not-assessed",
3517:   213     "progression": {
3518:   214       "completedScenarios": 0.0,
3519:   215       "reflections": 0.0
3520:   216     },
3521:   217     "revision": 1.0,
3522:   218     "role": "technician",
3523:   219     "scenarioVersion": "capacity-pressure-v1",
3524:   220     "schemaVersion": 1.0,
3525:   221     "source": "simulation",
3526:   222     "stage": "briefing",
3527:   223     "warehouse": {
3528:   224       "availableCapacity": 100.0,
3529:   225       "name": "Fictional training warehouse"
3530:   226     }
3531:   227   },
3532:   228   "godot_version": "4.7.2-stable (official)",
3533:   229   "responses": [
3534:   230     {
3535:   231       "code": "",
3536:   232       "reason": "",
3537:   233       "replayed": false,
3538:   234       "status": 200
3539:   235     },
3540:   236     {
3541:   237       "code": "invalid-address",
3542:   238       "reason": "country-outside-au-nz",
3543:   239       "replayed": false,
3544:   240       "status": 400
3545:   241     },
3546:   242     {
3547:   243       "code": "invalid-command",
3548:   244       "reason": "",
3549:   245       "replayed": false,
3550:   246       "status": 400
3551:   247     },
3552:   248     {
3553:   249       "code": "invalid-stage",
3554:   250       "reason": "",
3555:   251       "replayed": false,
3556:   252       "status": 409
3557:   253     }
3558:   254   ],
3559:   255   "results": [
3560:   256     {
3561:   257       "actual": null,
3562:   258       "assertion": {
3563:   259         "after_action": 0.0,
3564:   260         "equals": null,
3565:   261         "path": "business"
3566:   262       },
3567:   263       "passed": true
3568:   264     },
3569:   265     {
3570:   266       "actual": null,
3571:   267       "assertion": {
3572:   268         "after_action": 0.0,
3573:   269         "equals": null,
3574:   270         "path": "homeBase"
3575:   271       },
3576:   272       "passed": true
3577:   273     },
3578:   274     {
3579:   275       "actual": 200,
3580:   276       "assertion": {
3581:   277         "after_action": 1.0,
3582:   278         "equals": 200.0,
3583:   279         "response": "status"
3584:   280       },
3585:   281       "passed": true
3586:   282     },
3587:   283     {
3588:   284       "actual": "Fictional Restorers Pty Ltd",
3589:   285       "assertion": {
3590:   286         "after_action": 1.0,
3591:   287         "equals": "Fictional Restorers Pty Ltd",
3592:   288         "path": "business.name"
3593:   289       },
3594:   290       "passed": true
3595:   291     },
3596:   292     {
3597:   293       "actual": "AU",
3598:   294       "assertion": {
3599:   295         "after_action": 1.0,
3600:   296         "equals": "AU",
3601:   297         "path": "business.address.country"
3602:   298       },
3603:   299       "passed": true
3604:   300     },
3605:   301     {
3606:   302       "actual": "QLD",
3607:   303       "assertion": {
3608:   304         "after_action": 1.0,
3609:   305         "equals": "QLD",
3610:   306         "path": "business.address.region"
3611:   307       },
3612:   308       "passed": true
3613:   309     },
3614:   310     {
3615:   311       "actual": "4006",
3616:   312       "assertion": {
3617:   313         "after_action": 1.0,
3618:   314         "equals": "4006",
3619:   315         "path": "business.address.postcode"
3620:   316       },
3621:   317       "passed": true
3622:   318     },
3623:   319     {
3624:   320       "actual": "AUD",
3625:   321       "assertion": {
3626:   322         "after_action": 1.0,
3627:   323         "equals": "AUD",
3628:   324         "path": "business.currency"
3629:   325       },
3630:   326       "passed": true
3631:   327     },
3632:   328     {
3633:   329       "actual": "Australia/Brisbane",
3634:   330       "assertion": {
3635:   331         "after_action": 1.0,
3636:   332         "equals": "Australia/Brisbane",
3637:   333         "path": "business.timeZone"
3638:   334       },
3639:   335       "passed": true
3640:   336     },
3641:   337     {
3642:   338       "actual": 0.0,
3643:   339       "assertion": {
3644:   340         "after_action": 1.0,
3645:   341         "equals": 0.0,
3646:   342         "path": "business.stats.reputation"
3647:   343       },
3648:   344       "passed": true
3649:   345     },
3650:   346     {
3651:   347       "actual": 0.0,
3652:   348       "assertion": {
3653:   349         "after_action": 1.0,
3654:   350         "equals": 0.0,
3655:   351         "path": "business.stats.businessCredits"
3656:   352       },
3657:   353       "passed": true
3658:   354     },
3659:   355     {
3660:   356       "actual": 0.0,
3661:   357       "assertion": {
3662:   358         "after_action": 1.0,
3663:   359         "equals": 0.0,
3664:   360         "path": "business.stats.capability"
3665:   361       },
3666:   362       "passed": true
3667:   363     },
3668:   364     {
3669:   365       "actual": 0.0,
3670:   366       "assertion": {
3671:   367         "after_action": 1.0,
3672:   368         "equals": 0.0,
3673:   369         "path": "business.stats.industryContribution"
3674:   370       },
3675:   371       "passed": true
3676:   372     },
3677:   373     {
3678:   374       "actual": [
3679:   375         {
3680:   376           "id": "office",
3681:   377           "label": "Office"
3682:   378         },
3683:   379         {
3684:   380           "id": "dispatch",
3685:   381           "label": "Dispatch"
3686:   382         },
3687:   383         {
3688:   384           "id": "equipment-bay",
3689:   385           "label": "Equipment bay"
3690:   386         },
3691:   387         {
3692:   388           "id": "vehicle-area",
3693:   389           "label": "Vehicle area"
3694:   390         },
3695:   391         {
3696:   392           "id": "drying-storage",
3697:   393           "label": "Drying storage"
3698:   394         }
3699:   395       ],
3700:   396       "assertion": {
3701:   397         "after_action": 1.0,
3702:   398         "equals": [
3703:   399           {
3704:   400             "id": "office",
3705:   401             "label": "Office"
3706:   402           },
3707:   403           {
3708:   404             "id": "dispatch",
3709:   405             "label": "Dispatch"
3710:   406           },
3711:   407           {
3712:   408             "id": "equipment-bay",
3713:   409             "label": "Equipment bay"
3714:   410           },
3715:   411           {
3716:   412             "id": "vehicle-area",
3717:   413             "label": "Vehicle area"
3718:   414           },
3719:   415           {
3720:   416             "id": "drying-storage",
3721:   417             "label": "Drying storage"
3722:   418           }
3723:   419         ],
3724:   420         "path": "homeBase.areas"
3725:   421       },
3726:   422       "passed": true
3727:   423     },
3728:   424     {
3729:   425       "actual": 1.0,
3730:   426       "assertion": {
3731:   427         "after_action": 1.0,
3732:   428         "equals": 1.0,
3733:   429         "path": "revision"
3734:   430       },
3735:   431       "passed": true
3736:   432     },
3737:   433     {
3738:   434       "actual": "briefing",
3739:   435       "assertion": {
3740:   436         "after_action": 1.0,
3741:   437         "equals": "briefing",
3742:   438         "path": "stage"
3743:   439       },
3744:   440       "passed": true
3745:   441     },
3746:   442     {
3747:   443       "actual": 400,
3748:   444       "assertion": {
3749:   445         "after_action": 2.0,
3750:   446         "equals": 400.0,
3751:   447         "response": "status"
3752:   448       },
3753:   449       "passed": true
3754:   450     },
3755:   451     {
3756:   452       "actual": "invalid-address",
3757:   453       "assertion": {
3758:   454         "after_action": 2.0,
3759:   455         "equals": "invalid-address",
3760:   456         "response": "code"
3761:   457       },
3762:   458       "passed": true
3763:   459     },
3764:   460     {
3765:   461       "actual": "country-outside-au-nz",
3766:   462       "assertion": {
3767:   463         "after_action": 2.0,
3768:   464         "equals": "country-outside-au-nz",
3769:   465         "response": "reason"
3770:   466       },
3771:   467       "passed": true
3772:   468     },
3773:   469     {
3774:   470       "actual": 1.0,
3775:   471       "assertion": {
3776:   472         "after_action": 2.0,
3777:   473         "equals": 1.0,
3778:   474         "path": "revision"
3779:   475       },
3780:   476       "passed": true
3781:   477     },
3782:   478     {
3783:   479       "actual": "Fictional Restorers Pty Ltd",
3784:   480       "assertion": {
3785:   481         "after_action": 2.0,
3786:   482         "equals": "Fictional Restorers Pty Ltd",
3787:   483         "path": "business.name"
3788:   484       },
3789:   485       "passed": true
3790:   486     },
3791:   487     {
3792:   488       "actual": 400,
3793:   489       "assertion": {
3794:   490         "after_action": 3.0,
3795:   491         "equals": 400.0,
3796:   492         "response": "status"
3797:   493       },
3798:   494       "passed": true
3799:   495     },
3800:   496     {
3801:   497       "actual": "invalid-command",
3802:   498       "assertion": {
3803:   499         "after_action": 3.0,
3804:   500         "equals": "invalid-command",
3805:   501         "response": "code"
3806:   502       },
3807:   503       "passed": true
3808:   504     },
3809:   505     {
3810:   506       "actual": 1.0,
3811:   507       "assertion": {
3812:   508         "after_action": 3.0,
3813:   509         "equals": 1.0,
3814:   510         "path": "revision"
3815:   511       },
3816:   512       "passed": true
3817:   513     },
3818:   514     {
3819:   515       "actual": 409,
3820:   516       "assertion": {
3821:   517         "after_action": 4.0,
3822:   518         "equals": 409.0,
3823:   519         "response": "status"
3824:   520       },
3825:   521       "passed": true
3826:   522     },
3827:   523     {
3828:   524       "actual": "invalid-stage",
3829:   525       "assertion": {
3830:   526         "after_action": 4.0,
3831:   527         "equals": "invalid-stage",
3832:   528         "response": "code"
3833:   529       },
3834:   530       "passed": true
3835:   531     },
3836:   532     {
3837:   533       "actual": 1.0,
3838:   534       "assertion": {
3839:   535         "after_action": 4.0,
3840:   536         "equals": 1.0,
3841:   537         "path": "revision"
3842:   538       },
3843:   539       "passed": true
3844:   540     },
3845:   541     {
3846:   542       "actual": "AU",
3847:   543       "assertion": {
3848:   544         "after_action": 4.0,
3849:   545         "equals": "AU",
3850:   546         "path": "business.address.country"
3851:   547       },
3852:   548       "passed": true
3853:   549     },
3854:   550     {
3855:   551       "actual": "simulation",
3856:   552       "assertion": {
3857:   553         "after_action": 4.0,
3858:   554         "equals": "simulation",
3859:   555         "path": "source"
3860:   556       },
3861:   557       "passed": true
3862:   558     },
3863:   559     {
3864:   560       "actual": "not-assessed",
3865:   561       "assertion": {
3866:   562         "after_action": 4.0,
3867:   563         "equals": "not-assessed",
3868:   564         "path": "professionalEvidence"
3869:   565       },
3870:   566       "passed": true
3871:   567     }
3872:   568   ],
3873:   569   "run_file_sha256": "6a48f42e49ba37005e3b613f78d0b1a9d8e344d606cd0a2fbf79e36d43df3781",
3874:   570   "run_id": "l1-home-base",
3875:   571   "states": [
3876:   572     {
3877:   573       "business": null,
3878:   574       "consequence": null,
3879:   575       "history": [],
3880:   576       "homeBase": null,
3881:   577       "professionalEvidence": "not-assessed",
3882:   578       "progression": {
3883:   579         "completedScenarios": 0.0,
3884:   580         "reflections": 0.0
3885:   581       },
3886:   582       "revision": 0.0,
3887:   583       "role": "technician",
3888:   584       "scenarioVersion": "capacity-pressure-v1",
3889:   585       "schemaVersion": 1.0,
3890:   586       "source": "simulation",
3891:   587       "stage": "briefing",
3892:   588       "warehouse": {
3893:   589         "availableCapacity": 100.0,
3894:   590         "name": "Fictional training warehouse"
3895:   591       }
3896:   592     },
3897:   593     {
3898:   594       "business": {
3899:   595         "address": {
3900:   596           "country": "AU",
3901:   597           "line1": "12 Fictional Road",
3902:   598           "postcode": "4006",
3903:   599           "region": "QLD",
3904:   600           "suburb": "Fortitude Valley"
3905:   601         },
3906:   602         "currency": "AUD",
3907:   603         "name": "Fictional Restorers Pty Ltd",
3908:   604         "stats": {
3909:   605           "businessCredits": 0.0,
3910:   606           "capability": 0.0,
3911:   607           "industryContribution": 0.0,
3912:   608           "reputation": 0.0
3913:   609         },
3914:   610         "timeZone": "Australia/Brisbane"
3915:   611       },
3916:   612       "consequence": null,
3917:   613       "history": [
3918:   614         {
3919:   615           "address": {
3920:   616             "country": "AU",
3921:   617             "line1": "12 Fictional Road",
3922:   618             "postcode": "4006",
3923:   619             "region": "QLD",
3924:   620             "suburb": "Fortitude Valley"
3925:   621           },
3926:   622           "expectedRevision": 0.0,
3927:   623           "id": "l1-create",
3928:   624           "name": "Fictional Restorers Pty Ltd",
3929:   625           "type": "create-business"
3930:   626         }
3931:   627       ],
3932:   628       "homeBase": {
3933:   629         "areas": [
3934:   630           {
3935:   631             "id": "office",
3936:   632             "label": "Office"
3937:   633           },
3938:   634           {
3939:   635             "id": "dispatch",
3940:   636             "label": "Dispatch"
3941:   637           },
3942:   638           {
3943:   639             "id": "equipment-bay",
3944:   640             "label": "Equipment bay"
3945:   641           },
3946:   642           {
3947:   643             "id": "vehicle-area",
3948:   644             "label": "Vehicle area"
3949:   645           },
3950:   646           {
3951:   647             "id": "drying-storage",
3952:   648             "label": "Drying storage"
3953:   649           }
3954:   650         ]
3955:   651       },
3956:   652       "professionalEvidence": "not-assessed",
3957:   653       "progression": {
3958:   654         "completedScenarios": 0.0,
3959:   655         "reflections": 0.0
3960:   656       },
3961:   657       "revision": 1.0,
3962:   658       "role": "technician",
3963:   659       "scenarioVersion": "capacity-pressure-v1",
3964:   660       "schemaVersion": 1.0,
3965:   661       "source": "simulation",
3966:   662       "stage": "briefing",
3967:   663       "warehouse": {
3968:   664         "availableCapacity": 100.0,
3969:   665         "name": "Fictional training warehouse"
3970:   666       }
3971:   667     },
3972:   668     {
3973:   669       "business": {
3974:   670         "address": {
3975:   671           "country": "AU",
3976:   672           "line1": "12 Fictional Road",
3977:   673           "postcode": "4006",
3978:   674           "region": "QLD",
3979:   675           "suburb": "Fortitude Valley"
3980:   676         },
3981:   677         "currency": "AUD",
3982:   678         "name": "Fictional Restorers Pty Ltd",
3983:   679         "stats": {
3984:   680           "businessCredits": 0.0,
3985:   681           "capability": 0.0,
3986:   682           "industryContribution": 0.0,
3987:   683           "reputation": 0.0
3988:   684         },
3989:   685         "timeZone": "Australia/Brisbane"
3990:   686       },
3991:   687       "consequence": null,
3992:   688       "history": [
3993:   689         {
3994:   690           "address": {
3995:   691             "country": "AU",
3996:   692             "line1": "12 Fictional Road",
3997:   693             "postcode": "4006",
3998:   694             "region": "QLD",
3999:   695             "suburb": "Fortitude Valley"
4000:   696           },
4001:   697           "expectedRevision": 0.0,
4002:   698           "id": "l1-create",
4003:   699           "name": "Fictional Restorers Pty Ltd",
4004:   700           "type": "create-business"
4005:   701         }
4006:   702       ],
4007:   703       "homeBase": {
4008:   704         "areas": [
4009:   705           {
4010:   706             "id": "office",
4011:   707             "label": "Office"
4012:   708           },
4013:   709           {
4014:   710             "id": "dispatch",
4015:   711             "label": "Dispatch"
4016:   712           },
4017:   713           {
4018:   714             "id": "equipment-bay",
4019:   715             "label": "Equipment bay"
4020:   716           },
4021:   717           {
4022:   718             "id": "vehicle-area",
4023:   719             "label": "Vehicle area"
4024:   720           },
4025:   721           {
4026:   722             "id": "drying-storage",
4027:   723             "label": "Drying storage"
4028:   724           }
4029:   725         ]
4030:   726       },
4031:   727       "professionalEvidence": "not-assessed",
4032:   728       "progression": {
4033:   729         "completedScenarios": 0.0,
4034:   730         "reflections": 0.0
4035:   731       },
4036:   732       "revision": 1.0,
4037:   733       "role": "technician",
4038:   734       "scenarioVersion": "capacity-pressure-v1",
4039:   735       "schemaVersion": 1.0,
4040:   736       "source": "simulation",
4041:   737       "stage": "briefing",
4042:   738       "warehouse": {
4043:   739         "availableCapacity": 100.0,
4044:   740         "name": "Fictional training warehouse"
4045:   741       }
4046:   742     },
4047:   743     {
4048:   744       "business": {
4049:   745         "address": {
4050:   746           "country": "AU",
4051:   747           "line1": "12 Fictional Road",
4052:   748           "postcode": "4006",
4053:   749           "region": "QLD",
4054:   750           "suburb": "Fortitude Valley"
4055:   751         },
4056:   752         "currency": "AUD",
4057:   753         "name": "Fictional Restorers Pty Ltd",
4058:   754         "stats": {
4059:   755           "businessCredits": 0.0,
4060:   756           "capability": 0.0,
4061:   757           "industryContribution": 0.0,
4062:   758           "reputation": 0.0
4063:   759         },
4064:   760         "timeZone": "Australia/Brisbane"
4065:   761       },
4066:   762       "consequence": null,
4067:   763       "history": [
4068:   764         {
4069:   765           "address": {
4070:   766             "country": "AU",
4071:   767             "line1": "12 Fictional Road",
4072:   768             "postcode": "4006",
4073:   769             "region": "QLD",
4074:   770             "suburb": "Fortitude Valley"
4075:   771           },
4076:   772           "expectedRevision": 0.0,
4077:   773           "id": "l1-create",
4078:   774           "name": "Fictional Restorers Pty Ltd",
4079:   775           "type": "create-business"
4080:   776         }
4081:   777       ],
4082:   778       "homeBase": {
4083:   779         "areas": [
4084:   780           {
4085:   781             "id": "office",
4086:   782             "label": "Office"
4087:   783           },
4088:   784           {
4089:   785             "id": "dispatch",
4090:   786             "label": "Dispatch"
4091:   787           },
4092:   788           {
4093:   789             "id": "equipment-bay",
4094:   790             "label": "Equipment bay"
4095:   791           },
4096:   792           {
4097:   793             "id": "vehicle-area",
4098:   794             "label": "Vehicle area"
4099:   795           },
4100:   796           {
4101:   797             "id": "drying-storage",
4102:   798             "label": "Drying storage"
4103:   799           }
4104:   800         ]
4105:   801       },
4106:   802       "professionalEvidence": "not-assessed",
4107:   803       "progression": {
4108:   804         "completedScenarios": 0.0,
4109:   805         "reflections": 0.0
4110:   806       },
4111:   807       "revision": 1.0,
4112:   808       "role": "technician",
4113:   809       "scenarioVersion": "capacity-pressure-v1",
4114:   810       "schemaVersion": 1.0,
4115:   811       "source": "simulation",
4116:   812       "stage": "briefing",
4117:   813       "warehouse": {
4118:   814         "availableCapacity": 100.0,
4119:   815         "name": "Fictional training warehouse"
4120:   816       }
4121:   817     },
4122:   818     {
4123:   819       "business": {
4124:   820         "address": {
4125:   821           "country": "AU",
4126:   822           "line1": "12 Fictional Road",
4127:   823           "postcode": "4006",
4128:   824           "region": "QLD",
4129:   825           "suburb": "Fortitude Valley"
4130:   826         },
4131:   827         "currency": "AUD",
4132:   828         "name": "Fictional Restorers Pty Ltd",
4133:   829         "stats": {
4134:   830           "businessCredits": 0.0,
4135:   831           "capability": 0.0,
4136:   832           "industryContribution": 0.0,
4137:   833           "reputation": 0.0
4138:   834         },
4139:   835         "timeZone": "Australia/Brisbane"
4140:   836       },
4141:   837       "consequence": null,
4142:   838       "history": [
4143:   839         {
4144:   840           "address": {
4145:   841             "country": "AU",
4146:   842             "line1": "12 Fictional Road",
4147:   843             "postcode": "4006",
4148:   844             "region": "QLD",
4149:   845             "suburb": "Fortitude Valley"
4150:   846           },
4151:   847           "expectedRevision": 0.0,
4152:   848           "id": "l1-create",
4153:   849           "name": "Fictional Restorers Pty Ltd",
4154:   850           "type": "create-business"
4155:   851         }
4156:   852       ],
4157:   853       "homeBase": {
4158:   854         "areas": [
4159:   855           {
4160:   856             "id": "office",
4161:   857             "label": "Office"
4162:   858           },
4163:   859           {
4164:   860             "id": "dispatch",
4165:   861             "label": "Dispatch"
4166:   862           },
4167:   863           {
4168:   864             "id": "equipment-bay",
4169:   865             "label": "Equipment bay"
4170:   866           },
4171:   867           {
4172:   868             "id": "vehicle-area",
4173:   869             "label": "Vehicle area"
4174:   870           },
4175:   871           {
4176:   872             "id": "drying-storage",
4177:   873             "label": "Drying storage"
4178:   874           }
4179:   875         ]
4180:   876       },
4181:   877       "professionalEvidence": "not-assessed",
4182:   878       "progression": {
4183:   879         "completedScenarios": 0.0,
4184:   880         "reflections": 0.0
4185:   881       },
4186:   882       "revision": 1.0,
4187:   883       "role": "technician",
4188:   884       "scenarioVersion": "capacity-pressure-v1",
4189:   885       "schemaVersion": 1.0,
4190:   886       "source": "simulation",
4191:   887       "stage": "briefing",
4192:   888       "warehouse": {
4193:   889         "availableCapacity": 100.0,
4194:   890         "name": "Fictional training warehouse"
4195:   891       }
4196:   892     }
4197:   893   ]
4198:   894 }
4199: FILE: receipts/R1/l1-home-base.service-evidence.json
4200:     1 {"ok":true,"events":[{"id":"l1-create","expectedRevision":0,"type":"create-business","name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"}}],"audit":[],"attempts":[{"seq":1,"kind":"control","actor":null,"input":"briefing","control":"goto","outcome":"accepted","code":null,"reason":null,"status":200,"state":{"schemaVersion":1,"scenarioVersion":"capacity-pressure-v1","source":"simulation","role":"technician","stage":"briefing","revision":0,"warehouse":{"name":"Fictional training warehouse","availableCapacity":100},"consequence":null,"progression":{"reflections":0,"completedScenarios":0},"professionalEvidence":"not-assessed","business":null,"homeBase":null,"history":[]}},{"seq":2,"kind":"command","actor":"local-test-identity","input":{"address":{"country":"AU","line1":"12 Fictional Road","postcode":"4006","region":"QLD","suburb":"Fortitude Valley"},"expectedRevision":0,"id":"l1-create","name":"Fictional Restorers Pty Ltd","type":"create-business"},"control":null,"outcome":"accepted","code":null,"reason":null,"status":200,"state":{"schemaVersion":1,"scenarioVersion":"capacity-pressure-v1","source":"simulation","role":"technician","stage":"briefing","revision":1,"warehouse":{"name":"Fictional training warehouse","availableCapacity":100},"consequence":null,"progression":{"reflections":0,"completedScenarios":0},"professionalEvidence":"not-assessed","business":{"name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"},"currency":"AUD","timeZone":"Australia/Brisbane","stats":{"reputation":0,"businessCredits":0,"capability":0,"industryContribution":0}},"homeBase":{"areas":[{"id":"office","label":"Office"},{"id":"dispatch","label":"Dispatch"},{"id":"equipment-bay","label":"Equipment bay"},{"id":"vehicle-area","label":"Vehicle area"},{"id":"drying-storage","label":"Drying storage"}]},"history":[{"id":"l1-create","expectedRevision":0,"type":"create-business","name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"}}]}},{"seq":3,"kind":"command","actor":"local-test-identity","input":{"address":{"country":"US","line1":"1 Example Street","postcode":"97477","region":"OR","suburb":"Springfield"},"expectedRevision":1,"id":"l1-abroad","name":"Offshore Restorers","type":"create-business"},"control":null,"outcome":"rejected","code":"invalid-address","reason":"country-outside-au-nz","status":400,"state":{"schemaVersion":1,"scenarioVersion":"capacity-pressure-v1","source":"simulation","role":"technician","stage":"briefing","revision":1,"warehouse":{"name":"Fictional training warehouse","availableCapacity":100},"consequence":null,"progression":{"reflections":0,"completedScenarios":0},"professionalEvidence":"not-assessed","business":{"name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"},"currency":"AUD","timeZone":"Australia/Brisbane","stats":{"reputation":0,"businessCredits":0,"capability":0,"industryContribution":0}},"homeBase":{"areas":[{"id":"office","label":"Office"},{"id":"dispatch","label":"Dispatch"},{"id":"equipment-bay","label":"Equipment bay"},{"id":"vehicle-area","label":"Vehicle area"},{"id":"drying-storage","label":"Drying storage"}]},"history":[{"id":"l1-create","expectedRevision":0,"type":"create-business","name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"}}]}},{"seq":4,"kind":"command","actor":"local-test-identity","input":{"address":{"country":"AU","line1":"3 Fictional Lane","region":"QLD","suburb":"Newmarket"},"expectedRevision":1,"id":"l1-missing","name":"Incomplete Restorers","type":"create-business"},"control":null,"outcome":"rejected","code":"invalid-command","reason":null,"status":400,"state":{"schemaVersion":1,"scenarioVersion":"capacity-pressure-v1","source":"simulation","role":"technician","stage":"briefing","revision":1,"warehouse":{"name":"Fictional training warehouse","availableCapacity":100},"consequence":null,"progression":{"reflections":0,"completedScenarios":0},"professionalEvidence":"not-assessed","business":{"name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"},"currency":"AUD","timeZone":"Australia/Brisbane","stats":{"reputation":0,"businessCredits":0,"capability":0,"industryContribution":0}},"homeBase":{"areas":[{"id":"office","label":"Office"},{"id":"dispatch","label":"Dispatch"},{"id":"equipment-bay","label":"Equipment bay"},{"id":"vehicle-area","label":"Vehicle area"},{"id":"drying-storage","label":"Drying storage"}]},"history":[{"id":"l1-create","expectedRevision":0,"type":"create-business","name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"}}]}},{"seq":5,"kind":"command","actor":"local-test-identity","input":{"address":{"country":"NZ","line1":"9 Fictional Street","postcode":"1011","region":"Auckland","suburb":"Ponsonby"},"expectedRevision":1,"id":"l1-second","name":"Second Restorers","type":"create-business"},"control":null,"outcome":"rejected","code":"invalid-stage","reason":null,"status":409,"state":{"schemaVersion":1,"scenarioVersion":"capacity-pressure-v1","source":"simulation","role":"technician","stage":"briefing","revision":1,"warehouse":{"name":"Fictional training warehouse","availableCapacity":100},"consequence":null,"progression":{"reflections":0,"completedScenarios":0},"professionalEvidence":"not-assessed","business":{"name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"},"currency":"AUD","timeZone":"Australia/Brisbane","stats":{"reputation":0,"businessCredits":0,"capability":0,"industryContribution":0}},"homeBase":{"areas":[{"id":"office","label":"Office"},{"id":"dispatch","label":"Dispatch"},{"id":"equipment-bay","label":"Equipment bay"},{"id":"vehicle-area","label":"Vehicle area"},{"id":"drying-storage","label":"Drying storage"}]},"history":[{"id":"l1-create","expectedRevision":0,"type":"create-business","name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"}}]}}],"state":{"schemaVersion":1,"scenarioVersion":"capacity-pressure-v1","source":"simulation","role":"technician","stage":"briefing","revision":1,"warehouse":{"name":"Fictional training warehouse","availableCapacity":100},"consequence":null,"progression":{"reflections":0,"completedScenarios":0},"professionalEvidence":"not-assessed","business":{"name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"},"currency":"AUD","timeZone":"Australia/Brisbane","stats":{"reputation":0,"businessCredits":0,"capability":0,"industryContribution":0}},"homeBase":{"areas":[{"id":"office","label":"Office"},{"id":"dispatch","label":"Dispatch"},{"id":"equipment-bay","label":"Equipment bay"},{"id":"vehicle-area","label":"Vehicle area"},{"id":"drying-storage","label":"Drying storage"}]},"history":[{"id":"l1-create","expectedRevision":0,"type":"create-business","name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"}}]}}
4201: 
4202:  succeeded in 971ms:
4203: WARNING: The path :NUL is a reserved Windows system pipe, so it can't be used for creating files.
4204:    at: open_internal (drivers/windows/file_access_windows.cpp:105)
4205: ERROR: Failed to open log file for writing: NUL
4206:    at: rotate_file (core/io/logger.cpp:169)
4207: Godot Engine v4.7.2.stable.official.ed1daf0bf - https://godotengine.org
4208: 
4209: FAIL: <control: flat colour background>: background is not a sky
4210: control flat colour background: caught
4211: FAIL: <control: procedural sky instead of physical>: sky is not drawn by a PhysicalSkyMaterial
4212: control procedural sky instead of physical: caught
4213: FAIL: <control: flat ambient colour>: ambient light does not come from the sky
4214: control flat ambient colour: caught
4215: FAIL: <control: reflections off>: reflections do not come from the sky
4216: control reflections off: caught
4217: FAIL: <control: linear tone map>: tone map is not filmic
4218: control linear tone map: caught
4219: FAIL: <control: SSAO off>: SSAO is off
4220: control SSAO off: caught
4221: FAIL: <control: SDFGI off>: SDFGI is off
4222: control SDFGI off: caught
4223: FAIL: <control: glow off>: glow is off
4224: control glow off: caught
4225: FAIL: <control: fog off>: fog is off
4226: control fog off: caught
4227: FAIL: <control: fog thick enough to hide the yard>: fog density 0.0500 is not in (0, 0.01]
4228: control fog thick enough to hide the yard: caught
4229: FAIL: <control: sun shadows off>: sun casts no shadows
4230: control sun shadows off: caught
4231: FAIL: <control: hard-edged sun shadows>: sun shadows have a hard edge (angular distance 0)
4232: control hard-edged sun shadows: caught
4233: LOOK AUDIT: PASS
4234: ERROR: Failed to read the root certificate store.
4235:    at: get_system_ca_certificates (platform/windows/os_windows.cpp:2582)
4236: 
4237: codex
4238: The look audit passed and caught all twelve controls for their named reasons. The frames retain the L1 labels and HUD, with stronger shadows and more visible equipment faces. The benchmark fell from 144.9 to 104.6 fps average, still above the stated thresholds. I�?Tm checking the remaining limits in the evidence and audit coverage.
4239: exec
4240: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$reviewPaths=@('"'tools/run_level.py','client/debug/run_executor.gd'); foreach("'$reviewPath in $reviewPaths){ Write-Output "FILE: $reviewPath"; $reviewLine=0; Get-Content -LiteralPath $reviewPath | ForEach-Object { $reviewLine++; '"'{0,5} {1}' -f "'$reviewLine, $_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
4241:  succeeded in 457ms:
4242: FILE: tools/run_level.py
4243:     1 """Filmed level run (L1 onward): one scripted run against the ISOLATED TEST service, recorded with Godot's Movie Maker.
4244:     2 
4245:     3 Unlike tools/run_harness.py (headless, Phase 4), the client runs in a window so the film and the checkpoint frames exist:
4246:     4   <out>/run.avi                         Movie Maker recording of the whole run (record-keeping only; never a performance measure)
4247:     5   <out>/checkpoints/<name>.png          the frame at each checkpoint, after the camera moved to the checkpoint's view
4248:     6   <out>/<run>.record.json               the client's completion record (now with a "display" snapshot per checkpoint)
4249:     7   <out>/<run>.service-evidence.json     the service's own attempt log, fetched by this tool
4250:     8   <out>/level-run.json                  the verdict and every reason
4251:     9 
4252:    10 ACCEPTED requires all of: check_completion accepts the record against the service attempt log (as in Phase 4); run.avi
4253:    11 exists and declares at least MIN_FRAMES frames; every checkpoint PNG exists at the run resolution and is not blank; and at
4254:    12 every checkpoint what the scene DISPLAYED equals what the SERVICE held (L1 RUL-1): the display snapshot is compared, field
4255:    13 for field, with the recorded state after that checkpoint's action, which check_completion has already bound to the
4256:    14 service's attempt log. Controls then prove each new check can fail: a display snapshot with a value the service never held,
4257:    15 a missing frame, a blank frame, a film with no frames. Each must be rejected for its own reason.
4258:    16 
4259:    17 Usage: python tools/run_level.py client/harness/runs/l1-home-base.json [--service-dir D:\\ug-wt-rw-service] [--out receipts/L1]
4260:    18 exit 0 = ACCEPTED and every control behaved, 1 = otherwise
4261:    19 """
4262:    20 import argparse
4263:    21 import copy
4264:    22 import hashlib
4265:    23 import json
4266:    24 import os
4267:    25 import shutil
4268:    26 import struct
4269:    27 import subprocess
4270:    28 import sys
4271:    29 
4272:    30 import zlib
4273:    31 
4274:    32 ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
4275:    33 sys.path.insert(0, os.path.join(ROOT, "tools"))
4276:    34 import check_completion  # noqa: E402
4277:    35 import run_harness as rh  # noqa: E402
4278:    36 
4279:    37 WIDTH, HEIGHT, FPS = 1920, 1080, 30
4280:    38 # A filmed L1 run takes about 20 s (55 s inside the done gate). Three runs stalled on 11-12 Oct without a cause found;
4281:    39 # a short cap turns a stall into a fast failure, and the client's RUN STEP lines show where it stopped.
4282:    40 CLIENT_TIMEOUT_S = 180
4283:    41 MIN_FRAMES = 60           # two seconds of film at FPS
4284:    42 MIN_COLOURS = 200         # a rendered home base has far more; a blank or single-colour frame has one
4285:    43 NONE = "-"
4286:    44 NAV = ["Home Base", "Missions", "Training", "Business", "Community", "Opportunities"]
4287:    45 STATS = {"reputation": "Reputation", "businessCredits": "Business Credits", "capability": "Capability", "industryContribution": "Industry Contribution"}
4288:    46 AREAS = ["office", "dispatch", "equipment-bay", "vehicle-area", "drying-storage"]
4289:    47 
4290:    48 
4291:    49 def run_client_filmed(run_file, record, service_url, out):
4292:    50     cp_dir = os.path.join(out, "checkpoints")
4293:    51     shutil.rmtree(cp_dir, ignore_errors=True)
4294:    52     os.makedirs(cp_dir)
4295:    53     avi = os.path.join(out, "run.avi")
4296:    54     if os.path.exists(avi):
4297:    55         os.remove(avi)
4298:    56     args = [rh.GODOT, "--path", rh.CLIENT, "--write-movie", avi, "--fixed-fps", str(FPS), "--resolution", f"{WIDTH}x{HEIGHT}", "--",
4299:    57             f"--rw-run={run_file}", f"--rw-record={record}", f"--rw-test-service={service_url}", f"--rw-service={service_url}",
4300:    58             f"--rw-checkpoints={cp_dir}"]
4301:    59     proc = subprocess.Popen(args, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
4302:    60     try:
4303:    61         out, _ = proc.communicate(timeout=CLIENT_TIMEOUT_S)
4304:    62     except subprocess.TimeoutExpired:
4305:    63         # The WinGet shim starts the engine as a child; killing only the shim leaves the engine filming (11 Oct).
4306:    64         subprocess.run(["taskkill", "/PID", str(proc.pid), "/T", "/F"], capture_output=True)
4307:    65         out, _ = proc.communicate()
4308:    66         out = (out or "") + f"\nclient timed out after {CLIENT_TIMEOUT_S} s; process tree stopped"
4309:    67     return subprocess.CompletedProcess(args, proc.returncode, out, ""), avi, cp_dir
4310:    68 
4311:    69 
4312:    70 def avi_frames(path):
4313:    71     """(declared, present): dwTotalFrames from the AVI main header and the video frame chunks actually present in the
4314:    72     movi list. None if the file is not an AVI with a main header. A header alone proves nothing: a film cut after its
4315:    73     header still declares every frame, so the chunks are counted. Whether each chunk is a picture is film_decode's job."""
4316:    74     try:
4317:    75         with open(path, "rb") as f:
4318:    76             data = f.read()
4319:    77     except OSError:
4320:    78         return None
4321:    79     if len(data) < 12 or data[:4] != b"RIFF" or data[8:12] != b"AVI ":
4322:    80         return None
4323:    81     declared, present, pos = None, 0, 12
4324:    82     while pos + 8 <= len(data):
4325:    83         tag, size = data[pos:pos + 4], struct.unpack("<I", data[pos + 4:pos + 8])[0]
4326:    84         if tag == b"LIST":
4327:    85             kind = data[pos + 8:pos + 12]
4328:    86             if kind == b"hdrl" and data[pos + 12:pos + 16] == b"avih":
4329:    87                 declared = struct.unpack("<I", data[pos + 36:pos + 40])[0]
4330:    88             if kind == b"movi":
4331:    89                 inner = pos + 12
4332:    90                 end = min(pos + 8 + size, len(data))
4333:    91                 while inner + 8 <= end:
4334:    92                     sub, sub_size = data[inner:inner + 4], struct.unpack("<I", data[inner + 4:inner + 8])[0]
4335:    93                     if sub[2:4] in (b"dc", b"db") and inner + 8 + sub_size <= len(data):
4336:    94                         present += 1
4337:    95                     inner += 8 + sub_size + (sub_size & 1)
4338:    96         pos += 8 + size + (size & 1)
4339:    97     return None if declared is None else (declared, present)
4340:    98 
4341:    99 
4342:   100 def film_decode(path):
4343:   101     """(decoded, first_bad): how many video frame chunks of the AVI Godot's own JPEG decoder opens as a WIDTH x HEIGHT
4344:   102     picture, and the first failure. client/harness/film_decode.gd does the decoding (review L1 round 4, finding 1: a
4345:   103     structure walk accepted frames no decoder can open; the gate's Python has no image library, Godot is already the
4346:   104     toolchain). Fails closed: if Godot cannot run, nothing counts as decoded."""
4347:   105     try:
4348:   106         r = subprocess.run([rh.GODOT, "--headless", "--path", rh.CLIENT, "--script", "res://harness/film_decode.gd", "--",
4349:   107                             os.path.abspath(path), str(WIDTH), str(HEIGHT)], capture_output=True, text=True, timeout=300)
4350:   108     except (OSError, subprocess.TimeoutExpired) as e:
4351:   109         return 0, f"film decoder did not run: {type(e).__name__}"
4352:   110     for line in r.stdout.splitlines():
4353:   111         if line.startswith("{"):
4354:   112             out = json.loads(line)
4355:   113             bad = out.get("first_bad")
4356:   114             return int(out.get("decoded", 0)), (f"frame {bad['index']} {bad['reason']}" if bad else None)
4357:   115     return 0, f"film decoder printed no result (exit {r.returncode})"
4358:   116 
4359:   117 
4360:   118 PNG_SIG = b"\x89PNG\r\n\x1a\n"
4361:   119 PNG_CHANNELS = {0: 1, 2: 3, 3: 1, 4: 2, 6: 4}  # colour type -> samples per pixel
4362:   120 
4363:   121 
4364:   122 def png_read(path):
4365:   123     """(width, height, distinct colour count capped at MIN_COLOURS + 1) of an 8-bit non-interlaced PNG, read with the
4366:   124     standard library only (the done gate runs this file without the user's site-packages, so no Pillow). Raises ValueError
4367:   125     on anything that is not such a PNG. Counting stops as soon as more than MIN_COLOURS colours are seen."""
4368:   126     with open(path, "rb") as f:
4369:   127         data = f.read()
4370:   128     if data[:8] != PNG_SIG:
4371:   129         raise ValueError("not a PNG")
4372:   130     pos, width, height, depth, ctype, interlace, idat = 8, 0, 0, 0, 0, 0, []
4373:   131     while pos + 8 <= len(data):
4374:   132         length, kind = struct.unpack(">I4s", data[pos:pos + 8])
4375:   133         body = data[pos + 8:pos + 8 + length]
4376:   134         if kind == b"IHDR":
4377:   135             width, height, depth, ctype, _, _, interlace = struct.unpack(">IIBBBBB", body)
4378:   136         elif kind == b"IDAT":
4379:   137             idat.append(body)
4380:   138         elif kind == b"IEND":
4381:   139             break
4382:   140         pos += 12 + length
4383:   141     if depth != 8 or ctype not in PNG_CHANNELS or interlace != 0:
4384:   142         raise ValueError(f"unsupported PNG (bit depth {depth}, colour type {ctype}, interlace {interlace})")
4385:   143     bpp = PNG_CHANNELS[ctype]
4386:   144     stride = width * bpp
4387:   145     raw = zlib.decompress(b"".join(idat))
4388:   146     if len(raw) != (stride + 1) * height:
4389:   147         raise ValueError("PNG image data is truncated")
4390:   148     prev = bytearray(stride)
4391:   149     colours = set()
4392:   150     for y in range(height):
4393:   151         start = y * (stride + 1)
4394:   152         ftype = raw[start]
4395:   153         cur = bytearray(raw[start + 1:start + 1 + stride])
4396:   154         if ftype == 1:
4397:   155             for i in range(bpp, stride):
4398:   156                 cur[i] = (cur[i] + cur[i - bpp]) & 0xFF
4399:   157         elif ftype == 2:
4400:   158             for i in range(stride):
4401:   159                 cur[i] = (cur[i] + prev[i]) & 0xFF
4402:   160         elif ftype == 3:
4403:   161             for i in range(stride):
4404:   162                 cur[i] = (cur[i] + ((cur[i - bpp] if i >= bpp else 0) + prev[i]) // 2) & 0xFF
4405:   163         elif ftype == 4:
4406:   164             for i in range(stride):
4407:   165                 a = cur[i - bpp] if i >= bpp else 0
4408:   166                 b = prev[i]
4409:   167                 c = prev[i - bpp] if i >= bpp else 0
4410:   168                 pa, pb, pc = abs(b - c), abs(a - c), abs(a + b - 2 * c)
4411:   169                 pred = a if pa <= pb and pa <= pc else (b if pb <= pc else c)
4412:   170                 cur[i] = (cur[i] + pred) & 0xFF
4413:   171         elif ftype != 0:
4414:   172             raise ValueError(f"PNG row {y} has unknown filter type {ftype}")
4415:   173         if len(colours) <= MIN_COLOURS:
4416:   174             colours.update(bytes(cur[i:i + bpp]) for i in range(0, stride, bpp))
4417:   175         prev = cur
4418:   176     return width, height, len(colours)
4419:   177 
4420:   178 
4421:   179 def png_write_solid(path, width, height, rgb):
4422:   180     """Writes a single-colour 8-bit RGB PNG (used by the controls; replaces Pillow's Image.new)."""
4423:   181     def chunk(kind, body):
4424:   182         return struct.pack(">I", len(body)) + kind + body + struct.pack(">I", zlib.crc32(kind + body) & 0xFFFFFFFF)
4425:   183     row = b"\x00" + bytes(rgb) * width
4426:   184     png = PNG_SIG + chunk(b"IHDR", struct.pack(">IIBBBBB", width, height, 8, 2, 0, 0, 0))
4427:   185     png += chunk(b"IDAT", zlib.compress(row * height)) + chunk(b"IEND", b"")
4428:   186     with open(path, "wb") as f:
4429:   187         f.write(png)
4430:   188 
4431:   189 
4432:   190 def png_check(path):
4433:   191     """None if the frame is a real rendered frame at the run resolution; otherwise the reason."""
4434:   192     if not os.path.isfile(path):
4435:   193         return f"frame missing: {os.path.basename(path)}"
4436:   194     try:
4437:   195         width, height, colours = png_read(path)
4438:   196     except (OSError, ValueError, zlib.error, struct.error) as e:
4439:   197         return f"frame unreadable: {os.path.basename(path)} ({e})"
4440:   198     if (width, height) != (WIDTH, HEIGHT):
4441:   199         return f"frame {os.path.basename(path)} is {width}x{height}, expected {WIDTH}x{HEIGHT}"
4442:   200     if colours <= MIN_COLOURS:
4443:   201         return f"frame {os.path.basename(path)} is blank: {colours} distinct colours, a rendered frame has more than {MIN_COLOURS}"
4444:   202     return None
4445:   203 
4446:   204 
4447:   205 def expected_display(state):
4448:   206     """What the HUD and area labels must show for a service state: every value from the state, NONE where the state holds none."""
4449:   207     business = state.get("business") if isinstance(state.get("business"), dict) else None
4450:   208     stats = {label: (str(int(business["stats"][key])) if business and isinstance(business.get("stats"), dict) and key in business["stats"] else NONE)
4451:   209              for key, label in STATS.items()}
4452:   210     a = business.get("address") if business and isinstance(business.get("address"), dict) else None
4453:   211     labels = {}
4454:   212     areas = state.get("homeBase", {}).get("areas", []) if isinstance(state.get("homeBase"), dict) else []
4455:   213     for area_id in AREAS:
4456:   214         labels[area_id] = next((str(x.get("label", "")) for x in areas if isinstance(x, dict) and x.get("id") == area_id), "")
4457:   215     return {
4458:   216         "nav": NAV,
4459:   217         "stats": stats,
4460:   218         "business_name": str(business["name"]) if business else NONE,
4461:   219         "address": f"{a['line1']}, {a['suburb']} {a['region']} {a['postcode']}, {a['country']}" if a else NONE,
4462:   220         "currency": str(business["currency"]) if business else NONE,
4463:   221         "time_zone": str(business["timeZone"]) if business else NONE,
4464:   222         "stage": str(state.get("stage", NONE)),
4465:   223         "revision": str(int(state["revision"])) if "revision" in state else NONE,
4466:   224         "area_labels": labels,
4467:   225     }
4468:   226 
4469:   227 
4470:   228 def check_display(spec, rec):
4471:   229     """RUL-1: at every checkpoint the display equals the service state after that checkpoint's action."""
4472:   230     problems = []
4473:   231     display = rec.get("display")
4474:   232     if not isinstance(display, dict):
4475:   233         return ["record has no display snapshots"]
4476:   234     for cp in spec.get("checkpoints", []):
4477:   235         name = str(cp.get("name", ""))
4478:   236         after = int(cp.get("after_action", 0))
4479:   237         if name not in display:
4480:   238             problems.append(f"checkpoint {name}: no display snapshot")
4481:   239             continue
4482:   240         want = expected_display(rec["states"][after])
4483:   241         got = display[name]
4484:   242         for key in want:
4485:   243             if check_completion._norm(got.get(key)) != check_completion._norm(want[key]):
4486:   244                 problems.append(f"checkpoint {name}: display {key} = {json.dumps(got.get(key))}, service holds {json.dumps(want[key])}")
4487:   245         for key in got:
4488:   246             if key not in want:
4489:   247                 problems.append(f"checkpoint {name}: display shows {key}, which the service does not hold")
4490:   248     return problems
4491:   249 
4492:   250 
4493:   251 def check_film(spec, avi, cp_dir):
4494:   252     problems = []
4495:   253     frames = avi_frames(avi) if os.path.isfile(avi) else None
4496:   254     if frames is None:
4497:   255         problems.append("run.avi missing or not an AVI with a main header")
4498:   256     elif frames[0] < MIN_FRAMES:
4499:   257         problems.append(f"run.avi declares {frames[0]} frames, fewer than {MIN_FRAMES}")
4500:   258     elif frames[1] != frames[0]:
4501:   259         problems.append(f"run.avi declares {frames[0]} frames but holds {frames[1]} frame chunks")
4502:   260     else:
4503:   261         decoded, bad = film_decode(avi)
4504:   262         if decoded != frames[1]:
4505:   263             problems.append(f"run.avi holds {frames[1]} frame chunks but only {decoded} decode as a {WIDTH}x{HEIGHT} JPEG picture"
4506:   264                             f" ({bad})")
4507:   265     for cp in spec.get("checkpoints", []):
4508:   266         problem = png_check(os.path.join(cp_dir, f"{cp.get('name', '')}.png"))
4509:   267         if problem:
4510:   268             problems.append(problem)
4511:   269     return problems
4512:   270 
4513:   271 
4514:   272 def controls(spec, rec, avi, cp_dir, tmp):
4515:   273     """Each control plants one defect and must be rejected for that reason. Returns [(label, behaved)]."""
4516:   274     out = []
4517:   275     forged = copy.deepcopy(rec)
4518:   276     first = str(spec["checkpoints"][0]["name"])
4519:   277     forged["display"][first]["business_name"] = "A Name The Service Never Held"
4520:   278     out.append(("display shows a business name the service never held", any("business_name" in p for p in check_display(spec, forged))))
4521:   279     forged = copy.deepcopy(rec)
4522:   280     forged["display"][first]["stats"]["Reputation"] = "50"
4523:   281     out.append(("display shows a stat value the service never held", any("stats" in p for p in check_display(spec, forged))))
4524:   282     forged = copy.deepcopy(rec)
4525:   283     forged["display"][first]["bonus"] = "99"
4526:   284     out.append(("display shows a field the service does not hold", any("does not hold" in p for p in check_display(spec, forged))))
4527:   285     forged = copy.deepcopy(rec)
4528:   286     del forged["display"][first]
4529:   287     out.append(("checkpoint without a display snapshot", any("no display snapshot" in p for p in check_display(spec, forged))))
4530:   288 
4531:   289     ctl = os.path.join(tmp, "checkpoints")
4532:   290     shutil.copytree(cp_dir, ctl)
4533:   291     os.remove(os.path.join(ctl, f"{first}.png"))
4534:   292     out.append(("missing checkpoint frame", any("frame missing" in p for p in check_film(spec, avi, ctl))))
4535:   293     png_write_solid(os.path.join(ctl, f"{first}.png"), WIDTH, HEIGHT, (40, 40, 40))
4536:   294     out.append(("blank checkpoint frame", any("is blank" in p for p in check_film(spec, avi, ctl))))
4537:   295     png_write_solid(os.path.join(ctl, f"{first}.png"), WIDTH // 2, HEIGHT // 2, (40, 40, 40))
4538:   296     out.append(("checkpoint frame at the wrong resolution", any("expected 1920x1080" in p for p in check_film(spec, avi, ctl))))
4539:   297     truncated = os.path.join(tmp, "run.avi")
4540:   298     with open(avi, "rb") as src, open(truncated, "wb") as dst:
4541:   299         dst.write(src.read(8192))
4542:   300     out.append(("film truncated to its header", any("run.avi" in p for p in check_film(spec, truncated, cp_dir))))
4543:   301     with open(truncated, "wb") as dst:
4544:   302         dst.write(b"not a film")
4545:   303     out.append(("film that is not an AVI", any("run.avi" in p for p in check_film(spec, truncated, cp_dir))))
4546:   304     # Declared frames with empty payloads (review L1 round 1, note 11): a complete-looking AVI that holds no images.
4547:   305     movi = b"".join(b"00dc" + struct.pack("<I", 0) for _ in range(MIN_FRAMES))
4548:   306     hdrl = b"avih" + struct.pack("<I", 56) + struct.pack("<IIIIII", 33333, 0, 0, 0, MIN_FRAMES, 0) + bytes(32)
4549:   307     body = b"AVI " + b"LIST" + struct.pack("<I", 4 + len(hdrl)) + b"hdrl" + hdrl + b"LIST" + struct.pack("<I", 4 + len(movi)) + b"movi" + movi
4550:   308     with open(truncated, "wb") as dst:
4551:   309         dst.write(b"RIFF" + struct.pack("<I", len(body)) + body)
4552:   310     out.append(("film whose frame chunks hold no images", any("JPEG" in p for p in check_film(spec, truncated, cp_dir))))
4553:   311     # Bare JPEG markers with nothing between them (review L1 round 2, note 9).
4554:   312     bare = b"\xff\xd8\xff\xd9"
4555:   313     movi = b"".join(b"00dc" + struct.pack("<I", len(bare)) + bare for _ in range(MIN_FRAMES))
4556:   314     body = b"AVI " + b"LIST" + struct.pack("<I", 4 + len(hdrl)) + b"hdrl" + hdrl + b"LIST" + struct.pack("<I", 4 + len(movi)) + b"movi" + movi
4557:   315     with open(truncated, "wb") as dst:
4558:   316         dst.write(b"RIFF" + struct.pack("<I", len(body)) + body)
4559:   317     out.append(("film whose frame chunks hold bare JPEG markers", any("JPEG" in p for p in check_film(spec, truncated, cp_dir))))
4560:   318     # The markers the old check looked for, with padding between them and no segment structure (round 3, note 12).
4561:   319     padded = b"\xff\xd8\xff\xc0" + bytes(600) + b"\xff\xda" + bytes(600) + b"\xff\xd9"
4562:   320     movi = b"".join(b"00dc" + struct.pack("<I", len(padded)) + padded for _ in range(MIN_FRAMES))
4563:   321     body = b"AVI " + b"LIST" + struct.pack("<I", 4 + len(hdrl)) + b"hdrl" + hdrl + b"LIST" + struct.pack("<I", 4 + len(movi)) + b"movi" + movi
4564:   322     with open(truncated, "wb") as dst:
4565:   323         dst.write(b"RIFF" + struct.pack("<I", len(body)) + body)
4566:   324     out.append(("film whose frames hold JPEG markers around padding", any("JPEG" in p for p in check_film(spec, truncated, cp_dir))))
4567:   325     # Segments that chain but hold nothing: empty tables, a size-only frame header, padding for a scan (round 4, finding 1).
4568:   326     hollow = (b"\xff\xd8\xff\xdb\x00\x02\xff\xc4\x00\x02\xff\xc0\x00\x07\x08" + struct.pack(">HH", HEIGHT, WIDTH)
4569:   327               + b"\xff\xda\x00\x02" + bytes([0x55] * 1100) + b"\xff\xd9")
4570:   328     write_film(truncated, hdrl, hollow)
4571:   329     out.append(("film whose frames are hollow JPEG segments", any("JPEG" in p for p in check_film(spec, truncated, cp_dir))))
4572:   330     # A JPEG that decodes, at half the run resolution.
4573:   331     write_film(truncated, hdrl, fake_jpeg(WIDTH // 2, HEIGHT // 2))
4574:   332     out.append(("film whose frames are JPEGs at half the run resolution", any("JPEG" in p for p in check_film(spec, truncated, cp_dir))))
4575:   333     # A JPEG that decodes at the run resolution but whose scan is padding: no picture.
4576:   334     write_film(truncated, hdrl, fake_jpeg(WIDTH, HEIGHT))
4577:   335     out.append(("film whose frames decode but show no picture", any("JPEG" in p for p in check_film(spec, truncated, cp_dir))))
4578:   336     return out
4579:   337 
4580:   338 
4581:   339 def write_film(path, hdrl, payload):
4582:   340     """An AVI of MIN_FRAMES copies of one frame payload; odd chunks are padded (RIFF rule)."""
4583:   341     movi = b"".join(b"00dc" + struct.pack("<I", len(payload)) + payload + bytes(len(payload) & 1) for _ in range(MIN_FRAMES))
4584:   342     body = b"AVI " + b"LIST" + struct.pack("<I", 4 + len(hdrl)) + b"hdrl" + hdrl + b"LIST" + struct.pack("<I", 4 + len(movi)) + b"movi" + movi
4585:   343     with open(path, "wb") as dst:
4586:   344         dst.write(b"RIFF" + struct.pack("<I", len(body)) + body)
4587:   345 
4588:   346 
4589:   347 def fake_jpeg(width, height):
4590:   348     """A baseline JPEG (tables, frame header, one scan of 1,100 padding bytes) that Godot decodes to a near-flat image; it
4591:   349     shows the decoder check fails on size, and on content when the size is right."""
4592:   350     dqt = b"\xff\xdb" + struct.pack(">H", 67) + b"\x00" + bytes([16] * 64)
4593:   351     dht = b"\xff\xc4" + struct.pack(">H", 19) + b"\x00" + bytes(16)
4594:   352     sof = b"\xff\xc0" + struct.pack(">HBHHB", 11, 8, height, width, 1) + b"\x01\x11\x00"
4595:   353     sos = b"\xff\xda" + struct.pack(">HB", 8, 1) + b"\x01\x00\x00\x3f\x00"
4596:   354     return b"\xff\xd8" + dqt + dht + sof + sos + bytes([0x55] * 1100) + b"\xff\xd9"
4597:   355 
4598:   356 
4599:   357 def main():
4600:   358     ap = argparse.ArgumentParser()
4601:   359     ap.add_argument("--service-dir", default=r"D:\ug-wt-rw-service")
4602:   360     ap.add_argument("--out", default=os.path.join(ROOT, "receipts", "L1"))
4603:   361     ap.add_argument("run")
4604:   362     a = ap.parse_args()
4605:   363     a.out = os.path.abspath(os.path.expandvars(a.out))
4606:   364     os.makedirs(a.out, exist_ok=True)
4607:   365     run_file = os.path.abspath(a.run)
4608:   366     name = os.path.splitext(os.path.basename(run_file))[0]
4609:   367     with open(run_file, encoding="utf-8") as f:
4610:   368         spec = json.load(f)
4611:   369     summary = {"client_commit": rh.git_head(ROOT), "client_tree_clean": rh.tree_clean(ROOT),
4612:   370                "service_commit": rh.git_head(a.service_dir), "service_tree_clean": rh.tree_clean(a.service_dir), "run": name,
4613:   371                "film": {"fps": FPS, "resolution": f"{WIDTH}x{HEIGHT}", "note": "Movie Maker recording; record-keeping only, never a performance measure"}}
4614:   372 
4615:   373     proc, url = rh.start_service(a.service_dir, "test", 8788)
4616:   374     try:
4617:   375         record = os.path.join(a.out, f"{name}.record.json")
4618:   376         if os.path.exists(record):
4619:   377             os.remove(record)
4620:   378         attempts_before = len(json.loads(rh.fetch_evidence(url))["attempts"])
4621:   379         r, avi, cp_dir = run_client_filmed(run_file, record, url, a.out)
4622:   380         evidence = os.path.join(a.out, f"{name}.service-evidence.json")
4623:   381         with open(evidence, "wb") as f:
4624:   382             f.write(rh.fetch_evidence(url))
4625:   383     finally:
4626:   384         rh.stop(proc)
4627:   385 
4628:   386     problems = (check_completion.check(run_file, record, evidence, r.returncode, attempts_before=attempts_before)
4629:   387                 if os.path.exists(record) else ["no record written"])
4630:   388     rec = json.load(open(record, encoding="utf-8")) if os.path.exists(record) else {}
4631:   389     if not problems:
4632:   390         problems += check_display(spec, rec)
4633:   391     problems += check_film(spec, avi, cp_dir)
4634:   392     # The film is kept on disk beside this summary, not in git (tens of MB); its hash and size bind it to this run.
4635:   393     summary.update({"client_exit": r.returncode, "attempts_before": attempts_before, "problems": problems,
4636:   394                     "avi_frames": avi_frames(avi) if os.path.isfile(avi) else None,
4637:   395                     "avi_sha256": hashlib.sha256(open(avi, "rb").read()).hexdigest() if os.path.isfile(avi) else None,
4638:   396                     "avi_bytes": os.path.getsize(avi) if os.path.isfile(avi) else None,
4639:   397                     "checkpoints": {str(c.get("name")): os.path.join("checkpoints", f"{c.get('name')}.png") for c in spec.get("checkpoints", [])}})
4640:   398     accepted = not problems
4641:   399     print(("ACCEPTED " if accepted else "REJECTED ") + name, problems or "")
4642:   400     if r.returncode != 0:
4643:   401         print("client output (tail):", (r.stdout + r.stderr)[-1500:])
4644:   402 
4645:   403     ok_controls = True
4646:   404     if accepted:
4647:   405         tmp = os.path.join(a.out, "control")
4648:   406         shutil.rmtree(tmp, ignore_errors=True)
4649:   407         os.makedirs(tmp)
4650:   408         results = controls(spec, rec, avi, cp_dir, tmp)
4651:   409         summary["controls"] = {label: behaved for label, behaved in results}
4652:   410         for label, behaved in results:
4653:   411             print(("PASS control: " if behaved else "FAIL control: ") + label)
4654:   412             ok_controls &= behaved
4655:   413         shutil.rmtree(tmp, ignore_errors=True)
4656:   414     summary["verdict"] = "PASS" if accepted and ok_controls else "FAIL"
4657:   415     with open(os.path.join(a.out, "level-run.json"), "w", encoding="utf-8") as f:
4658:   416         json.dump(summary, f, indent=2)
4659:   417     print("LEVEL RUN:", summary["verdict"])
4660:   418     return 0 if summary["verdict"] == "PASS" else 1
4661:   419 
4662:   420 
4663:   421 if __name__ == "__main__":
4664:   422     sys.exit(main())
4665: FILE: client/debug/run_executor.gd
4666:     1 extends Node
4667:     2 ## Scripted run executor. DEBUG HARNESS BUILDS ONLY (lives under res://debug/).
4668:     3 ## Reads a run file, prepares the isolated test service, sends each action as an ORDINARY command
4669:     4 ## (the service applies every rule), evaluates assertions against the state the service returns,
4670:     5 ## and writes a completion record. tools/check_completion.py then rejects any record whose counts,
4671:     6 ## checkpoints or file hash do not match the run file.
4672:     7 ##
4673:     8 ## Run file shape (JSON):
4674:     9 ## {"run_id": "...", "setup": {"goto": "briefing"},
4675:    10 ##  "actions": [{"type": "decide", "choice": "seek-support"} | {"type": "reflect"} | {"type": "complete"}
4676:    11 ##              | {"raw": {...}}   (send exactly this payload, for negative tests)
4677:    12 ##              optional "actor": "<id>" sends as another identity; "" sends none (negative tests)],
4678:    13 ##  "assertions": [{"after_action": 1, "path": "stage", "equals": "consequence"}
4679:    14 ##                 | {"after_action": 1, "response": "status", "equals": 409}],
4680:    15 ##  "checkpoints": [{"name": "after-decide", "after_action": 1}]}
4681:    16 ## A checkpoint may name a camera view ("camera": "wide"). With --rw-checkpoints=<dir> (filmed level runs, not headless),
4682:    17 ## each checkpoint moves the main scene's camera to that view, re-reads the service into the display, saves the frame as
4683:    18 ## <dir>/<name>.png and records what the scene displayed under "display" (compared with the service state by tools/run_level.py).
4684:    19 
4685:    20 var _record := {}
4686:    21 var _display := {}
4687:    22 var _checkpoint_dir := ""
4688:    23 
4689:    24 
4690:    25 func run(run_file: String, record_path: String) -> void:
4691:    26 	var exit_code := await _run(run_file, record_path)
4692:    27 	get_tree().quit(exit_code)
4693:    28 
4694:    29 
4695:    30 func _run(run_file: String, record_path: String) -> int:
4696:    31 	var text := FileAccess.get_file_as_string(run_file)
4697:    32 	var spec: Variant = JSON.parse_string(text)
4698:    33 	if typeof(spec) != TYPE_DICTIONARY:
4699:    34 		return _fail(record_path, "run file is not a JSON object")
4700:    35 	var console: Node = get_node_or_null("/root/DebugConsole")
4701:    36 	if console == null:
4702:    37 		await get_tree().process_frame
4703:    38 		console = get_node_or_null("/root/DebugConsole")
4704:    39 	if console == null:
4705:    40 		return _fail(record_path, "DebugConsole not present")
4706:    41 	if not await console.is_test_service():
4707:    42 		return _fail(record_path, "service is not the isolated test service")
4708:    43 
4709:    44 	var client := RWServiceClient.new(console.test_service_url)
4710:    45 	add_child(client)
4711:    46 	var setup: Dictionary = spec.get("setup", {})
4712:    47 	var prep: Dictionary = await console.goto_stage(String(setup.get("goto", "briefing")))
4713:    48 	if not prep.ok:
4714:    49 		return _fail(record_path, "setup failed: %s" % JSON.stringify(prep.body))
4715:    50 	await client.refresh()
4716:    51 
4717:    52 	var actions: Array = spec.get("actions", [])
4718:    53 	var assertions: Array = spec.get("assertions", [])
4719:    54 	var checkpoints: Array = spec.get("checkpoints", [])
4720:    55 	var responses: Array = []
4721:    56 	var commands_sent: Array = []
4722:    57 	var states: Array = [client.state.duplicate(true)]
4723:    58 	var checkpoints_hit: Array = []
4724:    59 	var actions_run := 0
4725:    60 	var run_id := String(spec.get("run_id", "run"))
4726:    61 	_checkpoint_dir = load("res://core/boot.gd").user_arg("--rw-checkpoints=")
4727:    62 	var scene := get_tree().current_scene
4728:    63 	if scene != null and scene.has_method("camera_ready"):
4729:    64 		_step("camera_ready start")
4730:    65 		await scene.camera_ready()  # the owner camera's opening move plays before the first command (L1 ACC-1c)
4731:    66 		_step("camera_ready done")
4732:    67 
4733:    68 	await _checkpoint(checkpoints, 0, checkpoints_hit)
4734:    69 	for i in actions.size():
4735:    70 		var action: Dictionary = actions[i]
4736:    71 		var command: Dictionary
4737:    72 		if action.has("raw"):
4738:    73 			command = action.raw
4739:    74 		else:
4740:    75 			var id := "%s-%d" % [run_id, i + 1]
4741:    76 			match String(action.get("type", "")):
4742:    77 				RWTypes.COMMANDTYPE_DECIDE:
4743:    78 					command = RWTypes.decide(id, client.revision(), String(action.get("choice", "")))
4744:    79 				RWTypes.COMMANDTYPE_REFLECT:
4745:    80 					command = RWTypes.reflect(id, client.revision())
4746:    81 				RWTypes.COMMANDTYPE_COMPLETE:
4747:    82 					command = RWTypes.complete(id, client.revision())
4748:    83 				_:
4749:    84 					command = action
4750:    85 		var response: Dictionary = await client.send(command, action.get("actor", null))
4751:    86 		var body: Variant = response.body
4752:    87 		var is_dict := typeof(body) == TYPE_DICTIONARY
4753:    88 		commands_sent.append(command)
4754:    89 		responses.append({
4755:    90 			"status": response.status,
4756:    91 			"code": String(body.get("code", "")) if is_dict else "",
4757:    92 			"reason": String(body.get("reason", "")) if is_dict else "",
4758:    93 			"replayed": bool(body.get("replayed", false)) if is_dict else false,
4759:    94 		})
4760:    95 		await client.refresh()
4761:    96 		states.append(client.state.duplicate(true))
4762:    97 		actions_run += 1
4763:    98 		await _checkpoint(checkpoints, actions_run, checkpoints_hit)
4764:    99 
4765:   100 	var assertions_run := 0
4766:   101 	var assertions_passed := 0
4767:   102 	var results: Array = []
4768:   103 	for a in assertions:
4769:   104 		assertions_run += 1
4770:   105 		var after := int(a.get("after_action", actions_run))
4771:   106 		var actual: Variant = null
4772:   107 		if a.has("path"):
4773:   108 			actual = _dig(states[clampi(after, 0, states.size() - 1)], String(a.path))
4774:   109 		elif a.has("response") and after >= 1 and after <= responses.size():
4775:   110 			actual = responses[after - 1].get(String(a.response))
4776:   111 		var passed := _same(actual, a.get("equals"))
4777:   112 		if passed:
4778:   113 			assertions_passed += 1
4779:   114 		results.append({"assertion": a, "actual": actual, "passed": passed})
4780:   115 
4781:   116 	_record = {
4782:   117 		"run_id": run_id,
4783:   118 		"run_file_sha256": FileAccess.get_sha256(run_file),
4784:   119 		"actions_run": actions_run,
4785:   120 		"assertions_run": assertions_run,
4786:   121 		"assertions_passed": assertions_passed,
4787:   122 		"checkpoints_hit": checkpoints_hit,
4788:   123 		"results": results,
4789:   124 		"commands_sent": commands_sent,
4790:   125 		"responses": responses,
4791:   126 		"states": states,
4792:   127 		"final_state": client.state,
4793:   128 		"godot_version": Engine.get_version_info().string,
4794:   129 		"debug_build": OS.is_debug_build(),
4795:   130 	}
4796:   131 	if not _display.is_empty():
4797:   132 		_record["display"] = _display
4798:   133 	_write(record_path)
4799:   134 	return 0 if assertions_passed == assertions_run else 1
4800:   135 
4801:   136 
4802:   137 func _checkpoint(checkpoints: Array, after: int, hit: Array) -> void:
4803:   138 	for c in checkpoints:
4804:   139 		if int(c.get("after_action", -1)) == after:
4805:   140 			var name := String(c.get("name", ""))
4806:   141 			hit.append(name)
4807:   142 			if _checkpoint_dir != "":
4808:   143 				await _capture(name, String(c.get("camera", "")))
4809:   144 
4810:   145 
4811:   146 ## Film evidence for one checkpoint: camera to the named view, display re-read from the service, frame saved.
4812:   147 func _capture(name: String, view: String) -> void:
4813:   148 	var scene := get_tree().current_scene
4814:   149 	if scene == null:
4815:   150 		return
4816:   151 	_step("capture %s: camera to %s" % [name, view])
4817:   152 	if view != "" and scene.has_method("show_view"):
4818:   153 		await scene.show_view(view)
4819:   154 	_step("capture %s: refresh" % name)
4820:   155 	if scene.has_method("refresh"):
4821:   156 		await scene.refresh()
4822:   157 	if scene.has_method("displayed_state"):
4823:   158 		_display[name] = scene.displayed_state()
4824:   159 	if DisplayServer.get_name() == "headless":
4825:   160 		return
4826:   161 	_step("capture %s: waiting for the frame to draw" % name)
4827:   162 	await RenderingServer.frame_post_draw
4828:   163 	_step("capture %s: frame drawn" % name)
4829:   164 	var img := get_viewport().get_texture().get_image()
4830:   165 	img.save_png(_checkpoint_dir.path_join(name + ".png"))
4831:   166 
4832:   167 
4833:   168 func _dig(state: Variant, path: String) -> Variant:
4834:   169 	var cur: Variant = state
4835:   170 	for part in path.split("."):
4836:   171 		if typeof(cur) != TYPE_DICTIONARY or not (cur as Dictionary).has(part):
4837:   172 			return null
4838:   173 		cur = cur[part]
4839:   174 	return cur
4840:   175 
4841:   176 
4842:   177 func _same(a: Variant, b: Variant) -> bool:
4843:   178 	if (typeof(a) == TYPE_INT or typeof(a) == TYPE_FLOAT) and (typeof(b) == TYPE_INT or typeof(b) == TYPE_FLOAT):
4844:   179 		return float(a) == float(b)
4845:   180 	return typeof(a) == typeof(b) and a == b
4846:   181 
4847:   182 
4848:   183 func _fail(record_path: String, reason: String) -> int:
4849:   184 	_record = {"error": reason, "actions_run": 0, "assertions_run": 0, "assertions_passed": 0, "checkpoints_hit": []}
4850:   185 	_write(record_path)
4851:   186 	push_error(reason)
4852:   187 	return 2
4853:   188 
4854:   189 
4855:   190 func _write(record_path: String) -> void:
4856:   191 	if record_path == "":
4857:   192 		print(JSON.stringify(_record))
4858:   193 		return
4859:   194 	var f := FileAccess.open(record_path, FileAccess.WRITE)
4860:   195 	f.store_string(JSON.stringify(_record, "  "))
4861:   196 	f.close()
4862:   197 
4863:   198 
4864:   199 ## One line per wait in the filmed run, with the engine frame, so a stalled run shows which wait it stopped at in
4865:   200 ## run_level.py's client output (three filmed runs stalled on 11-12 Oct with no record; cause not yet found).
4866:   201 func _step(what: String) -> void:
4867:   202 	print("RUN STEP f=%d %s" % [Engine.get_process_frames(), what])
4868: 
4869: exec
4870: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-ChildItem -LiteralPath 'receipts/R1' -File | Select-Object Name,Length; git diff --name-only a4ccdd5515e08675b3a911a9e85bdb2f957fbecf HEAD; git diff --name-only 71afd2a HEAD; git diff --exit-code a4ccdd5515e08675b3a911a9e85bdb2f957fbecf HEAD -- client tools docs; "'$reviewLine=0; Get-Content -LiteralPath '"'client/harness/scene_audit.gd' | ForEach-Object { "'$reviewLine++; '"'{0,5} {1}' -f "'$reviewLine,$_ }' in C:\Users\Disaster Recovery 4\restoration-world-r0
4871:  succeeded in 799ms:
4872: 
4873: receipts/R1/checkpoints/equipment-bay.png
4874: receipts/R1/checkpoints/office.png
4875: receipts/R1/checkpoints/wide.png
4876: receipts/R1/l1-after-r1.json
4877: receipts/R1/l1-home-base.record.json
4878: receipts/R1/l1-home-base.service-evidence.json
4879: receipts/R1/level-run.json
4880: receipts/phase4/bench-selftest.json
4881: receipts/phase4/control/run-harness.json
4882: receipts/phase4/export-check.json
4883: receipts/phase4/phase4-check.json
4884: receipts/phase4/phase4-check.txt
4885: receipts/phase4/run-harness.json
4886: .claude/done/ACTIVE.json
4887: .claude/done/work/w_207b1d16370b/contract.json
4888: .claude/done/work/w_207b1d16370b/lock.json
4889: client/assets/ASSET_LOG.md
4890: client/assets/environment/training_room_env.tres
4891: client/debug/run_executor.gd
4892: client/harness/look_audit.gd
4893: client/harness/look_audit.gd.uid
4894: client/levels/l1_home_base/home_base.gd
4895: docs/HANDOFF.md
4896: docs/checks/R1-REVIEW-PROMPT.md
4897: receipts/L1/round5-codex.md
4898: receipts/R1/checkpoints/equipment-bay.png
4899: receipts/R1/checkpoints/office.png
4900: receipts/R1/checkpoints/wide.png
4901: receipts/R1/l1-after-r1.json
4902: receipts/R1/l1-before-r1.json
4903: receipts/R1/l1-home-base.record.json
4904: receipts/R1/l1-home-base.service-evidence.json
4905: receipts/R1/level-run.json
4906: receipts/phase4/bench-selftest.json
4907: receipts/phase4/control/run-harness.json
4908: receipts/phase4/export-check.json
4909: receipts/phase4/phase4-check.json
4910: receipts/phase4/phase4-check.txt
4911: receipts/phase4/run-harness.json
4912: tools/run_level.py
4913: Name                                 Length
4914: ----                                 ------
4915: l1-after-r1.json                       1124
4916: l1-before-r1.json                      1124
4917: l1-home-base.record.json              20725
4918: l1-home-base.service-evidence.json     7679
4919: level-run.json                         1619
4920: round1-codex.md                         372
4921: run.avi                            33793604
4922:     1 extends SceneTree
4923:     2 ## Scene audit for the L1 home base (UNI-2953). Run:
4924:     3 ##   <godot console exe> --headless --path client --script res://harness/scene_audit.gd [-- --control]
4925:     4 ## Walks the geometry RWHomeBase.build_world() produces (no service, no scene tree needed) and checks every mesh:
4926:     5 ##   - it comes from an audited kit or equipment .glb (a primitive or any other mesh is a placeholder and fails, ACC-1b), and its
4927:     6 ##     geometry is byte-identical to a surface of that file loaded from disk, so a mesh that merely carries an audited resource
4928:     7 ##     path is still a placeholder (review L1 round 1, finding 3);
4929:     8 ##   - nothing else renders in its place: no material_override or material_overlay on the instance (round 1, finding 2);
4930:     9 ##   - nothing else renders at all: any VisualInstance3D in the world other than a MeshInstance3D or a Label3D (CSG shapes,
4931:    10 ##     MultiMesh instances, particles, sprites, decals) fails, because the audit cannot read its geometry or material and
4932:    11 ##     the triangle count would miss it (review L1 round 3, finding 1);
4933:    12 ##   - the instance is not scaled, so metre UVs stay metres on screen (round 1, note 12);
4934:    13 ##   - it has geometry (a .glb whose binary chunk was lost has none; review A2 note 4);
4935:    14 ##   - every surface carries the audited material for the file's kind (home_base.gd KIND -> MATERIALS), nothing else, and the
4936:    15 ##     attached material equals the file parsed from disk property by property, so a material that merely took over the
4937:    16 ##     audited path (take_over_path) is refused (review L1 round 2, finding 1);
4938:    17 ##   - kit pieces keep metre UVs: every triangle edge is as long in UV space as in metres (review A2 note 3);
4939:    18 ##   - the five area anchors and their labels exist;
4940:    19 ##   - the on-screen triangle total (every placed instance) is under the 150,000 budget. This is the real scene budget the
4941:    20 ##     Phase 5 inventory totals deferred to L1.
4942:    21 ## `--control` plants single defects and fails unless each raises its own named finding.
4943:    22 ## Exit 0 = pass, 1 = a check failed, 2 = could not run.
4944:    23 
4945:    24 const SCENE := "res://levels/l1_home_base/home_base.tscn"
4946:    25 const BUDGET := 150000
4947:    26 const UV_TOL := 0.002
4948:    27 
4949:    28 var fails: Array[String] = []
4950:    29 ## file name -> sha256 of every surface's arrays, loaded from the audited .glb files themselves (the reference).
4951:    30 var _reference := {}
4952:    31 ## material path -> the material parsed from disk, bypassing the resource cache (what the material audit audited).
4953:    32 var _disk := {}
4954:    33 
4955:    34 
4956:    35 func _fail(msg: String) -> void:
4957:    36 	fails.append(msg)
4958:    37 	printerr("FAIL: ", msg)
4959:    38 
4960:    39 
4961:    40 func _init() -> void:
4962:    41 	if not ResourceLoader.exists(SCENE):
4963:    42 		printerr("scene missing: ", SCENE)
4964:    43 		quit(2)
4965:    44 		return
4966:    45 	var scene: RWHomeBase = (load(SCENE) as PackedScene).instantiate()
4967:    46 	_load_reference()
4968:    47 	var world := scene.build_world()
4969:    48 	var triangles := audit(world, "home base")
4970:    49 	print("SCENE AUDIT: %d meshes, %d triangles on screen (budget %d)" % [RWHomeBase._meshes(world, []).size(), triangles, BUDGET])
4971:    50 	world.free()
4972:    51 	if "--control" in OS.get_cmdline_user_args():
4973:    52 		_controls(scene)
4974:    53 	scene.free()
4975:    54 	if fails.is_empty():
4976:    55 		print("SCENE AUDIT: PASS")
4977:    56 		quit(0)
4978:    57 	else:
4979:    58 		print("SCENE AUDIT: FAIL (", fails.size(), " problems)")
4980:    59 		quit(1)
4981:    60 
4982:    61 
4983:    62 ## Audits one built world. Returns the on-screen triangle total.
4984:    63 func audit(world: Node, label: String) -> int:
4985:    64 	var total := 0
4986:    65 	var meshes: Array = RWHomeBase._meshes(world, [])
4987:    66 	if meshes.is_empty():
4988:    67 		_fail("%s: no meshes" % label)
4989:    68 	for node: Node in _visuals(world, []):
4990:    69 		if not (node is MeshInstance3D or node is Label3D):
4991:    70 			_fail("%s: %s renders with %s, which the audit cannot check (only MeshInstance3D and Label3D may render)" % [label, node.get_path() if node.is_inside_tree() else node.name, node.get_class()])
4992:    71 	for mi: MeshInstance3D in meshes:
4993:    72 		var where := "%s: %s" % [label, mi.get_path() if mi.is_inside_tree() else mi.name]
4994:    73 		if mi.mesh == null:
4995:    74 			_fail("%s: no mesh" % where)
4996:    75 			continue
4997:    76 		if mi.material_override != null or mi.material_overlay != null:
4998:    77 			_fail("%s: material_override or material_overlay is set (%s); only the audited surface materials may render" % [where,
4999:    78 				mi.material_override.resource_path if mi.material_override else mi.material_overlay.resource_path])
5000:    79 		var scale := _world_basis(mi, world).get_scale()
5001:    80 		if not scale.is_equal_approx(Vector3.ONE):
5002:    81 			_fail("%s: instance is scaled %s; kit UVs are metres only at scale 1" % [where, scale])
5003:    82 		var src := String(mi.mesh.resource_path).get_slice("::", 0)
5004:    83 		var file := src.get_file()
5005:    84 		if not ((src.begins_with(RWHomeBase.KIT) or src.begins_with(RWHomeBase.EQUIPMENT)) and RWHomeBase.KIND.has(file)):
5006:    85 			_fail("%s: mesh %s is not from the audited kit or equipment files (placeholder?)" % [where, mi.mesh.resource_path])
5007:    86 			continue
5008:    87 		var want: String = RWHomeBase.MATERIALS[RWHomeBase.KIND[file]]
5009:    88 		if mi.mesh.get_surface_count() == 0:
5010:    89 			_fail("%s: %s has no geometry" % [where, file])
5011:    90 			continue
5012:    91 		for s in mi.mesh.get_surface_count():
5013:    92 			var mat := mi.get_surface_override_material(s)
5014:    93 			if mat == null or not RWHomeBase.MATERIALS.values().has(mat.resource_path):
5015:    94 				_fail("%s: %s surface %d material %s is not an audited material" % [where, file, s, mat.resource_path if mat else "<none>"])
5016:    95 			elif mat.resource_path != want:
5017:    96 				_fail("%s: %s surface %d has the wrong material %s, expected %s" % [where, file, s, mat.resource_path, want])
5018:    97 			elif not _same_material(mat, _from_disk(want)):
5019:    98 				_fail("%s: %s surface %d material does not equal the audited material on disk at %s (took over the path?)" % [where, file, s, want])
5020:    99 			var arrays := mi.mesh.surface_get_arrays(s)
5021:   100 			if not (_reference.get(file, []) as Array).has(_arrays_hash(mi.mesh, s)):
5022:   101 				_fail("%s: %s surface %d geometry does not match the audited file (placeholder carrying an audited path?)" % [where, file, s])
5023:   102 			var verts: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
5024:   103 			var idx: PackedInt32Array = arrays[Mesh.ARRAY_INDEX]
5025:   104 			if verts.is_empty():
5026:   105 				_fail("%s: %s surface %d has no vertices" % [where, file, s])
5027:   106 				continue
5028:   107 			total += (idx.size() if not idx.is_empty() else verts.size()) / 3
5029:   108 			if src.begins_with(RWHomeBase.KIT):
5030:   109 				_check_uv(arrays, "%s: %s surface %d" % [where, file, s])
5031:   110 	for id in RWTypes.AREAID_ALL:
5032:   111 		if world.find_child("area_" + id, true, false) == null:
5033:   112 			_fail("%s: area %s missing" % [label, id])
5034:   113 		if world.find_child("label_" + id, true, false) == null:
5035:   114 			_fail("%s: label for area %s missing" % [label, id])
5036:   115 	if total >= BUDGET:
5037:   116 		_fail("%s: %d triangles on screen, budget %d" % [label, total, BUDGET])
5038:   117 	return total
5039:   118 
5040:   119 
5041:   120 ## Metre UVs: for every triangle edge, UV length equals 3D length (box projection along the face's axis keeps lengths).
5042:   121 func _check_uv(arrays: Array, where: String) -> void:
5043:   122 	var verts: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
5044:   123 	var uvs: PackedVector2Array = arrays[Mesh.ARRAY_TEX_UV] if arrays[Mesh.ARRAY_TEX_UV] != null else PackedVector2Array()
5045:   124 	var idx: PackedInt32Array = arrays[Mesh.ARRAY_INDEX]
5046:   125 	if uvs.size() != verts.size():
5047:   126 		_fail("%s: no UVs (%d uv for %d vertices)" % [where, uvs.size(), verts.size()])
5048:   127 		return
5049:   128 	var n := idx.size() if not idx.is_empty() else verts.size()
5050:   129 	for t in range(0, n - 2, 3):
5051:   130 		for e in 3:
5052:   131 			var a := idx[t + e] if not idx.is_empty() else t + e
5053:   132 			var b := idx[t + (e + 1) % 3] if not idx.is_empty() else t + (e + 1) % 3
5054:   133 			var metres := verts[a].distance_to(verts[b])
5055:   134 			var uv := uvs[a].distance_to(uvs[b])
5056:   135 			if absf(metres - uv) > UV_TOL:
5057:   136 				_fail("%s: UV edge %.4f != %.4f m (UVs not in metres)" % [where, uv, metres])
5058:   137 				return
5059:   138 
5060:   139 
5061:   140 ## Loads every audited .glb from disk and records the hash of each surface's arrays.
5062:   141 func _load_reference() -> void:
5063:   142 	for file in RWHomeBase.KIND:
5064:   143 		var dir: String = RWHomeBase.EQUIPMENT if RWHomeBase.KIND[file] == "equipment" else RWHomeBase.KIT
5065:   144 		var hashes: Array = []
5066:   145 		var piece: Node = (load(dir + file) as PackedScene).instantiate()
5067:   146 		for mi: MeshInstance3D in RWHomeBase._meshes(piece, []):
5068:   147 			for s in mi.mesh.get_surface_count():
5069:   148 				hashes.append(_arrays_hash(mi.mesh, s))
5070:   149 		piece.free()
5071:   150 		_reference[file] = hashes
5072:   151 
5073:   152 
5074:   153 ## sha256 of a surface's primitive type and arrays: the same arrays drawn as lines or points are a different surface
5075:   154 ## (review L1 round 3, note 6).
5076:   155 static func _arrays_hash(mesh: Mesh, s: int) -> String:
5077:   156 	var ctx := HashingContext.new()
5078:   157 	ctx.start(HashingContext.HASH_SHA256)
5079:   158 	ctx.update(var_to_bytes([mesh.surface_get_primitive_type(s), mesh.surface_get_arrays(s)]))
5080:   159 	return ctx.finish().hex_encode()
5081:   160 
5082:   161 
5083:   162 ## Every node that draws, whatever its class.
5084:   163 static func _visuals(node: Node, out: Array) -> Array:
5085:   164 	if node is VisualInstance3D:
5086:   165 		out.append(node)
5087:   166 	for child in node.get_children():
5088:   167 		_visuals(child, out)
5089:   168 	return out
5090:   169 
5091:   170 
5092:   171 ## The material as the file on disk defines it, loaded past the cache so a take_over_path forgery cannot answer for it.
5093:   172 func _from_disk(path: String) -> Material:
5094:   173 	if not _disk.has(path):
5095:   174 		_disk[path] = ResourceLoader.load(path, "", ResourceLoader.CACHE_MODE_IGNORE)
5096:   175 	return _disk[path]
5097:   176 
5098:   177 
5099:   178 ## Same class and every stored property equal (resources compared by their path).
5100:   179 static func _same_material(a: Material, b: Material) -> bool:
5101:   180 	if a == null or b == null or a.get_class() != b.get_class():
5102:   181 		return false
5103:   182 	for prop in b.get_property_list():
5104:   183 		var name: String = prop.name
5105:   184 		if not (prop.usage & PROPERTY_USAGE_STORAGE) or name in ["resource_path", "resource_name", "resource_local_to_scene", "resource_scene_unique_id", "script"]:
5106:   185 			continue
5107:   186 		if _comparable(a.get(name)) != _comparable(b.get(name)):
5108:   187 			return false
5109:   188 	return true
5110:   189 
5111:   190 
5112:   191 static func _comparable(v: Variant) -> Variant:
5113:   192 	if v is Resource:
5114:   193 		return (v as Resource).resource_path
5115:   194 	return v
5116:   195 
5117:   196 
5118:   197 ## The instance's basis in world space, the World root included (review L1 round 2, note 11); the root is not in a
5119:   198 ## scene tree, so this walks the parents by hand.
5120:   199 static func _world_basis(node: Node3D, _world: Node) -> Basis:
5121:   200 	var basis := node.transform.basis
5122:   201 	var p := node.get_parent()
5123:   202 	while p != null:
5124:   203 		if p is Node3D:
5125:   204 			basis = (p as Node3D).transform.basis * basis
5126:   205 		p = p.get_parent()
5127:   206 	return basis
5128:   207 
5129:   208 
5130:   209 func _control(label: String, world: Node, needle: String) -> void:
5131:   210 	var before := fails.size()
5132:   211 	audit(world, "<control: %s>" % label)
5133:   212 	var found := false
5134:   213 	for i in range(before, fails.size()):
5135:   214 		if fails[i].contains(needle):
5136:   215 			found = true
5137:   216 	fails.resize(before)
5138:   217 	world.free()
5139:   218 	if found:
5140:   219 		print("control %s: caught" % label)
5141:   220 	else:
5142:   221 		_fail("control not caught: %s (no finding containing '%s')" % [label, needle])
5143:   222 
5144:   223 
5145:   224 func _first(world: Node, file: String) -> MeshInstance3D:
5146:   225 	for mi: MeshInstance3D in RWHomeBase._meshes(world, []):
5147:   226 		if String(mi.mesh.resource_path).get_slice("::", 0).get_file() == file:
5148:   227 			return mi
5149:   228 	return null
5150:   229 
5151:   230 
5152:   231 func _controls(scene: RWHomeBase) -> void:
5153:   232 	var w := scene.build_world()
5154:   233 	var before := fails.size()
5155:   234 	audit(w, "<control: untouched world>")
5156:   235 	if fails.size() != before:
5157:   236 		_fail("control baseline: the untouched world produced findings")
5158:   237 	w.free()
5159:   238 
5160:   239 	w = scene.build_world()
5161:   240 	var cube := MeshInstance3D.new()
5162:   241 	cube.mesh = BoxMesh.new()
5163:   242 	w.add_child(cube)
5164:   243 	_control("placeholder cube", w, "not from the audited kit")
5165:   244 
5166:   245 	# Renderers that are not MeshInstance3D escaped the mesh walk entirely (round 3, finding 1).
5167:   246 	w = scene.build_world()
5168:   247 	w.add_child(CSGBox3D.new())
5169:   248 	_control("CSG box in the world", w, "cannot check")
5170:   249 
5171:   250 	w = scene.build_world()
5172:   251 	var mmi := MultiMeshInstance3D.new()
5173:   252 	var mm := MultiMesh.new()
5174:   253 	mm.transform_format = MultiMesh.TRANSFORM_3D
5175:   254 	mm.mesh = BoxMesh.new()
5176:   255 	mm.instance_count = 1
5177:   256 	mmi.multimesh = mm
5178:   257 	w.add_child(mmi)
5179:   258 	_control("MultiMesh of boxes in the world", w, "cannot check")
5180:   259 
5181:   260 	# The audited floor arrays drawn as lines instead of triangles (round 3, note 6).
5182:   261 	w = scene.build_world()
5183:   262 	var lines := MeshInstance3D.new()
5184:   263 	var lm := ArrayMesh.new()
5185:   264 	lm.add_surface_from_arrays(Mesh.PRIMITIVE_LINES, _first(w, "floor_2x2.glb").mesh.surface_get_arrays(0))
5186:   265 	lm.take_over_path(RWHomeBase.KIT + "floor_2x2.glb::lines")
5187:   266 	lines.mesh = lm
5188:   267 	lines.set_surface_override_material(0, load(RWHomeBase.MATERIALS["floor"]))
5189:   268 	w.add_child(lines)
5190:   269 	_control("audited floor arrays drawn as lines", w, "does not match the audited file")
5191:   270 
5192:   271 	w = scene.build_world()
5193:   272 	var floor := _first(w, "floor_2x2.glb")
5194:   273 	floor.set_surface_override_material(0, load(RWHomeBase.MATERIALS["wall"]))
5195:   274 	_control("floor with the wall material", w, "wrong material")
5196:   275 
5197:   276 	w = scene.build_world()
5198:   277 	_first(w, "wall_2.glb").set_surface_override_material(0, StandardMaterial3D.new())
5199:   278 	_control("unaudited material on a wall", w, "not an audited material")
5200:   279 
5201:   280 	w = scene.build_world()
5202:   281 	_first(w, "corner_post.glb").set_surface_override_material(0, null)
5203:   282 	_control("no material on a post", w, "not an audited material")
5204:   283 
5205:   284 	w = scene.build_world()
5206:   285 	_first(w, "floor_2x2.glb").material_override = StandardMaterial3D.new()
5207:   286 	_control("material_override on a floor", w, "material_override")
5208:   287 
5209:   288 	# A procedural mesh with the floor material and an unused resource path under the audited file (round 1, finding 3).
5210:   289 	w = scene.build_world()
5211:   290 	var forged := MeshInstance3D.new()
5212:   291 	var am := ArrayMesh.new()
5213:   292 	am.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, BoxMesh.new().get_mesh_arrays())
5214:   293 	am.take_over_path(RWHomeBase.KIT + "floor_2x2.glb::forged")
5215:   294 	forged.mesh = am
5216:   295 	forged.set_surface_override_material(0, load(RWHomeBase.MATERIALS["floor"]))
5217:   296 	w.add_child(forged)
5218:   297 	_control("procedural mesh carrying an audited path", w, "does not match the audited file")
5219:   298 
5220:   299 	w = scene.build_world()
5221:   300 	_first(w, "floor_2x2.glb").scale = Vector3(2, 2, 2)
5222:   301 	_control("kit instance scaled by two", w, "is scaled")
5223:   302 
5224:   303 	w = scene.build_world()
5225:   304 	w.scale = Vector3(2, 2, 2)
5226:   305 	_control("World root scaled by two", w, "is scaled")
5227:   306 
5228:   307 	# A ShaderMaterial that takes over the audited floor path (round 2, finding 1). take_over_path replaces the
5229:   308 	# cached material, so the cache entry is reloaded from disk right after, before the next control builds a world.
5230:   309 	w = scene.build_world()
5231:   310 	var real_floor: Material = load(RWHomeBase.MATERIALS["floor"])
5232:   311 	var forged_mat := ShaderMaterial.new()
5233:   312 	forged_mat.take_over_path(RWHomeBase.MATERIALS["floor"])
5234:   313 	_first(w, "floor_2x2.glb").set_surface_override_material(0, forged_mat)
5235:   314 	_control("ShaderMaterial that took over the audited floor path", w, "does not equal the audited material on disk")
5236:   315 	# Give the path back to the original object, so later worlds load the real floor (round 4, note 6), and prove it.
5237:   316 	real_floor.take_over_path(RWHomeBase.MATERIALS["floor"])
5238:   317 	w = scene.build_world()
5239:   318 	var clean_from := fails.size()
5240:   319 	audit(w, "<control aftermath: untouched world after the path takeover>")
5241:   320 	w.free()
5242:   321 	if fails.size() != clean_from:
5243:   322 		_fail("control aftermath: the path takeover leaked into later worlds")
5244:   323 
5245:   324 	w = scene.build_world()
5246:   325 	w.find_child("area_office", true, false).free()
5247:   326 	_control("office anchor removed", w, "area office missing")
5248:   327 
5249:   328 	w = scene.build_world()
5250:   329 	var post := _first(w, "corner_post.glb")
5251:   330 	var empty := ArrayMesh.new()
5252:   331 	empty.take_over_path(post.mesh.resource_path)
5253:   332 	post.mesh = empty
5254:   333 	_control("kit mesh with no geometry", w, "has no geometry")
5255:   334 
5256:   335 	# UV scale regression inside a kit mesh (review A2 note 3): the same arrays with UVs at half scale.
5257:   336 	w = scene.build_world()
5258:   337 	var arrays := _first(w, "wall_2.glb").mesh.surface_get_arrays(0)
5259:   338 	var scaled := PackedVector2Array()
5260:   339 	for uv in arrays[Mesh.ARRAY_TEX_UV]:
5261:   340 		scaled.append(uv * 0.5)
5262:   341 	arrays[Mesh.ARRAY_TEX_UV] = scaled
5263:   342 	var before2 := fails.size()
5264:   343 	_check_uv(arrays, "<control: UVs at half scale>")
5265:   344 	var hit := false
5266:   345 	for i in range(before2, fails.size()):
5267:   346 		if fails[i].contains("not in metres"):
5268:   347 			hit = true
5269:   348 	fails.resize(before2)
5270:   349 	w.free()
5271:   350 	if hit:
5272:   351 		print("control UVs at half scale: caught")
5273:   352 	else:
5274:   353 		_fail("control not caught: UVs at half scale")
5275: 
5276: 
5277: 
5278: exec
5279: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "& 'C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe' --headless --log-file NUL --path client --script res://harness/film_decode.gd -- 'C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/R1/run.avi' 1920 1080" in C:\Users\Disaster Recovery 4\restoration-world-r0
5280: exec
5281: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-FileHash -LiteralPath 'receipts/R1/run.avi' -Algorithm SHA256; "'$reviewLine=0; Get-Content -LiteralPath '"'docs/HANDOFF.md' -TotalCount 14 | ForEach-Object { "'$reviewLine++; '"'{0,5} {1}' -f "'$reviewLine,$_ }; $reviewLine=0; Get-Content -LiteralPath '"'client/harness/look_audit.gd' | ForEach-Object { "'$reviewLine++; '"'{0,5} {1}' -f "'$reviewLine,$_ }' in C:\Users\Disaster Recovery 4\restoration-world-r0
5282: exec
5283: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$env:PYTHONDONTWRITEBYTECODE='"'1'; @'
5284: import ast, json, pathlib, math
5285: base = pathlib.Path.cwd()
5286: before=json.loads((base/'receipts/R1/l1-before-r1.json').read_text())
5287: after=json.loads((base/'receipts/R1/l1-after-r1.json').read_text())
5288: for field in ['settings','method','scene','scene_verified_running','duration_s','warmup_s','stall_threshold_ms','thresholds_stated_in_advance','service']:
5289:     print('IDENTICAL',field,before[field] == after[field])
5290: print('average drop pct',100*(1-after['avg_fps']/before['avg_fps']))
5291: print('1% low drop pct',100*(1-after['one_percent_low_fps']/before['one_percent_low_fps']))
5292: for label,r in [('before',before),('after',after)]:
5293:     print(label,'frames/measured',r['frames']/r['measured_s'],'avg',r['avg_fps'],'threshold pass',r['avg_fps']>=60 and r['one_percent_low_fps']>=45)
5294: rec=json.loads((base/'receipts/R1/l1-home-base.record.json').read_text())
5295: svc=json.loads((base/'receipts/R1/l1-home-base.service-evidence.json').read_text())
5296: print('record counters',rec['actions_run'],rec['assertions_run'],rec['assertions_passed'],'all assertions pass',all(x['passed'] for x in rec['results']))
5297: print('record keys',list(rec))
5298: print('service attempt summary',[(a['seq'],a['kind'],a['outcome'],a['code'],a['reason']) for a in svc['attempts']])
5299: print('commands exact',rec['commands_sent']==[a['input'] for a in svc['attempts'] if a['kind']=='command'])
5300: print('final state exact',rec['final_state']==svc['state'])
5301: print('state count',len(rec['states']))
5302: for view,idx in [('wide',1),('office',3),('equipment-bay',4)]:
5303:     print(view,'snapshot nav',rec['display'][view]['nav'],'areas',rec['display'][view]['area_labels'],'state matches service',rec['states'][idx]==svc['state'])
5304: '@ | python -B -" in C:\Users\Disaster Recovery 4\restoration-world-r0
5305:  succeeded in 389ms:
5306: IDENTICAL settings True
5307: IDENTICAL method True
5308: IDENTICAL scene True
5309: IDENTICAL scene_verified_running True
5310: IDENTICAL duration_s True
5311: IDENTICAL warmup_s True
5312: IDENTICAL stall_threshold_ms True
5313: IDENTICAL thresholds_stated_in_advance True
5314: IDENTICAL service True
5315: average drop pct 27.82196755935957
5316: 1% low drop pct 33.078007391523634
5317: before frames/measured 144.8866087120232 avg 144.886608712022 threshold pass True
5318: after frames/measured 104.57630343830607 avg 104.576303438307 threshold pass True
5319: record counters 4 30 30 all assertions pass True
5320: record keys ['actions_run', 'assertions_passed', 'assertions_run', 'checkpoints_hit', 'commands_sent', 'debug_build', 'display', 'final_state', 'godot_version', 'responses', 'results', 'run_file_sha256', 'run_id', 'states']
5321: service attempt summary [(1, 'control', 'accepted', None, None), (2, 'command', 'accepted', None, None), (3, 'command', 'rejected', 'invalid-address', 'country-outside-au-nz'), (4, 'command', 'rejected', 'invalid-command', None), (5, 'command', 'rejected', 'invalid-stage', None)]
5322: commands exact True
5323: final state exact True
5324: state count 5
5325: wide snapshot nav ['Home Base', 'Missions', 'Training', 'Business', 'Community', 'Opportunities'] areas {'dispatch': 'Dispatch', 'drying-storage': 'Drying storage', 'equipment-bay': 'Equipment bay', 'office': 'Office', 'vehicle-area': 'Vehicle area'} state matches service True
5326: office snapshot nav ['Home Base', 'Missions', 'Training', 'Business', 'Community', 'Opportunities'] areas {'dispatch': 'Dispatch', 'drying-storage': 'Drying storage', 'equipment-bay': 'Equipment bay', 'office': 'Office', 'vehicle-area': 'Vehicle area'} state matches service True
5327: equipment-bay snapshot nav ['Home Base', 'Missions', 'Training', 'Business', 'Community', 'Opportunities'] areas {'dispatch': 'Dispatch', 'drying-storage': 'Drying storage', 'equipment-bay': 'Equipment bay', 'office': 'Office', 'vehicle-area': 'Vehicle area'} state matches service True
5328: 
5329:  succeeded in 549ms:
5330: 
5331: Algorithm       Hash                                                                   Path                            
5332: ---------       ----                                                                   ----                            
5333: SHA256          82409290C82ACD0994EFB7C57B08433416DBB063EE799E02667FE446F84CFF4D       C:\Users\Disaster Recovery 4\...
5334:     1 # HANDOFF ���?" Restoration World
5335:     2 
5336:     3 ## Session 6: R1 lighting pass (read this first)
5337:     4 
5338:     5 Founder goal in force: growth, expansion and realism (docs/REALISM-GROWTH-PLAN.md). L1 is CLEARED (round 5, below). R1, the first realism step, relights the home base only. Done-gate contract v7 (w_207b1d16370b): the five L1 checks unchanged plus C6, the look audit.
5339:     6 
5340:     7 - Environment: Godot's built-in physical sky (no download), sky ambient and reflections, filmic tone map (exposure 1.3), SSAO, SDFGI, glow, light fog. Sun: warm, energy 1.3, angular distance 0.5 (soft shadows), 60 m shadow distance. home_base.gd now builds both in build_environment() and build_sun(); nothing else in the scene changed.
5341:     8 - client/harness/look_audit.gd (new): checks each setting, twelve controls; on the pre-R1 environment it reports seven failures (exit 1).
5342:     9 - Benchmark before R1, current build, home base scene: 144.9 fps average, 138.2 fps 1 percent low, 0 stalls, worst frame 57.7 ms (two short headless audit runs overlapped the measurement; the average equals the earlier L1 record). After: receipts/R1/l1-after-r1.json.
5343:    10 - Filmed-run stalls: three runs (23:20, 23:32, 00:11) sent the first command and saved no frame. Cause not found; eight capped repeat runs did not stall. The client timeout is now 180 s and the run executor prints RUN STEP lines around every wait.
5344:    11 - Follow-ups found: the camera looks down past the yard into a flat grey void (the physical sky's ground); a ground beyond the yard needs an audited kit tile. The R1 review brief is docs/checks/R1-REVIEW-PROMPT.md.
5345:    12 - L2 exact checks are drafted; they are committed to docs/checks/ separately after the R1 review, for the founder to approve before L2 is built.
5346:    13 
5347:    14 ## Session 5, part 2: L1 built
5348:     1 extends SceneTree
5349:     2 ## Look audit for the L1 home base lighting (R1, docs/REALISM-GROWTH-PLAN.md). Run:
5350:     3 ##   <godot console exe> --headless --path client --script res://harness/look_audit.gd [-- --control]
5351:     4 ## Checks the environment and sun that RWHomeBase.build_environment() and build_sun() give the scene:
5352:     5 ##   - the background is a sky drawn by a PhysicalSkyMaterial (built in; no downloaded file);
5353:     6 ##   - ambient and reflected light come from that sky, not from a flat colour;
5354:     7 ##   - filmic tone map; SSAO, SDFGI and glow on; fog on and light (density above 0, at most MAX_FOG);
5355:     8 ##   - the sun casts shadows with a soft edge (angular distance above 0).
5356:     9 ## This proves the settings, not the look; the filmed checkpoint frames carry the look.
5357:    10 ## `--control` plants one change per setting and fails unless each raises its own named finding.
5358:    11 ## Exit 0 = pass, 1 = a check failed, 2 = could not run.
5359:    12 
5360:    13 const MAX_FOG := 0.01
5361:    14 
5362:    15 var fails: Array[String] = []
5363:    16 
5364:    17 
5365:    18 func _fail(msg: String) -> void:
5366:    19 	fails.append(msg)
5367:    20 	printerr("FAIL: ", msg)
5368:    21 
5369:    22 
5370:    23 func _init() -> void:
5371:    24 	var env_node := RWHomeBase.build_environment()
5372:    25 	var sun := RWHomeBase.build_sun()
5373:    26 	if env_node.environment == null:
5374:    27 		printerr("environment missing: ", RWHomeBase.ENVIRONMENT)
5375:    28 		env_node.free()
5376:    29 		sun.free()
5377:    30 		quit(2)
5378:    31 		return
5379:    32 	audit(env_node.environment, sun, "home base")
5380:    33 	if "--control" in OS.get_cmdline_user_args():
5381:    34 		_controls(env_node.environment, sun)
5382:    35 	env_node.free()
5383:    36 	sun.free()
5384:    37 	if fails.is_empty():
5385:    38 		print("LOOK AUDIT: PASS")
5386:    39 		quit(0)
5387:    40 	else:
5388:    41 		print("LOOK AUDIT: FAIL (", fails.size(), " problems)")
5389:    42 		quit(1)
5390:    43 
5391:    44 
5392:    45 func audit(env: Environment, sun: DirectionalLight3D, label: String) -> void:
5393:    46 	if env.background_mode != Environment.BG_SKY or env.sky == null:
5394:    47 		_fail("%s: background is not a sky" % label)
5395:    48 	elif not env.sky.sky_material is PhysicalSkyMaterial:
5396:    49 		_fail("%s: sky is not drawn by a PhysicalSkyMaterial" % label)
5397:    50 	if env.ambient_light_source != Environment.AMBIENT_SOURCE_SKY:
5398:    51 		_fail("%s: ambient light does not come from the sky" % label)
5399:    52 	if env.reflected_light_source != Environment.REFLECTION_SOURCE_SKY:
5400:    53 		_fail("%s: reflections do not come from the sky" % label)
5401:    54 	if env.tonemap_mode != Environment.TONE_MAPPER_FILMIC:
5402:    55 		_fail("%s: tone map is not filmic" % label)
5403:    56 	if not env.ssao_enabled:
5404:    57 		_fail("%s: SSAO is off" % label)
5405:    58 	if not env.sdfgi_enabled:
5406:    59 		_fail("%s: SDFGI is off" % label)
5407:    60 	if not env.glow_enabled:
5408:    61 		_fail("%s: glow is off" % label)
5409:    62 	if not env.fog_enabled:
5410:    63 		_fail("%s: fog is off" % label)
5411:    64 	elif env.fog_density <= 0.0 or env.fog_density > MAX_FOG:
5412:    65 		_fail("%s: fog density %.4f is not in (0, %.2f]" % [label, env.fog_density, MAX_FOG])
5413:    66 	if not sun.shadow_enabled:
5414:    67 		_fail("%s: sun casts no shadows" % label)
5415:    68 	if sun.light_angular_distance <= 0.0:
5416:    69 		_fail("%s: sun shadows have a hard edge (angular distance 0)" % label)
5417:    70 
5418:    71 
5419:    72 func _controls(base_env: Environment, base_sun: DirectionalLight3D) -> void:
5420:    73 	var before := fails.size()
5421:    74 	audit(base_env, base_sun, "<control baseline>")
5422:    75 	if fails.size() != before:
5423:    76 		_fail("control baseline: the unchanged environment produced findings")
5424:    77 	var cases := [
5425:    78 		["flat colour background", func(e: Environment, _s: DirectionalLight3D) -> void: e.background_mode = Environment.BG_COLOR, "background is not a sky"],
5426:    79 		["procedural sky instead of physical", func(e: Environment, _s: DirectionalLight3D) -> void: e.sky.sky_material = ProceduralSkyMaterial.new(), "PhysicalSkyMaterial"],
5427:    80 		["flat ambient colour", func(e: Environment, _s: DirectionalLight3D) -> void: e.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR, "ambient light"],
5428:    81 		["reflections off", func(e: Environment, _s: DirectionalLight3D) -> void: e.reflected_light_source = Environment.REFLECTION_SOURCE_DISABLED, "reflections"],
5429:    82 		["linear tone map", func(e: Environment, _s: DirectionalLight3D) -> void: e.tonemap_mode = Environment.TONE_MAPPER_LINEAR, "tone map"],
5430:    83 		["SSAO off", func(e: Environment, _s: DirectionalLight3D) -> void: e.ssao_enabled = false, "SSAO is off"],
5431:    84 		["SDFGI off", func(e: Environment, _s: DirectionalLight3D) -> void: e.sdfgi_enabled = false, "SDFGI is off"],
5432:    85 		["glow off", func(e: Environment, _s: DirectionalLight3D) -> void: e.glow_enabled = false, "glow is off"],
5433:    86 		["fog off", func(e: Environment, _s: DirectionalLight3D) -> void: e.fog_enabled = false, "fog is off"],
5434:    87 		["fog thick enough to hide the yard", func(e: Environment, _s: DirectionalLight3D) -> void: e.fog_density = 0.05, "fog density"],
5435:    88 		["sun shadows off", func(_e: Environment, s: DirectionalLight3D) -> void: s.shadow_enabled = false, "no shadows"],
5436:    89 		["hard-edged sun shadows", func(_e: Environment, s: DirectionalLight3D) -> void: s.light_angular_distance = 0.0, "hard edge"],
5437:    90 	]
5438:    91 	for c in cases:
5439:    92 		var env: Environment = base_env.duplicate(true)
5440:    93 		var sun: DirectionalLight3D = base_sun.duplicate()
5441:    94 		(c[1] as Callable).call(env, sun)
5442:    95 		var from := fails.size()
5443:    96 		audit(env, sun, "<control: %s>" % c[0])
5444:    97 		var found := false
5445:    98 		for i in range(from, fails.size()):
5446:    99 			if fails[i].contains(c[2]):
5447:   100 				found = true
5448:   101 		fails.resize(from)
5449:   102 		sun.free()
5450:   103 		if found:
5451:   104 			print("control %s: caught" % c[0])
5452:   105 		else:
5453:   106 			_fail("control not caught: %s (no finding containing '%s')" % [c[0], c[2]])
5454: 
5455: 
5456: 
5457:  succeeded in 3219ms:
5458: WARNING: The path :NUL is a reserved Windows system pipe, so it can't be used for creating files.
5459:    at: open_internal (drivers/windows/file_access_windows.cpp:105)
5460: ERROR: Failed to open log file for writing: NUL
5461:    at: rotate_file (core/io/logger.cpp:169)
5462: Godot Engine v4.7.2.stable.official.ed1daf0bf - https://godotengine.org
5463: 
5464: {"chunks":281,"decoded":281,"first_bad":null,"min_colours":116}
5465: ERROR: Failed to read the root certificate store.
5466:    at: get_system_ca_certificates (platform/windows/os_windows.cpp:2582)
5467: 
5468: web search: 
5469: web search: site.docs.godotengine.org ambient_light_sky_contribution 0 ambient_light_color Environment sky
5470: web search: 
5471: web search: https://docs.godotengine.org/en/stable/classes/class_environment.html#class-environment-property-ambient-light-sky-contribution
5472: exec
5473: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$env:PYTHONDONTWRITEBYTECODE='"'1'; @'
5474: import sys, json, pathlib
5475: sys.path.insert(0, str(pathlib.Path.cwd()/'tools'))
5476: import run_level as rl
5477: base=pathlib.Path.cwd()
5478: run=str(base/'client/harness/runs/l1-home-base.json')
5479: record=str(base/'receipts/R1/l1-home-base.record.json')
5480: evidence=str(base/'receipts/R1/l1-home-base.service-evidence.json')
5481: problems=rl.check_completion.check(run,record,evidence,0,attempts_before=0)
5482: print('COMPLETION:', 'PASS' if not problems else problems)
5483: rec=json.loads(pathlib.Path(record).read_text())
5484: spec=json.loads(pathlib.Path(run).read_text())
5485: problems=rl.check_display(spec,rec)
5486: print('DISPLAY:', 'PASS' if not problems else problems)
5487: for cp in spec['checkpoints']:
5488:     p=base/'receipts/R1/checkpoints'/f\"{cp['name']}.png\"
5489:     print('PNG',cp['name'],rl.png_check(str(p)))
5490: print('AVI FRAME COUNTS',rl.avi_frames(str(base/'receipts/R1/run.avi')))
5491: code=(base/'client/harness/look_audit.gd').read_text()
5492: body=code[code.index('func audit('):code.index('func _controls(')]
5493: for prop in ['ambient_light_sky_contribution','ambient_light_color','tonemap_exposure','ssao_intensity','light_energy','directional_shadow_max_distance']:
5494:     print('AUDIT READS',prop,prop in body)
5495: '@ | python -B -" in C:\Users\Disaster Recovery 4\restoration-world-r0
5496: exec
5497: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "& 'C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe' --headless --log-file NUL --path client --script res://harness/material_audit.gd -- --control" in C:\Users\Disaster Recovery 4\restoration-world-r0
5498:  succeeded in 696ms:
5499: WARNING: The path :NUL is a reserved Windows system pipe, so it can't be used for creating files.
5500:    at: open_internal (drivers/windows/file_access_windows.cpp:105)
5501: ERROR: Failed to open log file for writing: NUL
5502:    at: rotate_file (core/io/logger.cpp:169)
5503: Godot Engine v4.7.2.stable.official.ed1daf0bf - https://godotengine.org
5504: 
5505: checked res://assets/materials/concrete_floor.tres
5506: checked res://assets/materials/beige_wall.tres
5507: checked res://assets/materials/equipment_paint.tres (untextured)
5508: checked <control: good in-memory material>
5509: FAIL: <control: ARM map in the albedo slot>: albedo slot holds res://assets/textures/beige_wall_001_arm_1k.jpg, expected res://assets/textures/beige_wall_001_diff_1k.jpg
5510: checked <control: ARM map in the albedo slot>
5511: control ARM map in the albedo slot: caught
5512: FAIL: <control: normal mapping off>: normal mapping disabled
5513: checked <control: normal mapping off>
5514: control normal mapping off: caught
5515: FAIL: <control: normal map from another asset>: normal slot holds res://assets/textures/anti_slip_concrete_nor_gl_1k.jpg, expected res://assets/textures/beige_wall_001_nor_gl_1k.jpg
5516: checked <control: normal map from another asset>
5517: control normal map from another asset: caught
5518: FAIL: <control: wrong UV scale>: uv1_scale[0]=1.000000, expected 1/3.00 m = 0.333333
5519: FAIL: <control: wrong UV scale>: uv1_scale[1]=1.000000, expected 1/3.00 m = 0.333333
5520: FAIL: <control: wrong UV scale>: uv1_scale[2]=1.000000, expected 1/3.00 m = 0.333333
5521: checked <control: wrong UV scale>
5522: control wrong UV scale: caught
5523: FAIL: <control: triplanar on>: triplanar on; kit UVs are authored in metres
5524: checked <control: triplanar on>
5525: control triplanar on: caught
5526: FAIL: <control: tiling off>: texture_repeat off; tiling disabled
5527: checked <control: tiling off>
5528: control tiling off: caught
5529: FAIL: <control: empty ORM slot>: orm slot is empty
5530: checked <control: empty ORM slot>
5531: control empty ORM slot: caught
5532: FAIL: <control: normal_scale 0>: normal_scale 0.000000, expected 1 (the publisher's normal map as shipped)
5533: checked <control: normal_scale 0>
5534: control normal_scale 0: caught
5535: FAIL: <control: untextured material with a texture>: untextured material has a texture in its slot 0
5536: checked <control: untextured material with a texture> (untextured)
5537: control untextured material with a texture: caught
5538: FAIL: <control: normal map Y inverted on import>: normal import process/normal_map_invert_y is true, expected false
5539: control normal map Y inverted on import: caught
5540: FAIL: <control: roughness channel remapped on import>: normal import process/channel_remap/green is 2, expected 1
5541: control roughness channel remapped on import: caught
5542: FAIL: <control: mipmaps off on import>: normal import mipmaps/generate is false, expected true
5543: control mipmaps off on import: caught
5544: MATERIAL AUDIT: PASS (3 materials)
5545: ERROR: Failed to read the root certificate store.
5546:    at: get_system_ca_certificates (platform/windows/os_windows.cpp:2582)
5547: 
5548:  succeeded in 3832ms:
5549: COMPLETION: PASS
5550: DISPLAY: PASS
5551: PNG wide None
5552: PNG office None
5553: PNG equipment-bay None
5554: AVI FRAME COUNTS (281, 281)
5555: AUDIT READS ambient_light_sky_contribution False
5556: AUDIT READS ambient_light_color False
5557: AUDIT READS tonemap_exposure False
5558: AUDIT READS ssao_intensity False
5559: AUDIT READS light_energy False
5560: AUDIT READS directional_shadow_max_distance False
5561: 
5562: codex
5563: I found a checker bypass: the audit checks the ambient-light source enum, but not the sky-contribution setting. Godot allows zero sky contribution to use constant ambient color while the enum stays �?oSky,�?? so that case passes the audit by source inspection. The committed configuration passes the existing controls, completion and display checks, and all 281 film frames decode. I�?Tll report the bypass as blocking and keep the visual and diagnostic limits separate.
5564: exec
5565: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$env:PYTHONDONTWRITEBYTECODE='"'1'; @'
5566: import pathlib,json
5567: r=json.loads(pathlib.Path('receipts/R1/l1-home-base.record.json').read_text())
5568: for i,x in enumerate(r['results'],1):
5569:     print(i,json.dumps(x))
5570: print('responses',json.dumps(r['responses']))
5571: print('run identity',r['run_id'],r['run_file_sha256'],r['godot_version'])
5572: '@ | python -B -; git rev-parse HEAD; git status --short" in C:\Users\Disaster Recovery 4\restoration-world-r0
5573:  succeeded in 416ms:
5574: 1 {"actual": null, "assertion": {"after_action": 0.0, "equals": null, "path": "business"}, "passed": true}
5575: 2 {"actual": null, "assertion": {"after_action": 0.0, "equals": null, "path": "homeBase"}, "passed": true}
5576: 3 {"actual": 200, "assertion": {"after_action": 1.0, "equals": 200.0, "response": "status"}, "passed": true}
5577: 4 {"actual": "Fictional Restorers Pty Ltd", "assertion": {"after_action": 1.0, "equals": "Fictional Restorers Pty Ltd", "path": "business.name"}, "passed": true}
5578: 5 {"actual": "AU", "assertion": {"after_action": 1.0, "equals": "AU", "path": "business.address.country"}, "passed": true}
5579: 6 {"actual": "QLD", "assertion": {"after_action": 1.0, "equals": "QLD", "path": "business.address.region"}, "passed": true}
5580: 7 {"actual": "4006", "assertion": {"after_action": 1.0, "equals": "4006", "path": "business.address.postcode"}, "passed": true}
5581: 8 {"actual": "AUD", "assertion": {"after_action": 1.0, "equals": "AUD", "path": "business.currency"}, "passed": true}
5582: 9 {"actual": "Australia/Brisbane", "assertion": {"after_action": 1.0, "equals": "Australia/Brisbane", "path": "business.timeZone"}, "passed": true}
5583: 10 {"actual": 0.0, "assertion": {"after_action": 1.0, "equals": 0.0, "path": "business.stats.reputation"}, "passed": true}
5584: 11 {"actual": 0.0, "assertion": {"after_action": 1.0, "equals": 0.0, "path": "business.stats.businessCredits"}, "passed": true}
5585: 12 {"actual": 0.0, "assertion": {"after_action": 1.0, "equals": 0.0, "path": "business.stats.capability"}, "passed": true}
5586: 13 {"actual": 0.0, "assertion": {"after_action": 1.0, "equals": 0.0, "path": "business.stats.industryContribution"}, "passed": true}
5587: 14 {"actual": [{"id": "office", "label": "Office"}, {"id": "dispatch", "label": "Dispatch"}, {"id": "equipment-bay", "label": "Equipment bay"}, {"id": "vehicle-area", "label": "Vehicle area"}, {"id": "drying-storage", "label": "Drying storage"}], "assertion": {"after_action": 1.0, "equals": [{"id": "office", "label": "Office"}, {"id": "dispatch", "label": "Dispatch"}, {"id": "equipment-bay", "label": "Equipment bay"}, {"id": "vehicle-area", "label": "Vehicle area"}, {"id": "drying-storage", "label": "Drying storage"}], "path": "homeBase.areas"}, "passed": true}
5588: 15 {"actual": 1.0, "assertion": {"after_action": 1.0, "equals": 1.0, "path": "revision"}, "passed": true}
5589: 16 {"actual": "briefing", "assertion": {"after_action": 1.0, "equals": "briefing", "path": "stage"}, "passed": true}
5590: 17 {"actual": 400, "assertion": {"after_action": 2.0, "equals": 400.0, "response": "status"}, "passed": true}
5591: 18 {"actual": "invalid-address", "assertion": {"after_action": 2.0, "equals": "invalid-address", "response": "code"}, "passed": true}
5592: 19 {"actual": "country-outside-au-nz", "assertion": {"after_action": 2.0, "equals": "country-outside-au-nz", "response": "reason"}, "passed": true}
5593: 20 {"actual": 1.0, "assertion": {"after_action": 2.0, "equals": 1.0, "path": "revision"}, "passed": true}
5594: 21 {"actual": "Fictional Restorers Pty Ltd", "assertion": {"after_action": 2.0, "equals": "Fictional Restorers Pty Ltd", "path": "business.name"}, "passed": true}
5595: 22 {"actual": 400, "assertion": {"after_action": 3.0, "equals": 400.0, "response": "status"}, "passed": true}
5596: 23 {"actual": "invalid-command", "assertion": {"after_action": 3.0, "equals": "invalid-command", "response": "code"}, "passed": true}
5597: 24 {"actual": 1.0, "assertion": {"after_action": 3.0, "equals": 1.0, "path": "revision"}, "passed": true}
5598: 25 {"actual": 409, "assertion": {"after_action": 4.0, "equals": 409.0, "response": "status"}, "passed": true}
5599: 26 {"actual": "invalid-stage", "assertion": {"after_action": 4.0, "equals": "invalid-stage", "response": "code"}, "passed": true}
5600: 27 {"actual": 1.0, "assertion": {"after_action": 4.0, "equals": 1.0, "path": "revision"}, "passed": true}
5601: 28 {"actual": "AU", "assertion": {"after_action": 4.0, "equals": "AU", "path": "business.address.country"}, "passed": true}
5602: 29 {"actual": "simulation", "assertion": {"after_action": 4.0, "equals": "simulation", "path": "source"}, "passed": true}
5603: 30 {"actual": "not-assessed", "assertion": {"after_action": 4.0, "equals": "not-assessed", "path": "professionalEvidence"}, "passed": true}
5604: responses [{"code": "", "reason": "", "replayed": false, "status": 200}, {"code": "invalid-address", "reason": "country-outside-au-nz", "replayed": false, "status": 400}, {"code": "invalid-command", "reason": "", "replayed": false, "status": 400}, {"code": "invalid-stage", "reason": "", "replayed": false, "status": 409}]
5605: run identity l1-home-base 6a48f42e49ba37005e3b613f78d0b1a9d8e344d606cd0a2fbf79e36d43df3781 4.7.2-stable (official)
5606: 2fb38cfc00b1bac6844461d665629aa54bc09b65
5607: ?? receipts/R1/round1-codex.md
5608: 
5609: codex
5610: 1. **BLOCKING �?" Flat ambient lighting can pass the look audit.**  
5611:    **Input:** Keep `ambient_light_source = AMBIENT_SOURCE_SKY`, but set `ambient_light_sky_contribution = 0.0` and a nonzero `ambient_light_color`.  
5612:    **Expected:** Reject ambient illumination supplied entirely by constant color.  
5613:    **Actual:** [look_audit.gd:50](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/look_audit.gd:50>) checks only the source enum; neither changed property is inspected, so the audit still passes by source inspection. [Godot documents](https://docs.godotengine.org/en/stable/classes/class_environment.html#class-environment-property-ambient-light-sky-contribution) that zero sky contribution supplies ambient illumination from the constant ambient light. The mutated Godot case was not executed. Require positive sky contribution and add its own control.
5614: 
5615: 2. **NOTE �?" Wide checkpoint preserves readability but remains visibly artificial.**  
5616:    **Input:** `receipts/R1/checkpoints/wide.png` compared with `receipts/L1/checkpoints/wide.png`.  
5617:    **Expected:** Improved lighting with all five areas, labels and HUD readable.  
5618:    **Actual:** Doorway and interior shadows are stronger; all five labels survive. Their fill is grayer, but outlines remain readable, and the HUD remains clear. The roofless cutaway floats against nearly uniform gray rather than a recognizable sky. Empty areas, repeated floor texture and primitive equipment still make it read as a diagram. This supports incremental lighting improvement, not the photographic expectation in [REALISM-GROWTH-PLAN.md:33](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/REALISM-GROWTH-PLAN.md:33>).
5619: 
5620: 3. **NOTE �?" Office checkpoint gains depth without a new visibility loss.**  
5621:    **Input:** Corresponding R1 and L1 `office.png` frames, using the unchanged view at [home_base.gd:48](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/levels/l1_home_base/home_base.gd:48>).  
5622:    **Expected:** Stronger lighting without hiding labels or equipment.  
5623:    **Actual:** Wall shadows separate illuminated and shaded floor more clearly. Previously black equipment silhouettes gain visible faces. Shaded areas are darker but distinguishable. Drying storage remains cropped at the right edge in both versions; this is an existing framing limitation.
5624: 
5625: 4. **NOTE �?" Equipment checkpoint improves prop faces; effect attribution remains limited.**  
5626:    **Input:** Corresponding R1 and L1 `equipment-bay.png` frames, using [home_base.gd:49](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/levels/l1_home_base/home_base.gd:49>).  
5627:    **Expected:** Readable equipment, visible shadows, occlusion and indirect illumination.  
5628:    **Actual:** Yellow air movers remain clear; formerly black props acquire distinct faces and top details. Drying-storage props have low contrast against the darker floor. Dispatch is clipped in both versions. Contact darkening is consistent with AO and brighter prop faces with indirect fill, but these PNGs cannot isolate SSAO or SDFGI. Broad shadow edges still look fairly sharp.
5629: 
5630: 5. **NOTE �?" Existing controls work, but �?oeach setting�?? overstates coverage.**  
5631:    **Input:** Run `look_audit.gd --control` on the committed configuration.  
5632:    **Expected:** Clean baseline and twelve defects caught for their own reasons.  
5633:    **Actual:** Exit 0, twelve named defects caught. Flat-background mode, color-source ambient and zero-angular-distance shadows are rejected. The audit uses the same factories the scene adds at [home_base.gd:71](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/levels/l1_home_base/home_base.gd:71>). However, [look_audit.gd:45](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/look_audit.gd:45>) does not check exposure, effect intensities, sun color/energy or shadow distance. Those values can change without a finding; the flat-ambient bypass is finding 1.
5634: 
5635: 6. **NOTE �?" Scene scope and unchanged L1 checks are supported.**  
5636:    **Input:** Diff against `71afd2a`, current audits and R1 run evidence.  
5637:    **Expected:** Lighting changes preserve geometry, materials, camera, HUD, labels and service rules.  
5638:    **Actual:** Those scene components are unchanged. The service is clean at `b21b932255ce41049cf503cf0b06f58804323dae`. Scene audit passes with 55 meshes, 1,032 triangles and fifteen controls; material audit passes with twelve controls. Completion, display and PNG checks pass: four actions, thirty assertions and three checkpoints. All 281 film frames decode, and the film hash matches [level-run.json:19](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/R1/level-run.json:19>). Filming used `a4ccdd5`; only receipt files changed afterward. The supplied [phase4-check.txt:160](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/phase4-check.txt:160>) records PASS; the full gate was not independently rerun.
5639: 
5640: 7. **NOTE �?" Performance exceeds both thresholds with disclosed baseline interference.**  
5641:    **Input:** Before/after benchmark receipts.  
5642:    **Expected:** Matching measurement settings and after results above 60 fps average / 45 fps one-percent low.  
5643:    **Actual:** Both record the same adapter, release mode, engine, renderer, resolution, uncapped/vsync-off method, 60-second warm-up and 300-second measurement. Results fall from **144.9 / 138.2** to **104.6 / 92.5 fps**, with zero stalls. Two overlapping baseline audits are disclosed at [HANDOFF.md:9](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/HANDOFF.md:9>). Thresholds pass. The receipts omit exported-build digests, limiting independent binary identification.
5644: 
5645: 8. **NOTE �?" The shorter timeout preserves acceptance requirements.**  
5646:    **Input:** A filmed client stalls beyond 180 seconds.  
5647:    **Expected:** Stop its process tree and reject an incomplete run.  
5648:    **Actual:** A mocked timeout exercised `taskkill /T /F`, collected termination output and returned failure. [run_level.py:386](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/run_level.py:386>) retains completion, display and film validation. No acceptance requirement is weakened. The stall cause remains explicitly undiscovered.
5649: 
5650: 9. **NOTE �?" �?oRUN STEP around every wait�?? is inaccurate.**  
5651:    **Input:** Stall during the first command send or subsequent refresh.  
5652:    **Expected:** The claimed paired diagnostics identify the wait.  
5653:    **Actual:** [run_executor.gd:85](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/debug/run_executor.gd:85>) and line 95 lack paired logging; service verification and setup waits also lack it. Existing traces cover camera/capture waits. Instrument the remaining waits or narrow the claim at [HANDOFF.md:10](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/HANDOFF.md:10>).
5654: 
5655: 10. **NOTE �?" Asset provenance is supported; the plan�?Ts sky choice differs.**  
5656:     **Input:** R1 asset diff and [ASSET_LOG.md:10](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/assets/ASSET_LOG.md:10>).  
5657:     **Expected:** Accurate provenance, no spend or unauthorized external activity.  
5658:     **Actual:** R1 uses a handwritten resource and Godot�?Ts built-in physical sky; existing meshes and textures are unchanged. No R1 download, purchase, external asset generation, credential or publishing change appears in the evidence. Run data remains fictional. Provenance is accurate, although �?ochecks every setting�?? needs narrowing. The built-in sky is documented in the review brief but differs from the Poly Haven HDRI specified at plan line 45. No files were changed during this review.
5659: 
5660: VERDICT: BLOCKED
5661: REVIEWED-HEAD: 2fb38cfc00b1bac6844461d665629aa54bc09b65
5662: tokens used
5663: 107,607
5664: 1. **BLOCKING �?" Flat ambient lighting can pass the look audit.**  
5665:    **Input:** Keep `ambient_light_source = AMBIENT_SOURCE_SKY`, but set `ambient_light_sky_contribution = 0.0` and a nonzero `ambient_light_color`.  
5666:    **Expected:** Reject ambient illumination supplied entirely by constant color.  
5667:    **Actual:** [look_audit.gd:50](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/look_audit.gd:50>) checks only the source enum; neither changed property is inspected, so the audit still passes by source inspection. [Godot documents](https://docs.godotengine.org/en/stable/classes/class_environment.html#class-environment-property-ambient-light-sky-contribution) that zero sky contribution supplies ambient illumination from the constant ambient light. The mutated Godot case was not executed. Require positive sky contribution and add its own control.
5668: 
5669: 2. **NOTE �?" Wide checkpoint preserves readability but remains visibly artificial.**  
5670:    **Input:** `receipts/R1/checkpoints/wide.png` compared with `receipts/L1/checkpoints/wide.png`.  
5671:    **Expected:** Improved lighting with all five areas, labels and HUD readable.  
5672:    **Actual:** Doorway and interior shadows are stronger; all five labels survive. Their fill is grayer, but outlines remain readable, and the HUD remains clear. The roofless cutaway floats against nearly uniform gray rather than a recognizable sky. Empty areas, repeated floor texture and primitive equipment still make it read as a diagram. This supports incremental lighting improvement, not the photographic expectation in [REALISM-GROWTH-PLAN.md:33](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/REALISM-GROWTH-PLAN.md:33>).
5673: 
5674: 3. **NOTE �?" Office checkpoint gains depth without a new visibility loss.**  
5675:    **Input:** Corresponding R1 and L1 `office.png` frames, using the unchanged view at [home_base.gd:48](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/levels/l1_home_base/home_base.gd:48>).  
5676:    **Expected:** Stronger lighting without hiding labels or equipment.  
5677:    **Actual:** Wall shadows separate illuminated and shaded floor more clearly. Previously black equipment silhouettes gain visible faces. Shaded areas are darker but distinguishable. Drying storage remains cropped at the right edge in both versions; this is an existing framing limitation.
5678: 
5679: 4. **NOTE �?" Equipment checkpoint improves prop faces; effect attribution remains limited.**  
5680:    **Input:** Corresponding R1 and L1 `equipment-bay.png` frames, using [home_base.gd:49](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/levels/l1_home_base/home_base.gd:49>).  
5681:    **Expected:** Readable equipment, visible shadows, occlusion and indirect illumination.  
5682:    **Actual:** Yellow air movers remain clear; formerly black props acquire distinct faces and top details. Drying-storage props have low contrast against the darker floor. Dispatch is clipped in both versions. Contact darkening is consistent with AO and brighter prop faces with indirect fill, but these PNGs cannot isolate SSAO or SDFGI. Broad shadow edges still look fairly sharp.
5683: 
5684: 5. **NOTE �?" Existing controls work, but �?oeach setting�?? overstates coverage.**  
5685:    **Input:** Run `look_audit.gd --control` on the committed configuration.  
5686:    **Expected:** Clean baseline and twelve defects caught for their own reasons.  
5687:    **Actual:** Exit 0, twelve named defects caught. Flat-background mode, color-source ambient and zero-angular-distance shadows are rejected. The audit uses the same factories the scene adds at [home_base.gd:71](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/levels/l1_home_base/home_base.gd:71>). However, [look_audit.gd:45](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/look_audit.gd:45>) does not check exposure, effect intensities, sun color/energy or shadow distance. Those values can change without a finding; the flat-ambient bypass is finding 1.
5688: 
5689: 6. **NOTE �?" Scene scope and unchanged L1 checks are supported.**  
5690:    **Input:** Diff against `71afd2a`, current audits and R1 run evidence.  
5691:    **Expected:** Lighting changes preserve geometry, materials, camera, HUD, labels and service rules.  
5692:    **Actual:** Those scene components are unchanged. The service is clean at `b21b932255ce41049cf503cf0b06f58804323dae`. Scene audit passes with 55 meshes, 1,032 triangles and fifteen controls; material audit passes with twelve controls. Completion, display and PNG checks pass: four actions, thirty assertions and three checkpoints. All 281 film frames decode, and the film hash matches [level-run.json:19](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/R1/level-run.json:19>). Filming used `a4ccdd5`; only receipt files changed afterward. The supplied [phase4-check.txt:160](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/phase4-check.txt:160>) records PASS; the full gate was not independently rerun.
5693: 
5694: 7. **NOTE �?" Performance exceeds both thresholds with disclosed baseline interference.**  
5695:    **Input:** Before/after benchmark receipts.  
5696:    **Expected:** Matching measurement settings and after results above 60 fps average / 45 fps one-percent low.  
5697:    **Actual:** Both record the same adapter, release mode, engine, renderer, resolution, uncapped/vsync-off method, 60-second warm-up and 300-second measurement. Results fall from **144.9 / 138.2** to **104.6 / 92.5 fps**, with zero stalls. Two overlapping baseline audits are disclosed at [HANDOFF.md:9](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/HANDOFF.md:9>). Thresholds pass. The receipts omit exported-build digests, limiting independent binary identification.
5698: 
5699: 8. **NOTE �?" The shorter timeout preserves acceptance requirements.**  
5700:    **Input:** A filmed client stalls beyond 180 seconds.  
5701:    **Expected:** Stop its process tree and reject an incomplete run.  
5702:    **Actual:** A mocked timeout exercised `taskkill /T /F`, collected termination output and returned failure. [run_level.py:386](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/run_level.py:386>) retains completion, display and film validation. No acceptance requirement is weakened. The stall cause remains explicitly undiscovered.
5703: 
5704: 9. **NOTE �?" �?oRUN STEP around every wait�?? is inaccurate.**  
5705:    **Input:** Stall during the first command send or subsequent refresh.  
5706:    **Expected:** The claimed paired diagnostics identify the wait.  
5707:    **Actual:** [run_executor.gd:85](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/debug/run_executor.gd:85>) and line 95 lack paired logging; service verification and setup waits also lack it. Existing traces cover camera/capture waits. Instrument the remaining waits or narrow the claim at [HANDOFF.md:10](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/HANDOFF.md:10>).
5708: 
5709: 10. **NOTE �?" Asset provenance is supported; the plan�?Ts sky choice differs.**  
5710:     **Input:** R1 asset diff and [ASSET_LOG.md:10](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/assets/ASSET_LOG.md:10>).  
5711:     **Expected:** Accurate provenance, no spend or unauthorized external activity.  
5712:     **Actual:** R1 uses a handwritten resource and Godot�?Ts built-in physical sky; existing meshes and textures are unchanged. No R1 download, purchase, external asset generation, credential or publishing change appears in the evidence. Run data remains fictional. Provenance is accurate, although �?ochecks every setting�?? needs narrowing. The built-in sky is documented in the review brief but differs from the Poly Haven HDRI specified at plan line 45. No files were changed during this review.
5713: 
5714: VERDICT: BLOCKED
5715: REVIEWED-HEAD: 2fb38cfc00b1bac6844461d665629aa54bc09b65
5716: 
5717: REVIEWED-HEAD: 2fb38cfc00b1bac6844461d665629aa54bc09b65
FILE: client/assets/ASSET_LOG.md
   1: # Asset log (Phase 5, UNI-2952)
   2: 
   3: Every asset: source, licence, spend. Brief decision 13: free inference only, no overage, no metered or rented compute. Nothing here cost money.
   4: 
   5: | Asset | Source | Licence | Check |
   6: |---|---|---|---|
   7: | client/assets/kit/*.glb (5 room-kit pieces) | tools/build_room_kit.py, Blender 4.5, primitives | project-owned, no third-party content | kit-manifest.json: triangles, sha256 |
   8: | client/assets/equipment/*.glb (air mover, dehumidifier, moisture meter) | tools/build_equipment.py, Blender 4.5, primitives | project-owned, no third-party content | equipment-manifest.json: triangles, sha256 |
   9: | client/assets/theme/hud_theme.tres | written by hand | project-owned | loads as Theme in headless Godot |
  10: | client/assets/environment/training_room_env.tres | written by hand; R1 (12 Oct 2026): Godot's built-in PhysicalSkyMaterial sky, sky ambient and reflections, filmic tone map, SSAO, SDFGI, glow, light fog | project-owned; no downloaded sky file (a Poly Haven HDRI still needs the founder's word) | client/harness/look_audit.gd checks the sky, sky ambient share, reflections, tone map, SSAO, SDFGI, glow, fog and soft sun shadows (not exposure, strengths, sun colour or energy, shadow distance), thirteen controls |
  11: 
  12: | client/assets/textures/anti_slip_concrete_{diff,nor_gl,arm}_1k.jpg | Poly Haven asset `anti_slip_concrete` (Charlotte Baglioni), 1k jpg, https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/anti_slip_concrete/ | CC0 1.0 | textures-manifest.json: md5 equals the publisher's live md5 (tools/check_textures.py), sha256, bytes; physical size 2.5 m |
  13: | client/assets/textures/beige_wall_001_{diff,nor_gl,arm}_1k.jpg | Poly Haven asset `beige_wall_001` (Dimitrios Savva photography, Rico Cilliers processing), 1k jpg, https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/beige_wall_001/ | CC0 1.0 | same check; physical size 3 m |
  14: | client/assets/materials/equipment_paint.tres (L1) | written by hand (ORMMaterial3D, flat colour, no textures) | project-owned | material_audit.gd UNTEXTURED: every texture slot empty, roughness in 0..1, triplanar off; control: a texture in a slot is caught |
  15: | client/assets/materials/concrete_floor.tres, beige_wall.tres | written by hand (ORMMaterial3D: albedo = diff, ORM = arm, normal = nor_gl, uv1_scale = 1 / physical size, texture_repeat on) | project-owned; textures as above | client/harness/material_audit.gd in headless Godot: each slot bound to the canonical texture path and to the manifest entry's asset and map, 1024 px, UV scale, triplanar off, tiling on; each texture's .import leaves channels alone (identity channel remap, no normal Y inversion, no roughness remap, no size limit) and imports for 3D (mipmaps on, VRAM compressed); material inventory on disk must equal the audited set; `-- --control` plants ten single defects and each must raise its own finding |
  16: 
  17: Inventory totals (file sums, not an on-screen or resident-memory measurement; no scene instantiates the kit until L1): 8 meshes, 212 triangles derived from the GLB files by tools/check_kit.py (inventory ceiling 150,000); 6 textures, 2,911,397 bytes of source jpg (inventory ceiling 2 GB). Equipment props are hashed, parsed and counted by the same checker as the kit; they carry no UVs or textures yet.
  18: 
  19: Review A1 (receipts/roundA1-codex.md, reviewed head e4658ff) returned BLOCKED on four checker gaps: equipment files unchecked, triangle counts taken from the manifest, material slots bound by file name only, import settings unchecked. All four are closed by the checks described above; round A2 re-reviews them.
  20: 
  21: gltf-transform 4.5.1 `optimize` was run on all 8 meshes (compression off, no textures yet). It saved 0 to 4 bytes per file, so the originals stay. Re-run it once textures exist.
  22: 
  23: Session 5: the five kit meshes were rebuilt with UVs in world metres (1 UV unit = 1 m, tools/build_room_kit.py `uv_metres`), so one material tiles true to scale on every piece. gltf-transform `optimize` (compression off) re-run on the rebuilt kit saved 48 to 52 bytes per file; the originals stay. Textures are not embedded in the .glb files: Godot materials reference the six shared jpg files once, so nothing is duplicated per mesh.
  24: 
  25: Founder OK per texture file: RECORDED (commit 98ad4dd, "all six textures OK", 11 October 2026); textures-manifest.json carries `founder_ok` per file. The six files were present on disk when session 5 started (downloaded 11 Oct 19:11-19:12, no record of who or why); their bytes match Poly Haven's published md5, CC0, no spend.
  26: 
  27: L1 (UNI-2953): the home base scene (client/levels/l1_home_base/home_base.gd) places 55 instances of the kit and equipment files: 18 floor slabs, 15 walls, 6 door walls, 9 corner posts, 7 equipment props. On-screen total measured by client/harness/scene_audit.gd from the placed instances: 1,032 triangles (budget 150,000); the audit refuses any renderer other than MeshInstance3D and Label3D, so those instances are everything that draws. Six textures resident, 1024 px each, VRAM compressed. The vehicle area is a concrete slab with a label; no vehicle mesh exists yet. Follow-up found on the L1 frames: the dehumidifier prop renders dark from every side (its faces are likely inside-out in tools/build_equipment.py); not changed here because the equipment files are the reviewed Phase 5 artefacts.
  28: 
  29: Not done yet: equipment from "included free inference" (these props are procedural stand-ins); dehumidifier face orientation (above).
FILE: receipts/phase4/phase4-check.txt
   1: PASS service_tests_and_typecheck
   2: deprecated, please use `oxc` instead.[39m
   3: [33mThe plugin "vite-tsconfig-paths" is detected. Vite now supports tsconfig paths resolution natively via the [1mresolve.tsconfigPaths[22m option. You can remove the plugin and set [1mresolve.tsconfigPaths: true[22m in your Vite config instead.[39m
   4: [33m(!) Your Vite config uses features that are unsupported by `configLoader: 'native'`, which is planned to become the default in a future major version of Vite:
   5:   - `__dirname` (vitest.config.mts:80:25). Use `import.meta.dirname` instead
   6: Set `VITE_CONFIG_NATIVE_IGNORE_WARNING=true` to suppress this warning.[39m
   7: [2m12:53:51 am[22m [33m[1m[vite][22m[39m [33mwarning: `esbuild` option was specified by "vitest:project" plugin. This option is deprecated, please use `oxc` instead.[39m
   8: [33mThe plugin "vite-tsconfig-paths" is detected. Vite now supports tsconfig paths resolution natively via the [1mresolve.tsconfigPaths[22m option. You can remove the plugin and set [1mresolve.tsconfigPaths: true[22m in your Vite config instead.[39m
   9: [33m(!) Your Vite config uses features that are unsupported by `configLoader: 'native'`, which is planned to become the default in a future major version of Vite:
  10:   - `__dirname` (vitest.config.mts:80:25). Use `import.meta.dirname` instead
  11: Set `VITE_CONFIG_NATIVE_IGNORE_WARNING=true` to suppress this warning.[39m
  12: [2m12:53:52 am[22m [33m[1m[vite][22m[39m [33mwarning: `esbuild` option was specified by "vitest:project" plugin. This option is deprecated, please use `oxc` instead.[39m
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
  32: ok   res://harness/film_decode.gd
  33: ok   res://harness/look_audit.gd
  34: ok   res://harness/material_audit.gd
  35: ok   res://harness/probe.gd
  36: ok   res://harness/scene_audit.gd
  37: ok   res://levels/l1_home_base/home_base.gd
  38: ok   res://tests/test_rw_types.gd
  39: ok   res://tests_control/test_must_fail.gd
  40: ok   res://ui/hud.gd
  41: PARSE CHECK: ALL OK
  42: 
  43: PASS control_broken_script_fails_parse
  44: FAIL res://broken.gd
  45: 
  46: godot_console.exe : SCRIPT ERROR: Parse Error: Expected parameter name.
  47:     + CategoryInfo          : NotSpecified: (SCRIPT ERROR: P...parameter name.:String) [], RemoteException
  48:     + FullyQualifiedErrorId : NativeCommandError
  49: ERROR: Failed to load script "res://broken.gd" with error "Parse error".
  50: 
  51: 
  52: 
  53: PARSE CHECK: 1 FAILED
  54: 
  55: PASS gdunit_client_tests_pass
  56:  PASSED[0m[38;2;100;149;237m 5ms[0m
  57: [38;2;128;128;128m[0m
  58:   [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_hud_displayed_reads_the_labels_not_a_cache[0m[38;2;34;139;34m STARTED[0m[38;2;128;128;128m[0m
  59:   [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_hud_displayed_reads_the_labels_not_a_cache[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 5ms[0m
  60: [38;2;128;128;128m[0m
  61:   [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_hud_shows_only_values_the_service_holds[0m[38;2;34;139;34m STARTED[0m[38;2;128;128;128m[0m
  62:   [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_hud_shows_only_values_the_service_holds[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 5ms[0m
  63: [38;2;128;128;128m[0m
  64: [38;2;30;144;255mStatistics:[0m[38;2;128;128;128m 8 test cases | 0 errors | 0 failures | 0 flaky | 0 skipped | 0 orphans |[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 64ms[0m
  65: [38;2;128;128;128m[0m
  66: [38;2;128;128;128m[0m
  67: [38;2;30;144;255mOverall Summary:[0m[38;2;255;255;255m 8 test cases | 0 errors | 0 failures | 0 flaky | 0 skipped | 0 orphans |[0m
  68: [38;2;233;150;122mExecuted test suites: (1/1)[0m
  69: [38;2;233;150;122mExecuted test cases : (8/8)[0m
  70: [38;2;233;150;122mTotal execution time: 64ms[0m
  71: [38;2;255;255;255m [0m[38;2;100;149;237mOpen XML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_56/results.xml[0m
  72: [38;2;100;149;237mOpen HTML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_56/index.html[0m
  73: [38;2;233;150;122mExit code: 0[0m
  74: Run dispose test resources
  75: 
  76: PASS control_gdunit_reports_failure
  77: hook 'GdUnitHtmlTestReporter' installed.[0m
  78: [38;2;100;149;237mSession hook 'GdUnitXMLTestReporter' installed.[0m
  79: [38;2;0;206;209mRun Test Suite: [0m[38;2;250;235;215mres://tests_control/test_must_fail.gd[0m
  80:   [38;2;250;235;215mres://tests_control/test_must_fail.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_control_deliberately_fails[0m[38;2;34;139;34m STARTED[0m[38;2;128;128;128m[0m
  81:   [38;2;250;235;215mres://tests_control/test_must_fail.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_control_deliberately_fails[0m[38;2;178;34;34m[1m FAILED[0m[38;2;100;149;237m 5ms[0m
  82:   [38;2;0;206;209m[1m[4mReport:[0m
  83:   [38;2;128;128;128m[38;2;255;69;0mExpecting:[0m
  84:  [38;2;30;144;255m3[0m
  85:  but was
  86:  [38;2;30;144;255m2[0m[0m[38;2;173;216;230m	at 'test_control_deliberately_fails' in res://tests_control/test_must_fail.gd:7[0m[38;2;128;128;128m[0m
  87: [38;2;128;128;128m[0m
  88: [38;2;30;144;255mStatistics:[0m[38;2;128;128;128m 1 test cases | 0 errors | 1 failures | 0 flaky | 0 skipped | 0 orphans |[0m[38;2;178;34;34m[1m FAILED[0m[38;2;100;149;237m 11ms[0m
  89: [38;2;128;128;128m[0m
  90: [38;2;128;128;128m[0m
  91: [38;2;30;144;255mOverall Summary:[0m[38;2;255;255;255m 1 test cases | 0 errors | 1 failures | 0 flaky | 0 skipped | 0 orphans |[0m
  92: [38;2;233;150;122mExecuted test suites: (1/1)[0m
  93: [38;2;233;150;122mExecuted test cases : (1/1)[0m
  94: [38;2;233;150;122mTotal execution time: 11ms[0m
  95: [38;2;255;255;255m [0m[38;2;100;149;237mOpen XML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_57/results.xml[0m
  96: [38;2;100;149;237mOpen HTML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_57/index.html[0m
  97: [38;2;178;34;34mExit code: 100[0m
  98: Run dispose test resources
  99: 
 100: PASS completion_checker_unit_tests
 101: ....................................
 102: ----------------------------------------------------------------------
 103: Ran 36 tests in 0.374s
 104: 
 105: OK
 106: 
 107: PASS export_scan_and_exported_smoke_test
 108: PASS types_current_before_export
 109: PASS player_scan_clean
 110: PASS player_probe_ran
 111: PASS player_probe_every_route_failed
 112: PASS control_debug_scan_detects_console
 113: PASS control_debug_probe_reaches_each_route
 114: player probe attempts: {"boot_holds_console": false, "console_node_present": false, "console_script_exists": false, "console_script_loads": false, "debug_build_flag": false, "debug_dir_exists": false, "run_executor_script_exists": false, "toggle_key_opened_console": false}
 115: debug  probe attempts: {"boot_holds_console": true, "console_node_present": true, "console_script_exists": true, "console_script_loads": true, "debug_build_flag": true, "debug_dir_exists": true, "run_executor_script_exists": true, "toggle_key_opened_console": true}
 116: debug scan hits: ['res://debug/debug_console.gd.remap', 'res://debug/debug_console.gdc', 'res://debug/run_executor.gd.remap', 'res://debug/run_executor.gdc'] []
 117: EXPORT CHECK: PASS
 118: 
 119: PASS scripted_runs_accepted_and_live_control_refused
 120: ACCEPTED p4-smoke 
 121: ACCEPTED p4-negative 
 122: PASS control: debug client refuses to run against a live service
 123: RUN HARNESS: PASS
 124: 
 125: PASS control_forged_records_rejected_against_service_attempt_log
 126: PASS original smoke record accepted
 127: PASS original negative record accepted
 128: PASS F8 declared action changed, record rebound to the new file: rejected
 129: PASS F9 fabricated intermediate state: rejected
 130: PASS F10 rejected attempt missing from service evidence: rejected
 131: PASS F11 goto, hidden rejected reflect, second goto, then the run's actions: rejected
 132: PASS F12 a rejected privileged control (malformed /test/reset) logged after setup: rejected
 133: PASS F13 an attempt between the client launch and its setup: rejected
 134: PASS F14 assertion on an invented response field, record and run file rebound: rejected
 135: PASS F15 final_state differs from the service only by a nested true for 1: rejected
 136: PASS F16 assertion expecting a nested true, record rebound to it: rejected
 137: PASS F17 correct numeric expectation, recorded actual fabricated with a nested true: rejected
 138: PASS F18 run file, record and service evidence all hold an overflowing number: rejected
 139: PASS F19 run file, record and service evidence all hold an integer beyond 2^53: rejected
 140: PASS F20 run file writes 100.000000000000001 where the client read and sent 100: rejected
 141: PASS F21 a checkpoint at an action count the run can never reach: rejected
 142: PASS F22 run file repeats an object key: rejected
 143: FORGERY CONTROLS: PASS
 144: 
 145: PASS control_wrong_assertion_rejected
 146: REJECTED control-wrong-assertion ['client exited 1', 'assertion 1 fails on recomputation: {"after_action": 1, "path": "warehouse.availableCapacity", "equals": 60} actual=20.0']
 147: PASS control: debug client refuses to run against a live service
 148: RUN HARNESS: FAIL
 149: 
 150: PASS benchmark_runs_and_records
 151: frames=13659 avg_fps=455.3 1%low=94.4 p99=5.06ms max=45.70ms stalls=0 adapter=NVIDIA GeForce GTX 1050 res=1920x1080
 152: BENCH RECORDED (record-only): C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\phase4\bench-selftest.json
 153: 
 154: PASS control_missing_bench_scene_refused
 155: BENCH FAILED TO RUN 4 {
 156:   "error": "benchmark scene not found: res://harness/does_not_exist.tscn",
 157:   "scene": "res://harness/does_not_exist.tscn"
 158: }
 159: 
 160: PHASE 4 CHECK: PASS

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$p='"'receipts/R1/round1-codex.md'; "'$lines=Get-Content -LiteralPath $p; $start=$lines.Length-95; for($i=$start;$i -lt $lines.Length;$i++){ '"'{0}: {1}' -f ("'$i+1),$lines[$i] }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 408ms:
5623:    **Actual:** Wall shadows separate illuminated and shaded floor more clearly. Previously black equipment silhouettes gain visible faces. Shaded areas are darker but distinguishable. Drying storage remains cropped at the right edge in both versions; this is an existing framing limitation.
5624: 
5625: 4. **NOTE �?" Equipment checkpoint improves prop faces; effect attribution remains limited.**  
5626:    **Input:** Corresponding R1 and L1 `equipment-bay.png` frames, using [home_base.gd:49](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/levels/l1_home_base/home_base.gd:49>).  
5627:    **Expected:** Readable equipment, visible shadows, occlusion and indirect illumination.  
5628:    **Actual:** Yellow air movers remain clear; formerly black props acquire distinct faces and top details. Drying-storage props have low contrast against the darker floor. Dispatch is clipped in both versions. Contact darkening is consistent with AO and brighter prop faces with indirect fill, but these PNGs cannot isolate SSAO or SDFGI. Broad shadow edges still look fairly sharp.
5629: 
5630: 5. **NOTE �?" Existing controls work, but �?oeach setting�?? overstates coverage.**  
5631:    **Input:** Run `look_audit.gd --control` on the committed configuration.  
5632:    **Expected:** Clean baseline and twelve defects caught for their own reasons.  
5633:    **Actual:** Exit 0, twelve named defects caught. Flat-background mode, color-source ambient and zero-angular-distance shadows are rejected. The audit uses the same factories the scene adds at [home_base.gd:71](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/levels/l1_home_base/home_base.gd:71>). However, [look_audit.gd:45](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/look_audit.gd:45>) does not check exposure, effect intensities, sun color/energy or shadow distance. Those values can change without a finding; the flat-ambient bypass is finding 1.
5634: 
5635: 6. **NOTE �?" Scene scope and unchanged L1 checks are supported.**  
5636:    **Input:** Diff against `71afd2a`, current audits and R1 run evidence.  
5637:    **Expected:** Lighting changes preserve geometry, materials, camera, HUD, labels and service rules.  
5638:    **Actual:** Those scene components are unchanged. The service is clean at `b21b932255ce41049cf503cf0b06f58804323dae`. Scene audit passes with 55 meshes, 1,032 triangles and fifteen controls; material audit passes with twelve controls. Completion, display and PNG checks pass: four actions, thirty assertions and three checkpoints. All 281 film frames decode, and the film hash matches [level-run.json:19](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/R1/level-run.json:19>). Filming used `a4ccdd5`; only receipt files changed afterward. The supplied [phase4-check.txt:160](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/phase4-check.txt:160>) records PASS; the full gate was not independently rerun.
5639: 
5640: 7. **NOTE �?" Performance exceeds both thresholds with disclosed baseline interference.**  
5641:    **Input:** Before/after benchmark receipts.  
5642:    **Expected:** Matching measurement settings and after results above 60 fps average / 45 fps one-percent low.  
5643:    **Actual:** Both record the same adapter, release mode, engine, renderer, resolution, uncapped/vsync-off method, 60-second warm-up and 300-second measurement. Results fall from **144.9 / 138.2** to **104.6 / 92.5 fps**, with zero stalls. Two overlapping baseline audits are disclosed at [HANDOFF.md:9](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/HANDOFF.md:9>). Thresholds pass. The receipts omit exported-build digests, limiting independent binary identification.
5644: 
5645: 8. **NOTE �?" The shorter timeout preserves acceptance requirements.**  
5646:    **Input:** A filmed client stalls beyond 180 seconds.  
5647:    **Expected:** Stop its process tree and reject an incomplete run.  
5648:    **Actual:** A mocked timeout exercised `taskkill /T /F`, collected termination output and returned failure. [run_level.py:386](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/run_level.py:386>) retains completion, display and film validation. No acceptance requirement is weakened. The stall cause remains explicitly undiscovered.
5649: 
5650: 9. **NOTE �?" �?oRUN STEP around every wait�?? is inaccurate.**  
5651:    **Input:** Stall during the first command send or subsequent refresh.  
5652:    **Expected:** The claimed paired diagnostics identify the wait.  
5653:    **Actual:** [run_executor.gd:85](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/debug/run_executor.gd:85>) and line 95 lack paired logging; service verification and setup waits also lack it. Existing traces cover camera/capture waits. Instrument the remaining waits or narrow the claim at [HANDOFF.md:10](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/HANDOFF.md:10>).
5654: 
5655: 10. **NOTE �?" Asset provenance is supported; the plan�?Ts sky choice differs.**  
5656:     **Input:** R1 asset diff and [ASSET_LOG.md:10](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/assets/ASSET_LOG.md:10>).  
5657:     **Expected:** Accurate provenance, no spend or unauthorized external activity.  
5658:     **Actual:** R1 uses a handwritten resource and Godot�?Ts built-in physical sky; existing meshes and textures are unchanged. No R1 download, purchase, external asset generation, credential or publishing change appears in the evidence. Run data remains fictional. Provenance is accurate, although �?ochecks every setting�?? needs narrowing. The built-in sky is documented in the review brief but differs from the Poly Haven HDRI specified at plan line 45. No files were changed during this review.
5659: 
5660: VERDICT: BLOCKED
5661: REVIEWED-HEAD: 2fb38cfc00b1bac6844461d665629aa54bc09b65
5662: tokens used
5663: 107,607
5664: 1. **BLOCKING �?" Flat ambient lighting can pass the look audit.**  
5665:    **Input:** Keep `ambient_light_source = AMBIENT_SOURCE_SKY`, but set `ambient_light_sky_contribution = 0.0` and a nonzero `ambient_light_color`.  
5666:    **Expected:** Reject ambient illumination supplied entirely by constant color.  
5667:    **Actual:** [look_audit.gd:50](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/look_audit.gd:50>) checks only the source enum; neither changed property is inspected, so the audit still passes by source inspection. [Godot documents](https://docs.godotengine.org/en/stable/classes/class_environment.html#class-environment-property-ambient-light-sky-contribution) that zero sky contribution supplies ambient illumination from the constant ambient light. The mutated Godot case was not executed. Require positive sky contribution and add its own control.
5668: 
5669: 2. **NOTE �?" Wide checkpoint preserves readability but remains visibly artificial.**  
5670:    **Input:** `receipts/R1/checkpoints/wide.png` compared with `receipts/L1/checkpoints/wide.png`.  
5671:    **Expected:** Improved lighting with all five areas, labels and HUD readable.  
5672:    **Actual:** Doorway and interior shadows are stronger; all five labels survive. Their fill is grayer, but outlines remain readable, and the HUD remains clear. The roofless cutaway floats against nearly uniform gray rather than a recognizable sky. Empty areas, repeated floor texture and primitive equipment still make it read as a diagram. This supports incremental lighting improvement, not the photographic expectation in [REALISM-GROWTH-PLAN.md:33](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/REALISM-GROWTH-PLAN.md:33>).
5673: 
5674: 3. **NOTE �?" Office checkpoint gains depth without a new visibility loss.**  
5675:    **Input:** Corresponding R1 and L1 `office.png` frames, using the unchanged view at [home_base.gd:48](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/levels/l1_home_base/home_base.gd:48>).  
5676:    **Expected:** Stronger lighting without hiding labels or equipment.  
5677:    **Actual:** Wall shadows separate illuminated and shaded floor more clearly. Previously black equipment silhouettes gain visible faces. Shaded areas are darker but distinguishable. Drying storage remains cropped at the right edge in both versions; this is an existing framing limitation.
5678: 
5679: 4. **NOTE �?" Equipment checkpoint improves prop faces; effect attribution remains limited.**  
5680:    **Input:** Corresponding R1 and L1 `equipment-bay.png` frames, using [home_base.gd:49](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/levels/l1_home_base/home_base.gd:49>).  
5681:    **Expected:** Readable equipment, visible shadows, occlusion and indirect illumination.  
5682:    **Actual:** Yellow air movers remain clear; formerly black props acquire distinct faces and top details. Drying-storage props have low contrast against the darker floor. Dispatch is clipped in both versions. Contact darkening is consistent with AO and brighter prop faces with indirect fill, but these PNGs cannot isolate SSAO or SDFGI. Broad shadow edges still look fairly sharp.
5683: 
5684: 5. **NOTE �?" Existing controls work, but �?oeach setting�?? overstates coverage.**  
5685:    **Input:** Run `look_audit.gd --control` on the committed configuration.  
5686:    **Expected:** Clean baseline and twelve defects caught for their own reasons.  
5687:    **Actual:** Exit 0, twelve named defects caught. Flat-background mode, color-source ambient and zero-angular-distance shadows are rejected. The audit uses the same factories the scene adds at [home_base.gd:71](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/levels/l1_home_base/home_base.gd:71>). However, [look_audit.gd:45](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/look_audit.gd:45>) does not check exposure, effect intensities, sun color/energy or shadow distance. Those values can change without a finding; the flat-ambient bypass is finding 1.
5688: 
5689: 6. **NOTE �?" Scene scope and unchanged L1 checks are supported.**  
5690:    **Input:** Diff against `71afd2a`, current audits and R1 run evidence.  
5691:    **Expected:** Lighting changes preserve geometry, materials, camera, HUD, labels and service rules.  
5692:    **Actual:** Those scene components are unchanged. The service is clean at `b21b932255ce41049cf503cf0b06f58804323dae`. Scene audit passes with 55 meshes, 1,032 triangles and fifteen controls; material audit passes with twelve controls. Completion, display and PNG checks pass: four actions, thirty assertions and three checkpoints. All 281 film frames decode, and the film hash matches [level-run.json:19](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/R1/level-run.json:19>). Filming used `a4ccdd5`; only receipt files changed afterward. The supplied [phase4-check.txt:160](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/phase4-check.txt:160>) records PASS; the full gate was not independently rerun.
5693: 
5694: 7. **NOTE �?" Performance exceeds both thresholds with disclosed baseline interference.**  
5695:    **Input:** Before/after benchmark receipts.  
5696:    **Expected:** Matching measurement settings and after results above 60 fps average / 45 fps one-percent low.  
5697:    **Actual:** Both record the same adapter, release mode, engine, renderer, resolution, uncapped/vsync-off method, 60-second warm-up and 300-second measurement. Results fall from **144.9 / 138.2** to **104.6 / 92.5 fps**, with zero stalls. Two overlapping baseline audits are disclosed at [HANDOFF.md:9](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/HANDOFF.md:9>). Thresholds pass. The receipts omit exported-build digests, limiting independent binary identification.
5698: 
5699: 8. **NOTE �?" The shorter timeout preserves acceptance requirements.**  
5700:    **Input:** A filmed client stalls beyond 180 seconds.  
5701:    **Expected:** Stop its process tree and reject an incomplete run.  
5702:    **Actual:** A mocked timeout exercised `taskkill /T /F`, collected termination output and returned failure. [run_level.py:386](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/run_level.py:386>) retains completion, display and film validation. No acceptance requirement is weakened. The stall cause remains explicitly undiscovered.
5703: 
5704: 9. **NOTE �?" �?oRUN STEP around every wait�?? is inaccurate.**  
5705:    **Input:** Stall during the first command send or subsequent refresh.  
5706:    **Expected:** The claimed paired diagnostics identify the wait.  
5707:    **Actual:** [run_executor.gd:85](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/debug/run_executor.gd:85>) and line 95 lack paired logging; service verification and setup waits also lack it. Existing traces cover camera/capture waits. Instrument the remaining waits or narrow the claim at [HANDOFF.md:10](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/HANDOFF.md:10>).
5708: 
5709: 10. **NOTE �?" Asset provenance is supported; the plan�?Ts sky choice differs.**  
5710:     **Input:** R1 asset diff and [ASSET_LOG.md:10](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/assets/ASSET_LOG.md:10>).  
5711:     **Expected:** Accurate provenance, no spend or unauthorized external activity.  
5712:     **Actual:** R1 uses a handwritten resource and Godot�?Ts built-in physical sky; existing meshes and textures are unchanged. No R1 download, purchase, external asset generation, credential or publishing change appears in the evidence. Run data remains fictional. Provenance is accurate, although �?ochecks every setting�?? needs narrowing. The built-in sky is documented in the review brief but differs from the Poly Haven HDRI specified at plan line 45. No files were changed during this review.
5713: 
5714: VERDICT: BLOCKED
5715: REVIEWED-HEAD: 2fb38cfc00b1bac6844461d665629aa54bc09b65
5716: 
5717: REVIEWED-HEAD: 2fb38cfc00b1bac6844461d665629aa54bc09b65

codex
All three checkpoint pairs show stronger shadows and more visible equipment faces. The HUD and five labels remain readable in the wide view; the close views retain their earlier cropping. The images support a lighting improvement, but don’t isolate SSAO or bounced light. The gray surroundings, repeated floor texture and primitive props still look artificial.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths=@('"'client/assets/environment/training_room_env.tres','client/harness/look_audit.gd','client/levels/l1_home_base/home_base.gd'); foreach("'$p in $paths){ Write-Output "FILE: $p"; $n=0; Get-Content -LiteralPath $p | ForEach-Object { $n++; '"'{0,4}: {1}' -f "'$n,$_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths=@('"'receipts/R1/l1-before-r1.json','receipts/R1/l1-after-r1.json','receipts/R1/level-run.json'); foreach("'$p in $paths){ Write-Output "FILE: $p"; $n=0; Get-Content -LiteralPath $p | ForEach-Object { $n++; '"'{0,4}: {1}' -f "'$n,$_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths=@('"'client/debug/run_executor.gd','tools/run_level.py'); foreach("'$p in $paths){ Write-Output "FILE: $p"; $n=0; Get-Content -LiteralPath $p | ForEach-Object { $n++; '"'{0,4}: {1}' -f "'$n,$_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 443ms:
FILE: receipts/R1/l1-before-r1.json
   1: {
   2:   "avg_fps": 144.886608712022,
   3:   "avg_frame_ms": 6.90194910964899,
   4:   "duration_s": 300.0,
   5:   "frames": 43466,
   6:   "max_frame_ms": 57.724,
   7:   "measured_s": 300.00012,
   8:   "method": "live wall-clock frame times (Time.get_ticks_usec per frame), vsync off, uncapped",
   9:   "one_percent_low_fps": 138.162696580108,
  10:   "p99_frame_ms": 6.971,
  11:   "scene": "res://levels/l1_home_base/home_base.tscn",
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
  24:   "warmup_s": 60.0,
  25:   "thresholds_stated_in_advance": {
  26:     "avg_fps_min": 60,
  27:     "one_percent_low_fps_min": 45,
  28:     "stall_threshold_ms": 100,
  29:     "allowed_stalls": null
  30:   },
  31:   "service": "live service on 8787 during the run",
  32:   "evaluation": {
  33:     "mode": "record-only (before L22)",
  34:     "would_pass": {
  35:       "avg_fps": true,
  36:       "one_percent_low_fps": true
  37:     }
  38:   }
  39: }
FILE: receipts/R1/l1-after-r1.json
   1: {
   2:   "avg_fps": 104.576303438307,
   3:   "avg_frame_ms": 9.56239575431095,
   4:   "duration_s": 300.0,
   5:   "frames": 31373,
   6:   "max_frame_ms": 13.714,
   7:   "measured_s": 300.001042,
   8:   "method": "live wall-clock frame times (Time.get_ticks_usec per frame), vsync off, uncapped",
   9:   "one_percent_low_fps": 92.4612295930115,
  10:   "p99_frame_ms": 10.7,
  11:   "scene": "res://levels/l1_home_base/home_base.tscn",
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
  24:   "warmup_s": 60.0,
  25:   "thresholds_stated_in_advance": {
  26:     "avg_fps_min": 60,
  27:     "one_percent_low_fps_min": 45,
  28:     "stall_threshold_ms": 100,
  29:     "allowed_stalls": null
  30:   },
  31:   "service": "live service on 8787 during the run",
  32:   "evaluation": {
  33:     "mode": "record-only (before L22)",
  34:     "would_pass": {
  35:       "avg_fps": true,
  36:       "one_percent_low_fps": true
  37:     }
  38:   }
  39: }
FILE: receipts/R1/level-run.json
   1: {
   2:   "client_commit": "3dc6aeea550b6b8488a5238fbd0979ce23a572d7",
   3:   "client_tree_clean": true,
   4:   "service_commit": "b21b932255ce41049cf503cf0b06f58804323dae",
   5:   "service_tree_clean": true,
   6:   "run": "l1-home-base",
   7:   "film": {
   8:     "fps": 30,
   9:     "resolution": "1920x1080",
  10:     "note": "Movie Maker recording; record-keeping only, never a performance measure"
  11:   },
  12:   "client_exit": 0,
  13:   "attempts_before": 0,
  14:   "problems": [],
  15:   "avi_frames": [
  16:     282,
  17:     282
  18:   ],
  19:   "avi_sha256": "fd86393d98fb3fbf4c1c375ae20e99ee144ca59983d3b8ea2a8e8e347b5e5c63",
  20:   "avi_bytes": 33917494,
  21:   "checkpoints": {
  22:     "wide": "checkpoints\\wide.png",
  23:     "office": "checkpoints\\office.png",
  24:     "equipment-bay": "checkpoints\\equipment-bay.png"
  25:   },
  26:   "controls": {
  27:     "display shows a business name the service never held": true,
  28:     "display shows a stat value the service never held": true,
  29:     "display shows a field the service does not hold": true,
  30:     "checkpoint without a display snapshot": true,
  31:     "missing checkpoint frame": true,
  32:     "blank checkpoint frame": true,
  33:     "checkpoint frame at the wrong resolution": true,
  34:     "film truncated to its header": true,
  35:     "film that is not an AVI": true,
  36:     "film whose frame chunks hold no images": true,
  37:     "film whose frame chunks hold bare JPEG markers": true,
  38:     "film whose frames hold JPEG markers around padding": true,
  39:     "film whose frames are hollow JPEG segments": true,
  40:     "film whose frames are JPEGs at half the run resolution": true,
  41:     "film whose frames decode but show no picture": true
  42:   },
  43:   "verdict": "PASS"
  44: }

 succeeded in 475ms:
FILE: client/assets/environment/training_room_env.tres
   1: [gd_resource type="Environment" load_steps=3 format=3]
   2: 
   3: [sub_resource type="PhysicalSkyMaterial" id="sky_material"]
   4: rayleigh_coefficient = 2.0
   5: mie_coefficient = 0.005
   6: turbidity = 10.0
   7: ground_color = Color(0.46, 0.42, 0.35, 1)
   8: 
   9: [sub_resource type="Sky" id="sky"]
  10: sky_material = SubResource("sky_material")
  11: 
  12: [resource]
  13: background_mode = 2
  14: sky = SubResource("sky")
  15: ambient_light_source = 3
  16: reflected_light_source = 2
  17: tonemap_mode = 2
  18: tonemap_exposure = 1.3
  19: tonemap_white = 6.0
  20: ssao_enabled = true
  21: ssao_radius = 1.0
  22: ssao_intensity = 2.0
  23: sdfgi_enabled = true
  24: sdfgi_use_occlusion = true
  25: sdfgi_min_cell_size = 0.2
  26: glow_enabled = true
  27: glow_intensity = 0.4
  28: glow_bloom = 0.05
  29: fog_enabled = true
  30: fog_light_color = Color(0.82, 0.84, 0.86, 1)
  31: fog_density = 0.004
  32: fog_sky_affect = 0.1
FILE: client/harness/look_audit.gd
   1: extends SceneTree
   2: ## Look audit for the L1 home base lighting (R1, docs/REALISM-GROWTH-PLAN.md). Run:
   3: ##   <godot console exe> --headless --path client --script res://harness/look_audit.gd [-- --control]
   4: ## Checks the environment and sun that RWHomeBase.build_environment() and build_sun() give the scene:
   5: ##   - the background is a sky drawn by a PhysicalSkyMaterial (built in; no downloaded file);
   6: ##   - ambient and reflected light come from that sky, and the sky gives at least MIN_SKY_AMBIENT of the ambient light;
   7: ##   - filmic tone map; SSAO, SDFGI and glow on; fog on and light (density above 0, at most MAX_FOG);
   8: ##   - the sun casts shadows with a soft edge (angular distance above 0).
   9: ## It does not check exposure, effect strengths, sun colour or energy, or shadow distance; those can change freely.
  10: ## This proves the settings, not the look; the filmed checkpoint frames carry the look.
  11: ## `--control` plants one change per setting and fails unless each raises its own named finding.
  12: ## Exit 0 = pass, 1 = a check failed, 2 = could not run.
  13: 
  14: const MAX_FOG := 0.01
  15: ## Share of ambient light the sky must give; below it, the constant ambient colour lights the scene flat.
  16: const MIN_SKY_AMBIENT := 0.75
  17: 
  18: var fails: Array[String] = []
  19: 
  20: 
  21: func _fail(msg: String) -> void:
  22: 	fails.append(msg)
  23: 	printerr("FAIL: ", msg)
  24: 
  25: 
  26: func _init() -> void:
  27: 	var env_node := RWHomeBase.build_environment()
  28: 	var sun := RWHomeBase.build_sun()
  29: 	if env_node.environment == null:
  30: 		printerr("environment missing: ", RWHomeBase.ENVIRONMENT)
  31: 		env_node.free()
  32: 		sun.free()
  33: 		quit(2)
  34: 		return
  35: 	audit(env_node.environment, sun, "home base")
  36: 	if "--control" in OS.get_cmdline_user_args():
  37: 		_controls(env_node.environment, sun)
  38: 	env_node.free()
  39: 	sun.free()
  40: 	if fails.is_empty():
  41: 		print("LOOK AUDIT: PASS")
  42: 		quit(0)
  43: 	else:
  44: 		print("LOOK AUDIT: FAIL (", fails.size(), " problems)")
  45: 		quit(1)
  46: 
  47: 
  48: func audit(env: Environment, sun: DirectionalLight3D, label: String) -> void:
  49: 	if env.background_mode != Environment.BG_SKY or env.sky == null:
  50: 		_fail("%s: background is not a sky" % label)
  51: 	elif not env.sky.sky_material is PhysicalSkyMaterial:
  52: 		_fail("%s: sky is not drawn by a PhysicalSkyMaterial" % label)
  53: 	if env.ambient_light_source != Environment.AMBIENT_SOURCE_SKY:
  54: 		_fail("%s: ambient light does not come from the sky" % label)
  55: 	elif env.ambient_light_sky_contribution < MIN_SKY_AMBIENT:
  56: 		_fail("%s: sky gives %.2f of the ambient light (below %.2f); the rest is a flat colour" % [label, env.ambient_light_sky_contribution, MIN_SKY_AMBIENT])
  57: 	if env.reflected_light_source != Environment.REFLECTION_SOURCE_SKY:
  58: 		_fail("%s: reflections do not come from the sky" % label)
  59: 	if env.tonemap_mode != Environment.TONE_MAPPER_FILMIC:
  60: 		_fail("%s: tone map is not filmic" % label)
  61: 	if not env.ssao_enabled:
  62: 		_fail("%s: SSAO is off" % label)
  63: 	if not env.sdfgi_enabled:
  64: 		_fail("%s: SDFGI is off" % label)
  65: 	if not env.glow_enabled:
  66: 		_fail("%s: glow is off" % label)
  67: 	if not env.fog_enabled:
  68: 		_fail("%s: fog is off" % label)
  69: 	elif env.fog_density <= 0.0 or env.fog_density > MAX_FOG:
  70: 		_fail("%s: fog density %.4f is not in (0, %.2f]" % [label, env.fog_density, MAX_FOG])
  71: 	if not sun.shadow_enabled:
  72: 		_fail("%s: sun casts no shadows" % label)
  73: 	if sun.light_angular_distance <= 0.0:
  74: 		_fail("%s: sun shadows have a hard edge (angular distance 0)" % label)
  75: 
  76: 
  77: func _controls(base_env: Environment, base_sun: DirectionalLight3D) -> void:
  78: 	var before := fails.size()
  79: 	audit(base_env, base_sun, "<control baseline>")
  80: 	if fails.size() != before:
  81: 		_fail("control baseline: the unchanged environment produced findings")
  82: 	var cases := [
  83: 		["flat colour background", func(e: Environment, _s: DirectionalLight3D) -> void: e.background_mode = Environment.BG_COLOR, "background is not a sky"],
  84: 		["procedural sky instead of physical", func(e: Environment, _s: DirectionalLight3D) -> void: e.sky.sky_material = ProceduralSkyMaterial.new(), "PhysicalSkyMaterial"],
  85: 		["flat ambient colour", func(e: Environment, _s: DirectionalLight3D) -> void: e.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR, "ambient light"],
  86: 		["sky source but zero sky share, flat colour", func(e: Environment, _s: DirectionalLight3D) -> void:
  87: 			e.ambient_light_sky_contribution = 0.0
  88: 			e.ambient_light_color = Color(0.6, 0.6, 0.6), "flat colour"],
  89: 		["reflections off", func(e: Environment, _s: DirectionalLight3D) -> void: e.reflected_light_source = Environment.REFLECTION_SOURCE_DISABLED, "reflections"],
  90: 		["linear tone map", func(e: Environment, _s: DirectionalLight3D) -> void: e.tonemap_mode = Environment.TONE_MAPPER_LINEAR, "tone map"],
  91: 		["SSAO off", func(e: Environment, _s: DirectionalLight3D) -> void: e.ssao_enabled = false, "SSAO is off"],
  92: 		["SDFGI off", func(e: Environment, _s: DirectionalLight3D) -> void: e.sdfgi_enabled = false, "SDFGI is off"],
  93: 		["glow off", func(e: Environment, _s: DirectionalLight3D) -> void: e.glow_enabled = false, "glow is off"],
  94: 		["fog off", func(e: Environment, _s: DirectionalLight3D) -> void: e.fog_enabled = false, "fog is off"],
  95: 		["fog thick enough to hide the yard", func(e: Environment, _s: DirectionalLight3D) -> void: e.fog_density = 0.05, "fog density"],
  96: 		["sun shadows off", func(_e: Environment, s: DirectionalLight3D) -> void: s.shadow_enabled = false, "no shadows"],
  97: 		["hard-edged sun shadows", func(_e: Environment, s: DirectionalLight3D) -> void: s.light_angular_distance = 0.0, "hard edge"],
  98: 	]
  99: 	for c in cases:
 100: 		var env: Environment = base_env.duplicate(true)
 101: 		var sun: DirectionalLight3D = base_sun.duplicate()
 102: 		(c[1] as Callable).call(env, sun)
 103: 		var from := fails.size()
 104: 		audit(env, sun, "<control: %s>" % c[0])
 105: 		var found := false
 106: 		for i in range(from, fails.size()):
 107: 			if fails[i].contains(c[2]):
 108: 				found = true
 109: 		fails.resize(from)
 110: 		sun.free()
 111: 		if found:
 112: 			print("control %s: caught" % c[0])
 113: 		else:
 114: 			_fail("control not caught: %s (no finding containing '%s')" % [c[0], c[2]])
FILE: client/levels/l1_home_base/home_base.gd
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
  42: 	["dehumidifier.glb", 4.8, 5.2, 0], ["dehumidifier.glb", 5.4, 5.2, 0], ["air_mover.glb", 7.2, 5.0, 90],
  43: ]
  44: ## Camera poses: [position, look-at target, fov]. The owner camera opens on wide-start and tilts and zooms to wide.
  45: const VIEWS := {
  46: 	"wide-start": [Vector3(7.0, 18.0, 28.0), Vector3(7.0, 0.0, 3.0), 70.0],
  47: 	"wide": [Vector3(7.0, 9.0, 14.0), Vector3(7.0, 0.5, 3.0), 45.0],
  48: 	"office": [Vector3(2.0, 9.0, 6.5), Vector3(2.0, 0.0, 2.0), 50.0],
  49: 	"equipment-bay": [Vector3(6.0, 8.0, 6.5), Vector3(6.0, 0.0, 2.0), 50.0],
  50: }
  51: const ENVIRONMENT := "res://assets/environment/training_room_env.tres"
  52: const TILT_ZOOM_S := 3.0
  53: const VIEW_MOVE_S := 1.0
  54: const REFRESH_S := 1.0
  55: 
  56: signal camera_arrived
  57: 
  58: var _client: RWServiceClient
  59: var _hud: RWHud
  60: var _cam: Camera3D
  61: var _labels := {}
  62: var _from: Array = []
  63: var _to: Array = []
  64: var _t := 0.0
  65: var _dur := 0.0
  66: var _moving := false
  67: 
  68: 
  69: func _ready() -> void:
  70: 	add_child(build_world())
  71: 	add_child(build_environment())
  72: 	add_child(build_sun())
  73: 	_cam = Camera3D.new()
  74: 	add_child(_cam)
  75: 	_cam.make_current()
  76: 	_set_pose(VIEWS["wide-start"])
  77: 	_hud = RWHud.new()
  78: 	add_child(_hud)
  79: 	var url: String = load("res://core/boot.gd").user_arg("--rw-service=")
  80: 	_client = RWServiceClient.new(url)
  81: 	add_child(_client)
  82: 	_client.state_changed.connect(_show)
  83: 	var timer := Timer.new()
  84: 	timer.wait_time = REFRESH_S
  85: 	timer.autostart = true
  86: 	timer.timeout.connect(func() -> void: _client.refresh())
  87: 	add_child(timer)
  88: 	await refresh()
  89: 	await show_view("wide", TILT_ZOOM_S)
  90: 
  91: 
  92: ## The sky, ambient light, tone map and post effects (R1 lighting pass). The look audit (harness/look_audit.gd) checks it.
  93: static func build_environment() -> WorldEnvironment:
  94: 	var env := WorldEnvironment.new()
  95: 	env.name = "Environment"
  96: 	env.environment = load(ENVIRONMENT)
  97: 	return env
  98: 
  99: 
 100: ## Late-morning Queensland sun: warm, soft-edged shadows (angular distance), shadows out to the vehicle area.
 101: ## The physical sky takes its sun position and colour from this light.
 102: static func build_sun() -> DirectionalLight3D:
 103: 	var sun := DirectionalLight3D.new()
 104: 	sun.name = "Sun"
 105: 	sun.rotation_degrees = Vector3(-55, 35, 0)
 106: 	sun.light_color = Color(1.0, 0.96, 0.9)
 107: 	sun.light_energy = 1.3
 108: 	sun.light_angular_distance = 0.5
 109: 	sun.shadow_enabled = true
 110: 	sun.directional_shadow_max_distance = 60.0
 111: 	return sun
 112: 
 113: 
 114: ## Builds the geometry and the five area anchors with their labels. Deterministic; needs no scene tree or service.
 115: func build_world() -> Node3D:
 116: 	var world := Node3D.new()
 117: 	world.name = "World"
 118: 	for id in AREAS:
 119: 		var area := Node3D.new()
 120: 		area.name = "area_" + id  # ":" is not allowed in a node name
 121: 		var anchor: Array = AREAS[id]["anchor"]
 122: 		area.position = Vector3(anchor[0], 0, anchor[1])
 123: 		world.add_child(area)
 124: 		for cell in AREAS[id]["floors"]:
 125: 			world.add_child(_place("floor_2x2.glb", cell[0], cell[1], 0))
 126: 		var label := Label3D.new()
 127: 		label.name = "label_" + id
 128: 		label.text = ""
 129: 		label.font_size = 64
 130: 		label.pixel_size = 0.005
 131: 		label.outline_size = 12
 132: 		label.billboard = BaseMaterial3D.BILLBOARD_ENABLED
 133: 		label.position = Vector3(anchor[0], 1.5 if id == "vehicle-area" else 3.4, anchor[1])
 134: 		world.add_child(label)
 135: 	for w in WALLS:
 136: 		world.add_child(_place(w[0], w[1], w[2], w[3]))
 137: 	for p in POSTS:
 138: 		world.add_child(_place("corner_post.glb", p[0], p[1], 0))
 139: 	for e in EQUIPMENT_PLACES:
 140: 		world.add_child(_place(e[0], e[1], e[2], e[3]))
 141: 	return world
 142: 
 143: 
 144: ## One kit or equipment piece at (x, z) on the floor, with the audited material for its kind on every surface.
 145: func _place(file: String, x: float, z: float, rot_deg: float) -> Node3D:
 146: 	var dir := EQUIPMENT if KIND[file] == "equipment" else KIT
 147: 	var piece: Node3D = (load(dir + file) as PackedScene).instantiate()
 148: 	piece.position = Vector3(x, 0, z)
 149: 	piece.rotation_degrees = Vector3(0, rot_deg, 0)
 150: 	var mat: Material = load(MATERIALS[KIND[file]])
 151: 	for mi in _meshes(piece, []):
 152: 		for i in mi.mesh.get_surface_count():
 153: 			mi.set_surface_override_material(i, mat)
 154: 	return piece
 155: 
 156: 
 157: static func _meshes(node: Node, out: Array) -> Array:
 158: 	if node is MeshInstance3D:
 159: 		out.append(node)
 160: 	for child in node.get_children():
 161: 		_meshes(child, out)
 162: 	return out
 163: 
 164: 
 165: ## Reads the service and renders what it returned.
 166: func refresh() -> Dictionary:
 167: 	return await _client.refresh()
 168: 
 169: 
 170: func _show(state: Dictionary) -> void:
 171: 	_hud.show_state(state)
 172: 	var areas: Array = []
 173: 	if typeof(state.get("homeBase")) == TYPE_DICTIONARY:
 174: 		areas = state.homeBase.get("areas", [])
 175: 	for id in AREAS:
 176: 		var text := ""
 177: 		for a in areas:
 178: 			if typeof(a) == TYPE_DICTIONARY and a.get("id") == id:
 179: 				text = String(a.get("label", ""))
 180: 		var label: Label3D = get_node_or_null("World/label_" + id)
 181: 		if label != null:
 182: 			label.text = text
 183: 
 184: 
 185: ## Exactly what is on screen: HUD values plus the five area labels. A checker compares this with the service state.
 186: func displayed_state() -> Dictionary:
 187: 	var shown := _hud.displayed()
 188: 	var labels := {}
 189: 	for id in AREAS:
 190: 		var label: Label3D = get_node_or_null("World/label_" + id)
 191: 		labels[id] = label.text if label != null else ""
 192: 	shown["area_labels"] = labels
 193: 	return shown
 194: 
 195: 
 196: ## Moves the owner camera to a named view over `seconds`, then returns.
 197: func show_view(view: String, seconds: float = VIEW_MOVE_S) -> void:
 198: 	if not VIEWS.has(view):
 199: 		push_error("unknown camera view: " + view)
 200: 		return
 201: 	_from = [_cam.position, _target(), _cam.fov]
 202: 	_to = VIEWS[view]
 203: 	_t = 0.0
 204: 	_dur = maxf(seconds, 0.001)
 205: 	_moving = true
 206: 	await camera_arrived
 207: 
 208: 
 209: ## Returns once the opening tilt-and-zoom (or any camera move) has finished.
 210: func camera_ready() -> void:
 211: 	if _moving:
 212: 		await camera_arrived
 213: 
 214: 
 215: func _process(delta: float) -> void:
 216: 	if not _moving:
 217: 		return
 218: 	_t = minf(_t + delta, _dur)
 219: 	var k := smoothstep(0.0, 1.0, _t / _dur)
 220: 	_set_pose([_from[0].lerp(_to[0], k), _from[1].lerp(_to[1], k), lerpf(_from[2], _to[2], k)])
 221: 	if _t >= _dur:
 222: 		_moving = false
 223: 		camera_arrived.emit()
 224: 
 225: 
 226: func _set_pose(pose: Array) -> void:
 227: 	_cam.position = pose[0]
 228: 	_cam.look_at(pose[1])
 229: 	_cam.fov = pose[2]
 230: 	set_meta("look_target", pose[1])
 231: 
 232: 
 233: func _target() -> Vector3:
 234: 	return get_meta("look_target", Vector3.ZERO)

 succeeded in 487ms:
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
  16: ## A checkpoint may name a camera view ("camera": "wide"). With --rw-checkpoints=<dir> (filmed level runs, not headless),
  17: ## each checkpoint moves the main scene's camera to that view, re-reads the service into the display, saves the frame as
  18: ## <dir>/<name>.png and records what the scene displayed under "display" (compared with the service state by tools/run_level.py).
  19: 
  20: var _record := {}
  21: var _display := {}
  22: var _checkpoint_dir := ""
  23: 
  24: 
  25: func run(run_file: String, record_path: String) -> void:
  26: 	var exit_code := await _run(run_file, record_path)
  27: 	get_tree().quit(exit_code)
  28: 
  29: 
  30: func _run(run_file: String, record_path: String) -> int:
  31: 	var text := FileAccess.get_file_as_string(run_file)
  32: 	var spec: Variant = JSON.parse_string(text)
  33: 	if typeof(spec) != TYPE_DICTIONARY:
  34: 		return _fail(record_path, "run file is not a JSON object")
  35: 	var console: Node = get_node_or_null("/root/DebugConsole")
  36: 	if console == null:
  37: 		await get_tree().process_frame
  38: 		console = get_node_or_null("/root/DebugConsole")
  39: 	if console == null:
  40: 		return _fail(record_path, "DebugConsole not present")
  41: 	_step("test service check start")
  42: 	var is_test: bool = await console.is_test_service()
  43: 	_step("test service check done")
  44: 	if not is_test:
  45: 		return _fail(record_path, "service is not the isolated test service")
  46: 
  47: 	var client := RWServiceClient.new(console.test_service_url)
  48: 	add_child(client)
  49: 	var setup: Dictionary = spec.get("setup", {})
  50: 	_step("setup start")
  51: 	var prep: Dictionary = await console.goto_stage(String(setup.get("goto", "briefing")))
  52: 	_step("setup done")
  53: 	if not prep.ok:
  54: 		return _fail(record_path, "setup failed: %s" % JSON.stringify(prep.body))
  55: 	_step("first refresh start")
  56: 	await client.refresh()
  57: 	_step("first refresh done")
  58: 
  59: 	var actions: Array = spec.get("actions", [])
  60: 	var assertions: Array = spec.get("assertions", [])
  61: 	var checkpoints: Array = spec.get("checkpoints", [])
  62: 	var responses: Array = []
  63: 	var commands_sent: Array = []
  64: 	var states: Array = [client.state.duplicate(true)]
  65: 	var checkpoints_hit: Array = []
  66: 	var actions_run := 0
  67: 	var run_id := String(spec.get("run_id", "run"))
  68: 	_checkpoint_dir = load("res://core/boot.gd").user_arg("--rw-checkpoints=")
  69: 	var scene := get_tree().current_scene
  70: 	if scene != null and scene.has_method("camera_ready"):
  71: 		_step("camera_ready start")
  72: 		await scene.camera_ready()  # the owner camera's opening move plays before the first command (L1 ACC-1c)
  73: 		_step("camera_ready done")
  74: 
  75: 	await _checkpoint(checkpoints, 0, checkpoints_hit)
  76: 	for i in actions.size():
  77: 		var action: Dictionary = actions[i]
  78: 		var command: Dictionary
  79: 		if action.has("raw"):
  80: 			command = action.raw
  81: 		else:
  82: 			var id := "%s-%d" % [run_id, i + 1]
  83: 			match String(action.get("type", "")):
  84: 				RWTypes.COMMANDTYPE_DECIDE:
  85: 					command = RWTypes.decide(id, client.revision(), String(action.get("choice", "")))
  86: 				RWTypes.COMMANDTYPE_REFLECT:
  87: 					command = RWTypes.reflect(id, client.revision())
  88: 				RWTypes.COMMANDTYPE_COMPLETE:
  89: 					command = RWTypes.complete(id, client.revision())
  90: 				_:
  91: 					command = action
  92: 		_step("action %d: send start" % (i + 1))
  93: 		var response: Dictionary = await client.send(command, action.get("actor", null))
  94: 		_step("action %d: send done" % (i + 1))
  95: 		var body: Variant = response.body
  96: 		var is_dict := typeof(body) == TYPE_DICTIONARY
  97: 		commands_sent.append(command)
  98: 		responses.append({
  99: 			"status": response.status,
 100: 			"code": String(body.get("code", "")) if is_dict else "",
 101: 			"reason": String(body.get("reason", "")) if is_dict else "",
 102: 			"replayed": bool(body.get("replayed", false)) if is_dict else false,
 103: 		})
 104: 		_step("action %d: refresh start" % (i + 1))
 105: 		await client.refresh()
 106: 		_step("action %d: refresh done" % (i + 1))
 107: 		states.append(client.state.duplicate(true))
 108: 		actions_run += 1
 109: 		await _checkpoint(checkpoints, actions_run, checkpoints_hit)
 110: 
 111: 	var assertions_run := 0
 112: 	var assertions_passed := 0
 113: 	var results: Array = []
 114: 	for a in assertions:
 115: 		assertions_run += 1
 116: 		var after := int(a.get("after_action", actions_run))
 117: 		var actual: Variant = null
 118: 		if a.has("path"):
 119: 			actual = _dig(states[clampi(after, 0, states.size() - 1)], String(a.path))
 120: 		elif a.has("response") and after >= 1 and after <= responses.size():
 121: 			actual = responses[after - 1].get(String(a.response))
 122: 		var passed := _same(actual, a.get("equals"))
 123: 		if passed:
 124: 			assertions_passed += 1
 125: 		results.append({"assertion": a, "actual": actual, "passed": passed})
 126: 
 127: 	_record = {
 128: 		"run_id": run_id,
 129: 		"run_file_sha256": FileAccess.get_sha256(run_file),
 130: 		"actions_run": actions_run,
 131: 		"assertions_run": assertions_run,
 132: 		"assertions_passed": assertions_passed,
 133: 		"checkpoints_hit": checkpoints_hit,
 134: 		"results": results,
 135: 		"commands_sent": commands_sent,
 136: 		"responses": responses,
 137: 		"states": states,
 138: 		"final_state": client.state,
 139: 		"godot_version": Engine.get_version_info().string,
 140: 		"debug_build": OS.is_debug_build(),
 141: 	}
 142: 	if not _display.is_empty():
 143: 		_record["display"] = _display
 144: 	_write(record_path)
 145: 	return 0 if assertions_passed == assertions_run else 1
 146: 
 147: 
 148: func _checkpoint(checkpoints: Array, after: int, hit: Array) -> void:
 149: 	for c in checkpoints:
 150: 		if int(c.get("after_action", -1)) == after:
 151: 			var name := String(c.get("name", ""))
 152: 			hit.append(name)
 153: 			if _checkpoint_dir != "":
 154: 				await _capture(name, String(c.get("camera", "")))
 155: 
 156: 
 157: ## Film evidence for one checkpoint: camera to the named view, display re-read from the service, frame saved.
 158: func _capture(name: String, view: String) -> void:
 159: 	var scene := get_tree().current_scene
 160: 	if scene == null:
 161: 		return
 162: 	_step("capture %s: camera to %s" % [name, view])
 163: 	if view != "" and scene.has_method("show_view"):
 164: 		await scene.show_view(view)
 165: 	_step("capture %s: refresh" % name)
 166: 	if scene.has_method("refresh"):
 167: 		await scene.refresh()
 168: 	if scene.has_method("displayed_state"):
 169: 		_display[name] = scene.displayed_state()
 170: 	if DisplayServer.get_name() == "headless":
 171: 		return
 172: 	_step("capture %s: waiting for the frame to draw" % name)
 173: 	await RenderingServer.frame_post_draw
 174: 	_step("capture %s: frame drawn" % name)
 175: 	var img := get_viewport().get_texture().get_image()
 176: 	img.save_png(_checkpoint_dir.path_join(name + ".png"))
 177: 
 178: 
 179: func _dig(state: Variant, path: String) -> Variant:
 180: 	var cur: Variant = state
 181: 	for part in path.split("."):
 182: 		if typeof(cur) != TYPE_DICTIONARY or not (cur as Dictionary).has(part):
 183: 			return null
 184: 		cur = cur[part]
 185: 	return cur
 186: 
 187: 
 188: func _same(a: Variant, b: Variant) -> bool:
 189: 	if (typeof(a) == TYPE_INT or typeof(a) == TYPE_FLOAT) and (typeof(b) == TYPE_INT or typeof(b) == TYPE_FLOAT):
 190: 		return float(a) == float(b)
 191: 	return typeof(a) == typeof(b) and a == b
 192: 
 193: 
 194: func _fail(record_path: String, reason: String) -> int:
 195: 	_record = {"error": reason, "actions_run": 0, "assertions_run": 0, "assertions_passed": 0, "checkpoints_hit": []}
 196: 	_write(record_path)
 197: 	push_error(reason)
 198: 	return 2
 199: 
 200: 
 201: func _write(record_path: String) -> void:
 202: 	if record_path == "":
 203: 		print(JSON.stringify(_record))
 204: 		return
 205: 	var f := FileAccess.open(record_path, FileAccess.WRITE)
 206: 	f.store_string(JSON.stringify(_record, "  "))
 207: 	f.close()
 208: 
 209: 
 210: ## One line per wait in the filmed run, with the engine frame, so a stalled run shows which wait it stopped at in
 211: ## run_level.py's client output (three filmed runs stalled on 11-12 Oct with no record; cause not yet found).
 212: func _step(what: String) -> void:
 213: 	print("RUN STEP f=%d %s" % [Engine.get_process_frames(), what])
FILE: tools/run_level.py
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
 214:         labels[area_id] = next((str(x.get("label", "")) for x in areas if isinstance(x, dict) and x.get("id") == area_id), "")
 215:     return {
 216:         "nav": NAV,
 217:         "stats": stats,
 218:         "business_name": str(business["name"]) if business else NONE,
 219:         "address": f"{a['line1']}, {a['suburb']} {a['region']} {a['postcode']}, {a['country']}" if a else NONE,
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
 400:     if r.returncode != 0:
 401:         print("client output (tail):", (r.stdout + r.stderr)[-1500:])
 402: 
 403:     ok_controls = True
 404:     if accepted:
 405:         tmp = os.path.join(a.out, "control")
 406:         shutil.rmtree(tmp, ignore_errors=True)
 407:         os.makedirs(tmp)
 408:         results = controls(spec, rec, avi, cp_dir, tmp)
 409:         summary["controls"] = {label: behaved for label, behaved in results}
 410:         for label, behaved in results:
 411:             print(("PASS control: " if behaved else "FAIL control: ") + label)
 412:             ok_controls &= behaved
 413:         shutil.rmtree(tmp, ignore_errors=True)
 414:     summary["verdict"] = "PASS" if accepted and ok_controls else "FAIL"
 415:     with open(os.path.join(a.out, "level-run.json"), "w", encoding="utf-8") as f:
 416:         json.dump(summary, f, indent=2)
 417:     print("LEVEL RUN:", summary["verdict"])
 418:     return 0 if summary["verdict"] == "PASS" else 1
 419: 
 420: 
 421: if __name__ == "__main__":
 422:     sys.exit(main())

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths=@('"'receipts/R1/l1-before-r1.json','receipts/R1/l1-after-r1.json','receipts/R1/level-run.json'); foreach("'$p in $paths){ Write-Output "FILE: $p"; $n=0; Get-Content -LiteralPath $p | ForEach-Object { $n++; '"'{0,4}: {1}' -f "'$n,$_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 398ms:
FILE: receipts/R1/l1-before-r1.json
   1: {
   2:   "avg_fps": 144.886608712022,
   3:   "avg_frame_ms": 6.90194910964899,
   4:   "duration_s": 300.0,
   5:   "frames": 43466,
   6:   "max_frame_ms": 57.724,
   7:   "measured_s": 300.00012,
   8:   "method": "live wall-clock frame times (Time.get_ticks_usec per frame), vsync off, uncapped",
   9:   "one_percent_low_fps": 138.162696580108,
  10:   "p99_frame_ms": 6.971,
  11:   "scene": "res://levels/l1_home_base/home_base.tscn",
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
  24:   "warmup_s": 60.0,
  25:   "thresholds_stated_in_advance": {
  26:     "avg_fps_min": 60,
  27:     "one_percent_low_fps_min": 45,
  28:     "stall_threshold_ms": 100,
  29:     "allowed_stalls": null
  30:   },
  31:   "service": "live service on 8787 during the run",
  32:   "evaluation": {
  33:     "mode": "record-only (before L22)",
  34:     "would_pass": {
  35:       "avg_fps": true,
  36:       "one_percent_low_fps": true
  37:     }
  38:   }
  39: }
FILE: receipts/R1/l1-after-r1.json
   1: {
   2:   "avg_fps": 104.576303438307,
   3:   "avg_frame_ms": 9.56239575431095,
   4:   "duration_s": 300.0,
   5:   "frames": 31373,
   6:   "max_frame_ms": 13.714,
   7:   "measured_s": 300.001042,
   8:   "method": "live wall-clock frame times (Time.get_ticks_usec per frame), vsync off, uncapped",
   9:   "one_percent_low_fps": 92.4612295930115,
  10:   "p99_frame_ms": 10.7,
  11:   "scene": "res://levels/l1_home_base/home_base.tscn",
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
  24:   "warmup_s": 60.0,
  25:   "thresholds_stated_in_advance": {
  26:     "avg_fps_min": 60,
  27:     "one_percent_low_fps_min": 45,
  28:     "stall_threshold_ms": 100,
  29:     "allowed_stalls": null
  30:   },
  31:   "service": "live service on 8787 during the run",
  32:   "evaluation": {
  33:     "mode": "record-only (before L22)",
  34:     "would_pass": {
  35:       "avg_fps": true,
  36:       "one_percent_low_fps": true
  37:     }
  38:   }
  39: }
FILE: receipts/R1/level-run.json
   1: {
   2:   "client_commit": "3dc6aeea550b6b8488a5238fbd0979ce23a572d7",
   3:   "client_tree_clean": true,
   4:   "service_commit": "b21b932255ce41049cf503cf0b06f58804323dae",
   5:   "service_tree_clean": true,
   6:   "run": "l1-home-base",
   7:   "film": {
   8:     "fps": 30,
   9:     "resolution": "1920x1080",
  10:     "note": "Movie Maker recording; record-keeping only, never a performance measure"
  11:   },
  12:   "client_exit": 0,
  13:   "attempts_before": 0,
  14:   "problems": [],
  15:   "avi_frames": [
  16:     282,
  17:     282
  18:   ],
  19:   "avi_sha256": "fd86393d98fb3fbf4c1c375ae20e99ee144ca59983d3b8ea2a8e8e347b5e5c63",
  20:   "avi_bytes": 33917494,
  21:   "checkpoints": {
  22:     "wide": "checkpoints\\wide.png",
  23:     "office": "checkpoints\\office.png",
  24:     "equipment-bay": "checkpoints\\equipment-bay.png"
  25:   },
  26:   "controls": {
  27:     "display shows a business name the service never held": true,
  28:     "display shows a stat value the service never held": true,
  29:     "display shows a field the service does not hold": true,
  30:     "checkpoint without a display snapshot": true,
  31:     "missing checkpoint frame": true,
  32:     "blank checkpoint frame": true,
  33:     "checkpoint frame at the wrong resolution": true,
  34:     "film truncated to its header": true,
  35:     "film that is not an AVI": true,
  36:     "film whose frame chunks hold no images": true,
  37:     "film whose frame chunks hold bare JPEG markers": true,
  38:     "film whose frames hold JPEG markers around padding": true,
  39:     "film whose frames are hollow JPEG segments": true,
  40:     "film whose frames are JPEGs at half the run resolution": true,
  41:     "film whose frames decode but show no picture": true
  42:   },
  43:   "verdict": "PASS"
  44: }

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths=@('"'receipts/R1/l1-home-base.record.json','receipts/R1/l1-home-base.service-evidence.json'); foreach("'$p in $paths){ Write-Output "FILE: $p"; $n=0; Get-Content -LiteralPath $p | Select-Object -First 85 | ForEach-Object { $n++; '"'{0,4}: {1}' -f "'$n,$_ } }; rg -n '"'run_file|run_sha|assertions|checkpoints|actions_run|business_name|area_labels|passed' receipts/R1/l1-home-base.record.json" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 401ms:
FILE: receipts/R1/l1-home-base.record.json
   1: {
   2:   "actions_run": 4,
   3:   "assertions_passed": 30,
   4:   "assertions_run": 30,
   5:   "checkpoints_hit": [
   6:     "wide",
   7:     "office",
   8:     "equipment-bay"
   9:   ],
  10:   "commands_sent": [
  11:     {
  12:       "address": {
  13:         "country": "AU",
  14:         "line1": "12 Fictional Road",
  15:         "postcode": "4006",
  16:         "region": "QLD",
  17:         "suburb": "Fortitude Valley"
  18:       },
  19:       "expectedRevision": 0.0,
  20:       "id": "l1-create",
  21:       "name": "Fictional Restorers Pty Ltd",
  22:       "type": "create-business"
  23:     },
  24:     {
  25:       "address": {
  26:         "country": "US",
  27:         "line1": "1 Example Street",
  28:         "postcode": "97477",
  29:         "region": "OR",
  30:         "suburb": "Springfield"
  31:       },
  32:       "expectedRevision": 1.0,
  33:       "id": "l1-abroad",
  34:       "name": "Offshore Restorers",
  35:       "type": "create-business"
  36:     },
  37:     {
  38:       "address": {
  39:         "country": "AU",
  40:         "line1": "3 Fictional Lane",
  41:         "region": "QLD",
  42:         "suburb": "Newmarket"
  43:       },
  44:       "expectedRevision": 1.0,
  45:       "id": "l1-missing",
  46:       "name": "Incomplete Restorers",
  47:       "type": "create-business"
  48:     },
  49:     {
  50:       "address": {
  51:         "country": "NZ",
  52:         "line1": "9 Fictional Street",
  53:         "postcode": "1011",
  54:         "region": "Auckland",
  55:         "suburb": "Ponsonby"
  56:       },
  57:       "expectedRevision": 1.0,
  58:       "id": "l1-second",
  59:       "name": "Second Restorers",
  60:       "type": "create-business"
  61:     }
  62:   ],
  63:   "debug_build": true,
  64:   "display": {
  65:     "equipment-bay": {
  66:       "address": "12 Fictional Road, Fortitude Valley QLD 4006, AU",
  67:       "area_labels": {
  68:         "dispatch": "Dispatch",
  69:         "drying-storage": "Drying storage",
  70:         "equipment-bay": "Equipment bay",
  71:         "office": "Office",
  72:         "vehicle-area": "Vehicle area"
  73:       },
  74:       "business_name": "Fictional Restorers Pty Ltd",
  75:       "currency": "AUD",
  76:       "nav": [
  77:         "Home Base",
  78:         "Missions",
  79:         "Training",
  80:         "Business",
  81:         "Community",
  82:         "Opportunities"
  83:       ],
  84:       "revision": "1",
  85:       "stage": "briefing",
FILE: receipts/R1/l1-home-base.service-evidence.json
   1: {"ok":true,"events":[{"id":"l1-create","expectedRevision":0,"type":"create-business","name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"}}],"audit":[],"attempts":[{"seq":1,"kind":"control","actor":null,"input":"briefing","control":"goto","outcome":"accepted","code":null,"reason":null,"status":200,"state":{"schemaVersion":1,"scenarioVersion":"capacity-pressure-v1","source":"simulation","role":"technician","stage":"briefing","revision":0,"warehouse":{"name":"Fictional training warehouse","availableCapacity":100},"consequence":null,"progression":{"reflections":0,"completedScenarios":0},"professionalEvidence":"not-assessed","business":null,"homeBase":null,"history":[]}},{"seq":2,"kind":"command","actor":"local-test-identity","input":{"address":{"country":"AU","line1":"12 Fictional Road","postcode":"4006","region":"QLD","suburb":"Fortitude Valley"},"expectedRevision":0,"id":"l1-create","name":"Fictional Restorers Pty Ltd","type":"create-business"},"control":null,"outcome":"accepted","code":null,"reason":null,"status":200,"state":{"schemaVersion":1,"scenarioVersion":"capacity-pressure-v1","source":"simulation","role":"technician","stage":"briefing","revision":1,"warehouse":{"name":"Fictional training warehouse","availableCapacity":100},"consequence":null,"progression":{"reflections":0,"completedScenarios":0},"professionalEvidence":"not-assessed","business":{"name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"},"currency":"AUD","timeZone":"Australia/Brisbane","stats":{"reputation":0,"businessCredits":0,"capability":0,"industryContribution":0}},"homeBase":{"areas":[{"id":"office","label":"Office"},{"id":"dispatch","label":"Dispatch"},{"id":"equipment-bay","label":"Equipment bay"},{"id":"vehicle-area","label":"Vehicle area"},{"id":"drying-storage","label":"Drying storage"}]},"history":[{"id":"l1-create","expectedRevision":0,"type":"create-business","name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"}}]}},{"seq":3,"kind":"command","actor":"local-test-identity","input":{"address":{"country":"US","line1":"1 Example Street","postcode":"97477","region":"OR","suburb":"Springfield"},"expectedRevision":1,"id":"l1-abroad","name":"Offshore Restorers","type":"create-business"},"control":null,"outcome":"rejected","code":"invalid-address","reason":"country-outside-au-nz","status":400,"state":{"schemaVersion":1,"scenarioVersion":"capacity-pressure-v1","source":"simulation","role":"technician","stage":"briefing","revision":1,"warehouse":{"name":"Fictional training warehouse","availableCapacity":100},"consequence":null,"progression":{"reflections":0,"completedScenarios":0},"professionalEvidence":"not-assessed","business":{"name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"},"currency":"AUD","timeZone":"Australia/Brisbane","stats":{"reputation":0,"businessCredits":0,"capability":0,"industryContribution":0}},"homeBase":{"areas":[{"id":"office","label":"Office"},{"id":"dispatch","label":"Dispatch"},{"id":"equipment-bay","label":"Equipment bay"},{"id":"vehicle-area","label":"Vehicle area"},{"id":"drying-storage","label":"Drying storage"}]},"history":[{"id":"l1-create","expectedRevision":0,"type":"create-business","name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"}}]}},{"seq":4,"kind":"command","actor":"local-test-identity","input":{"address":{"country":"AU","line1":"3 Fictional Lane","region":"QLD","suburb":"Newmarket"},"expectedRevision":1,"id":"l1-missing","name":"Incomplete Restorers","type":"create-business"},"control":null,"outcome":"rejected","code":"invalid-command","reason":null,"status":400,"state":{"schemaVersion":1,"scenarioVersion":"capacity-pressure-v1","source":"simulation","role":"technician","stage":"briefing","revision":1,"warehouse":{"name":"Fictional training warehouse","availableCapacity":100},"consequence":null,"progression":{"reflections":0,"completedScenarios":0},"professionalEvidence":"not-assessed","business":{"name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"},"currency":"AUD","timeZone":"Australia/Brisbane","stats":{"reputation":0,"businessCredits":0,"capability":0,"industryContribution":0}},"homeBase":{"areas":[{"id":"office","label":"Office"},{"id":"dispatch","label":"Dispatch"},{"id":"equipment-bay","label":"Equipment bay"},{"id":"vehicle-area","label":"Vehicle area"},{"id":"drying-storage","label":"Drying storage"}]},"history":[{"id":"l1-create","expectedRevision":0,"type":"create-business","name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"}}]}},{"seq":5,"kind":"command","actor":"local-test-identity","input":{"address":{"country":"NZ","line1":"9 Fictional Street","postcode":"1011","region":"Auckland","suburb":"Ponsonby"},"expectedRevision":1,"id":"l1-second","name":"Second Restorers","type":"create-business"},"control":null,"outcome":"rejected","code":"invalid-stage","reason":null,"status":409,"state":{"schemaVersion":1,"scenarioVersion":"capacity-pressure-v1","source":"simulation","role":"technician","stage":"briefing","revision":1,"warehouse":{"name":"Fictional training warehouse","availableCapacity":100},"consequence":null,"progression":{"reflections":0,"completedScenarios":0},"professionalEvidence":"not-assessed","business":{"name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"},"currency":"AUD","timeZone":"Australia/Brisbane","stats":{"reputation":0,"businessCredits":0,"capability":0,"industryContribution":0}},"homeBase":{"areas":[{"id":"office","label":"Office"},{"id":"dispatch","label":"Dispatch"},{"id":"equipment-bay","label":"Equipment bay"},{"id":"vehicle-area","label":"Vehicle area"},{"id":"drying-storage","label":"Drying storage"}]},"history":[{"id":"l1-create","expectedRevision":0,"type":"create-business","name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"}}]}}],"state":{"schemaVersion":1,"scenarioVersion":"capacity-pressure-v1","source":"simulation","role":"technician","stage":"briefing","revision":1,"warehouse":{"name":"Fictional training warehouse","availableCapacity":100},"consequence":null,"progression":{"reflections":0,"completedScenarios":0},"professionalEvidence":"not-assessed","business":{"name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"},"currency":"AUD","timeZone":"Australia/Brisbane","stats":{"reputation":0,"businessCredits":0,"capability":0,"industryContribution":0}},"homeBase":{"areas":[{"id":"office","label":"Office"},{"id":"dispatch","label":"Dispatch"},{"id":"equipment-bay","label":"Equipment bay"},{"id":"vehicle-area","label":"Vehicle area"},{"id":"drying-storage","label":"Drying storage"}]},"history":[{"id":"l1-create","expectedRevision":0,"type":"create-business","name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"}}]}}
2:  "actions_run": 4,
3:  "assertions_passed": 30,
4:  "assertions_run": 30,
5:  "checkpoints_hit": [
67:      "area_labels": {
74:      "business_name": "Fictional Restorers Pty Ltd",
96:      "area_labels": {
103:      "business_name": "Fictional Restorers Pty Ltd",
125:      "area_labels": {
132:      "business_name": "Fictional Restorers Pty Ltd",
263:      "passed": true
272:      "passed": true
281:      "passed": true
290:      "passed": true
299:      "passed": true
308:      "passed": true
317:      "passed": true
326:      "passed": true
335:      "passed": true
344:      "passed": true
353:      "passed": true
362:      "passed": true
371:      "passed": true
422:      "passed": true
431:      "passed": true
440:      "passed": true
449:      "passed": true
458:      "passed": true
467:      "passed": true
476:      "passed": true
485:      "passed": true
494:      "passed": true
503:      "passed": true
512:      "passed": true
521:      "passed": true
530:      "passed": true
539:      "passed": true
548:      "passed": true
557:      "passed": true
566:      "passed": true
569:  "run_file_sha256": "6a48f42e49ba37005e3b613f78d0b1a9d8e344d606cd0a2fbf79e36d43df3781",

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'tools/run_level.py' -TotalCount 82; Get-Content -LiteralPath 'client/debug/run_executor.gd' -TotalCount 220; git diff 3dc6aeea550b6b8488a5238fbd0979ce23a572d7 HEAD --stat -- client tools docs; git rev-parse HEAD; git status --short" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 417ms:
"""Filmed level run (L1 onward): one scripted run against the ISOLATED TEST service, recorded with Godot's Movie Maker.

Unlike tools/run_harness.py (headless, Phase 4), the client runs in a window so the film and the checkpoint frames exist:
  <out>/run.avi                         Movie Maker recording of the whole run (record-keeping only; never a performance measure)
  <out>/checkpoints/<name>.png          the frame at each checkpoint, after the camera moved to the checkpoint's view
  <out>/<run>.record.json               the client's completion record (now with a "display" snapshot per checkpoint)
  <out>/<run>.service-evidence.json     the service's own attempt log, fetched by this tool
  <out>/level-run.json                  the verdict and every reason

ACCEPTED requires all of: check_completion accepts the record against the service attempt log (as in Phase 4); run.avi
exists and declares at least MIN_FRAMES frames; every checkpoint PNG exists at the run resolution and is not blank; and at
every checkpoint what the scene DISPLAYED equals what the SERVICE held (L1 RUL-1): the display snapshot is compared, field
for field, with the recorded state after that checkpoint's action, which check_completion has already bound to the
service's attempt log. Controls then prove each new check can fail: a display snapshot with a value the service never held,
a missing frame, a blank frame, a film with no frames. Each must be rejected for its own reason.

Usage: python tools/run_level.py client/harness/runs/l1-home-base.json [--service-dir D:\\ug-wt-rw-service] [--out receipts/L1]
exit 0 = ACCEPTED and every control behaved, 1 = otherwise
"""
import argparse
import copy
import hashlib
import json
import os
import shutil
import struct
import subprocess
import sys

import zlib

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(ROOT, "tools"))
import check_completion  # noqa: E402
import run_harness as rh  # noqa: E402

WIDTH, HEIGHT, FPS = 1920, 1080, 30
# A filmed L1 run takes about 20 s (55 s inside the done gate). Three runs stalled on 11-12 Oct without a cause found;
# a short cap turns a stall into a fast failure, and the client's RUN STEP lines show where it stopped.
CLIENT_TIMEOUT_S = 180
MIN_FRAMES = 60           # two seconds of film at FPS
MIN_COLOURS = 200         # a rendered home base has far more; a blank or single-colour frame has one
NONE = "-"
NAV = ["Home Base", "Missions", "Training", "Business", "Community", "Opportunities"]
STATS = {"reputation": "Reputation", "businessCredits": "Business Credits", "capability": "Capability", "industryContribution": "Industry Contribution"}
AREAS = ["office", "dispatch", "equipment-bay", "vehicle-area", "drying-storage"]


def run_client_filmed(run_file, record, service_url, out):
    cp_dir = os.path.join(out, "checkpoints")
    shutil.rmtree(cp_dir, ignore_errors=True)
    os.makedirs(cp_dir)
    avi = os.path.join(out, "run.avi")
    if os.path.exists(avi):
        os.remove(avi)
    args = [rh.GODOT, "--path", rh.CLIENT, "--write-movie", avi, "--fixed-fps", str(FPS), "--resolution", f"{WIDTH}x{HEIGHT}", "--",
            f"--rw-run={run_file}", f"--rw-record={record}", f"--rw-test-service={service_url}", f"--rw-service={service_url}",
            f"--rw-checkpoints={cp_dir}"]
    proc = subprocess.Popen(args, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
    try:
        out, _ = proc.communicate(timeout=CLIENT_TIMEOUT_S)
    except subprocess.TimeoutExpired:
        # The WinGet shim starts the engine as a child; killing only the shim leaves the engine filming (11 Oct).
        subprocess.run(["taskkill", "/PID", str(proc.pid), "/T", "/F"], capture_output=True)
        out, _ = proc.communicate()
        out = (out or "") + f"\nclient timed out after {CLIENT_TIMEOUT_S} s; process tree stopped"
    return subprocess.CompletedProcess(args, proc.returncode, out, ""), avi, cp_dir


def avi_frames(path):
    """(declared, present): dwTotalFrames from the AVI main header and the video frame chunks actually present in the
    movi list. None if the file is not an AVI with a main header. A header alone proves nothing: a film cut after its
    header still declares every frame, so the chunks are counted. Whether each chunk is a picture is film_decode's job."""
    try:
        with open(path, "rb") as f:
            data = f.read()
    except OSError:
        return None
    if len(data) < 12 or data[:4] != b"RIFF" or data[8:12] != b"AVI ":
        return None
    declared, present, pos = None, 0, 12
    while pos + 8 <= len(data):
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
##              | {"raw": {...}}   (send exactly this payload, for negative tests)
##              optional "actor": "<id>" sends as another identity; "" sends none (negative tests)],
##  "assertions": [{"after_action": 1, "path": "stage", "equals": "consequence"}
##                 | {"after_action": 1, "response": "status", "equals": 409}],
##  "checkpoints": [{"name": "after-decide", "after_action": 1}]}
## A checkpoint may name a camera view ("camera": "wide"). With --rw-checkpoints=<dir> (filmed level runs, not headless),
## each checkpoint moves the main scene's camera to that view, re-reads the service into the display, saves the frame as
## <dir>/<name>.png and records what the scene displayed under "display" (compared with the service state by tools/run_level.py).

var _record := {}
var _display := {}
var _checkpoint_dir := ""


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
	_step("test service check start")
	var is_test: bool = await console.is_test_service()
	_step("test service check done")
	if not is_test:
		return _fail(record_path, "service is not the isolated test service")

	var client := RWServiceClient.new(console.test_service_url)
	add_child(client)
	var setup: Dictionary = spec.get("setup", {})
	_step("setup start")
	var prep: Dictionary = await console.goto_stage(String(setup.get("goto", "briefing")))
	_step("setup done")
	if not prep.ok:
		return _fail(record_path, "setup failed: %s" % JSON.stringify(prep.body))
	_step("first refresh start")
	await client.refresh()
	_step("first refresh done")

	var actions: Array = spec.get("actions", [])
	var assertions: Array = spec.get("assertions", [])
	var checkpoints: Array = spec.get("checkpoints", [])
	var responses: Array = []
	var commands_sent: Array = []
	var states: Array = [client.state.duplicate(true)]
	var checkpoints_hit: Array = []
	var actions_run := 0
	var run_id := String(spec.get("run_id", "run"))
	_checkpoint_dir = load("res://core/boot.gd").user_arg("--rw-checkpoints=")
	var scene := get_tree().current_scene
	if scene != null and scene.has_method("camera_ready"):
		_step("camera_ready start")
		await scene.camera_ready()  # the owner camera's opening move plays before the first command (L1 ACC-1c)
		_step("camera_ready done")

	await _checkpoint(checkpoints, 0, checkpoints_hit)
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
		_step("action %d: send start" % (i + 1))
		var response: Dictionary = await client.send(command, action.get("actor", null))
		_step("action %d: send done" % (i + 1))
		var body: Variant = response.body
		var is_dict := typeof(body) == TYPE_DICTIONARY
		commands_sent.append(command)
		responses.append({
			"status": response.status,
			"code": String(body.get("code", "")) if is_dict else "",
			"reason": String(body.get("reason", "")) if is_dict else "",
			"replayed": bool(body.get("replayed", false)) if is_dict else false,
		})
		_step("action %d: refresh start" % (i + 1))
		await client.refresh()
		_step("action %d: refresh done" % (i + 1))
		states.append(client.state.duplicate(true))
		actions_run += 1
		await _checkpoint(checkpoints, actions_run, checkpoints_hit)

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
		"commands_sent": commands_sent,
		"responses": responses,
		"states": states,
		"final_state": client.state,
		"godot_version": Engine.get_version_info().string,
		"debug_build": OS.is_debug_build(),
	}
	if not _display.is_empty():
		_record["display"] = _display
	_write(record_path)
	return 0 if assertions_passed == assertions_run else 1


func _checkpoint(checkpoints: Array, after: int, hit: Array) -> void:
	for c in checkpoints:
		if int(c.get("after_action", -1)) == after:
			var name := String(c.get("name", ""))
			hit.append(name)
			if _checkpoint_dir != "":
				await _capture(name, String(c.get("camera", "")))


## Film evidence for one checkpoint: camera to the named view, display re-read from the service, frame saved.
func _capture(name: String, view: String) -> void:
	var scene := get_tree().current_scene
	if scene == null:
		return
	_step("capture %s: camera to %s" % [name, view])
	if view != "" and scene.has_method("show_view"):
		await scene.show_view(view)
	_step("capture %s: refresh" % name)
	if scene.has_method("refresh"):
		await scene.refresh()
	if scene.has_method("displayed_state"):
		_display[name] = scene.displayed_state()
	if DisplayServer.get_name() == "headless":
		return
	_step("capture %s: waiting for the frame to draw" % name)
	await RenderingServer.frame_post_draw
	_step("capture %s: frame drawn" % name)
	var img := get_viewport().get_texture().get_image()
	img.save_png(_checkpoint_dir.path_join(name + ".png"))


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


## One line per wait in the filmed run, with the engine frame, so a stalled run shows which wait it stopped at in
## run_level.py's client output (three filmed runs stalled on 11-12 Oct with no record; cause not yet found).
func _step(what: String) -> void:
	print("RUN STEP f=%d %s" % [Engine.get_process_frames(), what])
6ce1729d262b35d723e5eba97943029434af812c
?? receipts/R1/round2-codex.md

codex
The current look audit passes and catches all thirteen controls, including the round-one zero-sky-share case. The scene audit also passes at 55 meshes and 1,032 triangles. The benchmark receipts use matching recorded settings and remain above both thresholds, though they still lack build digests. The added traces cover the waits identified in round one; the stall cause remains explicitly unknown.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'tools/run_level.py' | Select-Object -Skip 96 -First 27; "'$p='"'receipts/R1/round2-codex.md'; Get-Item -LiteralPath "'$p | Select-Object Name,Length; Get-Content -LiteralPath $p -TotalCount 15; Test-Path -LiteralPath '"'receipts/R1/run.avi'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 428ms:
    return None if declared is None else (declared, present)


def film_decode(path):
    """(decoded, first_bad): how many video frame chunks of the AVI Godot's own JPEG decoder opens as a WIDTH x HEIGHT
    picture, and the first failure. client/harness/film_decode.gd does the decoding (review L1 round 4, finding 1: a
    structure walk accepted frames no decoder can open; the gate's Python has no image library, Godot is already the
    toolchain). Fails closed: if Godot cannot run, nothing counts as decoded."""
    try:
        r = subprocess.run([rh.GODOT, "--headless", "--path", rh.CLIENT, "--script", "res://harness/film_decode.gd", "--",
                            os.path.abspath(path), str(WIDTH), str(HEIGHT)], capture_output=True, text=True, timeout=300)
    except (OSError, subprocess.TimeoutExpired) as e:
        return 0, f"film decoder did not run: {type(e).__name__}"
    for line in r.stdout.splitlines():
        if line.startswith("{"):
            out = json.loads(line)
            bad = out.get("first_bad")
            return int(out.get("decoded", 0)), (f"frame {bad['index']} {bad['reason']}" if bad else None)
    return 0, f"film decoder printed no result (exit {r.returncode})"


PNG_SIG = b"\x89PNG\r\n\x1a\n"
PNG_CHANNELS = {0: 1, 2: 3, 3: 1, 4: 2, 6: 4}  # colour type -> samples per pixel


def png_read(path):
    """(width, height, distinct colour count capped at MIN_COLOURS + 1) of an 8-bit non-interlaced PNG, read with the

Name            Length
----            ------
round2-codex.md 686049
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
session id: 01a12b78-b137-76a0-ad0a-814a494e5b33
--------
user
Read docs/checks/R1-REVIEW-PROMPT.md and follow it exactly.
codex
True



exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
import sys, json, hashlib, pathlib
sys.path.insert(0, 'tools')
import run_level as rl
specpath = 'client/harness/runs/l1-home-base.json'
recordpath = 'receipts/R1/l1-home-base.record.json'
evidencepath = 'receipts/R1/l1-home-base.service-evidence.json'
summary = json.loads(pathlib.Path('receipts/R1/level-run.json').read_text())
rec = json.loads(pathlib.Path(recordpath).read_text())
spec = json.loads(pathlib.Path(specpath).read_text())
print('completion', rl.check_completion.check(specpath, recordpath, evidencepath, summary['client_exit'], attempts_before=summary['attempts_before']))
print('display', rl.check_display(spec, rec))
print('png', {p.name: rl.png_check(str(p)) for p in pathlib.Path('receipts/R1/checkpoints').glob('*.png')})
film = pathlib.Path('receipts/R1/run.avi')
print('film_hash_matches', hashlib.sha256(film.read_bytes()).hexdigest() == summary['avi_sha256'])
print('film_size_matches', film.stat().st_size == summary['avi_bytes'])
print('film_frames', rl.avi_frames(str(film)))
original_run = rl.subprocess.run
def no_log_run(args, **kwargs):
    if args[0] == rl.rh.GODOT:
        args = [args[0], '--log-file', 'NUL'] + args[1:]
    return original_run(args, **kwargs)
rl.subprocess.run = no_log_run
print('film_decoded', rl.film_decode(str(film)))
'@ | python -B -" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 7690ms:
completion []
display []
png {'equipment-bay.png': None, 'office.png': None, 'wide.png': None}
film_hash_matches True
film_size_matches True
film_frames (282, 282)
film_decoded (282, None)

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "git rev-parse HEAD; git status --short; Get-Content -LiteralPath 'receipts/R1/round2-codex.md' -Tail 8" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 378ms:
6ce1729d262b35d723e5eba97943029434af812c
?? receipts/R1/round2-codex.md
png {'equipment-bay.png': None, 'office.png': None, 'wide.png': None}
film_hash_matches True
film_size_matches True
film_frames (282, 282)
film_decoded (282, None)

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "git rev-parse HEAD; git status --short; Get-Content -LiteralPath 'receipts/R1/round2-codex.md' -Tail 8" in C:\Users\Disaster Recovery 4\restoration-world-r0

codex
No blocking findings. Round-one finding 1 is resolved; notes 5 and 9 are addressed. The remaining visual and evidence limitations persist as documented. No tracked files changed.

1. **NOTE — Flat-ambient bypass resolved.**  
   **Input:** Sky ambient source, zero sky contribution and nonzero constant ambient color.  
   **Expected:** Reject flat ambient illumination.  
   **Actual:** [look_audit.gd:55](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/look_audit.gd:55>) rejects contributions below 0.75. The new control raises its intended finding. Current audit exits 0 with all thirteen controls caught. Round-one blocking finding 1 is resolved.

2. **NOTE — Wide view remains readable but artificial.**  
   **Input:** R1 versus L1 `wide.png`, using [home_base.gd:47](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/levels/l1_home_base/home_base.gd:47>).  
   **Expected:** Better lighting without losing areas, labels or HUD.  
   **Actual:** Shadows are stronger; all five area labels and HUD items remain readable. Label fill is grayer. The roofless building, uniform gray surroundings, repetitive flooring, empty rooms and primitive equipment still resemble a diagram. Round-one note 2 remains.

3. **NOTE — Office view improves depth; existing cropping remains.**  
   **Input:** Corresponding `office.png` frames, using [home_base.gd:48](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/levels/l1_home_base/home_base.gd:48>).  
   **Expected:** Visible lighting improvement without additional visibility loss.  
   **Actual:** Stronger wall shadows distinguish illuminated and shaded floors; previously black equipment gains visible faces. Shaded areas are darker but readable. Drying-storage text remains clipped at the right edge in both versions. Round-one note 3 remains.

4. **NOTE — Equipment visibility improves, with limited effect attribution.**  
   **Input:** Corresponding `equipment-bay.png` frames, using [home_base.gd:49](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/levels/l1_home_base/home_base.gd:49>).  
   **Expected:** Readable equipment, shadows, ambient occlusion and bounced light.  
   **Actual:** Air movers remain clear; other props gain faces and top details. Drying-storage equipment has lower contrast against the darker floor. Dispatch remains clipped in both versions. Contact darkening and illuminated shadowed faces are consistent with occlusion and indirect fill, but these images cannot isolate SSAO or SDFGI. Shadow edges still appear fairly sharp. Round-one note 4 remains.

5. **NOTE — Checker coverage is accurate and controls are independent.**  
   **Input:** Current audit and its thirteen mutations.  
   **Expected:** Check the scene’s actual lighting configuration; each defect fails for its own reason.  
   **Actual:** The audit uses the same factories that the scene adds at [home_base.gd:71](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/levels/l1_home_base/home_base.gd:71>). Every control produced its intended finding. Flat-background mode, color ambient, zero sky share and zero-angular-distance shadows are rejected. [look_audit.gd:9](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/look_audit.gd:9>) explicitly excludes exposure, effect strengths, sun color/energy and shadow distance. These checks prove configuration, not visible realism. Round-one note 5 is addressed.

6. **NOTE — Scope and unchanged L1 acceptance are supported.**  
   **Input:** Diff against `71afd2a`, current scene audit and R1 receipts.  
   **Expected:** Preserve geometry, materials, camera, HUD, labels and service rules.  
   **Actual:** Scene changes are confined to lighting construction. Scene audit passes with **55 meshes, 1,032 triangles and fifteen controls**. Independent completion, service-evidence, display and PNG checks pass: **four actions, thirty assertions, three checkpoints**. All **282 film frames decode**; film hash and size match [level-run.json:19](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/R1/level-run.json:19>). Filmed commit `3dc6aee` has no subsequent client/tools/docs differences. Receipts identify the unchanged clean service commit. [phase4-check.txt:160](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/phase4-check.txt:160>) records PASS. The full Phase 4 and done gates were not independently rerun. Round-one note 6 remains supported.

7. **NOTE — Performance clears thresholds; binary identity remains incomplete.**  
   **Input:** Before/after benchmark receipts.  
   **Expected:** Comparable settings and after results above 60 fps average / 45 fps one-percent low.  
   **Actual:** Recorded adapter, release mode, engine, renderer, resolution, uncapped/vsync-off method, 60-second warm-up and 300-second measurement match. Results change from **144.89 / 138.16** to **104.58 / 92.46 fps**, with zero stalls. Baseline interference from two audits is disclosed at [HANDOFF.md:9](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/HANDOFF.md:9>). Both thresholds pass. Exported-build digests remain absent, so identical binary settings are not independently established beyond recorded fields. Round-one note 7 remains acknowledged.

8. **NOTE — The shorter timeout preserves acceptance checks.**  
   **Input:** Mocked client exceeding 180 seconds.  
   **Expected:** Attempt whole-tree termination and reject incomplete evidence.  
   **Actual:** [run_level.py:61](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/run_level.py:61>) requests `taskkill /T /F`, drains output and returns the process result. Completion, display, decoded-film and control requirements remain unchanged. The mock proves the termination request, not actual OS removal; termination success is assumed by existing code. No acceptance requirement was weakened. Round-one note 8 remains supported.

9. **NOTE — Missing stall traces are addressed; cause remains unknown.**  
   **Input:** Stall during service verification, setup, initial refresh, command send or subsequent refresh.  
   **Expected:** Identify the outstanding operation without changing execution semantics.  
   **Actual:** Paired markers now cover the previously missing waits at [run_executor.gd:41](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/debug/run_executor.gd:41>) and subsequent operations. Camera/capture markers bound their waits. Logging adds no state or assertion changes. Internal called-method waits remain untraced; the optional initial `process_frame` is also unpaired. The narrowed HANDOFF description lists covered operations and explicitly says the cause was not found. Round-one note 9 is addressed for its identified cases.

10. **NOTE — Provenance is accurate; the planned sky source differs.**  
    **Input:** R1 asset diff and [ASSET_LOG.md:10](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/assets/ASSET_LOG.md:10>).  
    **Expected:** Accurate provenance without spend or prohibited external activity.  
    **Actual:** R1 uses a handwritten resource and Godot’s built-in physical sky. No new downloaded, purchased or externally generated asset appears; existing meshes/textures are unchanged. No credential, publication or real-person/business activity appears in the reviewed evidence; run data is fictional. Audit coverage wording is corrected. The built-in sky still differs from the Poly Haven HDRI specified at plan line 45, so that literal plan detail remains unmet. Round-one note 10 remains documented.

VERDICT: CLEARED FOR USE
REVIEWED-HEAD: 6ce1729d262b35d723e5eba97943029434af812c
tokens used
77,893
No blocking findings. Round-one finding 1 is resolved; notes 5 and 9 are addressed. The remaining visual and evidence limitations persist as documented. No tracked files changed.

1. **NOTE — Flat-ambient bypass resolved.**  
   **Input:** Sky ambient source, zero sky contribution and nonzero constant ambient color.  
   **Expected:** Reject flat ambient illumination.  
   **Actual:** [look_audit.gd:55](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/look_audit.gd:55>) rejects contributions below 0.75. The new control raises its intended finding. Current audit exits 0 with all thirteen controls caught. Round-one blocking finding 1 is resolved.

2. **NOTE — Wide view remains readable but artificial.**  
   **Input:** R1 versus L1 `wide.png`, using [home_base.gd:47](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/levels/l1_home_base/home_base.gd:47>).  
   **Expected:** Better lighting without losing areas, labels or HUD.  
   **Actual:** Shadows are stronger; all five area labels and HUD items remain readable. Label fill is grayer. The roofless building, uniform gray surroundings, repetitive flooring, empty rooms and primitive equipment still resemble a diagram. Round-one note 2 remains.

3. **NOTE — Office view improves depth; existing cropping remains.**  
   **Input:** Corresponding `office.png` frames, using [home_base.gd:48](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/levels/l1_home_base/home_base.gd:48>).  
   **Expected:** Visible lighting improvement without additional visibility loss.  
   **Actual:** Stronger wall shadows distinguish illuminated and shaded floors; previously black equipment gains visible faces. Shaded areas are darker but readable. Drying-storage text remains clipped at the right edge in both versions. Round-one note 3 remains.

4. **NOTE — Equipment visibility improves, with limited effect attribution.**  
   **Input:** Corresponding `equipment-bay.png` frames, using [home_base.gd:49](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/levels/l1_home_base/home_base.gd:49>).  
   **Expected:** Readable equipment, shadows, ambient occlusion and bounced light.  
   **Actual:** Air movers remain clear; other props gain faces and top details. Drying-storage equipment has lower contrast against the darker floor. Dispatch remains clipped in both versions. Contact darkening and illuminated shadowed faces are consistent with occlusion and indirect fill, but these images cannot isolate SSAO or SDFGI. Shadow edges still appear fairly sharp. Round-one note 4 remains.

5. **NOTE — Checker coverage is accurate and controls are independent.**  
   **Input:** Current audit and its thirteen mutations.  
   **Expected:** Check the scene’s actual lighting configuration; each defect fails for its own reason.  
   **Actual:** The audit uses the same factories that the scene adds at [home_base.gd:71](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/levels/l1_home_base/home_base.gd:71>). Every control produced its intended finding. Flat-background mode, color ambient, zero sky share and zero-angular-distance shadows are rejected. [look_audit.gd:9](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/look_audit.gd:9>) explicitly excludes exposure, effect strengths, sun color/energy and shadow distance. These checks prove configuration, not visible realism. Round-one note 5 is addressed.

6. **NOTE — Scope and unchanged L1 acceptance are supported.**  
   **Input:** Diff against `71afd2a`, current scene audit and R1 receipts.  
   **Expected:** Preserve geometry, materials, camera, HUD, labels and service rules.  
   **Actual:** Scene changes are confined to lighting construction. Scene audit passes with **55 meshes, 1,032 triangles and fifteen controls**. Independent completion, service-evidence, display and PNG checks pass: **four actions, thirty assertions, three checkpoints**. All **282 film frames decode**; film hash and size match [level-run.json:19](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/R1/level-run.json:19>). Filmed commit `3dc6aee` has no subsequent client/tools/docs differences. Receipts identify the unchanged clean service commit. [phase4-check.txt:160](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/phase4-check.txt:160>) records PASS. The full Phase 4 and done gates were not independently rerun. Round-one note 6 remains supported.

7. **NOTE — Performance clears thresholds; binary identity remains incomplete.**  
   **Input:** Before/after benchmark receipts.  
   **Expected:** Comparable settings and after results above 60 fps average / 45 fps one-percent low.  
   **Actual:** Recorded adapter, release mode, engine, renderer, resolution, uncapped/vsync-off method, 60-second warm-up and 300-second measurement match. Results change from **144.89 / 138.16** to **104.58 / 92.46 fps**, with zero stalls. Baseline interference from two audits is disclosed at [HANDOFF.md:9](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/HANDOFF.md:9>). Both thresholds pass. Exported-build digests remain absent, so identical binary settings are not independently established beyond recorded fields. Round-one note 7 remains acknowledged.

8. **NOTE — The shorter timeout preserves acceptance checks.**  
   **Input:** Mocked client exceeding 180 seconds.  
   **Expected:** Attempt whole-tree termination and reject incomplete evidence.  
   **Actual:** [run_level.py:61](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/run_level.py:61>) requests `taskkill /T /F`, drains output and returns the process result. Completion, display, decoded-film and control requirements remain unchanged. The mock proves the termination request, not actual OS removal; termination success is assumed by existing code. No acceptance requirement was weakened. Round-one note 8 remains supported.

9. **NOTE — Missing stall traces are addressed; cause remains unknown.**  
   **Input:** Stall during service verification, setup, initial refresh, command send or subsequent refresh.  
   **Expected:** Identify the outstanding operation without changing execution semantics.  
   **Actual:** Paired markers now cover the previously missing waits at [run_executor.gd:41](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/debug/run_executor.gd:41>) and subsequent operations. Camera/capture markers bound their waits. Logging adds no state or assertion changes. Internal called-method waits remain untraced; the optional initial `process_frame` is also unpaired. The narrowed HANDOFF description lists covered operations and explicitly says the cause was not found. Round-one note 9 is addressed for its identified cases.

10. **NOTE — Provenance is accurate; the planned sky source differs.**  
    **Input:** R1 asset diff and [ASSET_LOG.md:10](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/assets/ASSET_LOG.md:10>).  
    **Expected:** Accurate provenance without spend or prohibited external activity.  
    **Actual:** R1 uses a handwritten resource and Godot’s built-in physical sky. No new downloaded, purchased or externally generated asset appears; existing meshes/textures are unchanged. No credential, publication or real-person/business activity appears in the reviewed evidence; run data is fictional. Audit coverage wording is corrected. The built-in sky still differs from the Poly Haven HDRI specified at plan line 45, so that literal plan detail remains unmet. Round-one note 10 remains documented.

VERDICT: CLEARED FOR USE
REVIEWED-HEAD: 6ce1729d262b35d723e5eba97943029434af812c

REVIEWED-HEAD: 6ce1729d262b35d723e5eba97943029434af812c
