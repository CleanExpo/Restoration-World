extends RefCounted
## P3-A S1 (spec 9.1, D8): the economy document and its pure operations. The document is its own save, never part of /world.
## Game money is integer cents and exists only as the sum of the transaction list; no balance number is ever stored.
## Every operation takes a document and returns a new one inside the result, so a caller can write it in one atomic save.
##
## Results: {ok: true, doc, result} or {ok: false, outcome, message}. Outcomes: refused, update_required, insufficient_funds.
##
## K1 (UNI-3393 design change): validate() does not keep a list of bad shapes. It accepts a save only when replaying the
## save's own transactions through the real settle() and purchase(), and its uniform attributes through edit_attributes(),
## rebuilds a document identical to the loaded one. Any relation the operations cannot produce fails the comparison.
## K2: request_problem() is the only settlement request check. settle(), the store and replay all call it.

const VERSION := 1
const ACQUIRED_VIA := ["earned", "bought_with_game_money"]
const KIND_CREDIT := "credit_paid_invoice"
const KIND_DEBIT := "debit_gear_purchase"
## Every store in the save document except the version. The deletion inventory (economy_store.gd) is this list plus the
## pending file and the rejected file.
const STORES := ["transactions", "inventory", "invoices", "pay_runs", "tax_state", "settlements", "purchases", "tablet_rows"]
## Stores the economy operations do not write. validate() checks their shape and carries them over as they are; their
## content belongs to the tax engine.
const CARRIED := ["invoices", "pay_runs", "tax_state", "tablet_rows"]
const ENTRY_KEYS := ["entry_id", "gear_type", "acquired_via", "granted_at", "grant_reason", "source_id", "attributes"]
const ENTRY_REQUIRED := ["entry_id", "gear_type", "acquired_via", "granted_at", "grant_reason", "source_id"]
const TX_KEYS := ["tx_id", "kind", "amount_cents", "source_id", "at"]
const REQUEST_KEYS := ["settlement_id", "invoice_cents", "earned_gear", "at"]
const UNIFORM := "uniform"
const UNIFORM_ATTRS := ["colour", "logo", "name_tag"]
const TEXT_CAP := 24
const REBUILD_MISMATCH := "the economy save does not match what replaying its own records rebuilds"


static func new_document() -> Dictionary:
	var d := {"economy_schema_version": VERSION}
	for s in STORES:
		d[s] = {} if s in ["tax_state", "settlements", "purchases"] else []
	return d


static func new_uuid() -> String:
	var b := Crypto.new().generate_random_bytes(16)
	b[6] = (b[6] & 0x0f) | 0x40
	b[8] = (b[8] & 0x3f) | 0x80
	var h := b.hex_encode()
	return "%s-%s-%s-%s-%s" % [h.substr(0, 8), h.substr(8, 4), h.substr(12, 4), h.substr(16, 4), h.substr(20, 12)]


## The wallet: the sum of the transaction list.
static func balance(doc: Dictionary) -> int:
	var sum := 0
	for t in doc["transactions"]:
		sum += int(t["amount_cents"]) if t["kind"] == KIND_CREDIT else -int(t["amount_cents"])
	return sum


static func _fail(outcome: String, message: String) -> Dictionary:
	return {"ok": false, "outcome": outcome, "message": message}


## The one rule for a whole number the save may hold: an int or a whole float below 9e15 in size, for both types. JSON
## gives every number back as a float, which is exact only up to 2^53, so an amount an operation accepts must stay
## inside this bound or the save it writes could not be read back.
const WHOLE_LIMIT := 9000000000000000


static func _is_whole(v: Variant) -> bool:
	if typeof(v) == TYPE_INT:
		return v > -WHOLE_LIMIT and v < WHOLE_LIMIT
	return typeof(v) == TYPE_FLOAT and v == floorf(v) and absf(v) < float(WHOLE_LIMIT)


## The one rule for the wallet. Every credit and every debit passes here, live or in the load replay, so the balance
## stays a whole number from 0 to WHOLE_LIMIT - 1. Each amount is already below WHOLE_LIMIT, so the sum never
## overflows. -> {} when the change may happen, otherwise the refusal.
static func _wallet_problem(doc: Dictionary, delta: int) -> Dictionary:
	var after := balance(doc) + delta
	if after < 0:
		return _fail("insufficient_funds", "not enough game money for this gear; the wallet would go below zero")
	if after >= WHOLE_LIMIT:
		return _fail("refused", "the wallet would go above its limit of %d cents" % (WHOLE_LIMIT - 1))
	return {}


