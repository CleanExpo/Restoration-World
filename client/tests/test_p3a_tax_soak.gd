extends GdUnitTestSuite
## P3-A S3, AC16 (spec 14): soak. 250 seeded businesses play 4 game years each (1,000 game years) through the real S1 economy
## code (settle, purchase, validate) and the tax engine: random jobs, invoices, gear purchases, hiring, pay runs, BAS lodgements,
## vehicles and tax dates. Asserts: each of T1 to T6 and T8 is seen failing and passing; no wallet balance goes negative; every
## blocked gate state lists at least one rule code (and the message names them); every produced document still loads.
## Run by tools/p3a_s1_check.py ac16 with planted mutants.

const _F := preload("res://tests/p3a_tax_fixture.gd")
const _Engine := preload("res://economy/tax_engine.gd")
const _State := preload("res://economy/economy_state.gd")
const _Dates := preload("res://economy/tax_dates.gd")

const BUSINESSES := 250
const MONTHS := 48
const SOAKED := ["T1", "T2", "T3", "T4", "T5", "T6", "T8"]
const ALL := ["T1", "T2", "T3", "T4", "T5", "T6", "T7", "T8"]


func _new_seen() -> Dictionary:
	var s := {}
	for c in ALL:
		s[c] = {"pass": 0, "fail": 0}
	return s


## Codes of SOAKED that were not seen both failing and passing.
func _missing(seen: Dictionary) -> Array:
	var out := []
	for c in SOAKED:
		if seen[c]["pass"] < 1 or seen[c]["fail"] < 1:
			out.append(c)
	return out


## Problem text when a gate result breaks the rule that a block lists its codes; "" when it is fine.
func _gate_problem(g: Dictionary) -> String:
	if not g["ok"]:
		return "gate error: %s" % str(g.get("reason"))
	if g["allowed"]:
		return "" if (g["failing"] as Array).is_empty() else "allowed but lists codes"
	if (g["failing"] as Array).is_empty():
		return "blocked with no rule code"
	for c in g["failing"]:
		if not (str(c) in str(g["message"])):
			return "message does not name %s" % str(c)
	return ""


func _observe(doc: Dictionary, day: int, rules: Dictionary, seen: Dictionary, problems: Array) -> Variant:
	var ev := _Engine.evaluate(doc, _Dates.format(day), rules)
	if not ev["ok"]:
		problems.append("engine error: %s" % str(ev.get("reason")))
		return null
	for c in ALL:
		seen[c][ev["rules"][c]["status"]] += 1
	return ev["rules"]["T2"]["due"]


func _check_gate(action: String, doc: Dictionary, day: int, rules: Dictionary, stats: Dictionary, problems: Array,
		ctx: Dictionary = {}) -> bool:
	var g := _Engine.gate(action, doc, _Dates.format(day), rules, ctx)
	var p := _gate_problem(g)
	if p != "":
		problems.append("%s: %s" % [action, p])
	stats["gates"] += 1
	if not g["allowed"]:
		stats["blocked"] += 1
	return g["allowed"]


func _check_wallet(doc: Dictionary, problems: Array) -> void:
	if _State.balance(doc) < 0:
		problems.append("wallet went negative: %d" % _State.balance(doc))


func _bas_for_quarter(doc: Dictionary, qe: int, diligent: bool, rng: RandomNumberGenerator, rules: Dictionary) -> void:
	var ts: Dictionary = doc["tax_state"]
	var reg: int = _Dates.parse(ts["gst_registered_on"]) if ts["gst_registered_on"] != null else _Engine.NONE
	var q := _Dates.quarter_of(qe)
	var withheld := false
	for r in doc["pay_runs"]:
		if int(r["withheld_cents"]) > 0 and _Dates.quarter_of(_Dates.parse(r["payday"])) == q:
			withheld = true
	if not ((reg != _Engine.NONE and reg <= qe) or withheld):
		return
	var due := _Engine.bas_due(q, rules["params"])
	var lodged: int = due + (rng.randi_range(-10, 0) if diligent else (rng.randi_range(45, 90) if rng.randf() < 0.1 else rng.randi_range(-3, 30)))
	var paid: int = lodged + (0 if diligent else rng.randi_range(0, 12))
	var tweak := 0 if (diligent or rng.randf() >= 0.08) else 1
	_F.bas(doc, _Dates.format(qe), _Dates.format(lodged), _Dates.format(paid), tweak)


