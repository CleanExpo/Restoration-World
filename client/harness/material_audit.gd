extends SceneTree
## Semantic material audit (Phase 5, UNI-2952). Run:
##   <godot console exe> --headless --path client --script res://harness/material_audit.gd [-- --control]
## Inventory: every .tres under res://assets/materials must be in MATERIALS and vice versa.
## For each material: it is an ORMMaterial3D; each slot holds the texture at the canonical path
## res://assets/textures/<asset>_<suffix>_1k.jpg whose manifest entry has that asset AND that map (albedo = Diffuse,
## ORM = arm, normal = nor_gl); the image is 1024 wide and within 5% of 1024 high (MAX_ASPECT_OFF); uv1_scale = 1 / physical size (kit UVs are in metres);
## triplanar off; texture_repeat on (tiling). Each texture's .import file must leave the channels alone
## (channel_remap identity, normal_map_invert_y false, roughness/src_normal empty, size_limit 0) and import for 3D use
## (mipmaps on, VRAM compressed), so what the shader samples is what the publisher shipped.
## normal_scale must be 1 (review A2 note 5). No material may carry a next_pass (R6 review round 1, finding 1). UNTEXTURED materials (the R6 equipment roles: paint, van paint, trim, glass) must be ORMMaterial3D with every
## texture slot empty, roughness in 0..1 and triplanar off. PAINTED materials keep the ORM and normal rules but have an
## empty albedo slot and the approved paint colour.
## Demo slice item 3a: the three wet materials of the L2 claim house (WET_BLEND) are ShaderMaterials on the one wet-blend
## shader instead: its path and the sha256 of its code (line endings dropped) are pinned here; the albedo, ORM and normal
## parameters hold the asset's canonical textures under the same texture and import rules; uv_scale = 1 / physical size;
## every other parameter equals its approved value in WET_BLEND; no next_pass.
## `--control` plants single defects in memory and fails unless each one produces its own named finding.
## Exit 0 = all pass, 1 = a check failed, 2 = could not run.

