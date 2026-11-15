extends GdUnitTestSuite
## P3-A, kind K2 "damage handled silently" (Codex round 1 B2, round 2 K2 x2; UNI-3393 design change).
## One request check (request_problem) for live calls, the queue and replay. A queued request replay cannot apply is never
## deleted: it moves with its reason to the rejected file. A file that is not a list is damage and keeps its bytes.
## Files live in user://test_p3a_k2, never user://save. Run by tools/p3a_s1_check.py k2 with planted mutants.

const _State := preload("res://economy/economy_state.gd")
const _Store := preload("res://economy/economy_store.gd")
const DIR := "user://test_p3a_k2"
const PENDING := DIR + "/economy_pending.json"
const REJECTED := DIR + "/economy_rejected.json"
const REQ := {"settlement_id": "job-1", "invoice_cents": 250000, "earned_gear": [], "at": "d"}
const BAD_GEAR := {"settlement_id": "job-2", "invoice_cents": 100, "earned_gear": 7, "at": "d"}


func before_test() -> void:
	_Store.new(DIR).delete_save()


func after_test() -> void:
	_Store.new(DIR).delete_save()
	DirAccess.remove_absolute(ProjectSettings.globalize_path(DIR))


func _new() -> _Store:
	return _Store.new(DIR)


## Writes a file as raw text and returns its sha256.
func _put(path: String, text: String) -> String:
	_Store.new(DIR)
	var f := FileAccess.open(path, FileAccess.WRITE)
	f.store_string(text)
	f.close()
	return FileAccess.get_sha256(path)


func _rejected_list() -> Array:
	var r := _new().rejected()
	assert_bool(r["ok"]).is_true()
	return r.get("list", [])


func test_a_missing_pending_file_reads_as_an_empty_list() -> void:
	var q := _new().pending()
	assert_bool(q["ok"]).is_true()
	assert_array(q.get("list", ["x"])).is_empty()
	assert_bool(_new().wallet_view()["pending"]).is_false()


func test_a_pending_file_that_is_not_a_list_is_refused_by_every_call_and_keeps_its_bytes() -> void:
	for text in ["{bad", "not json at all", "{\"settlement_id\": \"job-1\"}"]:
		var before := _put(PENDING, text)
		for out in [_new().pending(), _new().wallet_view(), _new().settle(REQ), _new().replay_pending()]:
			assert_bool(out["ok"]).is_false()
			assert_str(str(out.get("outcome", ""))).is_equal("pending_refused")
		assert_str(FileAccess.get_sha256(PENDING)).is_equal(before)
		assert_bool(FileAccess.file_exists(DIR + "/economy.json")).is_false()


func test_a_queued_settlement_behind_damage_is_not_lost() -> void:
	var s := _new()
	s.fault = "after_pending"
	s.settle(REQ)
	var text := FileAccess.get_file_as_string(PENDING)
	var before := _put(PENDING, text.substr(0, text.length() - 3))
	assert_bool(_new().replay_pending()["ok"]).is_false()
	assert_str(FileAccess.get_sha256(PENDING)).is_equal(before)
	_put(PENDING, text)
	var r := _new().replay_pending()
	assert_bool(r["ok"]).is_true()
	assert_int(int(r.get("applied", -1))).is_equal(1)
	assert_int(_State.balance(_new().load_doc()["doc"])).is_equal(250000)


func test_a_refused_queued_request_moves_to_the_rejected_file_with_its_reason() -> void:
	# Codex round 2, K2: replay used to remove the whole queue, the refused request with it.
	var bad := {"settlement_id": "job-3", "invoice_cents": -5, "earned_gear": [], "at": "d"}
	_put(PENDING, JSON.stringify([REQ, bad]))
	var r := _new().replay_pending()
	assert_bool(r["ok"]).is_true()
	assert_int(int(r.get("applied", -1))).is_equal(1)
	assert_int((r.get("not_applied", []) as Array).size()).is_equal(1)
	assert_bool(FileAccess.file_exists(PENDING)).is_false()
	var kept := _rejected_list()
	assert_int(kept.size()).is_equal(1)
	if kept.size() == 1:
		assert_str(_State.canonical(kept[0]["request"])).is_equal(_State.canonical(JSON.parse_string(JSON.stringify(bad))))
		assert_str(str(kept[0]["reason"])).contains("positive whole number")
	assert_int(int(_new().wallet_view().get("rejected", -1))).is_equal(1)


