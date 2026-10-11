extends Control
## Placeholder main scene until L1. Shows the state the service holds; computes nothing.

var _client: RWServiceClient
var _label: Label


func _ready() -> void:
	_label = Label.new()
	_label.position = Vector2(24, 24)
	add_child(_label)
	var url: String = load("res://core/boot.gd").user_arg("--rw-service=")
	_client = RWServiceClient.new(url)
	add_child(_client)
	_client.state_changed.connect(_show)
	var r := await _client.refresh()
	if not r.ok:
		_label.text = "Restoration World: service not reachable at %s" % _client.base_url


func _show(state: Dictionary) -> void:
	_label.text = "Restoration World (simulation)\nstage: %s   revision: %d\ncapacity: %s" % [
		state.get("stage"), int(state.get("revision", 0)), str(state.get("warehouse", {}).get("availableCapacity"))]