const MATERIALS := {
	"res://assets/materials/concrete_floor.tres": "anti_slip_concrete",
	"res://assets/materials/beige_wall.tres": "beige_wall_001",
	## L2 claim site: the same canonical textures, darker and glossier where the service says a zone is wet.
	"res://assets/materials/concrete_floor_wet.tres": "anti_slip_concrete",
	"res://assets/materials/beige_wall_wet.tres": "beige_wall_001",
	## Demo slice item 2a: the claim house in the bright-home look (white walls, ceramic laundry tiles, woven carpet),
	## dry and wet, Poly Haven CC0 textures approved for the demo (founder, 19/10/2026).
	"res://assets/materials/plaster_wall.tres": "white_stucco",
	"res://assets/materials/plaster_wall_wet.tres": "white_stucco",
	"res://assets/materials/tile_floor.tres": "interior_tiles",
	"res://assets/materials/tile_floor_wet.tres": "interior_tiles",
	"res://assets/materials/carpet.tres": "poly_wool_herringbone",
	"res://assets/materials/carpet_wet.tres": "poly_wool_herringbone",
	## Demo slice item 2b part 2: the claim house roof, galvanised corrugated iron, and the lawn round the site.
	"res://assets/materials/roof.tres": "corrugated_iron",
	"res://assets/materials/lawn.tres": "leafy_grass",
	## A2 house finishes: brick, painted weatherboard, terracotta tile and slate (Poly Haven CC0, founder OK 22/10/2026).
	"res://assets/materials/brick_wall.tres": "red_brick",
	"res://assets/materials/weatherboard_wall.tres": "weathered_plank_siding",
	"res://assets/materials/roof_tile.tres": "roof_tiles",
	"res://assets/materials/roof_slate.tres": "roof_slates_03",
}
## The albedo tint multiplies the approved texture, so it is part of the look: each textured material carries the tint
## listed here, and every one not listed is untinted white (release review of 899a09d, P1-PLASTER-COLOR-UNAUDITED: white
## plaster turned green passed every audit).
const TINTS := {
	"res://assets/materials/concrete_floor_wet.tres": Color(0.55, 0.56, 0.6, 1),
	"res://assets/materials/beige_wall_wet.tres": Color(0.7, 0.62, 0.52, 1),
	"res://assets/materials/lawn.tres": Color(0.5, 0.62, 0.36, 1),
	"res://assets/materials/roof_tile.tres": Color(1, 0.72, 0.55, 1),
}
## Painted materials: the paint colour is the albedo, so the albedo slot must be empty (the bare timber must not show)
## and albedo_color must be the approved paint; the ORM and normal maps follow the usual rules.
const PAINTED := {
	"res://assets/materials/weatherboard_wall.tres": Color(0.93, 0.92, 0.86, 1),
}
## Demo slice item 3a: the wet-blend shader and the approved look of each material on it. source_xz is where the water
## came from: the washing machine (claim_site.gd PROPS) for the laundry tiles, the laundry doorway (wall_door_2 at x 1 on
## the z 2 wall) for the lounge carpet. region 0 is a disc on the floor, 1 a band on the wall.
const WET_SHADER := "res://assets/shaders/wet_blend.gdshader"
const WET_SHADER_SHA256 := "3177d480b1cc5cc5ba1699d44cdb2f6147b2bf63bc7c73cfc8ecbb37d5b111d6"
const WET_BLEND := {
	"res://assets/materials/tile_floor_wet.tres": {"wet_tint": Color(0.52, 0.56, 0.63, 1), "wet_roughness": 0.2, "region": 0,
		"source_xz": Vector2(4.6, 0.45), "edge_m": 0.05, "standing_water": true, "water_roughness": 0.02,
		"tide_tint": Color(1, 1, 1, 1), "tide_m": 0.0},
	"res://assets/materials/carpet_wet.tres": {"wet_tint": Color(0.36, 0.35, 0.38, 1), "wet_roughness": 0.7, "region": 0,
		"source_xz": Vector2(1, 2), "edge_m": 0.05, "standing_water": false, "water_roughness": 0.04,
		"tide_tint": Color(0.27, 0.25, 0.25, 1), "tide_m": 0.06},
	"res://assets/materials/plaster_wall_wet.tres": {"wet_tint": Color(0.66, 0.64, 0.6, 1), "wet_roughness": 0.55, "region": 1,
		"source_xz": Vector2(0, 0), "edge_m": 0.05, "standing_water": false, "water_roughness": 0.04,
		"tide_tint": Color(0.72, 0.6, 0.42, 1), "tide_m": 0.05},
}
const BLEND_SLOTS := {"albedo": "albedo_tex", "orm": "orm_tex", "normal": "normal_tex"}
const UNTEXTURED: Array[String] = [
	"res://assets/materials/equipment_paint.tres", "res://assets/materials/van_paint.tres",
	"res://assets/materials/trim.tres", "res://assets/materials/glass.tres",
	## Demo slice item 2b part 2: clear window glass in the claim house (the van's glass is dark and opaque).
	"res://assets/materials/window_glass.tres",
]
## The approved colour (alpha included) and transparency mode of each untextured material (release review of 0aa6ab3,
## P1-WINDOW-GLASS-OPAQUE-UNDETECTED: opaque red window glass passed).
const UNTEXTURED_LOOK := {
	"res://assets/materials/equipment_paint.tres": [Color(0.82, 0.62, 0.16, 1), BaseMaterial3D.TRANSPARENCY_DISABLED],
	"res://assets/materials/van_paint.tres": [Color(0.88, 0.89, 0.9, 1), BaseMaterial3D.TRANSPARENCY_DISABLED],
	"res://assets/materials/trim.tres": [Color(0.06, 0.06, 0.065, 1), BaseMaterial3D.TRANSPARENCY_DISABLED],
	"res://assets/materials/glass.tres": [Color(0.1, 0.13, 0.16, 1), BaseMaterial3D.TRANSPARENCY_DISABLED],
	"res://assets/materials/window_glass.tres": [Color(0.82, 0.88, 0.9, 0.12), BaseMaterial3D.TRANSPARENCY_ALPHA],
}
const MATERIAL_DIR := "res://assets/materials"
const TEXTURE_DIR := "res://assets/textures/"
const MANIFEST := TEXTURE_DIR + "textures-manifest.json"
const EXPECTED_PX := 1024
## Poly Haven's 1k maps are 1024 wide; fabric scans keep their real proportions, so the height can differ by a few
## percent (poly_wool_herringbone is 1024x1048; demo slice item 2a). Anything else is not the 1k download.
const MAX_ASPECT_OFF := 0.05


