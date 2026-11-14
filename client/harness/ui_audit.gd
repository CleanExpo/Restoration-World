extends SceneTree
## UI audit (SP-01, gaps G2 and G3 in docs/STAFF_TRACK_FRAMEWORK.md). Run:
##   <godot console exe> --headless --path client --script res://harness/ui_audit.gd [-- --control]
## Presses every HUD nav button and every decision-card option row through real viewport input, as a person would: a
## mouse click at the control's centre, and keyboard focus plus Enter. Checks:
##   - every nav button has a pressed handler and opens its own information panel, showing RWHud.NAV_INFO for that item;
##   - every option row, while the claim is on site, emits option_chosen with its own option id, by mouse and by keyboard;
##   - after the decision no row can be chosen;
##   - on the claim site, a click on a row sends one decide-claim command with that option id and the revision on screen.
## The live service is not used: the claim site's service client is replaced by a recorder. The click against the live
## service is the live click test (gap G53).
##   - on the world's screen, while a command is out, every command control is unavailable and a click on another
##     widget's control sends nothing (UNI-3390: one send gate for the play bar, the job board and the claim card).
## `--control` plants single defects and fails unless each raises its own named finding.
## Exit 0 = pass, 1 = a check failed.

const OPTIONS := ["dry-in-place", "lift-and-dry", "replace-flooring", "power-on-shortcut"]
const SCREEN := Vector2i(1920, 1080)
## The decided claim as the live service returns it (fresh live service, create-business, enter-claim, decide-claim
## dry-in-place, then GET /world; captured 21/10/2026).
const REAL_CLAIM := "res://harness/l2_decided_claim.json"
## B1: a level run whose assertions hold the job builder lists the live service sends (run_level.py checks them).
const B1_RUN := "res://harness/runs/b1-drain-hose-four-warm-days.json"
## A1: the service's library and largest job card (kept equal to the service by tools/check_l2_values.py).
const A1_JOB := "res://harness/a1_library_job.json"

var fails: Array[String] = []


## Records the commands the claim site or the world sends instead of sending them, answers with `reply`, and never polls
## a real service.
class Recorder extends RWServiceClient:
	signal released
	var sent: Array = []
	var reply: Dictionary = {"status": 200, "ok": true, "body": {"ok": true}}
	## While true, each send waits for `released` and then answers with the reply set at that moment.
	var hold := false

	func send(command: Dictionary, _as_actor: Variant = null) -> Dictionary:
		sent.append(command)
		if hold:
			await released
		return reply

	func refresh() -> Dictionary:
		return {}


## A planted defect (--control): a send gate that ends the request at a new revision and keeps what it said about it.
class KeepsOutcome extends RWSendGate:
	func shown(revision: int) -> void:
		if revision == _revision:
			return
		_revision = revision
		_active = 0
		changed.emit()


func _initialize() -> void:
	_run.call_deferred()


func _run() -> void:
	# A script that does not compile, or a check stopped by a script error, must not read as a pass.
	var broken := _broken_scripts("res://")
	if not broken.is_empty():
		printerr("scripts do not compile: ", broken)
		quit(2)
		return
	root.size = SCREEN
	await _all("")
	if "--control" in OS.get_cmdline_user_args():
		await _controls()
	if fails.is_empty():
		print("UI AUDIT: PASS")
		quit(0)
	else:
		print("UI AUDIT: FAIL (", fails.size(), " problems)")
		quit(1)


## The three checks on the untouched UI; each must run to its end.
func _all(prefix: String) -> void:
	if not await audit_hud(Callable(), prefix + "hud"):
		_fail(prefix + "hud: the check stopped before its end (script error)")
	if not await audit_panel(Callable(), prefix + "claim panel"):
		_fail(prefix + "claim panel: the check stopped before its end (script error)")
	if not await audit_site(Callable(), prefix + "claim site"):
		_fail(prefix + "claim site: the check stopped before its end (script error)")
	if not await audit_play(Callable(), prefix + "play controls"):
		_fail(prefix + "play controls: the check stopped before its end (script error)")


## Every .gd under dir, outside the addons and the test suites, that does not compile.
func _broken_scripts(dir: String) -> Array[String]:
	var out: Array[String] = []
	for sub in DirAccess.get_directories_at(dir):
		if not (dir == "res://" and sub in ["addons", "tests", ".godot"]):
			out.append_array(_broken_scripts(dir.path_join(sub)))
	for file in DirAccess.get_files_at(dir):
		if file.get_extension().to_lower() == "gd":
			var s := load(dir.path_join(file)) as GDScript
			if s == null or not s.can_instantiate():
				out.append(dir.path_join(file))
	return out


func _fail(msg: String) -> void:
	fails.append(msg)
	printerr("FAIL: ", msg)


