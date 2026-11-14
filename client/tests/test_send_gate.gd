extends GdUnitTestSuite
## The send gate: one owner for "which command is out" on a screen (Codex review of 83e2f21, P1: an older failed reply
## unlocked a newer job-board request; UNI-3390: one gate for the play bar, the job board and the claim card). An answer
## applies only to the request that asked for it, no second command goes out while one is out, the gate owns what
## became of the last command, and only the named senders reach the service client.

const A1 := "res://harness/a1_library_job.json"
const B1 := preload("res://tests/test_b1_job.gd")
const NO_ANSWER := {"ok": false, "status": 0}

var _size_before: Vector2i
var _a1: Dictionary


## Stands in for the world's service client: records each command and answers it with `reply` when `released` fires.
class Held extends RWServiceClient:
	signal released
	var sent: Array = []
	var reply: Dictionary = {"status": 0, "ok": false, "body": null}

	func send(command: Dictionary, _as_actor: Variant = null) -> Dictionary:
		sent.append(command)
		await released
		return reply

	func refresh() -> Dictionary:
		return {}


func before_test() -> void:
	_size_before = get_tree().root.size
	get_tree().root.size = Vector2i(1920, 1080)
	_a1 = JSON.parse_string(FileAccess.get_file_as_string(A1))


func after_test() -> void:
	get_tree().root.size = _size_before


func _state(job: Variant) -> Dictionary:
	return {"revision": 1, "schemaVersion": RWTypes.SCHEMA_VERSION, "business": {"name": "B"}, "claim": null, "job": job,
		"homeBase": {"areas": [], "library": _a1.library}}


func _scripts(dir: String) -> PackedStringArray:
	var out := PackedStringArray()
	for f in DirAccess.get_files_at(dir):
		if f.ends_with(".gd"):
			out.append(dir.path_join(f))
	for d in DirAccess.get_directories_at(dir):
		out.append_array(_scripts(dir.path_join(d)))
	return out


func test_a_reply_is_current_only_for_the_request_that_is_out() -> void:
	var g := RWSendGate.new()
	assert_bool(g.is_out()).is_false()
	assert_bool(g.is_current(0)).override_failure_message("token 0 names no request").is_false()
	var first := g.begin()
	assert_bool(g.is_out()).is_true()
	assert_bool(g.is_current(first)).is_true()
	var second := g.begin()
	assert_bool(g.is_current(first)).override_failure_message("an older request still reads as current").is_false()
	assert_bool(g.is_current(second)).is_true()
	assert_int(g.active()).is_equal(second)


func test_clear_ends_the_request_and_later_replies_do_not_apply() -> void:
	var g := RWSendGate.new()
	var token := g.begin()
	g.clear()
	assert_bool(g.is_out()).is_false()
	assert_bool(g.is_current(token)).override_failure_message("a reply applied after the gate was cleared").is_false()
	assert_int(g.begin()).override_failure_message("a token was used twice").is_not_equal(token)


func test_only_the_named_senders_call_the_service_client() -> void:
	# Allow-list: UI and level code reaches the service client's send in these places only. Each hands its answer to a
	# gate with the token of the request that asked for it.
	var allowed := {"res://levels/world/world.gd": 1, "res://levels/l2_claim_site/claim_site.gd": 2}
	var seen := 0
	for dir in ["res://ui", "res://levels"]:
		for path in _scripts(dir):
			var n := FileAccess.get_file_as_string(path).count("_client.send(")
			seen += n
			assert_int(n).override_failure_message("%s calls the service client's send %d times" % [path, n]) \
				.is_equal(int(allowed.get(path, 0)))
	assert_int(seen).override_failure_message("the scan found no sender at all, so it proves nothing").is_equal(3)


func test_an_older_failed_reply_does_not_unlock_a_newer_board_request() -> void:
	var b := RWJobBoard.new()
	add_child(b)
	b.show_state(_state(_a1.onSite))
	await await_idle_frame()
	var stops := []
	b.stops_called.connect(func(s: Array) -> void: stops.append(s))
	b.stops_button.pressed.emit()
	var older := b.sent_token()
	assert_int(stops.size()).is_equal(1)
	# A poll shows the job after the stops call, before the answer to that call arrives.
	var job: Dictionary = _a1.called
	var open := job.duplicate(true)
	open.waterCall = null
	b.show_state(_state(open))
	var water := []
	b.water_called.connect(func(c: int, k: Variant) -> void: water.append([c, k]))
	b.category_pick.select(1)
	b.class_pick.select(3)
	b.water_button.pressed.emit()
	assert_int(water.size()).is_equal(1)
	# The older request's failure arrives now. It must not unlock the newer request.
	b.show_send_result(older, NO_ANSWER)
	assert_bool(b.water_button.disabled).override_failure_message("an older failed reply unlocked a newer request").is_true()
	b.water_button.pressed.emit()
	assert_int(water.size()).override_failure_message("the water call was sent twice").is_equal(1)
	# The newer request's own failure does unlock it.
	b.show_send_result(b.sent_token(), NO_ANSWER)
	assert_bool(b.water_button.disabled).is_false()
	b.free()