static func _clean_text(v: Variant) -> bool:
	return typeof(v) == TYPE_STRING and not (v as String).is_empty() and (v as String).length() <= 80


static func _entry(gear_type: String, via: String, at: String, reason: String, source_id: String, id: String) -> Dictionary:
	return {"entry_id": id if id != "" else new_uuid(), "gear_type": gear_type, "acquired_via": via, "granted_at": at,
			"grant_reason": reason, "source_id": source_id}


static func _tx(kind: String, cents: int, source_id: String, at: String, id: String) -> Dictionary:
	return {"tx_id": id if id != "" else new_uuid(), "kind": kind, "amount_cents": cents, "source_id": source_id, "at": at}


## "" when req is a settlement request the economy can apply; otherwise why not. The one check for a request, whether it
## comes from a live call, the store or the pending file: exactly the keys settlement_id (text), invoice_cents (a positive
## whole number), earned_gear (a list of distinct gear type texts) and at (text).
static func request_problem(req: Variant) -> String:
	if typeof(req) != TYPE_DICTIONARY:
		return "a settlement request is not a record"
	var r: Dictionary = req
	for k in r.keys():
		if not (k in REQUEST_KEYS):
			return "a settlement request has an unknown field: %s" % str(k)
	for k in REQUEST_KEYS:
		if not r.has(k):
			return "a settlement request is missing %s" % k
	if not _clean_text(r["settlement_id"]):
		return "a settlement request needs a settlement_id text"
	if not _is_whole(r["invoice_cents"]) or int(r["invoice_cents"]) <= 0:
		return "a settlement request needs a positive whole number of cents"
	if typeof(r["earned_gear"]) != TYPE_ARRAY:
		return "a settlement request's earned_gear is not a list"
	var seen := {}
	for g in r["earned_gear"]:
		if not _clean_text(g) or seen.has(g):
			return "earned gear must be distinct gear types (grant key is settlement_id and gear_type)"
		seen[g] = true
	if typeof(r["at"]) != TYPE_STRING:
		return "a settlement request's at is not text"
	return ""


## req: {settlement_id, invoice_cents, earned_gear: [gear_type], at}. A paid-invoice credit and any earned gear are one
## step. The same settlement_id returns the original result and changes nothing.
static func settle(doc: Dictionary, req: Variant) -> Dictionary:
	return _settle(doc, req, {})


## ids: {} makes fresh ids. validate() passes the ids already in the save ({tx_id, entry_ids}) so the rebuild can match it.
static func _settle(doc: Dictionary, req: Variant, ids: Dictionary) -> Dictionary:
	var why := request_problem(req)
	if why != "":
		return _fail("refused", why)
	var sid: String = req["settlement_id"]
	var gear: Array = req["earned_gear"]
	# An id names one request. The same request again is a replay and changes nothing; a different one under a used id
	# is refused, so it can never be mistaken for the first.
	if (doc["settlements"] as Dictionary).has(sid):
		var again: Dictionary = (doc["settlements"][sid] as Dictionary).duplicate(true)
		if again.get("credited_cents") != int(req["invoice_cents"]) or again.get("earned_gear") != gear:
			return _fail("refused", "settlement %s was already applied with a different amount or gear" % sid)
		again["replayed"] = true
		return {"ok": true, "doc": doc, "result": again}
	var limit := _wallet_problem(doc, int(req["invoice_cents"]))
	if not limit.is_empty():
		return limit
	var entry_ids: Array = ids.get("entry_ids", [])
	var at: String = req["at"]
	var out := doc.duplicate(true)
	out["transactions"].append(_tx(KIND_CREDIT, int(req["invoice_cents"]), sid, at, str(ids.get("tx_id", ""))))
	var made := []
	for i in gear.size():
		var e := _entry(gear[i], "earned", at, "settlement", sid, str(entry_ids[i]) if i < entry_ids.size() else "")
		out["inventory"].append(e)
		made.append(e["entry_id"])
	var res := {"settlement_id": sid, "credited_cents": int(req["invoice_cents"]), "earned_gear": gear.duplicate(),
			"entry_ids": made, "replayed": false}
	out["settlements"][sid] = res
	return {"ok": true, "doc": out, "result": res.duplicate(true)}


## req: {purchase_id, gear_type, price_cents, at}. One step: debit plus inventory entry, or nothing. Never credits.
static func purchase(doc: Dictionary, req: Dictionary) -> Dictionary:
	return _purchase(doc, req, {})


