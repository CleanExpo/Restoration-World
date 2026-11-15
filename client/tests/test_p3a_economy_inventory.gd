extends GdUnitTestSuite
## P3-A S1, AC3 (spec 9.1): the inventory has no cash-value field and no transferable entry; acquired_via is one of two values.
## Pure document tests, no files.

const _State := preload("res://economy/economy_state.gd")
const FORBIDDEN := "cash|value|price|worth|transfer|serial|edition|owner|trade"


func _doc_with(gear: Array) -> Dictionary:
	var d := _State.new_document()
	var s := _State.settle(d, {"settlement_id": "s1", "invoice_cents": 100000, "earned_gear": gear, "at": "2026-10-23"})
	assert_bool(s["ok"]).is_true()
	var p := _State.purchase(s["doc"], {"purchase_id": "p1", "gear_type": "lgr", "price_cents": 4500, "at": "2026-10-23"})
	assert_bool(p["ok"]).is_true()
	return p["doc"]


func test_every_entry_has_exactly_the_allowed_fields() -> void:
	var doc := _doc_with(["uniform", "axial"])
	assert_int(doc["inventory"].size()).is_equal(3)
	for e in doc["inventory"]:
		assert_array(e.keys()).contains_exactly_in_any_order(_State.ENTRY_REQUIRED)
		assert_bool(e["acquired_via"] in ["earned", "bought_with_game_money"]).is_true()


func test_no_field_name_suggests_cash_value_or_transfer() -> void:
	var re := RegEx.create_from_string(FORBIDDEN)
	for k in _State.ENTRY_KEYS:
		assert_bool(re.search(k) == null).is_true()
	for e in _doc_with(["uniform"])["inventory"]:
		for k in e.keys():
			assert_bool(re.search(k) == null).is_true()


func test_a_good_document_validates() -> void:
	var v := _State.validate(JSON.parse_string(JSON.stringify(_doc_with(["uniform"]))))
	assert_bool(v["ok"]).is_true()


func test_acquired_via_outside_the_two_values_is_refused() -> void:
	for bad in ["gifted", "traded", "purchased_with_cash", ""]:
		var doc := _doc_with(["uniform"])
		doc["inventory"][0]["acquired_via"] = bad
		var v := _State.validate(doc)
		assert_bool(v["ok"]).is_false()
		assert_str(v.get("outcome", "")).is_equal("refused")
		assert_str(v.get("message", "")).contains("not earned or bought with game money")


func test_an_extra_cash_value_or_transfer_field_is_refused() -> void:
	for extra in [["cash_value", 5], ["transferable", true], ["serial", "A1"], ["edition", 1]]:
		var doc := _doc_with(["uniform"])
		doc["inventory"][0][extra[0]] = extra[1]
		var v := _State.validate(doc)
		assert_bool(v["ok"]).is_false()


func test_uniform_edit_updates_its_one_entry() -> void:
	var doc := _doc_with(["uniform"])
	var id: String = doc["inventory"][0]["entry_id"]
	var n: int = doc["inventory"].size()
	var a := _State.edit_attributes(doc, id, {"colour": "navy", "name_tag": "Sam"})
	assert_bool(a["ok"]).is_true()
	var b := _State.edit_attributes(a["doc"], id, {"colour": "red"})
	assert_bool(b["ok"]).is_true()
	assert_int(b["doc"]["inventory"].size()).is_equal(n)
	assert_dict(b["doc"]["inventory"][0]["attributes"]).is_equal({"colour": "red", "name_tag": "Sam"})
	assert_str(b["doc"]["inventory"][0]["entry_id"]).is_equal(id)
	assert_bool(_State.validate(b["doc"])["ok"]).is_true()


func test_uniform_text_is_bounded_and_only_uniforms_have_attributes() -> void:
	var doc := _doc_with(["uniform", "axial"])
	var u: String = doc["inventory"][0]["entry_id"]
	var ax: String = doc["inventory"][1]["entry_id"]
	assert_bool(_State.edit_attributes(doc, u, {"name_tag": "x".repeat(25)})["ok"]).is_false()
	assert_bool(_State.edit_attributes(doc, u, {"price": "1"})["ok"]).is_false()
	assert_bool(_State.edit_attributes(doc, ax, {"colour": "red"})["ok"]).is_false()
