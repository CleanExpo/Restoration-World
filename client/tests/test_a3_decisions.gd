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
	b.show_send_result({"ok": false, "status": 0})
	assert_bool(b.decision_buttons[0].disabled).is_false()
	b.decision_buttons[0].pressed.emit()
	assert_int(sent.size()).is_equal(2)
	b.free()


func test_verdicts_show_as_sent_with_source_and_the_debrief_counts_decisions() -> void:
	var b := _board()
	var done: Dictionary = _a1.w1.complete
	var one: Dictionary = (_a1.w1.open as Dictionary).duplicate(true)
	one.decisions[0].call = done.decisions[0].call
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
