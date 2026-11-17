extends GdUnitTestSuite
## UNI-3411 client tests: the job card shows the service's investigation (SIMULATED fixtures only), one step at a time,
## sends ids once through the send gate, offers the cause call after the last step, holds the decisions and Finish until
## the cause is called, keeps every stage of the largest fixture on the screen, and adds one debrief line. The jobs are
## the service's own (harness/investigation_jobs.json, kept equal by check_l2_values).

const A1 := "res://harness/a1_library_job.json"
const JOBS := "res://harness/investigation_jobs.json"

var _size_before: Vector2i
var _a1: Dictionary
var _jobs: Dictionary


func before_test() -> void:
	_size_before = get_tree().root.size
	get_tree().root.size = Vector2i(1920, 1080)
	_a1 = JSON.parse_string(FileAccess.get_file_as_string(A1))
	_jobs = JSON.parse_string(FileAccess.get_file_as_string(JOBS))


func after_test() -> void:
	get_tree().root.size = _size_before


func _state(job: Variant) -> Dictionary:
	return {"revision": 1, "schemaVersion": RWTypes.SCHEMA_VERSION, "business": {"name": "B"}, "claim": null, "job": job,
		"homeBase": {"areas": [], "library": _a1.library}}


func _board() -> RWJobBoard:
	var b := RWJobBoard.new()
	add_child(b)
	return b


func _show(b: RWJobBoard, job: Dictionary) -> void:
	b.show_state(_state(job))
	await await_idle_frame()
	await await_idle_frame()


func _heights(b: RWJobBoard) -> String:
	var out := []
	for c in b.card.get_children() + b.investigation_box.get_children():
		if (c as Control).visible:
			out.append("%s:%d" % [c.get_class() if not c is Label else (c as Label).text.left(18), int((c as Control).size.y)])
	return ", ".join(out)


func test_call_step_and_call_cause_build_exact_wire_shapes() -> void:
	assert_dict(RWTypes.call_step("s1", 5, "step-a", "opt-b")).is_equal(
		{"id": "s1", "expectedRevision": 5, "type": "call-step", "stepId": "step-a", "optionId": "opt-b"})
	assert_dict(RWTypes.call_cause("c1", 6, "cause-a")).is_equal(
		{"id": "c1", "expectedRevision": 6, "type": "call-cause", "causeId": "cause-a"})


func test_the_fixture_file_is_the_service_shape() -> void:
	assert_int((_jobs.shape as Array).size()).is_equal(5)
	assert_int((_jobs.max as Array).size()).is_equal(8)
	for job in _jobs.shape + _jobs.max:
		assert_bool(job.investigation.simulated).is_true()


func test_every_stage_of_every_fixture_stays_on_the_screen() -> void:
	var b := _board()
	for key in ["shape", "shapeUnsafe", "max"]:
		var i := 0
		for job in _jobs[key]:
			await _show(b, job)
			var shown: Dictionary = b.displayed()
			assert_bool(shown.holds_content).override_failure_message("%s stage %d runs off the screen: panel %s %s" % [key, i, b.panel.get_global_rect(), _heights(b)]).is_true()
			assert_str(shown.investigation + shown.debrief).override_failure_message("%s stage %d has no SIMULATED label" % [key, i]).contains("SIMULATED")
			# On site the panel widens so a label at its cap takes one line; a finished card has the debrief line instead.
			var done := String(job.stage) != RWTypes.JOBSTAGE_ON_SITE
			assert_float(b.panel.custom_minimum_size.x).is_equal(RWJobBoard.WIDTH if done else RWJobBoard.WIDTH_INVESTIGATING)
			assert_bool(shown.investigation == "").override_failure_message("%s stage %d investigation box" % [key, i]).is_equal(done)
			i += 1
	b.free()


