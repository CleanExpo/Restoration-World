class_name RWRenderProfile
extends RefCounted
## The two render profiles and the one place that says which one is running (docs/PLAN.md, "Render profiles").
##
## - "desktop": Forward+ (project.godot rendering_method). SSAO, SDFGI, glow and light fog. The R1 look.
## - "mobile": Godot's Mobile renderer, the profile for both the iPhone and the iPad builds (DR-006) and for a
##   desktop preview export. Godot 4.7 has no SSAO,
##   SSIL, SDFGI, VoxelGI, screen-space reflections, volumetric fog or TAA there (godot-docs tutorials/rendering/
##   renderers.rst). It keeps glow and depth fog, adds reflection probes (8 per mesh) and 4x MSAA.
##
## Which profile runs follows the renderer the engine started with, so the project settings decide it per export:
##   rendering/renderer/rendering_method.mobile     iOS and Android exports (Godot's built-in "mobile" feature tag)
##   rendering/renderer/rendering_method.rw_mobile  any export preset whose custom features hold FEATURE_TAG
## Any renderer other than Forward+ takes the mobile profile at run time: Compatibility lacks the same effects (and
## more). The checks do not use that mapping: harness/profile_live_check.gd requires the renderer to be the profile's
## own rendering_method, exactly.
## Headsets are out of scope: Godot's own pages disagree on Mobile versus Compatibility for Android headsets.
##
## Baked lighting: the mobile profile should light the interiors with LightmapGI. Godot cannot bake a lightmap from a
## script or headless (a contributor on the Godot forum, cited in the research note of 13 Nov 2026), and the home base
## is built in code, so there is no saved scene to bake into yet. Until it is, the stand-in below is the sky's ambient
## light (the look audit holds the sky share at 0.75 or more) plus one reflection probe per room. BAKED_LIGHT names
## which one a profile uses, and the look audit checks it.

const FEATURE_TAG := "rw_mobile"
const DESKTOP := "desktop"
const MOBILE := "mobile"
const STANDIN_REASON := "Godot 4.7 cannot bake LightmapGI from a script or headless, and the home base is built in code with no saved scene to bake into; stand-in: sky ambient light plus one reflection probe per room"

## Per profile: the renderer it is for, its environment, the effects it must have on and must have off, whether it
## places reflection probes (true: exactly one interior, box-projected probe per room of RWHomeBase.roofed_rooms, on the
## room's box; false: none), its 3D MSAA, and its baked-light source ("lightmap", or "standin" with STANDIN_REASON).
## The look audit (harness/look_audit.gd) reads this table; it is the only copy of each profile's feature list.
const PROFILES := {
	DESKTOP: {
		"rendering_method": "forward_plus",
		"environment": "res://assets/environment/training_room_env.tres",
		"effects_on": ["ssao", "sdfgi", "glow", "fog"],
		"effects_off": [],
		"reflection_probes": false,
		"msaa_3d": Viewport.MSAA_DISABLED,
		"baked_light": "none",
	},
	MOBILE: {
		"rendering_method": "mobile",
		"environment": "res://assets/environment/training_room_env_mobile.tres",
		"effects_on": ["glow", "fog"],
		"effects_off": ["ssao", "ssil", "sdfgi", "ssr", "volumetric_fog"],
		"reflection_probes": true,
		"msaa_3d": Viewport.MSAA_4X,
		"baked_light": "standin",
	},
}


## The profile for the renderer this engine is running (the --rendering-method command line included).
static func active() -> String:
	return for_rendering_method(RenderingServer.get_current_rendering_method())


static func for_rendering_method(method: String) -> String:
	return DESKTOP if method == "forward_plus" else MOBILE


## Whether an effect is on in an environment, by the names PROFILES uses.
static func effect_on(env: Environment, effect: String) -> bool:
	match effect:
		"ssao":
			return env.ssao_enabled
		"ssil":
			return env.ssil_enabled
		"sdfgi":
			return env.sdfgi_enabled
		"ssr":
			return env.ssr_enabled
		"volumetric_fog":
			return env.volumetric_fog_enabled
		"glow":
			return env.glow_enabled
		"fog":
			return env.fog_enabled
	push_error("unknown effect: " + effect)
	return false


## Sets the profile's 3D MSAA on a viewport. The desktop profile leaves the project setting (off) as it is.
static func apply_viewport(viewport: Viewport, profile: String) -> void:
	viewport.msaa_3d = PROFILES[profile]["msaa_3d"]