## A left click at the control's centre: pointer moves there, button goes down, then up.
func _click(c: Control) -> void:
	var at := c.get_global_rect().get_center()
	var move := InputEventMouseMotion.new()
	move.position = at
	move.global_position = at
	root.push_input(move)
	for down in [true, false]:
		var e := InputEventMouseButton.new()
		e.button_index = MOUSE_BUTTON_LEFT
		e.pressed = down
		e.position = at
		e.global_position = at
		root.push_input(e)
	await process_frame


## Keyboard: the control takes focus (if it can), then Enter goes down and up.
func _enter(c: Control) -> void:
	c.grab_focus()
	await process_frame
	for down in [true, false]:
		var e := InputEventKey.new()
		e.keycode = KEY_ENTER
		e.physical_keycode = KEY_ENTER
		e.pressed = down
		root.push_input(e)
	await process_frame
	var holder := root.gui_get_focus_owner()
	if holder != null:
		holder.release_focus()


## One press by the named means: "click" or "keyboard".
func _press(c: Control, how: String) -> void:
	if how == "click":
		await _click(c)
	else:
		await _enter(c)


func _settle() -> void:
	for i in 3:
		await process_frame


func audit_hud(plant: Callable, label: String) -> bool:
	var hud := RWHud.new()
	root.add_child(hud)
	if plant.is_valid():
		plant.call(hud)
	await _settle()
	for b: Button in hud._nav_buttons:
		var item := b.text
		if b.pressed.get_connections().is_empty():
			_fail("%s: nav button %s has no handler" % [label, item])
		for how in ["click", "keyboard"]:
			hud.close_menu()
			await _press(b, how)
			if hud.open_menu_item() != item:
				_fail("%s: %s on nav button %s opened %s" % [label, how, item, hud.open_menu_item() if hud.open_menu_item() != "" else "nothing"])
			elif hud._menu_text.text != RWHud.NAV_INFO[item]:
				_fail("%s: nav button %s shows text other than its NAV_INFO entry" % [label, item])
	hud.close_menu()
	hud.free()
	return true


static func _claim(stage: String) -> Dictionary:
	var options := []
	for id in OPTIONS:
		options.append({"id": id, "label": "Option " + id, "effects": {"dryingTimeHours": 48, "costAud": 1000, "clientSatisfaction": 1, "reputation": 1}})
	return {"title": "Audit claim", "stage": stage, "options": options}


## plant(panel, stage) runs after each show_claim, so a defect can target the on-site card or the decided card.
func audit_panel(plant: Callable, label: String) -> bool:
	var panel := RWClaimPanel.new()
	root.add_child(panel)
	var got: Array = []
	var revision := 0
	panel.option_chosen.connect(func(id: String) -> void: got.append(id))
	panel.show_claim(_claim(RWTypes.CLAIMSTAGE_ON_SITE))
	if plant.is_valid():
		plant.call(panel, RWTypes.CLAIMSTAGE_ON_SITE)
	await _settle()
	if panel.option_rows().size() != OPTIONS.size():
		_fail("%s: %d option rows for %d options" % [label, panel.option_rows().size(), OPTIONS.size()])
	_one_line(panel, label)
	for r in panel.option_rows():
		for how in ["click", "keyboard"]:
			got.clear()
			await _press(r.box, how)
			if got != [r.id]:
				_fail("%s: %s on option %s chose %s" % [label, how, r.id, got])
			# One press is one request; a newer revision ends it, as the service's answer does in play. The card redraws
			# its rows then, so the planted defect is planted again, as after show_claim.
			revision += 1
			panel.revision_shown(revision)
			if plant.is_valid():
				plant.call(panel, RWTypes.CLAIMSTAGE_ON_SITE)
	panel.show_claim(_claim(RWTypes.CLAIMSTAGE_DECIDED))
	if plant.is_valid():
		plant.call(panel, RWTypes.CLAIMSTAGE_DECIDED)
	await _settle()
	for r in panel.option_rows():
		got.clear()
		await _click(r.box)
		await _enter(r.box)
		if not got.is_empty():
			_fail("%s: option %s can be chosen after the decision (chose %s)" % [label, r.id, got])
	# The service's own claim has the widest numbers the card shows (96 h, AUD 4,300, -12, -15).
	panel.show_claim(JSON.parse_string(FileAccess.get_file_as_string(REAL_CLAIM)))
	if plant.is_valid():
		plant.call(panel, RWTypes.CLAIMSTAGE_DECIDED)
	await _settle()
	_one_line(panel, label + " (service claim)")
	panel.free()
	return true


