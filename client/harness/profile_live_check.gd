extends SceneTree
## The home base's own _ready applies the running renderer's render profile, exactly (docs/PLAN.md, "Render profiles").
## Run once per renderer, as CI does:
##   <godot> --headless --path client --script res://harness/profile_live_check.gd -- --expect=desktop --control --rw-service=offline:
##   <godot> --headless --rendering-method mobile --path client --script res://harness/profile_live_check.gd -- --expect=mobile --control --rw-service=offline:
## --rw-service=offline: is required (exit 2 without it): every request the home base makes then fails before a socket
## opens, so its start-up does not depend on the network (release review of a743387: in a sandbox with HTTP blocked the
## dump differed). It starts the real home base scene in the tree (so its _ready runs), waits until the start-up has
## finished (the opening camera move has arrived), then checks three things:
##   1. the engine runs the profile's own renderer: RenderingServer's method equals the profile's rendering_method,
##      exactly (release review of 0f47964, P1: a mapping of "anything but Forward+" let Compatibility pass as mobile);
##   2. RWRenderProfile.live_findings: what _ready attached against the profile's feature list;
##   3. the full state: RWRenderState.state_dump (harness/render_state.gd), every readable property of every node in the
##      whole running scene tree (the root window, the autoloads and the home base), of every resource they reach, of
##      every engine singleton, and every project setting, byte for byte against the committed
##      harness/expected/render_state_<profile>.txt. Nothing is picked and nothing is filtered by usage, so a value the
##      profile does not name fails too (release reviews of 0f47964, 9048b9a and 8b4ba47, P1: a nested environment, a
##      hidden world, fog density and 3D scaling had each passed a hand-picked manifest; a743387, P1: a value Godot does
##      not save, the root viewport's global canvas transform, had passed a dump of saved values).
## --control then plants faults in the live tree, one at a time, and each must fail check 3 (and check 1 or 2 where
## named); the tree is restored after each, and the dump must match again at the end.
## --dump-to=<file> writes the live dump to that file (to review a new snapshot); it never writes the committed one.
## Exit 0 = pass, 1 = a check failed or a control was not caught, 2 = could not run.

const HOME_SCENE := "res://levels/l1_home_base/home_base.tscn"
## The service address the check requires: not http or https, so every request fails inside HTTPRequest.request before
## a socket opens, the same way on every machine and in a sandbox without a network.
const OFFLINE_SERVICE := "offline:"
const START_LIMIT_MS := 20000


func _initialize() -> void:
	_run()


func _run() -> void:
	var expect := ""
	var control := false
	var dump_to := ""
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--expect="):
			expect = a.trim_prefix("--expect=")
		elif a == "--control":
			control = true
		elif a.begins_with("--dump-to="):
			dump_to = a.trim_prefix("--dump-to=")
	if not RWRenderProfile.PROFILES.has(expect):
		printerr("usage: ... --script res://harness/profile_live_check.gd -- --expect=<",
			"|".join(PackedStringArray(RWRenderProfile.PROFILES.keys())), "> [--control] [--dump-to=<file>]")
		quit(2)
		return
	var spec: Dictionary = RWRenderProfile.PROFILES[expect]
	var want_path := RWRenderState.expected_state_path(expect)
	if not FileAccess.file_exists(want_path):
		printerr("the expected state dump %s is missing" % want_path)
		quit(2)
		return
	if load("res://core/boot.gd").user_arg("--rw-service=") != OFFLINE_SERVICE:
		printerr("run with --rw-service=%s: the home base then makes no network call (its requests fail before any " % OFFLINE_SERVICE,
			"socket opens), so the state it reaches does not depend on the network")
		quit(2)
		return
	var want := FileAccess.get_file_as_string(want_path)
	var home := (load(HOME_SCENE) as PackedScene).instantiate() as RWHomeBase
	# The start-up ends when the opening tilt-and-zoom arrives (home_base.gd _ready: refresh, then show_view). Its
	# camera_arrived is the first one; nothing else moves the camera before it.
	var started := [false]
	home.camera_arrived.connect(func() -> void: started[0] = true, CONNECT_ONE_SHOT)
	root.add_child(home)
	# The root joins the tree after _initialize returns; one frame later the home base is in it and its _ready has run.
	await process_frame
	if not home.is_inside_tree():
		printerr("the home base did not enter the scene tree, so its _ready did not run")
		quit(2)
		return
	var deadline := Time.get_ticks_msec() + START_LIMIT_MS
	while not started[0]:
		if Time.get_ticks_msec() > deadline:
			printerr("the home base start-up (refresh, then the opening camera move) did not finish within %d ms" % START_LIMIT_MS)
			quit(2)
			return
		await process_frame
	# One more frame: a node freed during the frame that ended the start-up (the refresh timer's request) is gone by the
	# start of the next, so the dump never sees a node on its way out.
	await process_frame
	var vp := home.get_viewport()
	var renderer := RenderingServer.get_current_rendering_method()
	if dump_to != "":
		var f := FileAccess.open(dump_to, FileAccess.WRITE)
		f.store_string(RWRenderState.state_dump(root, renderer))
		f.close()
		print("live state dump written to ", dump_to)
	var fails := _check(home, vp, renderer, spec, want, expect)
	var live := RWRenderProfile.live_setup(home, vp)
	print("profile %s on the live home base: %d environment, %d reflection probes, %d LightmapGI, %d static meshes, 3D MSAA %d (renderer %s)" % [expect,
		(live["environments"] as Array).size(), (live["probes"] as Array).size(), (live["lightmaps"] as Array).size(),
		(live["static_meshes"] as Array).size(), live["msaa_3d"], renderer])
	if fails.is_empty() and control:
		fails.append_array(_controls(home, vp, renderer, spec, want, expect))
	for f in fails:
		printerr("FAIL: ", f)
	if fails.is_empty():
		print("PROFILE LIVE CHECK: PASS")
		quit(0)
	else:
		print("PROFILE LIVE CHECK: FAIL (", fails.size(), " problems)")
		quit(1)


