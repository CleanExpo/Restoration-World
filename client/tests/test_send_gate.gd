extends GdUnitTestSuite
## The send gate: one owner for "which request from a widget is out" (Codex review of 83e2f21, P1: an older failed
## reply unlocked a newer job-board request). An answer applies only to the request that asked for it, on the job board
## and on the claim card, and only the named senders reach the service client.

const A1 := "res://harness/a1_library_job.json"
const B1 := preload("res://tests/test_b1_job.gd")
const NO_ANSWER := {"ok": false, "status": 0}

var _size_before: Vector2i
var _a1: Dictionary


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
	# A newer state is drawn and the person calls again before the first answer arrives.
	panel.state_moved()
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
	panel.state_moved()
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
	panel.state_moved()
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
