extends GdUnitTestSuite
## A3 client tests: after the stops and the water call the job card shows each of the job's decisions with one button per
## option, sends the ids once, and shows the service's verdict with its source; finish waits for every decision, and the
## debrief counts them. The jobs are the service's own (harness/a1_library_job.json, kept equal by check_l2_values).

const A1 := "res://harness/a1_library_job.json"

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


func _board() -> RWJobBoard:
	var b := RWJobBoard.new()
	add_child(b)
	return b


func _verdict(made: Dictionary) -> String:
	return "%s Source: %s" % [made.why, made.source]


func test_call_decision_builds_exact_wire_shape() -> void:
	assert_dict(RWTypes.call_decision("d1", 5, "carpet", "dry-in-place")).is_equal(
		{"id": "d1", "expectedRevision": 5, "type": "call-decision", "decisionId": "carpet", "optionId": "dry-in-place"})


func test_decisions_follow_the_water_call_and_send_once() -> void:
	var b := _board()
	var open: Dictionary = (_a1.w1.open as Dictionary).duplicate(true)
	var early := open.duplicate(true)
	early.waterCall = null
	b.show_state(_state(early))
	await await_idle_frame()
	assert_bool(b.decisions_box.visible).override_failure_message("decisions offered before the water call").is_false()
	assert_str(b.displayed().decisions).is_equal("")
	b.show_state(_state(open))
	await await_idle_frame()
	var prompts := PackedStringArray()
	var options := 0
	for x in open.decisions:
		prompts.append(String(x.prompt))
		options += x.options.size()
	assert_str(b.displayed().decisions).is_equal("\n".join(prompts))
	assert_int(b.decision_buttons.size()).is_equal(options)
	assert_bool(b.finish_button.visible).override_failure_message("finish offered with decisions open").is_false()
	var sent := []
	b.decision_called.connect(func(d: String, o: String) -> void: sent.append([d, o]))
	b.decision_buttons[1].pressed.emit()
	b.decision_buttons[0].pressed.emit()
	assert_array(sent).is_equal([[String(open.decisions[0].id), String(open.decisions[0].options[1].id)]])
	# No answer: the person may call again.
	b.show_send_result(b.sent_token(), {"ok": false, "status": 0})
	assert_bool(b.decision_buttons[0].disabled).is_false()
	b.decision_buttons[0].pressed.emit()
	assert_int(sent.size()).is_equal(2)
	b.free()


func test_verdicts_show_as_sent_with_source_and_the_debrief_counts_decisions() -> void:
	var b := _board()
	var done: Dictionary = _a1.w1.complete
	# UNI-3457: the service shows one decision at a time; next is the job with the first called and the second open.
	var one: Dictionary = (_a1.w1.next as Dictionary).duplicate(true)
	assert_int((_a1.w1.open.decisions as Array).size()).is_equal(1)
	assert_int((one.decisions as Array).size()).is_equal(2)
	assert_that(one.keyDecisions).override_failure_message("keyDecisions sent on site").is_null()
	b.show_state(_state(one))
	await await_idle_frame()
	assert_str(b.displayed().decisions).is_equal("\n".join(PackedStringArray([one.decisions[0].prompt,
		_verdict(done.decisions[0].call), one.decisions[1].prompt])))
	assert_int(b.decision_buttons.size()).is_equal(one.decisions[1].options.size())
	assert_bool(b.finish_button.visible).is_false()
	var all: Dictionary = one.duplicate(true)
	all.decisions[1].call = done.decisions[1].call
	b.show_state(_state(all))
	assert_bool(b.finish_button.visible).is_true()
	assert_int(b.decision_buttons.size()).is_equal(0)
	b.show_state(_state(done))
	await await_idle_frame()
	var right := int(bool(done.stopsCall.correct)) + int(bool(done.waterCall.correct))
	for x in done.decisions:
		right += int(bool(x.call.correct))
	assert_str(b.displayed().debrief).contains("Debrief: %d of %d calls right." % [right, 2 + done.decisions.size()])
	assert_str(b.displayed().debrief).contains(String(done.keyDecisions))
	assert_str(b.displayed().decisions).contains(_verdict(done.decisions[1].call))
	b.free()


func test_the_card_fits_the_screen_with_decisions_open_and_called() -> void:
	var b := _board()
	for job in [_a1.w1.open, _a1.called]:
		b.show_state(_state(job))
		await await_idle_frame()
		var bottom := b.panel.position.y + b.panel.get_combined_minimum_size().y
		assert_float(bottom).override_failure_message("%s card ends at y %d, below the 1080 px screen" % [job.scenarioId, bottom]).is_less_equal(1080.0)
	b.free()


## A3c: every scenario's card with its last decision open and the others called (UNI-3457: the most it shows on site) (the service's own jobs, harness open map), so the longest
## prompts and option labels are laid out, not one chosen job.
func test_every_scenario_card_fits_with_its_decisions_open() -> void:
	var b := _board()
	assert_int((_a1.open as Dictionary).size()).is_equal((_a1.library.scenarios as Array).size())
	# The on-site card with every stop tick box (the widest card before the decisions) lies on the screen.
	b.show_state(_state(_a1.onSite))
	await await_idle_frame()
	await await_idle_frame()
	assert_bool(b.holds_content()).override_failure_message("on-site card %s leaves the screen" % b.panel.get_global_rect()).is_true()
	for id in _a1.open:
		# The board, then a card with the stops grid (656 px wide), as a level run goes: the panel must shrink to the card
		# and still hold it, whose prompts wrap again at the narrower width (C1 ran half empty to y 970, then lost its last
		# line below the panel).
		b.show_state(_state(null))
		await await_idle_frame()
		b.show_state(_state(_a1.onSite))
		await await_idle_frame()
		b.show_state(_state(_a1.open[id]))
		await await_idle_frame()
		await await_idle_frame()
		await await_idle_frame()
		var rect := b.panel.get_rect()
		var need := b.panel.get_combined_minimum_size().y
		assert_float(rect.size.y).override_failure_message("%s card is %d px tall for %d px of content" % [id, rect.size.y, need]).is_equal_approx(need, 1.0)
		var content := b.card.get_global_rect().end.y
		assert_float(content).override_failure_message("%s content ends at y %d, outside the panel ending at %d" % [id, content, rect.end.y]).is_less_equal(rect.end.y)
		assert_float(rect.end.x).override_failure_message("%s card runs to x %d, off the screen" % [id, rect.end.x]).is_less_equal(1920.0)
		assert_int(b.decision_buttons.size()).override_failure_message("%s shows no option buttons" % id).is_greater(0)
		var bottom := b.panel.position.y + b.panel.get_combined_minimum_size().y
		assert_float(bottom).override_failure_message("%s card ends at y %d, below the 1080 px screen" % [id, bottom]).is_less_equal(1080.0)
		for x in b.decision_buttons:
			var w := x.get_combined_minimum_size().x
			assert_float(w).override_failure_message("%s button %s is %d px wide, wider than the 620 px row" % [id, x.text, w]).is_less_equal(620.0)
	b.free()
