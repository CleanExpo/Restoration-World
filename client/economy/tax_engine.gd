extends RefCounted
## P3-A S3 (spec 9.3, TR3): the tax engine. A pure function of the economy document and a game date: no clock, no file
## access except the rule file the caller may pass in. Events dated after the game date are ignored.
## Reads three stores of the economy document (S1 holds them as empty containers):
##   invoices:  [{invoice_id, issued_on, subtotal_ex_gst_cents, gst_cents, total_inc_gst_cents}]
##   pay_runs:  [{pay_run_id, payday, qualifying_earnings_cents, withheld_cents, super_cents, withheld_paid_on,
##                super_received_on, late_charge_settled_on}]   (the three trailing dates may be null)
##   tax_state: {abn, abn_on, gst_registered_on, costs: [{cost_id, incurred_on, gst_cents}],
##               bas_lodgements: [{period_end, lodged_on, paid_on, figures: {gst_on_sales_cents, gst_on_purchases_cents,
##               payg_withheld_cents}}], vehicles: [{vehicle_id, registered_until, ctp, inspection_required, inspection_ok,
##               insured_commercial}]}
## Money is whole cents. Dates are "YYYY-MM-DD".
##
## evaluate -> {ok: true, rules: {T1: {status: "pass"|"fail", due: String|null, detail: String}, ...}, failing: [codes],
##              charge_lines: [...], per_vehicle: {vehicle_id: {T6: bool, T7: bool}}}   (true = passes)
## or {ok: false, outcome: "engine_error", message, reason, rule_file_version, telemetry}.
## Dates in this file are day numbers from tax_dates.gd; NONE means "no such event yet".

const _Dates := preload("res://economy/tax_dates.gd")
const _Rules := preload("res://economy/tax_rules.gd")
const _Text := preload("res://economy/text_format.gd")
const NONE := -2147483648
const BUILD := "p3a-s3"
const CODES := ["T1", "T2", "T3", "T4", "T5", "T6", "T7", "T8"]
const SUPER_NO_ROW := "SUPER_RATE_NO_ROW"
const SUPER_BEFORE_START := "SUPER_PAYDAY_BEFORE_START"


static func _is_whole(v: Variant) -> bool:
	return typeof(v) == TYPE_INT or (typeof(v) == TYPE_FLOAT and v == floorf(v) and absf(v) < 9e15)


static func _fail(reason: String, rules: Dictionary = {}) -> Dictionary:
	var ver: Variant = rules.get("rules_version", "unknown")
	if typeof(ver) == TYPE_FLOAT:
		ver = int(ver)
	return {"ok": false, "outcome": "engine_error", "reason": reason, "rule_file_version": ver,
			"message": "rule engine error: rule file version %s" % str(ver),
			"telemetry": {"component": "tax_engine", "outcome": "engine_error", "reason": reason, "build": BUILD, "at": ""}}


## An optional event date: null is NONE, a real date later than today is NONE, anything else invalid is an error (-1 marker).
static func _evt(v: Variant, today: int) -> int:
	if v == null:
		return NONE
	var d := _Dates.parse(v)
	if d == _Dates.BAD:
		return -1 - (1 << 40)
	return d if d <= today else NONE


const BADEVT := -1 - (1 << 40)


static func _rec(arr: Variant, name: String) -> Variant:
	if typeof(arr) != TYPE_ARRAY:
		return "%s is not a list" % name
	for r in arr:
		if typeof(r) != TYPE_DICTIONARY:
			return "a record in %s is not an object" % name
	return null


