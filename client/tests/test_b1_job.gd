extends GdUnitTestSuite
## B1 client tests: the job builder, the Category call on a built job, and the debrief. The client owns no rules; every
## value below is one the service could send, and the tests check the client shows it and sends only ids.

const L2 := preload("res://tests/test_l2_claim.gd")
const BUILDER := {
	"waterSources": [{"id": "supply-hose", "label": "Supply hose"}, {"id": "drain-hose", "label": "Drain hose"}],
	"timesBeforeArrival": [{"id": "same-day", "label": "Same day"}, {"id": "four-warm-days", "label": "Four warm days"}],
}


static func built(judged: Variant = null, stage := "on-site") -> Dictionary:
	var c := L2.claim(stage)
	c.setup = {"waterSource": "drain-hose", "timeBeforeArrival": "four-warm-days"}
	c.siteNotes = ["The water is grey.", "It sat four warm days."]
	c.categoryCall = judged
	return c


const VERDICT := {"called": 2, "actual": 3, "accepted": [3], "correct": false, "why": "Too low: you called Category 2."}

var _size_before: Vector2i


# The headless test window is 64 x 64, where every card label reads back as off the screen; give it the game's size.
func before_test() -> void:
	_size_before = get_tree().root.size
	get_tree().root.size = Vector2i(1920, 1080)


func after_test() -> void:
	get_tree().root.size = _size_before


func test_job_commands_build_exact_wire_shape() -> void:
	assert_dict(RWTypes.enter_job("j1", 1, RWTypes.WATERSOURCE_DRAIN_HOSE, RWTypes.TIMEBEFOREARRIVAL_SAME_DAY)).is_equal(
		{"id": "j1", "expectedRevision": 1, "type": "enter-claim", "setup": {"waterSource": "drain-hose", "timeBeforeArrival": "same-day"}})
	assert_dict(RWTypes.call_category("c1", 2, 3)).is_equal({"id": "c1", "expectedRevision": 2, "type": "call-category", "category": 3})
	assert_array(RWTypes.WATERCATEGORY_ALL).is_equal([1, 2, 3])


func test_built_job_asks_for_the_call_before_any_plan() -> void:
	var panel := RWClaimPanel.new()
	add_child(panel)
	panel.show_claim(built())
	await await_idle_frame()
	assert_bool(panel._call_box.visible).is_true()
	assert_bool(panel._choosable).override_failure_message("plan rows choosable before the call").is_false()
	assert_int((panel.option_rows()[0].box as Control).focus_mode).is_equal(Control.FOCUS_NONE)
	assert_str(panel.displayed().notes).is_equal("On arrival: The water is grey. It sat four warm days.")
	assert_str(panel.displayed().call).is_equal("")
	assert_str(panel._heading.text).contains("call the Category first")
	assert_object(get_viewport().gui_get_focus_owner()).override_failure_message("Category 1 has no focus").is_same(panel.call_buttons()[0])
	var chosen := []
	panel.option_chosen.connect(func(id: String) -> void: chosen.append(id))
	var click := InputEventMouseButton.new()
	click.button_index = MOUSE_BUTTON_LEFT
	click.pressed = true
	panel._on_row_input(click, panel.option_rows()[0].id)
	assert_array(chosen).override_failure_message("a plan was sent before the call").is_empty()
	panel.free()


func test_a_call_is_sent_once_and_again_only_after_it_fails() -> void:
	var panel := RWClaimPanel.new()
	add_child(panel)
	panel.show_claim(built())
	var calls := []
	panel.category_called.connect(func(c: int) -> void: calls.append(c))
	panel.call_buttons()[1].pressed.emit()
	panel.call_buttons()[2].pressed.emit()
	assert_array(calls).is_equal([2])
	assert_bool(panel.call_buttons()[0].disabled).is_true()
	# The service did not answer: the person may call again.
	panel.show_send_result(panel.sent_token(), {"ok": false, "status": 0})
	assert_bool(panel.call_buttons()[0].disabled).is_false()
	panel.call_buttons()[2].pressed.emit()
	assert_array(calls).is_equal([2, 3])
	panel.free()


