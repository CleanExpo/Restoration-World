extends GdUnitTestSuite
## P3-A S2, AC2 (spec 9.2, G3, G7). The GDScript bound constants equal the values tools/p3a_gen_goldens.mjs read from the
## TypeScript library at the pinned commit (kept in goldens/p3a/dry_step.json "bounds"), so drift in either place fails.
## Every gear table value lies inside the declared ranges, and G3 reads its bounds from those constants, not literals.
## Coverage statement (spec AC2): airflow, airC, surfaceC come from DRYING_CALIBRATION; airRh and the per-material rhS ranges
## come from the registry text (not exported as numbers, G7), and the golden traces in test_p3a_dry_step_goldens.gd check them again.

const _Gear := preload("res://economy/gear_resolver.gd")
const _Phys := preload("res://physics/rw_physics.gd")
const GOLDEN := "res://tests/goldens/p3a/dry_step.json"
const RESOLVER_SOURCE := "res://economy/gear_resolver.gd"

var _bounds: Dictionary


func before() -> void:
	_bounds = JSON.parse_string(FileAccess.get_file_as_string(GOLDEN))["bounds"]


func _same(a: float, b: float) -> bool:
	return absf(a - b) <= 1e-12 * maxf(absf(b), 1e-12) or a == b


func test_bound_constants_equal_the_values_read_from_typescript() -> void:
	assert_bool(_same(_Phys.AIRFLOW_MIN, _bounds["airflow"][0])).is_true()
	assert_bool(_same(_Phys.AIRFLOW_MAX, _bounds["airflow"][1])).is_true()
	assert_bool(_same(_Phys.AIR_C_MIN, _bounds["airC"][0])).is_true()
	assert_bool(_same(_Phys.AIR_C_MAX, _bounds["airC"][1])).is_true()
	assert_bool(_same(_Phys.SURFACE_C_MIN, _bounds["surfaceC"][0])).is_true()
	assert_bool(_same(_Phys.SURFACE_C_MAX, _bounds["surfaceC"][1])).is_true()
	assert_bool(_same(_Phys.MAX_HOURS, _bounds["maxHours"])).is_true()
	assert_bool(_same(_Phys.AIR_RH_MIN, _bounds["airRh"][0])).is_true()
	assert_bool(_same(_Phys.AIR_RH_MAX, _bounds["airRh"][1])).is_true()


func test_rhs_ranges_equal_the_registry_values() -> void:
	for material in ["timber", "plasterboard"]:
		var want: Array = _bounds["rhS"][material]
		var got: Array = _Phys.rhs_range(material)
		assert_int(got.size()).is_equal(2)
		assert_bool(_same(got[0], want[0])).is_true()
		assert_bool(_same(got[1], want[1])).is_true()


func test_drying_constants_equal_the_calibration() -> void:
	var d: Dictionary = _bounds["drying"]
	assert_bool(_same(_Phys.TIMBER_KC, d["timber"]["kc"])).is_true()
	assert_bool(_same(_Phys.TIMBER_KF, d["timber"]["kf"])).is_true()
	assert_bool(_same(_Phys.TIMBER_MC_CRIT, d["timber"]["mcCrit"])).is_true()
	assert_bool(_same(_Phys.TIMBER_MAX_MC, d["timber"]["maxMcPct"])).is_true()
	assert_bool(_same(_Phys.PLASTERBOARD_KC, d["plasterboard"]["kc"])).is_true()
	assert_bool(_same(_Phys.PLASTERBOARD_KF, d["plasterboard"]["kf"])).is_true()
	assert_bool(_same(_Phys.PLASTERBOARD_MC_CRIT, d["plasterboard"]["mcCrit"])).is_true()
	assert_bool(_same(_Phys.PLASTERBOARD_MAX_MC, d["plasterboard"]["maxMcPct"])).is_true()


func test_gear_table_values_lie_inside_the_declared_ranges() -> void:
	# Airflow: the baseline and every mover add keep 1.0 + add inside 0.2 to 5; sealed is a legal airflow.
	for v in [_Gear.BASE_AIRFLOW, _Gear.SEALED_AIRFLOW]:
		assert_float(v).is_between(_bounds["airflow"][0], _bounds["airflow"][1])
	assert_int(_Gear.MOVER_ADD.size()).is_equal(3)
	for kind in _Gear.MOVER_ADD:
		var add: float = _Gear.MOVER_ADD[kind]
		assert_float(add).is_greater(0.0)
		assert_float(_Gear.BASE_AIRFLOW + add).is_between(_bounds["airflow"][0], _bounds["airflow"][1])
	# Dehumidifier tiers are airRh values: inside 0 to 1, ordered from wettest to driest.
	assert_int(_Gear.DEHUMIDIFIER_AIR_RH.size()).is_equal(4)
	for tier in _Gear.DEHUMIDIFIER_AIR_RH:
		assert_float(_Gear.DEHUMIDIFIER_AIR_RH[tier]).is_between(_bounds["airRh"][0], _bounds["airRh"][1])
	var order := ["conventional", "lgr", "high_lgr", "desiccant"]
	for i in range(1, order.size()):
		assert_float(_Gear.DEHUMIDIFIER_AIR_RH[order[i]]).is_less(_Gear.DEHUMIDIFIER_AIR_RH[order[i - 1]])
	# Heat: 0 to 10 C above air, and air plus the cap stays inside the surface range for the baseline room (20 to 30 C).
	for h in _Gear.HEAT_STEPS:
		assert_float(h).is_between(0.0, _Gear.HEAT_CAP_C)
	assert_float(_Gear.HEAT_CAP_C).is_equal(10.0)
	assert_float(30.0 + _Gear.HEAT_CAP_C).is_less_equal(_bounds["surfaceC"][1])


func test_guard_reads_its_bounds_from_the_ported_constants() -> void:
	var src := FileAccess.get_file_as_string(RESOLVER_SOURCE)
	for literal in ["0.974", "0.113", "0.98", "0.99"]:
		assert_bool(src.contains(literal)).is_false()
	assert_bool(src.contains("rhs_range(")).is_true()