## "" when a map has the 1k download's size, else what is wrong.
static func size_problem(w: int, h: int) -> String:
	if w != EXPECTED_PX:
		return "expected %d wide (the 1k download)" % EXPECTED_PX
	if abs(h - EXPECTED_PX) > EXPECTED_PX * MAX_ASPECT_OFF:
		return "expected a height within %d%% of %d (the 1k download)" % [int(MAX_ASPECT_OFF * 100), EXPECTED_PX]
	return ""
const SLOTS := {"albedo": ["Diffuse", "diff"], "orm": ["arm", "arm"], "normal": ["nor_gl", "nor_gl"]}
const IMPORT_PARAMS := {
	"process/channel_remap/red": 0, "process/channel_remap/green": 1, "process/channel_remap/blue": 2,
	"process/channel_remap/alpha": 3, "process/normal_map_invert_y": false, "roughness/src_normal": "",
	"process/size_limit": 0, "mipmaps/generate": true, "compress/mode": 2,
}

var fails: Array[String] = []
var logged := {}
var parsed := {}


func _fail(msg: String) -> void:
	fails.append(msg)
	printerr("FAIL: ", msg)


func _check_texture(mat_name: String, slot: String, tex: Texture2D, asset: String) -> void:
	var want_map: String = SLOTS[slot][0]
	var want_path: String = TEXTURE_DIR + asset + "_" + SLOTS[slot][1] + "_1k.jpg"
	if tex == null:
		_fail("%s: %s slot is empty" % [mat_name, slot])
		return
	if tex.resource_path != want_path:
		_fail("%s: %s slot holds %s, expected %s" % [mat_name, slot, tex.resource_path, want_path])
		return
	var file := want_path.get_file()
	if not logged.has(file):
		_fail("%s: %s file %s is not in textures-manifest.json" % [mat_name, slot, file])
		return
	var entry: Dictionary = logged[file]
	if entry.get("asset", "") != asset or entry.get("map", "") != want_map:
		_fail("%s: %s manifest entry is asset %s map %s, expected %s %s" % [mat_name, slot, entry.get("asset"), entry.get("map"), asset, want_map])
	var img := tex.get_image()
	if img == null:
		_fail("%s: %s image could not be read" % [mat_name, slot])
	elif size_problem(img.get_width(), img.get_height()) != "":
		_fail("%s: %s is %dx%d, %s" % [mat_name, slot, img.get_width(), img.get_height(), size_problem(img.get_width(), img.get_height())])
	_check_import(mat_name, slot, want_path)


func _check_import(mat_name: String, slot: String, path: String) -> void:
	var cfg := ConfigFile.new()
	if cfg.load(path + ".import") != OK:
		_fail("%s: %s has no readable .import file" % [mat_name, slot])
		return
	_check_import_cfg(mat_name, slot, path, cfg)


func _check_import_cfg(mat_name: String, slot: String, path: String, cfg: ConfigFile) -> void:
	if cfg.get_value("deps", "source_file", "") != path:
		_fail("%s: %s .import source_file is %s" % [mat_name, slot, cfg.get_value("deps", "source_file", "")])
	for key in IMPORT_PARAMS:
		var got = cfg.get_value("params", key, null)
		if got != IMPORT_PARAMS[key]:
			_fail("%s: %s import %s is %s, expected %s" % [mat_name, slot, key, str(got), str(IMPORT_PARAMS[key])])


## The sha256 of a shader's code with line endings dropped, so a checkout's line endings do not change it.
static func code_sha256(code: String) -> String:
	return code.replace("\r", "").sha256_text()


