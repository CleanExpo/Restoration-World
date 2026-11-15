extends RefCounted
## Shared builders for the P3-A S3 tax suites. Not a suite. Builds documents with the tax stores filled in.
## The engine reads only the three stores it names (invoices, pay_runs, tax_state), so the fixture builds those and
## nothing else; it does not load the S1 economy save code (UNI-3393 split: S3 ships before S1).

const _Engine := preload("res://economy/tax_engine.gd")
const _Dates := preload("res://economy/tax_dates.gd")
const _Rules := preload("res://economy/tax_rules.gd")
const FAR := "9999-12-31"


## A business with an ABN from 2026-07-01 and nothing else.
static func base() -> Dictionary:
	return {"invoices": [], "pay_runs": [], "tax_state": {"abn": "12345678901", "abn_on": "2026-07-01",
			"gst_registered_on": null, "costs": [], "bas_lodgements": [], "vehicles": []}}


## The rule file as written, parsed without the engine's checks, so a damaged file makes assertions fail instead of crashing.
static func rules() -> Dictionary:
	return JSON.parse_string(FileAccess.get_file_as_string(_Rules.PATH))


static func invoice(doc: Dictionary, id: String, on: String, sub_cents: int) -> void:
	var gst := sub_cents / 10
	(doc["invoices"] as Array).append({"invoice_id": id, "issued_on": on, "subtotal_ex_gst_cents": sub_cents,
			"gst_cents": gst, "total_inc_gst_cents": sub_cents + gst})


## Pay run; super is what the rule requires unless `sup` is given. Trailing dates may be "" for none.
static func pay_run(doc: Dictionary, id: String, payday: String, earn: int, withheld: int, super_received: String = "",
		withheld_paid: String = "", settled: String = "", sup: int = -1) -> void:
	var owed := _Engine.super_for(earn, 1200)
	(doc["pay_runs"] as Array).append({"pay_run_id": id, "payday": payday, "qualifying_earnings_cents": earn,
			"withheld_cents": withheld, "super_cents": owed if sup < 0 else sup,
			"withheld_paid_on": null if withheld_paid == "" else withheld_paid,
			"super_received_on": null if super_received == "" else super_received,
			"late_charge_settled_on": null if settled == "" else settled})


static func vehicle(doc: Dictionary, id: String, until: String, ctp: bool = true, insp_ok: bool = true, ins: bool = true,
		insp_req: bool = true) -> void:
	(doc["tax_state"]["vehicles"] as Array).append({"vehicle_id": id, "registered_until": null if until == "" else until,
			"ctp": ctp, "inspection_required": insp_req, "inspection_ok": insp_ok, "insured_commercial": ins})


static func figures(doc: Dictionary, period_end: String) -> Dictionary:
	var w := _Engine._prepare(doc, _Dates.parse(FAR))
	return _Engine.bas_figures(w, _Dates.quarter_of(_Dates.parse(period_end)))


## A BAS lodgement carrying the figures computed from the document; lodged/paid may be "" for none.
static func bas(doc: Dictionary, period_end: String, lodged: String, paid: String, tweak: int = 0) -> void:
	var f := figures(doc, period_end)
	f["gst_on_sales_cents"] += tweak
	(doc["tax_state"]["bas_lodgements"] as Array).append({"period_end": period_end,
			"lodged_on": null if lodged == "" else lodged, "paid_on": null if paid == "" else paid, "figures": f})


static func status(doc: Dictionary, date: String, code: String) -> String:
	return ev(doc, date)["rules"][code]["status"]


## Like the engine, but an engine error comes back as status "engine_error" on every rule, so a test fails on an assertion.
static func ev(doc: Dictionary, date: String) -> Dictionary:
	var r := _Engine.evaluate(doc, date, rules())
	if r["ok"]:
		return r
	var out := {}
	for c in _Engine.CODES:
		out[c] = {"status": "engine_error", "due": null, "detail": str(r.get("reason"))}
	return {"ok": false, "rules": out, "failing": ["engine_error"], "charge_lines": [], "per_vehicle": {}}