## Each option's four effects sit on one line of the card (Burst Hose R2): the effect row wraps a label that does not
## fit rather than clipping it, so a label too long for WIDTH shows as a second line.
func _one_line(panel: RWClaimPanel, label: String) -> void:
	for r: Dictionary in panel._rows:
		var ys := {}
		for key in ["drying_time", "cost", "client_satisfaction", "reputation"]:
			ys[roundi((r[key] as Control).global_position.y)] = true
		if ys.size() != 1:
			_fail("%s: option %s shows its effects on %d lines" % [label, r.id, ys.size()])


## The claim site with a recorder for a service: a click on a row sends exactly one decide-claim command for that
## option against the revision on screen.
func audit_site(plant: Callable, label: String) -> bool:
	var site: RWClaimSite = (load("res://levels/l2_claim_site/claim_site.tscn") as PackedScene).instantiate()
	root.add_child(site)
	var rec := Recorder.new()
	site._client = rec
	site.add_child(rec)
	site.set_active(true)
	site._show({"revision": 2, "claim": _claim(RWTypes.CLAIMSTAGE_ON_SITE)})
	if plant.is_valid():
		plant.call(site)
	await _settle()
	var row: Dictionary = site._panel.option_rows()[1]
	await _click(row.box)
	await _settle()
	var want := RWTypes.decide_claim("ui-decide-2-%s" % row.id, 2, row.id)
	if rec.sent != [want]:
		_fail("%s: a click on option %s sent %s, expected %s" % [label, row.id, rec.sent, [want]])
	site.free()
	return true