## Parse and check the document once. Returns {err} or the parsed working set.
static func _prepare(doc: Dictionary, today: int) -> Dictionary:
	for k in ["invoices", "pay_runs", "tax_state"]:
		if not doc.has(k):
			return {"err": "document has no %s" % k}
	for pair in [["invoices", doc["invoices"]], ["pay_runs", doc["pay_runs"]]]:
		var e: Variant = _rec(pair[1], pair[0])
		if e != null:
			return {"err": e}
	if typeof(doc["tax_state"]) != TYPE_DICTIONARY:
		return {"err": "tax_state is not an object"}
	var ts: Dictionary = doc["tax_state"]
	var w := {"invoices": [], "runs": [], "costs": [], "bas": {}, "vehicles": [], "all_invoice_dates": []}
	for i in doc["invoices"]:
		for k in ["issued_on", "subtotal_ex_gst_cents", "gst_cents", "total_inc_gst_cents"]:
			if not i.has(k):
				return {"err": "an invoice has no %s" % k}
		var d := _Dates.parse(i["issued_on"])
		if d == _Dates.BAD or not _is_whole(i["subtotal_ex_gst_cents"]) or not _is_whole(i["gst_cents"]) \
				or not _is_whole(i["total_inc_gst_cents"]):
			return {"err": "an invoice has a bad date or amount"}
		if d <= today:
			var sub := int(i["subtotal_ex_gst_cents"])
			var g := int(i["gst_cents"])
			var tot := int(i["total_inc_gst_cents"])
			(w["invoices"] as Array).append({"d": d, "sub": sub, "gst": g, "ok": sub >= 0 and g >= 0 and sub + g == tot})
	for r in doc["pay_runs"]:
		for k in ["payday", "qualifying_earnings_cents", "withheld_cents", "super_cents"]:
			if not r.has(k):
				return {"err": "a pay run has no %s" % k}
		var d := _Dates.parse(r["payday"])
		if d == _Dates.BAD or not _is_whole(r["qualifying_earnings_cents"]) or not _is_whole(r["withheld_cents"]) \
				or not _is_whole(r["super_cents"]) or int(r["qualifying_earnings_cents"]) < 0 or int(r["withheld_cents"]) < 0:
			return {"err": "a pay run has a bad date or amount"}
		var wp := _evt(r.get("withheld_paid_on"), today)
		var sr := _evt(r.get("super_received_on"), today)
		var st := _evt(r.get("late_charge_settled_on"), today)
		if wp == BADEVT or sr == BADEVT or st == BADEVT:
			return {"err": "a pay run has a bad event date"}
		if d <= today:
			(w["runs"] as Array).append({"d": d, "earn": int(r["qualifying_earnings_cents"]), "wh": int(r["withheld_cents"]),
					"sup": int(r["super_cents"]), "wp": wp, "sr": sr, "st": st, "id": str(r.get("pay_run_id", ""))})
	for k in ["costs", "bas_lodgements", "vehicles"]:
		var e2: Variant = _rec(ts.get(k, []), k)
		if e2 != null:
			return {"err": e2}
	for c in ts.get("costs", []):
		var d := _Dates.parse(c.get("incurred_on"))
		if d == _Dates.BAD or not _is_whole(c.get("gst_cents")):
			return {"err": "a cost has a bad date or amount"}
		if d <= today:
			(w["costs"] as Array).append({"d": d, "gst": int(c["gst_cents"])})
	for b in ts.get("bas_lodgements", []):
		var pe := _Dates.parse(b.get("period_end"))
		var lo := _evt(b.get("lodged_on"), today)
		var pa := _evt(b.get("paid_on"), today)
		if pe == _Dates.BAD or lo == BADEVT or pa == BADEVT or typeof(b.get("figures")) != TYPE_DICTIONARY:
			return {"err": "a BAS lodgement is malformed"}
		for k in ["gst_on_sales_cents", "gst_on_purchases_cents", "payg_withheld_cents"]:
			if not _is_whole(b["figures"].get(k)):
				return {"err": "a BAS lodgement has a bad figure"}
		w["bas"][_Dates.quarter_of(pe)] = {"lodged": lo, "paid": pa, "fig": b["figures"]}
	for v in ts.get("vehicles", []):
		var ru := _evt(v.get("registered_until"), -1 + (1 << 40))  # a registration may run past today
		if ru == BADEVT or str(v.get("vehicle_id", "")).is_empty():
			return {"err": "a vehicle record is malformed"}
		(w["vehicles"] as Array).append({"id": str(v["vehicle_id"]), "until": ru, "ctp": v.get("ctp") == true,
				"insp_req": v.get("inspection_required", true) != false, "insp_ok": v.get("inspection_ok") == true,
				"ins": v.get("insured_commercial") == true})
	w["abn"] = ts.get("abn")
	w["abn_on"] = _evt(ts.get("abn_on"), today)
	w["reg_on"] = _evt(ts.get("gst_registered_on"), today)
	if w["abn_on"] == BADEVT or w["reg_on"] == BADEVT:
		return {"err": "tax_state has a bad date"}
	(w["invoices"] as Array).sort_custom(func(x, y): return x["d"] < y["d"])
	(w["runs"] as Array).sort_custom(func(x, y): return x["d"] < y["d"])
	return w


static func _ok(due: Variant = null, detail: String = "") -> Dictionary:
	return {"status": "pass", "due": due, "detail": detail}


static func _bad(due: Variant, detail: String) -> Dictionary:
	return {"status": "fail", "due": due, "detail": detail}


