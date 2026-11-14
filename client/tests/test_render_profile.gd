extends GdUnitTestSuite
## Render profiles (docs/PLAN.md, "Render profiles"). The look audit compares what RWHomeBase.apply_render_profile attaches
## with every profile, and harness/profile_live_check.gd compares what _ready attaches under each renderer, both through
## RWRenderProfile.live_findings against RWHomeBase.roofed_rooms. These pin the two things both of them trust; the mobile
## profile's attached bake (its LightmapGI, data file and users) is read the same way.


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
	assert_int((empty["lightmaps"] as Array).size()).is_equal(0)
	assert_int((empty["static_meshes"] as Array).size()).is_equal(0)
	assert_int(empty["msaa_3d"]).is_equal(Viewport.MSAA_4X)
	node.add_child(RWHomeBase.build_environment(RWRenderProfile.MOBILE))
	for probe in RWHomeBase.build_reflection_probes(RWRenderProfile.MOBILE):
		node.add_child(probe)
	var hb := RWHomeBase.new()
	node.add_child(hb.build_baked_world())
	hb.free()
	var full := RWRenderProfile.live_setup(node, vp)
	assert_int((full["environments"] as Array).size()).is_equal(1)
	assert_int((full["probes"] as Array).size()).is_equal(4)
	assert_int((full["lightmaps"] as Array).size()).is_equal(1)
	assert_int((full["static_meshes"] as Array).size()).is_greater(0)
	assert_array(RWRenderProfile.live_findings(full, RWRenderProfile.PROFILES[RWRenderProfile.MOBILE],
		RWHomeBase.roofed_rooms(), "mobile")).is_empty()


## The one walker reads the whole tree: a node several levels down, and an internal child, are both found.
func test_tree_nodes_reads_the_whole_tree() -> void:
	var root := auto_free(Node3D.new()) as Node3D
	var mid := Node3D.new()
	var leaf := MeshInstance3D.new()
	root.add_child(mid)
	mid.add_child(leaf)
	var nested := WorldEnvironment.new()
	leaf.add_child(nested)
	var internal := OmniLight3D.new()
	mid.add_child(internal, false, Node.INTERNAL_MODE_BACK)
	var ids := RWRenderProfile.tree_nodes(root).map(func(n: Node) -> int: return n.get_instance_id())
	assert_array(ids).contains_exactly_in_any_order([root, mid, leaf, nested, internal].map(func(n: Node) -> int:
		return n.get_instance_id()))
	var vp := auto_free(SubViewport.new()) as SubViewport
	assert_int((RWRenderProfile.live_setup(root, vp)["environments"] as Array).size()).is_equal(1)


## The dump writes every readable value that is not its default, of the nodes and of the resources they reach, so a
## value no list names changes it: fog density inside an environment, a material's colour, a hidden mesh. Setting a
## value back to its default takes its line away again.
func test_state_dump_writes_values_no_list_names() -> void:
	var root := auto_free(Node3D.new()) as Node3D
	add_child(root)
	var we := WorldEnvironment.new()
	we.name = "Env"
	we.environment = Environment.new()
	root.add_child(we)
	var box := MeshInstance3D.new()
	box.name = "Box"
	box.mesh = BoxMesh.new()
	var mat := StandardMaterial3D.new()
	box.material_override = mat
	root.add_child(box)
	var first := _dump(root, "mobile")
	assert_str(first).starts_with("renderer mobile\nnode . Node3D\n")
	assert_str(first).contains("\nnode Env WorldEnvironment\n")
	assert_str(first).contains("\nEnv .environment=R")
	assert_str(first).contains(" Environment \"\"\n")
	var density := we.environment.fog_density
	we.environment.fog_density = 0.5
	assert_str(_dump(root, "mobile")).contains(" .fog_density=0.5\n")
	we.environment.fog_density = density
	assert_str(_dump(root, "mobile")).is_equal(first)
	mat.albedo_color = Color(1, 0, 1)
	assert_str(_dump(root, "mobile")).contains(" .albedo_color=(1.0,0.0,1.0,1.0)\n")
	box.visible = false
	assert_str(_dump(root, "mobile")).contains("\nBox .visible=false\n")


