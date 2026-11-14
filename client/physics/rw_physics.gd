extends RefCounted
## P3-A S2 (decision D7): a hand port of the drying step from the rw-physics library (TypeScript, pinned at commit
## 4cd3413f: drying.ts dryStep, psychro.ts pws, moisture.ts emcTimber and emcPlasterboard, units.ts check). The rate
## constants are calibration, not measured (drying.ts:2-3); drying times are estimates (registry.ts:195).
##
## The library throws PhysicsRangeError. GDScript has no exceptions to catch, so dry_step() returns a Dictionary:
##   {ok: true, material, mcPct, regime}                               or
##   {ok: false, model, fn, via, input, value, min, max}               (the same fields the TypeScript error carries).
## The input checks run in the library's order, so the first failing input is the same one the library names.
## tests/goldens/p3a/dry_step.json holds traces generated from the TypeScript (tools/p3a_gen_goldens.mjs); the test
## test_p3a_dry_step_goldens.gd proves this file gives the same results, error cases included.

# ---- psychro.ts PSYCHRO (Hyland-Wexler, ASHRAE Handbook Fundamentals 2017 ch.1 eq 5 and 6) ----
const KELVIN_OFFSET := 273.15
const TRIPLE_POINT_C := 0.01
const W8 := -5.8002206e3
const W9 := 1.3914993
const W10 := -4.8640239e-2
const W11 := 4.1764768e-5
const W12 := -1.4452093e-8
const W13 := 6.5459673
const I1 := -5.6745359e3
const I2 := 6.3925247
const I3 := -9.677843e-3
const I4 := 6.2215701e-7
const I5 := 2.0747825e-9
const I6 := -9.484024e-13
const I7 := 4.1635019

# ---- moisture.ts ----
const TIMBER_W := [349.0, 1.29, 0.0135]
const TIMBER_K := [0.805, 0.000736, -0.00000273]
const TIMBER_K1 := [6.27, -0.00938, -0.000303]
const TIMBER_K2 := [1.91, 0.0407, -0.000293]
const TIMBER_SCALE := 1800.0
const TIMBER_MIN_C := -1.1
const TIMBER_MAX_C := 120.0
const TIMBER_MAX_RH := 0.98
## Wilkes 2004 Table 3, paper-faced wallboard: [RH fraction, % of dry mass].
const PLASTERBOARD_EMC := [[0.113, 0.29], [0.329, 0.51], [0.535, 0.71], [0.754, 1.02], [0.846, 1.4], [0.94, 2.26], [0.974, 3.39]]

# ---- drying.ts DRYING_CALIBRATION: kc % MC per hour per Pa; kf per hour; mcCrit and maxMcPct in % MC ----
const TIMBER_KC := 9e-5
const TIMBER_KF := 0.008
const TIMBER_MC_CRIT := 30.0
const TIMBER_MAX_MC := 200.0
const PLASTERBOARD_KC := 4e-4
const PLASTERBOARD_KF := 0.03
const PLASTERBOARD_MC_CRIT := 5.0
const PLASTERBOARD_MAX_MC := 60.0
const AIRFLOW_MIN := 0.2
const AIRFLOW_MAX := 5.0
const AIR_C_MIN := 0.0
const AIR_C_MAX := 50.0
const SURFACE_C_MIN := 0.0
const SURFACE_C_MAX := 60.0
const MAX_HOURS := 8760.0

# ---- declared ranges the library states in text only (registry.ts:186-188), not as exported numbers (spec G7) ----
# conditions.airRh is declared 0 to 1. rhS is the surface relative humidity: timber 0 to 0.98, plasterboard 0.113 to 0.974.
# The plasterboard ends are the table ends above, so the range check and the interpolation cannot disagree.
const AIR_RH_MIN := 0.0
const AIR_RH_MAX := 1.0
const RHS_TIMBER_MIN := 0.0
const RHS_TIMBER_MAX := TIMBER_MAX_RH
const RHS_PLASTERBOARD_MIN: float = PLASTERBOARD_EMC[0][0]
const RHS_PLASTERBOARD_MAX: float = PLASTERBOARD_EMC[6][0]


## The declared rhS range of a material as [min, max]; [] for an unknown material.
static func rhs_range(material: String) -> Array:
	if material == "timber":
		return [RHS_TIMBER_MIN, RHS_TIMBER_MAX]
	if material == "plasterboard":
		return [RHS_PLASTERBOARD_MIN, RHS_PLASTERBOARD_MAX]
	return []


## Saturation vapour pressure, Pa, over water at or above 0.01 C and over ice below (psychro.ts pwsWith, range check
## left to the caller: dry_step's own checks keep both temperatures inside the library's -100 to 200 C).
static func pws(t_c: float) -> float:
	var t := t_c + KELVIN_OFFSET
	if t_c >= TRIPLE_POINT_C:
		return exp(W8 / t + W9 + W10 * t + W11 * pow(t, 2) + W12 * pow(t, 3) + W13 * log(t))
	return exp(I1 / t + I2 + I3 * t + I4 * pow(t, 2) + I5 * pow(t, 3) + I6 * pow(t, 4) + I7 * log(t))


## The rhS the library computes for these conditions: (airRh x pws(airTC)) / pws(surfaceTC), the same operation order.
static func surface_rh(air_tc: float, air_rh: float, surface_tc: float) -> float:
	var pv_air := air_rh * pws(air_tc)
	return pv_air / pws(surface_tc)


static func _poly(c: Array, t: float) -> float:
	return c[0] + c[1] * t + c[2] * t * t