static func _ds(d: int) -> Variant:
	return null if d == NONE else _Dates.format(d)


## The general super guarantee rate in basis points on a day number, from params.super_rate_table (rows newest first, "to" null for
## the open row). {ok: true, bp}, or {ok: false, code: SUPER_RATE_NO_ROW, message} when no row covers the day. It never guesses.
static func super_rate(table: Array, day: int) -> Dictionary:
	for row in table:
		if day >= _Dates.parse(row["from"]) and (row["to"] == null or day <= _Dates.parse(row["to"])):
			return {"ok": true, "bp": int(row["rate_bp"])}
	return {"ok": false, "code": SUPER_NO_ROW, "message": "no super guarantee rate row covers %s" % _Dates.format(day)}


## Super owed on qualifying earnings: rate in basis points, rounded half up, whole cents.
static func super_for(earnings_cents: int, rate_bp: int) -> int:
	return (earnings_cents * rate_bp + 5000) / 10000


## The figures a BAS for calendar quarter `q` must repeat, computed from invoices, costs and pay runs.
static func bas_figures(w: Dictionary, q: int) -> Dictionary:
	var f := {"gst_on_sales_cents": 0, "gst_on_purchases_cents": 0, "payg_withheld_cents": 0}
	for i in w["invoices"]:
		if _Dates.quarter_of(i["d"]) == q:
			f["gst_on_sales_cents"] += i["gst"]
	for c in w["costs"]:
		if _Dates.quarter_of(c["d"]) == q:
			f["gst_on_purchases_cents"] += c["gst"]
	for r in w["runs"]:
		if _Dates.quarter_of(r["d"]) == q:
			f["payg_withheld_cents"] += r["wh"]
	return f


## Due date (day number) of the BAS for calendar quarter q.
static func bas_due(q: int, p: Dictionary) -> int:
	var end := _Dates.civil_from_days(_Dates.quarter_end(q))
	var rule: Array = p["bas_due_by_quarter_end_month"][str(end[1])]
	return _Dates.days_from_civil(int(end[0]) + int(rule[1]), int(rule[0]), int(p["bas_due_day"]))


static func _t1(w: Dictionary, p: Dictionary) -> Dictionary:
	var abn: Variant = w["abn"]
	if not _Text.digits(abn, int(p["abn_digits"])) or w["abn_on"] == NONE:
		return _bad(null, "no ABN recorded")
	for i in w["invoices"]:
		if i["d"] < w["abn_on"]:
			return _bad(null, "an invoice was issued before the ABN")
	return _ok()


static func _t2(w: Dictionary, today: int, p: Dictionary) -> Dictionary:
	var inv: Array = w["invoices"]
	var j := 0
	var sum := 0
	var reached := NONE
	for i in range(inv.size()):
		sum += inv[i]["sub"]
		var from: int = _Dates.add_months(inv[i]["d"], -12)
		while inv[j]["d"] <= from:
			sum -= inv[j]["sub"]
			j += 1
		if sum >= int(p["gst_threshold_cents"]):
			reached = inv[i]["d"]
			break
	if reached == NONE:
		return _ok(null, "below the GST threshold")
	var deadline: int = reached + int(p["gst_register_days"])
	if w["reg_on"] != NONE:
		return _ok(null, "registered for GST")
	if today > deadline:
		return _bad(_ds(deadline), "GST threshold reached %s and not registered" % _Dates.format(reached))
	return _ok(_ds(deadline), "GST threshold reached; register by the due date")


static func _first_activity(w: Dictionary) -> int:
	var first: int = NONE
	for r in w["runs"]:
		if r["wh"] > 0 and (first == NONE or r["d"] < first):
			first = r["d"]
	if w["reg_on"] != NONE and (first == NONE or w["reg_on"] < first):
		first = w["reg_on"]
	return first


static func _t3(w: Dictionary, today: int, p: Dictionary) -> Dictionary:
	var first := _first_activity(w)
	var fail_due := NONE
	var next_due := NONE
	if first != NONE:
		var q := _Dates.quarter_of(first)
		var last := _Dates.quarter_of(today) + 1
		while q <= last:
			var qe := _Dates.quarter_end(q)
			var required: bool = w["reg_on"] != NONE and w["reg_on"] <= qe
			if not required:
				for r in w["runs"]:
					if r["wh"] > 0 and _Dates.quarter_of(r["d"]) == q:
						required = true
						break
			var due := bas_due(q, p)
			if required:
				var b: Variant = w["bas"].get(q)
				var f := bas_figures(w, q)
				var owing: int = f["gst_on_sales_cents"] - f["gst_on_purchases_cents"] + f["payg_withheld_cents"]
				var met: bool = b != null and b["lodged"] != NONE and (b["paid"] != NONE or owing <= 0)
				if not met:
					if today > due:
						if fail_due == NONE:
							fail_due = due
					elif next_due == NONE and qe <= today:
						next_due = due
			q += 1
	if fail_due != NONE:
		return _bad(_ds(fail_due), "a BAS past its due date is not lodged and paid")
	return _ok(_ds(next_due), "")


