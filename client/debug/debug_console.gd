extends CanvasLayer
## DebugConsole: privileged playtest controls (state, goto, fixture, reset). DEBUG HARNESS BUILDS ONLY.
## This file lives under res://debug/, which the player export excludes. Every control targets the
## isolated test service and refuses unless that service reports mode "test". The service enforces the
## same rule on its side, and its privileged controls only replay ordinary commands.

const MARKER := "RW_DEBUG_CONSOLE_PRESENT"
const TOGGLE_KEY := KEY_F12
const DEFAULT_TEST_SERVICE := "http://127.0.0.1:8788"

var test_service_url := DEFAULT_TEST_SERVICE
var _open := false
var _label: Label


func _ready() -> void:
	layer = 100
	var url: String = load("res://core/boot.gd").user_arg("--rw-test-service=")
	if url != "":
		test_service_url = url
	_label = Label.new()
	_label.text = "DEBUG CONSOLE (test service only)"
	_label.visible = false
	add_child(_label)


func _unhandled_input(event: InputEvent) -> void:
	var key := event as InputEventKey
	if key and key.pressed and not key.echo and key.keycode == TOGGLE_KEY:
		_open = not _open
		_label.visible = _open


func is_open() -> bool:
	return _open


## True only if the configured service says it is the isolated test service.
func is_test_service() -> bool:
	var r: Dictionary = await RWHttp.get_json(self, test_service_url + "/health")
	return r.ok and typeof(r.body) == TYPE_DICTIONARY and r.body.get("mode") == RWTypes.SERVICEMODE_TEST


func reset() -> Dictionary:
	return await _privileged("/test/reset", {})


func goto_stage(stage: String) -> Dictionary:
	return await _privileged("/test/goto", {"stage": stage})


func load_fixture(commands: Array) -> Dictionary:
	return await _privileged("/test/fixture", {"commands": commands})


func world_state() -> Dictionary:
	var r: Dictionary = await RWHttp.get_json(self, test_service_url + "/world")
	return r.body.get("state", {}) if r.ok and typeof(r.body) == TYPE_DICTIONARY else {}


func _privileged(path: String, body: Dictionary) -> Dictionary:
	if not await is_test_service():
		return {"status": 0, "ok": false, "body": {"code": "not-test-service"}}
	return await RWHttp.post_json(self, test_service_url + path, body)
