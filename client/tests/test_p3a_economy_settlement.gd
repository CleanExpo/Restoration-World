extends GdUnitTestSuite
## P3-A S1, AC12 (spec 9.1, 9.5, section 13 settlement): settlement replay by settlement_id is idempotent, an interrupted
## settlement is applied exactly once, and an interrupted purchase never leaves a debit without an item or an item without a debit.
## Files live in user://test_p3a_s1_settlement/, never user://save/.

const _State := preload("res://economy/economy_state.gd")
const _Store := preload("res://economy/economy_store.gd")
const DIR := "user://test_p3a_s1_settlement"
const REQ := {"settlement_id": "job-1", "invoice_cents": 250000, "earned_gear": ["uniform", "axial"], "at": "2026-10-23"}


func before_test() -> void:
	_Store.new(DIR).delete_save()


func after_test() -> void:
	_Store.new(DIR).delete_save()


func _new() -> _Store:
	return _Store.new(DIR)


func _doc() -> Dictionary:
	var l := _new().load_doc()
	assert_bool(l["ok"]).is_true()
	return l["doc"] if l["ok"] else _State.new_document()


func test_the_test_folder_is_not_the_game_save() -> void:
	var real := ProjectSettings.globalize_path(DIR).replace("\\", "/")
	assert_bool(real.contains("/save/") or real.ends_with("/save")).is_false()
	assert_bool(DIR.begins_with("user://test_")).is_true()


func test_settlement_credits_once_and_the_wallet_is_the_sum_of_transactions() -> void:
	var s := _new().settle(REQ)
	assert_bool(s["ok"]).is_true()
	assert_str(s.get("outcome", "")).is_equal("ok")
	var doc := _doc()
	var sum := 0
	for t in doc["transactions"]:
		sum += int(t["amount_cents"]) * (1 if t["kind"] == _State.KIND_CREDIT else -1)
	assert_int(sum).is_equal(250000)
	assert_int(_State.balance(doc)).is_equal(sum)
	assert_bool(FileAccess.get_file_as_string(DIR + "/economy.json").contains("balance")).is_false()
	assert_array(_new().pending()["list"]).is_empty()


func test_replaying_the_same_settlement_id_changes_nothing() -> void:
	_new().settle(REQ)
	var before := _doc()
	var again := _new().settle(REQ)
	assert_bool(again["ok"]).is_true()
	assert_str(again.get("outcome", "")).is_equal("settlement_replayed")
	assert_bool(again["result"]["replayed"]).is_true()
	var after := _doc()
	assert_int(_State.balance(after)).is_equal(250000)
	assert_int(after["inventory"].size()).is_equal(before["inventory"].size())
	assert_int(after["transactions"].size()).is_equal(1)


func test_killed_after_commit_before_ack_then_replay_leaves_balance_unchanged() -> void:
	var s := _new()
	s.fault = "after_commit"
	assert_str(s.settle(REQ).get("outcome", "")).is_equal("crashed")
	assert_int(_new().pending()["list"].size()).is_equal(1)
	assert_int(_State.balance(_doc())).is_equal(250000)
	var relaunch := _new()
	var r := relaunch.replay_pending()
	assert_bool(r["ok"]).is_true()
	assert_int(r["applied"]).is_equal(0)
	var doc := _doc()
	assert_int(_State.balance(doc)).is_equal(250000)
	assert_int(doc["inventory"].size()).is_equal(2)
	assert_array(_new().pending()["list"]).is_empty()
	relaunch.replay_pending()
	assert_int(_State.balance(_doc())).is_equal(250000)


func test_killed_after_pending_before_commit_is_applied_exactly_once_on_next_launch() -> void:
	var s := _new()
	s.fault = "after_pending"
	assert_str(s.settle(REQ).get("outcome", "")).is_equal("crashed")
	assert_int(_State.balance(_doc())).is_equal(0)
	var r := _new().replay_pending()
	assert_int(r["applied"]).is_equal(1)
	assert_int(_State.balance(_doc())).is_equal(250000)
	assert_int(_new().replay_pending()["applied"]).is_equal(0)
	assert_int(_State.balance(_doc())).is_equal(250000)
	assert_int(_doc()["inventory"].size()).is_equal(2)


func test_a_failed_save_write_keeps_the_settlement_pending_and_the_wallet_says_so() -> void:
	var s := _new()
	s.fault = "write_fails"
	var out := s.settle(REQ)
	assert_bool(out["ok"]).is_false()
	assert_str(out.get("outcome", "")).is_equal("settlement_pending")
	var view := _new().wallet_view()
	assert_bool(view["pending"]).is_true()
	assert_int(_new().pending()["list"].size()).is_equal(1)
	assert_int(_new().replay_pending()["applied"]).is_equal(1)
	assert_int(_State.balance(_doc())).is_equal(250000)
	assert_bool(_new().wallet_view()["pending"]).is_false()


func test_one_settlement_can_grant_two_things_but_not_the_same_thing_twice() -> void:
	_new().settle(REQ)
	var gear := []
	for e in _doc()["inventory"]:
		gear.append(e["gear_type"])
		assert_str(e["source_id"]).is_equal("job-1")
	assert_array(gear).contains_exactly_in_any_order(["uniform", "axial"])
	var dup := _State.settle(_State.new_document(), {"settlement_id": "j2", "invoice_cents": 100, "earned_gear": ["axial", "axial"], "at": "d"})
	assert_bool(dup["ok"]).is_false()


func test_an_interrupted_purchase_leaves_neither_debit_nor_item() -> void:
	_new().settle({"settlement_id": "job-1", "invoice_cents": 100000, "earned_gear": [], "at": "d"})
	for f in ["write_fails", "tmp_only"]:
		var s := _new()
		s.fault = f
		var out := s.purchase({"purchase_id": "p1", "gear_type": "lgr", "price_cents": 4500, "at": "d"})
		assert_bool(out["ok"]).is_false()
		var doc := _doc()
		assert_int(_State.balance(doc)).is_equal(100000)
		assert_int(doc["inventory"].size()).is_equal(0)
	var ok := _new().purchase({"purchase_id": "p1", "gear_type": "lgr", "price_cents": 4500, "at": "d"})
	assert_bool(ok["ok"]).is_true()
	var done := _doc()
	assert_int(_State.balance(done)).is_equal(95500)
	assert_int(done["inventory"].size()).is_equal(1)
	if done["inventory"].size() == 1:
		assert_str(done["inventory"][0]["acquired_via"]).is_equal("bought_with_game_money")


func test_a_loaded_save_with_a_debit_but_no_item_or_an_item_but_no_debit_is_refused() -> void:
	var funded: Dictionary = _State.settle(_State.new_document(), {"settlement_id": "s", "invoice_cents": 100000, "earned_gear": [], "at": "d"})["doc"]
	var bought: Dictionary = _State.purchase(funded, {"purchase_id": "p", "gear_type": "lgr", "price_cents": 4500, "at": "d"})["doc"]
	assert_bool(_State.validate(bought)["ok"]).is_true()
	var no_item := bought.duplicate(true)
	no_item["inventory"] = []
	assert_bool(_State.validate(no_item)["ok"]).is_false()
	var no_debit := bought.duplicate(true)
	no_debit["transactions"] = [no_debit["transactions"][0]]
	assert_bool(_State.validate(no_debit)["ok"]).is_false()
