extends GdUnitTestSuite
## A1 client tests: the job board lists the service's library and sends ids; the job card shows the service's briefing,
## asks for the stops, then the water call where the job has one, and shows each verdict and the debrief as sent. The
## library and jobs are the service's own (harness/a1_library_job.json, kept equal to the service by check_l2_values).

const A1 := "res://harness/a1_library_job.json"

var _size_before: Vector2i
var _a1: Dictionary


func before_test() -> void:
	_size_before = get_tree().root.size
	get_tree().root.size = Vector2i(1920, 1080)
	_a1 = JSON.parse_string(FileAccess.get_file_as_string(A1))


func after_test() -> void:
	get_tree().root.size = _size_before


func _state(job: Variant, claim: Variant = null, business: Variant = {"name": "B"}) -> Dictionary:
	return {"revision": 1, "schemaVersion": RWTypes.SCHEMA_VERSION, "business": business, "claim": claim, "job": job,
		"homeBase": {"areas": [], "library": _a1.library}}


func _board() -> RWJobBoard:
	var b := RWJobBoard.new()
	add_child(b)
	return b


func test_library_commands_build_exact_wire_shape() -> void:
	assert_dict(RWTypes.start_job("s1", 1, "W1", "T1")).is_equal(
		{"id": "s1", "expectedRevision": 1, "type": "start-job", "scenarioId": "W1", "houseType": "T1"})
	assert_dict(RWTypes.call_stops("s2", 2, ["ELEC", "PPE"])).is_equal(
		{"id": "s2", "expectedRevision": 2, "type": "call-stops", "stops": ["ELEC", "PPE"]})
	assert_dict(RWTypes.call_water("s3", 3, 2, null)).is_equal(
		{"id": "s3", "expectedRevision": 3, "type": "call-water", "category": 2, "waterClass": null})
	assert_dict(RWTypes.call_water("s3", 3, 3, 4)).is_equal(
		{"id": "s3", "expectedRevision": 3, "type": "call-water", "category": 3, "waterClass": 4})
	assert_dict(RWTypes.finish_job("s4", 4)).is_equal({"id": "s4", "expectedRevision": 4, "type": "finish-job"})


func test_board_lists_every_scenario_by_family_and_only_the_houses_the_service_lists() -> void:
	var b := _board()
	b.show_state(_state(null))
	assert_bool(b.panel.visible).is_true()
	assert_bool(b.board.visible).is_true()
	assert_int(b.family_pick.item_count).is_equal(_a1.library.families.size())
	var listed := 0
	for i in b.family_pick.item_count:
		b.family_pick.select(i)
		b.family_pick.item_selected.emit(i)
		listed += b.scenario_list.item_count
	assert_int(listed).override_failure_message("scenarios listed across families").is_equal(_a1.library.scenarios.size())
	assert_int(listed).is_equal(49)
	# A scenario the service limits to some houses offers only those, and says why.
	for x in _a1.library.scenarios:
		if x.houses.size() < _a1.library.houses.size():
			for i in b.family_pick.item_count:
				if b.family_pick.get_item_metadata(i) == x.family:
					b.family_pick.select(i)
					b.family_pick.item_selected.emit(i)
			for j in b.scenario_list.item_count:
				if b.scenario_list.get_item_metadata(j) == x.id:
					b.scenario_list.select(j)
					b.scenario_list.item_selected.emit(j)
			var offered := []
			for k in b.house_pick.item_count:
				offered.append(b.house_pick.get_item_metadata(k))
			assert_array(offered).is_equal(x.houses)
			assert_str(b.displayed().house_rule).is_equal(String(x.houseRule))
			var sent := []
			b.start_requested.connect(func(s: String, h: String) -> void: sent.append([s, h]))
			b.start_button.pressed.emit()
			b.start_button.pressed.emit()
			assert_array(sent).override_failure_message("one start per click, then wait").is_equal([[x.id, x.houses[0]]])
			break
	b.free()


func test_card_asks_for_the_stops_first_and_sends_the_ticked_ones_once() -> void:
	var b := _board()
	b.show_state(_state(_a1.onSite))
	await await_idle_frame()
	assert_bool(b.card.visible).is_true()
	assert_bool(b.board.visible).is_false()
	assert_str(b.displayed().briefing).is_equal("\n".join(PackedStringArray(_a1.onSite.briefing)))
	assert_int(b.stop_boxes.size()).is_equal(_a1.library.stops.size())
	assert_bool(b.water_row.visible).override_failure_message("water call offered before the stops").is_false()
	assert_bool(b.finish_button.visible).is_false()
	var sent := []
	b.stops_called.connect(func(s: Array) -> void: sent.append(s))
	(b.stop_boxes["PPE"] as CheckBox).button_pressed = true
	(b.stop_boxes["ELEC"] as CheckBox).button_pressed = true
	b.stops_button.pressed.emit()
	b.stops_button.pressed.emit()
	assert_array(sent).is_equal([["ELEC", "PPE"]])
	# No answer: the person may call again.
	b.show_send_result(b.sent_token(), {"ok": false, "status": 0})
	assert_bool(b.stops_button.disabled).is_false()
	b.stops_button.pressed.emit()
	assert_int(sent.size()).is_equal(2)
	b.free()


