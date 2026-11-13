class_name RWHouseBuilder
extends RefCounted
## A2: builds one of the library's house types in 3D from the model numbers the service sends (homeBase.library.houses
## [].model). The service owns every number; this file only turns them into pieces. Floors, walls, windows and ceilings
## are the audited room kit on its 2 m grid, painted for the wall finish; the stumps, verandah and roof are built here
## as boxes and flat faces, so any pitch the service sends can be drawn without a new kit file.
## The roof plane passes through the top of the walls, as rafters sit on the top plate: the ridge rises above the walls
## and the eaves drop below them. The house audit (harness/house_audit.gd) checks the result against the model.
## Deterministic: the same model gives the same pieces. Needs no scene tree or service.

const KIT := "res://assets/kit/"
## Kit floor top to the next floor top: the kit wall is 3 m, then a 0.15 m ceiling, then the next 0.15 m floor.
const STOREY_M := 3.3
const WALL_M := 3.0
const CEILING_TOP_M := 3.15
const SLAB_M := 0.15
const GRID := 2.0
const STUMP_M := 0.2
const EAVE_M := 0.45
const VERANDAH_M := 2.4
const VERANDAH_HIGH_M := 2.7
const VERANDAH_FALL_M := 0.4
const PARAPET_M := 0.5
## Stair risers stay at or under 190 mm (NCC housing stair limit, UNV here) on goings of 250 mm, 1.2 m wide.
const RISER_MAX_M := 0.19
const GOING_M := 0.25
const STAIR_W := 1.2
## Brick, painted weatherboard, tile, slate and galvanised iron are audited textured materials (Poly Haven CC0, founder
## OK 22/10/2026). Fibro, concrete and membrane stay flat colours: no CC0 texture of them was found.
const FINISH_MATERIALS := {"brick": "res://assets/materials/brick_wall.tres",
	"weatherboard": "res://assets/materials/weatherboard_wall.tres"}
const ROOF_MATERIALS := {"iron": "res://assets/materials/roof.tres", "tile": "res://assets/materials/roof_tile.tres",
	"slate": "res://assets/materials/roof_slate.tres"}
const FINISH_COLOURS := {"fibro": Color(0.82, 0.83, 0.8), "concrete": Color(0.7, 0.7, 0.68)}
const ROOF_COLOURS := {"membrane": Color(0.32, 0.33, 0.34)}
## Fibro shows the cover strip at each sheet joint, drawn here as a pattern in world metres. Sheet width is UNV.
const SHEET_M := 1.2
const TIMBER_COLOUR := Color(0.45, 0.33, 0.22)
const TEXTURED := {"lawn": "res://assets/materials/lawn.tres", "inside": "res://assets/materials/plaster_wall.tres",
	"floor": "res://assets/materials/carpet.tres"}


