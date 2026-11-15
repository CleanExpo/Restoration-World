extends GdUnitTestSuite
## P3-A S1, AC6 (spec 9.1, SP6): save deletion leaves no player-authored row in any store of the deletion inventory.
## The seeded save has one row in every store and is the positive control: each store must show a row before deletion.
## Files live in user://test_p3a_s1_deletion/, never user://save/.

const _State := preload("res://economy/economy_state.gd")
const _Store := preload("res://economy/economy_store.gd")
const DIR := "user://test_p3a_s1_deletion"


func before_test() -> void:
	_Store.new(DIR).delete_save()


func after_test() -> void:
	_Store.new(DIR).delete_save()
	DirAccess.remove_absolute(ProjectSettings.globalize_path(DIR))


## Which of the files the economy can leave behind exist. FileAccess is used, not DirAccess.open, because DirAccess.open on a
## user:// folder returns null under the stripped environment donectl runs recipes in.
func _files() -> Array:
	var out := []
	for n in ["economy.json", "economy_pending.json", "economy_rejected.json", "economy.json.tmp", "economy_pending.json.tmp",
			"economy_rejected.json.tmp"]:
		if FileAccess.file_exists(DIR + "/" + n):
			out.append(n)
	return out


## One row in every store: transactions, inventory (a uniform with a name tag), settlements, purchases from the real
## operations; invoices, pay runs, tax state and tablet rows added directly; a pending settlement and a leftover temp file.
func _seed() -> _Store:
	var doc: Dictionary = _State.settle(_State.new_document(), {"settlement_id": "j1", "invoice_cents": 90000, "earned_gear": ["uniform"], "at": "d"})["doc"]
	doc = _State.purchase(doc, {"purchase_id": "p1", "gear_type": "lgr", "price_cents": 4500, "at": "d"})["doc"]
	doc = _State.edit_attributes(doc, doc["inventory"][0]["entry_id"], {"name_tag": "Sam"})["doc"]
	doc["invoices"].append({"id": "i1", "total_cents": 90000})
	doc["pay_runs"].append({"id": "r1"})
	doc["tax_state"]["abn"] = "set"
	doc["tablet_rows"].append({"id": "t1", "note": "player text"})
	assert_bool(_State.validate(JSON.parse_string(JSON.stringify(doc)))["ok"]).is_true()
	var f := FileAccess.open(DIR + "/economy.json", FileAccess.WRITE)
	f.store_string(JSON.stringify(doc))
	f.close()
	# a request replay refused, moved to the rejected file by the real replay
	var r := _Store.new(DIR)
	var q := FileAccess.open(DIR + "/economy_pending.json", FileAccess.WRITE)
	q.store_string(JSON.stringify([{"settlement_id": "bad", "invoice_cents": -1, "earned_gear": [], "at": "d"}]))
	q.close()
	assert_bool(r.replay_pending()["ok"]).is_true()
	var s := _Store.new(DIR)
	s.fault = "after_pending"
	s.settle({"settlement_id": "j2", "invoice_cents": 100, "earned_gear": [], "at": "d"})
	var t := _Store.new(DIR)
	t.fault = "tmp_only"
	t.purchase({"purchase_id": "p2", "gear_type": "axial", "price_cents": 1000, "at": "d"})
	return _Store.new(DIR)


func test_the_deletion_inventory_names_every_store_in_the_document() -> void:
	var doc_stores := _State.new_document().keys()
	doc_stores.erase("economy_schema_version")
	var listed: Array = _Store.DELETION_INVENTORY.duplicate()
	listed.erase("pending_file")
	listed.erase("rejected_file")
	assert_int(_Store.DELETION_INVENTORY.size()).is_equal(doc_stores.size() + 2)
	assert_array(listed).contains_exactly_in_any_order(doc_stores)
	assert_array(_State.STORES).contains_exactly_in_any_order(doc_stores)


func test_the_seeded_save_has_a_row_in_every_store_before_deletion() -> void:
	var s := _seed()
	for store in _Store.DELETION_INVENTORY:
		assert_int(s.row_count(store)).is_greater(0)
	assert_bool(s.load_doc()["doc"]["inventory"][0]["attributes"].has("name_tag")).is_true()
	assert_bool(_files().has("economy.json.tmp")).is_true()


func test_deletion_leaves_no_row_in_any_store_and_no_file() -> void:
	var s := _seed()
	s.delete_save()
	for store in _Store.DELETION_INVENTORY:
		assert_int(s.row_count(store)).is_equal(0)
	assert_array(_files()).is_empty()
	var fresh := s.load_doc()
	assert_bool(fresh["ok"]).is_true()
	assert_int(_State.balance(fresh["doc"])).is_equal(0)
	assert_int(fresh["doc"]["inventory"].size()).is_equal(0)
	assert_bool(s.wallet_view()["pending"]).is_false()
