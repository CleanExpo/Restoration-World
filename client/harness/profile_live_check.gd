extends SceneTree
## The home base's own _ready applies the running renderer's render profile, exactly (docs/PLAN.md, "Render profiles").
## Run once per renderer, as CI does:
##   <godot> --headless --path client --script res://harness/profile_live_check.gd -- --expect=desktop --control
##   <godot> --headless --rendering-method mobile --path client --script res://harness/profile_live_check.gd -- --expect=mobile --control
## It starts the real home base scene in the tree (so its _ready runs), then checks three things:
##   1. the engine runs the profile's own renderer: RenderingServer's method equals the profile's rendering_method,
##      exactly (release review of 0f47964, P1: a mapping of "anything but Forward+" let Compatibility pass as mobile);
##   2. RWRenderProfile.live_findings: what _ready attached against the profile's feature list;
##   3. the closed world: RWRenderProfile.manifest of the whole home base, byte for byte against the committed
##      harness/expected/render_manifest_<profile>.txt. Every render-affecting node anywhere in the tree is in it, so a
##      node the profile does not list fails (release review of 0f47964, P1: a nested second environment had passed).
##      It also names every switched-off node and every node above a render node (release review of 9048b9a, P1:
##      hiding the world had passed). Named limit: where visible meshes sit; the scene audit owns that.
## --control then plants faults in the live tree, one at a time, and each must fail check 3 (and check 1 or 2 where
## named); the tree is restored after each, and the manifest must match again at the end.
## Exit 0 = pass, 1 = a check failed or a control was not caught, 2 = could not run.

const HOME_SCENE := "res://levels/l1_home_base/home_base.tscn"


func _initialize() -> void:
	_run()


func _run() -> void:
	var expect := ""
	var control := false
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--expect="):
			expect = a.trim_prefix("--expect=")
		elif a == "--control":
			control = true
	if not RWRenderProfile.PROFILES.has(expect):
		printerr("usage: ... --script res://harness/profile_live_check.gd -- --expect=<",
			"|".join(PackedStringArray(RWRenderProfile.PROFILES.keys())), "> [--control]")
		quit(2)
		return
	var spec: Dictionary = RWRenderProfile.PROFILES[expect]
	var want_path := RWRenderProfile.expected_manifest_path(expect)
	if not FileAccess.file_exists(want_path):
		printerr("the expected render manifest %s is missing" % want_path)
		quit(2)
		return
	var want := FileAccess.get_file_as_string(want_path)
	var home := (load(HOME_SCENE) as PackedScene).instantiate() as RWHomeBase
	root.add_child(home)
	# The root joins the tree after _initialize returns; one frame later the home base is in it and its _ready has run.
	await process_frame
	if not home.is_inside_tree():
		printerr("the home base did not enter the scene tree, so its _ready did not run")
		quit(2)
		return
	var vp := home.get_viewport()
	var renderer := RenderingServer.get_current_rendering_method()
	var fails := _check(home, vp, renderer, spec, want, expect)
	var live := RWRenderProfile.live_setup(home, vp)
	print("profile %s on the live home base: %d environment, %d reflection probes, 3D MSAA %d (renderer %s)" % [expect,
		(live["environments"] as Array).size(), (live["probes"] as Array).size(), live["msaa_3d"], renderer])
	if not fails.is_empty():
		print("live render manifest:\n", RWRenderProfile.manifest(home, vp, renderer), "(end)")
	elif control:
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
	var got := RWRenderProfile.manifest(home, vp, renderer)
	if got != want:
		var diff := RWRenderProfile.manifest_diff(want, got)
		out.append("%s: the live render manifest differs from %s%s" % [label, RWRenderProfile.expected_manifest_path(label),
			(":\n  " + "\n  ".join(PackedStringArray(diff))) if not diff.is_empty() else " (same lines, different order or count)"])
	return out


## Each control: a name, a function that plants one fault in the live tree and returns a function that removes it, an
## optional renderer to stand in, and optional text one of the failures must contain (so a control aimed at check 1 or 2
## proves that check fires, not only the manifest). Every control must fail the manifest comparison.
func _controls(home: Node, vp: Viewport, renderer: String, spec: Dictionary, want: String, label: String) -> Array[String]:
	var out: Array[String] = []
	var world := home.get_node("World")
	var deep: Node = world.get_child(world.get_child_count() - 1)  # a placed model, inside the world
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
		["a node of a class the manifest has no property list for (GPUParticles3D)", func() -> Callable: return _add(deep, GPUParticles3D.new())],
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
			(home as Node3D).position.x += 1.0
			return func() -> void: (home as Node3D).position.x -= 1.0],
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
	]
	var probes: Array = RWRenderProfile.live_setup(home, vp)["probes"]
	if not probes.is_empty():
		var p0 := probes[0] as ReflectionProbe
		controls.append(["a reflection probe taken away", func() -> Callable: return _detach(p0)])
		controls.append(["a reflection probe moved 1 m", func() -> Callable:
			p0.position.x += 1.0
			return func() -> void: p0.position.x -= 1.0])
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
		var got := RWRenderProfile.manifest(home, vp, as_renderer)
		var found := _check(home, vp, as_renderer, spec, want, label)
		var must: String = c[3] if c.size() > 3 else ""
		if got == want or found.is_empty() or (must != "" and not "
".join(PackedStringArray(found)).contains(must)):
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
