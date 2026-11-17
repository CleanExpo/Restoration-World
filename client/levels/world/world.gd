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
## The screen's one send gate (UNI-3390). The play bar, the job board and the claim card all get this one: while any
## command is out no control on the screen takes another, and the gate owns what became of the last one.
var _gate := RWSendGate.new()
## L3: the Business tab sends through the same gate. A scripted press waits for business_sent and reads _last_business.
signal business_sent
var _last_business := {}
## GET /permissions answers are numbered; an older answer that lands after a newer one is dropped.
var _perm_seq := 0
var _perm_rev := -1
var _perm_shown := 0
signal permissions_shown


func _ready() -> void:
	_home = HOME_BASE.instantiate()
	add_child(_home)
	_site = CLAIM_SITE.instantiate()
	add_child(_site)
	_site.use_gate(_gate)
	var panel := _home.business_panel()
	panel.use_gate(_gate)
	panel.post_requested.connect(func(role: String) -> void:
		_send_business(RWTypes.post_vacancy("ui-post-%d" % _client.revision(), _client.revision(), role)))
	panel.hire_requested.connect(func(vacancy_id: String, candidate_id: String) -> void:
		_send_business(RWTypes.hire_candidate("ui-hire-%d" % _client.revision(), _client.revision(), vacancy_id, candidate_id)))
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
	_play.use_gate(_gate)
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
	_board.use_gate(_gate)
	_board.start_requested.connect(func(scenario_id: String, house_type: String) -> void:
		send_play(RWTypes.start_job("ui-start-%d" % _client.revision(), _client.revision(),
			scenario_id, house_type)))
	_board.stops_called.connect(func(stops: Array) -> void:
		send_play(RWTypes.call_stops("ui-stops-%d" % _client.revision(), _client.revision(), stops)))
	_board.water_called.connect(func(category: int, water_class: Variant) -> void:
		send_play(RWTypes.call_water("ui-water-%d" % _client.revision(), _client.revision(),
			category, water_class)))
	_board.decision_called.connect(func(decision_id: String, option_id: String) -> void:
		send_play(RWTypes.call_decision("ui-decision-%d" % _client.revision(), _client.revision(),
			decision_id, option_id)))
	# UNI-3411: an investigation step and the cause call, through the same send path.
	_board.step_called.connect(func(step_id: String, option_id: String) -> void:
		send_play(RWTypes.call_step("ui-step-%d" % _client.revision(), _client.revision(), step_id, option_id)))
	_board.cause_called.connect(func(cause_id: String) -> void:
		send_play(RWTypes.call_cause("ui-cause-%d" % _client.revision(), _client.revision(), cause_id)))
	_board.finish_requested.connect(func() -> void:
		send_play(RWTypes.finish_job("ui-finish-%d" % _client.revision(), _client.revision())))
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
## The gate hears the revision first: a new revision on screen ends the request made on the old one and clears the
## play message, which described the screen before it (gate review of 0baab55, P1-POLL-LEAVES-FALSE-ACTION-FAILURE: a
## Finish with no answer still said it failed after a poll showed it done).
func _on_state(state: Dictionary) -> void:
	_gate.shown(int(state.get("revision", 0)))
	_show_level(level_for(state))
	_active()._show(state)
	_play.show_state(state, _views[shown_level()])
	_board.show_state(state)
	if int(state.get("revision", 0)) != _perm_rev:
		_perm_rev = int(state.get("revision", 0))
		refresh_permissions()  # a role change can change what the acting identity may do


## Sends one command the play bar or the job board asked for, at the revision on screen. This is the world's only
## sender, and it sends only with a token from the screen's gate: while a command is out it sends nothing and returns
## RWSendGate.NOT_SENT. The service decides. The answer goes to the gate with the token of the request that asked for
## it, and the gate owns what it means: a refusal shows its code and reason, and no answer or any other status outside
## 2xx says the command did not go through (gate review of a7d9d27, P1-HTTP500-ACTION-FAILURE-SILENT); an answer that
## arrives after the screen moved past the revision it was sent at, or after a newer request, changes nothing (gate
## review of 9b16d8c, delayed or double sends; review of 83e2f21).
func send_play(command: Dictionary) -> Dictionary:
	var token := _gate.take(RWSendGate.SCREEN)
	if token == 0:
		return RWSendGate.NOT_SENT
	var r: Dictionary = await _client.send(command)
	_gate.end(token, r)
	return r


## L3: sends a command the Business tab asked for, through the screen's gate, and shows a refusal on the tab.
func _send_business(command: Dictionary) -> void:
	var r: Dictionary = await send_play(command)
	_home.business_panel().show_reply(r)
	_last_business = {"command": command, "response": r}
	business_sent.emit()


## L3: the identity this screen acts as (a test identity held by the service). Every command after this is sent as it,
## and the Business tab shows what the service says it may do.
func act_as(identity: String) -> void:
	_home.business_panel().forget_permissions()  # before the actor changes: nothing may send as the new identity on the old answer
	_client.actor = identity
	await refresh_permissions()


## Asks the service what the acting identity may do (GET /permissions) and shows the answer on the Business tab. An
## identity the service does not know shows no actions.
func refresh_permissions() -> void:
	_perm_seq += 1
	var seq := _perm_seq
	var rev := _perm_rev
	var headers := PackedStringArray(["%s: %s" % [RWTypes.ACTOR_HEADER, _client.actor]])
	var r: Dictionary = await RWHttp.request(self, HTTPClient.METHOD_GET, _client.base_url + "/permissions", null, headers)
	if seq != _perm_seq:
		# A newer request is out (a new revision or identity); return once that one is shown, so a caller that awaits this
		# never reads the tab before the newest answer.
		while _perm_shown < seq:
			await permissions_shown
		return
	var ok: bool = r.ok and typeof(r.body) == TYPE_DICTIONARY and r.body.get("ok") == true
	_home.business_panel().show_permissions(r.body if ok else {}, rev)
	_perm_shown = seq
	permissions_shown.emit()


## L3 scripted runs: opens a HUD nav panel on the home base.
func show_menu(item: String) -> void:
	_home.show_menu(item)


## L3 scripted runs: shows a reply the run received (a command it sent directly) on the Business tab.
func show_reply(response: Dictionary) -> void:
	_home.business_panel().show_reply(response)


## L3 scripted runs: presses one Business tab control ("post:<role>" or "hire:<candidate id>") as a person would, and
## returns {"command", "response"}, or {} when that control is not shown or not enabled.
func press_business(key: String) -> Dictionary:
	_last_business = {}
	if not _home.business_panel().press(key):
		return {}
	if _last_business.is_empty():
		await business_sent
	return _last_business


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
	await refresh_permissions()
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
