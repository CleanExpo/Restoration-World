extends RefCounted
## P3-A S2 (spec 9.2): turns the equipment placed in a room into the DryConditions that dry_step takes, and applies
## guard G3. Gear never edits the physics. All numbers below are game settings (our design), not equipment ratings, and
## each sits inside the range rw_physics.gd declares (test_p3a_gear_ranges.gd).
##
## G1 airflow = clamp(base + sum of mover adds, 0.2, 5). Base is 1.0, or 0.2 in a sealed room with no ventilation.
## G2 airRh = the lower of the scenario weather and the lowest dehumidifier tier placed, not a sum; a dehumidifier never
##    makes the room wetter than the weather (round-2 amendment, 23/10/2026).
## G3 For every material in the job rhS = airRh x pws(airTC) / pws(surfaceTC) must lie inside that material's declared
##    range, both ends. Heat raises surfaceTC and so lowers rhS: above the upper bound the guard steps heat up, below the
##    lower bound it steps heat down. If no heat from 0 to the cap reaches the range the job is refused naming the input
##    (D9). There is no baseline fallback. The bounds are read from rw_physics.gd, never typed here.
## G8 Every result carries conditions_requested, guard_steps and airRh_source ("weather" or the tier id that set airRh)
##    at top level, never inside the conditions passed to dry_step; a result that ran also carries conditions_applied.
##    An input refusal (airTC, airRh, heat, movers, dehumidifier) comes before any conditions can be formed, so there
##    conditions_requested and airRh_source are null. Every result is made by _result(), so no return path can drop a key.
##
## Results: {ok: true, outcome: "ok" | "guard_adjusted", conditions_requested, conditions_applied, airRh_source, guard_steps}
##       or {ok: false, outcome: "guard_refused", refused: {input, reason, value}, conditions_requested, airRh_source, guard_steps}.

const _Phys := preload("res://physics/rw_physics.gd")

const BASE_AIRFLOW := 1.0
const SEALED_AIRFLOW := 0.2
const MOVER_ADD := {"axial": 0.5, "centrifugal": 0.8, "pro": 1.1}
const DEHUMIDIFIER_AIR_RH := {"conventional": 0.65, "lgr": 0.45, "high_lgr": 0.35, "desiccant": 0.25}
## The heat gear steps (mat or heater), degrees C above air. The sweep also uses every whole degree from 0 to the cap.
const HEAT_STEPS := [0.0, 3.0, 6.0, 10.0]
const HEAT_CAP_C := 10.0
const GUARD_STEP_C := 1.0

const _OK := 0
const _WET := 1
const _DRY := -1
const _BOTH := 2


## rig: {movers: {axial, centrifugal, pro}, sealed: bool, dehumidifiers: [tier ids], heat: degrees C}; every key optional.
## room: {airTC, weather_airRh}. materials: ["timber", "plasterboard"].
static func resolve(rig: Dictionary, room: Dictionary, materials: Array) -> Dictionary:
	var asked := _requested(rig, room)
	if not asked["ok"]:
		return asked
	var cond: Dictionary = asked["conditions"]
	var air_tc: float = cond["airTC"]
	var air_rh: float = cond["airRh"]
	var h0: float = cond["surfaceTC"] - air_tc
	var h_max := minf(HEAT_CAP_C, _Phys.SURFACE_C_MAX - air_tc)
	var guarded := _guard(air_tc, air_rh, h0, h_max, materials)
	if not guarded["ok"]:
		return _result("guard_refused", cond, asked["airRh_source"], guarded["steps"], {"refused": guarded["refused"]})
	var applied := cond.duplicate()
	applied["surfaceTC"] = air_tc + float(guarded["heat"])
	return _result("ok" if guarded["steps"] == 0 else "guard_adjusted", cond, asked["airRh_source"], guarded["steps"],
			{"conditions_applied": applied})


## Resolve, then run dry_step for each {material, mcPct} state. The library is never called with a condition the guard
## has not cleared, so a physics range error here is reported as outcome "engine_error" and is a defect, not a game case.
static func run_job(rig: Dictionary, room: Dictionary, states: Array, hours: float) -> Dictionary:
	var materials := []
	for s in states:
		materials.append(s["material"])
	var res := resolve(rig, room, materials)
	if not res["ok"]:
		return res
	var results := []
	for s in states:
		var r := _Phys.dry_step(s, res["conditions_applied"], hours)
		if not r["ok"]:
			var failed := res.duplicate()
			failed["ok"] = false
			failed["outcome"] = "engine_error"
			failed["refused"] = {"input": r["input"], "reason": "physics_range", "value": r["value"]}
			return failed
		results.append(r)
	var done := res.duplicate()
	done["results"] = results
	return done


