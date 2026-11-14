extends GdUnitTestSuite
## P3-A S3, kind K4 "a guard that does not guard", tax side (UNI-3393).
## Review round 1 of 77dc658, B4: gate("assign_vehicle") refuses an unknown vehicle before it reads any rule's blocks list.
## Review round 2 of 1f5502c: "+1234567890" passed the 11-digit ABN check, because String.is_valid_int() accepts a sign.
## The same kind reached the date parser ("2026-+7-01"). Both now go through text_format.gd digits().
## (The store-folder half of the round 1 K4 tests belongs to the economy save, slice S1.)
## Run by tools/p3a_check.py k4t with planted mutants.

const _F := preload("res://tests/p3a_tax_fixture.gd")
const _Engine := preload("res://economy/tax_engine.gd")
const _Rules := preload("res://economy/tax_rules.gd")
const _Dates := preload("res://economy/tax_dates.gd")
const _Text := preload("res://economy/text_format.gd")
const DAY := "2026-10-29"


## The real rule file with assign_vehicle taken out of every blocks list: still a valid rule set.
func _rules_that_block_no_vehicle() -> Dictionary:
	var rs := _F.rules().duplicate(true)
	for r in rs["rules"]:
		(r["blocks"] as Array).erase("assign_vehicle")
	return rs


func test_an_unknown_vehicle_is_refused_even_when_no_rule_blocks_vehicles() -> void:
	var rs := _rules_that_block_no_vehicle()
	assert_array(_Rules.check(rs)).is_empty()
	var d := _F.base()
	_F.vehicle(d, "good", "2027-12-31")
	for ctx in [{"vehicle_id": "nope"}, {}, {"vehicle_id": ""}, {"vehicle_id": null}]:
		var g := _Engine.gate("assign_vehicle", d, DAY, rs, ctx)
		assert_bool(g["ok"]).is_false()
		assert_bool(g["allowed"]).is_false()
		assert_str(str(g.get("outcome", ""))).is_equal("refused")
		assert_str(str(g.get("message", ""))).is_equal("no such vehicle")
	var known := _Engine.gate("assign_vehicle", d, DAY, rs, {"vehicle_id": "good"})
	assert_bool(known["ok"]).is_true()
	assert_bool(known["allowed"]).is_true()


func test_a_known_vehicle_is_still_judged_by_the_real_rules() -> void:
	var d := _F.base()
	_F.vehicle(d, "lapsed", "2026-01-01")
	_F.vehicle(d, "good", "2027-12-31")
	assert_array(_Engine.gate("assign_vehicle", d, DAY, _F.rules(), {"vehicle_id": "lapsed"})["failing"]).contains_exactly(["T6"])
	assert_bool(_Engine.gate("assign_vehicle", d, DAY, _F.rules(), {"vehicle_id": "good"})["allowed"]).is_true()
	# other actions never need a vehicle id
	assert_bool(_Engine.gate("hire", d, DAY, _F.rules())["ok"]).is_true()


## T1 through the engine: only exactly 11 ASCII digits count as an ABN.
func test_the_abn_check_accepts_exactly_eleven_ascii_digits() -> void:
	var bad := ["+1234567890", "-1234567890", " 12345678901", "12345678901 ", " 1234567890", "1234567890",
			"123456789012", "1234567890a", "1_234567890", "12345 67890", "１２３４５６７８９０１", "", "0x123456789"]
	for abn in bad:
		var d := _F.base()
		d["tax_state"]["abn"] = abn
		assert_str(_F.status(d, DAY, "T1")).override_failure_message("ABN %s should fail T1" % abn).is_equal("fail")
	for abn in [12345678901, null]:
		var d := _F.base()
		d["tax_state"]["abn"] = abn
		assert_str(_F.status(d, DAY, "T1")).override_failure_message("ABN %s (not text) should fail T1" % abn).is_equal("fail")
	for abn in ["12345678901", "00000000000", "98765432109"]:
		var d := _F.base()
		d["tax_state"]["abn"] = abn
		assert_str(_F.status(d, DAY, "T1")).override_failure_message("ABN %s should pass T1" % abn).is_equal("pass")


## The date parser: a sign or a space in any part is not a date.
func test_a_date_with_a_sign_or_space_in_any_part_is_refused() -> void:
	for s in ["2026-+7-01", "2026-07-+1", "+026-07-01", "-026-07-01", "2026- 7-01", "2026-07- 1", " 026-07-01",
			"2026-07-1 ", "2026-0x-01", "２０２６-07-01"]:
		assert_int(_Dates.parse(s)).override_failure_message("%s should not parse" % s).is_equal(_Dates.BAD)
	assert_int(_Dates.parse("2026-07-01")).is_not_equal(_Dates.BAD)
	assert_str(_Dates.format(_Dates.parse("2026-07-01"))).is_equal("2026-07-01")


func test_digits_is_a_full_match() -> void:
	assert_bool(_Text.digits("0123", 4)).is_true()
	for case in [["+123", 4], ["123", 4], ["12345", 4], ["12 4", 4], ["", 0], ["1", 0], ["١٢٣٤", 4]]:
		assert_bool(_Text.digits(case[0], case[1])).override_failure_message("%s / %d" % case).is_false()
	assert_bool(_Text.digits(1234, 4)).is_false()
	assert_bool(_Text.digits(null, 4)).is_false()