## Checks 1 to 3 on the home base as it is now. `renderer` is passed in so a control can stand in another renderer.
func _check(home: Node, vp: Viewport, renderer: String, spec: Dictionary, want: String, label: String) -> Array[String]:
	var out: Array[String] = []
	if renderer != String(spec["rendering_method"]):
		out.append("%s: the engine runs renderer %s, the profile is for %s" % [label, renderer, spec["rendering_method"]])
	out.append_array(RWRenderProfile.live_findings(RWRenderProfile.live_setup(home, vp), spec, RWHomeBase.roofed_rooms(), label))
	var got := RWRenderState.state_dump(home.get_tree().root, renderer)
	if got != want:
		var diff := RWRenderState.state_diff(want, got)
		var shown := diff.slice(0, 40)
		out.append("%s: the live state dump differs from %s%s%s" % [label, RWRenderState.expected_state_path(label),
			(":\n  " + "\n  ".join(PackedStringArray(shown))) if not diff.is_empty() else " (same lines, different order or count)",
			("\n  ... %d more lines" % (diff.size() - shown.size())) if diff.size() > shown.size() else ""])
	return out


## Each control: a name, a function that plants one fault in the live tree and returns a function that removes it, an
## optional renderer to stand in, and optional text one of the failures must contain (so a control aimed at check 1 or 2
## proves that check fires, not only the dump). Every control must fail the state dump comparison.
func _controls(home: Node, vp: Viewport, renderer: String, spec: Dictionary, want: String, label: String) -> Array[String]:
	var out: Array[String] = []
	var world := home.get_node("World")
	var deep: Node = world.get_child(world.get_child_count() - 1)  # a placed model, inside the world
	var wall := _first_wall(world)
	var other := RWRenderProfile.MOBILE if label == RWRenderProfile.DESKTOP else RWRenderProfile.DESKTOP
	var controls := [
		["second environment nested inside the world", func() -> Callable:
			var we := WorldEnvironment.new()
			we.environment = load(spec["environment"])
			deep.add_child(we)
			return func() -> void: we.free(), renderer, "2 environments attached"],
		["a LightmapGI nested inside the world", func() -> Callable: return _add(deep, LightmapGI.new())],
		["a VoxelGI nested inside the world", func() -> Callable: return _add(deep, VoxelGI.new())],
		["a volumetric FogVolume nested inside the world", func() -> Callable: return _add(deep, FogVolume.new())],
		["an extra OmniLight3D nested inside the world", func() -> Callable: return _add(deep, OmniLight3D.new())],
		["a GPUParticles3D nested inside the world", func() -> Callable: return _add(deep, GPUParticles3D.new())],
		["a reflection probe nested inside the world", func() -> Callable:
			var p := ReflectionProbe.new()
			p.interior = true
			p.box_projection = true
			return _add(deep, p), renderer, "reflection probe"],
		["the viewport's 3D MSAA changed", func() -> Callable:
			var was := vp.msaa_3d
			vp.msaa_3d = Viewport.MSAA_8X if was != Viewport.MSAA_8X else Viewport.MSAA_2X
			return func() -> void: vp.msaa_3d = was],
		["screen-space AA turned on", func() -> Callable:
			var was := vp.screen_space_aa
			vp.screen_space_aa = Viewport.SCREEN_SPACE_AA_FXAA
			return func() -> void: vp.screen_space_aa = was],
		["SSAO switched on in the live environment", func() -> Callable:
			var env := (home.get_node("Environment") as WorldEnvironment).environment
			var was := env.ssao_enabled
			env.ssao_enabled = not was
			return func() -> void: env.ssao_enabled = was],
		["the camera given its own environment", func() -> Callable:
			var cam := home.get_node("Camera") as Camera3D
			cam.environment = Environment.new()
			return func() -> void: cam.environment = null],
		["the sun taken away", func() -> Callable: return _detach(home.get_node("Sun"))],
		["the environment taken away", func() -> Callable: return _detach(home.get_node("Environment"))],
		["the world hidden (visible = false on World)", func() -> Callable:
			world.visible = false
			return func() -> void: world.visible = true],
		["the home base hidden", func() -> Callable:
			(home as Node3D).visible = false
			return func() -> void: (home as Node3D).visible = true],
		["the home base moved 1 m", func() -> Callable:
			var was := (home as Node3D).position
			(home as Node3D).position.x += 1.0
			return func() -> void: (home as Node3D).position = was],
		["the sun hidden", func() -> Callable:
			var sun := home.get_node("Sun") as Node3D
			sun.visible = false
			return func() -> void: sun.visible = true],
		["a model hidden deep inside the world", func() -> Callable:
			var was := (deep as Node3D).visible
			(deep as Node3D).visible = not was
			return func() -> void: (deep as Node3D).visible = was],
		["the sun's energy changed", func() -> Callable:
			var sun := home.get_node("Sun") as DirectionalLight3D
			var was := sun.light_energy
			sun.light_energy = was + 0.5
			return func() -> void: sun.light_energy = was],
		# Values no hand-picked list held (release review of 8b4ba47, P1: fog density and 3D scaling had passed).
		["the live environment's fog density changed", func() -> Callable:
			var env := (home.get_node("Environment") as WorldEnvironment).environment
			var was := env.fog_density
			env.fog_density = 0.0 if was != 0.0 else 0.01
			return func() -> void: env.fog_density = was],
		["the viewport's 3D scaling changed", func() -> Callable:
			var was := vp.scaling_3d_scale
			vp.scaling_3d_scale = 0.25 if was != 0.25 else 0.5
			return func() -> void: vp.scaling_3d_scale = was],
		["a wall material's colour changed", func() -> Callable:
			var mat := wall.get_surface_override_material(0) as BaseMaterial3D
			var was := mat.albedo_color
			mat.albedo_color = Color(1, 0, 1)
			return func() -> void: mat.albedo_color = was],
		["a wall moved 1 cm", func() -> Callable:
			var was := wall.position
			wall.position.x += 0.01
			return func() -> void: wall.position = was],
		["a mesh's normals changed in place", func() -> Callable: return _flip_normals(wall.mesh as ArrayMesh),
			renderer, '"vertex_data": "bytes('],
		["an environment added outside the home base", func() -> Callable:
			var we := WorldEnvironment.new()
			we.environment = Environment.new()
			return _add(home.get_tree().root, we)],
		["a fallback environment set on the world", func() -> Callable:
			var world3d := vp.world_3d
			var was := world3d.fallback_environment
			world3d.fallback_environment = Environment.new()
			return func() -> void: world3d.fallback_environment = was],
		# Values no saved-property dump held (release review of a743387, P1: a usage-0 property had passed), a project
		# setting and an engine singleton.
		["the root viewport's global canvas transform moved", func() -> Callable:
			var top := home.get_tree().root
			var was := top.global_canvas_transform
			top.global_canvas_transform = Transform2D(0.0, Vector2(100.0, 0.0))
			return func() -> void: top.global_canvas_transform = was],
		["a project setting changed at run time", func() -> Callable:
			var key := "rendering/environment/defaults/default_clear_color"
			var was: Variant = ProjectSettings.get_setting(key)
			ProjectSettings.set_setting(key, Color(1, 0, 1))
			return func() -> void: ProjectSettings.set_setting(key, was)],
		["an engine singleton value changed", func() -> Callable:
			var was := ThemeDB.fallback_font_size
			ThemeDB.fallback_font_size = was + 4
			return func() -> void: ThemeDB.fallback_font_size = was],
	]
	var probes: Array = RWRenderProfile.live_setup(home, vp)["probes"]
	if not probes.is_empty():
		var p0 := probes[0] as ReflectionProbe
		controls.append(["a reflection probe taken away", func() -> Callable: return _detach(p0)])
		controls.append(["a reflection probe moved 1 m", func() -> Callable:
			var was := p0.position
			p0.position.x += 1.0
			return func() -> void: p0.position = was])
		controls.append(["a reflection probe at half its room's size", func() -> Callable:
			var was := p0.size
			p0.size = was * 0.5
			return func() -> void: p0.size = was])
		controls.append(["a reflection probe made exterior", func() -> Callable:
			p0.interior = false
			return func() -> void: p0.interior = true])
		controls.append(["a reflection probe without box projection", func() -> Callable:
			p0.box_projection = false
			return func() -> void: p0.box_projection = true])
	# The bake. A missing LightmapGI and a static mesh left out of the bake are planted by the look audit's controls, on
	# a copy: a LightmapGI that leaves the tree and comes back keeps its light data but loses every user (Godot 4.7.2,
	# seen 14 Nov 2026), so it cannot be taken away and put back here.
	var lms: Array = RWRenderProfile.live_setup(home, vp)["lightmaps"]
	if lms.size() == 1:
		var lm0 := lms[0] as LightmapGI
		var data := lm0.light_data
		controls.append(["the LightmapGI's light data removed", func() -> Callable:
			lm0.light_data = null
			return func() -> void: lm0.light_data = data, renderer, "no light data"])
		controls.append(["the LightmapGI's light data an unsaved copy", func() -> Callable:
			lm0.light_data = data.duplicate()
			return func() -> void: lm0.light_data = data, renderer, "light data is <unsaved>"])
	# The renderer controls plant nothing in the tree; they stand another renderer in for the running one.
	var nothing := func() -> Callable:
		return Callable()
	for r in [String(RWRenderProfile.PROFILES[other]["rendering_method"]), "gl_compatibility"]:
		controls.append(["the renderer %s instead of %s" % [r, renderer], nothing, r, "the engine runs renderer " + r])
	var caught := 0
	for c in controls:
		var cname: String = c[0]
		var as_renderer: String = c[2] if c.size() > 2 else renderer
		var undo: Callable = (c[1] as Callable).call()
		var got := RWRenderState.state_dump(home.get_tree().root, as_renderer)
		var found := _check(home, vp, as_renderer, spec, want, label)
		var must: String = c[3] if c.size() > 3 else ""
		if got == want or found.is_empty() or (must != "" and not "\n".join(PackedStringArray(found)).contains(must)):
			out.append("%s: control not caught: %s" % [label, cname])
		else:
			caught += 1
			print("  control %s: caught" % cname)
		if undo.is_valid():
			undo.call()
	var after := _check(home, vp, renderer, spec, want, label)
	if not after.is_empty():
		out.append("%s: the live tree did not match again after the controls: %s" % [label, "; ".join(PackedStringArray(after))])
	print("%s: %d of %d controls caught" % [label, caught, controls.size()])
	return out


