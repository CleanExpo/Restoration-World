extends GdUnitTestSuite
## P3-A S3, AC8 (spec 9.3, M2): a blocked hire or vehicle purchase names the failing rule codes; paying clears the block;
## an engine or rule-file error fails closed with "rule engine error". Run by tools/p3a_check.py ac8 with planted mutants.

const _F := preload("res://tests/p3a_tax_fixture.gd")
const _Engine := preload("res://economy/tax_engine.gd")

const DAY := "2026-10-29"


## Registered for GST, one invoice, no BAS lodged, one pay run whose super was never paid: T3 and T5 fail.
func _t3_t5_business() -> Dictionary:
	var d := _F.base()
	d["tax_state"]["gst_registered_on"] = "2026-07-01"
	_F.invoice(d, "i1", "2026-08-10", 1000000)
	_F.pay_run(d, "r1", "2026-08-14", 500000, 0)
	return d


func test_a_clean_business_may_hire_and_buy_a_vehicle() -> void:
	for action in ["hire", "buy_vehicle"]:
		var g := _Engine.gate(action, _F.base(), DAY, _F.rules())
		assert_bool(g["ok"]).is_true()
		assert_bool(g["allowed"]).is_true()
		assert_array(g["failing"]).is_empty()
		assert_str(g["message"]).is_equal("Training rule. Not tax advice.")


func test_a_blocked_hire_names_the_failing_rule_codes() -> void:
	var g := _Engine.gate("hire", _t3_t5_business(), DAY, _F.rules())
	assert_bool(g["allowed"]).is_false()
	assert_array(g["failing"]).contains_exactly(["T3", "T5"])
	assert_str(g["message"]).contains("T3, T5")
	assert_str(g["message"]).contains("Training rule. Not tax advice.")
	assert_int(g["blocked_by"].size()).is_equal(2)
	if g["blocked_by"].size() < 2:
		return
	var t3: Dictionary = g["blocked_by"][0]
	assert_str(t3["code"]).is_equal("T3")
	assert_str(t3["due"]).is_equal("2026-10-28")
	assert_str(t3["source_text"]).contains("28 October")
	assert_str(t3["source_url"]).contains("ato.gov.au")


func test_a_blocked_vehicle_purchase_names_the_failing_rule_codes() -> void:
	var g := _Engine.gate("buy_vehicle", _t3_t5_business(), DAY, _F.rules())
	assert_bool(g["allowed"]).is_false()
	assert_array(g["failing"]).contains_exactly(["T3", "T5"])
	assert_str(g["message"]).contains("T3, T5")


func test_each_of_t2_t3_t4_t5_alone_blocks_hiring_and_vehicle_purchase() -> void:
	var docs := {}
	var t2 := _F.base()
	for k in range(5):
		_F.invoice(t2, "i%d" % k, ["2026-07-10", "2026-08-10", "2026-09-10", "2026-10-10", "2026-11-10"][k], 1500000)
	docs["T2"] = [t2, "2026-12-02"]
	var t3 := _F.base()
	t3["tax_state"]["gst_registered_on"] = "2026-07-01"
	_F.invoice(t3, "i1", "2026-08-10", 1000000)
	docs["T3"] = [t3, DAY]
	var t4 := _F.base()
	_F.pay_run(t4, "r1", "2026-08-14", 500000, 100000, "2026-08-21")
	_F.bas(t4, "2026-09-30", "2026-10-20", "2026-10-20")  # the BAS is settled, the withheld tax itself is not
	docs["T4"] = [t4, DAY]
	var t5 := _F.base()
	_F.pay_run(t5, "r1", "2026-11-02", 500000, 0, "2026-11-12")
	docs["T5"] = [t5, "2026-11-30"]
	for code in docs:
		for action in ["hire", "buy_vehicle"]:
			var g := _Engine.gate(action, docs[code][0], docs[code][1], _F.rules())
			assert_bool(g["allowed"]).is_false()
			assert_array(g["failing"]).contains_exactly([code])


func test_t1_t6_t7_t8_do_not_block_hiring() -> void:
	var d := _F.base()
	d["tax_state"]["abn"] = ""
	_F.vehicle(d, "v1", "", false, false, false)
	_F.invoice(d, "i1", "2026-08-10", 1000000)
	d["invoices"][0]["total_inc_gst_cents"] += 1
	var ev := _F.ev(d, DAY)
	assert_array(ev["failing"]).contains_exactly(["T1", "T6", "T7", "T8"])
	for action in ["hire", "buy_vehicle"]:
		assert_bool(_Engine.gate(action, d, DAY, _F.rules())["allowed"]).is_true()


