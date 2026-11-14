class_name RWLightmapScene
extends SceneTree
## The mobile profile's baked home base (RWRenderProfile baked_light "lightmap", docs/PLAN.md). Writes, from
## RWHomeBase.build_world(), the scene the Godot editor bakes: every static piece with a second UV set for the lightmap,
## the sun, sky and room ceiling lights the bake needs (named with RWHomeBase.BAKE_PREFIX; the running scene removes them) and a
## LightmapGI. The area anchors and labels are left out; the running scene adds them (RWHomeBase.build_baked_world).
## Running this script only writes the scene (and keeps the current .lmbake). To rebake after the home base changes, run
##   python tools/bake_home_base_lightmap.py
## on a machine with a GPU: it writes the scene, has the Godot editor press Bake Lightmaps on a throwaway copy (Godot 4.7
## cannot bake headless or from a script; opening the editor on the real client rewrites project.godot and texture
## import settings), copies the bake back and writes the scene again so it keeps the new .lmbake.
## The look audit (harness/look_audit.gd) compares the saved scene with a fresh generation and checks the bake data.
## Each saved mesh records the inputs it was unwrapped from (UNWRAP_META); the staleness check compares those with the
## inputs today and never re-runs the unwrap, because lightmap_unwrap gives other vertices on Linux than on Windows from
## the same files (measured 14 Nov 2026: the cabinet, coffee table and sofa came out with other vertex counts).

const SCENE := RWHomeBase.LIGHTMAP_SCENE
const MESH_DIR := "res://levels/l1_home_base/lightmap/meshes/"
## Metres per lightmap texel when the second UV set is laid out, by piece kind; the 200 m lawn gets a coarse grid.
const TEXEL_M := {"lawn": 2.0}
const DEFAULT_TEXEL_M := 0.1
## Kinds left out of the bake: the window inserts. With their glass in the bake, less sky light reached the rooms (frame
## comparison, 14 Nov 2026). Left out, they take the sky ambient light and the room probes instead.
const UNBAKED_KINDS := ["window"]
## Light bounces in the bake. The desktop look's SDFGI feeds every bounce back (sdfgi_bounce_feedback 1.0); 8 bounces
## carry most of that light into the rooms.
const BOUNCES := 8
## One warm ceiling light per roofed room (RWHomeBase.roofed_rooms), baked only: daylight through the windows alone left
## the office at a mean luminance of 0.21 against 0.37 for the old stand-in (frame comparison, 14 Nov 2026). The light
## hangs CEILING_DROP_M below the room's top, centred, and reaches ROOM_LIGHT_RANGE_M.
const ROOM_LIGHT_ENERGY := 1.5
const ROOM_LIGHT_RANGE_M := 6.0
const ROOM_LIGHT_COLOR := Color(1.0, 0.92, 0.82)
const CEILING_DROP_M := 0.3
## The metadata key on each saved mesh: the text of the inputs it was unwrapped from (unwrap_inputs).
const UNWRAP_META := "rw_unwrap_inputs"


func _init() -> void:
	var data_path := String(RWRenderProfile.PROFILES[RWRenderProfile.MOBILE]["lightmap_data"])
	var data: LightmapGIData = null
	if ResourceLoader.exists(data_path):
		data = load(data_path)
	var meshes := {}
	var world := build(meshes, data)
	DirAccess.make_dir_recursive_absolute(ProjectSettings.globalize_path(MESH_DIR))
	var code := 0
	for src in meshes:
		var e: Dictionary = meshes[src]
		(e["mesh"] as ArrayMesh).take_over_path(e["path"])
		if ResourceSaver.save(e["mesh"], e["path"]) != OK:
			printerr("cannot save ", e["path"])
			code = 1
	_own(world, world)
	var packed := PackedScene.new()
	if packed.pack(world) != OK or ResourceSaver.save(packed, SCENE) != OK:
		printerr("cannot save ", SCENE)
		code = 1
	print("lightmap scene: %d pieces, %d meshes, light data %s -> %s" % [world.get_child_count() - 3 - RWHomeBase.roofed_rooms().size(), meshes.size(),
		data_path if data else "<none: bake it with tools/bake_home_base_lightmap.py>", SCENE])
	world.free()
	quit(code)


