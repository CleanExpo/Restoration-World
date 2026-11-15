extends RefCounted
## P3-A S1 (spec 9.1, 9.5): reads and writes the economy save document, the pending-settlement file and the rejected file
## in one folder. Every write is a whole-file temp write then rename, so a crash leaves the old file or the new one.
##
## K4 (UNI-3393 design change): the folder is allow-listed. The store accepts only ECONOMY_DIR, or a user://test_p3a_*
## name passed in by a test, compared as written. Every other folder, any spelling of user://save among them, is refused.
## A folder that is a link, or that cannot be checked, is refused too, and the check runs before every file operation,
## so a link made after the store opened is caught. A refused store returns outcome store_refused and touches no file.
##
## K2: a settlement request is checked by economy_state.gd request_problem() before it is queued. Replay never deletes a
## queued request it did not apply: a refused one moves to the rejected file with its reason, then the queue is cleared.
##
## Settlement order: (1) write the request to the pending file, (2) write the new document, (3) remove the request.
## A crash after (1) or (2) is repaired by replay_pending() on next launch; replay by settlement_id changes nothing twice.
## A file that is there but cannot be read is damage: the call is refused and the file is left as it was.
## `fault` simulates a killed process or a failed write for tests: "after_pending", "write_fails", "after_commit",
## "tmp_only" (the rename never happens), "remove_fails" (a file cannot be removed), "short_write" (only half of the
## text reaches the temp file, as on a full disk), "rejected_write_fails" (the rejected file cannot be written).

const _State := preload("res://economy/economy_state.gd")
const ECONOMY_DIR := "user://economy"
const TEST_DIR_PATTERN := "^user://test_p3a_[a-z0-9_]+$"
const DOC_FILE := "economy.json"
const PENDING_FILE := "economy_pending.json"
const REJECTED_FILE := "economy_rejected.json"
## What save deletion must empty: every store in the document plus the pending file and the rejected file.
const DELETION_INVENTORY := ["transactions", "inventory", "invoices", "pay_runs", "tax_state", "settlements", "purchases",
		"tablet_rows", "pending_file", "rejected_file"]

## The folder. Setting it runs the folder check again.
var dir: String:
	set(value):
		dir = value
		refused = folder_problem(value)
var fault := ""
## Why this store may not touch its folder; "" when it may. Checked again before every file operation.
var refused := ""


func _init(folder: String) -> void:
	dir = folder
	if refused == "":
		DirAccess.make_dir_recursive_absolute(folder)
		refused = folder_problem(folder)


## "" when the economy may use this folder; otherwise the reason. Allow-list: ECONOMY_DIR or a user://test_p3a_* name,
## exactly as written. Then the folder must not be a link, and must be checkable. This runs in release builds too.
static func folder_problem(folder: String) -> String:
	if folder != ECONOMY_DIR and RegEx.create_from_string(TEST_DIR_PATTERN).search(folder) == null:
		return "economy store may use only %s or a user://test_p3a_* folder, not %s (the game's user://save/ is never allowed)" \
				% [ECONOMY_DIR, folder]
	return link_problem(folder)


## "" when the folder is not a link. A folder that cannot be checked is refused: an unchecked folder is not a safe one.
static func link_problem(folder: String) -> String:
	var root := DirAccess.open("user://")
	if root == null:
		return "economy store cannot check whether %s is a link; refused" % folder
	if root.is_link(folder.trim_prefix("user://")):
		return "economy store folder %s is a link; refused" % folder
	return ""


## "" when file work may go ahead now. The link check runs again here, so a link made after the store opened is caught.
func _usable() -> String:
	if refused != "":
		return refused
	return link_problem(dir)


func _store_refused() -> Dictionary:
	return {"ok": false, "outcome": "store_refused", "message": _usable()}


func _path(name: String) -> String:
	return dir.trim_suffix("/") + "/" + name


func _write(name: String, text: String) -> bool:
	if _usable() != "":
		return false
	var tmp := _path(name + ".tmp")
	var f := FileAccess.open(tmp, FileAccess.WRITE)
	if f == null:
		return false
	f.store_string(text.substr(0, text.length() / 2) if fault == "short_write" else text)
	f.close()
	if fault == "tmp_only":
		return false
	# The temp file must hold exactly the text before it replaces the good file. A short write would otherwise put a
	# damaged file in its place.
	if FileAccess.get_file_as_string(tmp) != text:
		return false
	return DirAccess.rename_absolute(tmp, _path(name)) == OK