## The house for `model`: {widthM, depthM, floorHeightM, storeys, wallFinish, roofForm, roofPitchDeg, roofFinish,
## verandah, attached, parapet}. Every piece carries meta "kind" and "storey" (-1 for pieces outside a storey).
static func build(model: Dictionary) -> Node3D:
	var house := Node3D.new()
	house.name = "House"
	var w := float(model.widthM)
	var d := float(model.depthM)
	var base := float(model.floorHeightM)
	var storeys := int(model.storeys)
	var wall_mat := finish_material(String(model.wallFinish))
	var box_mat := box_material(wall_mat)
	var timber := colour_material("timber", TIMBER_COLOUR)
	if base > 0.0:
		for i in int(round(w / GRID)) + 1:
			for j in int(round(d / GRID)) + 1:
				_stump(house, Vector3(i * GRID, 0, j * GRID), base, timber)
	for s in storeys:
		_storey(house, w, d, base + s * STOREY_M, s, wall_mat, s == 0)
		# The kit's ceiling and floor edges sit 75 mm behind the wall face; a band in the wall finish closes that gap at
		# each storey line (it showed as a pale strip, and the terrace parapet looked as if it floated).
		var y := base + s * STOREY_M + WALL_M
		var hb := (STOREY_M if s < storeys - 1 else CEILING_TOP_M) - WALL_M
		for side in [[Vector3(w + SLAB_M, hb, SLAB_M), Vector3(w / 2.0, y + hb / 2.0, 0)],
				[Vector3(w + SLAB_M, hb, SLAB_M), Vector3(w / 2.0, y + hb / 2.0, d)],
				[Vector3(SLAB_M, hb, d), Vector3(0, y + hb / 2.0, d / 2.0)], [Vector3(SLAB_M, hb, d), Vector3(w, y + hb / 2.0, d / 2.0)]]:
			_box(house, "band", side[0], side[1], box_mat, s)
	var top := base + (storeys - 1) * STOREY_M + CEILING_TOP_M
	_roof(house, model, w, d, top, wall_mat, box_mat)
	if bool(model.verandah):
		_verandah(house, w, d, base, roof_material(String(model.roofFinish)), timber)
	if base > 0.0:
		_stairs(house, w, d + (VERANDAH_M if bool(model.verandah) else SLAB_M / 2.0), base, timber)
	if bool(model.attached):
		var h := top + PARAPET_M
		for x in [0.0, w]:
			_box(house, "party_wall", Vector3(SLAB_M * 2, h, d), Vector3(x, h / 2.0, d / 2.0), box_mat, -1)
	var ground: Node3D = (load(KIT + "ground_200.glb") as PackedScene).instantiate()
	ground.name = "ground"
	ground.position = Vector3(w / 2.0, 0, d / 2.0)
	ground.set_meta("kind", "ground")
	ground.set_meta("storey", -1)
	_paint(ground, load(TEXTURED.lawn))
	house.add_child(ground)
	return house


## How far the roof rises above the top of the walls: half the shorter side at the pitch (0 for a flat roof).
static func rise(model: Dictionary) -> float:
	if String(model.roofForm) == "flat":
		return 0.0
	return minf(float(model.widthM), float(model.depthM)) / 2.0 * tan(deg_to_rad(float(model.roofPitchDeg)))


static func colour_material(name: String, colour: Color) -> StandardMaterial3D:
	var m := StandardMaterial3D.new()
	m.resource_name = name
	m.albedo_color = colour
	m.roughness = 0.9
	m.cull_mode = BaseMaterial3D.CULL_DISABLED
	return m


## The material a wall finish is drawn in: its audited textured material, or its colour, with sheet joints (fibro,
## varying along the wall) projected in world metres so they line up across the kit pieces.
static func finish_material(finish: String) -> BaseMaterial3D:
	if FINISH_MATERIALS.has(finish):
		return load(FINISH_MATERIALS[finish])
	var m := colour_material("finish_" + finish, FINISH_COLOURS.get(finish, FINISH_COLOURS.concrete))
	if finish != "fibro":
		return m
	var n := 64
	var img := Image.create(n, 4, false, Image.FORMAT_RGB8)
	for i in n:
		# A 50 mm cover strip with shaded edges.
		var shade := 0.8 if i in [0, 3] else (0.95 if i < 3 else 1.0)
		for k in 4:
			img.set_pixel(i, k, Color(shade, shade, shade))
	img.generate_mipmaps()
	m.albedo_texture = ImageTexture.create_from_image(img)
	m.uv1_triplanar = true
	m.uv1_world_triplanar = true
	m.uv1_scale = Vector3.ONE / SHEET_M
	return m


## The wall finish for box pieces (bands, party walls, parapets): a box's UVs run 0 to 1 per face, not in metres, so a
## textured finish is projected in world metres instead. Colour and fibro materials are returned as they are.
static func box_material(wall_mat: BaseMaterial3D) -> BaseMaterial3D:
	if wall_mat.resource_path == "":
		return wall_mat
	var m := wall_mat.duplicate() as BaseMaterial3D
	m.uv1_triplanar = true
	m.uv1_world_triplanar = true
	return m


## The material a roof finish is drawn in: its audited textured material, or a flat colour.
static func roof_material(finish: String) -> Material:
	if ROOF_MATERIALS.has(finish):
		return load(ROOF_MATERIALS[finish])
	return colour_material("roof_" + finish, ROOF_COLOURS.get(finish, ROOF_COLOURS.membrane))


