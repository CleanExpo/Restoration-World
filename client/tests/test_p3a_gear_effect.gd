extends GdUnitTestSuite
## P3-A S2, AC1b (spec section 13 gear effect). Property tests over the resolver plus dry_step, the six-rig golden table from
## the spec 9.2 table, and the airflow boundaries 5 and 0.2. Ground: drying.ts:57 rate = kc x airflow x dP, so the result is
## monotone in airflow (and the falling regime exp(-kf x airflow x t) too).

const _Gear := preload("res://economy/gear_resolver.gd")

const TIER_ORDER := ["conventional", "lgr", "high_lgr", "desiccant"]
const MATERIALS := ["timber", "plasterboard"]
const MC_START := {"timber": 60.0, "plasterboard": 30.0}
const AIR_TCS := [10.0, 20.0, 25.0, 30.0]
const SLACK := 1e-9


## Moisture content after 24 h for one material in a room with the given rig; -1 when the job did not run.
func _mc24(rig: Dictionary, room: Dictionary, material: String) -> float:
	var res := _Gear.run_job(rig, room, [{"material": material, "mcPct": MC_START[material]}], 24.0)
	if not res.get("ok", false):
		return -1.0
	return res["results"][0]["mcPct"]


func _pro(n: int, tier: Array = [], heat: float = 0.0, sealed: bool = false) -> Dictionary:
	return {"movers": {"pro": n}, "sealed": sealed, "dehumidifiers": tier, "heat": heat}


func test_one_more_mover_never_raises_moisture_after_24h() -> void:
	var bad := []
	var checked := 0
	for kind in ["axial", "centrifugal", "pro"]:
		for tc in AIR_TCS:
			for tier in [[], ["conventional"], ["desiccant"]]:
				for sealed in [false, true]:
					for heat in [0.0, 6.0]:
						for material in MATERIALS:
							var room := {"airTC": tc, "weather_airRh": 0.5}
							var prev := -2.0
							for n in range(0, 14):
								var rig := {"movers": {kind: n}, "sealed": sealed, "dehumidifiers": tier, "heat": heat}
								var mc := _mc24(rig, room, material)
								checked += 1
								if mc < 0.0:
									bad.append("%s x%d at %s C did not run" % [kind, n, tc])
									break
								if prev > -1.0 and mc > prev + SLACK:
									bad.append("%s x%d raised MC %s -> %s (%s, %s C, tier %s, sealed %s, heat %s)" % [kind, n, prev, mc, material, tc, str(tier), sealed, heat])
								prev = mc
	print("p3a mover monotone: %d runs" % checked)
	assert_array(bad).is_empty()
	assert_int(checked).is_greater(1000)


## Checked at weathers 0.3, 0.5 and 0.9. None placed is the weather, then each tier from wettest to driest. The applied airRh
## never exceeds the weather (G2 round 2: a dehumidifier never makes the room wetter than the weather).
func test_a_lower_airrh_tier_never_raises_moisture_after_24h() -> void:
	var bad := []
	var checked := 0
	for weather in [0.3, 0.5, 0.9]:
		for tc in AIR_TCS:
			for movers in [0, 2, 6]:
				for heat in [0.0, 3.0, 10.0]:
					for material in MATERIALS:
						var room := {"airTC": tc, "weather_airRh": weather}
						var prev := -2.0
						for tier in [[], ["conventional"], ["lgr"], ["high_lgr"], ["desiccant"]]:
							var applied: Dictionary = _Gear.resolve(_pro(movers, tier, heat), room, MATERIALS).get("conditions_applied", {})
							if applied.is_empty() or applied["airRh"] > weather:
								bad.append("tier %s at weather %s: applied airRh %s" % [str(tier), weather, applied.get("airRh")])
							var mc := _mc24(_pro(movers, tier, heat), room, material)
							checked += 1
							if mc < 0.0:
								bad.append("tier %s at %s C weather %s did not run" % [str(tier), tc, weather])
								break
							if prev > -1.0 and mc > prev + SLACK:
								bad.append("tier %s raised MC %s -> %s (%s, %s C, weather %s, %d movers, heat %s)" % [str(tier), prev, mc, material, tc, weather, movers, heat])
							prev = mc
	print("p3a tier monotone: %d runs" % checked)
	assert_array(bad).is_empty()
	assert_int(checked).is_greater(300)