static func _purchase(doc: Dictionary, req: Dictionary, ids: Dictionary) -> Dictionary:
	var pid := str(req.get("purchase_id", ""))
	if not _clean_text(pid) or not _clean_text(req.get("gear_type")) or not _is_whole(req.get("price_cents")) or int(req["price_cents"]) <= 0:
		return _fail("refused", "purchase needs a purchase_id, a gear_type and a positive whole number of cents")
	if (doc["purchases"] as Dictionary).has(pid):
		var again: Dictionary = (doc["purchases"][pid] as Dictionary).duplicate(true)
		if again.get("debited_cents") != int(req["price_cents"]) or again.get("gear_type") != req["gear_type"]:
			return _fail("refused", "purchase %s was already made with a different price or gear" % pid)
		again["replayed"] = true
		return {"ok": true, "doc": doc, "result": again}
	var price := int(req["price_cents"])
	var limit := _wallet_problem(doc, -price)
	if not limit.is_empty():
		return limit
	var at := str(req.get("at", ""))
	var out := doc.duplicate(true)
	out["transactions"].append(_tx(KIND_DEBIT, price, pid, at, str(ids.get("tx_id", ""))))
	var e := _entry(req["gear_type"], "bought_with_game_money", at, "purchase", pid, str(ids.get("entry_id", "")))
	out["inventory"].append(e)
	var res := {"purchase_id": pid, "debited_cents": price, "gear_type": req["gear_type"], "entry_id": e["entry_id"],
			"replayed": false}
	out["purchases"][pid] = res
	return {"ok": true, "doc": out, "result": res.duplicate(true)}


## A uniform is one entry with a mutable attributes map; an edit updates it and never mints an entry.
static func edit_attributes(doc: Dictionary, entry_id: String, attrs: Dictionary) -> Dictionary:
	for k in attrs:
		if not (k in UNIFORM_ATTRS) or typeof(attrs[k]) != TYPE_STRING or (attrs[k] as String).length() > TEXT_CAP:
			return _fail("refused", "uniform attributes are colour, logo and name_tag, each text up to %d characters" % TEXT_CAP)
	var out := doc.duplicate(true)
	for e in out["inventory"]:
		if e["entry_id"] == entry_id:
			if e["gear_type"] != UNIFORM:
				return _fail("refused", "only a uniform has attributes")
			var cur: Dictionary = e.get("attributes", {})
			cur.merge(attrs, true)
			e["attributes"] = cur
			return {"ok": true, "doc": out, "result": {"entry_id": entry_id}}
	return _fail("refused", "no such inventory entry")


static func _is_uuid(v: Variant) -> bool:
	var re := RegEx.create_from_string("^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$")
	return typeof(v) == TYPE_STRING and re.search(v) != null


## JSON gives every number as a float. Whole floats become int, everywhere in the value, so a loaded save and a rebuilt
## one print the same text.
static func _whole_numbers_as_int(v: Variant) -> Variant:
	if typeof(v) == TYPE_FLOAT and _is_whole(v):
		return int(v)
	if typeof(v) == TYPE_DICTIONARY:
		var out := {}
		for k in v:
			out[k] = _whole_numbers_as_int(v[k])
		return out
	if typeof(v) == TYPE_ARRAY:
		var out := []
		for x in v:
			out.append(_whole_numbers_as_int(x))
		return out
	return v


## The document as canonical text: sorted keys, no spacing. Two documents are the same save exactly when this text matches.
static func canonical(doc: Dictionary) -> String:
	return JSON.stringify(doc, "", true)


## The inventory entries one source granted in one way, in save order.
static func _entries_of(inventory: Array, source_id: Variant, via: String) -> Array:
	var out := []
	for e in inventory:
		if e["source_id"] == source_id and e["acquired_via"] == via:
			out.append(e)
	return out