func test_verdicts_show_as_sent_and_the_water_call_follows_the_job() -> void:
	var b := _board()
	b.show_state(_state(_a1.called))
	await await_idle_frame()
	var job: Dictionary = _a1.called
	assert_str(b.displayed().stops_verdict).is_equal("Safety stops: " + String(job.stopsCall.why))
	assert_object(b.stops_verdict.get_theme_color("font_color")).is_equal(RWJobBoard.WRONG)
	assert_bool(b.stops_button.visible).is_false()
	for id in b.stop_boxes:
		assert_bool((b.stop_boxes[id] as CheckBox).disabled).override_failure_message("stop %s editable after the call" % id).is_true()
	assert_str(b.displayed().water_verdict).is_equal("Water call: " + String(job.waterCall.why))
	assert_bool(b.finish_button.visible).is_true()
	# Before the water call on a job with a Class: Category and Class are both asked for, and sent as numbers.
	var open := job.duplicate(true)
	open.waterCall = null
	b.show_state(_state(open))
	assert_bool(b.water_row.visible).is_true()
	assert_bool(b.class_pick.visible).is_equal(bool(open.callsClass))
	var sent := []
	b.water_called.connect(func(c: int, k: Variant) -> void: sent.append([c, k]))
	b.category_pick.select(1)
	b.class_pick.select(3)
	b.water_button.pressed.emit()
	assert_array(sent).is_equal([[2, 4] if open.callsClass else [2, null]])
	# A job with a Category and no Class sends null for the Class. A new state is a new dictionary, as from the service.
	open = open.duplicate(true)
	open.callsClass = false
	b.show_state(_state(open))
	assert_bool(b.class_pick.visible).is_false()
	b.water_button.pressed.emit()
	assert_array(sent[-1]).is_equal([2, null])
	b.free()


func test_a_job_with_no_water_call_finishes_after_the_stops() -> void:
	var b := _board()
	var job: Dictionary = (_a1.called as Dictionary).duplicate(true)
	job.needsWaterCall = false
	job.waterCall = null
	b.show_state(_state(job))
	assert_bool(b.water_row.visible).is_false()
	assert_bool(b.finish_button.visible).is_true()
	b.free()


func test_debrief_then_back_to_the_board_until_the_next_job() -> void:
	var b := _board()
	b.show_state(_state(_a1.complete))
	await await_idle_frame()
	# The stops, the water call and the job's two decisions (A3), every one called wrong.
	assert_str(b.displayed().debrief).contains("Debrief: 0 of 4 calls right.")
	assert_str(b.displayed().debrief).contains(String(_a1.complete.keyDecisions))
	assert_bool(b.finish_button.visible).is_false()
	b.back_button.pressed.emit()
	assert_bool(b.board.visible).is_true()
	# The same completed job polled again stays closed; a new job on site opens the card.
	b.show_state(_state(_a1.complete))
	assert_bool(b.board.visible).is_true()
	b.show_state(_state(_a1.onSite))
	assert_bool(b.card.visible).is_true()
	b.free()


func test_board_hides_without_a_business_and_during_an_l2_claim() -> void:
	var b := _board()
	b.show_state(_state(null, null, null))
	assert_bool(b.panel.visible).is_false()
	b.show_state(_state(null, {"stage": RWTypes.CLAIMSTAGE_ON_SITE}))
	assert_bool(b.panel.visible).is_false()
	b.show_state(_state(null, {"stage": RWTypes.CLAIMSTAGE_COMPLETE}))
	assert_bool(b.panel.visible).is_true()
	b.free()


func test_play_bar_offers_no_l2_claim_while_a_library_job_is_on_site() -> void:
	var play := auto_free(RWPlayControls.new()) as RWPlayControls
	var state := _state(_a1.onSite)
	play.show_state(state, "wide")
	assert_bool(play.job_button.visible).is_false()
	assert_bool(play.builder.visible).is_false()
	state.job = _a1.complete
	play.show_state(state, "wide")
	assert_bool(play.job_button.visible).is_true()
	assert_bool(play.builder.visible).is_true()
