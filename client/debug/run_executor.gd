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
	var commands_sent: Array = []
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
		var response: Dictionary = await client.send(command, action.get("actor", null))
		var body: Variant = response.body
		var is_dict := typeof(body) == TYPE_DICTIONARY
		commands_sent.append(command)
		responses.append({
			"status": response.status,
			"code": String(body.get("code", "")) if is_dict else "",
			"reason": String(body.get("reason", "")) if is_dict else "",
			"replayed": bool(body.get("replayed", false)) if is_dict else false,
		})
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
		"commands_sent": commands_sent,
		"responses": responses,
		"states": states,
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