## Every node at or under `root`, internal children included, in tree order. The one tree walk: live_setup and
## state_dump both read the tree through it, so neither can look at less of it.
static func tree_nodes(root: Node) -> Array[Node]:
	var out: Array[Node] = []
	var stack: Array[Node] = [root]
	while not stack.is_empty():
		var n: Node = stack.pop_back()
		out.append(n)
		var kids := n.get_children(true)
		kids.reverse()
		for c in kids:
			stack.append(c)
	return out


## What a profile actually left on a live node and its viewport (RWHomeBase.apply_render_profile): the environments
## of every WorldEnvironment and every ReflectionProbe anywhere under it (tree_nodes), and the viewport's 3D MSAA.
## The look audit and harness/profile_live_check.gd both read the scene through this, never through the builders.
static func live_setup(node: Node, viewport: Viewport) -> Dictionary:
	var envs: Array = []
	var probes: Array = []
	for c in tree_nodes(node):
		if c is WorldEnvironment:
			envs.append((c as WorldEnvironment).environment)
		elif c is ReflectionProbe:
			probes.append(c)
	return {"environments": envs, "probes": probes, "msaa_3d": int(viewport.msaa_3d)}


## The committed state dump a profile must produce on the live scene tree (harness/profile_live_check.gd).
static func expected_state_path(profile: String) -> String:
	return "res://harness/expected/render_state_%s.txt" % profile


## The full stored state under `top`, as text: the comparison harness/profile_live_check.gd makes byte for byte with
## expected_state_path(profile). It replaces a manifest of hand-picked properties: five release reviews (e6b0ea3 to
## 8b4ba47) each found a property outside the picked list that changed the render and passed. Nothing is picked here.
## - "renderer <method>";
## - for every node of tree_nodes(top), internal ones included: "node <path> <class>", then one line per stored property
##   (PROPERTY_USAGE_STORAGE) whose value is not the class default. Script variables are always written. When `top` is
##   the root window this covers the window and viewport settings, every autoload and the whole home base;
## - every resource those values reach, in the order first met, labelled R0, R1, ...: "resource R<k> <class> <path>",
##   then its stored properties the same way, so a value changed inside a loaded file (fog density on the .tres
##   environment, a material's colour) is written even though the path is the same. Scripts are written by path only.
## Values are written exactly, except: floats round to 0.00001 (-0 is 0); large packed arrays are written as length and
## sha256; and a mesh surface's vertex_data (see _mesh_surfaces). A value equal to its class default is left out, so a
## change to the default is a line that goes missing, which the comparison sees the same way.
## Named limit: state the engine keeps below these objects is not in the dump: direct RenderingServer, RenderingDevice
## and ProjectSettings calls. tools/check_render_writes.py refuses those in game code.
static func state_dump(top: Node, renderer: String) -> String:
	var ctx := {"top": top, "ids": {}, "queue": [], "lines": [], "class_props": {}, "fresh": {}}
	var lines: Array = ctx["lines"]
	lines.append("renderer " + renderer)
	for n in tree_nodes(top):
		var path := _path(top, n)
		lines.append("node %s %s" % [path, n.get_class()])
		_dump_props(n, path, ctx)
	var queue: Array = ctx["queue"]
	var i := 0
	while i < queue.size():
		var r: Resource = queue[i]
		var label: String = ctx["ids"][r.get_instance_id()]
		lines.append("resource %s %s %s%s" % [label, r.get_class(), _q(r.resource_path), _file_sha(r.resource_path, ctx)])
		_dump_props(r, label, ctx)
		i += 1
	return "\n".join(PackedStringArray(lines)) + "\n"


static func _dump_props(o: Object, label: String, ctx: Dictionary) -> void:
	var cls := o.get_class()
	for p in o.get_property_list():
		var usage := int(p["usage"])
		if not (usage & PROPERTY_USAGE_STORAGE):
			continue
		var pname: String = p["name"]
		var v: Variant = o.get(pname)
		if pname == "script" and v == null:
			continue
		if not (usage & PROPERTY_USAGE_SCRIPT_VARIABLE) and _class_props(cls, ctx).has(pname):
			var def: Variant = ClassDB.class_get_property_default_value(cls, pname)
			if typeof(def) == typeof(v) and v == def:
				continue
		if o is ArrayMesh and pname == "_surfaces":
			v = _mesh_surfaces(o as ArrayMesh, v, ctx)
		(ctx["lines"] as Array).append("%s .%s=%s" % [label, pname, _val(v, ctx)])


