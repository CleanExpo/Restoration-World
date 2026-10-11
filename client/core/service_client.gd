class_name RWServiceClient
extends Node
## Talks to the world service. Sends commands; reads state. Never computes or stores a rule outcome.
## The displayed state is always the last state the service returned.

signal state_changed(state: Dictionary)

var base_url := "http://127.0.0.1:8787"
var state: Dictionary = {}


func _init(url: String = "") -> void:
	if url != "":
		base_url = url


func refresh() -> Dictionary:
	var r: Dictionary = await RWHttp.get_json(self, base_url + "/world")
	if r.ok and typeof(r.body) == TYPE_DICTIONARY and RWTypes.is_world_state(r.body.get("state")):
		_accept(r.body.state)
	return r


## Acting identity sent with every command. The service decides whether it may act; the client does not.
var actor := RWTypes.LOCAL_TEST_IDENTITY_ID


## Sends one command built with RWTypes. Returns the service response unchanged.
## `as_actor` overrides the identity for one call (negative tests only); "" sends no identity at all.
func send(command: Dictionary, as_actor: Variant = null) -> Dictionary:
	var who: String = actor if as_actor == null else String(as_actor)
	var headers := PackedStringArray()
	if who != "":
		headers.append("%s: %s" % [RWTypes.ACTOR_HEADER, who])
	var r: Dictionary = await RWHttp.request(self, HTTPClient.METHOD_POST, base_url + "/command", command, headers)
	if typeof(r.body) == TYPE_DICTIONARY and RWTypes.is_world_state(r.body.get("state")):
		_accept(r.body.state)
	return r


func health() -> Dictionary:
	return await RWHttp.get_json(self, base_url + "/health")


func revision() -> int:
	return int(state.get("revision", 0))


func _accept(next: Dictionary) -> void:
	state = next
	state_changed.emit(state)
