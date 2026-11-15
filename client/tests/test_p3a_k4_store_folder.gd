extends GdUnitTestSuite
## P3-A, kind K4 "a guard that does not guard" (Codex round 1 B5, round 2 K4 folder alias; UNI-3393 design change).
## The economy store accepts only an allow-listed folder, refuses a folder that is a link, and checks again before every
## file operation. A store is never allowed to do file work on user://save here: when a guard is broken the test stops.
## The tax engine's own K4 guards are in test_p3a_tax_guards.gd (slice S3). Run by tools/p3a_s1_check.py k4.

const _Store := preload("res://economy/economy_store.gd")
const DIR := "user://test_p3a_k4"
const TARGET := "user://test_p3a_k4_target"
const ALIAS := "user://test_p3a_k4_alias"
const LATE := "user://test_p3a_k4_late"
const REQ := {"settlement_id": "job-1", "invoice_cents": 250000, "earned_gear": [], "at": "d"}
const BUY := {"purchase_id": "p1", "gear_type": "lgr", "price_cents": 4500, "at": "d"}
## Folders that are not on the allow-list: every old spelling of the game's save folder, and others a deny-list misses.
const REFUSED := ["user://save", "user://save/", "user://save/p3a_k4_probe", "user://SAVE", "user://Save/p3a_k4_probe",
		"user://test_p3a_k4/../save", "user://./save", "user://economy/", "user://Economy", "user://economy/sub",
		"user://test_P3A_k4", "user://test_p3a_k4/sub", "user://saves", "res://economy", "", "user://"]
const PROBES := ["user://save/p3a_k4_probe", "user://save"]

var _there_before := {}
var _files_before := ""


func _abs(path: String) -> String:
	return ProjectSettings.globalize_path(path)


## Every file under a folder, as sorted text. "" when the folder is not there.
func _listing(path: String) -> String:
	var out := []
	var d := DirAccess.open(path)
	if d == null:
		return ""
	for f in d.get_files():
		out.append(path + "/" + f)
	for sub in d.get_directories():
		out.append(_listing(path + "/" + sub))
	out.sort()
	return "\n".join(PackedStringArray(out))


func _rm_tree_files(path: String) -> void:
	for n in ["economy.json", "economy_pending.json", "economy_rejected.json", "economy.json.tmp", "new_file.json",
			"new_file.json.tmp"]:
		if FileAccess.file_exists(path + "/" + n):
			DirAccess.remove_absolute(_abs(path + "/" + n))


func before_test() -> void:
	for p in PROBES:
		_there_before[p] = DirAccess.dir_exists_absolute(_abs(p))
	_files_before = _listing("user://save")
	after_test()


func after_test() -> void:
	var root := DirAccess.open("user://")
	for link in [ALIAS, LATE]:
		if root != null and root.is_link(link.trim_prefix("user://")):
			DirAccess.remove_absolute(_abs(link))
	for d in [DIR, TARGET, LATE]:
		_rm_tree_files(d)
		DirAccess.remove_absolute(_abs(d))
	for p in PROBES:
		if not _there_before.get(p, true) and DirAccess.dir_exists_absolute(_abs(p)):
			DirAccess.remove_absolute(_abs(p))  # removes an empty folder only


## Makes link -> target (both user:// names). The test fails here if the system cannot make a link.
func _link(target: String, link: String) -> bool:
	DirAccess.make_dir_recursive_absolute(target)
	var root := DirAccess.open("user://")
	assert_object(root).is_not_null()
	if root == null:
		return false
	var err := root.create_link(_abs(target), _abs(link))
	assert_int(err).is_equal(OK)
	return err == OK and root.is_link(link.trim_prefix("user://"))


func test_only_the_allow_listed_folders_are_accepted() -> void:
	for folder in REFUSED:
		assert_str(_Store.folder_problem(folder)).is_not_empty()
	assert_str(_Store.folder_problem(_Store.ECONOMY_DIR)).is_empty()
	assert_str(_Store.folder_problem(DIR)).is_empty()
	assert_str(_Store.folder_problem("user://test_p3a_other_suite")).is_empty()


