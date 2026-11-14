extends SceneTree
## Home base frames for comparing baked light: the scene RWHomeBase builds for the running renderer's profile (sky,
## sun, reflection probes, MSAA), seen from one of its camera views, with the world built in code (--world=code, the
## mobile profile before its lightmap) or the saved, baked world (--world=baked). Run with Movie Maker (a window is needed
## to draw):
##   <godot console exe> --path client --rendering-method mobile --write-movie <dir>/f.png --fixed-fps 30 \
##     --quit-after 40 --script res://harness/home_frames.gd -- --view=office-eye --world=baked
## The last frame written is the picture. It prints "HOME FRAMES: {json}" with the renderer, the profile and the
## number of lightmap users in the world. Exit 2 = unknown view or world.

const SETTLE_FRAMES := 30

var _frames := 0
var _report := {}


func _init() -> void:
	var view := "office-eye"
	var world_kind := "baked"
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--view="):
			view = a.trim_prefix("--view=")
		elif a.begins_with("--world="):
			world_kind = a.trim_prefix("--world=")
	if not RWHomeBase.VIEWS.has(view) or not world_kind in ["code", "baked"]:
		printerr("unknown view or world: ", view, " ", world_kind)
		quit(2)
		return
	var profile := RWRenderProfile.active()
	# The home base's own profile step (world, environment, probes, MSAA) on a home base kept out of the tree, so its
	# _ready (camera, service client) never runs; what it attached moves to the root. --world=code swaps in the world
	# built in code.
	var hb := RWHomeBase.new()
	hb.apply_render_profile(profile, root)
	if world_kind == "code" and RWRenderProfile.PROFILES[profile]["baked_light"] == "lightmap":
		var baked := hb.get_node("World")
		hb.remove_child(baked)
		baked.free()
		hb.add_child(hb.build_world())
	var world := hb.get_node("World") as Node3D
	for c in hb.get_children():
		hb.remove_child(c)
		root.add_child(c)
	hb.free()
	root.add_child(RWHomeBase.build_sun())
	RWHomeBase.apply_cutaway(world, view)
	var pose: Array = RWHomeBase.VIEWS[view]
	var cam := Camera3D.new()
	cam.fov = pose[2]
	root.add_child(cam)
	cam.look_at_from_position(pose[0], pose[1])
	cam.current = true
	var users := 0
	var lm := world.get_node_or_null("LightmapGI") as LightmapGI
	if lm != null and lm.light_data != null:
		users = lm.light_data.get_user_count()
	_report = {"renderer": RenderingServer.get_current_rendering_method(), "profile": profile, "view": view,
		"world": world_kind, "lightmap_users": users, "msaa_3d": root.msaa_3d}


func _process(_delta: float) -> bool:
	_frames += 1
	if _frames == SETTLE_FRAMES:
		print("HOME FRAMES: ", JSON.stringify(_report))
	return false