func _pay_run(doc: Dictionary, payday: int, employees: int, diligent: bool, rng: RandomNumberGenerator, n: int) -> void:
	while not _Dates.is_business_day(payday):
		payday -= 1
	var earn := rng.randi_range(300000, 1500000) * employees
	var wh := earn / 5
	var delay := rng.randi_range(2, 7) if diligent else rng.randi_range(3, 10)
	var received := _Dates.add_business_days(payday, delay)
	var settled := ""
	if received > _Dates.add_business_days(payday, 7) and (diligent or rng.randf() < 0.5):
		settled = _Dates.format(received + rng.randi_range(1, 20))
	var wp := _Dates.format(payday + (rng.randi_range(2, 20) if diligent else rng.randi_range(2, 150)))
	_F.pay_run(doc, "r%d" % n, _Dates.format(payday), earn, wh, _Dates.format(received), wp, settled)


func _vehicles_at(doc: Dictionary, day: int, diligent: bool, rng: RandomNumberGenerator) -> void:
	for v in doc["tax_state"]["vehicles"]:
		if _Dates.parse(v["registered_until"]) < day + 30 and rng.randf() < (0.9 if diligent else 0.35):
			v["registered_until"] = _Dates.format(maxi(_Dates.parse(v["registered_until"]), day) + 365)
		if not v["inspection_ok"] and rng.randf() < 0.6:
			v["inspection_ok"] = true
		if not v["insured_commercial"] and rng.randf() < 0.3:
			v["insured_commercial"] = true


func _run_business(b: int, rules: Dictionary, seen: Dictionary, stats: Dictionary, problems: Array) -> void:
	var rng := RandomNumberGenerator.new()
	rng.seed = 90000 + b
	var diligent := rng.randf() < 0.5
	var scale := 0.3 + rng.randf() * 2.5
	var abn_month := rng.randi_range(0, 3)
	var doc := _State.new_document()
	doc["tax_state"] = {"abn": "", "abn_on": null, "gst_registered_on": null, "costs": [], "bas_lodgements": [], "vehicles": []}
	var start := _Dates.parse("2026-07-01")
	var employees := 0
	var runs := 0
	var t2_due: Variant = null
	for m in range(MONTHS):
		var mid := _Dates.add_months(start, m) + 14
		var end_day := _Dates.add_months(start, m + 1) - 1
		var ts: Dictionary = doc["tax_state"]
		if m >= abn_month and ts["abn"] == "":
			ts["abn"] = "12345678901"
			ts["abn_on"] = _Dates.format(mid)
		if ts["gst_registered_on"] == null and t2_due != null:
			if rng.randf() < (0.9 if diligent else 0.3):
				ts["gst_registered_on"] = _Dates.format(mid)
		var registered: bool = ts["gst_registered_on"] != null
		for j in range(rng.randi_range(0, 3)):
			if not _check_gate("issue_invoice", doc, mid, rules, stats, problems):
				continue
			var sub := int(rng.randi_range(200000, 4000000) * scale)
			var gst := sub / 10 if registered else 0
			var sid := "s%d_%d_%d" % [b, m, j]
			var s := _State.settle(doc, {"settlement_id": sid, "invoice_cents": sub + gst, "earned_gear": [], "at": _Dates.format(mid)})
			if not s["ok"]:
				problems.append("settle refused: %s" % str(s.get("message")))
				continue
			doc = s["doc"]
			(doc["invoices"] as Array).append({"invoice_id": sid, "issued_on": _Dates.format(mid), "subtotal_ex_gst_cents": sub,
					"gst_cents": gst, "total_inc_gst_cents": sub + gst})
			stats["settled"] += 1
			_check_wallet(doc, problems)
		if rng.randf() < 0.5:
			var p := _State.purchase(doc, {"purchase_id": "p%d_%d" % [b, m], "gear_type": "axial_air_mover",
					"price_cents": rng.randi_range(50000, 600000), "at": _Dates.format(mid)})
			if p["ok"]:
				doc = p["doc"]
				stats["bought"] += 1
			elif p["outcome"] != "insufficient_funds":
				problems.append("purchase refused for %s" % str(p["outcome"]))
			_check_wallet(doc, problems)
		if m >= 3 and rng.randf() < 0.25 and employees < 3:
			if _check_gate("hire", doc, mid, rules, stats, problems):
				employees += 1
				stats["hired"] += 1
		if rng.randf() < 0.08:
			if _check_gate("buy_vehicle", doc, mid, rules, stats, problems):
				var vid := "v%d_%d" % [b, m]
				_F.vehicle(doc, vid, _Dates.format(mid + 365), true, rng.randf() < 0.8, rng.randf() < 0.7)
		_vehicles_at(doc, mid, diligent, rng)
		if not (doc["tax_state"]["vehicles"] as Array).is_empty():
			_check_gate("assign_vehicle", doc, mid, rules, stats, problems, {"vehicle_id": doc["tax_state"]["vehicles"][0]["vehicle_id"]})
		if employees > 0:
			runs += 1
			_pay_run(doc, end_day, employees, diligent, rng, runs)
		if (m + 1) % 3 == 0:
			_bas_for_quarter(doc, end_day, diligent, rng, rules)
		t2_due = _observe(doc, end_day, rules, seen, problems)
		if (m + 1) % 12 == 0:
			var v := _State.validate(doc)
			if not v["ok"]:
				problems.append("document no longer loads: %s" % str(v.get("message")))
			stats["validated"] += 1
		stats["years"] += 1.0 / 12.0


