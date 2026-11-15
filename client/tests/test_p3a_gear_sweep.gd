extends GdUnitTestSuite
## P3-A S2, AC1 (spec section 13 gear sweep, section 15 AC1). Every gear combination either passes dry_step for timber and
## plasterboard with no range error, or returns a typed guard_refused result naming the input. Applied equals requested
## except the committed heat-adjusted list (goldens/p3a/heat_adjusted.json). No fallback exists (D9); the count is asserted 0.
## To regenerate the list after a reviewed change: set P3A_WRITE_ADJUSTED to an absolute file path and run this suite once.

const _Gear := preload("res://economy/gear_resolver.gd")
const _Phys := preload("res://physics/rw_physics.gd")
const ADJUSTED := "res://tests/goldens/p3a/heat_adjusted.json"

const TIERS := ["none", "conventional", "lgr", "high_lgr", "desiccant"]
## The scenario weather airRh axis, crossed with every tier (G2: applied airRh is the lower of weather and the lowest tier placed).
## The values the contract names are 0, 0.112, 0.97, 0.975, 0.98, 0.99, 1.0.
const WEATHER_AXIS := [0.0, 0.05, 0.112, 0.113, 0.15, 0.25, 0.5, 0.85, 0.9, 0.97, 0.974, 0.975, 0.98, 0.981, 0.99, 1.0]
const REQUIRED_WEATHER := [0.0, 0.112, 0.97, 0.975, 0.98, 0.99, 1.0]
const SET_BOTH := ["timber", "plasterboard"]
const MC_START := {"timber": 40.0, "plasterboard": 20.0}
const HOURS := 24.0
const REFUSAL_REASONS := ["rhS_below_range_at_no_heat", "rhS_above_range_at_max_heat", "materials_need_opposite_heat", "out_of_range"]


func _states(materials: Array) -> Array:
	var out := []
	for m in materials:
		out.append({"material": m, "mcPct": MC_START[m]})
	return out


func _rig(tier: String, heat: float) -> Dictionary:
	return {"movers": {}, "sealed": false, "dehumidifiers": [] if tier == "none" else [tier], "heat": heat}


## Checks one job result; returns "" when it is acceptable, else what is wrong with it.
func _judge(res: Dictionary) -> String:
	var outcome: String = str(res.get("outcome", ""))
	if outcome == "ok" or outcome == "guard_adjusted":
		if not res.get("ok", false):
			return "outcome %s but ok is false" % outcome
		for k in ["conditions_requested", "conditions_applied", "guard_steps"]:
			if not res.has(k):
				return "missing %s" % k
		if not res.has("results"):
			return "no dry_step results"
		for r in res["results"]:
			if not r["ok"]:
				return "dry_step range error on %s" % r.get("input")
		return ""
	if outcome == "guard_refused":
		if res.get("ok", true):
			return "guard_refused but ok is true"
		var refused: Dictionary = res.get("refused", {})
		if str(refused.get("input", "")) == "" or not REFUSAL_REASONS.has(refused.get("reason", "")):
			return "refusal does not name an input and a reason: %s" % str(refused)
		return ""
	return "outcome %s (%s)" % [outcome, str(res.get("refused", ""))]


## Anything other than surfaceTC changed between requested and applied is a fallback in all but name.
func _is_fallback(res: Dictionary) -> bool:
	if not res.get("ok", false) or not res.has("conditions_applied"):
		return false
	var a: Dictionary = res["conditions_applied"]
	var q: Dictionary = res["conditions_requested"]
	return a["airTC"] != q["airTC"] or a["airRh"] != q["airRh"] or a["airflow"] != q["airflow"]


func _key(tc: int, tier: String, weather: float, heat_req: float, heat_applied: float) -> String:
	return "airTC=%d tier=%s weather=%s heat=%s->%s" % [tc, tier, weather, heat_req, heat_applied]


func test_airrh_axis_holds_the_contract_values() -> void:
	for v in REQUIRED_WEATHER:
		assert_bool(WEATHER_AXIS.has(v)).is_true()