func test_a_request_whose_earned_gear_is_a_number_is_refused_with_an_outcome() -> void:
	# Codex round 2, K2: this request used to pass the file check and stop replay with a script error.
	assert_str(_State.request_problem(BAD_GEAR)).contains("not a list")
	var live := _new().settle(BAD_GEAR)
	assert_str(str(live.get("outcome", ""))).is_equal("refused")
	assert_bool(FileAccess.file_exists(PENDING)).is_false()
	assert_str(str(_State.settle(_State.new_document(), BAD_GEAR).get("outcome", ""))).is_equal("refused")
	_put(PENDING, JSON.stringify([BAD_GEAR, REQ]))
	var r := _new().replay_pending()
	assert_bool(r["ok"]).is_true()
	assert_int(int(r.get("applied", -1))).is_equal(1)
	assert_int(_rejected_list().size()).is_equal(1)


func test_a_later_request_with_the_same_id_never_drops_the_queued_one() -> void:
	# Codex S1 round 1, K2: settle(B) under A's id used to take A off the queue by id and apply B instead.
	var a := {"settlement_id": "s", "invoice_cents": 100, "earned_gear": [], "at": "d"}
	var b := {"settlement_id": "s", "invoice_cents": 200, "earned_gear": [], "at": "d"}
	var s := _new()
	s.fault = "after_pending"
	s.settle(a)
	var out := _new().settle(b)
	assert_bool(out["ok"]).is_false()
	assert_str(str(out.get("message", ""))).contains("already applied with a different")
	assert_int(_State.balance(_new().load_doc()["doc"])).is_equal(100)
	assert_array(_new().pending()["list"]).is_empty()
	assert_array(_rejected_list()).is_empty()


func test_a_new_settlement_first_finishes_the_one_already_queued() -> void:
	var s := _new()
	s.fault = "after_pending"
	s.settle(REQ)
	var job2 := {"settlement_id": "job-2", "invoice_cents": 5, "earned_gear": [], "at": "d"}
	var out := _new().settle(job2)
	assert_bool(out["ok"]).is_true()
	assert_int(_State.balance(_new().load_doc()["doc"])).is_equal(250005)
	assert_array(_new().pending()["list"]).is_empty()
	# when the queued one cannot be finished, nothing new is accepted
	var t := _new()
	t.fault = "after_pending"
	t.settle({"settlement_id": "job-3", "invoice_cents": 7, "earned_gear": [], "at": "d"})
	var blocked := _new()
	blocked.fault = "write_fails"
	var refused := blocked.settle({"settlement_id": "job-4", "invoice_cents": 9, "earned_gear": [], "at": "d"})
	assert_bool(refused["ok"]).is_false()
	assert_str(str(refused.get("message", ""))).contains("still pending")
	assert_int(_State.balance(_new().load_doc()["doc"])).is_equal(250005)
	assert_int(_new().pending()["list"].size()).is_equal(1)


func test_list_members_that_are_not_requests_are_moved_not_lost() -> void:
	_put(PENDING, "[1, \"x\", {\"settlement_id\": \"a\"}]")
	var r := _new().replay_pending()
	assert_bool(r["ok"]).is_true()
	assert_int(_rejected_list().size()).is_equal(3)
	assert_bool(FileAccess.file_exists(PENDING)).is_false()


func test_replaying_twice_does_not_add_a_rejected_request_twice() -> void:
	var bad := {"settlement_id": "job-3", "invoice_cents": 0, "earned_gear": [], "at": "d"}
	_put(PENDING, JSON.stringify([bad]))
	_new().replay_pending()
	_put(PENDING, JSON.stringify([bad]))
	assert_bool(_new().replay_pending()["ok"]).is_true()
	assert_int(_rejected_list().size()).is_equal(1)