## The scene to bake, built fresh from RWHomeBase.build_world(). `meshes` collects one entry per source mesh
## ({source mesh: {"mesh", "path", "inputs"}}); `data` is the LightmapGIData the LightmapGI keeps, or null. With `unwrap`
## false the pieces keep their source meshes and nothing is unwrapped: the staleness check needs only the node text and
## the inputs, and a fresh unwrap is not reproducible across platforms.
static func build(meshes: Dictionary, data: LightmapGIData, unwrap: bool = true) -> Node3D:
	var hb := RWHomeBase.new()
	var src := hb.build_world()
	hb.free()
	var world := Node3D.new()
	world.name = "World"
	var i := 0
	for piece in src.get_children():
		if not piece.has_meta("kind"):
			continue
		var out := Node3D.new()
		out.name = "piece_%03d" % i
		i += 1
		out.transform = (piece as Node3D).transform
		out.set_meta("kind", piece.get_meta("kind"))
		world.add_child(out)
		var file := String(piece.scene_file_path).get_file().get_basename()
		var texel: float = TEXEL_M.get(String(piece.get_meta("kind")), DEFAULT_TEXEL_M)
		for mi in RWHomeBase._meshes(piece, []):
			var rel := _relative(mi, piece)
			var m := MeshInstance3D.new()
			m.name = rel[0]
			m.transform = rel[1]
			m.mesh = _unwrapped((mi as MeshInstance3D).mesh, texel, rel[1], file + "__" + rel[0], meshes,
				String(piece.scene_file_path), unwrap)
			for s in (mi as MeshInstance3D).get_surface_override_material_count():
				m.set_surface_override_material(s, (mi as MeshInstance3D).get_surface_override_material(s))
			m.cast_shadow = (mi as MeshInstance3D).cast_shadow
			m.gi_mode = GeometryInstance3D.GI_MODE_DISABLED if String(piece.get_meta("kind")) in UNBAKED_KINDS else GeometryInstance3D.GI_MODE_STATIC
			out.add_child(m)
	src.free()
	# The bake's indirect light takes its strength from the desktop look's SDFGI (one owner: training_room_env.tres):
	# the sun's share scaled by sdfgi_energy, each bounce kept at sdfgi_bounce_feedback. The sky is the mobile profile's
	# own environment (custom-sky mode lit the rooms darker and green-tinted in a test bake, 14 Nov 2026).
	var desk: Environment = load(RWRenderProfile.PROFILES[RWRenderProfile.DESKTOP]["environment"])
	var sun := RWHomeBase.build_sun()
	sun.name = "BakeSun"
	sun.light_indirect_energy = desk.sdfgi_energy
	world.add_child(sun)
	var env := RWHomeBase.build_environment(RWRenderProfile.MOBILE)
	env.name = "BakeEnvironment"
	world.add_child(env)
	var rooms := RWHomeBase.roofed_rooms()
	var ids := rooms.keys()
	ids.sort()
	for room in ids:
		var box: AABB = rooms[room]
		var lamp := OmniLight3D.new()
		lamp.name = RWHomeBase.BAKE_PREFIX + "Light_" + String(room)
		lamp.position = Vector3(box.get_center().x, box.end.y - CEILING_DROP_M, box.get_center().z)
		lamp.light_energy = ROOM_LIGHT_ENERGY
		lamp.light_color = ROOM_LIGHT_COLOR
		lamp.omni_range = ROOM_LIGHT_RANGE_M
		lamp.shadow_enabled = true
		lamp.light_bake_mode = Light3D.BAKE_STATIC
		world.add_child(lamp)
	var lm := LightmapGI.new()
	lm.name = "LightmapGI"
	lm.quality = LightmapGI.BAKE_QUALITY_MEDIUM
	lm.bounces = BOUNCES
	lm.bounce_indirect_energy = desk.sdfgi_bounce_feedback
	lm.directional = false
	lm.interior = false
	lm.use_denoiser = true
	lm.environment_mode = LightmapGI.ENVIRONMENT_MODE_SCENE
	lm.generate_probes_subdiv = LightmapGI.GENERATE_PROBES_DISABLED
	lm.light_data = data
	world.add_child(lm)
	return world


