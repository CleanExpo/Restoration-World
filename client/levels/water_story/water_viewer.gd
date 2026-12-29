class_name RWWaterViewer
extends Node3D
## Watch the water: the burst hose job played through the see-through house, six stages, with a slider to wind it back and a
## blue trace that shows where the water is. The learner puts down test markers before the hidden water is shown.
## Drawing only. No service client, sends nothing, marks nothing and shows no figure. The motion is ILLUSTRATIVE, and the
## screen always says so.
##
## The house and its viewer belong to the see-through house (client/levels/see_through_house). This screen loads that
## viewer as it is and adds to it, so neither needs the other's files to change.

const HOUSE_VIEWER := "res://levels/see_through_house/viewer.gd"
const LABEL := "Illustrative. Drawn to teach where water goes. Not a measurement."
const MARKERS := 5
const TOUCH := 44.0

## Each stage: title; the story from and to; seconds to play; camera, target, field of view, exposure; layers lifted off;
## cut (normal, distance) or null; blue trace on; what is happening; the question.
const STAGES := [
	["The hose lets go", 0.0, 0.12, 9.0, Vector3(12.1, 0.95, 1.5), Vector3(10.0, 0.30, 0.55), 40.0, 1.2, [], [Vector3(1, 0, 0), 9.98], false,
		"The braided hose under the kitchen sink has split. The house is cut open here so you can see it. With the cupboard doors shut, nobody would.",
		"What do you turn off first, and what do you keep people away from?"],
	["Across the floor", 0.12, 0.56, 14.0, Vector3(7.6, 1.45, 6.2), Vector3(9.5, 0.15, 1.6), 50.0, 1.7, [], null, false,
		"The water spreads until the tap goes off, then creeps a little further. It runs under anything that stands on the floor.",
		"What is it running under that you cannot see?"],
	["Under the wall", 0.40, 0.62, 10.0, Vector3(8.75, 0.62, 2.75), Vector3(8.12, 0.12, 1.2), 34.0, 1.3, [], [Vector3(0, 0, 1), 1.25], true,
		"The kitchen is on the right and the study on the left. Water goes under the wall's bottom timber, and the board starts to draw it up on both sides.",
		"Which rooms share a wall with the wet one?"],
	["The room next door", 0.62, 0.78, 8.0, Vector3(6.35, 1.2, 2.45), Vector3(8.0, 0.22, 0.45), 40.0, 1.7, [], null, false,
		"Nothing was spilled in the study. Look at the bottom of the wall and the edge of the carpet.",
		"What gives the water away in here?"],
	["Mopped up", 0.60, 0.86, 9.0, Vector3(7.6, 1.45, 6.2), Vector3(9.5, 0.15, 1.6), 50.0, 1.7, [], null, false,
		"The floor has been mopped and it looks dry. Tap the picture to put down up to five markers where you would test with a meter.",
		"Where would you test, and how would you find where the wet stops?"],
	["What is still wet", 0.86, 1.0, 6.0, Vector3(7.4, 5.4, 8.2), Vector3(8.7, 0.0, 2.5), 52.0, 1.0, ["tiles", "sarking", "trusses", "eaves", "ceiling_batts", "ceiling", "floor", "lining", "fitout"], null, true,
		"The same rooms from above, with the roof, floor, board and cabinets lifted off. Blue is where the water still is. Your markers have not moved.",
		"Which of your markers found it, and what did you miss?"],
]

signal ready_to_play

var viewer: Node3D
var water: RWWaterStory
var stage := 0
var _to := 0.0
var _speed := 0.0
var _touch_from := Vector2.INF
var _markers: Array[MeshInstance3D] = []
var _solid := {}
var _shift := Vector2.ZERO
var _bar: PanelContainer
var _title: Label
var _text: Label
var _ask: Label
var _slider: HSlider
var _trace: Button
var _play: Button
var _next: Button
var _back: Button