## The conditions the rig asks for, before the guard: {ok: true, conditions} or a refusal naming the bad input.
static func _requested(rig: Dictionary, room: Dictionary) -> Dictionary:
	var air_tc := float(room.get("airTC", NAN))
	var weather := float(room.get("weather_airRh", NAN))
	var heat := float(rig.get("heat", 0.0))
	if not is_finite(air_tc) or air_tc < _Phys.AIR_C_MIN or air_tc > _Phys.AIR_C_MAX:
		return _refusal("airTC", "out_of_range", air_tc)
	if not is_finite(weather) or weather < _Phys.AIR_RH_MIN or weather > _Phys.AIR_RH_MAX:
		return _refusal("airRh", "out_of_range", weather)
	if not is_finite(heat) or heat < 0.0:
		return _refusal("heat", "out_of_range", heat)

	var sum := 0.0
	var movers: Dictionary = rig.get("movers", {})
	for kind in movers:
		if not MOVER_ADD.has(kind) or int(movers[kind]) < 0:
			return _refusal("movers", "unknown_or_negative", float(movers[kind]))
		var add: float = MOVER_ADD[kind]
		sum += float(int(movers[kind])) * add
	var base := SEALED_AIRFLOW if rig.get("sealed", false) else BASE_AIRFLOW
	var airflow := clampf(base + sum, _Phys.AIRFLOW_MIN, _Phys.AIRFLOW_MAX)

	var air_rh := weather
	var tiers: Array = rig.get("dehumidifiers", [])
	var lowest := INF
	var lowest_tier := ""
	for tier in tiers:
		if not DEHUMIDIFIER_AIR_RH.has(tier):
			return _refusal("dehumidifier", "unknown_tier", 0.0)
		if DEHUMIDIFIER_AIR_RH[tier] < lowest:
			lowest_tier = tier
		lowest = minf(lowest, DEHUMIDIFIER_AIR_RH[tier])
	air_rh = minf(weather, lowest)
	var source := "weather" if weather < lowest else lowest_tier

	var h0 := minf(heat, minf(HEAT_CAP_C, _Phys.SURFACE_C_MAX - air_tc))
	return {"ok": true, "airRh_source": source,
			"conditions": {"airTC": air_tc, "airRh": air_rh, "surfaceTC": air_tc + h0, "airflow": airflow}}


## G8: the one place a resolver result is made. requested and source are null only for an input refusal.
static func _result(outcome: String, requested: Variant, source: Variant, steps: int, extra: Dictionary) -> Dictionary:
	var out := {"ok": outcome != "guard_refused", "outcome": outcome, "conditions_requested": requested,
			"airRh_source": source, "guard_steps": steps}
	out.merge(extra)
	return out


static func _refusal(input: String, reason: String, value: float) -> Dictionary:
	return _result("guard_refused", null, null, 0, {"refused": {"input": input, "reason": reason, "value": value}})


## Which side of a material's declared rhS range the surface is on, across every material in the job.
static func _violation(air_tc: float, air_rh: float, surface_tc: float, materials: Array) -> int:
	var rh_s := _Phys.surface_rh(air_tc, air_rh, surface_tc)
	var wet := false
	var dry := false
	for material in materials:
		var r := _Phys.rhs_range(material)
		if r.is_empty():
			continue
		if rh_s > r[1]:
			wet = true
		elif rh_s < r[0]:
			dry = true
	if wet and dry:
		return _BOTH
	if wet:
		return _WET
	if dry:
		return _DRY
	return _OK


## G3. Returns {ok: true, heat, steps} or {ok: false, refused, steps}.
static func _guard(air_tc: float, air_rh: float, h0: float, h_max: float, materials: Array) -> Dictionary:
	var h := h0
	var steps := 0
	var v := _violation(air_tc, air_rh, air_tc + h, materials)
	if v == _WET:
		while v == _WET and h < h_max:
			h = minf(h + GUARD_STEP_C, h_max)
			steps += 1
			v = _violation(air_tc, air_rh, air_tc + h, materials)
	elif v == _DRY:
		while v == _DRY and h > 0.0:
			h = maxf(h - GUARD_STEP_C, 0.0)
			steps += 1
			v = _violation(air_tc, air_rh, air_tc + h, materials)
	if v == _OK:
		return {"ok": true, "heat": h, "steps": steps}
	var rh_s := _Phys.surface_rh(air_tc, air_rh, air_tc + h)
	var reason := "rhS_above_range_at_max_heat"
	if v == _DRY:
		reason = "rhS_below_range_at_no_heat"
	elif v == _BOTH:
		reason = "materials_need_opposite_heat"
	return {"ok": false, "steps": steps, "refused": {"input": "airRh" if v != _BOTH else "materials", "reason": reason, "value": rh_s}}