## A mesh node's name and transform relative to its piece (the glTF path joined with "_").
static func _relative(mi: Node, piece: Node) -> Array:
	var t := Transform3D.IDENTITY
	var names := PackedStringArray()
	var n := mi
	while n != piece:
		if n is Node3D:
			t = (n as Node3D).transform * t
		names.insert(0, String(n.name))
		n = n.get_parent()
	return ["_".join(names).validate_node_name(), t]


static func _unwrapped(src: Mesh, texel: float, xform: Transform3D, name: String, meshes: Dictionary, source: String,
		unwrap: bool) -> Mesh:
	if meshes.has(src):
		return meshes[src]["mesh"]
	var inputs := unwrap_inputs(source, name, src.get_surface_count(), texel, xform)
	if not unwrap:
		meshes[src] = {"mesh": src, "path": MESH_DIR + name + ".res", "inputs": inputs}
		return src
	var am := ArrayMesh.new()
	for s in src.get_surface_count():
		var arrays := src.surface_get_arrays(s)
		arrays[Mesh.ARRAY_TEX_UV2] = null
		am.add_surface_from_arrays(src.surface_get_primitive_type(s), arrays)
		am.surface_set_name(s, src.surface_get_name(s))
		am.surface_set_material(s, src.surface_get_material(s))
	if am.lightmap_unwrap(xform, texel) != OK:
		push_error("lightmap_unwrap failed for " + name)
	am.set_meta(UNWRAP_META, inputs)
	meshes[src] = {"mesh": am, "path": MESH_DIR + name + ".res", "inputs": inputs}
	return am


## The text of what one mesh is unwrapped from: the source scene file and every file that decides its geometry (the file
## itself, its .import settings, and for a .gltf the buffers it names), each with its sha256 (text files read with CRLF
## as LF, so a Windows and a Linux checkout agree), the mesh's name and surface count, the texel size and the transform.
## Two meshes with the same text come from the same bytes and the same unwrap settings.
static func unwrap_inputs(source: String, name: String, surfaces: int, texel: float, xform: Transform3D) -> String:
	var files: Array[String] = [source, source + ".import"]
	if source.get_extension() == "gltf":
		var doc: Variant = JSON.parse_string(FileAccess.get_file_as_string(source))
		if typeof(doc) == TYPE_DICTIONARY:
			for b in (doc as Dictionary).get("buffers", []):
				var uri := String((b as Dictionary).get("uri", ""))
				if uri != "" and not uri.begins_with("data:"):
					files.append(source.get_base_dir().path_join(uri.uri_decode()))
	var parts := PackedStringArray(["mesh=" + name, "surfaces=%d" % surfaces, "texel=%s" % texel,
		"xform=" + str(xform).replace(" ", "")])
	for f in files:
		parts.append("%s=%s" % [f, _file_sha256(f)])
	return " ".join(parts)


static func _file_sha256(path: String) -> String:
	if not FileAccess.file_exists(path):
		return "<missing>"
	if path.get_extension() in ["gltf", "import", "tscn", "tres"]:
		return FileAccess.get_file_as_string(path).replace("\r\n", "\n").sha256_text()
	return FileAccess.get_sha256(path)


static func _own(node: Node, owner: Node) -> void:
	for c in node.get_children():
		c.owner = owner
		_own(c, owner)


## A canonical text of a baked scene: each node's path, class, transform, kind, mesh file, materials and the LightmapGI
## and bake-only settings. Two scenes with the same text place the same geometry for the bake. `meshes` (from build())
## names the file each unsaved mesh will be saved to.
static func dump(world: Node, meshes: Dictionary = {}) -> String:
	var paths := {}
	for src in meshes:
		paths[meshes[src]["mesh"]] = meshes[src]["path"]
	var out := PackedStringArray()
	_dump(world, world, out, paths)
	return "\n".join(out)


