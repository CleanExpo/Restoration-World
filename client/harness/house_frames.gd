extends SceneTree
## A2 frames: one house type, built by RWHouseBuilder from the service's model, under the home base sky and sun, seen
## from the front corner. Run once per type with Movie Maker (a window is needed to draw):
##   <godot console exe> --path client --write-movie <dir>/frame.png --fixed-fps 30 --quit-after 20 \
##     --script res://harness/house_frames.gd -- --house=T3
## The last frame written is the picture. Exit 2 = the house is not in the library fixture.

const FIXTURE := "res://harness/a1_library_job.json"


func _init() -> void:
	var id := ""
	for a in OS.get_cmdline_user_args():
		if a.begins_with("--house="):
			id = a.trim_prefix("--house=")
	var model: Dictionary = {}
	var data: Variant = JSON.parse_string(FileAccess.get_file_as_string(FIXTURE))
	for h in data.library.houses:
		if h.id == id:
			model = h.model
	if model.is_empty():
		printerr("no house ", id, " in ", FIXTURE)
		quit(2)
		return
	var w := float(model.widthM)
	var d := float(model.depthM)
	var h := float(model.floorHeightM) + float(model.storeys) * RWHouseBuilder.STOREY_M + RWHouseBuilder.rise(model)
	root.add_child(RWHomeBase.build_environment())
	root.add_child(RWHomeBase.build_sun())
	root.add_child(RWHouseBuilder.build(model))
	var cam := Camera3D.new()
	cam.fov = 45.0
	var reach := maxf(maxf(w, d), h) * 1.05 + 3.0
	cam.look_at_from_position(Vector3(w + reach * 0.55, 1.7 + h * 0.35, d + reach), Vector3(w / 2.0, h * 0.4, d / 2.0))
	cam.current = true
	root.add_child(cam)
