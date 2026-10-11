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