## " file=<sha256>" of the file a resource was loaded from (the part of its path before "::"), or "" for a resource made
## at run time. Text files are hashed with CRLF read as LF, so a Windows checkout and a Linux one give the same sha256.
## Files that file pulls in (a glTF's .bin and textures) are not hashed here: the texture resources carry their own
## line, and tools/check_kit.py and the claim audit pin every kit, equipment and prop file by sha256.
static func _file_sha(path: String, ctx: Dictionary) -> String:
	var file := path.get_slice("::", 0)
	if file == "":
		return ""
	if not ctx.has("files"):
		ctx["files"] = {}
	var cache: Dictionary = ctx["files"]
	if not cache.has(file):
		if not FileAccess.file_exists(file):
			cache[file] = " file=missing"
		elif file.get_extension() in ["tres", "tscn", "gltf", "gdshader", "json", "import", "cfg", "txt"]:
			cache[file] = " file=" + FileAccess.get_file_as_string(file).replace("\r\n", "\n").sha256_text().left(16)
		else:
			cache[file] = " file=" + _sha(FileAccess.get_file_as_bytes(file))
	return cache[file]


static func _class_props(cls: String, ctx: Dictionary) -> Dictionary:
	var cache: Dictionary = ctx["class_props"]
	if not cache.has(cls):
		var names := {}
		for q in ClassDB.class_get_property_list(cls):
			names[q["name"]] = true
		cache[cls] = names
	return cache[cls]


## A mesh surface's vertex_data packs positions, normals and tangents. Godot's importer squeezes the normals and tangents
## into 16-bit numbers, and the packed bytes differ between the Windows and Linux builds of Godot 4.7.2 (measured 14 Nov
## 2026: up to 0.00009, on 2 of the 19 imported models; positions and UVs equal). So vertex_data is written as
## "as-imported" when the bytes equal a fresh load of the same imported file on this machine (the same build, so the same
## packing), and as the bytes' own length and sha256 when they do not, or when the mesh has no file. A normal edited in
## place therefore drops "as-imported"; a change to the file itself changes the file sha256 in the resource line.
static func _mesh_surfaces(mesh: ArrayMesh, surfaces: Array, ctx: Dictionary) -> Array:
	var fresh: Variant = _fresh_surfaces(mesh.resource_path, ctx)
	var out: Array = []
	for i in surfaces.size():
		var s: Dictionary = (surfaces[i] as Dictionary).duplicate()
		var bytes: PackedByteArray = s.get("vertex_data", PackedByteArray())
		var same: bool = fresh is Array and i < (fresh as Array).size() and typeof(fresh[i]) == TYPE_DICTIONARY 			and (fresh[i] as Dictionary).get("vertex_data", null) == bytes
		s["vertex_data"] = "as-imported" if same else "bytes(n=%d sha=%s)" % [bytes.size(), _sha(bytes)]
		out.append(s)
	return out


## The surfaces of the mesh at `path` as a fresh load gives them, bypassing the resource cache, or null. A path
## "<file>::<id>" names a mesh inside an imported scene: the scene is loaded fresh and the mesh with that scene id taken,
## from a MeshInstance3D or from such a mesh's shadow_mesh (the importer makes one per mesh).
static func _fresh_surfaces(path: String, ctx: Dictionary) -> Variant:
	if path == "":
		return null
	var cache: Dictionary = ctx["fresh"]
	if cache.has(path):
		return cache[path]
	var parts := path.split("::")
	var found: Variant = null
	var res := ResourceLoader.load(parts[0], "", ResourceLoader.CACHE_MODE_IGNORE_DEEP)
	if parts.size() == 1 and res is ArrayMesh:
		found = res.get("_surfaces")
	elif parts.size() == 2 and res is PackedScene:
		var inst := (res as PackedScene).instantiate()
		for n in tree_nodes(inst):
			var m: Mesh = (n as MeshInstance3D).mesh if n is MeshInstance3D else null
			for candidate in ([m, (m as ArrayMesh).shadow_mesh] if m is ArrayMesh else []):
				if candidate is ArrayMesh and (candidate as ArrayMesh).resource_scene_unique_id == parts[1]:
					found = candidate.get("_surfaces")
			if found != null:
				break
		inst.free()
	cache[path] = found
	return found


