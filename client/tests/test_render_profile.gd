extends GdUnitTestSuite
## Render profiles (docs/PLAN.md, "Render profiles"). The look audit compares what RWHomeBase.apply_render_profile attaches
## with every profile, and harness/profile_live_check.gd compares what _ready attaches under each renderer, both through
## RWRenderProfile.live_findings against RWHomeBase.roofed_rooms. These pin the two things both of them trust.


## The rooms are the four rooms under the ceiling, each on its own floor area, written out by hand from the plan
## (home_base.gd AREAS and ROOF), so a fault in roofed_rooms() cannot move the builder and the checks together.
func test_roofed_rooms_are_the_four_rooms_under_the_ceiling() -> void:
	var want := {
		"office": AABB(Vector3(0, 0, 0), Vector3(4, 3, 4)),
		"equipment-bay": AABB(Vector3(4, 0, 0), Vector3(4, 3, 4)),
		"dispatch": AABB(Vector3(0, 0, 4), Vector3(4, 3, 2)),
		"drying-storage": AABB(Vector3(4, 0, 4), Vector3(4, 3, 2)),
	}
	var got := RWHomeBase.roofed_rooms()
	assert_array(got.keys()).contains_exactly_in_any_order(want.keys())
	for room in want:
		var box: Variant = got.get(room)  # a missing room must fail the assertion, not stop the script
		assert_bool(box is AABB and (box as AABB).is_equal_approx(want[room])).override_failure_message(
			"room %s is %s, not %s" % [room, box, want[room]]).is_true()


func test_live_setup_reads_only_what_a_node_holds() -> void:
	var node := auto_free(Node3D.new()) as Node3D
	var vp := auto_free(SubViewport.new()) as SubViewport
	vp.msaa_3d = Viewport.MSAA_4X
	var empty := RWRenderProfile.live_setup(node, vp)
	assert_int((empty["environments"] as Array).size()).is_equal(0)
	assert_int((empty["probes"] as Array).size()).is_equal(0)
	assert_int(empty["msaa_3d"]).is_equal(Viewport.MSAA_4X)
	node.add_child(RWHomeBase.build_environment(RWRenderProfile.MOBILE))
	for probe in RWHomeBase.build_reflection_probes(RWRenderProfile.MOBILE):
		node.add_child(probe)
	var full := RWRenderProfile.live_setup(node, vp)
	assert_int((full["environments"] as Array).size()).is_equal(1)
	assert_int((full["probes"] as Array).size()).is_equal(4)
	assert_array(RWRenderProfile.live_findings(full, RWRenderProfile.PROFILES[RWRenderProfile.MOBILE],
		RWHomeBase.roofed_rooms(), "mobile")).is_empty()