static func _emc_timber(t_c: float, rh: float) -> float:
	var w := _poly(TIMBER_W, t_c)
	var k := _poly(TIMBER_K, t_c)
	var k1 := _poly(TIMBER_K1, t_c)
	var k2 := _poly(TIMBER_K2, t_c)
	var kh := k * rh
	return (TIMBER_SCALE / w) * (kh / (1 - kh) + (k1 * kh + 2 * k1 * k2 * kh * kh) / (1 + k1 * kh + k1 * k2 * kh * kh))


static func _emc_plasterboard(rh: float) -> float:
	var table := PLASTERBOARD_EMC
	for i in range(1, table.size()):
		var r1: float = table[i][0]
		var m1: float = table[i][1]
		if rh <= r1:
			var r0: float = table[i - 1][0]
			var m0: float = table[i - 1][1]
			return m0 + ((m1 - m0) * (rh - r0)) / (r1 - r0)
	return table[table.size() - 1][1]


static func _range_error(model: String, fn: String, via: Variant, input: String, value: float, lo: float, hi: float) -> Dictionary:
	return {"ok": false, "model": model, "fn": fn, "via": via, "input": input, "value": value, "min": lo, "max": hi}


static func _out_of_range(value: float, lo: float, hi: float) -> bool:
	return not is_finite(value) or value < lo or value > hi


## Advance a material's moisture content by `hours` under constant conditions (drying.ts dryStepWith).
## state {material, mcPct}; conditions {airTC, airRh, surfaceTC, airflow}. Never changes its inputs.
static func dry_step(state: Dictionary, conditions: Dictionary, hours: float) -> Dictionary:
	var material: String = str(state.get("material", ""))
	if material != "timber" and material != "plasterboard":
		return {"ok": false, "model": "M2", "fn": "dryStep", "via": null, "input": "state.material", "value": 0.0, "min": 0.0, "max": 0.0}
	var kc := TIMBER_KC if material == "timber" else PLASTERBOARD_KC
	var kf := TIMBER_KF if material == "timber" else PLASTERBOARD_KF
	var mc_crit := TIMBER_MC_CRIT if material == "timber" else PLASTERBOARD_MC_CRIT
	var max_mc := TIMBER_MAX_MC if material == "timber" else PLASTERBOARD_MAX_MC
	var mc_pct := float(state.get("mcPct", NAN))
	var air_tc := float(conditions.get("airTC", NAN))
	var air_rh := float(conditions.get("airRh", NAN))
	var surface_tc := float(conditions.get("surfaceTC", NAN))
	var airflow := float(conditions.get("airflow", NAN))
	if _out_of_range(mc_pct, 0.0, max_mc):
		return _range_error("M2", "dryStep", null, "state.mcPct", mc_pct, 0.0, max_mc)
	if _out_of_range(air_tc, AIR_C_MIN, AIR_C_MAX):
		return _range_error("M2", "dryStep", null, "conditions.airTC", air_tc, AIR_C_MIN, AIR_C_MAX)
	if _out_of_range(surface_tc, SURFACE_C_MIN, SURFACE_C_MAX):
		return _range_error("M2", "dryStep", null, "conditions.surfaceTC", surface_tc, SURFACE_C_MIN, SURFACE_C_MAX)
	if _out_of_range(air_rh, AIR_RH_MIN, AIR_RH_MAX):
		return _range_error("M2", "dryStep", null, "conditions.airRh", air_rh, AIR_RH_MIN, AIR_RH_MAX)
	if _out_of_range(airflow, AIRFLOW_MIN, AIRFLOW_MAX):
		return _range_error("M2", "dryStep", null, "conditions.airflow", airflow, AIRFLOW_MIN, AIRFLOW_MAX)
	if _out_of_range(hours, 0.0, MAX_HOURS):
		return _range_error("M2", "dryStep", null, "hours", hours, 0.0, MAX_HOURS)

	# surfaceEquilibrium: condensation first, then the material's table.
	var pv_air := air_rh * pws(air_tc)
	var ps_surf := pws(surface_tc)
	var rh_s := pv_air / ps_surf
	if rh_s >= 1.0:
		return _range_error("M2", "dryStep", null, "rhS (condensation)", rh_s, 0.0, 1.0)
	var emc_s: float
	if material == "timber":
		if _out_of_range(rh_s, 0.0, TIMBER_MAX_RH):
			return _range_error("M3", "emcTimber", "dryStep", "rh", rh_s, 0.0, TIMBER_MAX_RH)
		emc_s = _emc_timber(surface_tc, rh_s)
	else:
		if _out_of_range(rh_s, RHS_PLASTERBOARD_MIN, RHS_PLASTERBOARD_MAX):
			return _range_error("M3", "emcPlasterboard", "dryStep", "rh", rh_s, RHS_PLASTERBOARD_MIN, RHS_PLASTERBOARD_MAX)
		emc_s = _emc_plasterboard(rh_s)
	var d_p := ps_surf - pv_air

	var mc := mc_pct
	var left := hours
	var floor_mc := maxf(mc_crit, emc_s)
	if mc > floor_mc:
		var rate := kc * airflow * d_p
		var to_floor := (mc - floor_mc) / rate
		if left <= to_floor:
			return {"ok": true, "material": material, "mcPct": mc - rate * left, "regime": "constant"}
		mc = floor_mc
		left -= to_floor
	mc = emc_s + (mc - emc_s) * exp(-kf * airflow * left)
	return {"ok": true, "material": material, "mcPct": mc, "regime": "falling"}
