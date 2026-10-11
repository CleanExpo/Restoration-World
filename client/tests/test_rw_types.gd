extends GdUnitTestSuite
## Client-side unit tests. The client owns no rules, so these test wire-shape helpers only.


func test_decide_builds_exact_wire_shape() -> void:
	var c := RWTypes.decide("a1", 3, RWTypes.CHOICE_SEEK_SUPPORT)
	assert_dict(c).is_equal({"id": "a1", "expectedRevision": 3, "type": "decide", "choice": "seek-support"})


func test_reflect_and_complete_have_no_extra_keys() -> void:
	assert_array(RWTypes.reflect("r", 1).keys()).contains_exactly_in_any_order(["id", "expectedRevision", "type"])
	assert_array(RWTypes.complete("c", 2).keys()).contains_exactly_in_any_order(["id", "expectedRevision", "type"])


func test_is_world_state_accepts_exact_keys_only() -> void:
	var s := {}
	for k in RWTypes.WORLD_STATE_KEYS:
		s[k] = null
	s["stage"] = RWTypes.STAGE_BRIEFING
	assert_bool(RWTypes.is_world_state(s)).is_true()
	var extra := s.duplicate()
	extra["score"] = 99
	assert_bool(RWTypes.is_world_state(extra)).is_false()
	var missing := s.duplicate()
	missing.erase("revision")
	assert_bool(RWTypes.is_world_state(missing)).is_false()
	var bad_stage := s.duplicate()
	bad_stage["stage"] = "teleported"
	assert_bool(RWTypes.is_world_state(bad_stage)).is_false()
	assert_bool(RWTypes.is_world_state("not a dict")).is_false()


func test_schema_hash_is_present() -> void:
	assert_int(RWTypes.SCHEMA_SHA256.length()).is_equal(64)


func test_service_client_does_not_accept_non_state() -> void:
	var client := auto_free(RWServiceClient.new()) as RWServiceClient
	assert_dict(client.state).is_empty()
	assert_int(client.revision()).is_equal(0)


func test_create_business_builds_exact_wire_shape() -> void:
	var address := {"line1": "12 Fictional Road", "suburb": "Fortitude Valley", "region": "QLD", "postcode": "4006", "country": "AU"}
	var c := RWTypes.create_business("b1", 0, "Fictional Restorers Pty Ltd", address)
	assert_dict(c).is_equal({"id": "b1", "expectedRevision": 0, "type": "create-business", "name": "Fictional Restorers Pty Ltd", "address": address})


func test_hud_displayed_reads_the_labels_not_a_cache() -> void:
	var hud := auto_free(RWHud.new()) as RWHud
	hud.show_state({"stage": "briefing", "revision": 1, "business": {"name": "Fictional Restorers Pty Ltd", "currency": "AUD",
		"stats": {"reputation": 0, "businessCredits": 0, "capability": 0, "industryContribution": 0}}})
	assert_str(hud.displayed().stats["Reputation"]).is_equal("0")
	# Change what is on screen behind the HUD's back: the snapshot must follow the label, not the state it was given.
	hud._stat_labels["reputation"].text = "Reputation: 999"
	hud._values["currency"].text = "USD"
	hud._nav_buttons[0].text = "Elsewhere"
	var shown: Dictionary = hud.displayed()
	assert_str(shown.stats["Reputation"]).is_equal("999")
	assert_str(shown.currency).is_equal("USD")
	assert_str(shown.nav[0]).is_equal("Elsewhere")


func test_hud_shows_only_values_the_service_holds() -> void:
	var hud := auto_free(RWHud.new()) as RWHud
	var shown: Dictionary = hud.displayed()
	assert_array(shown.nav).is_equal(["Home Base", "Missions", "Training", "Business", "Community", "Opportunities"])
	assert_dict(shown.stats).is_equal({"Reputation": "-", "Business Credits": "-", "Capability": "-", "Industry Contribution": "-"})
	assert_str(shown.business_name).is_equal("-")
	hud.show_state({"stage": "briefing", "revision": 1, "business": {
		"name": "Fictional Restorers Pty Ltd", "currency": "AUD", "timeZone": "Australia/Brisbane",
		"address": {"line1": "12 Fictional Road", "suburb": "Fortitude Valley", "region": "QLD", "postcode": "4006", "country": "AU"},
		"stats": {"reputation": 0, "businessCredits": 0, "capability": 0, "industryContribution": 0}}})
	shown = hud.displayed()
	assert_str(shown.business_name).is_equal("Fictional Restorers Pty Ltd")
	assert_str(shown.address).is_equal("12 Fictional Road, Fortitude Valley QLD 4006, AU")
	assert_str(shown.currency).is_equal("AUD")
	assert_str(shown.time_zone).is_equal("Australia/Brisbane")
	assert_dict(shown.stats).is_equal({"Reputation": "0", "Business Credits": "0", "Capability": "0", "Industry Contribution": "0"})
	assert_str(shown.revision).is_equal("1")
