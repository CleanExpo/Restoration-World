extends GdUnitTestSuite
## P3-A S3, AC7 (spec 9.3): the rule data file, its staleness check, and a pass test and a fail test on a fake game clock for
## each of T1 to T6 and T8 (T7 too). Run by tools/p3a_check.py ac7 with planted mutants.

const _F := preload("res://tests/p3a_tax_fixture.gd")
const _Engine := preload("res://economy/tax_engine.gd")
const _Rules := preload("res://economy/tax_rules.gd")
const _Dates := preload("res://economy/tax_dates.gd")


func test_the_rule_file_loads_and_passes_its_own_checks() -> void:
	var rs := _F.rules()
	assert_bool(_Rules.load_file()["ok"]).is_true()
	assert_array(_Rules.check(rs)).is_empty()
	var codes := []
	for r in rs["rules"]:
		codes.append(r["code"])
	assert_array(codes).contains_exactly(["T1", "T2", "T3", "T4", "T5", "T6", "T7", "T8"])
	assert_str(rs["label"]).is_equal("Training rule. Not tax advice.")


func test_every_law_record_has_a_listed_source_and_a_fresh_fetch_date() -> void:
	var rs := _F.rules()
	var today := Time.get_date_string_from_system()
	assert_array(_Rules.stale(rs, today)).is_empty()
	for r in rs["rules"]:
		if r["kind"] == "law":
			assert_str(str(r["source_url"])).is_not_empty()
			assert_bool(r["source_url"] in rs["sources"]).is_true()
			assert_int(_Dates.parse(r["fetched_on"])).is_not_equal(_Dates.BAD)
	assert_int(rs["rules"].filter(func(r): return r["kind"] == "law").size()).is_equal(6)


func test_t7_is_a_game_rule_with_no_source() -> void:
	var t7 := _Rules.record(_F.rules(), "T7")
	assert_str(t7["kind"]).is_equal("game_rule")
	assert_bool(t7["source_url"] == null).is_true()


func test_a_record_older_than_120_days_is_flagged_on_a_fake_clock() -> void:
	var rs := _F.rules()
	var fetched := _Dates.parse("2026-10-23")
	assert_array(_Rules.stale(rs, _Dates.format(fetched + 120))).is_empty()
	var late := _Rules.stale(rs, _Dates.format(fetched + 121))
	assert_array(late).contains_exactly(["T1", "T2", "T3", "T4", "T5", "T6"])


func test_the_rule_check_can_fail() -> void:
	var a := _F.rules().duplicate(true)
	a["rules"][0]["source_url"] = ""
	assert_bool(_Rules.check(a).is_empty()).is_false()
	var b := _F.rules().duplicate(true)
	b["rules"][1]["source_url"] = "https://example.invalid/not-listed"
	assert_bool(_Rules.check(b).is_empty()).is_false()
	var c := _F.rules().duplicate(true)
	c["rules"][6]["source_url"] = "https://www.nsw.gov.au/driving-boating-and-transport/vehicle-registration"
	assert_bool(_Rules.check(c).is_empty()).is_false()
	var d := _F.rules().duplicate(true)
	d["rules"][2]["fetched_on"] = "not a date"
	assert_bool(_Rules.check(d).is_empty()).is_false()


func test_the_rule_check_flags_a_super_rate_table_with_a_gap_or_a_missing_table() -> void:
	var a := _F.rules().duplicate(true)
	var rows: Array = a["params"].get("super_rate_table", [])
	assert_int(rows.size()).is_equal(16)
	if rows.size() == 16:
		rows[2]["from"] = "2025-07-02"
		assert_bool(_Rules.check(a).is_empty()).is_false()
		var c := _F.rules().duplicate(true)
		c["params"]["super_rate_table"][0]["to"] = "2030-06-30"
		assert_bool(_Rules.check(c).is_empty()).is_false()
	var b := _F.rules().duplicate(true)
	b["params"].erase("super_rate_table")
	assert_bool(_Rules.check(b).is_empty()).is_false()


func test_t1_needs_an_abn_before_invoicing() -> void:
	var d := _F.base()
	assert_str(_F.status(d, "2026-10-23", "T1")).is_equal("pass")
	d["tax_state"]["abn"] = ""
	assert_str(_F.status(d, "2026-10-23", "T1")).is_equal("fail")
	var e := _F.base()
	_F.invoice(e, "i1", "2026-06-30", 100000)
	assert_str(_F.status(e, "2026-10-23", "T1")).is_equal("fail")


func test_t2_gst_registration_boundary_at_75000_dollars_and_21_days() -> void:
	var d := _F.base()
	for k in range(4):
		_F.invoice(d, "i%d" % k, ["2026-07-10", "2026-08-10", "2026-09-10", "2026-10-10"][k], 1500000)
	_F.invoice(d, "i4", "2026-11-10", 1499999)
	assert_str(_F.status(d, "2027-06-01", "T2")).is_equal("pass")
	var e := _F.base()
	for k in range(4):
		_F.invoice(e, "i%d" % k, ["2026-07-10", "2026-08-10", "2026-09-10", "2026-10-10"][k], 1500000)
	_F.invoice(e, "i4", "2026-11-10", 1500000)
	assert_str(_F.status(e, "2026-12-01", "T2")).is_equal("pass")
	assert_str(_F.status(e, "2026-12-02", "T2")).is_equal("fail")
	assert_str(_F.ev(e, "2026-12-01")["rules"]["T2"]["due"]).is_equal("2026-12-01")
	e["tax_state"]["gst_registered_on"] = "2026-12-03"
	assert_str(_F.status(e, "2026-12-02", "T2")).is_equal("fail")
	assert_str(_F.status(e, "2026-12-05", "T2")).is_equal("pass")
	var f := _F.base()
	for k in range(5):
		_F.invoice(f, "i%d" % k, ["2024-01-10", "2024-08-10", "2025-03-10", "2025-10-10", "2026-05-10"][k], 1500000)
	assert_str(_F.status(f, "2026-12-31", "T2")).is_equal("pass")


