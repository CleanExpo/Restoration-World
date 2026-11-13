class_name RWWorld
extends Node
## L2 main scene. Holds the levels and shows the one the service state names: the claim site while a claim is open
## (present and not complete), the job site while a library job is on site (A2c), the home base otherwise. The level follows the service; the client never moves the
## technician on its own. Scripted runs call camera_ready, show_view, refresh and displayed_state on this scene, and it
## passes each to the level on screen.

const HOME_BASE := preload("res://levels/l1_home_base/home_base.tscn")
const CLAIM_SITE := preload("res://levels/l2_claim_site/claim_site.tscn")
const HOME := "home-base"
const SITE := "claim-site"
const JOB := "job-site"
const REFRESH_S := 1.0

var _client: RWServiceClient
var _home: RWHomeBase
var _site: RWClaimSite
var _job: RWJobSite
## Shown while the service does not answer: the screen keeps the last state and says how old it is (pre-review of
## 743ad69, F12: an outage looked like current data).
var _link_label: Label
## Demo slice item 6a: the controls a person plays with, and the camera view on screen in each level.
var _play: RWPlayControls
## A1: the job board, the service's scenario library on the home base.
var _board: RWJobBoard
var _views := {HOME: "wide", SITE: "claim-wide", JOB: "house-wide"}
## Counts play commands sent, so only the newest one's result is shown.
var _play_seq := 0
## The revision the play message belongs to: a message is about the screen it was shown on.
var _play_rev := -1


func _ready() -> void:
	_home = HOME_BASE.instantiate()
	add_child(_home)
	_site = CLAIM_SITE.instantiate()
	add_child(_site)
	_job = RWJobSite.new()
	add_child(_job)
	_show_level(HOME)
	var url: String = load("res://core/boot.gd").user_arg("--rw-service=")
	_client = RWServiceClient.new(url)
	_client.ordered = true
	add_child(_client)
	_client.state_changed.connect(_on_state)
	_client.link_changed.connect(_on_link)
	var layer := CanvasLayer.new()
	layer.layer = 12
	add_child(layer)
	_link_label = Label.new()
	_link_label.theme = preload("res://assets/theme/hud_theme.tres")
	_link_label.set_anchors_and_offsets_preset(Control.PRESET_CENTER_TOP)
	_link_label.offset_top = 64
	_link_label.add_theme_color_override("font_color", Color(1.0, 0.55, 0.45))
	_link_label.visible = false
	layer.add_child(_link_label)
	var timer := Timer.new()
	timer.wait_time = REFRESH_S
	timer.autostart = true
	timer.timeout.connect(func() -> void: _client.refresh())
	add_child(timer)
	_play = RWPlayControls.new()
	add_child(_play)
	_play.create_requested.connect(func(n: String, a: Dictionary) -> void:
		send_play(RWTypes.create_business("ui-create-%d" % _client.revision(), _client.revision(), n, a)))
	_play.enter_requested.connect(func() -> void:
		send_play(RWTypes.enter_claim("ui-enter-%d" % _client.revision(), _client.revision())))
	_play.job_requested.connect(func(source: String, time: String) -> void:
		send_play(RWTypes.enter_job("ui-job-%d" % _client.revision(), _client.revision(), source, time)))
	_play.complete_requested.connect(func() -> void:
		send_play(RWTypes.complete_claim("ui-complete-%d" % _client.revision(), _client.revision())))
	_play.next_view_requested.connect(next_view)
	_play.meter_requested.connect(use_meter)
	_board = RWJobBoard.new()
	add_child(_board)
	_board.start_requested.connect(func(scenario_id: String, house_type: String) -> void:
		_send_board(RWTypes.start_job("ui-start-%d" % _client.revision(), _client.revision(),
			scenario_id, house_type)))
	_board.stops_called.connect(func(stops: Array) -> void:
		_send_board(RWTypes.call_stops("ui-stops-%d" % _client.revision(), _client.revision(), stops)))
	_board.water_called.connect(func(category: int, water_class: Variant) -> void:
		_send_board(RWTypes.call_water("ui-water-%d" % _client.revision(), _client.revision(),
			category, water_class)))
	_board.decision_called.connect(func(decision_id: String, option_id: String) -> void:
		_send_board(RWTypes.call_decision("ui-decision-%d" % _client.revision(), _client.revision(),
			decision_id, option_id)))
	_board.finish_requested.connect(func() -> void:
		_send_board(RWTypes.finish_job("ui-finish-%d" % _client.revision(), _client.revision())))
	_client.refresh()


## The level a service state names. A claim that is present and not complete means the technician is on site; so does a
## library job on site whose house the library holds a model for.
static func level_for(state: Dictionary) -> String:
	var claim: Variant = state.get("claim")
	if typeof(claim) == TYPE_DICTIONARY and claim.get("stage") != RWTypes.CLAIMSTAGE_COMPLETE:
		return SITE
	if not RWJobSite.job_house(state).is_empty():
		return JOB
	return HOME


