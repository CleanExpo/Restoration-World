extends RefCounted
## P3-A S3 (spec 9.3): loads the tax rule data file and checks it. A rule file that fails any check is an engine error,
## and the gate fails closed on it. Staleness (spec 9.3, engineering Migration) is a check that can fail, not a note.

const _Dates := preload("res://economy/tax_dates.gd")
const PATH := "res://economy/tax_rules.json"
const CODES := ["T1", "T2", "T3", "T4", "T5", "T6", "T7", "T8"]
const KINDS := ["law", "game_rule"]
const ACTIONS := ["hire", "buy_vehicle", "issue_invoice", "assign_vehicle"]
const PARAM_INTS := ["gst_threshold_cents", "gst_register_days", "super_business_days",
		"payg_quarterly_max_cents", "payg_monthly_due_day", "bas_due_day", "abn_digits"]


## {ok: true, rules} or {ok: false, message}.
static func load_file(path: String = PATH) -> Dictionary:
	if not FileAccess.file_exists(path):
		return {"ok": false, "message": "rule file is missing"}
	var j := JSON.new()
	if j.parse(FileAccess.get_file_as_string(path)) != OK or typeof(j.data) != TYPE_DICTIONARY:
		return {"ok": false, "message": "rule file is not a JSON object"}
	var problems := check(j.data)
	if not problems.is_empty():
		return {"ok": false, "message": "rule file: " + problems[0]}
	return {"ok": true, "rules": j.data}


## Every problem with a rule set, as text. Empty means the set is usable.
static func check(rules: Dictionary) -> Array:
	var out := []
	for k in ["rules_version", "stale_after_days", "sources", "params", "rules", "label"]:
		if not rules.has(k):
			out.append("missing %s" % k)
	if not out.is_empty():
		return out
	if typeof(rules["sources"]) != TYPE_ARRAY or typeof(rules["rules"]) != TYPE_ARRAY or typeof(rules["params"]) != TYPE_DICTIONARY:
		return ["sources, rules and params have the wrong shape"]
	for p in PARAM_INTS:
		if not rules["params"].has(p) or typeof(rules["params"][p]) not in [TYPE_INT, TYPE_FLOAT]:
			out.append("param %s is missing or not a number" % p)
	if not rules["params"].has("bas_due_by_quarter_end_month"):
		out.append("param bas_due_by_quarter_end_month is missing")
	out.append_array(_rate_table_problems(rules["params"].get("super_rate_table")))
	var seen := {}
	for r in rules["rules"]:
		if typeof(r) != TYPE_DICTIONARY:
			out.append("a rule record is not an object")
			continue
		var code: String = str(r.get("code", ""))
		if not (code in CODES) or seen.has(code):
			out.append("rule code %s is unknown or repeated" % code)
		seen[code] = true
		if not (r.get("kind") in KINDS):
			out.append("%s has kind %s, need law or game_rule" % [code, str(r.get("kind"))])
		if _Dates.parse(r.get("fetched_on")) == _Dates.BAD:
			out.append("%s has no valid fetched_on" % code)
		if typeof(r.get("blocks")) != TYPE_ARRAY:
			out.append("%s has no blocks list" % code)
		else:
			for a in r["blocks"]:
				if not (a in ACTIONS):
					out.append("%s blocks an unknown action %s" % [code, str(a)])
		if r.get("kind") == "law":
			var urls: Array = [r.get("source_url")] + (r.get("more_source_urls", []) as Array)
			if typeof(r.get("source_url")) != TYPE_STRING or (r["source_url"] as String).is_empty():
				out.append("%s is a law rule with no source_url" % code)
			for u in urls:
				if u != null and not (u in rules["sources"]):
					out.append("%s source %s is not in the Sources list" % [code, str(u)])
			# A law rule states the date it starts, or null when that date is not established. It is never left out.
			if not r.has("applies_from"):
				out.append("%s is a law rule with no applies_from (a date, or null when the start is not established)" % code)
			elif r.get("applies_from") != null and _Dates.parse(r.get("applies_from")) == _Dates.BAD:
				out.append("%s has an applies_from that is not a date or null" % code)
		elif r.get("kind") == "game_rule" and r.get("source_url") != null:
			out.append("%s is a game rule and must have a null source_url" % code)
	for c in CODES:
		if not seen.has(c):
			out.append("rule %s is missing" % c)
	return out


## Problems with params.super_rate_table: rows {from, to, rate_bp} newest first, the first open ("to" null), each row's "to" the
## day before the row above it starts, so there is no gap and no overlap.
static func _rate_table_problems(t: Variant) -> Array:
	if typeof(t) != TYPE_ARRAY or (t as Array).is_empty():
		return ["param super_rate_table is missing or empty"]
	var out := []
	var above := _Dates.BAD
	for i in range((t as Array).size()):
		var row: Variant = t[i]
		if typeof(row) != TYPE_DICTIONARY or typeof(row.get("rate_bp")) not in [TYPE_INT, TYPE_FLOAT] or int(row["rate_bp"]) < 0:
			out.append("super_rate_table row %d is not {from, to, rate_bp}" % i)
			return out
		var from := _Dates.parse(row.get("from"))
		var to: int = _Dates.BAD if row.get("to") == null else _Dates.parse(row.get("to"))
		if from == _Dates.BAD:
			out.append("super_rate_table row %d has no valid from" % i)
		elif i == 0 and row.get("to") != null:
			out.append("super_rate_table row 0 must be open (to null)")
		elif i > 0 and (to == _Dates.BAD or to + 1 != above or to < from):
			out.append("super_rate_table row %d does not end the day before row %d starts" % [i, i - 1])
		above = from
	return out


## Codes of law records whose fetched_on is more than stale_after_days before `today` ("YYYY-MM-DD").
static func stale(rules: Dictionary, today: String) -> Array:
	var t := _Dates.parse(today)
	var out := []
	for r in rules["rules"]:
		if r["kind"] == "law" and t - _Dates.parse(r["fetched_on"]) > int(rules["stale_after_days"]):
			out.append(r["code"])
	return out


## The first day (day number) the rule `code` applies, from its applies_from; _Dates.BAD when the record gives no date.
static func applies_from(rules: Dictionary, code: String) -> int:
	return _Dates.parse(record(rules, code).get("applies_from"))


static func record(rules: Dictionary, code: String) -> Dictionary:
	for r in rules["rules"]:
		if r["code"] == code:
			return r
	return {}
