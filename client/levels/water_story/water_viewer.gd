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
const LABEL := "Illustrative, not a measurement. Time is squeezed: water spreads in minutes, boards draw it up over hours."
const LABEL_SMALL := "Illustrative, not a measurement. Time is squeezed."
const MARKERS := 5
const TOUCH := 44.0
## The marker stage, the other room to look at in it, and the stage that shows what the markers found.
const TEST := 4
const NEXT_DOOR := [Vector3(7.5, 0.74, 0.84), Vector3(8.0, 0.1, 0.24), 60.0, 2.1]
const COUNT := ["None", "One", "Two", "Three", "Four", "Five"]
const PINK := Color(1.0, 0.10, 0.55)

## Each stage: title; the story from and to; seconds to play; camera, target, field of view, exposure; layers lifted off;
## cut (normal, distance) or null; blue trace on; what is happening; the question; an answer, shown when asked for.
const STAGES := [
	["The hose lets go", 0.0, 0.12, 9.0, Vector3(12.1, 0.90, 1.22), Vector3(10.0, 0.30, 0.55), 40.0, 1.2, [], [Vector3(1, 0, 0), 10.24], false,
		"The braided hose under the kitchen sink has split. The house is cut open here so you can see it. With the cupboard doors shut, all you might see is water on the floor.",
		"What do you turn off first, and what do you keep people away from?",
		"Stop the water where you can reach it without standing in water: the small valve on the wall that the hose hangs from, or the one at the water meter. Keep everyone out of water near power points and appliances. Never touch a switchboard that is wet. Call an electrician."],
	["Across the floor", 0.12, 0.56, 14.0, Vector3(7.6, 1.15, 6.2), Vector3(9.5, 0.10, 1.6), 50.0, 1.7, [], null, false,
		"The water spreads until it is turned off at the valve, then creeps a little further. It runs under anything that stands on the floor.",
		"What is it running under that you cannot see?",
		"The cabinets, the fridge and the floor boards themselves. It also reaches the bottom of every wall it touches."],
	["Under the wall", 0.40, 0.62, 10.0, Vector3(8.75, 0.62, 2.75), Vector3(8.12, 0.12, 1.2), 34.0, 1.3, [], [Vector3(0, 0, 1), 1.25], true,
		"The kitchen is on the right and the study on the left. Water goes under the wall's bottom timber, and the board starts to draw it up on both sides. Pale blue lies on top. Dark blue has soaked in.",
		"Which rooms share a wall with the wet one?",
		"Here it is the study. Check every room behind a wet wall before you plan the job, not after."],
	["The room next door", 0.62, 0.78, 8.0, Vector3(7.5, 0.74, 0.84), Vector3(8.0, 0.1, 0.24), 60.0, 2.1, [], null, false,
		"Nothing was spilled in the study. Look low down, just above the skirting.",
		"What gives the water away in here?",
		"A faint damp line on the wall, and carpet that is wet to the touch. Often there is no sign at all, so test it. Do not trust your eyes."],
	["Mopped up", 0.60, 0.86, 9.0, Vector3(7.0, 1.6, 8.2), Vector3(9.0, 0.15, 2.0), 50.0, 1.7, [], null, false,
		"The floor has been mopped and it looks dry. Tap the picture to put down up to five markers where you would test with a meter. Drag to look round.",
		"Where would you test, and how would you find where the wet stops?",
		"Low on the walls, along the cabinets and in the room next door. Work outwards until a reading matches a dry spot of the same material in the same house."],
	["What is still wet", 0.86, 1.0, 6.0, Vector3(7.4, 5.4, 8.2), Vector3(8.7, 0.0, 2.5), 52.0, 1.0, ["tiles", "sarking", "trusses", "eaves", "ceiling_batts", "ceiling", "floor", "lining", "fitout"], null, true,
		"The same rooms from above, with the roof, floor, board and cabinets lifted off. Blue is where water may still be.",
		"What next?",
		"Ask how dirty the water was. Then for each wet layer: dry it where it is, open it up, or take it out? Start here, at the top, has the questions to ask."],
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
var _fov := 50.0
var _bar: PanelContainer
var _title: Label
var _text: Label
var _words: VBoxContainer
var _roll: ScrollContainer
var _ask: Label
var _slider: HSlider
var _trace: Button
var _play: Button
var _next: Button
var _back: Button
var _answer: Button
var _label_note: Label
var _other: Button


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
	_view()
	_trace.set_pressed_no_signal(s[10])
	_show_trace(s[10])
	_title.text = "%d of %d. %s" % [stage + 1, STAGES.size(), s[0]]
	_text.text = s[11]
	_back.disabled = stage == 0
	_next.disabled = stage == STAGES.size() - 1
	if stage == 0:
		_clear_markers()
	_answer.set_pressed_no_signal(false)
	_roll.scroll_vertical = 0
	_show_answer(false)
	_other.visible = stage == TEST
	_trace.visible = stage != TEST   # the answer comes in the next stage, not before the markers are down
	if stage == TEST:
		_ready_to_test.call_deferred()
	_show_markers()
	_set_story(s[1])
	_run(s[2], (s[2] - s[1]) / s[3])
	_fit()
	_fit.call_deferred()


## Sets the house and the camera up for this stage.
func _view() -> void:
	var s: Array = STAGES[stage]
	(viewer._cam.attributes as CameraAttributesPractical).exposure_multiplier = s[7]
	for l: Array in viewer.house.LAYERS:
		viewer._set_layer(l[0], not l[0] in s[8])
	viewer._apart.set_value_no_signal(0.0)
	viewer.house.pull_apart(0.0)
	# The menu shows the same cut, so it can be taken off there.
	viewer._cut_way.select(0 if s[9] == null else 1 if s[9][0].z > 0.5 else 2)
	if s[9] != null:
		viewer._cut.set_value_no_signal(inverse_lerp(10.2, -0.2, s[9][1]) if s[9][0].z > 0.5 else inverse_lerp(12.2, -0.2, s[9][1]))
	viewer.house.cut(Vector3.ZERO if s[9] == null else s[9][0], 0.0 if s[9] == null else s[9][1])
	viewer._look(s[4], s[5])
	_fov = s[6]
	_other.text = "See the study"
	_other.set_pressed_no_signal(false)


func _show_trace(on: bool) -> void:
	water.set_trace(1.0 if on else 0.0)
	_trace.text = "Hide the blue" if on else "Trace in blue"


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
	if not e is InputEventMouseButton or e.button_index != MOUSE_BUTTON_LEFT or water == null or stage != TEST or not _bar.visible:
		return
	if e.pressed:
		_touch_from = e.position
	elif _touch_from.distance_to(e.position) < 8.0 * viewer._scale:
		var hit := pick(e.position)
		if hit.get("soaks", false):
			mark(hit.at, hit.layer, hit.made_of)
			_show_answer(_answer.button_pressed)
		elif not hit.is_empty():
			_ask.text = "This job tests the building. Put your marker on the floor, a wall or a cabinet."
			_fit()
			for i in 2:   # the longer words have to be laid out before they can be scrolled to
				await get_tree().process_frame
				if not is_inside_tree() or stage != TEST:
					return
			_roll.scroll_vertical = int(_ask.position.y)


## The way out of the eye through a point of the screen. Camera3D's own project_ray_normal leaves out the sideways shift that
## _aim gives the picture (engine source, camera_3d.cpp, 4.7.2), so a tap would land half a card away.
static func ray(cam: Camera3D, at: Vector2) -> Vector3:
	var size := cam.get_viewport().get_visible_rect().size
	var n := Vector2(at.x / size.x * 2.0 - 1.0, 1.0 - at.y / size.y * 2.0)
	var half := Vector2(cam.size * size.x / size.y, cam.size) * 0.5
	return (cam.global_basis * Vector3(n.x * half.x + cam.frustum_offset.x, n.y * half.y + cam.frustum_offset.y, -cam.near)).normalized()


const SOLID := ["floor", "lining", "fitout", "ceiling", "windows"]

func _ready_part(mi: MeshInstance3D) -> void:
	if not _solid.has(mi):
		_solid[mi] = mi.mesh.generate_triangle_mesh()


## Boards, carpet, plaster, trim and cabinets take up water. Stone, steel, glass and loose furniture do not.
func _soaks_up(mi: MeshInstance3D, layer: String, made_of: String, at: Vector3) -> bool:
	if layer != "fitout":
		return layer in ["floor", "lining"]
	return String(mi.name) == "fitout-kitchen" and RWWaterStory.soft(made_of, at)


## The name of the material on this face of a part.
static func _made_of(mi: MeshInstance3D, face: int) -> String:
	for s in mi.mesh.get_surface_count():
		face -= mi.mesh.surface_get_array_index_len(s) / 3
		if face < 0:
			return mi.get_surface_override_material(s).resource_name
	return ""


## Gets the house ready to be tapped, so the first tap does not wait.
func _ready_to_test() -> void:
	for id: String in SOLID:
		for mi: MeshInstance3D in viewer.house.parts[id]:
			_ready_part(mi)


## The nearest visible surface of the house under a point of the screen: at, where; layer, what of; made_of, its material; soaks, whether it can take up water. Empty
## when there is none.
func pick(at: Vector2) -> Dictionary:
	var from: Vector3 = viewer._cam.project_ray_origin(at)
	var dir := ray(viewer._cam, at)
	var best := {}
	for id: String in SOLID:
		for mi: MeshInstance3D in viewer.house.parts[id]:
			if not mi.visible:
				continue
			_ready_part(mi)
			var to_part := mi.global_transform.affine_inverse()
			var hit: Dictionary = (_solid[mi] as TriangleMesh).intersect_ray(to_part * from, to_part.basis * dir)
			if hit.is_empty():
				continue
			var p: Vector3 = mi.global_transform * (hit.position as Vector3)
			if best.is_empty() or from.distance_squared_to(p) < from.distance_squared_to(best.at):
				var made_of := _made_of(mi, hit.face_index)
				best = {"at": p, "layer": id, "made_of": made_of, "soaks": _soaks_up(mi, id, made_of, p)}
	return best


## How much larger a marker has to be drawn to stand out from where the learner stands: at least ten dots across.
func _size_to_see(at: Vector3) -> float:
	var cam: Camera3D = viewer._cam
	if cam == null or not cam.is_inside_tree():
		return 1.0
	var tall := cam.position.distance_to(at) * cam.size / cam.near   # what the screen's height covers at that distance
	return clampf(10.0 * tall / cam.get_viewport().get_visible_rect().size.y / 0.044, 1.0, 4.0)


func mark(at: Vector3, layer: String, made_of: String) -> void:
	if _markers.size() == MARKERS:
		(_markers.pop_front() as Node).queue_free()
	var m := MeshInstance3D.new()
	var ball := SphereMesh.new()
	ball.radius = 0.022
	ball.height = 0.044
	ball.radial_segments = 12
	ball.rings = 6
	var paint := StandardMaterial3D.new()
	paint.albedo_color = PINK
	paint.emission_enabled = true
	paint.emission = PINK
	paint.emission_energy_multiplier = 0.5
	ball.material = paint
	m.mesh = ball
	m.position = at
	m.set_meta("layer", layer)
	m.set_meta("made_of", made_of)
	m.set_meta("size", _size_to_see(at))
	m.scale = Vector3.ONE * m.get_meta("size")
	m.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	m.visible = stage >= TEST
	add_child(m)
	_markers.append(m)


## True where a marker is on something with water in it when the learner put it there, at the end of the marker stage.
func found(m: Node3D) -> bool:
	return water.wet_at(m.position, m.get_meta("layer"), STAGES[TEST][2])


## In the last stage each marker says what it found: pink for water, white for dry, drawn large and through the house.
func _show_markers() -> void:
	var told := stage > TEST
	for m in _markers:
		m.visible = stage >= TEST
		m.scale = Vector3.ONE * (4.5 if told else m.get_meta("size"))
		var paint := (m.mesh as SphereMesh).material as StandardMaterial3D
		var c := PINK if not told or found(m) else Color.WHITE
		paint.albedo_color = c
		paint.emission = c
		paint.no_depth_test = told
	if told:
		_text.text = STAGES[stage][11] + " " + _result()


## What the markers found and which of the places that matter had none.
func _result() -> String:
	if _markers.is_empty():
		return "You put no markers down. Go back a step and try it."
	var wet := _markers.filter(found)
	var missed: Array[String] = []
	if not wet.any(func(m: Node3D) -> bool: return m.position.x > 8.2 and m.position.z < 3.1):
		missed.append("beside the kitchen cabinets")
	if not wet.any(func(m: Node3D) -> bool: return m.position.x < 8.16 and m.position.z < 3.0):
		missed.append("the study")
	if not wet.any(func(m: Node3D) -> bool: return _at_edge(m.position)):
		missed.append("the edge, where wet turns to dry")
	# A dry spot is only worth comparing with a wet one of the same material, and only when no water came near it.
	if not _markers.any(func(m: Node3D) -> bool: return water.clear_of(m.position) and wet.any(func(w: Node3D) -> bool: return w.get_meta("made_of") == m.get_meta("made_of"))):
		missed.append("a dry spot of the same material, well away from the water, to compare with")
	return "%s of your markers found water, shown pink. Dry ones are white. %s" % [COUNT[wet.size()], "You found every place that matters." if missed.is_empty() else "You did not test: %s." % ", ".join(missed)]


## True where the same room has dry floor within half a metre.
func _at_edge(at: Vector3) -> bool:
	for room: Array in viewer.house.ROOMS.values():
		var floor_of := Rect2(room[0].x, room[0].z, room[1].x - room[0].x, room[1].z - room[0].z)
		if floor_of.grow(0.03).has_point(Vector2(at.x, at.z)):
			for i in 8:
				var p := at + Vector3(0.5, 0, 0).rotated(Vector3.UP, TAU * i / 8.0)
				if floor_of.has_point(Vector2(p.x, p.z)) and not water.reached(p):
					return true
	return false


func _show_answer(on: bool) -> void:
	_ask.text = STAGES[stage][13] if on else STAGES[stage][12]
	_answer.text = "Hide answer" if on else "Answer"
	_fit()


func _look_next_door(on: bool) -> void:
	var s: Array = STAGES[stage]
	var v: Array = NEXT_DOOR if on else [s[4], s[5], s[6], s[7]]
	(viewer._cam.attributes as CameraAttributesPractical).exposure_multiplier = v[3]
	_fov = v[2]
	viewer._look(v[0], v[1])
	_other.text = "See the kitchen" if on else "See the study"
	_aim()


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
	_roll = ScrollContainer.new()
	_roll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	box.add_child(_roll)
	_words = VBoxContainer.new()
	_words.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_roll.add_child(_words)
	_text = _label(_words)
	_ask = _label(_words)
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
	_answer = _button(row, "", func() -> void: pass)
	_answer.toggle_mode = true
	_answer.toggled.connect(_show_answer)
	_other = _button(row, "", func() -> void: pass)
	_other.toggle_mode = true
	_other.toggled.connect(_look_next_door)
	_trace = _button(row, "", func() -> void: pass)
	_trace.toggle_mode = true
	_trace.toggled.connect(_show_trace)
	_label_note = _label(box)
	_label_note.text = LABEL
	_label_note.name = "Illustrative"
	_label_note.add_theme_font_size_override("font_size", 14)
	_bar.resized.connect(_fit)
	_words.minimum_size_changed.connect(_fit.call_deferred)
	# The house's own note and menu open in the same corner: this card makes way for them.
	for other: Control in [viewer._card, viewer._body]:
		other.visibility_changed.connect(_make_way)
	_fit()


## The house's own views expect a plain camera, so it goes back to one while its menu or note is open.
func _make_way() -> void:
	var mine: bool = not (viewer._card.visible or viewer._body.visible)
	if mine == _bar.visible:
		return
	_bar.visible = mine
	if mine:
		_view()
		_fit()
	else:
		_run(_to, 0.0)
		viewer._cam.projection = Camera3D.PROJECTION_PERSPECTIVE
		viewer._cam.fov = _fov


func _fit() -> void:
	if not _bar.visible:
		return
	var page: Control = viewer._page
	var small := minf(page.size.x, page.size.y) < 600.0
	# On a small screen the answer takes the place of the words above it, and long words scroll, so the picture keeps its
	# share and the buttons stay in reach.
	_text.visible = not (small and _answer.button_pressed)
	_label_note.text = LABEL_SMALL if small and page.size.y < page.size.x else LABEL
	var rest := _bar.get_combined_minimum_size().y - _roll.custom_minimum_size.y
	_roll.custom_minimum_size.y = maxf(48.0, minf(_words.get_combined_minimum_size().y, page.size.y * (0.55 if page.size.y > page.size.x else 1.0) - 16.0 - rest))
	# On a wide screen the card stands at the right and the picture is moved over to clear it. On an upright phone it lies
	# along the bottom and the picture is moved up.
	var tall := page.size.y > page.size.x
	var wide := page.size.x - 16.0 if tall else clampf(page.size.x * (0.42 if small else 0.32), 300.0, 440.0)
	# Held at the bottom right corner and grown upwards, so the last line is never off the screen.
	_bar.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
	_bar.grow_horizontal = Control.GROW_DIRECTION_BEGIN
	_bar.grow_vertical = Control.GROW_DIRECTION_BEGIN
	_bar.offset_left = -wide - 8.0
	_bar.offset_right = -8.0
	_bar.offset_top = -8.0
	_bar.offset_bottom = -8.0
	_shift = Vector2(0.0, _bar.size.y / page.size.y * 0.5) if tall else Vector2(wide / page.size.x * 0.5, 0.0)
	_aim()


## Slides the picture sideways or up without turning the camera, so the middle of the view is the part the card leaves clear.
func _aim() -> void:
	var cam: Camera3D = viewer._cam
	var fov := _fov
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