static func _stump(house: Node3D, at: Vector3, base: float, timber: Material) -> void:
	var h := base - SLAB_M
	_box(house, "stump", Vector3(STUMP_M, h, STUMP_M), Vector3(at.x, h / 2.0, at.z), timber, -1)


## One storey: kit floor and ceiling cells, the perimeter in kit walls (a door at the front centre on the ground floor,
## a window in every other module) and the corner posts.
static func _storey(house: Node3D, w: float, d: float, y: float, s: int, wall_mat: Material, ground_floor: bool) -> void:
	var nx := int(round(w / GRID))
	var nz := int(round(d / GRID))
	for i in nx:
		for j in nz:
			_kit(house, "floor_2x2.glb", Vector3(GRID * i + 1, y, GRID * j + 1), 0, "floor", s, load(TEXTURED.floor))
			_kit(house, "ceiling_2x2.glb", Vector3(GRID * i + 1, y, GRID * j + 1), 0, "ceiling", s, load(TEXTURED.inside))
	for i in nx:
		var front := "wall_door_2.glb" if ground_floor and i == nx / 2 else ("wall_window_2.glb" if i % 2 == 0 else "wall_2.glb")
		_wall(house, front, Vector3(GRID * i + 1, y, d), 0, s, wall_mat)
		_wall(house, "wall_window_2.glb" if i % 2 == 1 else "wall_2.glb", Vector3(GRID * i + 1, y, 0), 0, s, wall_mat)
	for j in nz:
		_wall(house, "wall_window_2.glb" if j % 2 == 1 else "wall_2.glb", Vector3(0, y, GRID * j + 1), 90, s, wall_mat)
		_wall(house, "wall_window_2.glb" if j % 2 == 0 else "wall_2.glb", Vector3(w, y, GRID * j + 1), 90, s, wall_mat)
	for corner in [Vector3(0, y, 0), Vector3(w, y, 0), Vector3(0, y, d), Vector3(w, y, d)]:
		_kit(house, "corner_post.glb", corner, 0, "wall", s, wall_mat)


static func _wall(house: Node3D, file: String, at: Vector3, turn: float, s: int, wall_mat: Material) -> void:
	_kit(house, file, at, turn, "wall", s, wall_mat)
	if file == "wall_window_2.glb":
		var win := _kit(house, "window_2.glb", at, turn, "window", s, null)
		for mi in RWHomeBase._meshes(win, []):
			for k in mi.mesh.get_surface_count():
				mi.set_surface_override_material(k, load(RWClaimSite.WINDOW_ROLES[mi.mesh.surface_get_name(k)]))


## A deck across the front at floor level, posts, and a low roof falling away from the house, under the main eave.
static func _verandah(house: Node3D, w: float, d: float, base: float, roof_mat: Material, timber: Material) -> void:
	_box(house, "verandah_deck", Vector3(w, SLAB_M, VERANDAH_M), Vector3(w / 2.0, base - SLAB_M / 2.0, d + VERANDAH_M / 2.0),
		timber, 0)
	var out := VERANDAH_M + EAVE_M
	var post_z := d + VERANDAH_M - 0.1
	var post_h := VERANDAH_HIGH_M - VERANDAH_FALL_M * (post_z - d) / out
	for i in int(round(w / GRID)) + 1:
		_box(house, "verandah_post", Vector3(0.12, post_h, 0.12), Vector3(i * GRID, base + post_h / 2.0, post_z), timber, 0)
		if base > 0.0:
			_stump(house, Vector3(i * GRID, 0, post_z), base, timber)
	var hi := base + VERANDAH_HIGH_M
	_face(house, "verandah_roof", [Vector3(0, hi, d), Vector3(w, hi, d), Vector3(w, hi - VERANDAH_FALL_M, d + out),
		Vector3(0, hi - VERANDAH_FALL_M, d + out)], Vector3(w / 2.0, base, d), roof_mat, 0)