## True when the file is gone afterwards. A file that stays is reported, not ignored.
func _remove(name: String) -> bool:
	if _usable() != "" or fault == "remove_fails":
		return false
	if FileAccess.file_exists(_path(name)):
		DirAccess.remove_absolute(_path(name))
	return not FileAccess.file_exists(_path(name))


func _read_json(name: String) -> Variant:
	if _usable() != "":
		return "corrupt"
	if not FileAccess.file_exists(_path(name)):
		return null
	var j := JSON.new()
	if j.parse(FileAccess.get_file_as_string(_path(name))) != OK or j.data == null:
		return "corrupt"
	return j.data


## Loads and validates. No file means a fresh document. A bad file is refused and left exactly as it was.
func load_doc() -> Dictionary:
	if _usable() != "":
		return _store_refused()
	var raw: Variant = _read_json(DOC_FILE)
	if raw == null:
		return {"ok": true, "doc": _State.new_document(), "fresh": true}
	if typeof(raw) == TYPE_STRING:
		return {"ok": false, "outcome": "save_refused", "message": "the economy save is damaged and was left untouched"}
	var v := _State.validate(raw)
	if not v["ok"]:
		v["file_untouched"] = true
	return v


func _save_doc(doc: Dictionary) -> bool:
	if fault == "write_fails":
		return false
	return _write(DOC_FILE, JSON.stringify(doc))


## A file that must hold a JSON list: {ok: true, list}. No file is an empty list. A file that is there but is not a list
## is damage: {ok: false, outcome} and the file is left as it was. Members are not judged here: replay judges each
## pending request with request_problem().
func _list_file(name: String, outcome: String, what: String) -> Dictionary:
	if _usable() != "":
		return _store_refused()
	var raw: Variant = _read_json(name)
	if raw == null:
		return {"ok": true, "list": []}
	if typeof(raw) != TYPE_ARRAY:
		return {"ok": false, "outcome": outcome, "message": "the %s file is damaged and was left untouched; nothing was applied" % what}
	return {"ok": true, "list": raw}


## The queued settlement requests.
func pending() -> Dictionary:
	return _list_file(PENDING_FILE, "pending_refused", "pending settlement")


## The refused requests replay moved out of the queue: [{request, reason}].
func rejected() -> Dictionary:
	return _list_file(REJECTED_FILE, "rejected_refused", "rejected settlement")


func _save_pending(list: Array) -> bool:
	if list.is_empty():
		return _remove(PENDING_FILE)
	return _write(PENDING_FILE, JSON.stringify(list))


## What the wallet shows: the balance, whether a settlement is still pending (never final then), and how many requests
## were refused.
func wallet_view() -> Dictionary:
	var l := load_doc()
	if not l["ok"]:
		return {"ok": false, "outcome": l["outcome"], "message": l["message"]}
	var q := pending()
	if not q["ok"]:
		return q
	var rj := rejected()
	if not rj["ok"]:
		return rj
	return {"ok": true, "balance_cents": _State.balance(l["doc"]), "pending": not (q["list"] as Array).is_empty(),
			"rejected": (rj["list"] as Array).size()}


## The queue holds at most the one request in flight: an earlier queued request is replayed first, and if that replay
## does not finish, nothing new is accepted. The request is then judged by the real settle() on the current document,
## so one the rules refuse (a bad request, or another request under a used id) is refused here and never queued.
## -> the state result, with queue_cleared false when the request could not be taken off the queue afterwards (replay
## then finds it already applied).
func settle(req: Dictionary) -> Dictionary:
	var l := load_doc()
	if not l["ok"]:
		return l
	var q := pending()
	if not q["ok"]:
		return q
	if not (q["list"] as Array).is_empty():
		var r := replay_pending()
		if not r["ok"]:
			return {"ok": false, "outcome": "settlement_pending",
					"message": "an earlier settlement is still pending and could not be finished; nothing new was accepted"}
		l = load_doc()
		if not l["ok"]:
			return l
	var s := _State.settle(l["doc"], req)
	if not s["ok"]:
		return s
	if not _save_pending([req]):
		return {"ok": false, "outcome": "settlement_pending", "message": "could not record the settlement; nothing changed"}
	if fault == "after_pending":
		return {"ok": false, "outcome": "crashed"}
	if not _save_doc(s["doc"]):
		return {"ok": false, "outcome": "settlement_pending", "message": "saved as pending; it will be applied on next launch"}
	if fault == "after_commit":
		return {"ok": false, "outcome": "crashed"}
	s["queue_cleared"] = _save_pending([])
	s["outcome"] = "settlement_replayed" if s["result"]["replayed"] else "ok"
	return s


