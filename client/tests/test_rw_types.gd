extends GdUnitTestSuite
## Client-side unit tests. The client owns no rules, so these test the wire-shape helpers, the service client's state check
## and the HUD read-back.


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


## A local stand-in for the world service: answers every request with the status and body last set by `reply`.
class FakeService extends Node:
	var _server := TCPServer.new()
	var _peers: Array = []
	var _status := 200
	var _body := ""

	func start() -> int:
		_server.listen(0, "127.0.0.1")
		return _server.get_local_port()

	func reply(status: int, body: Variant) -> void:
		_status = status
		_body = JSON.stringify(body)

	func _process(_delta: float) -> void:
		while _server.is_connection_available():
			_peers.append({"peer": _server.take_connection(), "buf": PackedByteArray()})
		for e in _peers.duplicate():
			var peer: StreamPeerTCP = e.peer
			peer.poll()
			if peer.get_status() != StreamPeerTCP.STATUS_CONNECTED:
				_peers.erase(e)
				continue
			var n := peer.get_available_bytes()
			if n > 0:
				e.buf.append_array(peer.get_data(n)[1])
			var text: String = (e.buf as PackedByteArray).get_string_from_utf8()
			var end := text.find("\r\n\r\n")
			if end < 0:
				continue
			var length := 0
			for line in text.substr(0, end).split("\r\n"):
				if line.to_lower().begins_with("content-length:"):
					length = int(line.split(":")[1].strip_edges())
			if (e.buf as PackedByteArray).size() < end + 4 + length:
				continue
			var body := _body.to_utf8_buffer()
			var head := "HTTP/1.1 %d X\r\nContent-Type: application/json\r\nContent-Length: %d\r\nConnection: close\r\n\r\n" % [_status, body.size()]
			peer.put_data(head.to_utf8_buffer() + body)
			peer.disconnect_from_host()
			_peers.erase(e)


static func world_state(revision: int) -> Dictionary:
	var s := {}
	for k in RWTypes.WORLD_STATE_KEYS:
		s[k] = null
	s["stage"] = RWTypes.STAGE_BRIEFING
	s["revision"] = revision
	return s


## The client keeps the last world state the service returned and nothing else: a malformed body, from a read or a
## command, and a failed read never replace it (gate review of 80ad87d, P0-VACUOUS-SERVICE-REGRESSION: the old test
## only looked at a fresh client and passed with the guard removed). A guard that lets a non-dictionary through stops the
## client with a script error and the awaited call never returns, so the test has a time limit and fails on it.
func test_service_client_does_not_accept_non_state(_timeout := 20000) -> void:
	var svc := auto_free(FakeService.new()) as FakeService
	add_child(svc)
	var client := auto_free(RWServiceClient.new("http://127.0.0.1:%d" % svc.start())) as RWServiceClient
	add_child(client)
	# A good state is taken, so the refusals below come from the guard and not from a request that never arrived.
	svc.reply(200, {"state": world_state(4)})
	await client.refresh()
	assert_int(client.revision()).is_equal(4)
	var extra := world_state(9)
	extra["score"] = 99
	# The dictionary-shaped bodies come first: a weakened guard takes them and fails an assertion before the text body
	# can stop the client with a script error.
	for bad in [{"state": {"revision": 9}}, {"state": extra}, [{"state": world_state(9)}], {"state": "revision 9"}]:
		svc.reply(200, bad)
		await client.refresh()
		assert_int(client.revision()).is_equal(4)
		svc.reply(409, bad)
		await client.send(RWTypes.reflect("r", 4))
		assert_int(client.revision()).is_equal(4)
	# A read that failed is not the service's state, even when its body is well formed.
	svc.reply(500, {"state": world_state(9)})
	await client.refresh()
	assert_int(client.revision()).is_equal(4)
	# A refused command still reports the service's current state, and the client shows it.
	svc.reply(409, {"state": world_state(5)})
	await client.send(RWTypes.reflect("r", 4))
	assert_int(client.revision()).is_equal(5)


func test_create_business_builds_exact_wire_shape() -> void:
	var address := {"line1": "12 Fictional Road", "suburb": "Fortitude Valley", "region": "QLD", "postcode": "4006", "country": "AU"}
	var c := RWTypes.create_business("b1", 0, "Fictional Restorers Pty Ltd", address)
	assert_dict(c).is_equal({"id": "b1", "expectedRevision": 0, "type": "create-business", "name": "Fictional Restorers Pty Ltd", "address": address})