## The guard axis: dehumidifier tier x heat 0 to 10 C x airTC 5 to 35 C x the full weather airRh axis, for timber alone,
## plasterboard alone and both together.
func test_guard_sweep_every_combination_passes_or_is_refused_by_name() -> void:
	var bad := []
	var fallbacks := 0
	var jobs := 0
	var refused := 0
	var adjusted := []
	for tier in TIERS:
		for weather in WEATHER_AXIS:
			for tc in range(5, 36):
				for heat in range(0, 11):
					var room := {"airTC": float(tc), "weather_airRh": float(weather)}
					for mats in [["timber"], ["plasterboard"], SET_BOTH]:
						var res := _Gear.run_job(_rig(tier, float(heat)), room, _states(mats), HOURS)
						jobs += 1
						var verdict := _judge(res)
						var label := _key(tc, tier, weather, heat, -1.0) + " " + str(mats)
						if verdict != "":
							bad.append("%s: %s" % [label, verdict])
							continue
						if _is_fallback(res):
							fallbacks += 1
						if res["outcome"] == "guard_refused":
							refused += 1
						elif mats.size() == 2:
							var q: Dictionary = res["conditions_requested"]
							var a: Dictionary = res["conditions_applied"]
							if res["outcome"] == "guard_adjusted":
								adjusted.append(_key(tc, tier, weather, q["surfaceTC"] - q["airTC"], a["surfaceTC"] - a["airTC"]))
							elif a["surfaceTC"] != q["surfaceTC"]:
								bad.append("%s: applied surfaceTC differs from requested but outcome is ok" % label)
							elif res["guard_steps"] != 0:
								bad.append("%s: outcome ok with guard_steps %s" % [label, res["guard_steps"]])
				if bad.size() >= 10:
					break
	print("p3a sweep: %d jobs, %d refused, %d heat-adjusted (both materials), fallback count %d" % [jobs, refused, adjusted.size(), fallbacks])
	assert_array(bad).is_empty()
	assert_int(fallbacks).is_equal(0)
	assert_int(jobs).is_greater(80000)
	# The refusals must exist (the axis reaches below the plasterboard table) so the typed-refusal branch is exercised.
	assert_int(refused).is_greater(0)
	adjusted.sort()
	var out_path := OS.get_environment("P3A_WRITE_ADJUSTED")
	if out_path != "":
		var f := FileAccess.open(out_path, FileAccess.WRITE)
		f.store_string(JSON.stringify({"note": "Heat-adjusted combinations of the AC1 guard sweep, materials timber+plasterboard. Regenerate: see test_p3a_gear_sweep.gd.", "combinations": adjusted}, " "))
		f.close()
		return
	var committed: Dictionary = JSON.parse_string(FileAccess.get_file_as_string(ADJUSTED))
	var want: Array = committed["combinations"]
	assert_int(want.size()).is_greater(0)
	# Compared by hand: the array assertion's diff output is far too slow on hundreds of strings.
	var have_set := {}
	for k in adjusted:
		have_set[k] = true
	var want_set := {}
	for k in want:
		want_set[k] = true
	var unexpected := []
	for k in adjusted:
		if not want_set.has(k) and unexpected.size() < 5:
			unexpected.append(k)
	var missing := []
	for k in want:
		if not have_set.has(k) and missing.size() < 5:
			missing.append(k)
	assert_array(unexpected).is_empty()
	assert_array(missing).is_empty()
	assert_int(adjusted.size()).is_equal(want.size())