func _ready() -> void:
	if not ResourceLoader.exists(HOUSE_VIEWER):
		var layer := CanvasLayer.new()
		add_child(layer)
		var l := Label.new()
		l.text = "This screen needs the see-through house, which is not in this build."
		l.set_anchors_and_offsets_preset(Control.PRESET_CENTER)
		layer.add_child(l)
		return
	viewer = (load(HOUSE_VIEWER) as GDScript).new()
	add_child(viewer)
	if viewer.house == null or not viewer.house.has_node("LightmapGI"):
		await viewer.opened
	water = RWWaterStory.new()
	add_child(water)
	water.setup(viewer.house)
	water.set_quality(not viewer._phone())
	_build_bar()
	viewer._body.hide()
	viewer._card.hide()
	viewer._fit()
	get_viewport().size_changed.connect(_fit)
	go(0)
	ready_to_play.emit()


## Shows a stage and plays it.
func go(to: int) -> void:
	stage = clampi(to, 0, STAGES.size() - 1)
	var s: Array = STAGES[stage]
	(viewer._cam.attributes as CameraAttributesPractical).exposure_multiplier = s[7]
	for l: Array in viewer.house.LAYERS:
		viewer._set_layer(l[0], not l[0] in s[8])
	viewer._apart.set_value_no_signal(0.0)
	viewer.house.pull_apart(0.0)
	viewer._cut_way.select(0)
	viewer.house.cut(Vector3.ZERO if s[9] == null else s[9][0], 0.0 if s[9] == null else s[9][1])
	viewer._look(s[4], s[5])
	_trace.set_pressed_no_signal(s[10])
	_show_trace(s[10])
	_title.text = "%d of %d. %s" % [stage + 1, STAGES.size(), s[0]]
	_text.text = s[11]
	_ask.text = s[12]
	_back.disabled = stage == 0
	_next.disabled = stage == STAGES.size() - 1
	if stage < 4:
		_clear_markers()
	_set_story(s[1])
	_run(s[2], (s[2] - s[1]) / s[3])
	_fit()
	_fit.call_deferred()


func _show_trace(on: bool) -> void:
	water.set_trace(1.0 if on else 0.0)
	_trace.text = "Hide the blue trace" if on else "Trace the water in blue"


func _run(to: float, speed: float) -> void:
	_to = to
	_speed = speed
	_play.text = "Pause" if speed > 0.0 else "Play"


func _set_story(t: float) -> void:
	water.set_time(t)
	_slider.set_value_no_signal(t)


func _process(delta: float) -> void:
	if _speed <= 0.0 or water == null:
		return
	_set_story(minf(water.story + _speed * delta, _to))
	if water.story >= _to:
		_run(_to, 0.0)


func _on_play() -> void:
	if _speed > 0.0:
		_run(_to, 0.0)
		return
	var s: Array = STAGES[stage]
	if water.story >= s[2] or water.story < s[1]:
		_set_story(s[1])
	_run(s[2], (s[2] - s[1]) / s[3])


## A tap (not a drag) on the picture in the last two stages puts a marker down. A sixth takes the first one up.
func _unhandled_input(e: InputEvent) -> void:
	if not e is InputEventMouseButton or e.button_index != MOUSE_BUTTON_LEFT or water == null or stage != 4:
		return
	if e.pressed:
		_touch_from = e.position
	elif _touch_from.distance_to(e.position) < 8.0:
		var hit: Variant = pick(e.position)
		if hit != null:
			mark(hit)


## The nearest visible surface of the house under a point of the screen, or null.
func pick(at: Vector2) -> Variant:
	var from: Vector3 = viewer._cam.project_ray_origin(at)
	var dir: Vector3 = viewer._cam.project_ray_normal(at)
	var best: Variant = null
	for id: String in ["floor", "lining", "fitout", "ceiling", "windows"]:
		for mi: MeshInstance3D in viewer.house.parts[id]:
			if not mi.visible:
				continue
			if not _solid.has(mi):
				_solid[mi] = mi.mesh.generate_triangle_mesh()
			var to_part := mi.global_transform.affine_inverse()
			var hit: Dictionary = (_solid[mi] as TriangleMesh).intersect_ray(to_part * from, to_part.basis * dir)
			if hit.is_empty():
				continue
			var p: Vector3 = mi.global_transform * (hit.position as Vector3)
			if best == null or from.distance_squared_to(p) < from.distance_squared_to(best):
				best = p
	return best


