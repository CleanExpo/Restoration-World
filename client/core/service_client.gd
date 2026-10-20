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
## Number of the request whose result set link_ok.
var _link_seq := 0
## System time a display client last put a state on screen, "" before the first. A reply the screen drops does not move
## it, so the outage line names the update actually shown (release review of 18b1d98,
## P1-DISCARDED-STATE-ADVANCES-LAST-UPDATE-TIME).
static var shown_time := ""
## Display clients (the world and the levels set this) never step the screen back to an older service revision: a slow
## reply cannot undo a decision just drawn (pre-review of 743ad69, F13; release review of 756d241,
## P1-REQUEST-ORDER-REGRESSES-DECISION: ordering by when a request was sent was wrong both ways). A lower revision is
## shown only when a request sent after the first lower reply also returns lower: the service was reset or restarted.
## Once a reset is shown, a reply to a request sent before the reset is dropped, so it cannot bring the old state back
## (release review of 8e97a91, P1-RESET-REPLAYS-PRE-RESET-STATE).
## The state is shared by every display client, because the world and the claim site each have one.
var ordered := false
static var _issued := 0
static var _shown_rev := -1
## _issued when the first lower reply arrived; -1 while none is pending.
static var _low_mark := -1
## Requests numbered at or below this were sent before the last reset was shown; their replies are dropped.
static var _floor := 0


func _init(url: String = "") -> void:
	if url != "":
		base_url = url


func refresh() -> Dictionary:
	var seq := _begin()
	var r: Dictionary = await RWHttp.get_json(self, base_url + "/world")
	if r.ok and typeof(r.body) == TYPE_DICTIONARY and RWTypes.is_world_state(r.body.get("state")):
		_set_link(seq, true, "")
		_finish(seq, r.body.state)
	else:
		_set_link(seq, false, "no answer" if int(r.get("status", 0)) == 0 else "HTTP %d" % int(r.status))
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
	if ordered and _on_screen():
		shown_time = Time.get_time_string_from_system()
	state = next
	state_changed.emit(state)


## Whether the level that owns this client is on screen. A hidden level's client (the home base keeps polling while the
## claim site is shown) does not move shown_time (release review of 6a95c81, P1-HIDDEN-HOME-POLL-ADVANCES-OUTAGE-TIME).
## The world's own client always draws onto the level shown.
func _on_screen() -> bool:
	var owner_node := get_parent()
	if owner_node is Node3D:
		return (owner_node as Node3D).is_visible_in_tree()
	if owner_node is CanvasItem:
		return (owner_node as CanvasItem).is_visible_in_tree()
	return true


static func _begin() -> int:
	_issued += 1
	return _issued


## Shows a reply. A display client drops a revision older than the one shown, unless a request sent after the first
## older reply confirms it.
func _finish(seq: int, next: Dictionary) -> void:
	if not ordered:
		_accept(next)
		return
	if seq <= _floor:
		return
	var rev := int(next.get("revision", 0))
	if rev >= _shown_rev or (_low_mark >= 0 and seq > _low_mark):
		# Every request still in flight is dropped, not only those before the first lower reply: that reply may have been an
		# ordinary stale poll from before the reset (internal pre-review of a574a8c).
		if rev < _shown_rev:
			_floor = _issued
		_shown_rev = rev
		_low_mark = -1
		_accept(next)
	elif _low_mark < 0:
		_low_mark = _issued


## Polls can overlap, so the link shown is the newest request's, whichever finishes last: an older failed poll cannot mark
## a live service down (release review of 4c921d3, P1-STALE-POLL-MARKS-LIVE-SERVICE-OFFLINE).
func _set_link(seq: int, ok: bool, detail: String) -> void:
	if seq < _link_seq:
		return
	_link_seq = seq
	link_ok = ok
	link_changed.emit(ok, detail)
