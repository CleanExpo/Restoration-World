extends GdUnitTestSuite
## SP-02 (gap G8): the player reads plain job statuses, never the service's own words. One vocabulary
## (RWPlainStatus) serves the HUD and the claim card, and no screen prints a revision, a stage id or an evidence level.

const RETIRED: Array[String] = ["Revision", "Stage:", "Claim stage", "Evidence level", "briefing", "on-site"]
## The same labels as string literals in the UI sources: the start of a quoted label.
const RETIRED_LITERAL := "\"(Revision|Stage|Claim stage|Job stage|Evidence level)\\b"


func _claim(stage: Variant) -> Dictionary:
	return {"title": "Burst hose", "site": "Lounge", "technician": "Sam", "feeAud": 3500, "stage": stage,
		"evidenceLevel": "simulated", "options": [], "chosenOptionId": null, "consequence": null, "learningOutcome": "-"}


func _state(claim: Variant, job: Variant = null) -> Dictionary:
	return {"stage": "briefing", "revision": 7, "business": {"name": "Fictional Restorers Pty Ltd", "currency": "AUD"},
		"person": null, "claim": claim, "job": job}


## Every text a person could read under `node`.
func _texts(node: Node) -> String:
	var out := PackedStringArray()
	for n in node.find_children("*", "Control", true, false):
		if n is Label or n is Button:
			out.append(n.text)
	return "\n".join(out)


func _assert_plain(node: Node) -> void:
	var text := _texts(node)
	for word in RETIRED:
		assert_str(text).not_contains(word)


func test_every_stage_the_service_can_send_has_plain_words() -> void:
	for stage in RWTypes.CLAIMSTAGE_ALL + RWTypes.JOBSTAGE_ALL:
		assert_str(RWPlainStatus.word(stage)).is_not_equal(RWPlainStatus.NONE).is_not_equal(stage)


func test_a_stage_without_words_shows_none_not_its_id() -> void:
	for stage: Variant in ["teleported", null, 3]:
		assert_str(RWPlainStatus.word(stage)).is_equal(RWPlainStatus.NONE)


func test_job_status_follows_the_job_in_play() -> void:
	var done := RWTypes.CLAIMSTAGE_COMPLETE
	for row: Array in [
			[null, null, "No job yet"],
			[_claim(RWTypes.CLAIMSTAGE_ON_SITE), null, "On site"],
			[_claim(RWTypes.CLAIMSTAGE_DECIDED), null, "Plan chosen"],
			[_claim(done), null, "Finished"],
			[null, {"stage": RWTypes.JOBSTAGE_ON_SITE}, "On site"],
			[null, {"stage": RWTypes.JOBSTAGE_COMPLETE}, "Finished"],
			# A finished claim stays in the state while a library job is played, and the other way round.
			[_claim(done), {"stage": RWTypes.JOBSTAGE_ON_SITE}, "On site"],
			[_claim(RWTypes.CLAIMSTAGE_DECIDED), {"stage": RWTypes.JOBSTAGE_COMPLETE}, "Plan chosen"]]:
		assert_str(RWPlainStatus.of(_state(row[0], row[1]))).is_equal(row[2])
	assert_str(RWPlainStatus.of({})).is_equal(RWPlainStatus.NONE)


func test_hud_and_claim_card_say_the_same_plain_status() -> void:
	var hud := auto_free(RWHud.new()) as RWHud
	var card := auto_free(RWClaimPanel.new()) as RWClaimPanel
	for stage in RWTypes.CLAIMSTAGE_ALL:
		hud.show_state(_state(_claim(stage)))
		card.show_claim(_claim(stage))
		assert_str(hud.displayed().job_status).is_equal(RWPlainStatus.word(stage))
		assert_str(card._fields.stage.text).is_equal("Job status: " + RWPlainStatus.word(stage))
		_assert_plain(hud)
		_assert_plain(card)
	assert_str(card._fields.evidence.text).is_equal("Practice job")


## The revision left the screen, not the check: the level runs still compare the revision the HUD last drew.
func test_hud_keeps_the_revision_it_drew_for_the_level_runs() -> void:
	var hud := auto_free(RWHud.new()) as RWHud
	assert_str(hud.displayed().revision).is_equal("-")
	hud.show_state(_state(null))
	assert_str(hud.displayed().revision).is_equal("7")
	assert_str(_texts(hud)).not_contains("7")


func test_no_ui_source_holds_a_retired_label() -> void:
	var retired := RegEx.create_from_string(RETIRED_LITERAL)
	# The scan itself must catch a planted label.
	assert_object(retired.search("text = \"Claim stage: \" + x")).is_not_null()
	var scanned := 0
	for file in DirAccess.get_files_at("res://ui"):
		if not file.ends_with(".gd"):
			continue
		scanned += 1
		var hit := retired.search(FileAccess.get_file_as_string("res://ui/" + file))
		assert_str(hit.get_string() if hit else "").override_failure_message("%s holds a retired label" % file).is_empty()
	assert_int(scanned).is_greater(5)
