class_name RWJobSite
extends Node3D
## A2c: the level shown while a library job is on site (state.job, stage on-site). It builds the house the job names
## (job.houseType) from that house's model in the service's library (homeBase.library.houses[].model) with
## RWHouseBuilder, under its own sun; the sky comes from the home base's WorldEnvironment, as on the claim site. The
## job board card stays on top (the world owns it). The level follows the world's state: it has no service client and
## sends nothing.

const VIEWS := {"house-wide": [], "house-front": [], "house-side": []}
const VIEW_MOVE_S := 1.0

signal camera_arrived

var _hud: RWHud
var _cam: Camera3D
var _house: Node3D
var _house_id := ""
var _model: Dictionary = {}
var _view := "house-wide"
var _from: Array = []
var _to: Array = []
var _t := 0.0
var _dur := 0.0
var _moving := false


func _ready() -> void:
	add_child(RWHomeBase.build_sun())
	_cam = Camera3D.new()
	add_child(_cam)
	_hud = RWHud.new()
	add_child(_hud)


func set_active(on: bool) -> void:
	visible = on
	_hud.visible = on
	if on:
		_cam.make_current()


## Camera poses for a house of this model: [position, look-at target, fov]. From the front corner, square on from the
## street, and along the side; each stands far enough back to take in the whole house.
static func view_pose(model: Dictionary, view: String) -> Array:
	var w := float(model.get("widthM", 10.0))
	var d := float(model.get("depthM", 10.0))
	var h := float(model.get("floorHeightM", 0.0)) + float(model.get("storeys", 1)) * RWHouseBuilder.STOREY_M \
		+ (RWHouseBuilder.rise(model) if model.has("roofForm") else 0.0)
	# A tall building needs more distance than a wide one to fit the 45 degree view under the HUD bar.
	var reach := maxf(maxf(w, d), h * 1.4) * 1.05 + 3.0
	var look := Vector3(w / 2.0, h * 0.45, d / 2.0)
	var at := Vector3(w + reach * 0.55, 1.7 + h * 0.35, d + reach)
	match view:
		"house-front":
			at = Vector3(w / 2.0, 1.7 + h * 0.2, d + reach * 1.2)
		"house-side":
			at = Vector3(w + reach * 1.2, 1.7 + h * 0.2, d / 2.0)
	# The job card covers the right third of the screen: aim right of the house so it stands in the open part.
	var right := (look - at).cross(Vector3.UP).normalized()
	return [at, look + right * reach * 0.3, 45.0]


## The library house the state's on-site job names, or {} when there is none.
static func job_house(state: Dictionary) -> Dictionary:
	var job: Variant = state.get("job")
	var home: Variant = state.get("homeBase")
	if typeof(job) != TYPE_DICTIONARY or job.get("stage") != RWTypes.JOBSTAGE_ON_SITE or typeof(home) != TYPE_DICTIONARY \
			or typeof(home.get("library")) != TYPE_DICTIONARY:
		return {}
	for h in home.library.get("houses", []):
		if typeof(h) == TYPE_DICTIONARY and h.get("id") == job.get("houseType") and typeof(h.get("model")) == TYPE_DICTIONARY:
			return h
	return {}


func refresh() -> Dictionary:
	return {}


func _show(state: Dictionary) -> void:
	_hud.show_state(state)
	var house := job_house(state)
	var id := String(house.get("id", ""))
	if id == _house_id:
		return
	if _house != null:
		_house.queue_free()
		_house = null
	_house_id = id
	_model = house.get("model", {})
	if id != "":
		_house = RWHouseBuilder.build(_model)
		_house.set_meta("house_type", id)
		add_child(_house)
	_set_pose(view_pose(_model, _view))


## What is on screen: the HUD, and the house as built, measured from its pieces (not copied from the model), so a
## checker can compare it with the service's model: footprint, ground floor height, storeys, roof form, wall finish.
func displayed_state() -> Dictionary:
	var shown := _hud.displayed()
	shown["house"] = read_house(_house)
	return shown


static func read_house(house: Node3D) -> Dictionary:
	if house == null or house.is_queued_for_deletion():
		return {}
	var plan := AABB()
	var ground := -INF
	var levels: Array = []
	var form := "hip"
	var finish := ""
	var first := true
	for c in house.get_children():
		var kind := String(c.get_meta("kind", ""))
		if kind == "floor":
			var mi := RWHomeBase._meshes(c, [])[0] as MeshInstance3D
			var xf := Transform3D.IDENTITY
			var n: Node = mi
			while n != house:
				xf = (n as Node3D).transform * xf
				n = n.get_parent()
			var b := xf * mi.get_aabb()
			plan = b if first else plan.merge(b)
			first = false
			if int(c.get_meta("storey")) == 0:
				ground = maxf(ground, b.end.y)
			if not c.get_meta("storey") in levels:
				levels.append(c.get_meta("storey"))
		elif kind == "gable":
			form = "gable"
		elif kind == "roof" and (c as MeshInstance3D).mesh is BoxMesh:
			form = "flat"
		elif kind == "wall" and finish == "":
			var m := RWHomeBase._meshes(c, [])[0].get_surface_override_material(0) as Material
			# A textured finish is known by its material file, a colour finish by its "finish_" name.
			var file: Variant = RWHouseBuilder.FINISH_MATERIALS.find_key(m.resource_path) if m != null else null
			finish = String(file) if file != null else (m.resource_name.trim_prefix("finish_") if m != null else "")
	if first:
		return {}
	return {"houseType": String(house.get_meta("house_type", "")), "widthM": snappedf(plan.size.x, 0.01),
		"depthM": snappedf(plan.size.z, 0.01), "floorHeightM": snappedf(ground, 0.01), "storeys": levels.size(),
		"roofForm": form, "wallFinish": finish}


func show_view(view: String, seconds: float = VIEW_MOVE_S) -> void:
	if not VIEWS.has(view):
		push_error("unknown camera view: " + view)
		return
	_from = [_cam.position, get_meta("look_target", Vector3.ZERO), _cam.fov]
	_to = view_pose(_model, view)
	_view = view
	_t = 0.0
	_dur = maxf(seconds, 0.001)
	_moving = true
	await camera_arrived


func camera_ready() -> void:
	if _moving:
		await camera_arrived


func _process(delta: float) -> void:
	if not _moving:
		return
	_t = minf(_t + delta, _dur)
	var k := smoothstep(0.0, 1.0, _t / _dur)
	_set_pose([_from[0].lerp(_to[0], k), _from[1].lerp(_to[1], k), lerpf(_from[2], _to[2], k)])
	if _t >= _dur:
		_moving = false
		camera_arrived.emit()


func _set_pose(pose: Array) -> void:
	_cam.position = pose[0]
	_cam.look_at(pose[1])
	_cam.fov = pose[2]
	set_meta("look_target", pose[1])