## The mover axis: every count 0 to 12 of each of the three mover types, sealed or not, plus every subset of dehumidifier tiers.
func test_mover_and_dehumidifier_sweep() -> void:
	var bad := []
	var room := {"airTC": 25.0, "weather_airRh": 0.5}
	var fallbacks := 0
	var jobs := 0
	for sealed in [false, true]:
		for a in range(0, 13):
			for c in range(0, 13):
				for p in range(0, 13):
					var rig := {"movers": {"axial": a, "centrifugal": c, "pro": p}, "sealed": sealed, "dehumidifiers": [], "heat": 0.0}
					var res := _Gear.run_job(rig, room, _states(SET_BOTH), HOURS)
					jobs += 1
					var verdict := _judge(res)
					if verdict != "":
						bad.append("movers %d/%d/%d sealed %s: %s" % [a, c, p, sealed, verdict])
						continue
					if _is_fallback(res):
						fallbacks += 1
					var want := clampf((0.2 if sealed else 1.0) + a * 0.5 + c * 0.8 + p * 1.1, 0.2, 5.0)
					var got: float = res["conditions_applied"]["airflow"]
					if absf(got - want) > 1e-9:
						bad.append("movers %d/%d/%d sealed %s: airflow %s, spec table gives %s" % [a, c, p, sealed, got, want])
					if res["outcome"] != "ok":
						bad.append("movers %d/%d/%d: a mover-only rig at 25 C / 0.5 was %s" % [a, c, p, res["outcome"]])
					if bad.size() >= 10:
						break
	var tiers := ["conventional", "lgr", "high_lgr", "desiccant"]
	var level := {"conventional": 0.65, "lgr": 0.45, "high_lgr": 0.35, "desiccant": 0.25}
	for mask in range(0, 16):
		var placed := []
		var lowest := 0.5  # the weather: G2 is the lower of the weather and the lowest tier placed
		for i in range(4):
			if mask & (1 << i):
				placed.append(tiers[i])
				lowest = minf(lowest, level[tiers[i]])
		var res := _Gear.run_job({"movers": {}, "dehumidifiers": placed, "heat": 0.0}, room, _states(SET_BOTH), HOURS)
		jobs += 1
		var verdict := _judge(res)
		if verdict != "":
			bad.append("dehumidifiers %s: %s" % [str(placed), verdict])
		elif absf(res["conditions_applied"]["airRh"] - lowest) > 1e-12:
			bad.append("dehumidifiers %s: airRh %s, min(weather, lowest tier) is %s" % [str(placed), res["conditions_applied"]["airRh"], lowest])
	print("p3a mover sweep: %d jobs, fallback count %d" % [jobs, fallbacks])
	assert_array(bad).is_empty()
	assert_int(fallbacks).is_equal(0)


## A combination that must force an adjustment emits guard_adjusted (proves the signal can go red), and the guard is what makes
## dry_step accept it: weather 1.0 with no gear is condensation at heat 0.
func test_known_wet_combination_emits_guard_adjusted() -> void:
	var room := {"airTC": 25.0, "weather_airRh": 1.0}
	var res := _Gear.run_job(_rig("none", 0.0), room, _states(SET_BOTH), HOURS)
	assert_str(_judge(res)).is_empty()
	assert_str(res["outcome"]).is_equal("guard_adjusted")
	assert_int(res["guard_steps"]).is_greater(0)
	assert_float(res["conditions_applied"]["surfaceTC"]).is_greater(res["conditions_requested"]["surfaceTC"])
	var rh_s: float = _Phys.surface_rh(25.0, 1.0, res["conditions_applied"]["surfaceTC"])
	assert_float(rh_s).is_less_equal(_Phys.RHS_PLASTERBOARD_MAX)
	# Both ends are guarded: weather just above the plasterboard table floor with 10 C of heat is stepped back down.
	var dry := _Gear.run_job(_rig("none", 10.0), {"airTC": 25.0, "weather_airRh": 0.12}, _states(SET_BOTH), HOURS)
	assert_str(_judge(dry)).is_empty()
	assert_str(dry["outcome"]).is_equal("guard_adjusted")
	assert_float(dry["conditions_applied"]["surfaceTC"]).is_less(dry["conditions_requested"]["surfaceTC"])


## A weather airRh that no heat can lift into the plasterboard table is refused by name, never run.
func test_unreachable_dry_weather_is_refused_naming_airrh() -> void:
	var res := _Gear.run_job(_rig("none", 0.0), {"airTC": 25.0, "weather_airRh": 0.112}, _states(["plasterboard"]), HOURS)
	assert_str(res["outcome"]).is_equal("guard_refused")
	assert_bool(res["ok"]).is_false()
	assert_str(res["refused"]["input"]).is_equal("airRh")
	assert_bool(res.has("results")).is_false()
	# Timber alone accepts the same room.
	var t := _Gear.run_job(_rig("none", 0.0), {"airTC": 25.0, "weather_airRh": 0.112}, _states(["timber"]), HOURS)
	assert_str(t["outcome"]).is_equal("ok")


