extends GdUnitTestSuite
## P3-A, kind K1 "a bad save passes validation" (Codex round 1 B1, round 2 K1; UNI-3393 design change).
## validate() accepts a save only when replaying its own records through the real operations rebuilds the same document.
## These tests plant relations the operations cannot produce and require the replay rule to refuse each one.
## Run by tools/p3a_s1_check.py k1 with planted mutants.

const _State := preload("res://economy/economy_state.gd")
const REPLAY := "replaying its own records"


## A settled invoice of 100 cents that earned a uniform, a name tag on it, and a purchase of 40 cents, as the real
## operations write them, after a JSON round trip.
func _good() -> Dictionary:
	var doc: Dictionary = _State.settle(_State.new_document(), {"settlement_id": "s1", "invoice_cents": 100, "earned_gear": ["uniform"], "at": "d"})["doc"]
	doc = _State.edit_attributes(doc, doc["inventory"][0]["entry_id"], {"name_tag": "Sam"})["doc"]
	doc = _State.purchase(doc, {"purchase_id": "p1", "gear_type": "lgr", "price_cents": 40, "at": "d"})["doc"]
	return JSON.parse_string(JSON.stringify(doc))


## reason is part of the refusal message. It is required, so a test cannot pass because a different rule refused.
func _refused(doc: Dictionary, reason: String) -> bool:
	var v := _State.validate(doc)
	return not v["ok"] and v.get("outcome", "") == "refused" and reason != "" and str(v.get("message", "")).contains(reason)


func _bought_index(doc: Dictionary) -> int:
	for i in doc["inventory"].size():
		if doc["inventory"][i]["acquired_via"] == "bought_with_game_money":
			return i
	return -1


func test_what_the_real_operations_write_still_validates() -> void:
	var v := _State.validate(_good())
	assert_bool(v["ok"]).is_true()
	if v["ok"]:
		assert_int(_State.balance(v["doc"])).is_equal(60)
		assert_int(v["doc"]["inventory"].size()).is_equal(2)


func test_key_order_in_the_file_does_not_matter() -> void:
	# The comparison is on canonical text (sorted keys), so a save written with its keys in another order still loads.
	var doc := _good()
	var turned := {}
	var keys := doc.keys()
	keys.reverse()
	for k in keys:
		turned[k] = doc[k]
	assert_bool(_State.validate(turned)["ok"]).is_true()


func test_one_purchase_debit_with_two_bought_items_is_refused() -> void:
	# Codex round 2, K1: a second bought entry with a fresh id, the same source and another gear type.
	var doc := _good()
	var extra: Dictionary = (doc["inventory"][_bought_index(doc)] as Dictionary).duplicate(true)
	extra["entry_id"] = _State.new_uuid()
	extra["gear_type"] = "axial"
	doc["inventory"].append(extra)
	assert_bool(_refused(doc, REPLAY)).is_true()


func test_one_settlement_credited_twice_is_refused() -> void:
	# Codex round 1, B1: the same credit twice, with a fresh tx_id so only the source repeats.
	var doc := _good()
	var again: Dictionary = (doc["transactions"][0] as Dictionary).duplicate(true)
	again["tx_id"] = _State.new_uuid()
	doc["transactions"].append(again)
	assert_bool(_refused(doc, REPLAY)).is_true()


func test_one_purchase_debited_twice_is_refused() -> void:
	var doc := _good()
	var again: Dictionary = (doc["transactions"][1] as Dictionary).duplicate(true)
	again["tx_id"] = _State.new_uuid()
	doc["transactions"].append(again)
	assert_bool(_refused(doc, REPLAY)).is_true()


func test_an_amount_changed_on_one_side_only_is_refused() -> void:
	for change in ["credit", "settlement", "debit", "purchase"]:
		var doc := _good()
		match change:
			"credit": doc["transactions"][0]["amount_cents"] = 100000
			"settlement": doc["settlements"]["s1"]["credited_cents"] = 1
			"debit": doc["transactions"][1]["amount_cents"] = 1
			"purchase": doc["purchases"]["p1"]["debited_cents"] = 39
		assert_bool(_refused(doc, REPLAY)).is_true()


func test_a_record_that_is_not_a_record_is_refused_not_a_crash() -> void:
	for store in ["settlements", "purchases"]:
		var key: String = "s1" if store == "settlements" else "p1"
		for bad in ["text", 5, null, [], {}, {"credited_cents": "x", "debited_cents": "x"}]:
			var doc := _good()
			doc[store][key] = bad
			assert_bool(_refused(doc, REPLAY)).is_true()


func test_an_item_or_record_with_no_transaction_is_refused() -> void:
	var item := _good()
	item["inventory"].append({"entry_id": _State.new_uuid(), "gear_type": "axial", "acquired_via": "earned", "granted_at": "d",
			"grant_reason": "settlement", "source_id": "nobody"})
	assert_bool(_refused(item, REPLAY)).is_true()
	var rec := _good()
	rec["settlements"]["s9"] = {"settlement_id": "s9", "credited_cents": 5, "entry_ids": [], "replayed": false}
	assert_bool(_refused(rec, REPLAY)).is_true()
	var no_item := _good()
	no_item["inventory"].remove_at(_bought_index(no_item))
	assert_bool(_refused(no_item, REPLAY)).is_true()


func test_a_changed_grant_field_is_refused() -> void:
	for field in ["granted_at", "grant_reason", "source_id", "gear_type"]:
		var doc := _good()
		doc["inventory"][0][field] = "changed"
		assert_bool(_refused(doc, REPLAY)).is_true()