func test_steps_send_once_then_the_cause_call_follows_the_last_step() -> void:
	var b := _board()
	var start: Dictionary = _jobs.shape[0]
	await _show(b, start)
	var first: Dictionary = start.investigation.steps[0]
	assert_int(b.step_buttons.size()).is_equal((first.options as Array).size())
	assert_int(b.cause_buttons.size()).is_equal(0)
	assert_bool(b.decisions_box.visible).override_failure_message("decisions offered before the cause call").is_false()
	assert_bool(b.finish_button.visible).override_failure_message("finish offered before the cause call").is_false()
	assert_bool(b.briefing.visible).override_failure_message("the briefing kept beside the steps").is_false()
	assert_bool(b.command_buttons().has(b.step_buttons[0])).is_true()
	var sent := []
	b.step_called.connect(func(s: String, o: String) -> void: sent.append([s, o]))
	b.step_buttons[0].pressed.emit()
	assert_bool(b.step_buttons[1].disabled).override_failure_message("step buttons live while a send is out").is_true()
	b.step_buttons[1].pressed.emit()
	assert_array(sent).is_equal([[String(first.id), String(first.options[0].id)]])
	# No answer: the person may call again.
	b.show_send_result(b.sent_token(), {"ok": false, "status": 0})
	assert_bool(b.step_buttons[0].disabled).is_false()
	var steps_done: Dictionary = _jobs.shape[2]
	await _show(b, steps_done)
	assert_int(b.step_buttons.size()).is_equal(0)
	assert_int(b.cause_buttons.size()).is_equal((steps_done.investigation.causes as Array).size())
	assert_bool(b.decisions_box.visible).is_false()
	# The cause buttons are the list now, each saying whether it was ruled out.
	assert_str(b.displayed().investigation).not_contains("Possible causes:")
	for k in steps_done.investigation.causes.size():
		var c: Dictionary = steps_done.investigation.causes[k]
		var ruled_out: bool = not (steps_done.investigation.open as Array).has(c.id)
		assert_str(b.cause_buttons[k].text).is_equal(String(c.label) + (" (ruled out)" if ruled_out else ""))
	assert_bool((steps_done.investigation.open as Array).size() < (steps_done.investigation.causes as Array).size()).is_true()
	var causes := []
	b.cause_called.connect(func(c: String) -> void: causes.append(c))
	b.cause_buttons[1].pressed.emit()
	assert_array(causes).is_equal([String(steps_done.investigation.causes[1].id)])
	var called: Dictionary = _jobs.shape[3]
	await _show(b, called)
	assert_int(b.cause_buttons.size()).is_equal(0)
	assert_bool(b.decisions_box.visible).override_failure_message("decisions not shown after the cause call").is_true()
	var folded: String = b.displayed().investigation
	assert_str(folded).contains(String(called.investigation.causeCall.why))
	assert_str(folded).contains("Not ruled out:")
	assert_str(folded).contains("Investigation: %d points." % int(called.investigation.score))
	# After the cause call the steps and the cause list fold away, so the decisions fit.
	assert_str(folded).not_contains("Possible causes:")
	assert_str(folded).not_contains(String(called.investigation.steps[-1].call.finding))
	b.free()


func test_ruled_out_causes_say_so_in_words_and_a_called_step_is_one_line() -> void:
	var b := _board()
	var one: Dictionary = _jobs.shape[1]
	await _show(b, one)
	var listed: String = b.displayed().investigation
	var open: Array = one.investigation.open
	assert_bool(open.size() < (one.investigation.causes as Array).size()).is_true()
	for c in one.investigation.causes:
		if open.has(c.id):
			assert_str(listed).contains("- %s\n" % c.label if c != one.investigation.causes[-1] else "- %s" % c.label)
			assert_str(listed).not_contains("%s (ruled out)" % c.label)
		else:
			assert_str(listed).contains("- %s (ruled out)" % c.label)
	var two: Dictionary = _jobs.shape[2]
	await _show(b, two)
	var text: String = b.displayed().investigation
	var s1: Dictionary = two.investigation.steps[0].call
	var s2: Dictionary = two.investigation.steps[1].call
	var s1_label := ""
	for o in two.investigation.steps[0].options:
		if o.id == s1.optionId:
			s1_label = String(o.label)
	# An earlier call is one line, its choice and points; the finding, reason and source show for the latest call only.
	assert_str(text).contains("%s (%+d points)" % [s1_label, int(s1.points)])
	assert_str(text).not_contains(String(s1.finding))
	assert_str(text).not_contains(String(s1.why))
	assert_str(text).contains(String(s2.finding))
	assert_str(text).contains(String(s2.why))
	assert_str(text).contains(String(s2.source))
	b.free()


func test_the_debrief_adds_one_investigation_line_and_keeps_n_of_m() -> void:
	var b := _board()
	for key in ["shape", "shapeUnsafe"]:
		var done: Dictionary = (_jobs[key] as Array)[-1]
		await _show(b, done)
		var inv: Dictionary = done.investigation
		var line := "Investigation (SIMULATED): %d points. Cause: %s." % [int(inv.score), "right" if inv.causeCall.correct else "wrong"]
		assert_str(b.displayed().debrief).contains(line)
		assert_str(b.displayed().debrief).contains("of %d calls right" % (2 + (done.decisions as Array).size()))
	assert_str(b.displayed().debrief).contains("Cause: wrong.")
	b.free()


func test_a_v9_client_names_a_v8_service() -> void:
	var play := auto_free(RWPlayControls.new()) as RWPlayControls
	play.show_state({"revision": 1, "schemaVersion": 8, "business": null, "claim": null}, "wide")
	assert_int(RWTypes.SCHEMA_VERSION).is_equal(9)
	assert_bool(play.message.visible).is_true()
	assert_str(play.message.text).contains("Version mismatch: the service sends schema version 8 and this game reads version 9")