func test_an_older_failed_reply_does_not_unlock_a_newer_call_on_the_claim_card() -> void:
	var panel := RWClaimPanel.new()
	add_child(panel)
	panel.show_claim(B1.built())
	var calls := []
	panel.category_called.connect(func(c: int) -> void: calls.append(c))
	panel.call_buttons()[1].pressed.emit()
	var older := panel.sent_token()
	# A newer revision is drawn and the person calls again before the first answer arrives.
	panel.revision_shown(2)
	panel.call_buttons()[2].pressed.emit()
	var newer := panel.sent_token()
	assert_array(calls).is_equal([2, 3])
	panel.show_send_result(older, NO_ANSWER)
	assert_bool(panel.call_buttons()[0].disabled).override_failure_message("an older failed reply unlocked the call").is_true()
	assert_str(panel._notice.text).override_failure_message("an older reply wrote the notice").is_empty()
	panel.call_buttons()[0].pressed.emit()
	assert_int(calls.size()).override_failure_message("a third call went out while the second was out").is_equal(2)
	# The newer request's own failure unlocks the call and says so.
	panel.show_send_result(newer, NO_ANSWER)
	assert_bool(panel.call_buttons()[0].disabled).is_false()
	assert_str(panel._notice.text).contains("did not reach the service (no answer)")
	panel.free()


func test_a_reply_after_the_screen_moved_on_is_not_shown_on_the_claim_card() -> void:
	var panel := RWClaimPanel.new()
	add_child(panel)
	panel.show_claim(B1.built())
	panel.call_buttons()[1].pressed.emit()
	var token := panel.sent_token()
	assert_bool(panel.call_buttons()[0].disabled).is_true()
	# A newer revision is on screen before the answer arrives: the answer describes a screen no longer shown.
	panel.revision_shown(2)
	assert_bool(panel.call_buttons()[0].disabled).override_failure_message("the call stayed locked after the screen moved on").is_false()
	panel.show_send_result(token, NO_ANSWER)
	assert_str(panel._notice.text).override_failure_message("a reply for an older screen was shown").is_empty()
	panel.free()


func test_a_refusal_notice_does_not_survive_a_newer_claim_state() -> void:
	# Codex review of b211bc0: an HTTP 503 notice stayed on the card beside a newer, decided claim.
	var panel := RWClaimPanel.new()
	add_child(panel)
	panel.show_claim(B1.built(B1.VERDICT))
	panel.show_send_result(panel.request_token(), {"ok": false, "status": 503})
	assert_str(panel._notice.text).contains("did not reach the service (HTTP 503)")
	# The same state drawn again by a poll keeps the notice: it still describes this screen.
	panel.show_claim(B1.built(B1.VERDICT))
	assert_str(panel._notice.text).contains("did not reach the service (HTTP 503)")
	# A newer state does not.
	panel.show_claim(B1.built(B1.VERDICT, "decided"))
	assert_str(panel._notice.text).override_failure_message("a notice for an older state stayed on the card").is_empty()
	# Nor does a newer revision that leaves the claim as it was.
	panel.show_claim(B1.built(B1.VERDICT))
	panel.show_send_result(panel.request_token(), {"ok": false, "status": 503})
	panel.revision_shown(2)
	assert_str(panel._notice.text).override_failure_message("a notice survived a newer revision").is_empty()
	# And a new request clears the notice of the one before it.
	panel.show_send_result(panel.request_token(), {"ok": false, "status": 503})
	panel.begin_send()
	assert_str(panel._notice.text).override_failure_message("a new request kept the old notice").is_empty()
	panel.free()


func test_a_second_plan_cannot_be_chosen_while_the_first_is_out() -> void:
	# Codex review of b211bc0: two different plans could both reach the service before either answer.
	var panel := RWClaimPanel.new()
	add_child(panel)
	panel.show_claim(B1.built(B1.VERDICT))
	await await_idle_frame()
	var chosen := []
	panel.option_chosen.connect(func(id: String) -> void: chosen.append(id))
	var click := InputEventMouseButton.new()
	click.button_index = MOUSE_BUTTON_LEFT
	click.pressed = true
	var rows := panel.option_rows()
	assert_bool(panel.takes_choice()).override_failure_message("the plans are not choosable to begin with").is_true()
	panel._on_row_input(click, rows[0].id)
	panel._on_row_input(click, rows[1].id)
	assert_array(chosen).override_failure_message("a second plan was sent while the first was out").is_equal([rows[0].id])
	assert_bool(panel.takes_choice()).is_false()
	# The same state drawn again by a poll does not reopen the card.
	panel.show_claim(B1.built(B1.VERDICT))
	assert_bool(panel.takes_choice()).override_failure_message("a repeat of the same state reopened the card").is_false()
	# The service did not take the first: the person may choose again.
	panel.show_send_result(panel.sent_token(), NO_ANSWER)
	assert_bool(panel.takes_choice()).is_true()
	panel._on_row_input(click, rows[1].id)
	assert_array(chosen).is_equal([rows[0].id, rows[1].id])
	panel.free()