## Metamorphic: a weather at or below every tier placed resolves to the same conditions as the rig without its dehumidifiers.
func test_weather_at_or_below_every_tier_placed_changes_nothing() -> void:
	var bad := []
	var checked := 0
	for weather in [0.15, 0.2, 0.25, 0.3, 0.35, 0.45, 0.5, 0.65]:
		for mask in range(1, 16):
			var placed := []
			var lowest := INF
			for i in range(4):
				if mask & (1 << i):
					placed.append(TIER_ORDER[i])
					lowest = minf(lowest, _Gear.DEHUMIDIFIER_AIR_RH[TIER_ORDER[i]])
			if weather > lowest:
				continue
			for tc in AIR_TCS:
				for heat in [0.0, 6.0, 10.0]:
					var room := {"airTC": tc, "weather_airRh": weather}
					var with := _Gear.resolve(_pro(2, placed, heat), room, MATERIALS)
					var without := _Gear.resolve(_pro(2, [], heat), room, MATERIALS)
					checked += 1
					if with["ok"] != without["ok"] or with["conditions_requested"] != without["conditions_requested"] \
							or with.get("conditions_applied") != without.get("conditions_applied"):
						bad.append("weather %s with %s at %s C heat %s differs from the rig without dehumidifiers" % [weather, str(placed), tc, heat])
	print("p3a weather-cap metamorphic: %d comparisons" % checked)
	assert_array(bad).is_empty()
	assert_int(checked).is_greater(100)


## airRh_source names what set airRh: "weather" or the tier id. It sits beside conditions_requested, never inside the conditions.
func test_airrh_source_names_what_set_airrh() -> void:
	var room := {"airTC": 25.0, "weather_airRh": 0.5}
	var cases := [
		["no dehumidifier", [], "weather"],
		["conventional is wetter than the 0.5 weather", ["conventional"], "weather"],
		["an LGR is drier than the weather", ["lgr"], "lgr"],
		["conventional then desiccant", ["conventional", "desiccant"], "desiccant"],
		["desiccant then LGR", ["desiccant", "lgr"], "desiccant"],
	]
	for c in cases:
		var res := _Gear.resolve({"dehumidifiers": c[1]}, room, MATERIALS)
		assert_str(res["airRh_source"]).override_failure_message("%s: airRh_source %s, want %s" % [c[0], res["airRh_source"], c[2]]).is_equal(c[2])
		for k in ["conditions_requested", "conditions_applied"]:
			assert_bool(res[k].has("airRh_source")).override_failure_message("%s: airRh_source inside %s" % [c[0], k]).is_false()
	# A refusal that names airRh still carries the source, so the screen can avoid blaming a unit that had no effect.
	var wet := _Gear.resolve({"dehumidifiers": ["conventional"]}, {"airTC": 25.0, "weather_airRh": 0.112}, ["plasterboard"])
	assert_str(wet["outcome"]).is_equal("guard_refused")
	assert_str(wet["refused"]["input"]).is_equal("airRh")
	assert_str(wet["airRh_source"]).is_equal("weather")


func test_twelve_pro_movers_equal_eleven() -> void:
	for tc in AIR_TCS:
		var room := {"airTC": tc, "weather_airRh": 0.5}
		for tier in [[], ["lgr"]]:
			var r12 := _Gear.resolve(_pro(12, tier), room, MATERIALS)
			var r11 := _Gear.resolve(_pro(11, tier), room, MATERIALS)
			assert_dict(r12["conditions_applied"]).is_equal(r11["conditions_applied"])
			for material in MATERIALS:
				assert_float(_mc24(_pro(12, tier), room, material)).is_equal(_mc24(_pro(11, tier), room, material))