func test_t3_bas_due_dates_and_lodged_and_paid() -> void:
	var rs := _F.rules()
	var p: Dictionary = rs["params"]
	var want := {"2026-09-30": "2026-10-28", "2026-12-31": "2027-02-28", "2027-03-31": "2027-04-28", "2027-06-30": "2027-07-28"}
	for end in want:
		assert_str(_Dates.format(_Engine.bas_due(_Dates.quarter_of(_Dates.parse(end)), p))).is_equal(want[end])
	var d := _F.base()
	d["tax_state"]["gst_registered_on"] = "2026-07-01"
	_F.invoice(d, "i1", "2026-08-10", 1000000)
	assert_str(_F.status(d, "2026-10-28", "T3")).is_equal("pass")
	assert_str(_F.status(d, "2026-10-29", "T3")).is_equal("fail")
	_F.bas(d, "2026-09-30", "2026-10-20", "")
	assert_str(_F.status(d, "2026-10-29", "T3")).is_equal("fail")
	d["tax_state"]["bas_lodgements"][0]["paid_on"] = "2026-10-25"
	assert_str(_F.status(d, "2026-10-29", "T3")).is_equal("pass")


func test_t4_withheld_tax_quarterly_and_monthly_cycles() -> void:
	var q := _F.base()
	_F.pay_run(q, "r1", "2026-08-14", 500000, 100000, "2026-08-21")
	assert_str(_F.status(q, "2026-10-28", "T4")).is_equal("pass")
	assert_str(_F.status(q, "2026-10-29", "T4")).is_equal("fail")
	q["pay_runs"][0]["withheld_paid_on"] = "2026-10-29"
	assert_str(_F.status(q, "2026-10-29", "T4")).is_equal("pass")
	var m := _F.base()
	_F.pay_run(m, "r1", "2026-08-14", 9000000, 3000000, "2026-08-21")
	assert_str(_F.status(m, "2026-09-21", "T4")).is_equal("pass")
	assert_str(_F.status(m, "2026-09-22", "T4")).is_equal("fail")


func test_t5_super_on_time_and_late() -> void:
	var d := _F.base()
	_F.pay_run(d, "r1", "2026-11-02", 500000, 0, "2026-11-11")
	assert_str(_F.status(d, "2026-11-30", "T5")).is_equal("pass")
	d["pay_runs"][0]["super_received_on"] = "2026-11-12"
	assert_str(_F.status(d, "2026-11-30", "T5")).is_equal("fail")
	var u := _F.base()
	_F.pay_run(u, "r1", "2026-11-02", 500000, 0, "", "", "", 1)
	assert_str(_F.status(u, "2026-11-03", "T5")).is_equal("fail")


func test_t6_vehicle_registration_ctp_and_inspection() -> void:
	var d := _F.base()
	_F.vehicle(d, "v1", "2026-12-31")
	assert_str(_F.status(d, "2026-12-31", "T6")).is_equal("pass")
	assert_str(_F.status(d, "2027-01-01", "T6")).is_equal("fail")
	var e := _F.base()
	_F.vehicle(e, "v1", "2027-12-31", false)
	assert_str(_F.status(e, "2026-12-31", "T6")).is_equal("fail")
	var f := _F.base()
	_F.vehicle(f, "v1", "2027-12-31", true, false)
	assert_str(_F.status(f, "2026-12-31", "T6")).is_equal("fail")
	var g := _F.base()
	_F.vehicle(g, "v1", "2027-12-31", true, false, true, false)
	assert_str(_F.status(g, "2026-12-31", "T6")).is_equal("pass")
	var h := _F.base()
	_F.vehicle(h, "v1", "")
	assert_str(_F.status(h, "2026-12-31", "T6")).is_equal("fail")


func test_t7_is_a_game_rule_about_cover_beyond_ctp() -> void:
	var d := _F.base()
	_F.vehicle(d, "v1", "2027-12-31", true, true, true)
	assert_str(_F.status(d, "2026-12-31", "T7")).is_equal("pass")
	var e := _F.base()
	_F.vehicle(e, "v1", "2027-12-31", true, true, false)
	assert_str(_F.status(e, "2026-12-31", "T7")).is_equal("fail")


func test_t8_the_books_match_the_tablet() -> void:
	var d := _F.base()
	d["tax_state"]["gst_registered_on"] = "2026-07-01"
	_F.invoice(d, "i1", "2026-08-10", 1000000)
	_F.bas(d, "2026-09-30", "2026-10-20", "2026-10-25")
	assert_str(_F.status(d, "2026-10-29", "T8")).is_equal("pass")
	d["tax_state"]["bas_lodgements"][0]["figures"]["gst_on_sales_cents"] += 1
	assert_str(_F.status(d, "2026-10-29", "T8")).is_equal("fail")
	var e := _F.base()
	_F.invoice(e, "i1", "2026-08-10", 1000000)
	e["invoices"][0]["total_inc_gst_cents"] += 1
	assert_str(_F.status(e, "2026-10-29", "T8")).is_equal("fail")


func test_events_after_the_game_date_are_ignored() -> void:
	var d := _F.base()
	_F.invoice(d, "i1", "2027-01-10", 99999999)
	assert_str(_F.status(d, "2026-12-01", "T2")).is_equal("pass")
	assert_int(_F.ev(d, "2026-12-01")["failing"].size()).is_equal(0)