## Next launch: apply every pending request (idempotent by settlement_id). A request request_problem() refuses moves to the
## rejected file with its reason (once: one already there is not added again). Order: document, rejected file, then the
## queue is cleared; a failure at any step returns not ok and keeps the queue, and a later replay is safe.
## -> {ok: true, applied, not_applied: [{settlement_id, message}]}.
func replay_pending() -> Dictionary:
	var l := load_doc()
	if not l["ok"]:
		return l
	var q := pending()
	if not q["ok"]:
		return q
	var rj := rejected()
	if not rj["ok"]:
		return rj
	var doc: Dictionary = l["doc"]
	var applied := 0
	var not_applied := []
	var known := {}
	for x in rj["list"]:
		known[JSON.stringify(x.get("request") if typeof(x) == TYPE_DICTIONARY else x, "", true)] = true
	var moved: Array = (rj["list"] as Array).duplicate(true)
	for r in q["list"]:
		var s := _State.settle(doc, r)
		if s["ok"]:
			if not s["result"]["replayed"]:
				applied += 1
			doc = s["doc"]
			continue
		var sid: String = str(r.get("settlement_id", "")) if typeof(r) == TYPE_DICTIONARY else ""
		not_applied.append({"settlement_id": sid, "message": s["message"]})
		var key := JSON.stringify(r, "", true)
		if not known.has(key):
			known[key] = true
			moved.append({"request": r, "reason": s["message"]})
	if not _save_doc(doc):
		return {"ok": false, "outcome": "settlement_pending", "message": "still pending"}
	if moved.size() != (rj["list"] as Array).size():
		if fault == "rejected_write_fails" or not _write(REJECTED_FILE, JSON.stringify(moved)):
			return {"ok": false, "outcome": "settlement_pending",
					"message": "could not record the refused requests; the queue was kept", "not_applied": not_applied}
	if not _save_pending([]):
		return {"ok": false, "outcome": "settlement_pending",
				"message": "applied, but the queue file could not be cleared; replay again is safe", "not_applied": not_applied}
	return {"ok": true, "applied": applied, "not_applied": not_applied}


func purchase(req: Dictionary) -> Dictionary:
	var l := load_doc()
	if not l["ok"]:
		return l
	var p := _State.purchase(l["doc"], req)
	if not p["ok"]:
		return p
	if p["result"]["replayed"]:
		return p
	if not _save_doc(p["doc"]):
		return {"ok": false, "outcome": "save_failed", "message": "the purchase was not saved; nothing changed"}
	return p


func edit_attributes(entry_id: String, attrs: Dictionary) -> Dictionary:
	var l := load_doc()
	if not l["ok"]:
		return l
	var e := _State.edit_attributes(l["doc"], entry_id, attrs)
	if e["ok"] and not _save_doc(e["doc"]):
		return {"ok": false, "outcome": "save_failed", "message": "not saved"}
	return e


## Rows currently held in one deletion-inventory store. -1 when the store cannot be read (a refused folder, a damaged
## file, or a document without that store): "cannot read" is never reported as "empty". No file is 0 rows.
func row_count(store: String) -> int:
	if _usable() != "":
		return -1
	if store in ["pending_file", "rejected_file"]:
		var name := PENDING_FILE if store == "pending_file" else REJECTED_FILE
		var q := pending() if store == "pending_file" else rejected()
		if not q["ok"]:
			return -1
		return (q["list"] as Array).size() + (1 if FileAccess.file_exists(_path(name)) else 0)
	var raw: Variant = _read_json(DOC_FILE)
	if raw == null:
		return 0
	if typeof(raw) != TYPE_DICTIONARY or typeof((raw as Dictionary).get(store)) not in [TYPE_ARRAY, TYPE_DICTIONARY]:
		return -1
	return (raw[store] as Variant).size()


## Settings "Delete my save": removes the economy save, the pending file, the rejected file and any temp file.
## -> {ok, removed: [file names], stayed: [file names]}. ok is false when any file stayed.
func delete_save() -> Dictionary:
	if _usable() != "":
		return _store_refused()
	var removed := []
	var stayed := []
	for n in [DOC_FILE, PENDING_FILE, REJECTED_FILE, DOC_FILE + ".tmp", PENDING_FILE + ".tmp", REJECTED_FILE + ".tmp"]:
		if FileAccess.file_exists(_path(n)):
			(removed if _remove(n) else stayed).append(n)
	return {"ok": stayed.is_empty(), "removed": removed, "stayed": stayed}