func test_invoicing_is_gated_by_t1_and_job_vehicles_by_t6_and_t7() -> void:
	var d := _F.base()
	d["tax_state"]["abn"] = ""
	var g := _Engine.gate("issue_invoice", d, DAY, _F.rules())
	assert_array(g["failing"]).contains_exactly(["T1"])
	assert_str(g["message"]).contains("T1")
	var v := _F.base()
	_F.vehicle(v, "lapsed", "2026-01-01")
	_F.vehicle(v, "uninsured", "2027-12-31", true, true, false)
	_F.vehicle(v, "good", "2027-12-31")
	assert_array(_Engine.gate("assign_vehicle", v, DAY, _F.rules(), {"vehicle_id": "lapsed"})["failing"]).contains_exactly(["T6"])
	assert_array(_Engine.gate("assign_vehicle", v, DAY, _F.rules(), {"vehicle_id": "uninsured"})["failing"]).contains_exactly(["T7"])
	assert_bool(_Engine.gate("assign_vehicle", v, DAY, _F.rules(), {"vehicle_id": "good"})["allowed"]).is_true()
	var none := _Engine.gate("assign_vehicle", v, DAY, _F.rules(), {"vehicle_id": "nope"})
	assert_bool(none["allowed"]).is_false()
	assert_bool(none["ok"]).is_false()


func test_paying_the_debt_clears_the_block_on_the_next_evaluation() -> void:
	var d := _t3_t5_business()
	assert_bool(_Engine.gate("hire", d, DAY, _F.rules())["allowed"]).is_false()
	_F.bas(d, "2026-09-30", "2026-10-29", "2026-10-29")
	assert_array(_Engine.gate("hire", d, DAY, _F.rules())["failing"]).contains_exactly(["T5"])
	d["pay_runs"][0]["super_received_on"] = "2026-10-29"
	d["pay_runs"][0]["late_charge_settled_on"] = "2026-10-29"
	var g := _Engine.gate("hire", d, DAY, _F.rules())
	assert_bool(g["allowed"]).is_true()


func test_an_input_error_fails_closed_with_a_telemetry_record() -> void:
	var bad := _F.base()
	bad["invoices"] = "not a list"
	for action in ["hire", "buy_vehicle", "issue_invoice"]:
		var g := _Engine.gate(action, bad, DAY, _F.rules())
		assert_bool(g["ok"]).is_false()
		assert_bool(g["allowed"]).is_false()
		assert_str(g["outcome"]).is_equal("engine_error")
		assert_str(g["message"]).is_equal("rule engine error: rule file version 1")
		assert_int(g["rule_file_version"]).is_equal(1)
		var t: Dictionary = g["telemetry"]
		assert_array(t.keys()).contains_exactly_in_any_order(["component", "outcome", "reason", "build", "at"])
		assert_str(t["component"]).is_equal("tax_engine")
		assert_str(t["outcome"]).is_equal("engine_error")
		assert_str(t["reason"]).is_not_empty()
		assert_str(t["at"]).is_equal(DAY)
	var no_date := _Engine.gate("hire", _F.base(), "not-a-date", _F.rules())
	assert_bool(no_date["allowed"]).is_false()
	assert_str(no_date["message"]).starts_with("rule engine error")


func test_a_broken_rule_file_fails_closed_and_names_its_version() -> void:
	var rs := _F.rules().duplicate(true)
	rs["rules"][2]["kind"] = "guess"
	rs["rules_version"] = 7
	for action in ["hire", "buy_vehicle"]:
		var g := _Engine.gate(action, _F.base(), DAY, rs)
		assert_bool(g["allowed"]).is_false()
		assert_str(g["outcome"]).is_equal("engine_error")
		assert_str(g["message"]).is_equal("rule engine error: rule file version 7")
		assert_str(g["telemetry"]["reason"]).contains("T3")
	var short := _F.rules().duplicate(true)
	short["rules"].pop_back()
	assert_bool(_Engine.gate("hire", _F.base(), DAY, short)["allowed"]).is_false()