## Demo slice item 6a: the world with a recorder for a service, walked through the four states a person plays through.
## In each, only the controls that state allows are shown, and a click on the one that is shows sends exactly its command
## at the revision on screen. Next view steps the camera; a refused command shows the service's code and reason, and a
## command answered with an error status says so. In every state, and after each failed Finish, the play bar and the
## start form cover no other panel on screen (gate review of a7d9d27). Demo slice item 4: Use the meter is shown while the
## claim site is on screen (on site and decided) and nowhere else; a click on it sends no command, moves the claim site to
## its meter view and puts the meter on the hidden wall.
## plant(world, state_name) runs after each state is shown.
func audit_play(plant: Callable, label: String) -> bool:
	var world: RWWorld = (load("res://levels/world/world.tscn") as PackedScene).instantiate()
	root.add_child(world)
	await _settle()
	var real := world._client
	real.state_changed.disconnect(world._on_state)
	world.remove_child(real)
	real.free()
	var rec := Recorder.new()
	world._client = rec
	world.add_child(rec)
	rec.state_changed.connect(world._on_state)
	var play := world._play
	var business := {"name": "Audit Restorers", "currency": "AUD", "stats": {"reputation": 0, "businessCredits": 0}}
	# The service's own decided claim, so the card is as tall as in play (the stub's short text left room the real card
	# does not: gate review of a7d9d27).
	var decided: Dictionary = JSON.parse_string(FileAccess.get_file_as_string(REAL_CLAIM))
	var on_site := decided.duplicate(true)
	on_site.merge({"stage": RWTypes.CLAIMSTAGE_ON_SITE, "chosenOptionId": null, "consequence": null}, true)
	var complete := decided.duplicate(true)
	complete.stage = RWTypes.CLAIMSTAGE_COMPLETE
	var completed_state := {"revision": 4, "stage": "briefing", "business": business, "claim": complete}
	var states := [
		["no business", {"revision": 0, "stage": "briefing", "business": null, "claim": null}, "form", play.start_button,
			RWTypes.create_business("ui-create-0", 0, RWPlayControls.DEFAULTS.name, {"line1": RWPlayControls.DEFAULTS.line1,
				"suburb": RWPlayControls.DEFAULTS.suburb, "region": RWPlayControls.DEFAULTS.region,
				"postcode": RWPlayControls.DEFAULTS.postcode, "country": "AU"})],
		["home base", {"revision": 1, "stage": "briefing", "business": business, "claim": null}, "job", play.job_button,
			RWTypes.enter_claim("ui-enter-1", 1)],
		["on site", {"revision": 2, "stage": "briefing", "business": business, "claim": on_site}, "", null, {}],
		["decided", {"revision": 3, "stage": "briefing", "business": business, "claim": decided}, "finish",
			play.finish_button, RWTypes.complete_claim("ui-complete-3", 3)],
	]
	for s in states:
		rec._accept(s[1])
		if plant.is_valid():
			plant.call(world, s[0])
		await _settle()
		var shown := {"form": play.form.visible, "job": play.job_button.visible, "finish": play.finish_button.visible,
			"meter": play.meter_button.visible}
		for key in shown:
			if shown[key] != (key == s[2] or (key == "meter" and s[0] in ["on site", "decided"])):
				_fail("%s: in state %s the %s control is %s" % [label, s[0], key, "shown" if shown[key] else "hidden"])
		_overlaps(world, "%s: in state %s" % [label, s[0]])
		if s[3] != null:
			rec.sent.clear()
			await _click(s[3])
			await _settle()
			if rec.sent != [s[4]]:
				_fail("%s: in state %s a click on %s sent %s, expected %s" % [label, s[0], (s[3] as Button).text, rec.sent, [s[4]]])
		if s[0] == "on site":
			rec.sent.clear()
			await _click(play.meter_button)
			await _settle()
			if not rec.sent.is_empty():
				_fail("%s: in state on site a click on %s sent %s, expected nothing" % [label, play.meter_button.text, rec.sent])
			if world._views[RWWorld.SITE] != "meter" or play.view_label.text != "View: meter":
				_fail("%s: Use the meter left the claim site in view %s and shows %s" % [label, world._views[RWWorld.SITE],
					JSON.stringify(play.view_label.text)])
			if world._site._world.get_node_or_null("meter") == null:
				_fail("%s: Use the meter put no meter on the hidden wall" % label)
	# The recorder took that Finish and sent no new state, so the command is still out (UNI-3390: one command at a time
	# on the screen). A newer revision ends it, as the service's answer does in play; then the decided screen again.
	rec._accept(completed_state)
	rec._accept(states[3][1])
	await _settle()
	# Still decided: a refused Finish (stale revision) and a Finish answered with HTTP 500 and no body.
	rec.reply = {"status": 409, "ok": false, "body": {"ok": false, "code": "stale-revision", "reason": "expected-3"}}
	await _click(play.finish_button)
	await _settle()
	if not (play.message.visible and play.message.text.contains("stale-revision (expected-3)")):
		_fail("%s: a refused Finish shows %s" % [label, JSON.stringify(play.message.text) if play.message.visible else "nothing"])
	_overlaps(world, "%s: after a refused Finish" % label)
	rec.reply = {"status": 500, "ok": false, "body": null}
	await _click(play.finish_button)
	await _settle()
	if not (play.message.visible and play.message.text.contains("HTTP 500")):
		_fail("%s: a Finish answered with HTTP 500 shows %s" % [label, JSON.stringify(play.message.text) if play.message.visible else "nothing"])
	_overlaps(world, "%s: after a Finish answered with HTTP 500" % label)
	# A Finish with no answer, then a poll shows the claim complete: the failure message goes with the old screen.
	rec.reply = {"status": 0, "ok": false, "body": null}
	await _click(play.finish_button)
	await _settle()
	if not (play.message.visible and play.message.text.contains("no answer")):
		_fail("%s: a Finish with no answer shows %s" % [label, JSON.stringify(play.message.text) if play.message.visible else "nothing"])
	rec._accept(completed_state)
	await _settle()
	if play.message.visible:
		_fail("%s: after a poll showed the claim complete the message shows %s" % [label, JSON.stringify(play.message.text)])
	rec._accept(states[3][1])
	await _settle()
	rec.reply = Recorder.new().reply
	# Delayed and double sends: Finish clicked twice at revision 3 sends one command (the second click finds the button
	# unavailable), the screen moves to the completed revision 4, then the reply arrives as a stale-revision refusal.
	# The message must not describe the screen that is gone.
	rec.hold = true
	rec.sent.clear()
	await _click(play.finish_button)
	await _click(play.finish_button)
	rec._accept(completed_state)
	await _settle()
	rec.reply = {"status": 409, "ok": false, "body": {"ok": false, "code": "stale-revision", "reason": "expected-4"}}
	rec.released.emit()
	rec.hold = false
	await _settle()
	if rec.sent.size() != 1:
		_fail("%s: a double click on Finish sent %d commands, expected 1" % [label, rec.sent.size()])
	if play.message.visible:
		_fail("%s: a Finish refused after the screen moved on shows %s" % [label, JSON.stringify(play.message.text)])
	# The completed home base: the service keeps the completed claim and refuses enter-claim while any claim exists, so
	# only Next view is offered.
	var done := {"form": play.form.visible, "job": play.job_button.visible, "finish": play.finish_button.visible,
		"meter": play.meter_button.visible}
	for key in done:
		if done[key]:
			_fail("%s: in state complete the %s control is shown" % [label, key])
	_overlaps(world, "%s: in state complete" % label)
	# An older Finish reply that arrives after a newer command's result leaves that newer result on screen.
	rec._accept(states[3][1])
	await _settle()
	rec.hold = true
	await _click(play.finish_button)
	rec._accept(completed_state)
	await _settle()
	rec.hold = false
	rec.reply = {"status": 409, "ok": false, "body": {"ok": false, "code": "invalid-stage", "reason": "claim-exists"}}
	await world.send_play(RWTypes.enter_claim("ui-enter-4", 4))
	rec.released.emit()
	await _settle()
	if not (play.message.visible and play.message.text.contains("invalid-stage (claim-exists)")):
		_fail("%s: an older Finish reply replaced the newer command's result, the message shows %s" % [label,
			JSON.stringify(play.message.text) if play.message.visible else "nothing"])
	rec.reply = Recorder.new().reply
	var before: String = world._views[world.shown_level()]
	await _click(play.view_button)
	var after: String = world._views[world.shown_level()]
	var keys: Array = world._active().VIEWS.keys()
	if after != keys[(keys.find(before) + 1) % keys.size()] or play.view_label.text != "View: " + after:
		_fail("%s: Next view went from %s to %s and shows %s" % [label, before, after, JSON.stringify(play.view_label.text)])
	# B1: the home base with the service's job builder, then a finished built job, where the builder comes back with the
	# debrief. The verdict is a size probe as long as the service's longest.
	var builder: Dictionary = {}
	for a in JSON.parse_string(FileAccess.get_file_as_string(B1_RUN)).assertions:
		if a.get("path") == "homeBase.jobBuilder":
			builder = a.equals
	var built := complete.duplicate(true)
	built.merge({"setup": {"waterSource": "drain-hose", "timeBeforeArrival": "four-warm-days"}, "siteNotes": [],
		"categoryCall": {"called": 2, "actual": 3, "accepted": [3], "correct": false, "why": "Too low: you called Category 2. "
			+ "A call that is too low dries contaminated material in place, which puts people at risk. Used wash water that "
			+ "sat four warm days is Category 3."}}, true)
	for s in [["home base with a job builder", {"revision": 5, "stage": "briefing", "business": business, "claim": null,
			"homeBase": {"areas": [], "jobBuilder": builder}}],
			["complete with a job builder", {"revision": 6, "stage": "briefing", "business": business, "claim": built,
			"homeBase": {"areas": [], "jobBuilder": builder}}]]:
		rec._accept(s[1])
		if plant.is_valid():
			plant.call(world, s[0])
		await _settle()
		if not (_shown(play.source_pick) and _shown(play.time_pick) and _shown(play.build_button)):
			_fail("%s: in state %s the job builder is not shown" % [label, s[0]])
		if s[1].claim != null and not _shown(play.debrief):
			_fail("%s: in state %s the debrief is not shown" % [label, s[0]])
		_overlaps(world, "%s: in state %s" % [label, s[0]])
	# A1: the service's library and its largest job card, on site, after both calls, and complete beside a completed claim
	# with its debrief (the most panels on screen at once). Start this job sends start-job for the first family's first
	# scenario on its first house, at the revision on screen.
	var a1: Dictionary = JSON.parse_string(FileAccess.get_file_as_string(A1_JOB))
	var home := {"areas": [], "jobBuilder": builder, "library": a1.library}
	var board := world._board
	for s in [["home base with the job board", 7, null, null, board.board],
			["library job on site", 8, null, a1.onSite, board.card],
			["library job called", 9, null, a1.called, board.card],
			["library job complete beside a completed claim", 10, built, a1.complete, board.card]]:
		rec._accept({"revision": s[1], "stage": "briefing", "business": business, "claim": s[2], "job": s[3], "homeBase": home})
		if plant.is_valid():
			plant.call(world, s[0])
		await _settle()
		if not _shown(s[4]):
			_fail("%s: in state %s the job board %s is not shown" % [label, s[0], "card" if s[4] == board.card else "list"])
		_overlaps(world, "%s: in state %s" % [label, s[0]])
		if s[0] == "home base with the job board":
			var family: String = a1.library.families[0].id
			var first: Dictionary = {}
			for x in a1.library.scenarios:
				if x.family == family and first.is_empty():
					first = x
			# UNI-3390, one send gate for the screen: this screen shows two widgets that send commands, the play bar (Build
			# this job) and the job board (Start this job). While a command from one is out, every command control on the
			# screen is unavailable and a click on the other sends nothing. First a play-bar command that gets no answer,
			# which ends it; then the board's Start, which the recorder takes.
			var want := RWTypes.start_job("ui-start-7", 7, String(first.id), String(first.houses[0]))
			for pair in [[play.build_button, board.start_button, {"status": 0, "ok": false, "body": null}],
					[board.start_button, play.build_button, Recorder.new().reply]]:
				var pressed: Button = pair[0]
				var other: Button = pair[1]
				rec.sent.clear()
				rec.hold = true
				await _click(pressed)
				await _settle()
				var sent_first := rec.sent.duplicate()
				for b in _command_buttons(world):
					if _shown(b) and not b.disabled:
						_fail("%s: in state %s, while the command from %s is out, %s is available" % [label, s[0],
							pressed.text, b.text])
				await _click(other)
				await _settle()
				if rec.sent.size() > sent_first.size():
					_fail("%s: in state %s a click on %s sent a second command while the one from %s was out" % [label, s[0],
						other.text, pressed.text])
				rec.reply = pair[2]
				rec.hold = false
				rec.released.emit()
				await _settle()
				rec.reply = Recorder.new().reply
				if pressed == board.start_button and sent_first != [want]:
					_fail("%s: in state %s a click on %s sent %s, expected %s" % [label, s[0], board.start_button.text,
						sent_first, [want]])
				if pressed == play.build_button:
					if sent_first.size() != 1:
						_fail("%s: in state %s a click on %s sent %s, expected one command" % [label, s[0], pressed.text, sent_first])
					if not (play.message.visible and play.message.text.contains("no answer")):
						_fail("%s: in state %s a %s with no answer shows %s" % [label, s[0], pressed.text,
							JSON.stringify(play.message.text) if play.message.visible else "nothing"])
					for b: Button in [pressed, other]:
						if b.disabled:
							_fail("%s: in state %s %s is still unavailable after the command from %s got no answer" % [label,
								s[0], b.text, pressed.text])
	rec._accept(states[0][1])
	await _settle()
	rec.reply = {"status": 400, "ok": false, "body": {"ok": false, "code": "invalid-address", "reason": "postcode-invalid"}}
	await _click(play.start_button)
	await _settle()
	if not (play.message.visible and play.message.text.contains("invalid-address (postcode-invalid)")):
		_fail("%s: a refused create-business shows %s" % [label, JSON.stringify(play.message.text) if play.message.visible else "nothing"])
	world.free()
	return true