func _audit_blend(path: String, mat, asset: String, look: Dictionary) -> void:
	if not (mat is ShaderMaterial):
		_fail("%s: is %s, expected a ShaderMaterial on the wet-blend shader" % [path, mat.get_class()])
		return
	var m: ShaderMaterial = mat
	if m.shader == null or m.shader.resource_path != WET_SHADER:
		_fail("%s: shader is %s, expected %s" % [path, m.shader.resource_path if m.shader else "none", WET_SHADER])
		return
	var on_disk := code_sha256(FileAccess.get_file_as_string(WET_SHADER))
	if on_disk != WET_SHADER_SHA256:
		_fail("%s: shader code on disk has sha256 %s, expected the audited %s" % [path, on_disk, WET_SHADER_SHA256])
	if code_sha256(m.shader.code) != WET_SHADER_SHA256:
		_fail("%s: shader code in use has sha256 %s, expected the audited %s" % [path, code_sha256(m.shader.code), WET_SHADER_SHA256])
	for slot in BLEND_SLOTS:
		_check_texture(path, slot, m.get_shader_parameter(BLEND_SLOTS[slot]), asset)
	var size_m := 0.0
	for e in parsed["files"]:
		if e["asset"] == asset:
			size_m = float(e["physical_size_m"])
	var scale = m.get_shader_parameter("uv_scale")
	if size_m <= 0.0:
		_fail("%s: no physical_size_m logged for %s" % [path, asset])
	elif typeof(scale) != TYPE_FLOAT or absf(scale - 1.0 / size_m) > 0.001:
		_fail("%s: uv_scale=%s, expected 1/%.2f m = %f" % [path, str(scale), size_m, 1.0 / size_m])
	for key in look:
		var got = m.get_shader_parameter(key)
		var want = look[key]
		var same: bool = typeof(got) == typeof(want) and (got.is_equal_approx(want) if typeof(want) in [TYPE_COLOR, TYPE_VECTOR2] else (is_equal_approx(got, want) if typeof(want) == TYPE_FLOAT else got == want))
		if not same:
			_fail("%s: %s is %s, expected the approved %s" % [path, key, str(got), str(want)])
	_check_no_pass(path, m)
	print("checked ", path, " (wet blend)")


func _audit(path: String, mat, asset: String) -> void:
	if WET_BLEND.has(path):
		_audit_blend(path, mat, asset, WET_BLEND[path])
		return
	if not (mat is ORMMaterial3D):
		_fail("%s: is %s, expected ORMMaterial3D" % [path, mat.get_class()])
		return
	var m: ORMMaterial3D = mat
	var tint: Color = PAINTED.get(path, TINTS.get(path, Color(1, 1, 1, 1)))
	if not m.albedo_color.is_equal_approx(tint):
		_fail("%s: albedo_color %s, expected the approved tint %s" % [path, m.albedo_color, tint])
	if not PAINTED.has(path):
		_check_texture(path, "albedo", m.albedo_texture, asset)
	elif m.albedo_texture != null:
		_fail("%s: painted material has an albedo texture %s; the paint colour is its albedo" % [path, m.albedo_texture.resource_path])
	_check_texture(path, "orm", m.orm_texture, asset)
	if not m.normal_enabled:
		_fail("%s: normal mapping disabled" % path)
	_check_texture(path, "normal", m.normal_texture, asset)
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
	if m.texture_repeat == false:
		_fail("%s: texture_repeat off; tiling disabled" % path)
	if absf(m.normal_scale - 1.0) > 0.001:
		_fail("%s: normal_scale %f, expected 1 (the publisher's normal map as shipped)" % [path, m.normal_scale])
	_check_no_pass(path, m)
	print("checked ", path)


## An extra render pass draws over the audited one and is not itself audited, so none is allowed (R6 review round 1,
## finding 1: an embedded ShaderMaterial in trim.tres next_pass passed every check).
func _check_no_pass(path: String, m: Material) -> void:
	if m.next_pass != null:
		_fail("%s: has a next_pass %s; extra render passes are not audited" % [path, m.next_pass.get_class()])


func _audit_untextured(path: String, mat) -> void:
	if not (mat is ORMMaterial3D):
		_fail("%s: is %s, expected ORMMaterial3D" % [path, mat.get_class()])
		return
	var m: ORMMaterial3D = mat
	for slot in BaseMaterial3D.TEXTURE_MAX:  # every slot, not three named ones (review L1 round 1, note 14)
		if m.get_texture(slot) != null:
			_fail("%s: untextured material has a texture in its slot %d" % [path, slot])
	if m.roughness < 0.0 or m.roughness > 1.0:
		_fail("%s: roughness %f outside 0..1" % [path, m.roughness])
	var look: Array = UNTEXTURED_LOOK.get(path, [])
	if look.is_empty():
		_fail("%s: no approved colour and transparency in UNTEXTURED_LOOK" % path)
	else:
		if not m.albedo_color.is_equal_approx(look[0]):
			_fail("%s: albedo_color %s, expected the approved %s" % [path, m.albedo_color, look[0]])
		if m.transparency != look[1]:
			_fail("%s: transparency mode %d, expected %d" % [path, m.transparency, look[1]])
	if m.uv1_triplanar:
		_fail("%s: triplanar on" % path)
	_check_no_pass(path, m)
	print("checked ", path, " (untextured)")