func test_a_failed_rejected_write_keeps_the_queue_and_says_so() -> void:
	var before := _put(PENDING, JSON.stringify([REQ, BAD_GEAR]))
	var s := _new()
	s.fault = "rejected_write_fails"
	var r := s.replay_pending()
	assert_bool(r["ok"]).is_false()
	assert_str(str(r.get("outcome", ""))).is_equal("settlement_pending")
	assert_str(FileAccess.get_sha256(PENDING)).is_equal(before)
	assert_bool(FileAccess.file_exists(REJECTED)).is_false()
	# the disk works again: the applied request is not applied twice, the refused one is kept
	var again := _new().replay_pending()
	assert_bool(again["ok"]).is_true()
	assert_int(int(again.get("applied", -1))).is_equal(0)
	assert_int(_State.balance(_new().load_doc()["doc"])).is_equal(250000)
	assert_int(_rejected_list().size()).is_equal(1)


func test_a_queue_that_cannot_be_cleared_is_reported_not_ok() -> void:
	_put(PENDING, JSON.stringify([REQ]))
	var s := _new()
	s.fault = "remove_fails"
	var r := s.replay_pending()
	assert_bool(r["ok"]).is_false()
	assert_str(str(r.get("message", ""))).contains("could not be cleared")
	assert_bool(FileAccess.file_exists(PENDING)).is_true()


func test_a_damaged_rejected_file_is_refused_and_keeps_its_bytes() -> void:
	var before := _put(REJECTED, "{bad")
	_put(PENDING, JSON.stringify([BAD_GEAR]))
	var r := _new().replay_pending()
	assert_bool(r["ok"]).is_false()
	assert_str(str(r.get("outcome", ""))).is_equal("rejected_refused")
	assert_str(FileAccess.get_sha256(REJECTED)).is_equal(before)
	assert_bool(FileAccess.file_exists(PENDING)).is_true()


func test_a_short_write_never_replaces_the_good_save() -> void:
	assert_bool(_new().settle(REQ)["ok"]).is_true()
	var before := FileAccess.get_sha256(DIR + "/economy.json")
	var job2 := {"settlement_id": "job-2", "invoice_cents": 5, "earned_gear": [], "at": "d"}
	var s := _new()
	s.fault = "short_write"
	var out := s.settle(job2)
	assert_bool(out["ok"]).is_false()
	assert_str(str(out.get("outcome", ""))).is_equal("settlement_pending")
	assert_str(FileAccess.get_sha256(DIR + "/economy.json")).is_equal(before)
	assert_bool(FileAccess.file_exists(PENDING)).is_false()
	assert_bool(_new().settle(job2)["ok"]).is_true()
	assert_int(_State.balance(_new().load_doc()["doc"])).is_equal(250005)


func test_row_count_says_cannot_read_instead_of_empty() -> void:
	assert_int(_new().row_count("transactions")).is_equal(0)
	assert_int(_new().row_count("pending_file")).is_equal(0)
	assert_int(_new().row_count("rejected_file")).is_equal(0)
	_put(PENDING, "{bad")
	assert_int(_new().row_count("pending_file")).is_equal(-1)
	_put(REJECTED, "{bad")
	assert_int(_new().row_count("rejected_file")).is_equal(-1)
	for text in ["{bad", "[1, 2]", "{\"transactions\": 5}"]:
		_put(DIR + "/economy.json", text)
		for store in ["transactions", "inventory", "settlements"]:
			assert_int(_new().row_count(store)).is_equal(-1)


func test_delete_save_reports_a_file_that_stayed() -> void:
	_new().settle(REQ)
	var s := _new()
	s.fault = "remove_fails"
	var out := s.delete_save()
	assert_bool(out["ok"]).is_false()
	assert_array(out["stayed"]).contains_exactly(["economy.json"])
	assert_bool(FileAccess.file_exists(DIR + "/economy.json")).is_true()
