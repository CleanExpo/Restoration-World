extends GdUnitTestSuite
## P3-A S2, TR2 and AC2: the GDScript dry_step gives the TypeScript result on every checked-in golden trace, error cases
## included (the same input is named). The traces come from tools/p3a_gen_goldens.mjs at rw-physics 4cd3413f. Numbers are
## compared at the registry's dryStep toleranceRel (1e-3), read from the golden file; the largest relative error seen is
## printed so a loose match can be noticed.

const _Phys := preload("res://physics/rw_physics.gd")
const GOLDEN := "res://tests/goldens/p3a/dry_step.json"

var _doc: Dictionary


func before() -> void:
	_doc = JSON.parse_string(FileAccess.get_file_as_string(GOLDEN))


func test_golden_file_is_the_pinned_one_and_not_thin() -> void:
	assert_str(_doc["provenance"]["rw_physics_commit"]).starts_with("4cd3413f36da8dd8401a3a8d2210a2bbab4c25fa")
	var cases: Array = _doc["cases"]
	assert_int(cases.size()).is_equal(int(_doc["case_count"]))
	var ok := 0
	var regimes := {}
	var inputs := {}
	for c in cases:
		if c["out"]["ok"]:
			ok += 1
			regimes[c["out"]["regime"]] = true
		else:
			inputs[c["out"]["input"]] = true
	assert_int(ok).is_greater(500)
	assert_int(cases.size() - ok).is_greater(100)
	assert_array(regimes.keys()).contains_exactly_in_any_order(["constant", "falling"])
	# Every input the library can name is exercised, so a missing check in the port shows up.
	for input_name in ["state.mcPct", "conditions.airTC", "conditions.surfaceTC", "conditions.airRh", "conditions.airflow",
			"hours", "rhS (condensation)", "rh"]:
		assert_bool(inputs.has(input_name)).is_true()


func test_every_golden_case_matches_typescript() -> void:
	var tol: float = _doc["bounds"]["toleranceRel"]
	assert_float(tol).is_equal(0.001)
	var wrong := []
	var worst := 0.0
	for c in _doc["cases"]:
		var got := _Phys.dry_step({"material": c["m"], "mcPct": c["mc"]},
				{"airTC": c["a"], "airRh": c["rh"], "surfaceTC": c["s"], "airflow": c["f"]}, c["h"])
		var want: Dictionary = c["out"]
		var label := "%s mc=%s airTC=%s airRh=%s surfaceTC=%s airflow=%s hours=%s" % [c["m"], c["mc"], c["a"], c["rh"], c["s"], c["f"], c["h"]]
		if got["ok"] != want["ok"]:
			wrong.append("%s: ok %s, TypeScript %s (%s)" % [label, got["ok"], want["ok"], got.get("input", got.get("regime"))])
		elif want["ok"]:
			var diff := absf(float(got["mcPct"]) - float(want["mc"]))
			var rel := diff / maxf(absf(float(want["mc"])), 1e-9)
			worst = maxf(worst, rel if diff > 1e-9 else 0.0)
			if got["regime"] != want["regime"] or (diff > 1e-9 and rel > tol):
				wrong.append("%s: got %s %s, TypeScript %s %s" % [label, got["mcPct"], got["regime"], want["mc"], want["regime"]])
		elif got["input"] != want["input"] or got["fn"] != want["fn"] or got["model"] != want["model"] or got["via"] != want["via"]:
			wrong.append("%s: error %s/%s/%s/%s, TypeScript %s/%s/%s/%s" % [label, got["model"], got["fn"], got["via"], got["input"],
					want["model"], want["fn"], want["via"], want["input"]])
		if wrong.size() >= 10:
			break
	print("p3a golden: %d cases, largest relative error %s (tolerance %s)" % [_doc["cases"].size(), worst, tol])
	assert_array(wrong).is_empty()
