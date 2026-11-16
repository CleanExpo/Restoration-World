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
## A checkpoint with "use_meter": true presses Use the meter (M) first, as the player does on the claim site: the meter
## goes on the hidden damage and the camera moves to the meter view. Display only; the service is not told.
## L3 (docs/checks/L3-exact-checks.md):
##  - an action {"press": "post:<role>" | "hire:<candidate id>", "act_as": "<identity>"} presses that Business tab control
##    on the main scene as a person would, acting as that identity; the scene builds and sends the command, and the run
##    fails if the control is not shown (tools/check_completion.py derives the command the press must send);
##  - a checkpoint may name "act_as" (the identity the screen acts as), "open" (a HUD nav panel to open, e.g. "Business")
##    and "show_reply": true (the Business tab shows the reply to the action just run).

var _record := {}
var _display := {}
var _checkpoint_dir := ""
var _beat: Thread
var _beat_stop := false
## The reply to the last action, for a checkpoint with "show_reply".
var _last_response := {}


func run(run_file: String, record_path: String) -> void:
	_to_background()
	_beat = Thread.new()
	_beat.start(_heartbeat)
	var exit_code := await _run(run_file, record_path)
	_beat_stop = true
	_beat.wait_to_finish()
	get_tree().quit(exit_code)


## The film window must stay drawable without getting in the founder's way. During filmed runs it came to the front, was
## minimised, and the engine stopped drawing (12 Oct: RUN WINDOW showed mode=1, can_draw=false), so a capture waited for
## a frame that never came. In Movie Maker mode the window takes no focus (project.godot, no_focus.movie) and
## _to_background() moves it past the right edge of every screen with its minimise button off. If it is still minimised,
## it is restored on the next frame (off-screen) and the restore is printed.
func _process(_delta: float) -> void:
	if Engine.get_write_movie_path() == "" or DisplayServer.get_name() == "headless":
		return  # ordinary and headless runs are left alone (review R4 round 1, finding 2)
	if DisplayServer.window_get_mode() == DisplayServer.WINDOW_MODE_MINIMIZED:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
		_step("film window was minimised; restored")


func _to_background() -> void:
	if DisplayServer.get_name() == "headless" or Engine.get_write_movie_path() == "":
		return
	var right := 0
	for i in DisplayServer.get_screen_count():
		right = maxi(right, DisplayServer.screen_get_position(i).x + DisplayServer.screen_get_size(i).x)
	DisplayServer.window_set_flag(DisplayServer.WINDOW_FLAG_MINIMIZE_DISABLED, true)
	DisplayServer.window_set_position(Vector2i(right + 200, 0))
	_step("film window moved off-screen to x=%d" % (right + 200))


## A second thread prints the engine's process and drawn frame counts every 5 s. If a filmed run stalls and the
## counts stop moving, the main loop itself is stuck (inside drawing); if they keep moving, a wait missed its signal.
func _heartbeat() -> void:
	var last := Time.get_ticks_msec()
	while not _beat_stop:
		OS.delay_msec(100)
		if Time.get_ticks_msec() - last >= 5000:
			last = Time.get_ticks_msec()
			print("RUN BEAT t=%d f=%d drawn=%d" % [last, Engine.get_process_frames(), Engine.get_frames_drawn()])
			_window_beat.call_deferred()


## Main-thread half of the heartbeat: the window state that decides whether the engine draws a frame.
func _window_beat() -> void:
	print("RUN WINDOW mode=%d can_draw=%s focused=%s render_loop=%s low_cpu=%s pos=%s no_focus=%s" % [
		DisplayServer.window_get_mode(), DisplayServer.window_can_draw(), DisplayServer.window_is_focused(),
		RenderingServer.render_loop_enabled, OS.low_processor_usage_mode, DisplayServer.window_get_position(),
		DisplayServer.window_get_flag(DisplayServer.WINDOW_FLAG_NO_FOCUS)])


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
		var response: Dictionary
		var pressed := action.has("press")
		if pressed:
			if scene == null or not scene.has_method("press_business"):
				return _fail(record_path, "action %d: the main scene has no Business tab" % (i + 1))
			await scene.refresh()
			if action.has("act_as"):
				await scene.act_as(String(action.act_as))
			_step("action %d: press %s" % [i + 1, action.press])
			var done: Dictionary = await scene.press_business(String(action.press))
			if done.is_empty():
				return _fail(record_path, "action %d: Business tab control %s is not shown" % [i + 1, action.press])
			command = done.command
			response = done.response
		elif action.has("raw"):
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
		if not pressed:
			_step("action %d: send start" % (i + 1))
			response = await client.send(command, action.get("actor", null))
			_step("action %d: send done" % (i + 1))
		_last_response = response
		var body: Variant = response.get("body")
		var is_dict := typeof(body) == TYPE_DICTIONARY
		commands_sent.append(command)
		responses.append({
			"status": int(response.get("status", 0)),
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
				await _capture(name, String(c.get("camera", "")), c.get("use_meter", false) == true, c)


## Film evidence for one checkpoint: the meter used when asked, camera to the named view, display re-read from the
## service, frame saved.
func _capture(name: String, view: String, meter := false, c := {}) -> void:
	var scene := get_tree().current_scene
	if scene == null:
		return
	if c.has("act_as") and scene.has_method("act_as"):
		_step("capture %s: act as %s" % [name, c.act_as])
		await scene.act_as(String(c.act_as))
	if c.has("open") and scene.has_method("show_menu"):
		scene.show_menu(String(c.open))
	if c.get("show_reply", false) == true and scene.has_method("show_reply"):
		scene.show_reply(_last_response)
	if meter and scene.has_method("use_meter"):
		_step("capture %s: use the meter" % name)
		await scene.use_meter()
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
		# A3: a list is indexed by a whole number ("job.decisions.0.call"), as tools/check_completion.py does.
		if typeof(cur) == TYPE_ARRAY and part.is_valid_int() and int(part) >= 0 and int(part) < (cur as Array).size():
			cur = cur[int(part)]
			continue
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