## A straight flight from the ground up to a raised floor at `base`, centred on the front door and running out from
## `z0` (the verandah edge, or the front wall): equal risers no higher than RISER_MAX_M.
static func _stairs(house: Node3D, w: float, z0: float, base: float, timber: Material) -> void:
	var n := int(ceil(base / RISER_MAX_M))
	var rise := base / n
	var x := GRID * int(round(w / GRID) / 2) + 1.0
	for k in n:
		# Step k is the k-th from the top; each is a solid block down to the ground.
		var h := base - k * rise
		_box(house, "stairs", Vector3(STAIR_W, h, GOING_M), Vector3(x, h / 2.0, z0 + GOING_M * (k + 0.5)), timber, 0)


## The roof on walls whose top is at height `top`: hip (four slopes, ridge along the longer side; a square plan gives a
## pyramid), gable (two slopes and two gable walls) or flat (a slab). An attached house has no eaves: its roof stops at
## the walls, into box gutters on the party walls. A parapet stands above the roof across the front, or all round a
## flat roof.
static func _roof(house: Node3D, model: Dictionary, w: float, d: float, top: float, wall_mat: Material,
		box_mat: Material) -> void:
	var form := String(model.roofForm)
	var mat := roof_material(String(model.roofFinish))
	var t := tan(deg_to_rad(float(model.roofPitchDeg)))
	var e := 0.0 if bool(model.attached) else EAVE_M
	var low := top - e * t
	var inside := Vector3(w / 2.0, top - 1.0, d / 2.0)
	var r := rise(model)
	if bool(model.parapet):
		var p := r + PARAPET_M
		var front := [[Vector3(w + SLAB_M, p, SLAB_M), Vector3(w / 2.0, top + p / 2.0, d)]]
		if form == "flat":
			front += [[Vector3(w + SLAB_M, p, SLAB_M), Vector3(w / 2.0, top + p / 2.0, 0)],
				[Vector3(SLAB_M, p, d), Vector3(0, top + p / 2.0, d / 2.0)],
				[Vector3(SLAB_M, p, d), Vector3(w, top + p / 2.0, d / 2.0)]]
		for side in front:
			_box(house, "parapet", side[0], side[1], box_mat, -1)
	if form == "flat":
		_box(house, "roof", Vector3(w, SLAB_M, d), Vector3(w / 2.0, top + SLAB_M / 2.0, d / 2.0), mat, -1)
		return
	var ridge := top + r
	var along_x := w >= d
	if form == "gable":
		if along_x:
			var zm := d / 2.0
			_face(house, "roof", [Vector3(-e, ridge, zm), Vector3(w + e, ridge, zm), Vector3(w + e, low, d + e), Vector3(-e, low, d + e)], inside, mat, -1)
			_face(house, "roof", [Vector3(-e, ridge, zm), Vector3(w + e, ridge, zm), Vector3(w + e, low, -e), Vector3(-e, low, -e)], inside, mat, -1)
			for x in [0.0, w]:
				_face(house, "gable", [Vector3(x, top, 0), Vector3(x, top, d), Vector3(x, ridge, zm)], inside, wall_mat, -1)
		else:
			var xm := w / 2.0
			_face(house, "roof", [Vector3(xm, ridge, -e), Vector3(xm, ridge, d + e), Vector3(w + e, low, d + e), Vector3(w + e, low, -e)], inside, mat, -1)
			_face(house, "roof", [Vector3(xm, ridge, -e), Vector3(xm, ridge, d + e), Vector3(-e, low, d + e), Vector3(-e, low, -e)], inside, mat, -1)
			for z in [0.0, d]:
				_face(house, "gable", [Vector3(0, top, z), Vector3(w, top, z), Vector3(xm, ridge, z)], inside, wall_mat, -1)
		return
	# Hip: each ridge end sits half the shorter side in from the end walls.
	var half := minf(w, d) / 2.0
	var c := [Vector3(-e, low, -e), Vector3(w + e, low, -e), Vector3(w + e, low, d + e), Vector3(-e, low, d + e)]
	if along_x:
		var r0 := Vector3(half, ridge, d / 2.0)
		var r1 := Vector3(w - half, ridge, d / 2.0)
		_face(house, "roof", [r0, r1, c[2], c[3]], inside, mat, -1)
		_face(house, "roof", [r0, r1, c[1], c[0]], inside, mat, -1)
		_face(house, "roof", [r0, c[3], c[0]], inside, mat, -1)
		_face(house, "roof", [r1, c[1], c[2]], inside, mat, -1)
	else:
		var r0 := Vector3(w / 2.0, ridge, half)
		var r1 := Vector3(w / 2.0, ridge, d - half)
		_face(house, "roof", [r0, r1, c[2], c[1]], inside, mat, -1)
		_face(house, "roof", [r0, r1, c[3], c[0]], inside, mat, -1)
		_face(house, "roof", [r0, c[0], c[1]], inside, mat, -1)
		_face(house, "roof", [r1, c[2], c[3]], inside, mat, -1)