static func _val(v: Variant, ctx: Dictionary) -> String:
	match typeof(v):
		TYPE_NIL:
			return "null"
		TYPE_BOOL, TYPE_INT, TYPE_VECTOR2I, TYPE_VECTOR3I, TYPE_VECTOR4I, TYPE_RECT2I:
			return var_to_str(v)
		TYPE_FLOAT:
			return _f(v)
		TYPE_STRING, TYPE_STRING_NAME, TYPE_NODE_PATH:
			return _q(str(v))
		TYPE_VECTOR2:
			return _fl([v.x, v.y])
		TYPE_VECTOR3:
			return _fl([v.x, v.y, v.z])
		TYPE_VECTOR4, TYPE_QUATERNION:
			return _fl([v.x, v.y, v.z, v.w])
		TYPE_COLOR:
			return _fl([v.r, v.g, v.b, v.a])
		TYPE_RECT2:
			return _fl([v.position.x, v.position.y, v.size.x, v.size.y])
		TYPE_AABB:
			return _fl([v.position.x, v.position.y, v.position.z, v.size.x, v.size.y, v.size.z])
		TYPE_PLANE:
			return _fl([v.normal.x, v.normal.y, v.normal.z, v.d])
		TYPE_BASIS:
			return _fl([v.x.x, v.x.y, v.x.z, v.y.x, v.y.y, v.y.z, v.z.x, v.z.y, v.z.z])
		TYPE_TRANSFORM2D:
			return _fl([v.x.x, v.x.y, v.y.x, v.y.y, v.origin.x, v.origin.y])
		TYPE_TRANSFORM3D:
			var b: Basis = v.basis
			return _fl([b.x.x, b.x.y, b.x.z, b.y.x, b.y.y, b.y.z, b.z.x, b.z.y, b.z.z, v.origin.x, v.origin.y, v.origin.z])
		TYPE_PROJECTION:
			return _fl([v.x.x, v.x.y, v.x.z, v.x.w, v.y.x, v.y.y, v.y.z, v.y.w, v.z.x, v.z.y, v.z.z, v.z.w,
				v.w.x, v.w.y, v.w.z, v.w.w])
		TYPE_OBJECT:
			return _obj(v, ctx)
		TYPE_ARRAY:
			var parts := PackedStringArray()
			for x in v:
				parts.append(_val(x, ctx))
			return "[" + ", ".join(parts) + "]"
		TYPE_DICTIONARY:
			var parts := PackedStringArray()
			for k in v:
				parts.append(_val(k, ctx) + ": " + _val(v[k], ctx))
			return "{" + ", ".join(parts) + "}"
		TYPE_PACKED_BYTE_ARRAY:
			return "bytes(n=%d sha=%s)" % [v.size(), _sha(v)]
		TYPE_PACKED_INT32_ARRAY, TYPE_PACKED_INT64_ARRAY, TYPE_PACKED_STRING_ARRAY:
			return "%s(n=%d sha=%s)" % [type_string(typeof(v)), v.size(), str(v).sha256_text().left(16)]
		TYPE_PACKED_FLOAT32_ARRAY, TYPE_PACKED_FLOAT64_ARRAY, TYPE_PACKED_VECTOR2_ARRAY, TYPE_PACKED_VECTOR3_ARRAY, \
				TYPE_PACKED_VECTOR4_ARRAY, TYPE_PACKED_COLOR_ARRAY:
			var parts := PackedStringArray()
			for x in v:
				parts.append(_val(x, ctx))
			return "%s(n=%d sha=%s)" % [type_string(typeof(v)), v.size(), ",".join(parts).sha256_text().left(16)]
		TYPE_RID:
			return "rid"
		TYPE_CALLABLE:
			return "callable"
		TYPE_SIGNAL:
			return "signal"
	return "<%s>" % type_string(typeof(v))


static func _obj(o: Object, ctx: Dictionary) -> String:
	if o == null:
		return "null"
	if o is Script:
		return "script(%s)" % (o as Script).resource_path
	if o is Resource:
		var ids: Dictionary = ctx["ids"]
		var key := o.get_instance_id()
		if not ids.has(key):
			ids[key] = "R%d" % ids.size()
			(ctx["queue"] as Array).append(o)
		return ids[key]
	if o is Node:
		var top: Node = ctx["top"]
		return "node(%s)" % (_path(top, o) if o == top or top.is_ancestor_of(o) else "outside")
	return "object(%s)" % o.get_class()