func test_the_gate_owns_what_became_of_the_last_command() -> void:
	var g := RWSendGate.new()
	g.shown(3)
	var token := g.take(RWSendGate.SCREEN)
	assert_int(token).is_not_equal(0)
	assert_int(g.take(RWSendGate.SCREEN)).override_failure_message("one request could be sent twice").is_equal(0)
	assert_int(g.take(RWSendGate.CARD)).override_failure_message("another widget could send while one was out").is_equal(0)
	# The service took it: it stays out until the screen shows the state the service made of it.
	g.end(token, {"ok": true, "status": 200, "body": {"ok": true}})
	assert_bool(g.is_out()).override_failure_message("a taken command was over before its state was shown").is_true()
	g.shown(3)
	assert_bool(g.is_out()).override_failure_message("a repeat of the same revision ended the request").is_true()
	g.shown(4)
	assert_bool(g.is_out()).is_false()
	# The service refused the next one: it is over, and the outcome is the asker's to show.
	token = g.take(RWSendGate.SCREEN)
	g.end(token, {"ok": false, "status": 409, "body": {"ok": false, "code": "stale-revision", "reason": "expected-4"}})
	assert_bool(g.is_out()).is_false()
	assert_str(g.outcome(RWSendGate.SCREEN).get("code", "")).is_equal("stale-revision")
	assert_str(g.outcome(RWSendGate.SCREEN).get("reason", "")).is_equal("expected-4")
	assert_bool(g.outcome(RWSendGate.SCREEN).get("refused", false)).is_true()
	assert_dict(g.outcome(RWSendGate.CARD)).override_failure_message("the card was told about the play bar's command").is_empty()
	g.shown(4)
	assert_dict(g.outcome(RWSendGate.SCREEN)).override_failure_message("a repeat of the same revision cleared the outcome").is_not_empty()
	g.shown(5)
	assert_dict(g.outcome(RWSendGate.SCREEN)).override_failure_message("an outcome outlived its screen").is_empty()
	# A press begins the request and the sender takes that same request, once.
	var pressed := g.begin(RWSendGate.CARD)
	assert_int(g.take(RWSendGate.CARD)).is_equal(pressed)
	assert_int(g.take(RWSendGate.CARD)).is_equal(0)
	# An answer to an older request changes nothing.
	g.shown(6)
	var newer := g.begin(RWSendGate.SCREEN)
	g.end(pressed, NO_ANSWER)
	assert_bool(g.is_current(newer)).override_failure_message("an older answer ended a newer request").is_true()
	assert_dict(g.outcome(RWSendGate.CARD)).override_failure_message("an older answer wrote an outcome").is_empty()
	g.end(newer, NO_ANSWER)
	assert_int(g.outcome(RWSendGate.SCREEN).get("status", -1)).is_equal(0)
	assert_bool(g.outcome(RWSendGate.SCREEN).get("refused", true)).is_false()