func _control(label: String, mat: ORMMaterial3D, asset: String, needle: String) -> void:
	var before := fails.size()
	_audit("<control: %s>" % label, mat, asset)
	var found := false
	for i in range(before, fails.size()):
		if fails[i].contains(needle):
			found = true
	fails.resize(before)
	if found:
		print("control %s: caught" % label)
	else:
		_fail("control not caught: %s (no finding containing '%s')" % [label, needle])


func _blend_control(label: String, path: String, mat: Material, asset: String, needle: String) -> void:
	var before := fails.size()
	_audit(path, mat, asset)
	var found := false
	for i in range(before, fails.size()):
		if fails[i].contains(needle):
			found = true
	fails.resize(before)
	if found:
		print("control %s: caught" % label)
	else:
		_fail("control not caught: %s (no finding containing '%s')" % [label, needle])


func _control_untextured(label: String, mat: ORMMaterial3D, needle: String) -> void:
	var before := fails.size()
	_audit_untextured("<control: %s>" % label, mat)
	var found := false
	for i in range(before, fails.size()):
		if fails[i].contains(needle):
			found = true
	fails.resize(before)
	if found:
		print("control %s: caught" % label)
	else:
		_fail("control not caught: %s (no finding containing '%s')" % [label, needle])


func _good(asset: String) -> ORMMaterial3D:
	var m := ORMMaterial3D.new()
	m.albedo_texture = load(TEXTURE_DIR + asset + "_diff_1k.jpg")
	m.orm_texture = load(TEXTURE_DIR + asset + "_arm_1k.jpg")
	m.normal_enabled = true
	m.normal_texture = load(TEXTURE_DIR + asset + "_nor_gl_1k.jpg")
	m.uv1_scale = Vector3.ONE / 3.0
	return m


