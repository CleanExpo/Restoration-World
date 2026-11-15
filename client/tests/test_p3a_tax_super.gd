extends GdUnitTestSuite
## P3-A S3, AC9 (spec 9.3 T5): super must reach the fund within 7 business days of payday on a Monday-to-Friday calendar
## with no public holidays; 8 days fails, 7 passes. Also the 12.00% amount and the game calendar helpers.
## Run by tools/p3a_check.py ac9 with planted mutants.

const _F := preload("res://tests/p3a_tax_fixture.gd")
const _Engine := preload("res://economy/tax_engine.gd")
const _Dates := preload("res://economy/tax_dates.gd")


func _t5(payday: String, received: String, today: String, settled: String = "") -> String:
	var d := _F.base()
	_F.pay_run(d, "r1", payday, 500000, 0, received, "", settled)
	return _F.status(d, today, "T5")


func test_super_paid_8_business_days_after_payday_fails_and_7_passes() -> void:
	# Monday 02/11/2026: the 7th business day is Wednesday 11/11, the 8th is Thursday 12/11.
	assert_int(_Dates.weekday(_Dates.parse("2026-11-02"))).is_equal(0)
	assert_str(_t5("2026-11-02", "2026-11-11", "2026-11-30")).is_equal("pass")
	assert_str(_t5("2026-11-02", "2026-11-12", "2026-11-30")).is_equal("fail")
	assert_str(_Dates.format(_Dates.add_business_days(_Dates.parse("2026-11-02"), 7))).is_equal("2026-11-11")


func test_a_friday_payday_and_the_weekend_gap() -> void:
	# Friday 06/11/2026: 7th business day is Tuesday 17/11. Wednesday 04/11: 7th is Friday 13/11, the 8th Monday 16/11.
	assert_str(_t5("2026-11-06", "2026-11-17", "2026-11-30")).is_equal("pass")
	assert_str(_t5("2026-11-06", "2026-11-18", "2026-11-30")).is_equal("fail")
	assert_str(_t5("2026-11-04", "2026-11-13", "2026-11-30")).is_equal("pass")
	assert_str(_t5("2026-11-04", "2026-11-16", "2026-11-30")).is_equal("fail")
	assert_int(_Dates.business_days_between(_Dates.parse("2026-11-06"), _Dates.parse("2026-11-09"))).is_equal(1)


func test_super_still_unpaid_fails_only_after_the_7th_business_day() -> void:
	assert_str(_t5("2026-11-02", "", "2026-11-11")).is_equal("pass")
	assert_str(_t5("2026-11-02", "", "2026-11-12")).is_equal("fail")


func test_super_is_12_percent_of_qualifying_earnings_in_whole_cents() -> void:
	assert_int(_Engine.super_for(500000, 1200)).is_equal(60000)
	assert_int(_Engine.super_for(1255, 1200)).is_equal(151)
	assert_int(_Engine.super_for(1254, 1200)).is_equal(150)
	assert_int(_Engine.super_for(0, 1200)).is_equal(0)
	assert_bool((_F.rules()["params"] as Dictionary).has("super_rate_bp")).is_false()


## One pay run of A$5,000 on `payday` with `sup` cents of super received two days later; the T5 status on the day after.
func _rate_status(payday: String, sup: int) -> String:
	var d := _F.base()
	var paid := _Dates.format(_Dates.add_business_days(_Dates.parse(payday), 2))
	_F.pay_run(d, "r1", payday, 500000, 0, paid, "", "", sup)
	return _F.status(d, _Dates.format(_Dates.parse(payday) + 20), "T5")


## The dated rate for `day` in basis points, read straight from the table; -1 when no row covers the day.
## Paydays before 1 July 2026 are refused by the engine (kind K3), so the earlier rates are tested here, not through a pay run.
func _bp(day: String) -> int:
	var r := _Engine.super_rate(_F.rules()["params"].get("super_rate_table", []), _Dates.parse(day))
	return int(r.get("bp", -1)) if r["ok"] else -1


func test_the_rate_is_11_5_percent_on_30_june_2025_and_12_percent_on_1_july_2025() -> void:
	assert_int(_bp("2025-06-30")).is_equal(1150)
	assert_int(_Engine.super_for(500000, _bp("2025-06-30"))).is_equal(57500)
	assert_int(_bp("2025-07-01")).is_equal(1200)
	assert_int(_Engine.super_for(500000, _bp("2025-07-01"))).is_equal(60000)
	assert_int(_bp("2026-06-30")).is_equal(1200)