func test_a_store_on_a_refused_folder_refuses_every_call_and_touches_nothing() -> void:
	for folder in REFUSED:
		if _Store.folder_problem(folder) == "":
			assert_str(folder).is_equal("a refused folder")  # the folder check is broken: fail here, open no store
			continue
		var s := _Store.new(folder)
		if s.refused == "":
			assert_str(folder).is_equal("a refused store")
			continue
		for out in [s.load_doc(), s.pending(), s.rejected(), s.wallet_view(), s.settle(REQ), s.replay_pending(), s.purchase(BUY),
				s.edit_attributes("e1", {}), s.delete_save()]:
			assert_bool(out["ok"]).is_false()
			assert_str(str(out.get("outcome", ""))).is_equal("store_refused")
		assert_int(s.row_count("transactions")).is_equal(-1)
	for p in PROBES:
		assert_bool(DirAccess.dir_exists_absolute(_abs(p))).is_equal(_there_before[p])
	assert_str(_listing("user://save")).is_equal(_files_before)


func test_a_folder_that_is_a_link_is_refused() -> void:
	# Codex round 2, K4: a link to the save folder passed the old check, which compared path text only. The link here
	# points at a test folder, so a broken guard cannot write into the real save folder.
	if not _link(TARGET, ALIAS):
		return
	assert_str(_Store.folder_problem(ALIAS)).contains("is a link")
	var s := _Store.new(ALIAS)
	assert_str(s.refused).is_not_empty()
	assert_str(str(s.settle(REQ).get("outcome", ""))).is_equal("store_refused")
	assert_str(_listing(TARGET)).is_empty()


func test_a_link_made_after_the_store_opened_is_refused_at_the_next_file_operation() -> void:
	var s := _Store.new(LATE)
	assert_str(s.refused).is_empty()
	DirAccess.remove_absolute(_abs(LATE))
	if not _link(TARGET, LATE):
		return
	for out in [s.settle(REQ), s.purchase(BUY), s.load_doc(), s.delete_save()]:
		assert_str(str(out.get("outcome", ""))).is_equal("store_refused")
	assert_bool(s._write("new_file.json", "{}")).is_false()
	assert_str(_listing(TARGET)).is_empty()


func test_a_refused_store_does_no_file_work_at_the_file_layer() -> void:
	assert_bool(_Store.new(DIR).settle(REQ)["ok"]).is_true()
	var before := FileAccess.get_sha256(DIR + "/economy.json")
	var s := _Store.new(DIR)
	s.refused = "refused for this test"
	assert_bool(s._write("economy.json", "{}")).is_false()
	assert_bool(s._write("new_file.json", "{}")).is_false()
	assert_bool(FileAccess.file_exists(DIR + "/new_file.json")).is_false()
	assert_bool(s._remove("economy.json")).is_false()
	assert_str(str(s._read_json("economy.json"))).is_equal("corrupt")
	assert_str(FileAccess.get_sha256(DIR + "/economy.json")).is_equal(before)


func test_pointing_a_store_at_another_folder_later_is_checked_again() -> void:
	var s := _Store.new(DIR)
	assert_str(s.refused).is_empty()
	s.dir = "user://save/p3a_k4_probe"
	assert_str(s.refused).is_not_empty()
	if s.refused != "":
		assert_str(str(s.settle(REQ).get("outcome", ""))).is_equal("store_refused")
	s.dir = DIR
	assert_str(s.refused).is_empty()
	assert_bool(DirAccess.dir_exists_absolute(_abs("user://save/p3a_k4_probe"))).is_equal(_there_before["user://save/p3a_k4_probe"])


func test_a_store_on_a_test_folder_works() -> void:
	var s := _Store.new(DIR)
	assert_str(s.refused).is_empty()
	assert_bool(s.settle(REQ)["ok"]).is_true()
	assert_int(s.wallet_view().get("balance_cents", -1)).is_equal(250000)