static func _kit(house: Node3D, file: String, at: Vector3, turn: float, kind: String, s: int, mat: Material) -> Node3D:
	var piece: Node3D = (load(KIT + file) as PackedScene).instantiate()
	piece.name = "%s_%d" % [kind, house.get_child_count()]
	piece.position = at
	piece.rotation_degrees = Vector3(0, turn, 0)
	piece.set_meta("kind", kind)
	piece.set_meta("storey", s)
	piece.set_meta("file", file)
	if mat != null:
		_paint(piece, mat)
	house.add_child(piece)
	return piece


static func _box(house: Node3D, kind: String, size: Vector3, centre: Vector3, mat: Material, s: int) -> void:
	var b := BoxMesh.new()
	b.size = size
	_add(house, kind, b, mat, s).position = centre


static func _add(house: Node3D, kind: String, mesh: Mesh, mat: Material, s: int) -> MeshInstance3D:
	var mi := MeshInstance3D.new()
	mi.name = "%s_%d" % [kind, house.get_child_count()]
	mi.mesh = mesh
	mi.material_override = mat
	mi.set_meta("kind", kind)
	mi.set_meta("storey", s)
	house.add_child(mi)
	return mi


## A flat convex face from its corners in order (a repeated corner is dropped, so a square hip's ridge collapses to a
## point). The normal points away from `inside`; UVs are in world metres so textures keep their real size.
static func _face(house: Node3D, kind: String, corners: Array, inside: Vector3, mat: Material, s: int) -> void:
	var p: Array[Vector3] = []
	for v: Vector3 in corners:
		if p.is_empty() or not v.is_equal_approx(p[-1]):
			p.append(v)
	if p.size() > 3 and p[-1].is_equal_approx(p[0]):
		p.pop_back()
	var n := Vector3.ZERO
	for i in p.size():
		var a := p[i]
		var b := p[(i + 1) % p.size()]
		n += Vector3((a.y - b.y) * (a.z + b.z), (a.z - b.z) * (a.x + b.x), (a.x - b.x) * (a.y + b.y))
	n = n.normalized()
	var centre := Vector3.ZERO
	for v in p:
		centre += v
	centre /= p.size()
	if n.dot(centre - inside) < 0.0:
		n = -n
		p.reverse()
	var across := Vector3.UP.cross(n).normalized() if absf(n.y) < 0.999 else Vector3.RIGHT
	var down := n.cross(across)
	var st := SurfaceTool.new()
	st.begin(Mesh.PRIMITIVE_TRIANGLES)
	# Godot draws clockwise triangles as the front face, seen from the side the normal points to.
	for i in range(1, p.size() - 1):
		for v in [p[0], p[i + 1], p[i]]:
			st.set_normal(n)
			st.set_uv(Vector2(v.dot(across), v.dot(down)))
			st.add_vertex(v)
	_add(house, kind, st.commit(), mat, s)


static func _paint(node: Node, mat: Material) -> void:
	for mi in RWHomeBase._meshes(node, []):
		for k in mi.mesh.get_surface_count():
			mi.set_surface_override_material(k, mat)