func _init() -> void:
	if not FileAccess.file_exists(MANIFEST):
		printerr("manifest missing: ", MANIFEST)
		quit(2)
		return
	var p = JSON.parse_string(FileAccess.get_file_as_string(MANIFEST))
	if typeof(p) != TYPE_DICTIONARY or not p.has("files"):
		printerr("manifest unreadable")
		quit(2)
		return
	parsed = p
	for e in parsed["files"]:
		logged[e["file"]] = e
	# inventory: discovered materials must equal the audited set
	var found := {}
	for f in DirAccess.get_files_at(MATERIAL_DIR):
		if f.ends_with(".tres"):
			found[MATERIAL_DIR + "/" + f] = true
	for path in found:
		if not (MATERIALS.has(path) or UNTEXTURED.has(path)):
			_fail("%s: material on disk but not audited (add it to MATERIALS or UNTEXTURED)" % path)
	for path in MATERIALS.keys() + UNTEXTURED:
		if not found.has(path):
			_fail("%s: audited material missing on disk" % path)
	for path in MATERIALS:
		var mat = load(path)
		if mat == null:
			_fail("%s: did not load" % path)
			continue
		_audit(path, mat, MATERIALS[path])
	for path in UNTEXTURED:
		var mat = load(path)
		if mat == null:
			_fail("%s: did not load" % path)
			continue
		_audit_untextured(path, mat)
	if "--control" in OS.get_cmdline_user_args():
		var a := "beige_wall_001"
		var g := _good(a)
		var before := fails.size()
		_audit("<control: good in-memory material>", g, a)
		if fails.size() != before:
			_fail("control baseline: a correct in-memory material produced findings")
		var c := _good(a); c.albedo_texture = c.orm_texture
		_control("ARM map in the albedo slot", c, a, "albedo slot holds")
		c = _good(a); c.normal_enabled = false
		_control("normal mapping off", c, a, "normal mapping disabled")
		c = _good(a); c.normal_texture = load(TEXTURE_DIR + "anti_slip_concrete_nor_gl_1k.jpg")
		_control("normal map from another asset", c, a, "normal slot holds")
		c = _good(a); c.uv1_scale = Vector3.ONE
		_control("wrong UV scale", c, a, "uv1_scale")
		c = _good(a); c.uv1_triplanar = true
		_control("triplanar on", c, a, "triplanar")
		c = _good(a); c.texture_repeat = false
		_control("tiling off", c, a, "texture_repeat off")
		c = _good(a); c.orm_texture = null
		_control("empty ORM slot", c, a, "orm slot is empty")
		c = _good(a); c.normal_scale = 0.0
		_control("normal_scale 0", c, a, "normal_scale")
		c = _good(a); c.next_pass = ShaderMaterial.new()
		_control("ShaderMaterial in next_pass", c, a, "has a next_pass")
		# The finding as reported: plaster_wall.tres from disk, tinted green.
		var plaster: ORMMaterial3D = ResourceLoader.load("res://assets/materials/plaster_wall.tres", "", ResourceLoader.CACHE_MODE_IGNORE)
		plaster.albedo_color = Color(0, 1, 0, 1)
		_control("white plaster tinted green", plaster, "white_stucco", "albedo_color")
		# The painted weatherboard from disk with the bare-timber photo put back in its albedo slot.
		var bare: ORMMaterial3D = ResourceLoader.load("res://assets/materials/weatherboard_wall.tres", "", ResourceLoader.CACHE_MODE_IGNORE)
		bare.albedo_texture = load(TEXTURE_DIR + "weathered_plank_siding_diff_1k.jpg")
		_blend_control("bare-timber albedo on the painted material", "res://assets/materials/weatherboard_wall.tres", bare,
			"weathered_plank_siding", "painted material has an albedo texture")
		# Demo slice item 3a: single defects in a wet-blend material loaded from disk, each audited under its own path.
		var blend_cases := {
			"wet plaster drawn untinted": ["plaster_wall_wet", "white_stucco", "wet_tint", Color(1, 1, 1, 1), "wet_tint"],
			"wet carpet patch from the wrong place": ["carpet_wet", "poly_wool_herringbone", "source_xz", Vector2(5, 7), "source_xz"],
			"laundry tiles without standing water": ["tile_floor_wet", "interior_tiles", "standing_water", false, "standing_water"],
			"wall band read as a floor disc": ["plaster_wall_wet", "white_stucco", "region", 0, "region"],
			"wet carpet albedo from another asset": ["carpet_wet", "poly_wool_herringbone", "albedo_tex", load(TEXTURE_DIR + "white_stucco_diff_1k.jpg"), "albedo slot holds"],
			"wet tiles at the wrong texture scale": ["tile_floor_wet", "interior_tiles", "uv_scale", 1.0, "uv_scale"],
		}
		for label in blend_cases:
			var bc: Array = blend_cases[label]
			var bm: ShaderMaterial = ResourceLoader.load("res://assets/materials/%s.tres" % bc[0], "", ResourceLoader.CACHE_MODE_IGNORE)
			bm.set_shader_parameter(bc[2], bc[3])
			_blend_control(label, "res://assets/materials/%s.tres" % bc[0], bm, bc[1], bc[4])
		var other: ShaderMaterial = ResourceLoader.load("res://assets/materials/carpet_wet.tres", "", ResourceLoader.CACHE_MODE_IGNORE)
		var forged := Shader.new()
		forged.code = "shader_type spatial;\nvoid fragment() { ALBEDO = vec3(1.0); }\n"
		other.shader = forged
		_blend_control("wet carpet on an unaudited shader", "res://assets/materials/carpet_wet.tres", other, "poly_wool_herringbone", "shader is")
		# The audited shader's own path, its code edited in memory to draw every pixel wet.
		var edited: ShaderMaterial = ResourceLoader.load("res://assets/materials/tile_floor_wet.tres", "", ResourceLoader.CACHE_MODE_IGNORE)
		var copy := Shader.new()
		var original: Shader = edited.shader
		copy.code = original.code.replace("smoothstep(-edge_m, edge_m, d)", "1.0")
		copy.take_over_path(WET_SHADER)
		edited.shader = copy
		_blend_control("wet-blend shader code edited to draw the whole floor wet", "res://assets/materials/tile_floor_wet.tres", edited, "interior_tiles", "shader code in use")
		original.take_over_path(WET_SHADER)
		var passed: ShaderMaterial = ResourceLoader.load("res://assets/materials/plaster_wall_wet.tres", "", ResourceLoader.CACHE_MODE_IGNORE)
		passed.next_pass = ShaderMaterial.new()
		_blend_control("wet plaster with a next_pass", "res://assets/materials/plaster_wall_wet.tres", passed, "white_stucco", "has a next_pass")
		var orm_twin: ORMMaterial3D = ResourceLoader.load("res://assets/materials/plaster_wall.tres", "", ResourceLoader.CACHE_MODE_IGNORE)
		_blend_control("wet plaster swapped back to a flat ORM material", "res://assets/materials/plaster_wall_wet.tres", orm_twin, "white_stucco", "expected a ShaderMaterial")
		for bad_size in [[512, 512], [2048, 2048], [1024, 1200], [1000, 1024]]:
			if size_problem(bad_size[0], bad_size[1]) == "":
				_fail("control not caught: a %dx%d map passes the 1k size rule" % bad_size)
			else:
				print("control %dx%d map: caught" % bad_size)
		if size_problem(1024, 1048) != "":
			_fail("control baseline: the 1024x1048 Poly Haven fabric map is refused")
		var u := ORMMaterial3D.new(); u.albedo_texture = load(TEXTURE_DIR + a + "_diff_1k.jpg")
		_control_untextured("untextured material with a texture", u, "has a texture in its")
		# The finding as reported: trim.tres from disk with an embedded ShaderMaterial in next_pass.
		var t: ORMMaterial3D = ResourceLoader.load("res://assets/materials/trim.tres", "", ResourceLoader.CACHE_MODE_IGNORE)
		t.next_pass = ShaderMaterial.new()
		_control_untextured("trim with a ShaderMaterial in next_pass", t, "has a next_pass")
		# The finding as reported: window_glass.tres from disk made opaque and red, audited under its own path.
		var wg: ORMMaterial3D = ResourceLoader.load("res://assets/materials/window_glass.tres", "", ResourceLoader.CACHE_MODE_IGNORE)
		wg.transparency = BaseMaterial3D.TRANSPARENCY_DISABLED
		wg.albedo_color = Color(1, 0, 0, 1)
		for needle in ["albedo_color", "transparency mode"]:
			var from_wg := fails.size()
			_audit_untextured("res://assets/materials/window_glass.tres", wg)
			var wg_hit := false
			for i in range(from_wg, fails.size()):
				if fails[i].contains(needle):
					wg_hit = true
			fails.resize(from_wg)
			if wg_hit:
				print("control window glass opaque and red (%s): caught" % needle)
			else:
				_fail("control not caught: window glass opaque and red (%s)" % needle)
		# import-setting controls: a real .import file with one parameter changed in memory
		var tex_path := TEXTURE_DIR + a + "_nor_gl_1k.jpg"
		var bad_params := {
			"normal map Y inverted on import": ["process/normal_map_invert_y", true, "normal_map_invert_y"],
			"roughness channel remapped on import": ["process/channel_remap/green", 2, "channel_remap/green"],
			"mipmaps off on import": ["mipmaps/generate", false, "mipmaps/generate"],
		}
		for label in bad_params:
			var cfg := ConfigFile.new()
			if cfg.load(tex_path + ".import") != OK:
				_fail("control %s: could not load %s.import" % [label, tex_path])
				continue
			cfg.set_value("params", bad_params[label][0], bad_params[label][1])
			var before2 := fails.size()
			_check_import_cfg("<control: %s>" % label, "normal", tex_path, cfg)
			var hit := false
			for i in range(before2, fails.size()):
				if fails[i].contains(bad_params[label][2]):
					hit = true
			fails.resize(before2)
			if hit:
				print("control %s: caught" % label)
			else:
				_fail("control not caught: %s" % label)
	if fails.is_empty():
		print("MATERIAL AUDIT: PASS (", MATERIALS.size() + UNTEXTURED.size(), " materials)")
		quit(0)
	else:
		print("MATERIAL AUDIT: FAIL (", fails.size(), " problems)")
		quit(1)