## Replays the save's transactions, in order, through the real operations, with the ids the save holds, then its uniform
## attributes. -> {ok: true, doc} or a refusal that names the operation that refused.
static func _rebuild(d: Dictionary) -> Dictionary:
	var out := new_document()
	for s in CARRIED:
		out[s] = d[s].duplicate(true)
	for t in d["transactions"]:
		var r: Dictionary
		if t["kind"] == KIND_CREDIT:
			var gear := []
			var ids := []
			for e in _entries_of(d["inventory"], t["source_id"], "earned"):
				gear.append(e["gear_type"])
				ids.append(e["entry_id"])
			r = _settle(out, {"settlement_id": t["source_id"], "invoice_cents": t["amount_cents"], "earned_gear": gear, "at": t["at"]},
					{"tx_id": t["tx_id"], "entry_ids": ids})
		else:
			var bought := _entries_of(d["inventory"], t["source_id"], "bought_with_game_money")
			var item: Dictionary = bought[0] if not bought.is_empty() else {"gear_type": "", "entry_id": ""}
			r = _purchase(out, {"purchase_id": t["source_id"], "gear_type": item["gear_type"], "price_cents": t["amount_cents"],
					"at": t["at"]}, {"tx_id": t["tx_id"], "entry_id": item["entry_id"]})
		if not r["ok"]:
			return _fail("refused", "%s: replaying transaction %s was refused: %s" % [REBUILD_MISMATCH, str(t["tx_id"]), r["message"]])
		out = r["doc"]
	for e in d["inventory"]:
		if e.has("attributes"):
			var r := edit_attributes(out, e["entry_id"], e["attributes"])
			if not r["ok"]:
				return _fail("refused", "%s: replaying the attributes of %s was refused: %s" % [REBUILD_MISMATCH, e["entry_id"], r["message"]])
			out = r["doc"]
	return {"ok": true, "doc": out}


## Load validation. Returns {ok: true, doc} with whole numbers as int, or a refusal. Nothing is repaired: an unknown version
## is update_required, everything else wrong is refused. The shape checks below only make the replay safe to run and the
## message clear; whether the records belong together is decided by the replay alone.
static func validate(raw: Variant) -> Dictionary:
	if typeof(raw) != TYPE_DICTIONARY:
		return _fail("refused", "the economy save is not a document")
	var d: Dictionary = _whole_numbers_as_int(raw)
	var ver: Variant = d.get("economy_schema_version")
	if typeof(ver) != TYPE_INT:
		return _fail("refused", "the economy save has no version")
	if ver > VERSION:
		return _fail("update_required", "this save was made by a newer version of the game; update to open it")
	if ver != VERSION:
		return _fail("refused", "unknown economy save version")
	var want := ["economy_schema_version"] + STORES
	for k in d.keys():
		if not (k in want):
			return _fail("refused", "unknown field in the economy save: %s" % str(k))
	for k in want:
		if not d.has(k):
			return _fail("refused", "the economy save is missing %s" % k)
	for s in STORES:
		var is_dict: bool = s in ["tax_state", "settlements", "purchases"]
		if typeof(d[s]) != (TYPE_DICTIONARY if is_dict else TYPE_ARRAY):
			return _fail("refused", "%s has the wrong shape" % s)
	var tx_seen := {}
	for t in d["transactions"]:
		if typeof(t) != TYPE_DICTIONARY or (t as Dictionary).size() != TX_KEYS.size():
			return _fail("refused", "a transaction has the wrong fields")
		for k in TX_KEYS:
			if not (t as Dictionary).has(k):
				return _fail("refused", "a transaction has the wrong fields")
		if not (t["kind"] in [KIND_CREDIT, KIND_DEBIT]):
			return _fail("refused", "a transaction has a bad kind")
		if not _clean_text(t["source_id"]) or typeof(t["tx_id"]) != TYPE_STRING or tx_seen.has(t["tx_id"]):
			return _fail("refused", "a transaction has a bad or repeated id")
		tx_seen[t["tx_id"]] = true
	var ids_seen := {}
	for e in d["inventory"]:
		if typeof(e) != TYPE_DICTIONARY:
			return _fail("refused", "an inventory entry is not a record")
		for k in (e as Dictionary).keys():
			if not (k in ENTRY_KEYS):
				return _fail("refused", "an inventory entry has an unknown field: %s" % str(k))
		for k in ENTRY_REQUIRED:
			if not (e as Dictionary).has(k):
				return _fail("refused", "an inventory entry is missing %s" % k)
		if not (e["acquired_via"] in ACQUIRED_VIA):
			return _fail("refused", "an inventory entry was not earned or bought with game money")
		if not _is_uuid(e["entry_id"]) or ids_seen.has(e["entry_id"]):
			return _fail("refused", "an inventory entry has a bad or repeated id")
		ids_seen[e["entry_id"]] = true
		if e.has("attributes") and typeof(e["attributes"]) != TYPE_DICTIONARY:
			return _fail("refused", "an inventory entry's attributes are not a record")
	var rebuilt := _rebuild(d)
	if not rebuilt["ok"]:
		return rebuilt
	if canonical(rebuilt["doc"]) != canonical(d):
		return _fail("refused", REBUILD_MISMATCH)
	return {"ok": true, "doc": d}
