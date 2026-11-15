extends GdUnitTestSuite
## P3-A S1, AC13 (D8, spec 9.1, 9.5): the economy is its own save document, absent from /world; a newer economy_schema_version
## gives "update required"; a negative balance, an unknown field and a damaged file are refused, never repaired, and the file
## is left byte for byte as it was. The pinned world schema (schemaVersion const 6) is checked by tools/p3a_s1_check.py ac13.
## Files live in user://test_p3a_s1_contract/, never user://save/.

const _State := preload("res://economy/economy_state.gd")
const _Store := preload("res://economy/economy_store.gd")
const DIR := "user://test_p3a_s1_contract"
const FILE := DIR + "/economy.json"
const WORLD_ONLY := ["schemaVersion", "scenarioVersion", "revision", "stage", "warehouse", "business", "person", "claim", "history"]


func before_test() -> void:
	_Store.new(DIR).delete_save()


func after_test() -> void:
	_Store.new(DIR).delete_save()
	DirAccess.remove_absolute(ProjectSettings.globalize_path(DIR))


func _put(text: String) -> PackedByteArray:
	_Store.new(DIR)
	var f := FileAccess.open(FILE, FileAccess.WRITE)
	f.store_string(text)
	f.close()
	return FileAccess.get_file_as_bytes(FILE)


func _good() -> Dictionary:
	var d: Dictionary = _State.settle(_State.new_document(), {"settlement_id": "j1", "invoice_cents": 10000, "earned_gear": [], "at": "d"})["doc"]
	return d


## reason is part of the message of the one rule under test. It is required, so a test cannot pass because a different
## rule refused the same file.
func _check_refused(doc: Dictionary, outcome: String, reason: String) -> void:
	var before := _put(JSON.stringify(doc))
	var l := _Store.new(DIR).load_doc()
	assert_bool(l["ok"]).is_false()
	assert_str(l.get("outcome", "")).is_equal(outcome)
	assert_str(reason).is_not_empty()
	assert_str(l.get("message", "")).contains(reason)
	assert_array(FileAccess.get_file_as_bytes(FILE)).is_equal(before)


func test_the_economy_is_not_part_of_the_world_state() -> void:
	var doc := _State.new_document()
	for k in doc.keys():
		assert_bool(RWTypes.WORLD_STATE_KEYS.has(k)).is_false()
	for k in WORLD_ONLY:
		assert_bool(doc.has(k)).is_false()
	for k in _State.STORES:
		assert_bool(RWTypes.WORLD_STATE_KEYS.has(k)).is_false()
	assert_bool(RWTypes.is_world_state(doc)).is_false()
	assert_bool(RWTypes.is_world_state(_good())).is_false()
	# The world list is the real one: every name in WORLD_ONLY is in it. This holds however many world keys main adds.
	for k in WORLD_ONLY:
		assert_bool(RWTypes.WORLD_STATE_KEYS.has(k)).is_true()


func test_the_economy_save_has_its_own_file_and_version() -> void:
	var s := _Store.new(DIR)
	s.settle({"settlement_id": "j1", "invoice_cents": 100, "earned_gear": [], "at": "d"})
	var saved: Dictionary = JSON.parse_string(FileAccess.get_file_as_string(FILE))
	assert_int(int(saved["economy_schema_version"])).is_equal(_State.VERSION)
	assert_bool(saved.has("schemaVersion")).is_false()
	assert_bool(FileAccess.file_exists(DIR + "/world.json")).is_false()


func test_a_newer_version_gives_update_required_and_leaves_the_file_alone() -> void:
	var doc := _good()
	doc["economy_schema_version"] = _State.VERSION + 1
	_check_refused(doc, "update_required", "newer version")
	doc["economy_schema_version"] = 99
	doc["future_field"] = "x"
	_check_refused(doc, "update_required", "newer version")


func test_an_older_or_missing_version_is_refused() -> void:
	var doc := _good()
	doc["economy_schema_version"] = 0
	_check_refused(doc, "refused", "unknown economy save version")
	doc.erase("economy_schema_version")
	_check_refused(doc, "refused", "has no version")


func test_a_negative_balance_is_refused() -> void:
	var doc: Dictionary = _good()
	var p: Dictionary = _State.purchase(doc, {"purchase_id": "p1", "gear_type": "lgr", "price_cents": 4500, "at": "d"})["doc"]
	p["transactions"][1]["amount_cents"] = 20000
	_check_refused(p, "refused", "below zero")


func test_a_stored_balance_number_or_world_key_is_an_unknown_field_and_is_not_repaired() -> void:
	var doc := _good()
	doc["balance_cents"] = 10000
	_check_refused(doc, "refused", "unknown field in the economy save: balance_cents")
	var w := _good()
	w["schemaVersion"] = 6
	_check_refused(w, "refused", "unknown field in the economy save: schemaVersion")


func test_a_truncated_or_corrupt_file_is_refused_and_left_untouched() -> void:
	var full := JSON.stringify(_good())
	for text in [full.substr(0, full.length() / 2), "not json at all", ""]:
		var before := _put(text)
		var l := _Store.new(DIR).load_doc()
		assert_bool(l["ok"]).is_false()
		assert_str(l.get("message", "")).is_not_empty()
		assert_array(FileAccess.get_file_as_bytes(FILE)).is_equal(before)


func test_a_refused_save_blocks_writes_and_stays_untouched() -> void:
	var doc := _good()
	doc["economy_schema_version"] = _State.VERSION + 1
	var before := _put(JSON.stringify(doc))
	var s := _Store.new(DIR)
	assert_bool(s.settle({"settlement_id": "j9", "invoice_cents": 5, "earned_gear": [], "at": "d"})["ok"]).is_false()
	assert_bool(s.purchase({"purchase_id": "p9", "gear_type": "lgr", "price_cents": 5, "at": "d"})["ok"]).is_false()
	assert_array(FileAccess.get_file_as_bytes(FILE)).is_equal(before)