func test_bad_uniform_attributes_are_refused_by_the_real_edit() -> void:
	var tag := _good()
	tag["inventory"][0]["attributes"]["name_tag"] = "a name far longer than twenty four characters"
	assert_bool(_refused(tag, REPLAY)).is_true()
	var other := _good()
	other["inventory"][_bought_index(other)]["attributes"] = {"colour": "red"}
	assert_bool(_refused(other, REPLAY)).is_true()


func test_a_spend_below_zero_is_refused_by_the_one_balance_check() -> void:
	var doc := _good()
	doc["transactions"][1]["amount_cents"] = 500
	doc["purchases"]["p1"]["debited_cents"] = 500
	assert_bool(_refused(doc, "below zero")).is_true()


func test_the_largest_amount_an_operation_accepts_still_loads_and_one_more_is_refused() -> void:
	# Codex S1 round 1, K1: settle took 9e15 as an int, but the JSON round trip could not give it back, so load refused a
	# save the real operation wrote. One whole-number rule now bounds both int and float.
	var top := 8999999999999999
	var s := _State.settle(_State.new_document(), {"settlement_id": "big", "invoice_cents": top, "earned_gear": [], "at": "d"})
	assert_bool(s["ok"]).is_true()
	if s["ok"]:
		var v := _State.validate(JSON.parse_string(JSON.stringify(s["doc"])))
		assert_bool(v["ok"]).is_true()
		if v["ok"]:
			assert_int(_State.balance(v["doc"])).is_equal(top)
	# The amount rule must answer, not the wallet rule, so each refusal is checked by its reason.
	for over in [9000000000000000, 9223372036854775807, -1]:
		var r := _State.settle(_State.new_document(), {"settlement_id": "big", "invoice_cents": over, "earned_gear": [], "at": "d"})
		assert_bool(r["ok"]).is_false()
		assert_str(str(r.get("message", ""))).contains("positive whole number")
		var p := _State.purchase(_good(), {"purchase_id": "big", "gear_type": "lgr", "price_cents": over, "at": "d"})
		assert_bool(p["ok"]).is_false()
		assert_str(str(p.get("message", ""))).contains("positive whole number")


func test_the_wallet_total_has_the_same_limit_live_and_on_load() -> void:
	# Codex S1 round 2, K1: each amount was bounded but the total was not, so 1,025 credits of the largest amount
	# overflowed the wallet to a negative number and the save still loaded. One wallet rule now bounds every change.
	var top := 8999999999999999
	var doc: Dictionary = _State.settle(_State.new_document(), {"settlement_id": "a", "invoice_cents": top, "earned_gear": [], "at": "d"})["doc"]
	var over := _State.settle(doc, {"settlement_id": "b", "invoice_cents": 1, "earned_gear": [], "at": "d"})
	assert_bool(over["ok"]).is_false()
	assert_str(str(over.get("message", ""))).contains("above its limit")
	assert_int(_State.balance(doc)).is_equal(top)
	# spending makes room again, up to the same limit
	doc = _State.purchase(doc, {"purchase_id": "p", "gear_type": "lgr", "price_cents": 5, "at": "d"})["doc"]
	var fits := _State.settle(doc, {"settlement_id": "b", "invoice_cents": 5, "earned_gear": [], "at": "d"})
	assert_bool(fits["ok"]).is_true()
	if fits["ok"]:
		assert_int(_State.balance(fits["doc"])).is_equal(top)
		assert_bool(_State.validate(JSON.parse_string(JSON.stringify(fits["doc"])))["ok"]).is_true()
	# a save that holds a second large credit, as a hand-edited file could, is refused by the same rule on load
	var saved: Dictionary = JSON.parse_string(JSON.stringify(doc))
	saved["transactions"].append({"tx_id": _State.new_uuid(), "kind": _State.KIND_CREDIT, "amount_cents": top,
			"source_id": "c", "at": "d"})
	saved["settlements"]["c"] = {"settlement_id": "c", "credited_cents": top, "earned_gear": [], "entry_ids": [], "replayed": false}
	assert_bool(_refused(saved, "above its limit")).is_true()


func test_an_id_names_one_request() -> void:
	var doc := _good()
	var same := _State.settle(doc, {"settlement_id": "s1", "invoice_cents": 100, "earned_gear": ["uniform"], "at": "later"})
	assert_bool(same["ok"]).is_true()
	assert_bool(same["result"]["replayed"]).is_true()
	for other in [{"invoice_cents": 200, "earned_gear": ["uniform"]}, {"invoice_cents": 100, "earned_gear": []}]:
		var s := _State.settle(doc, {"settlement_id": "s1", "invoice_cents": other["invoice_cents"], "earned_gear": other["earned_gear"], "at": "d"})
		assert_bool(s["ok"]).is_false()
		assert_str(str(s.get("message", ""))).contains("already applied with a different")
	assert_bool(_State.purchase(doc, {"purchase_id": "p1", "gear_type": "lgr", "price_cents": 40, "at": "x"})["result"]["replayed"]).is_true()
	assert_bool(_State.purchase(doc, {"purchase_id": "p1", "gear_type": "axial", "price_cents": 40, "at": "d"})["ok"]).is_false()
	assert_bool(_State.purchase(doc, {"purchase_id": "p1", "gear_type": "lgr", "price_cents": 41, "at": "d"})["ok"]).is_false()


func test_repeated_ids_are_refused_before_the_replay() -> void:
	var tx := _good()
	tx["transactions"][1]["tx_id"] = tx["transactions"][0]["tx_id"]
	assert_bool(_refused(tx, "a transaction has a bad or repeated id")).is_true()
	var entry := _good()
	entry["inventory"][1]["entry_id"] = entry["inventory"][0]["entry_id"]
	assert_bool(_refused(entry, "an inventory entry has a bad or repeated id")).is_true()