## Every state the world reads shows the level it names and is drawn on that level, so ordinary polling keeps the site
## current without a scripted refresh (gate review of 80ad87d, P1-L2-STALE-NORMAL-PLAY: the claim site has no poll of its
## own and showed an empty card after the world switched to it).
## A new revision on screen clears the play message, which described the screen before it (gate review of 0baab55,
## P1-POLL-LEAVES-FALSE-ACTION-FAILURE: a Finish with no answer still said it failed after a poll showed it done).
func _on_state(state: Dictionary) -> void:
	_show_level(level_for(state))
	_active()._show(state)
	if int(state.get("revision", 0)) != _play_rev:
		_play_rev = int(state.get("revision", 0))
		_play.show_refusal("", "")
	_play.show_state(state, _views[shown_level()])
	_board.show_state(state)


## Sends one job-board command and hands the answer back to the board with the token of the request that asked for
## it, so an answer that arrives out of order cannot unlock a newer request (review of 83e2f21).
func _send_board(command: Dictionary) -> void:
	var token := _board.sent_token()
	_board.show_send_result(token, await send_play(command))


## Sends one command a play control asked for, at the revision on screen. The service decides; a refusal shows its code
## and reason, and no answer or any other status outside 2xx says the command did not go through (gate review of
## a7d9d27, P1-HTTP500-ACTION-FAILURE-SILENT: a 500 with no refusal body cleared the message). A result arriving after a
## newer play command was sent is not shown, and one arriving after the screen moved past the revision it was sent at
## clears the message instead: it describes a screen no longer shown (gate review of 9b16d8c, delayed or double sends).
func send_play(command: Dictionary) -> Dictionary:
	_play_seq += 1
	var seq := _play_seq
	var r: Dictionary = await _client.send(command)
	if seq != _play_seq:
		return r
	if _client.revision() != int(command.get("expectedRevision", -1)):
		_play.show_refusal("", "")
		return r
	var body: Variant = r.get("body")
	var status := int(r.get("status", 0))
	if typeof(body) == TYPE_DICTIONARY and body.get("ok") == false:
		_play.show_refusal(String(body.get("code", "refused")), String(body.get("reason", "")))
	elif status == 0:
		_play.show_failure("no answer from the service")
	elif not r.get("ok", false):
		_play.show_failure("HTTP %d" % status)
	else:
		_play.show_refusal("", "")
	return r


## Steps the level on screen to its next camera view, in the order the level lists them.
func next_view() -> void:
	var level := _active()
	var keys: Array = level.VIEWS.keys()
	var view: String = keys[(keys.find(_views[shown_level()]) + 1) % keys.size()]
	_views[shown_level()] = view
	_play.show_state(_client.state, view)
	await level.show_view(view)


## Puts the moisture meter on the claim site's hidden damage (demo slice item 4). Moves the camera; sends nothing.
func use_meter() -> void:
	if shown_level() != SITE:
		return
	_views[SITE] = "meter"
	_play.show_state(_client.state, "meter")
	await _site.use_meter()


## The service answered or did not. While it does not, the line names the last update and the card takes no choice.
func _on_link(ok: bool, detail: String) -> void:
	_link_label.visible = not ok
	_link_label.text = "" if ok else "Service unreachable (%s). Showing the last update, from %s." % [detail,
		RWServiceClient.shown_time if RWServiceClient.shown_time != "" else "never"]
	_site.set_link_ok(ok)


func _show_level(level: String) -> void:
	_site.set_active(level == SITE)
	_job.set_active(level == JOB)
	_home.set_active(level == HOME)


## The level on screen, read from which level is visible (not from the state it was given).
func shown_level() -> String:
	var shown := "none"
	for level: Array in [[SITE, _site.visible], [JOB, _job.visible], [HOME, _home.visible]]:
		if level[1]:
			if shown != "none":
				return "none"
			shown = level[0]
	return shown


func _active() -> Node:
	match shown_level():
		SITE:
			return _site
		JOB:
			return _job
	return _home


func camera_ready() -> void:
	await _active().camera_ready()


## Reads the service, shows the level it names, then has that level re-read and render.
func refresh() -> Dictionary:
	var r: Dictionary = await _client.refresh()
	await _active().refresh()
	return r


## Moves the camera of the level the service names to `view`. A view the level does not have is an error.
func show_view(view: String) -> void:
	await _client.refresh()
	var level := _active()
	if not level.VIEWS.has(view):
		push_error("%s has no camera view %s" % [shown_level(), view])
		return
	# The level renders the latest state before the camera moves, so a checkpoint after the move never reads a card
	# built in the same frame and not yet laid out (L2 round 3: the claim-wide read raced the level's own refresh).
	await level.refresh()
	_views[shown_level()] = view
	await level.show_view(view)


func displayed_state() -> Dictionary:
	var shown: Dictionary = _active().displayed_state()
	shown["level"] = shown_level()
	shown["job_board"] = _board.displayed()
	return shown