func test_each_dated_rate_applies_inside_its_period() -> void:
	# [day, rate in basis points]: first and last day of several periods, read from the table.
	for c in [["2002-07-01", 900], ["2013-06-30", 900], ["2013-07-01", 925], ["2014-06-30", 925], ["2014-07-01", 950],
			["2021-06-30", 950], ["2021-07-01", 1000], ["2022-07-01", 1050], ["2023-07-01", 1100], ["2024-06-30", 1100],
			["2024-07-01", 1150], ["2027-06-30", 1200], ["2027-07-01", 1200], ["2060-01-01", 1200]]:
		assert_int(_bp(c[0])).is_equal(c[1])
	# From 1 July 2026 the engine reads a pay run, so the rate is also shown through one: the exact cent passes, one less fails.
	for payday in ["2026-07-01", "2027-06-30", "2027-07-01", "2060-01-01"]:
		assert_str(_rate_status(payday, 60000)).is_equal("pass")
		assert_str(_rate_status(payday, 59999)).is_equal("fail")


func test_a_payday_before_the_first_rate_row_is_refused_with_its_code() -> void:
	assert_int(_bp("2002-06-30")).is_equal(-1)
	var d := _F.base()
	_F.pay_run(d, "r1", "2002-06-30", 500000, 0, "2002-07-02", "", "", 45000)
	var r := _Engine.evaluate(d, "2002-07-31", _F.rules())
	assert_bool(r["ok"]).is_false()
	assert_str(str(r.get("outcome", ""))).is_equal("engine_error")
	assert_str(str(r.get("reason", ""))).contains("SUPER_RATE_NO_ROW")
	var g := _Engine.gate("hire", d, "2002-07-31", _F.rules())
	assert_bool(g["allowed"]).is_false()
	assert_str(str(g.get("outcome", ""))).is_equal("engine_error")
	# a pay run dated after the game date is not read, so it cannot trigger the refusal
	assert_bool(_Engine.evaluate(d, "2001-01-01", _F.rules())["ok"]).is_true()


func test_the_rate_table_holds_the_ato_rows_newest_first() -> void:
	var t: Array = _F.rules()["params"].get("super_rate_table", [])
	assert_int(t.size()).is_equal(16)
	if t.size() == 16:
		assert_str(t[0]["from"]).is_equal("2027-07-01")
		assert_bool(t[0]["to"] == null).is_true()
		assert_int(int(t[0]["rate_bp"])).is_equal(1200)
		assert_str(t[15]["from"]).is_equal("2002-07-01")
		assert_int(int(t[15]["rate_bp"])).is_equal(900)


func test_an_underpaid_pay_run_fails_even_when_received_on_time() -> void:
	var d := _F.base()
	_F.pay_run(d, "r1", "2026-11-02", 500000, 0, "2026-11-03", "", "", 59999)
	assert_str(_F.status(d, "2026-11-30", "T5")).is_equal("fail")
	var e := _F.base()
	_F.pay_run(e, "r1", "2026-11-02", 500000, 0, "2026-11-03", "", "", 60000)
	assert_str(_F.status(e, "2026-11-30", "T5")).is_equal("pass")


func test_late_super_keeps_failing_until_its_charge_line_is_settled() -> void:
	assert_str(_t5("2026-11-02", "2026-11-12", "2026-11-30")).is_equal("fail")
	var d := _F.base()
	_F.pay_run(d, "r1", "2026-11-02", 500000, 0, "2026-11-12")
	var lines: Array = _F.ev(d, "2026-11-30")["charge_lines"]
	assert_int(lines.size()).is_equal(1)
	assert_str(lines[0]["reason"]).is_equal("late_super")
	assert_bool(lines[0]["settled"]).is_false()
	assert_bool(lines[0]["amount_cents"] == null).is_true()
	d["pay_runs"][0]["late_charge_settled_on"] = "2026-11-20"
	assert_str(_F.status(d, "2026-11-30", "T5")).is_equal("pass")
	assert_bool(_F.ev(d, "2026-11-30")["charge_lines"][0]["settled"]).is_true()
	assert_str(_F.status(d, "2026-11-15", "T5")).is_equal("fail")


func test_on_time_super_adds_no_charge_line() -> void:
	var d := _F.base()
	_F.pay_run(d, "r1", "2026-11-02", 500000, 0, "2026-11-11")
	assert_array(_F.ev(d, "2026-11-30")["charge_lines"]).is_empty()


func test_the_calendar_helpers_agree_with_godots_own_calendar() -> void:
	var n := 0
	for day in range(-800, 60000, 29):
		var unix := day * 86400
		assert_str(_Dates.format(day)).is_equal(Time.get_date_string_from_unix_time(unix))
		var godot_weekday: int = Time.get_datetime_dict_from_unix_time(unix)["weekday"]  # 0 = Sunday
		assert_int(_Dates.weekday(day)).is_equal((godot_weekday + 6) % 7)
		assert_int(_Dates.parse(_Dates.format(day))).is_equal(day)
		n += 1
	assert_int(n).is_greater(2000)
	assert_int(_Dates.parse("2026-02-29")).is_equal(_Dates.BAD)
	assert_int(_Dates.parse("2028-02-29")).is_not_equal(_Dates.BAD)
	assert_str(_Dates.format(_Dates.add_months(_Dates.parse("2027-01-31"), 1))).is_equal("2027-02-28")
	assert_str(_Dates.format(_Dates.add_months(_Dates.parse("2028-02-29"), -12))).is_equal("2027-02-28")
