extends GdUnitTestSuite
## P3-A fix round, kind K3 "a law rule applied outside its dates" (review round 1, finding B3; Phill's ruling of 14/11/2026).
## Every law record states when it starts (a date, or null for "not established"). T5, Payday Super, starts 1 July 2026:
## a payday before that day is refused with SUPER_PAYDAY_BEFORE_START, never judged by the 7 business day rule.
## Run by tools/p3a_check.py k3 with planted mutants.

const _F := preload("res://tests/p3a_tax_fixture.gd")
const _Engine := preload("res://economy/tax_engine.gd")
const _Rules := preload("res://economy/tax_rules.gd")
const _Dates := preload("res://economy/tax_dates.gd")
const CODE := "SUPER_PAYDAY_BEFORE_START"


## One pay run of A$5,000 with `sup` cents of super, received on `received`.
func _doc(payday: String, received: String, sup: int = 60000) -> Dictionary:
	var d := _F.base()
	_F.pay_run(d, "r1", payday, 500000, 0, received, "", "", sup)
	return d


func _assert_refused(doc: Dictionary, today: String) -> void:
	var r := _Engine.evaluate(doc, today, _F.rules())
	assert_bool(r["ok"]).is_false()
	assert_str(str(r.get("outcome", ""))).is_equal("engine_error")
	assert_str(str(r.get("reason", ""))).contains(CODE)
	assert_bool(r.has("rules")).is_false()
	for action in ["hire", "buy_vehicle", "issue_invoice"]:
		var g := _Engine.gate(action, doc, today, _F.rules())
		assert_bool(g["allowed"]).is_false()
		assert_str(str(g.get("outcome", ""))).is_equal("engine_error")
		assert_str(str(g.get("reason", ""))).contains(CODE)


func test_every_law_record_states_when_it_starts() -> void:
	var law := 0
	for r in _F.rules()["rules"]:
		if r.get("kind") != "law":
			continue
		law += 1
		assert_bool(r.has("applies_from")).is_true()
		var v: Variant = r.get("applies_from")
		assert_bool(v == null or _Dates.parse(v) != _Dates.BAD).is_true()
	assert_int(law).is_equal(6)
	assert_str(str(_Rules.record(_F.rules(), "T5").get("applies_from"))).is_equal("2026-07-01")
	assert_int(_Rules.applies_from(_F.rules(), "T5")).is_equal(_Dates.parse("2026-07-01"))
	# null means "the start date is not established": no date is invented for it
	assert_int(_Rules.applies_from(_F.rules(), "T1")).is_equal(_Dates.BAD)


func test_the_rule_check_flags_a_law_record_with_no_start_field() -> void:
	assert_array(_Rules.check(_F.rules())).is_empty()
	for code in ["T1", "T5", "T6"]:
		var rs := _F.rules().duplicate(true)
		(_Rules.record(rs, code) as Dictionary).erase("applies_from")
		assert_str(str(_Rules.check(rs))).contains("%s is a law rule with no applies_from" % code)
		# a rule file with the field missing is an engine error, so the gate fails closed
		var g := _Engine.gate("hire", _F.base(), "2026-10-29", rs)
		assert_bool(g["allowed"]).is_false()
		assert_str(str(g.get("outcome", ""))).is_equal("engine_error")


func test_the_rule_check_flags_a_start_that_is_not_a_date_or_null() -> void:
	for bad in ["soon", "2026-13-01", "", 20260701, true]:
		var rs := _F.rules().duplicate(true)
		_Rules.record(rs, "T5")["applies_from"] = bad
		assert_str(str(_Rules.check(rs))).contains("T5 has an applies_from that is not a date or null")
	var open := _F.rules().duplicate(true)
	_Rules.record(open, "T2")["applies_from"] = "2000-07-01"
	assert_array(_Rules.check(open)).is_empty()
	# a game rule is not law and needs no start field
	assert_bool((_Rules.record(_F.rules(), "T7") as Dictionary).has("applies_from")).is_false()


func test_a_payday_of_30_june_2026_is_refused_with_its_code() -> void:
	_assert_refused(_doc("2026-06-30", "2026-07-02"), "2026-07-31")
	# refused even when the super was never paid: the 7 business day rule is not applied to it at all
	_assert_refused(_doc("2026-06-30", ""), "2026-12-31")


func test_a_payday_of_1_july_2026_is_judged_by_the_7_business_day_rule() -> void:
	# Wednesday 01/07/2026: the 7th business day is Friday 10/07, the 8th is Monday 13/07.
	assert_int(_Dates.weekday(_Dates.parse("2026-07-01"))).is_equal(2)
	var on_time := _doc("2026-07-01", "2026-07-10")
	assert_bool(_Engine.evaluate(on_time, "2026-07-31", _F.rules())["ok"]).is_true()
	assert_str(_F.status(on_time, "2026-07-31", "T5")).is_equal("pass")
	assert_str(_F.status(_doc("2026-07-01", "2026-07-13"), "2026-07-31", "T5")).is_equal("fail")
	assert_bool(_Engine.gate("hire", on_time, "2026-07-31", _F.rules())["ok"]).is_true()


func test_the_reviewers_case_is_refused_not_called_late() -> void:
	# Payday 3 March 2025, super paid 28 March 2025: lawful under the quarterly rule of that time. The engine does not
	# model that rule, so it refuses the pay run; it never reports it as late.
	var d := _doc("2025-03-03", "2025-03-28", 57500)
	_assert_refused(d, "2025-04-30")
	_assert_refused(d, "2026-11-14")
	assert_array(_F.ev(d, "2025-04-30")["charge_lines"]).is_empty()
	assert_str(_F.status(d, "2025-04-30", "T5")).is_equal("engine_error")


func test_a_pay_run_dated_after_the_game_date_is_not_read() -> void:
	var d := _doc("2026-06-30", "2026-07-02")
	assert_bool(_Engine.evaluate(d, "2026-06-29", _F.rules())["ok"]).is_true()
	assert_bool(_Engine.evaluate(d, "2026-06-30", _F.rules())["ok"]).is_false()


func test_one_early_pay_run_among_good_ones_still_refuses() -> void:
	var d := _doc("2026-08-14", "2026-08-20")
	_F.pay_run(d, "r0", "2026-06-26", 500000, 0, "2026-07-01")
	_assert_refused(d, "2026-09-30")