func test_out_of_range_inputs_are_refused_by_name() -> void:
	var res := _Gear.run_job(_rig("none", 0.0), {"airTC": 60.0, "weather_airRh": 0.5}, _states(SET_BOTH), HOURS)
	assert_str(res["outcome"]).is_equal("guard_refused")
	assert_str(res["refused"]["input"]).is_equal("airTC")
	var res2 := _Gear.run_job(_rig("none", 0.0), {"airTC": 25.0, "weather_airRh": 1.2}, _states(SET_BOTH), HOURS)
	assert_str(res2["refused"]["input"]).is_equal("airRh")


## G8 (Codex review of 08ea9c5, P1): every resolver result has the same keys, whatever path made it. A result that ran
## adds conditions_applied; a refusal adds refused. An input refusal comes before conditions exist, so it carries
## conditions_requested and airRh_source as null; a G3 refusal carries both filled in.
func test_every_resolver_outcome_has_the_g8_keys() -> void:
	var common := ["airRh_source", "conditions_requested", "guard_steps", "ok", "outcome"]
	var ran := common + ["conditions_applied"]
	var refused := common + ["refused"]
	ran.sort()
	refused.sort()
	var room := {"airTC": 25.0, "weather_airRh": 0.5}
	# [label, rig, room, materials, outcome, the key set, refused input or "" when it ran, conditions formed]
	var cases := [
		["ok", _rig("none", 0.0), room, SET_BOTH, "ok", ran, "", true],
		["guard_adjusted", _rig("none", 0.0), {"airTC": 25.0, "weather_airRh": 1.0}, SET_BOTH, "guard_adjusted", ran, "", true],
		["G3 refusal", _rig("none", 0.0), {"airTC": 25.0, "weather_airRh": 0.112}, ["plasterboard"], "guard_refused", refused, "airRh", true],
		["airTC input", _rig("none", 0.0), {"airTC": 60.0, "weather_airRh": 0.5}, SET_BOTH, "guard_refused", refused, "airTC", false],
		["airRh input", _rig("none", 0.0), {"airTC": 25.0, "weather_airRh": 1.2}, SET_BOTH, "guard_refused", refused, "airRh", false],
		["heat input", _rig("none", -1.0), room, SET_BOTH, "guard_refused", refused, "heat", false],
		["unknown mover", {"movers": {"fan": 1}}, room, SET_BOTH, "guard_refused", refused, "movers", false],
		["negative mover", {"movers": {"pro": -1}}, room, SET_BOTH, "guard_refused", refused, "movers", false],
		["unknown tier", {"dehumidifiers": ["giant"]}, room, SET_BOTH, "guard_refused", refused, "dehumidifier", false],
	]
	for c in cases:
		var res := _Gear.resolve(c[1], c[2], c[3])
		var keys := res.keys()
		keys.sort()
		assert_str(str(res["outcome"])).override_failure_message("%s: outcome %s" % [c[0], res["outcome"]]).is_equal(c[4])
		assert_array(keys).override_failure_message("%s: keys %s, want %s" % [c[0], keys, c[5]]).is_equal(c[5])
		# Read with get(), so a missing key fails an assertion here instead of stopping the test with a script error.
		if c[6] != "":
			var why: Dictionary = res.get("refused", {})
			assert_str(str(why.get("input", ""))).override_failure_message("%s: refused %s" % [c[0], why]).is_equal(c[6])
		var asked: Variant = res.get("conditions_requested", "missing")
		var source: Variant = res.get("airRh_source", "missing")
		if c[7]:
			assert_bool(asked is Dictionary).override_failure_message("%s: conditions_requested %s" % [c[0], asked]).is_true()
			assert_bool(source is String and source != "missing").override_failure_message("%s: airRh_source %s" % [c[0], source]).is_true()
		else:
			assert_bool(asked == null).override_failure_message("%s: conditions_requested %s, want null" % [c[0], asked]).is_true()
			assert_bool(source == null).override_failure_message("%s: airRh_source %s, want null" % [c[0], source]).is_true()
