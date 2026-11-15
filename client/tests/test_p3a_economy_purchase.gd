extends GdUnitTestSuite
## P3-A S1, AC5 (spec 9.1, section 11): no code path creates game money from a purchase. A gear purchase only debits.
## The static scan over the client source is in tools/p3a_s1_check.py (with its planted-file control); this suite is the test half.

const _State := preload("res://economy/economy_state.gd")


func _funded(cents: int) -> Dictionary:
	return _State.settle(_State.new_document(), {"settlement_id": "s1", "invoice_cents": cents, "earned_gear": [], "at": "d"})["doc"]


func _credits(doc: Dictionary) -> Array:
	var out := []
	for t in doc["transactions"]:
		if t["kind"] == _State.KIND_CREDIT:
			out.append(t)
	return out


func test_a_purchase_only_debits() -> void:
	var doc := _funded(100000)
	var p := _State.purchase(doc, {"purchase_id": "p1", "gear_type": "lgr", "price_cents": 4500, "at": "d"})
	assert_bool(p["ok"]).is_true()
	assert_int(_State.balance(p["doc"])).is_equal(95500)
	assert_int(_credits(p["doc"]).size()).is_equal(_credits(doc).size())
	assert_int(p["doc"]["transactions"].size()).is_equal(doc["transactions"].size() + 1)
	assert_str(p["doc"]["transactions"][-1]["kind"]).is_equal(_State.KIND_DEBIT)


func test_balance_never_rises_across_many_purchases() -> void:
	var doc := _funded(50000)
	var prev := _State.balance(doc)
	for i in 30:
		var p := _State.purchase(doc, {"purchase_id": "p%d" % i, "gear_type": "axial", "price_cents": 1000 + i * 37, "at": "d"})
		if p["ok"]:
			doc = p["doc"]
		assert_int(_State.balance(doc)).is_less_equal(prev)
		prev = _State.balance(doc)
	assert_int(_credits(doc).size()).is_equal(1)


func test_insufficient_funds_changes_nothing() -> void:
	var doc := _funded(1000)
	var p := _State.purchase(doc, {"purchase_id": "p1", "gear_type": "lgr", "price_cents": 1001, "at": "d"})
	assert_bool(p["ok"]).is_false()
	assert_str(p.get("outcome", "")).is_equal("insufficient_funds")
	assert_int(_State.balance(doc)).is_equal(1000)
	assert_int(doc["inventory"].size()).is_equal(0)


func test_replaying_a_purchase_id_does_not_debit_twice() -> void:
	var doc := _funded(100000)
	var req := {"purchase_id": "p1", "gear_type": "lgr", "price_cents": 4500, "at": "d"}
	var a := _State.purchase(doc, req)
	var b := _State.purchase(a["doc"], req)
	assert_bool(b["result"]["replayed"]).is_true()
	assert_int(_State.balance(b["doc"])).is_equal(95500)
	assert_int(b["doc"]["inventory"].size()).is_equal(1)


func test_bad_prices_are_refused() -> void:
	var doc := _funded(100000)
	for bad in [0, -5, 1.5, "10", null]:
		var p := _State.purchase(doc, {"purchase_id": "p1", "gear_type": "lgr", "price_cents": bad, "at": "d"})
		assert_bool(p["ok"]).is_false()


func test_the_purchase_function_never_names_a_credit() -> void:
	# purchase() is a wrapper; _purchase() does the work. Both bodies are read, and the working one must hold the debit,
	# so this test cannot pass on an empty or misplaced body.
	var src := FileAccess.get_file_as_string("res://economy/economy_state.gd").replace("\r\n", "\n")
	var body := ""
	for name in ["static func purchase(", "static func _purchase("]:
		var start := src.find(name)
		assert_int(start).is_greater_equal(0)
		var end := src.find("\nstatic func ", start + 10)
		body += src.substr(start, end - start)
	assert_bool(body.contains("KIND_DEBIT")).is_true()
	assert_bool(body.contains("KIND_CREDIT")).is_false()
	assert_bool(body.contains("settle(")).is_false()