static func _payg_due(w: Dictionary, k: int, p: Dictionary) -> int:
	var runs: Array = w["runs"]
	var r: Dictionary = runs[k]
	var from: int = _Dates.add_months(r["d"], -12)
	var sum := 0
	for i in range(k, -1, -1):
		if runs[i]["d"] <= from:
			break
		sum += runs[i]["wh"]
	if sum <= int(p["payg_quarterly_max_cents"]):
		return bas_due(_Dates.quarter_of(r["d"]), p)
	var c := _Dates.civil_from_days(r["d"])
	var idx: int = int(c[0]) * 12 + int(c[1])  # zero-based index of the following month
	return _Dates.days_from_civil(idx / 12, idx % 12 + 1, int(p["payg_monthly_due_day"]))


static func _t4(w: Dictionary, today: int, p: Dictionary) -> Dictionary:
	var fail_due := NONE
	var next_due := NONE
	for k in range(w["runs"].size()):
		var r: Dictionary = w["runs"][k]
		if r["wh"] <= 0 or r["wp"] != NONE:
			continue
		var due := _payg_due(w, k, p)
		if today > due:
			if fail_due == NONE or due < fail_due:
				fail_due = due
		elif next_due == NONE or due < next_due:
			next_due = due
	if fail_due != NONE:
		return _bad(_ds(fail_due), "tax withheld from wages is unpaid past its due date")
	return _ok(_ds(next_due), "")


static func _t5(w: Dictionary, today: int, p: Dictionary, charges: Array) -> Dictionary:
	var fail_due := NONE
	var next_due := NONE
	var why := ""
	for r in w["runs"]:
		var deadline: int = _Dates.add_business_days(r["d"], int(p["super_business_days"]))
		if r["sup"] < super_for(r["earn"], int(r["bp"])):
			if fail_due == NONE or deadline < fail_due:
				fail_due = deadline
			why = "super on a pay run is less than the rate requires"
			continue
		var late: bool = (r["sr"] == NONE and today > deadline) or (r["sr"] != NONE and r["sr"] > deadline)
		if late:
			var settled: bool = r["st"] != NONE and r["sr"] != NONE
			charges.append({"pay_run_id": r["id"], "reason": "late_super", "amount_cents": null, "settled": settled})
			if not settled:
				if fail_due == NONE or deadline < fail_due:
					fail_due = deadline
				why = "super was paid after the 7th business day or is still unpaid"
		elif r["sr"] == NONE and (next_due == NONE or deadline < next_due):
			next_due = deadline
	if fail_due != NONE:
		return _bad(_ds(fail_due), why)
	return _ok(_ds(next_due), "")


static func _vehicle_ok(v: Dictionary, today: int) -> bool:
	return v["until"] != NONE and v["until"] >= today and v["ctp"] and (v["insp_ok"] or not v["insp_req"])


static func _t6(w: Dictionary, today: int) -> Dictionary:
	for v in w["vehicles"]:
		if not _vehicle_ok(v, today):
			return _bad(_ds(v["until"]), "vehicle %s is not registered" % v["id"])
	return _ok()


static func _t7(w: Dictionary) -> Dictionary:
	for v in w["vehicles"]:
		if not v["ins"]:
			return _bad(null, "vehicle %s has no cover beyond CTP" % v["id"])
	return _ok()


static func _t8(w: Dictionary) -> Dictionary:
	for i in w["invoices"]:
		if not i["ok"]:
			return _bad(null, "an invoice total is not its subtotal plus GST")
	for q in w["bas"]:
		var b: Dictionary = w["bas"][q]
		if b["lodged"] == NONE:
			continue
		var f := bas_figures(w, q)
		for k in f:
			if int(b["fig"][k]) != f[k]:
				return _bad(null, "a lodged BAS does not match the invoices, costs and pay runs")
	return _ok()