## A resource two nodes share is written once, under one label, and a generated node name ("@Class@n") is written as
## its child index, so the dump does not depend on a counter.
func test_state_dump_labels_shared_resources_once_and_generated_names_by_index() -> void:
	var root := auto_free(Node3D.new()) as Node3D
	add_child(root)
	var shared := BoxMesh.new()
	for i in 2:
		var mi := MeshInstance3D.new()
		mi.mesh = shared
		root.add_child(mi)  # Godot names each "@MeshInstance3D@<n>"
	var dump := _dump(root, "forward_plus")
	var mesh_lines := RegEx.create_from_string("\\n#[01] \\.mesh=(R\\d+)\\n").search_all(dump)
	assert_int(mesh_lines.size()).is_equal(2)
	assert_str(mesh_lines[0].get_string(1)).is_equal(mesh_lines[1].get_string(1))
	assert_int(dump.count(" BoxMesh \"\"\n")).is_equal(1)
	assert_str(dump).contains("\nnode #0 MeshInstance3D\n")
	assert_str(dump).contains("\nnode #1 MeshInstance3D\n")


## A mesh made at run time has no file to compare with, so its vertex bytes are written as length and sha256; editing
## them changes the dump.
func test_state_dump_writes_run_time_vertex_bytes() -> void:
	var root := auto_free(Node3D.new()) as Node3D
	add_child(root)
	var arrays := BoxMesh.new().get_mesh_arrays()
	var am := ArrayMesh.new()
	am.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arrays)
	var mi := MeshInstance3D.new()
	mi.mesh = am
	root.add_child(mi)
	var first := _dump(root, "mobile")
	assert_str(first).contains("\"vertex_data\": \"bytes(n=")
	assert_str(first).not_contains("as-imported")
	var normals: PackedVector3Array = arrays[Mesh.ARRAY_NORMAL]
	normals[0] = -normals[0]
	arrays[Mesh.ARRAY_NORMAL] = normals
	am.clear_surfaces()
	am.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arrays)
	assert_str(_dump(root, "mobile")).is_not_equal(first)


## A mesh loaded from an imported file, unchanged, is "as-imported", and its resource line carries the file's sha256.
func test_state_dump_marks_imported_meshes_as_imported() -> void:
	var root := auto_free(Node3D.new()) as Node3D
	add_child(root)
	var scene := (load("res://assets/kit/wall_2.glb") as PackedScene).instantiate()
	root.add_child(scene)
	var dump := _dump(root, "mobile")
	assert_str(dump).contains("\"vertex_data\": \"as-imported\"")
	assert_str(dump).not_contains("\"vertex_data\": \"bytes(")
	assert_bool(RegEx.create_from_string("\\nresource R\\d+ ArrayMesh \"res://assets/kit/wall_2\\.glb::\\w+\" file=[0-9a-f]{16}\\n")
		.search(dump) != null).is_true()


## Floats round to 0.00001 and -0 is written as 0.
func test_state_dump_numbers_round_and_do_not_print_negative_zero() -> void:
	assert_str(RWRenderState._f(-0.000001)).is_equal(RWRenderState._f(0.0))
	assert_str(RWRenderState._f(1.234567)).is_equal("1.23457")
	assert_str(RWRenderState._f(0.5)).is_equal("0.5")


## A text file hashes the same with CRLF or LF line ends (a Windows checkout and a Linux one); no file, no hash.
func test_file_sha_reads_crlf_as_lf() -> void:
	var lf := "user://render_profile_test_lf.tres"
	var crlf := "user://render_profile_test_crlf.tres"
	var f := FileAccess.open(lf, FileAccess.WRITE)
	f.store_string("a = 1\nb = 2\n")
	f.close()
	f = FileAccess.open(crlf, FileAccess.WRITE)
	f.store_string("a = 1\r\nb = 2\r\n")
	f.close()
	assert_str(RWRenderState._file_sha(lf, {})).is_equal(RWRenderState._file_sha(crlf, {}))
	assert_str(RWRenderState._file_sha(lf, {})).starts_with(" file=")
	assert_str(RWRenderState._file_sha("", {})).is_equal("")
	DirAccess.remove_absolute(lf)
	DirAccess.remove_absolute(crlf)


