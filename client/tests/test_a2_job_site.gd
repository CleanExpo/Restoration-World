extends GdUnitTestSuite
## A2c client tests: the world shows the job site while a library job is on site, and the job site builds the house the
## job names from the service's model and reads back what it built. The library and job are the service's own
## (harness/a1_library_job.json, kept equal to the service by check_l2_values).

const A1 := "res://harness/a1_library_job.json"

var _a1: Dictionary


func before_test() -> void:
	_a1 = JSON.parse_string(FileAccess.get_file_as_string(A1))


func _state(job: Variant, claim: Variant = null) -> Dictionary:
	return {"revision": 1, "schemaVersion": RWTypes.SCHEMA_VERSION, "business": {"name": "B"}, "claim": claim, "job": job,
		"homeBase": {"areas": [], "library": _a1.library}}


func _job(house_type: String, stage := "on-site") -> Dictionary:
	var job: Dictionary = _a1.onSite.duplicate(true)
	job["houseType"] = house_type
	job["stage"] = stage
	return job


func _model(house_type: String) -> Dictionary:
	for h in _a1.library.houses:
		if h.id == house_type:
			return h.model
	return {}


func test_world_shows_the_job_site_only_while_a_library_job_is_on_site() -> void:
	assert_str(RWWorld.level_for(_state(_job("T3")))).is_equal(RWWorld.JOB)
	assert_str(RWWorld.level_for(_state(_job("T3", "complete")))).is_equal(RWWorld.HOME)
	assert_str(RWWorld.level_for(_state(null))).is_equal(RWWorld.HOME)
	# A house the library has no model for leaves the technician at the home base rather than on an empty site.
	assert_str(RWWorld.level_for(_state(_job("T99")))).is_equal(RWWorld.HOME)
	# An open L2 claim still wins.
	assert_str(RWWorld.level_for(_state(_job("T3"), {"stage": "on-site"}))).is_equal(RWWorld.SITE)


func test_job_site_builds_and_reads_back_the_named_house() -> void:
	var site: RWJobSite = auto_free(RWJobSite.new())
	add_child(site)
	for t in ["T3", "T7", "T10"]:
		site._show(_state(_job(t)))
		var m := _model(t)
		var shown: Dictionary = site.displayed_state()["house"]
		assert_dict(shown).is_equal({"houseType": t, "widthM": float(m.widthM), "depthM": float(m.depthM),
			"floorHeightM": float(m.floorHeightM), "storeys": int(m.storeys), "roofForm": m.roofForm,
			"wallFinish": m.wallFinish})


func test_job_site_shows_no_house_once_the_job_is_done() -> void:
	var site: RWJobSite = auto_free(RWJobSite.new())
	add_child(site)
	site._show(_state(_job("T3")))
	site._show(_state(_job("T3", "complete")))
	assert_dict(site.displayed_state()["house"]).is_empty()
