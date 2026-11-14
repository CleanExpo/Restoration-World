class_name RWRenderState
extends RefCounted
## The running game's whole readable state as text, and the comparison harness/profile_live_check.gd makes with a
## committed snapshot per profile (docs/PLAN.md, "Render profiles"). This is harness code, not game code: it reads the
## engine singletons and the project settings, which tools/check_render_writes.py keeps game code from touching.
##
## Why every readable property: six release reviews (e6b0ea3 to a743387) each found a value outside what the check read
## that changed the picture and passed. First the checks read hand-picked properties; then a743387 read every saved
## (PROPERTY_USAGE_STORAGE) property, which missed Window.global_canvas_transform: a property with usage 0 that moves
## every canvas layer. So nothing is picked here and nothing is filtered by usage: every entry get_property_list
## reports is read, except the category, group and subgroup headers (names for the editor's inspector, not values).

const HEADER_USAGE := PROPERTY_USAGE_CATEGORY | PROPERTY_USAGE_GROUP | PROPERTY_USAGE_SUBGROUP

## Values the dump leaves out, as "<class or script path>.<property>": the reason. Each one was measured to differ
## between two identical runs of the live check (14 Nov 2026), and none is a value a render profile sets. A class entry
## covers its subclasses. Nothing else is left out; profile_live_check.gd's determinism runs re-measure this table.
const EXCLUDED := {
	"Timer.time_left": "counts down in wall-clock time; the home base's refresh timer is part-way through a second when the dump runs (measured 0.9877 and 0.9927 in two runs)",
}


## The committed state dump a profile must produce on the live scene tree (harness/profile_live_check.gd).
static func expected_state_path(profile: String) -> String:
	return "res://harness/expected/render_state_%s.txt" % profile


## The full readable state, as text:
## - "renderer <method>";
## - for every node of RWRenderProfile.tree_nodes(top), internal ones included: "node <path> <class>", then one line per
##   property whose value is not its default. When `top` is the root window this covers the window and viewport
##   settings, every autoload and the whole home base;
## - for every engine singleton (Engine.get_singleton_list, sorted): "singleton <name> <class>", then its properties
##   the same way (a platform subclass named like the singleton's own class is written as that class). ProjectSettings is one of them, so every project setting that is not at its default is written;
## - every resource those values reach, in the order first met, labelled R0, R1, ...: "resource R<k> <class> <path>",
##   then its properties the same way, so a value changed inside a loaded file (fog density on the .tres environment,
##   a material's colour) is written even though the path is the same.
## A property's default is the class default (ClassDB) or, for a property the class does not declare (a project
## setting, a material override slot), the object's own revert value. Script variables are always written. Values are
## written exactly, except: floats round to 0.00001 (-0 is 0); large packed arrays are written as length and sha256; a
## mesh surface's vertex_data (see _mesh_surfaces); a script by its path; an object that is neither a node nor a
## resource by its class only. EXCLUDED lists the only values left out.
## Reading a few listed properties makes the engine print an error and return a fixed value, which is written like any
## other: AnimationPlayer.current_animation_position and current_animation_length when no animation is playing, and a
## GPUParticles3D's draw_pass_2 to draw_pass_4 beyond its draw_passes count.
static func state_dump(top: Node, renderer: String) -> String:
	var ctx := {"top": top, "ids": {}, "queue": [], "lines": [], "class_props": {}, "fresh": {}}
	var lines: Array = ctx["lines"]
	lines.append("renderer " + renderer)
	for n in RWRenderProfile.tree_nodes(top):
		var path := _path(top, n)
		lines.append("node %s %s" % [path, n.get_class()])
		_dump_props(n, path, ctx)
	var names := Array(Engine.get_singleton_list())
	names.sort()
	for sname: String in names:
		var s := Engine.get_singleton(sname)
		# A singleton whose class is the platform's own subclass of a class named like the singleton (IP is IPWindows
		# on Windows and IPUnix on Linux, measured 14 Nov 2026) is written under that class, so both platforms agree.
		var sclass := s.get_class()
		if sclass != sname and ClassDB.class_exists(sname) and ClassDB.is_parent_class(sclass, sname):
			sclass = sname
		lines.append("singleton %s %s" % [sname, sclass])
		ctx["singleton"] = true
		_dump_props(s, "singleton:" + sname, ctx)
		ctx["singleton"] = false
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
		if usage & HEADER_USAGE:
			continue
		var pname: String = p["name"]
		if excluded(o, pname):
			continue
		var v: Variant = o.get(pname)
		if pname == "script" and v == null:
			continue
		if not (usage & PROPERTY_USAGE_SCRIPT_VARIABLE) and _is_default(o, cls, pname, v, ctx):
			continue
		if o is ArrayMesh and pname == "_surfaces":
			v = _mesh_surfaces(o as ArrayMesh, v, ctx)
		(ctx["lines"] as Array).append("%s .%s=%s" % [label, pname, _val(v, ctx)])


## Whether EXCLUDED leaves property `pname` of `o` out: an entry for its class or a parent class, or for its script or
## a base script.
static func excluded(o: Object, pname: String) -> bool:
	var c := o.get_class()
	while c != "":
		if EXCLUDED.has(c + "." + pname):
			return true
		c = ClassDB.get_parent_class(c)
	var s: Variant = o.get_script()
	while s is Script:
		if EXCLUDED.has((s as Script).resource_path + "." + pname):
			return true
		s = (s as Script).get_base_script()
	return false


## An engine singleton is never compared with a ClassDB default: ClassDB finds a default by making a second object of
## the class, and a second ThemeDB, Engine or other server replaces the real one and breaks shutdown (measured 14 Nov
## 2026: every test that dumped the singletons that way aborted at exit). Its properties are compared with its own
## revert value where it has one, and otherwise written.
static func _is_default(o: Object, cls: String, pname: String, v: Variant, ctx: Dictionary) -> bool:
	var def: Variant
	if _class_props(cls, ctx).has(pname) and not ctx.get("singleton", false):
		def = ClassDB.class_get_property_default_value(cls, pname)
	elif o.property_can_revert(pname):
		def = o.property_get_revert(pname)
	else:
		return false
	return typeof(def) == typeof(v) and v == def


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
		var same: bool = fresh is Array and i < (fresh as Array).size() and typeof(fresh[i]) == TYPE_DICTIONARY \
			and (fresh[i] as Dictionary).get("vertex_data", null) == bytes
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
		for n in RWRenderProfile.tree_nodes(inst):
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