## The first wall piece in the world: a MeshInstance3D named wall_2 with a material override, from the room kit.
func _first_wall(world: Node) -> MeshInstance3D:
	for n in RWRenderProfile.tree_nodes(world):
		if n is MeshInstance3D and n.name == "wall_2" and (n as MeshInstance3D).get_surface_override_material(0) is BaseMaterial3D:
			return n as MeshInstance3D
	push_error("no wall_2 piece with a material override in the world")
	return null


## Turns the normals of a mesh's first surface around, keeping its positions and every other field, so only the packed
## vertex bytes change. Returns the undo.
func _flip_normals(mesh: ArrayMesh) -> Callable:
	var saved: Array = mesh.get("_surfaces")
	var arrays := mesh.surface_get_arrays(0)
	var normals: PackedVector3Array = arrays[Mesh.ARRAY_NORMAL]
	for k in normals.size():
		normals[k] = -normals[k]
	arrays[Mesh.ARRAY_NORMAL] = normals
	var tmp := ArrayMesh.new()
	tmp.add_surface_from_arrays(mesh.surface_get_primitive_type(0), arrays, [], {}, mesh.surface_get_format(0))
	var changed: Array = saved.duplicate(true)
	(changed[0] as Dictionary)["vertex_data"] = (tmp.get("_surfaces")[0] as Dictionary)["vertex_data"]
	mesh.clear_surfaces()
	mesh.set("_surfaces", changed)
	return func() -> void:
		mesh.clear_surfaces()
		mesh.set("_surfaces", saved)


func _add(parent: Node, n: Node) -> Callable:
	parent.add_child(n)
	return func() -> void: n.free()


func _detach(n: Node) -> Callable:
	var parent := n.get_parent()
	var at := n.get_index()
	parent.remove_child(n)
	return func() -> void:
		parent.add_child(n)
		parent.move_child(n, at)