func test_the_verdict_unlocks_the_plans_and_leaves_with_the_plan() -> void:
	var panel := RWClaimPanel.new()
	add_child(panel)
	panel.show_claim(built(VERDICT))
	await await_idle_frame()
	assert_bool(panel._call_box.visible).is_false()
	assert_bool(panel._choosable).is_true()
	assert_str(panel.displayed().call).is_equal("Your Category call: Too low: you called Category 2.")
	assert_str(panel.displayed().notes).override_failure_message("notes stay after the call").is_equal("")
	var decided := built(VERDICT, "decided")
	decided.chosenOptionId = "dry-in-place"
	panel.show_claim(decided)
	await await_idle_frame()
	assert_str(panel.displayed().call).is_equal("")
	panel.free()


func test_todays_claim_has_no_call_to_make() -> void:
	var panel := RWClaimPanel.new()
	add_child(panel)
	var today := L2.claim("on-site")
	today.setup = null
	today.siteNotes = []
	today.categoryCall = null
	panel.show_claim(today)
	await await_idle_frame()
	assert_bool(panel._call_box.visible).is_false()
	assert_bool(panel._choosable).is_true()
	assert_str(panel.displayed().notes).is_equal("")
	panel.free()


func test_builder_offers_the_service_lists_and_sends_their_ids() -> void:
	var play := auto_free(RWPlayControls.new()) as RWPlayControls
	var state := {"revision": 1, "schemaVersion": RWTypes.SCHEMA_VERSION, "business": {"name": "B"}, "claim": null,
		"homeBase": {"areas": [], "jobBuilder": BUILDER}}
	play.show_state(state, "wide")
	assert_bool(play.builder.visible).is_true()
	assert_int(play.source_pick.item_count).is_equal(2)
	assert_str(play.time_pick.get_item_text(1)).is_equal("Four warm days")
	var sent := []
	play.job_requested.connect(func(s: String, t: String) -> void: sent.append([s, t]))
	play.source_pick.select(1)
	play.time_pick.select(1)
	play.build_button.pressed.emit()
	assert_array(sent).is_equal([["drain-hose", "four-warm-days"]])
	# A claim on site hides the builder; a completed one offers it again with the debrief.
	state.claim = built(VERDICT)
	play.show_state(state, "wide")
	assert_bool(play.builder.visible).is_false()
	assert_bool(play.debrief.visible).is_false()
	var done := built(VERDICT, "complete")
	done.chosenOptionId = "replace-flooring"
	done.consequence = "The carpet went."
	state.claim = done
	play.show_state(state, "wide")
	assert_bool(play.builder.visible).is_true()
	assert_bool(play.debrief.visible).is_true()
	assert_str(play.debrief_lines.call.text).is_equal("Your Category call: Too low: you called Category 2.")
	assert_str(play.debrief_lines.plan.text).is_equal("Your plan: Replace flooring")
	assert_str(play.debrief_lines.consequence.text).is_equal("What happened: The carpet went.")


func test_builder_says_so_when_the_service_sends_none() -> void:
	var play := auto_free(RWPlayControls.new()) as RWPlayControls
	play.show_state({"revision": 1, "schemaVersion": RWTypes.SCHEMA_VERSION, "business": {"name": "B"}, "claim": null,
		"homeBase": {"areas": []}}, "wide")
	assert_bool(play.builder_note.visible).is_true()
	assert_bool(play.build_button.visible).is_false()


func test_a_service_on_another_schema_version_is_named() -> void:
	var play := auto_free(RWPlayControls.new()) as RWPlayControls
	play.show_state({"revision": 1, "schemaVersion": RWTypes.SCHEMA_VERSION + 1, "business": null, "claim": null}, "wide")
	assert_bool(play.message.visible).is_true()
	assert_str(play.message.text).contains("Version mismatch")
	play.show_state({"revision": 1, "schemaVersion": RWTypes.SCHEMA_VERSION, "business": null, "claim": null}, "wide")
	assert_str(play.message.text).not_contains("Version mismatch")