static func _dump(world: Node, n: Node, out: PackedStringArray, paths: Dictionary) -> void:
	var s := "%s %s" % [String(world.get_path_to(n)), n.get_class()]
	if n is Node3D:
		s += " t=" + str((n as Node3D).transform).replace(" ", "")
	if n.has_meta("kind"):
		s += " kind=" + String(n.get_meta("kind"))
	if n is MeshInstance3D:
		var mi := n as MeshInstance3D
		var path := "<none>"
		if mi.mesh:
			path = String(paths[mi.mesh]) if paths.has(mi.mesh) else (mi.mesh.resource_path if mi.mesh.resource_path != "" else "<unsaved>")
		s += " mesh=%s gi=%d shadow=%d" % [path, mi.gi_mode, mi.cast_shadow]
		for i in mi.get_surface_override_material_count():
			var m := mi.get_surface_override_material(i)
			s += " m%d=%s" % [i, m.resource_path if m else "<none>"]
	if n is DirectionalLight3D:
		var l := n as DirectionalLight3D
		s += " rot=%s col=%s e=%s ind=%s ang=%s sh=%s bake=%d" % [l.rotation_degrees, l.light_color, l.light_energy, l.light_indirect_energy,
			l.light_angular_distance, l.shadow_enabled, l.light_bake_mode]
	if n is WorldEnvironment:
		s += " env=" + (n as WorldEnvironment).environment.resource_path
	if n is LightmapGI:
		var lm := n as LightmapGI
		s += " q=%d b=%d bie=%s dir=%s int=%s den=%s envm=%d probes=%d" % [lm.quality, lm.bounces,
			lm.bounce_indirect_energy, lm.directional, lm.interior, lm.use_denoiser, lm.environment_mode, lm.generate_probes_subdiv]
	if n is OmniLight3D:
		var o := n as OmniLight3D
		s += " col=%s e=%s range=%s sh=%s bake=%d" % [o.light_color, o.light_energy, o.omni_range, o.shadow_enabled, o.light_bake_mode]
	out.append(s)
	for c in n.get_children():
		_dump(world, c, out, paths)


## The saved scene against a fresh generation from home_base.gd: same node text, and every saved mesh unwrapped from the
## inputs a fresh generation names today (UNWRAP_META). Empty when they match. Named limit: this proves which bytes and
## settings each mesh was unwrapped from, not that its vertices are the unwrap of them (that output is not reproducible
## across platforms); the meshes are committed beside the bake that was made from them.
static func stale_findings(saved: Node, fresh: Node, fresh_meshes: Dictionary) -> Array[String]:
	var out: Array[String] = []
	var a := dump(saved).split("\n")
	var b := dump(fresh, fresh_meshes).split("\n")
	for i in maxi(a.size(), b.size()):
		var la: String = a[i] if i < a.size() else "<end>"
		var lb: String = b[i] if i < b.size() else "<end>"
		if la != lb:
			out.append("baked scene is stale (rebake: python tools/bake_home_base_lightmap.py): saved '%s', home_base.gd gives '%s'" % [la, lb])
			return out
	for src in fresh_meshes:
		var e: Dictionary = fresh_meshes[src]
		var saved_mesh: Mesh = load(e["path"]) if ResourceLoader.exists(e["path"]) else null
		var want: String = e["inputs"]
		if saved_mesh == null or saved_mesh.get_surface_count() != (e["mesh"] as Mesh).get_surface_count():
			out.append("baked scene is stale: mesh %s is missing or has other surfaces" % e["path"])
			continue
		var got := String(saved_mesh.get_meta(UNWRAP_META, ""))
		if got != want:
			out.append("baked scene is stale (rebake: python tools/bake_home_base_lightmap.py): mesh %s was unwrapped from '%s', today's inputs are '%s'" % [
				e["path"], got if got != "" else "<no record>", want])
	return out


## The saved scene against home_base.gd: it loads and matches a fresh generation. Its bake data is checked on the live
## home base by RWRenderProfile.live_findings (exactly one LightmapGI, the profile's data file, every static mesh a user).
static func findings(scene_path: String = SCENE) -> Array[String]:
	var out: Array[String] = []
	var packed: PackedScene = load(scene_path) if ResourceLoader.exists(scene_path) else null
	if packed == null:
		out.append("no lightmap scene at %s (no light data)" % scene_path)
		return out
	var saved := packed.instantiate()
	var meshes := {}
	var fresh := build(meshes, null, false)
	out.append_array(stale_findings(saved, fresh, meshes))
	saved.free()
	fresh.free()
	return out