func test_hud_displayed_reads_the_labels_not_a_cache() -> void:
	var hud := auto_free(RWHud.new()) as RWHud
	hud.show_state({"stage": "briefing", "revision": 1, "business": {"name": "Fictional Restorers Pty Ltd", "currency": "AUD",
		"stats": {"reputation": 0, "businessCredits": 0}}, "person": {"stats": {"capability": 0, "industryContribution": 0, "reputation": 0}}})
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
		"stats": {"reputation": 0, "businessCredits": 0}}, "person": {"stats": {"capability": 0, "industryContribution": 0, "reputation": 0}}})
	shown = hud.displayed()
	assert_str(shown.business_name).is_equal("Fictional Restorers Pty Ltd")
	assert_str(shown.address).is_equal("12 Fictional Road, Fortitude Valley QLD 4006, AU")
	assert_str(shown.currency).is_equal("AUD")
	assert_str(shown.time_zone).is_equal("Australia/Brisbane")
	assert_dict(shown.stats).is_equal({"Reputation": "0", "Business Credits": "0", "Capability": "0", "Industry Contribution": "0"})
	assert_str(shown.revision).is_equal("1")


## SP-50a-2a-2a-1 (DR-004): a v2 state whose person and business hold different values, so a stat read from the wrong
## record shows the wrong number.
func person_state(revision: int, name: String, person: Variant, business_stats := {"reputation": 6, "businessCredits": 1650}) -> Dictionary:
	return {"stage": "briefing", "revision": revision, "person": person,
		"business": {"name": name, "currency": "AUD", "stats": business_stats}}


func a6_state() -> Dictionary:
	return person_state(4, "Fictional Restorers Pty Ltd", {"stats": {"capability": 3, "industryContribution": 5, "reputation": 10}})


func test_hud_person_values_come_from_the_person_record() -> void:
	var hud := auto_free(RWHud.new()) as RWHud
	hud.show_state(a6_state())
	assert_dict(hud.displayed().stats).is_equal({"Reputation": "6", "Business Credits": "1650", "Capability": "3", "Industry Contribution": "5"})


func test_hud_before_a_business_shows_person_values() -> void:
	var hud := auto_free(RWHud.new()) as RWHud
	hud.show_state({"stage": "briefing", "revision": 0, "business": null,
		"person": {"stats": {"capability": 2, "industryContribution": 4, "reputation": 0}}})
	assert_dict(hud.displayed().stats).is_equal({"Reputation": "-", "Business Credits": "-", "Capability": "2", "Industry Contribution": "4"})


func test_hud_tolerates_a_null_person() -> void:
	var hud := auto_free(RWHud.new()) as RWHud
	for person in [null, {"stats": null}]:
		hud.show_state(a6_state())
		hud.show_state(person_state(5, "Second Fictional Restorers", person, {"reputation": 7, "businessCredits": 900}))
		var shown: Dictionary = hud.displayed()
		assert_dict(shown.stats).is_equal({"Reputation": "7", "Business Credits": "900", "Capability": "-", "Industry Contribution": "-"})
		assert_str(shown.business_name).is_equal("Second Fictional Restorers")
		assert_str(shown.revision).is_equal("5")


func test_hud_present_record_missing_a_key_shows_none() -> void:
	var hud := auto_free(RWHud.new()) as RWHud
	hud.show_state(person_state(4, "Fictional Restorers Pty Ltd", {"stats": {"capability": 3}}, {"reputation": 6}))
	assert_dict(hud.displayed().stats).is_equal({"Reputation": "6", "Business Credits": "-", "Capability": "3", "Industry Contribution": "-"})


func test_hud_null_stat_value_shows_none() -> void:
	var hud := auto_free(RWHud.new()) as RWHud
	hud.show_state(a6_state())
	hud.show_state(person_state(5, "Fictional Restorers Pty Ltd", {"stats": {"capability": null, "industryContribution": 5, "reputation": 10}}))
	var shown: Dictionary = hud.displayed()
	assert_str(shown.stats["Capability"]).is_equal("-")
	assert_str(shown.revision).is_equal("5")