func test_two_widgets_at_one_revision_send_one_command() -> void:
	# UNI-3390: the play bar and the job board are on screen together at one revision, and the claim card shares the
	# screen's gate. With a gate each, a command from each went out before either answer.
	var gate := RWSendGate.new()
	var play := RWPlayControls.new()
	add_child(play)
	play.use_gate(gate)
	var board := RWJobBoard.new()
	add_child(board)
	board.use_gate(gate)
	var panel := RWClaimPanel.new()
	add_child(panel)
	panel.use_gate(gate)
	gate.shown(1)
	play.show_state(_state(null), "wide")
	board.show_state(_state(null))
	panel.show_claim(B1.built())
	await await_idle_frame()
	var sent := []
	play.enter_requested.connect(func() -> void: sent.append("play"))
	board.start_requested.connect(func(_scenario: String, _house: String) -> void: sent.append("board"))
	panel.category_called.connect(func(_category: int) -> void: sent.append("card"))
	var buttons: Array[Button] = []
	buttons.append_array(play.command_buttons())
	buttons.append_array(board.command_buttons())
	buttons.append_array(panel.call_buttons())
	var first: Array[Button] = [play.job_button, board.start_button, panel.call_buttons()[0]]
	for b in first:
		assert_bool(b.disabled).override_failure_message("%s is unavailable with nothing out" % b.text).is_false()
	board.start_button.pressed.emit()
	assert_array(sent).is_equal(["board"])
	for b in buttons:
		assert_bool(b.disabled).override_failure_message("%s is available while a command is out" % b.text).is_true()
	assert_bool(panel.takes_choice()).is_false()
	play.job_button.pressed.emit()
	panel.call_buttons()[0].pressed.emit()
	board.start_button.pressed.emit()
	assert_array(sent).override_failure_message("a second command went out at the same revision: %s" % [sent]).is_equal(["board"])
	# The same revision drawn again by a poll reopens nothing.
	gate.shown(1)
	play.show_state(_state(null), "wide")
	board.show_state(_state(null))
	assert_bool(play.job_button.disabled).override_failure_message("a repeat of the same state reopened the play bar").is_true()
	# No answer: the request is over, every control is back, and the play bar's line says what became of it.
	gate.end(gate.active(), NO_ANSWER)
	for b in first:
		assert_bool(b.disabled).override_failure_message("%s stayed unavailable after the answer" % b.text).is_false()
	assert_str(play.message.text).contains("no answer from the service")
	assert_bool(play.message.visible).is_true()
	assert_str(panel._notice.text).override_failure_message("the card's notice spoke for the board's command").is_empty()
	# The other way round: a play-bar command locks the board and the card, and a new revision ends it and its message.
	play.job_button.pressed.emit()
	assert_array(sent).is_equal(["board", "play"])
	assert_str(play.message.text).override_failure_message("a new command kept the old message").is_empty()
	board.start_button.pressed.emit()
	panel.call_buttons()[1].pressed.emit()
	assert_array(sent).is_equal(["board", "play"])
	assert_bool(board.start_button.disabled and panel.call_buttons()[0].disabled).is_true()
	gate.shown(2)
	for b in first:
		assert_bool(b.disabled).override_failure_message("%s stayed unavailable after a new revision" % b.text).is_false()
	# A card command locks the play bar and the board, and its failure is said on the card, not on the play bar.
	panel.call_buttons()[1].pressed.emit()
	assert_array(sent).is_equal(["board", "play", "card"])
	assert_bool(play.job_button.disabled and board.start_button.disabled).is_true()
	gate.end(gate.active(), {"ok": false, "status": 503})
	assert_str(panel._notice.text).contains("did not reach the service (HTTP 503)")
	assert_str(play.message.text).override_failure_message("the play bar spoke for the card's command").is_empty()
	play.free()
	board.free()
	panel.free()


func test_the_world_gives_every_widget_its_one_gate_and_sends_one_command() -> void:
	var world := (load("res://levels/world/world.tscn") as PackedScene).instantiate() as RWWorld
	add_child(world)
	for held in [world._play._gate, world._board._gate, world._site._panel._gate]:
		assert_bool(is_same(held, world._gate)).override_failure_message("a widget holds a send gate of its own").is_true()
	var rec := Held.new()
	world._client = rec
	world.add_child(rec)
	rec.state_changed.connect(world._on_state)
	rec._accept(_state(null))
	await await_idle_frame()
	# The board's Start goes out and is held. Nothing else is sent at this revision: not by the play bar's button, not by
	# the world's sender called directly, not by the claim site's senders.
	world._board.start_button.pressed.emit()
	world._play.job_button.pressed.emit()
	assert_int(rec.sent.size()).override_failure_message("two commands went out at one revision: %s" % [rec.sent]).is_equal(1)
	assert_str(String(rec.sent[0].get("id")) if not rec.sent.is_empty() else "").is_equal("ui-start-1")
	assert_bool(world._play.job_button.disabled).is_true()
	assert_dict(await world.send_play(RWTypes.enter_claim("ui-enter-1", 1))).is_equal(RWSendGate.NOT_SENT)
	assert_dict(await world._site.choose(RWTypes.OPTIONID_DRY_IN_PLACE)).is_equal(RWSendGate.NOT_SENT)
	assert_dict(await world._site.call_category(2)).is_equal(RWSendGate.NOT_SENT)
	assert_int(rec.sent.size()).is_equal(1)
	# No answer: the play bar's line says so, and the screen takes a command again.
	rec.released.emit()
	await await_idle_frame()
	assert_str(world._play.message.text).contains("no answer from the service")
	assert_bool(world._play.job_button.disabled or world._board.start_button.disabled).is_false()
	world._play.job_button.pressed.emit()
	assert_int(rec.sent.size()).is_equal(2)
	rec.released.emit()
	# The awaited send resumes inside the signal; free the world after the emission ends (see test_l2_claim).
	await await_idle_frame()
	world.free()