static func evaluate(doc: Dictionary, game_date: String, rules: Dictionary = {}) -> Dictionary:
	var rs := rules
	if rs.is_empty():
		var l := _Rules.load_file()
		if not l["ok"]:
			return _fail(l["message"])
		rs = l["rules"]
	var problems := _Rules.check(rs)
	if not problems.is_empty():
		return _fail("rule file: " + str(problems[0]), rs)
	var today := _Dates.parse(game_date)
	if today == _Dates.BAD:
		return _fail("the game date is not a date", rs)
	var w := _prepare(doc, today)
	if w.has("err"):
		return _fail(str(w["err"]), rs)
	var p: Dictionary = rs["params"]
	var payday_from := _Rules.applies_from(rs, "T5")
	for r in w["runs"]:
		var rate := super_rate(p["super_rate_table"], r["d"])
		if not rate["ok"]:
			return _fail("T5 %s: %s" % [rate["code"], rate["message"]], rs)
		r["bp"] = rate["bp"]
		# T5 is the Payday Super rule. Before its start date a different law applied, which this engine does not model,
		# so an earlier payday is refused; the 7 business day deadline is never applied to it.
		if payday_from != _Dates.BAD and r["d"] < payday_from:
			return _fail("T5 %s: payday %s is before %s, when Payday Super starts; the earlier quarterly rule is not modelled"
					% [SUPER_BEFORE_START, _Dates.format(r["d"]), _Dates.format(payday_from)], rs)
	var charges := []
	var out := {"T1": _t1(w, p), "T2": _t2(w, today, p), "T3": _t3(w, today, p), "T4": _t4(w, today, p),
			"T5": _t5(w, today, p, charges), "T6": _t6(w, today), "T7": _t7(w), "T8": _t8(w)}
	var failing := []
	for c in CODES:
		if out[c]["status"] == "fail":
			failing.append(c)
	var pv := {}
	for v in w["vehicles"]:
		pv[v["id"]] = {"T6": _vehicle_ok(v, today), "T7": v["ins"]}
	return {"ok": true, "rules": out, "failing": failing, "charge_lines": charges, "per_vehicle": pv,
			"rule_file_version": int(rs["rules_version"])}


## action: hire | buy_vehicle | issue_invoice | assign_vehicle (ctx: {vehicle_id}). Fails closed: any error is a block.
## -> {ok: true, allowed, action, failing: [codes], message, blocked_by: [{code, name, kind, source_url, source_text, due, detail}]}
static func gate(action: String, doc: Dictionary, game_date: String, rules: Dictionary = {}, ctx: Dictionary = {}) -> Dictionary:
	var rs := rules
	if rs.is_empty():
		var l := _Rules.load_file()
		if not l["ok"]:
			return _closed(_fail(l["message"]), game_date)
		rs = l["rules"]
	if not (action in _Rules.ACTIONS):
		return {"ok": false, "allowed": false, "outcome": "refused", "failing": [], "message": "unknown action %s" % action}
	var ev := evaluate(doc, game_date, rs)
	if not ev["ok"]:
		return _closed(ev, game_date)
	# The vehicle must exist before any rule is read: this check does not depend on what the rule file blocks.
	var vid := str(ctx.get("vehicle_id", ""))
	if action == "assign_vehicle" and not (ev["per_vehicle"] as Dictionary).has(vid):
		return {"ok": false, "allowed": false, "outcome": "refused", "failing": [], "message": "no such vehicle"}
	var failing := []
	for c in CODES:
		var rec := _Rules.record(rs, c)
		if not (action in rec["blocks"]):
			continue
		if action == "assign_vehicle":
			if not ev["per_vehicle"][vid][c]:
				failing.append(c)
		elif ev["rules"][c]["status"] == "fail":
			failing.append(c)
	var by := []
	for c in failing:
		var rec := _Rules.record(rs, c)
		by.append({"code": c, "name": rec["name"], "kind": rec["kind"], "source_url": rec["source_url"],
				"source_text": rec["source_text"], "due": ev["rules"][c]["due"], "detail": ev["rules"][c]["detail"]})
	var msg: String = rs["label"]
	if not failing.is_empty():
		msg = "Blocked by %s. %s" % [", ".join(failing), rs["label"]]
	return {"ok": true, "allowed": failing.is_empty(), "action": action, "failing": failing, "message": msg, "blocked_by": by}


static func _closed(err: Dictionary, game_date: String) -> Dictionary:
	var t: Dictionary = (err["telemetry"] as Dictionary).duplicate()
	t["at"] = game_date
	return {"ok": false, "allowed": false, "outcome": "engine_error", "failing": [], "message": err["message"],
			"reason": err["reason"], "rule_file_version": err["rule_file_version"], "telemetry": t}