## Every button on the world's screen that sends a command: the play bar's, the job board's and the claim card's
## Category calls. (The card's plan rows are not buttons; RWClaimPanel.takes_choice() says whether they take a choice.)
func _command_buttons(world: RWWorld) -> Array[Button]:
	var out: Array[Button] = []
	out.append_array(world._play.command_buttons())
	out.append_array(world._board.command_buttons())
	out.append_array(world._site._panel.call_buttons())
	return out


## Fails when the play bar, the start form, the debrief or the A1 job board, while shown, covers any other shown panel or
## line on screen: each Control placed directly on a canvas layer in the world (HUD bars, claim card, outage line, and the
## other layer's panels).
func _overlaps(world: RWWorld, where: String) -> void:
	var names := {world._play.bar: "play bar", world._play.form: "play form", world._play.debrief: "play debrief",
		world._board.panel: "job board"}
	for mine in names:
		if not _shown(mine):
			continue
		for layer in world.find_children("*", "CanvasLayer", true, false):
			if layer == (mine as Node).get_parent():
				continue
			for other in layer.get_children():
				if other is Control and _shown(other) and (mine as Control).get_global_rect().intersects((other as Control).get_global_rect()):
					_fail("%s the %s %s overlaps %s %s" % [where, names[mine],
						(mine as Control).get_global_rect(), layer.get_class() if layer.get_script() == null else layer.get_script().get_global_name(),
						(other as Control).get_global_rect()])


