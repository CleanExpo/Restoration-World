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


## The one walker reads the whole tree: a node several levels down, and an internal child, are both found; inert classes
## are skipped by exact class name.
func test_render_nodes_reads_the_whole_tree() -> void:
	var root := auto_free(Node3D.new()) as Node3D
	var mid := Node3D.new()
	var leaf := MeshInstance3D.new()
	root.add_child(mid)
	mid.add_child(leaf)
	var nested := WorldEnvironment.new()
	leaf.add_child(nested)
	var hidden := OmniLight3D.new()
	mid.add_child(hidden, false, Node.INTERNAL_MODE_BACK)
	var found := RWRenderProfile.render_nodes(root)
	assert_array(found).contains_exactly_in_any_order([nested, hidden])
	var vp := auto_free(SubViewport.new()) as SubViewport
	assert_int((RWRenderProfile.live_setup(root, vp)["environments"] as Array).size()).is_equal(1)


## A node of a class the manifest has no property list for is still written down, by path and class.
func test_manifest_writes_down_an_unknown_class() -> void:
	var root := auto_free(Node3D.new()) as Node3D
	var vp := auto_free(SubViewport.new()) as SubViewport
	var bare := RWRenderProfile.manifest(root, vp, "mobile")
	assert_str(bare).is_equal("renderer mobile\nviewport msaa_3d=0 screen_space_aa=0 use_taa=false\n")
	var p := GPUParticles3D.new()
	p.name = "Sparks"
	var holder := Node3D.new()
	holder.name = "Holder"
	root.add_child(holder)
	holder.add_child(p)
	assert_str(RWRenderProfile.manifest(root, vp, "mobile")).contains("\nnode Holder/Sparks GPUParticles3D\n")


## Rounding writes -0 as 0, so a value that crosses zero by a rounding error does not change the manifest.
func test_manifest_numbers_do_not_print_negative_zero() -> void:
	assert_str(RWRenderProfile._f(-0.0001)).is_equal("0.000")
	assert_str(RWRenderProfile._f(1.23456)).is_equal("1.235")


## A switched-off node of any class is written down, inert ones included, and so is every node above a render node.
## A generated name ("@Class@n") is written as its child index, so the manifest does not depend on a counter.
func test_manifest_writes_down_hidden_nodes_and_render_parents() -> void:
	var root := auto_free(Node3D.new()) as Node3D
	var vp := auto_free(SubViewport.new()) as SubViewport
	var world := Node3D.new()
	world.name = "World"
	root.add_child(world)
	var mesh := MeshInstance3D.new()
	mesh.name = "Wall"
	world.add_child(mesh)
	var light := OmniLight3D.new()
	light.name = "Lamp"
	world.add_child(light)
	var unnamed := Node3D.new()
	world.add_child(unnamed)  # Godot names it "@Node3D@<n>"
	var before := RWRenderProfile.manifest(root, vp, "mobile")
	assert_str(before).contains("\nparent World Node3D transform=")
	assert_str(before).contains("\nparent . Node3D transform=")
	assert_str(before).not_contains("hidden")
	mesh.visible = false
	assert_str(RWRenderProfile.manifest(root, vp, "mobile")).contains("\nhidden World/Wall MeshInstance3D\n")
	mesh.visible = true
	unnamed.visible = false
	assert_str(RWRenderProfile.manifest(root, vp, "mobile")).contains("\nhidden World/#2 Node3D\n")
	unnamed.visible = true
	world.position.x = 1.0
	assert_str(RWRenderProfile.manifest(root, vp, "mobile")).is_not_equal(before)
