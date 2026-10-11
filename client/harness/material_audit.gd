extends SceneTree
## Semantic material audit (Phase 5, UNI-2952). Run:
##   godot_console --headless --path client --script res://harness/material_audit.gd
## For each ORM material: the three textures must come from files logged in textures-manifest.json, be 1024x1024,
## the ORM slot must hold the publisher's ARM map (AO=R, Roughness=G, Metallic=B, which is Godot's ORM order),
## the normal slot must hold the GL (+Y) normal map (Godot's convention), and uv1_scale must equal
## 1 / texture physical size, because kit UVs are in world metres (tools/build_room_kit.py).
## Exit 0 = all pass, 1 = a check failed, 2 = could not run.

const MATERIALS := {
	"res://assets/materials/concrete_floor.tres": "anti_slip_concrete",
	"res://assets/materials/beige_wall.tres": "beige_wall_001",
}
const MANIFEST := "res://assets/textures/textures-manifest.json"
const EXPECTED_PX := 1024

var fails: Array[String] = []


func _fail(msg: String) -> void:
	fails.append(msg)
	printerr("FAIL: ", msg)


func _check_texture(mat_name: String, slot: String, tex: Texture2D, want_file: String, logged: Dictionary) -> void:
	if tex == null:
		_fail("%s: %s slot is empty" % [mat_name, slot])
		return
	var file := tex.resource_path.get_file()
	if file != want_file:
		_fail("%s: %s slot holds %s, expected %s" % [mat_name, slot, file, want_file])
	if not logged.has(file):
		_fail("%s: %s file %s is not in textures-manifest.json" % [mat_name, slot, file])
	var img := tex.get_image()
	if img == null:
		_fail("%s: %s image could not be read" % [mat_name, slot])
	elif img.get_width() != EXPECTED_PX or img.get_height() != EXPECTED_PX:
		_fail("%s: %s is %dx%d, expected %dx%d" % [mat_name, slot, img.get_width(), img.get_height(), EXPECTED_PX, EXPECTED_PX])


func _init() -> void:
	if not FileAccess.file_exists(MANIFEST):
		printerr("manifest missing: ", MANIFEST)
		quit(2)
		return
	var parsed = JSON.parse_string(FileAccess.get_file_as_string(MANIFEST))
	if typeof(parsed) != TYPE_DICTIONARY or not parsed.has("files"):
		printerr("manifest unreadable")
		quit(2)
		return
	var logged := {}
	for e in parsed["files"]:
		logged[e["file"]] = e
	for path in MATERIALS:
		var mat = load(path)
		if mat == null:
			_fail("%s: did not load" % path)
			continue
		_audit(path, mat, MATERIALS[path], parsed, logged)
	if "--control" in OS.get_cmdline_user_args():
		# Positive control: a deliberately broken material must be caught, or this audit proves nothing.
		var before := fails.size()
		var bad := ORMMaterial3D.new()
		bad.albedo_texture = load("res://assets/textures/beige_wall_001_diff_1k.jpg")
		bad.orm_texture = load("res://assets/textures/beige_wall_001_nor_gl_1k.jpg")  # normal map in the ORM slot
		bad.normal_enabled = false
		bad.uv1_scale = Vector3(1, 1, 1)
		_audit("<control: broken material>", bad, "beige_wall_001", parsed, logged)
		var caught := fails.size() - before
		fails.resize(before)
		if caught < 4:
			_fail("control: broken material raised only %d findings, expected at least 4" % caught)
		else:
			print("control: broken material caught with ", caught, " findings")
	if fails.is_empty():
		print("MATERIAL AUDIT: PASS (", MATERIALS.size(), " materials)")
		quit(0)
	else:
		print("MATERIAL AUDIT: FAIL (", fails.size(), " problems)")
		quit(1)


func _audit(path: String, mat, asset: String, parsed: Dictionary, logged: Dictionary) -> void:
		if not (mat is ORMMaterial3D):
			_fail("%s: is %s, expected ORMMaterial3D" % [path, mat.get_class()])
			return
		var m: ORMMaterial3D = mat
		_check_texture(path, "albedo", m.albedo_texture, asset + "_diff_1k.jpg", logged)
		_check_texture(path, "orm", m.orm_texture, asset + "_arm_1k.jpg", logged)
		if not m.normal_enabled:
			_fail("%s: normal mapping disabled" % path)
		_check_texture(path, "normal", m.normal_texture, asset + "_nor_gl_1k.jpg", logged)
		var size_m := 0.0
		for e in parsed["files"]:
			if e["asset"] == asset:
				size_m = float(e["physical_size_m"])
		if size_m <= 0.0:
			_fail("%s: no physical_size_m logged for %s" % [path, asset])
		else:
			var want := 1.0 / size_m
			for i in 3:
				if abs(m.uv1_scale[i] - want) > 0.001:
					_fail("%s: uv1_scale[%d]=%f, expected 1/%.2f m = %f" % [path, i, m.uv1_scale[i], size_m, want])
		if m.uv1_triplanar:
			_fail("%s: triplanar on; kit UVs are authored in metres" % path)
		print("checked ", path)