func mark(at: Vector3) -> void:
	if _markers.size() == MARKERS:
		(_markers.pop_front() as Node).queue_free()
	var m := MeshInstance3D.new()
	var ball := SphereMesh.new()
	ball.radius = 0.035
	ball.height = 0.07
	ball.radial_segments = 12
	ball.rings = 6
	var paint := StandardMaterial3D.new()
	paint.albedo_color = Color(1.0, 0.45, 0.02)
	paint.emission_enabled = true
	paint.emission = Color(1.0, 0.45, 0.02)
	paint.emission_energy_multiplier = 0.5
	ball.material = paint
	m.mesh = ball
	m.position = at
	m.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	add_child(m)
	_markers.append(m)


func _clear_markers() -> void:
	for m in _markers:
		m.queue_free()
	_markers.clear()


func _build_bar() -> void:
	_bar = PanelContainer.new()
	_bar.name = "WaterBar"
	viewer._page.add_child(_bar)
	var box := VBoxContainer.new()
	_bar.add_child(box)
	_title = _label(box)
	_title.add_theme_font_size_override("font_size", 22)
	_text = _label(box)
	_ask = _label(box)
	_ask.add_theme_color_override("font_color", Color(1.0, 0.8, 0.45))
	_slider = HSlider.new()
	_slider.max_value = 1.0
	_slider.step = 0.001
	_slider.custom_minimum_size.y = TOUCH * 0.7
	_slider.tooltip_text = "Wind the water forwards or back"
	_slider.value_changed.connect(func(x: float) -> void:
		_run(_to, 0.0)
		water.set_time(x))
	box.add_child(_slider)
	var row := HFlowContainer.new()
	box.add_child(row)
	_back = _button(row, "Back", func() -> void: go(stage - 1))
	_play = _button(row, "Pause", _on_play)
	_next = _button(row, "Next", func() -> void: go(stage + 1))
	_trace = _button(row, "", func() -> void: pass)
	_trace.toggle_mode = true
	_trace.toggled.connect(_show_trace)
	var note := _label(box)
	note.text = LABEL
	note.name = "Illustrative"
	note.add_theme_font_size_override("font_size", 14)
	_fit()


func _fit() -> void:
	var page: Control = viewer._page
	var small := minf(page.size.x, page.size.y) < 600.0
	_text.visible = not small or page.size.y > page.size.x
	# On a wide screen the card stands at the right and the picture is moved over to clear it. On an upright phone it lies
	# along the bottom and the picture is moved up.
	var tall := page.size.y > page.size.x
	var wide := page.size.x - 16.0 if tall else clampf(page.size.x * 0.32, 300.0, 440.0)
	_bar.reset_size()
	_bar.size = Vector2(wide, 0)
	_bar.position = Vector2(page.size.x - wide - 8.0, page.size.y - _bar.size.y - 8.0)
	_shift = Vector2(0.0, _bar.size.y / page.size.y * 0.5) if tall else Vector2(wide / page.size.x * 0.5, 0.0)
	_aim()


## Slides the picture sideways or up without turning the camera, so the middle of the view is the part the card leaves clear.
func _aim() -> void:
	var cam: Camera3D = viewer._cam
	var fov: float = STAGES[stage][6]
	var page: Control = viewer._page
	if page.size.y > page.size.x:   # an upright screen sees less to the sides: open the view up
		fov = minf(fov * 1.35, 85.0)
	cam.set_frustum(2.0 * tan(deg_to_rad(fov * 0.5)) * cam.near, Vector2(_shift.x * page.size.x / page.size.y, -_shift.y) * 2.0 * tan(deg_to_rad(fov * 0.5)) * cam.near, cam.near, cam.far)


func _label(box: Control) -> Label:
	var l := Label.new()
	l.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	l.custom_minimum_size.x = 200.0
	box.add_child(l)
	return l


func _button(box: Control, t: String, f: Callable) -> Button:
	var b := Button.new()
	b.text = t
	b.custom_minimum_size = Vector2(76.0, TOUCH)
	b.pressed.connect(f)
	box.add_child(b)
	return b