## A value Godot does not save (usage without STORAGE, so a stored-property dump missed it) is written: the round-6
## finding, Viewport.global_canvas_transform, moves every canvas layer.
func test_state_dump_reads_values_that_are_not_saved() -> void:
	var root := auto_free(Node.new()) as Node
	add_child(root)
	var vp := SubViewport.new()
	vp.name = "Sub"
	root.add_child(vp)
	var usage := -1
	for p in vp.get_property_list():
		if p["name"] == "global_canvas_transform":
			usage = int(p["usage"])
	assert_bool(usage >= 0 and not (usage & PROPERTY_USAGE_STORAGE)).is_true()
	var first := _dump(root, "mobile")
	vp.global_canvas_transform = Transform2D(0.0, Vector2(100.0, 0.0))
	assert_str(_dump(root, "mobile")).contains("\nSub .global_canvas_transform=(1.0,0.0,0.0,1.0,100.0,0.0)\n")
	vp.global_canvas_transform = Transform2D.IDENTITY
	assert_str(_dump(root, "mobile")).is_equal(first)


## Every engine singleton is written, ProjectSettings among them, so a project setting or a singleton value changed at
## run time changes the dump; changing it back restores it.
func test_state_dump_writes_singletons_and_project_settings() -> void:
	var root := auto_free(Node.new()) as Node
	add_child(root)
	var first := _dump(root, "mobile")
	for sname in Engine.get_singleton_list():
		assert_str(first).contains("\nsingleton %s " % sname)
	assert_str(first).contains("\nsingleton:ProjectSettings .application/config/name=\"Restoration World\"\n")
	var key := "rendering/environment/defaults/default_clear_color"
	var was: Variant = ProjectSettings.get_setting(key)
	ProjectSettings.set_setting(key, Color(1, 0, 1))
	assert_str(_dump(root, "mobile")).contains("\nsingleton:ProjectSettings .%s=(1.0,0.0,1.0,1.0)\n" % key)
	ProjectSettings.set_setting(key, was)
	var size := ThemeDB.fallback_font_size
	ThemeDB.fallback_font_size = size + 4
	assert_str(_dump(root, "mobile")).contains("\nsingleton:ThemeDB .fallback_font_size=%d\n" % (size + 4))
	ThemeDB.fallback_font_size = size
	assert_str(_dump(root, "mobile")).is_equal(first)


## The editor's inspector headers (categories, groups, subgroups) are names, not values, and are not written; a value
## Godot derives (global_position) is.
func test_state_dump_skips_inspector_headers_only() -> void:
	var root := auto_free(Node3D.new()) as Node3D
	add_child(root)
	var dump := _dump(root, "mobile")
	var headers := 0
	for p in root.get_property_list():
		if int(p["usage"]) & RWRenderState.HEADER_USAGE:
			headers += 1
			assert_str(dump).not_contains("\n. .%s=" % p["name"])
	assert_int(headers).is_greater(0)
	root.position = Vector3(1, 2, 3)
	assert_str(_dump(root, "mobile")).contains("\n. .global_position=(1.0,2.0,3.0)\n")


## The exclusion table holds exactly the values measured to change between identical runs, and covers subclasses.
func test_excluded_values_are_the_measured_ones() -> void:
	assert_array(RWRenderState.EXCLUDED.keys()).contains_exactly(["Timer.time_left"])
	var t := auto_free(Timer.new()) as Timer
	assert_bool(RWRenderState.excluded(t, "time_left")).is_true()
	assert_bool(RWRenderState.excluded(t, "wait_time")).is_false()
	assert_bool(RWRenderState.excluded(auto_free(Node.new()) as Node, "time_left")).is_false()


## RWRenderState.state_dump without the metadata gdUnit keeps on the Engine singleton while a test runs (the line of its
## last assert, its failure flag): that changes with every assert, and is not there when the game runs.
func _dump(top: Node, renderer: String) -> String:
	var keep := PackedStringArray()
	for line in RWRenderState.state_dump(top, renderer).split("\n"):
		if not line.begins_with("singleton:Engine .metadata/"):
			keep.append(line)
	return "\n".join(keep)