static func _sha(b: PackedByteArray) -> String:
	var h := HashingContext.new()
	h.start(HashingContext.HASH_SHA256)
	if not b.is_empty():
		h.update(b)
	return h.finish().hex_encode().left(16)


static func _q(s: String) -> String:
	return "\"" + s.c_escape() + "\""


static func _f(x: float) -> String:
	var r := snappedf(x, 0.00001)
	return String.num(0.0 if absf(r) < 0.000005 else r, 5)


static func _fl(xs: Array) -> String:
	var parts := PackedStringArray()
	for x in xs:
		parts.append(_f(x))
	return "(" + ",".join(parts) + ")"


## A node's path from `root`. A name Godot generated ("@Class@<counter>") depends on how many unnamed nodes were made
## before it, so that segment is written as "#<child index>" instead, which only depends on the tree.
static func _path(root: Node, n: Node) -> String:
	if n == root:
		return "."
	var parts: Array[String] = []
	var at := n
	while at != root and at != null:
		var name := String(at.name)
		parts.push_front("#%d" % at.get_index(true) if name.begins_with("@") else name)
		at = at.get_parent()
	return "/".join(PackedStringArray(parts))


## The lines one dump has and the other lacks, for a readable failure: "- " expected only, "+ " live only.
static func state_diff(expected: String, live: String) -> Array[String]:
	var e := {}
	var l := {}
	for line in expected.split("\n", false):
		e[line] = true
	for line in live.split("\n", false):
		l[line] = true
	var out: Array[String] = []
	for line in e:
		if not l.has(line):
			out.append("- " + line)
	for line in l:
		if not e.has(line):
			out.append("+ " + line)
	return out


## Every way a live setup (live_setup) differs from a profile's entry `spec`, given the rooms that need a probe
## ({room id: box}, RWHomeBase.roofed_rooms). Exact, not a range: one environment, the profile's own; where the profile
## places probes, exactly one interior, box-projected probe on each room's box and no other probe; otherwise no probe;
## the viewport at the profile's 3D MSAA. Empty = the live setup is the profile. The one owner of this comparison: the
## look audit and harness/profile_live_check.gd both call it (release reviews of e6b0ea3 and 0eda858, P1: the checks had
## accepted a looser setup than the profile names).
static func live_findings(live: Dictionary, spec: Dictionary, rooms: Dictionary, label: String) -> Array[String]:
	var out: Array[String] = []
	var envs: Array = live["environments"]
	if envs.size() != 1:
		out.append("%s: %d environments attached (needs exactly 1)" % [label, envs.size()])
	elif envs[0] == null or (envs[0] as Environment).resource_path != String(spec["environment"]):
		out.append("%s: the attached environment is %s, not %s" % [label,
			(envs[0] as Environment).resource_path if envs[0] != null else "<none>", spec["environment"]])
	var probes: Array = live["probes"]
	if not spec["reflection_probes"]:
		if not probes.is_empty():
			out.append("%s: %d reflection probes in a profile that places none" % [label, probes.size()])
	else:
		if probes.size() != rooms.size():
			out.append("%s: %d reflection probes for %d rooms (needs exactly one per room)" % [label, probes.size(), rooms.size()])
		for p in probes:
			var probe := p as ReflectionProbe
			if probe == null or not probe.interior or not probe.box_projection:
				out.append("%s: reflection probe %s is not an interior, box-projected probe" % [label, (p as Node).name])
		for room in rooms:
			var on_box := 0
			for p in probes:
				if p is ReflectionProbe and probe_box(p as ReflectionProbe).is_equal_approx(rooms[room]):
					on_box += 1
			if on_box != 1:
				out.append("%s: room %s has %d reflection probes on its box (needs exactly 1)" % [label, room, on_box])
	if int(live["msaa_3d"]) != int(spec["msaa_3d"]):
		out.append("%s: the viewport has 3D MSAA %d, the profile says %d" % [label, live["msaa_3d"], spec["msaa_3d"]])
	return out


## The box a reflection probe covers, in its parent's space.
static func probe_box(probe: ReflectionProbe) -> AABB:
	return AABB(probe.position - probe.size / 2.0, probe.size)