func test_soak_1000_game_years() -> void:
	var rules := _F.rules()
	var seen := _new_seen()
	var stats := {"years": 0.0, "gates": 0, "blocked": 0, "settled": 0, "bought": 0, "hired": 0, "validated": 0}
	var problems := []
	for b in range(BUSINESSES):
		_run_business(b, rules, seen, stats, problems)
	print("SOAK years=%d gates=%d blocked=%d settled=%d bought=%d hired=%d validated=%d seen=%s" % [
			int(round(stats["years"])), stats["gates"], stats["blocked"], stats["settled"], stats["bought"], stats["hired"],
			stats["validated"], JSON.stringify(seen)])
	assert_array(problems.slice(0, 5)).is_empty()
	assert_int(int(round(stats["years"]))).is_equal(1000)
	assert_array(_missing(seen)).is_empty()
	assert_int(stats["blocked"]).is_greater(0)
	assert_int(stats["settled"]).is_greater(1000)
	assert_int(stats["bought"]).is_greater(100)


func test_the_soak_assertions_can_fail() -> void:
	assert_array(_missing(_new_seen())).contains_exactly(SOAKED)
	var only_pass := _new_seen()
	for c in SOAKED:
		only_pass[c]["pass"] = 5
	assert_array(_missing(only_pass)).contains_exactly(SOAKED)
	var both := _new_seen()
	for c in SOAKED:
		both[c] = {"pass": 1, "fail": 1}
	assert_array(_missing(both)).is_empty()
	assert_str(_gate_problem({"ok": true, "allowed": false, "failing": [], "message": "Blocked"})).is_not_empty()
	assert_str(_gate_problem({"ok": true, "allowed": false, "failing": ["T3"], "message": "Blocked by T5"})).is_not_empty()
	assert_str(_gate_problem({"ok": true, "allowed": false, "failing": ["T3"], "message": "Blocked by T3"})).is_empty()
	var d := _State.new_document()
	d["transactions"] = [{"tx_id": "x", "kind": "debit_gear_purchase", "amount_cents": 5, "source_id": "p", "at": "d"}]
	var problems := []
	_check_wallet(d, problems)
	assert_int(problems.size()).is_equal(1)
