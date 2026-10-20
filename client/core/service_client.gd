class_name RWServiceClient
extends Node
## Talks to the world service. Sends commands; reads state. Never computes or stores a rule outcome.
## The displayed state is always the last state the service returned.

signal state_changed(state: Dictionary)
## Whether the last read reached the service (ok) and, if not, why ("no answer" or "HTTP <status>").
signal link_changed(ok: bool, detail: String)

var base_url := "http://127.0.0.1:8787"
var state: Dictionary = {}
var link_ok := true
## System time of the last read that returned a state, "" before the first.
var last_ok_time := ""
## Every request in this client process, across all clients, is numbered when it starts. A reply from a request older
## than the newest reply already shown is dropped, so a slow poll cannot undo a decision just drawn (pre-review of
## 743ad69, F13: the world and the claim site each have a client).
static var _issued := 0
static var _shown_seq := 0


func _init(url: String = "") -> void:
	if url != "":
		base_url = url


func refresh() -> Dictionary:
	var seq := _begin()
	var r: Dictionary = await RWHttp.get_json(self, base_url + "/world")
	if r.ok and typeof(r.body) == TYPE_DICTIONARY and RWTypes.is_world_state(r.body.get("state")):
		last_ok_time = Time.get_time_string_from_system()
		_set_link(true, "")
		_finish(seq, r.body.state)
	else:
		_set_link(false, "no answer" if int(r.get("status", 0)) == 0 else "HTTP %d" % int(r.status))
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
	var seq := _begin()
	var r: Dictionary = await RWHttp.request(self, HTTPClient.METHOD_POST, base_url + "/command", command, headers)
	if typeof(r.body) == TYPE_DICTIONARY and RWTypes.is_world_state(r.body.get("state")):
		_finish(seq, r.body.state)
	return r


func health() -> Dictionary:
	return await RWHttp.get_json(self, base_url + "/health")


func revision() -> int:
	return int(state.get("revision", 0))


func _accept(next: Dictionary) -> void:
	state = next
	state_changed.emit(state)


static func _begin() -> int:
	_issued += 1
	return _issued


## Shows a reply unless a reply to a newer request is already shown.
func _finish(seq: int, next: Dictionary) -> void:
	if seq < _shown_seq:
		return
	_shown_seq = seq
	_accept(next)


func _set_link(ok: bool, detail: String) -> void:
	link_ok = ok
	link_changed.emit(ok, detail)
