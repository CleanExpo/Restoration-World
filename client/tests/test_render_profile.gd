extends GdUnitTestSuite
## Render profiles on the live home base (docs/PLAN.md, "Render profiles"). The look audit checks every profile through
## RWHomeBase.apply_render_profile; this checks that the home base's own _ready applies the running renderer's profile,
## read back from the live scene through RWRenderProfile.live_setup (release review of e6b0ea3, P1).

const HOME_SCENE := "res://levels/l1_home_base/home_base.tscn"


func test_home_base_ready_applies_the_running_profile() -> void:
	var profile := RWRenderProfile.active()
	var spec: Dictionary = RWRenderProfile.PROFILES[profile]
	var home := (load(HOME_SCENE) as PackedScene).instantiate() as RWHomeBase
	add_child(home)
	var live := RWRenderProfile.live_setup(home, home.get_viewport())
	var envs: Array = live["environments"]
	assert_int(envs.size()).override_failure_message("the home base attached %d environments, not 1" % envs.size()).is_equal(1)
	if envs.size() == 1:
		assert_str((envs[0] as Environment).resource_path).is_equal(String(spec["environment"]))
	var want_probes := RWHomeBase.PROBE_ROOMS.size() if spec["reflection_probes"] else 0
	assert_int((live["probes"] as Array).size()).override_failure_message(
		"the home base attached %d reflection probes in the %s profile, not %d" % [(live["probes"] as Array).size(), profile, want_probes]
	).is_equal(want_probes)
	assert_int(live["msaa_3d"]).is_equal(int(spec["msaa_3d"]))
	home.free()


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
	assert_int((full["probes"] as Array).size()).is_equal(RWHomeBase.PROBE_ROOMS.size())