## Shown on screen: the node and every ancestor that can be hidden are visible.
func _shown(n: Node) -> bool:
	while n != null:
		if (n is CanvasItem or n is Node3D or n is CanvasLayer) and not n.visible:
			return false
		n = n.get_parent()
	return true


func _control(label: String, needle: String, run: Callable) -> void:
	var before := fails.size()
	await run.call()
	var found := false
	for i in range(before, fails.size()):
		if fails[i].contains(needle):
			found = true
	fails.resize(before)
	if found:
		print("control %s: caught" % label)
	else:
		_fail("control not caught: %s (no finding containing '%s')" % [label, needle])


func _controls() -> void:
	await _control("nav button without a handler", "nav button Training has no handler", func() -> void:
		await audit_hud(func(hud: RWHud) -> void:
			for c in hud._nav_buttons[2].pressed.get_connections():
				hud._nav_buttons[2].pressed.disconnect(c.callable), "<control>"))
	await _control("option row that ignores the mouse", "click on option dry-in-place chose []", func() -> void:
		await audit_panel(func(p: RWClaimPanel, stage: String) -> void:
			if stage == RWTypes.CLAIMSTAGE_ON_SITE:
				p.option_rows()[0].box.mouse_filter = Control.MOUSE_FILTER_IGNORE, "<control>"))
	await _control("option row without keyboard focus", "keyboard on option lift-and-dry chose []", func() -> void:
		await audit_panel(func(p: RWClaimPanel, stage: String) -> void:
			if stage == RWTypes.CLAIMSTAGE_ON_SITE:
				p.option_rows()[1].box.focus_mode = Control.FOCUS_NONE, "<control>"))
	await _control("drying label too long for one line", "shows its effects on 2 lines", func() -> void:
		await audit_panel(func(p: RWClaimPanel, _stage: String) -> void:
			p._rows[0].drying_time.text = "Est. drying: 72 h, ends on readings",
			"<control>"))
	await _control("option row choosable after the decision", "can be chosen after the decision", func() -> void:
		await audit_panel(func(p: RWClaimPanel, stage: String) -> void:
			if stage == RWTypes.CLAIMSTAGE_DECIDED:
				p._choosable = true
				for r in p.option_rows():
					r.box.focus_mode = Control.FOCUS_ALL, "<control>"))
	await _control("claim site that does not send the choice", "a click on option lift-and-dry sent []", func() -> void:
		await audit_site(func(site: RWClaimSite) -> void:
			site._panel.option_chosen.disconnect(site.choose), "<control>"))
	# Demo slice item 6a: a play button with no handler, one shown in a state that does not allow it, a command at the
	# wrong revision, and a refusal that is not shown.
	await _control("Take the job without a handler", "a click on Take the job: burst washing machine hose sent []", func() -> void:
		await audit_play(func(w: RWWorld, _s: String) -> void:
			for c in w._play.job_button.pressed.get_connections():
				w._play.job_button.pressed.disconnect(c.callable), "<control>"))
	await _control("Finish shown on the home base", "in state home base the finish control is shown", func() -> void:
		await audit_play(func(w: RWWorld, s: String) -> void:
			if s == "home base":
				w._play.finish_button.visible = true, "<control>"))
	# Demo slice item 4: the meter offered off the claim site, a meter that sends a command, and one that does nothing.
	await _control("Use the meter on the home base", "in state home base the meter control is shown", func() -> void:
		await audit_play(func(w: RWWorld, s: String) -> void:
			if s == "home base":
				w._play.meter_button.visible = true, "<control>"))
	await _control("Use the meter that sends a command", "a click on Use the meter (M) sent", func() -> void:
		await audit_play(func(w: RWWorld, s: String) -> void:
			if s == "on site":
				w._play.meter_requested.connect(func() -> void: w.send_play(RWTypes.enter_claim("ui-enter-2", 2))), "<control>"))
	await _control("Use the meter with no handler", "Use the meter left the claim site in view", func() -> void:
		await audit_play(func(w: RWWorld, s: String) -> void:
			if s == "on site":
				for c in w._play.meter_requested.get_connections():
					w._play.meter_requested.disconnect(c.callable), "<control>"))
	await _control("create-business at the wrong revision", "in state no business a click on Open for business sent", func() -> void:
		await audit_play(func(w: RWWorld, s: String) -> void:
			if s == "no business":
				for c in w._play.create_requested.get_connections():
					w._play.create_requested.disconnect(c.callable)
				w._play.create_requested.connect(func(n: String, a: Dictionary) -> void:
					w.send_play(RWTypes.create_business("ui-create-0", 1, n, a))), "<control>"))
	await _control("refusal not shown", "a refused create-business shows nothing", func() -> void:
		await audit_play(func(w: RWWorld, _s: String) -> void:
			w._play.message.visibility_changed.connect(func() -> void: w._play.message.visible = false), "<control>"))
	# B1: a job picker as wide as the old long labels made it, a debrief moved onto the business panel, and no builder.
	await _control("job picker too wide", "in state home base with a job builder the play bar", func() -> void:
		await audit_play(func(w: RWWorld, s: String) -> void:
			if s == "home base with a job builder":
				w._play.source_pick.custom_minimum_size.x = 560, "<control>"))
	await _control("debrief on the business panel", "in state complete with a job builder the play debrief", func() -> void:
		await audit_play(func(w: RWWorld, s: String) -> void:
			if s == "complete with a job builder":
				w._play.debrief.set_anchors_preset(Control.PRESET_BOTTOM_LEFT)
				w._play.debrief.grow_horizontal = Control.GROW_DIRECTION_END
				w._play.debrief.offset_left = 16
				w._play.debrief.offset_right = 16
				w._play.debrief.offset_bottom = -16, "<control>"))
	await _control("job builder hidden", "in state home base with a job builder the job builder is not shown", func() -> void:
		await audit_play(func(w: RWWorld, s: String) -> void:
			if s == "home base with a job builder":
				w._play.builder.visible = false, "<control>"))
	# A1: the job board moved into the left column onto the play debrief, a Start with no handler, and a board not shown.
	await _control("job board on the play debrief", "in state library job complete beside a completed claim the job board",
			func() -> void:
		await audit_play(func(w: RWWorld, s: String) -> void:
			if s == "library job complete beside a completed claim":
				w._board.panel.position = Vector2(16, 450), "<control>"))
	await _control("Start this job without a handler", "a click on Start this job sent []", func() -> void:
		await audit_play(func(w: RWWorld, s: String) -> void:
			if s == "home base with the job board":
				for c in w._board.start_requested.get_connections():
					w._board.start_requested.disconnect(c.callable), "<control>"))
	await _control("job board hidden", "in state home base with the job board the job board list is not shown", func() -> void:
		await audit_play(func(w: RWWorld, s: String) -> void:
			if s == "home base with the job board":
				w._board.panel.visible = false, "<control>"))
	# Gate review of a7d9d27: the play bar back in the claim card's column, and a Finish that ignores an error status.
	await _control("play bar in the claim card column", "after a refused Finish the play bar", func() -> void:
		await audit_play(func(w: RWWorld, s: String) -> void:
			if s == "decided":
				w._play.bar.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
				w._play.bar.grow_horizontal = Control.GROW_DIRECTION_BEGIN
				w._play.bar.offset_left = -16
				w._play.bar.offset_right = -16, "<control>"))
	await _control("Finish that ignores an error status", "a Finish answered with HTTP 500 shows nothing", func() -> void:
		await audit_play(func(w: RWWorld, s: String) -> void:
			if s == "decided":
				for c in w._play.complete_requested.get_connections():
					w._play.complete_requested.disconnect(c.callable)
				w._play.complete_requested.connect(func() -> void:
					await w._client.send(RWTypes.complete_claim("ui-complete-3", 3))
					w._gate.clear()), "<control>"))
	# Gate review of 9b16d8c: Take the job offered after the claim is complete, and a late refusal shown anyway.
	await _control("Take the job offered after completion", "in state complete the job control is shown", func() -> void:
		await audit_play(func(w: RWWorld, s: String) -> void:
			if s == "decided":
				w._client.state_changed.connect(func(st: Dictionary) -> void:
					if int(st.get("revision", 0)) == 4:
						w._play.job_button.visible = true), "<control>"))
	await _control("late Finish refusal shown", "a Finish refused after the screen moved on shows", func() -> void:
		await audit_play(func(w: RWWorld, s: String) -> void:
			if s == "decided":
				for c in w._play.complete_requested.get_connections():
					w._play.complete_requested.disconnect(c.callable)
				w._play.complete_requested.connect(func() -> void:
					var r: Dictionary = await w._client.send(RWTypes.complete_claim("ui-complete-3", 3))
					var b: Variant = r.get("body")
					if typeof(b) == TYPE_DICTIONARY and b.get("ok") == false:
						w._play.message.text = "The service refused this: %s" % String(b.get("code"))
						w._play.message.visible = true), "<control>"))
	# Gate review of 0baab55: a play message kept after the screen moved to a new revision.
	await _control("play message kept across a new revision", "after a poll showed the claim complete the message shows", func() -> void:
		await audit_play(func(w: RWWorld, s: String) -> void:
			if s == "no business":
				var g := KeepsOutcome.new()
				w._gate = g
				w._play.use_gate(g)
				w._board.use_gate(g)
				w._site.use_gate(g), "<control>"))
	# UNI-3390: a widget that keeps a send gate of its own (the play bar, then the job board), and a button that sends
	# past the gate.
	await _control("play bar on its own send gate", "is still unavailable after the command from", func() -> void:
		await audit_play(func(w: RWWorld, s: String) -> void:
			if s == "home base with the job board":
				w._play.use_gate(RWSendGate.new()), "<control>"))
	await _control("job board on its own send gate", "is out, Start this job is available", func() -> void:
		await audit_play(func(w: RWWorld, s: String) -> void:
			if s == "home base with the job board":
				w._board.use_gate(RWSendGate.new()), "<control>"))
	await _control("a button that sends past the gate", "sent a second command while the one from", func() -> void:
		await audit_play(func(w: RWWorld, s: String) -> void:
			if s == "home base with the job board":
				for c in w._play.build_button.pressed.get_connections():
					w._play.build_button.pressed.disconnect(c.callable)
				w._play.build_button.pressed.connect(func() -> void:
					w._client.send(RWTypes.enter_job("ui-job-7", 7, "drain-hose", "four-warm-days"))), "<control>"))
	# Aftermath: the untouched UI is clean again after every control.
	var before := fails.size()
	await _all("<aftermath> ")
	if fails.size() != before:
		_fail("control aftermath: a control leaked into later runs")
	else:
		print("control aftermath after all controls: clean")
