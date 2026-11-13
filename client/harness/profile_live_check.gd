extends SceneTree
## The home base's own _ready applies the running renderer's render profile, exactly (docs/PLAN.md, "Render profiles";
## release review of 0eda858, P1: no check ran _ready under the Mobile renderer). Run once per renderer, as CI does:
##   <godot> --headless --path client --script res://harness/profile_live_check.gd -- --expect=desktop
##   <godot> --headless --rendering-method mobile --path client --script res://harness/profile_live_check.gd -- --expect=mobile
## It checks that the engine runs the expected profile, starts the real home base scene in the tree (so its _ready runs),
## and compares what _ready attached with that profile through RWRenderProfile.live_findings, the comparison the look
## audit makes for every profile. The look audit's controls plant the faults this comparison must catch.
## Exit 0 = pass, 1 = a check failed, 2 = could not run (no or unknown --expect).

const HOME_SCENE := "res://levels/l1_home_base/home_base.tscn"


func _initialize() -> void:
	_run()


func _run() -> void:
	var expect := ""
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--expect="):
			expect = a.trim_prefix("--expect=")
	if not RWRenderProfile.PROFILES.has(expect):
		printerr("usage: ... --script res://harness/profile_live_check.gd -- --expect=<",
			"|".join(PackedStringArray(RWRenderProfile.PROFILES.keys())), ">")
		quit(2)
		return
	var fails: Array[String] = []
	var running := RWRenderProfile.active()
	if running != expect:
		fails.append("the engine runs profile %s (renderer %s), not %s" % [running, RenderingServer.get_current_rendering_method(), expect])
	var home := (load(HOME_SCENE) as PackedScene).instantiate() as RWHomeBase
	root.add_child(home)
	# The root joins the tree after _initialize returns; one frame later the home base is in it and its _ready has run.
	await process_frame
	if not home.is_inside_tree():
		printerr("the home base did not enter the scene tree, so its _ready did not run")
		quit(2)
		return
	var live := RWRenderProfile.live_setup(home, home.get_viewport())
	fails.append_array(RWRenderProfile.live_findings(live, RWRenderProfile.PROFILES[expect], RWHomeBase.roofed_rooms(), expect))
	print("profile %s on the live home base: %d environment, %d reflection probes, 3D MSAA %d (renderer %s)" % [expect,
		(live["environments"] as Array).size(), (live["probes"] as Array).size(), live["msaa_3d"], RenderingServer.get_current_rendering_method()])
	for f in fails:
		printerr("FAIL: ", f)
	if fails.is_empty():
		print("PROFILE LIVE CHECK: PASS")
		quit(0)
	else:
		print("PROFILE LIVE CHECK: FAIL (", fails.size(), " problems)")
		quit(1)