func test_airflow_boundaries_are_exactly_5_and_0_2() -> void:
	var room := {"airTC": 25.0, "weather_airRh": 0.5}
	assert_float(_Gear.resolve(_pro(12), room, MATERIALS)["conditions_applied"]["airflow"]).is_equal(5.0)
	# 1.0 + 3 x 1.1 = 4.3 is below the clamp, 1.0 + 4 x 1.1 = 5.4 is above it.
	assert_float(_Gear.resolve(_pro(3), room, MATERIALS)["conditions_applied"]["airflow"]).is_equal_approx(4.3, 1e-12)
	assert_float(_Gear.resolve(_pro(4), room, MATERIALS)["conditions_applied"]["airflow"]).is_equal(5.0)
	assert_float(_Gear.resolve({"sealed": true}, room, MATERIALS)["conditions_applied"]["airflow"]).is_equal(0.2)
	assert_float(_Gear.resolve({}, room, MATERIALS)["conditions_applied"]["airflow"]).is_equal(1.0)


## The named rigs and what the spec 9.2 table (G2 round 2: lower of weather and lowest tier) gives for each, each in its own room:
## [name, rig, airTC, weather airRh, airflow, airRh, surfaceTC]. The first six are the original table; the seventh is the
## conventional unit in a room wetter than its 0.65, where the unit does apply.
func test_six_rig_golden_table() -> void:
	var rigs := [
		["empty room", {}, 25.0, 0.5, 1.0, 0.5, 25.0],
		["two axial and a conventional unit", {"movers": {"axial": 2}, "dehumidifiers": ["conventional"]}, 22.0, 0.5, 2.0, 0.5, 22.0],
		["three centrifugal, an LGR and a 3 C mat", {"movers": {"centrifugal": 3}, "dehumidifiers": ["lgr"], "heat": 3.0}, 26.0, 0.5, 3.4, 0.45, 29.0],
		["four pro movers (clamped), a high-grade LGR and 6 C heat", {"movers": {"pro": 4}, "dehumidifiers": ["high_lgr"], "heat": 6.0}, 20.0, 0.6, 5.0, 0.35, 26.0],
		["one of each mover, conventional placed before desiccant, 10 C heat",
			{"movers": {"axial": 1, "centrifugal": 1, "pro": 1}, "dehumidifiers": ["conventional", "desiccant"], "heat": 10.0}, 30.0, 0.5, 3.4, 0.25, 40.0],
		["sealed room with 6 C heat", {"sealed": true, "heat": 6.0}, 28.0, 0.5, 0.2, 0.5, 34.0],
		["a conventional unit in 0.8 weather", {"dehumidifiers": ["conventional"]}, 25.0, 0.8, 1.0, 0.65, 25.0],
	]
	assert_int(rigs.size()).is_equal(7)
	for r in rigs:
		var res := _Gear.resolve(r[1], {"airTC": r[2], "weather_airRh": r[3]}, MATERIALS)
		assert_bool(res["ok"]).override_failure_message("%s: %s" % [r[0], str(res)]).is_true()
		var c: Dictionary = res["conditions_applied"]
		assert_float(c["airflow"]).override_failure_message("%s: airflow %s, table %s" % [r[0], c["airflow"], r[4]]).is_equal_approx(r[4], 1e-9)
		assert_float(c["airRh"]).override_failure_message("%s: airRh %s, table %s" % [r[0], c["airRh"], r[5]]).is_equal_approx(r[5], 1e-9)
		assert_float(c["surfaceTC"]).override_failure_message("%s: surfaceTC %s, table %s" % [r[0], c["surfaceTC"], r[6]]).is_equal_approx(r[6], 1e-9)
		assert_float(c["airTC"]).is_equal(r[2])
		assert_str(res["outcome"]).override_failure_message("%s: outcome %s" % [r[0], res["outcome"]]).is_equal("ok")
