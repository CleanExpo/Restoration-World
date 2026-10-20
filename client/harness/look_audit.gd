extends SceneTree
## Look audit for the L1 home base lighting (R1, docs/REALISM-GROWTH-PLAN.md). Run:
##   <godot console exe> --headless --path client --script res://harness/look_audit.gd [-- --control]
## Checks the environment and sun that RWHomeBase.build_environment() and build_sun() give the scene:
##   - the background is a sky drawn (demo slice item 1) by a PanoramaSkyMaterial whose image is a file listed in
##     HDRI_MANIFEST (provenance: tools/check_textures.py);
##   - ambient and reflected light come from that sky, and the sky gives at least MIN_SKY_AMBIENT of the ambient light;
##   - filmic tone map; SSAO, SDFGI and glow on; fog on and light (density above 0, at most MAX_FOG);
##   - the sun casts shadows with a soft edge (angular distance above 0).
## It does not check exposure, effect strengths, sun colour or energy, or shadow distance; those can change freely.
## This proves the settings, not the look; the filmed checkpoint frames carry the look.
## `--control` plants one change per setting and fails unless each raises its own named finding.
## Exit 0 = pass, 1 = a check failed, 2 = could not run.

const MAX_FOG := 0.01
## Share of ambient light the sky must give; below it, the constant ambient colour lights the scene flat.
const MIN_SKY_AMBIENT := 0.75
const HDRI_DIR := "res://assets/environment/hdri/"
const HDRI_MANIFEST := HDRI_DIR + "hdri-manifest.json"

var fails: Array[String] = []


## The sky images the HDRI manifest lists, as res:// paths. Empty if the manifest cannot be read.
static func listed_skies() -> Array[String]:
	var out: Array[String] = []
	var data: Variant = JSON.parse_string(FileAccess.get_file_as_string(HDRI_MANIFEST))
	if data is Dictionary and (data as Dictionary).get("files") is Array:
		for e in (data as Dictionary)["files"]:
			if e is Dictionary and (e as Dictionary).get("file") is String:
				out.append(HDRI_DIR + String((e as Dictionary)["file"]))
	return out


func _fail(msg: String) -> void:
	fails.append(msg)
	printerr("FAIL: ", msg)


func _init() -> void:
	var env_node := RWHomeBase.build_environment()
	var sun := RWHomeBase.build_sun()
	if env_node.environment == null:
		printerr("environment missing: ", RWHomeBase.ENVIRONMENT)
		env_node.free()
		sun.free()
		quit(2)
		return
	audit(env_node.environment, sun, "home base")
	if "--control" in OS.get_cmdline_user_args():
		_controls(env_node.environment, sun)
	env_node.free()
	sun.free()
	if fails.is_empty():
		print("LOOK AUDIT: PASS")
		quit(0)
	else:
		print("LOOK AUDIT: FAIL (", fails.size(), " problems)")
		quit(1)


func audit(env: Environment, sun: DirectionalLight3D, label: String) -> void:
	if env.background_mode != Environment.BG_SKY or env.sky == null:
		_fail("%s: background is not a sky" % label)
	elif not env.sky.sky_material is PanoramaSkyMaterial:
		# Release review of dad8532, P1-HDRI-REGRESSION-UNDETECTED: the old PhysicalSkyMaterial passed in place of the
		# approved HDRI.
		_fail("%s: sky is not drawn by a PanoramaSkyMaterial with a listed HDRI (demo slice item 1)" % label)
	else:
		var pano: Texture2D = (env.sky.sky_material as PanoramaSkyMaterial).panorama
		if pano == null or not pano.resource_path in listed_skies():
			_fail("%s: panorama sky image %s is not a listed HDRI" % [label, pano.resource_path if pano else "<none>"])
	if env.ambient_light_source != Environment.AMBIENT_SOURCE_SKY:
		_fail("%s: ambient light does not come from the sky" % label)
	elif env.ambient_light_sky_contribution < MIN_SKY_AMBIENT:
		_fail("%s: sky gives %.2f of the ambient light (below %.2f); the rest is a flat colour" % [label, env.ambient_light_sky_contribution, MIN_SKY_AMBIENT])
	if env.reflected_light_source != Environment.REFLECTION_SOURCE_SKY:
		_fail("%s: reflections do not come from the sky" % label)
	if env.tonemap_mode != Environment.TONE_MAPPER_FILMIC:
		_fail("%s: tone map is not filmic" % label)
	if not env.ssao_enabled:
		_fail("%s: SSAO is off" % label)
	if not env.sdfgi_enabled:
		_fail("%s: SDFGI is off" % label)
	if not env.glow_enabled:
		_fail("%s: glow is off" % label)
	if not env.fog_enabled:
		_fail("%s: fog is off" % label)
	elif env.fog_density <= 0.0 or env.fog_density > MAX_FOG:
		_fail("%s: fog density %.4f is not in (0, %.2f]" % [label, env.fog_density, MAX_FOG])
	if not sun.shadow_enabled:
		_fail("%s: sun casts no shadows" % label)
	if sun.light_angular_distance <= 0.0:
		_fail("%s: sun shadows have a hard edge (angular distance 0)" % label)


func _controls(base_env: Environment, base_sun: DirectionalLight3D) -> void:
	var before := fails.size()
	audit(base_env, base_sun, "<control baseline>")
	if fails.size() != before:
		_fail("control baseline: the unchanged environment produced findings")
	var cases := [
		["flat colour background", func(e: Environment, _s: DirectionalLight3D) -> void: e.background_mode = Environment.BG_COLOR, "background is not a sky"],
		["procedural sky instead of the HDRI", func(e: Environment, _s: DirectionalLight3D) -> void: e.sky.sky_material = ProceduralSkyMaterial.new(), "PanoramaSkyMaterial"],
		["physical sky instead of the HDRI", func(e: Environment, _s: DirectionalLight3D) -> void: e.sky.sky_material = PhysicalSkyMaterial.new(), "PanoramaSkyMaterial"],
		["panorama sky from an unlisted image", func(e: Environment, _s: DirectionalLight3D) -> void:
			var m := PanoramaSkyMaterial.new()
			m.panorama = PlaceholderTexture2D.new()
			e.sky.sky_material = m, "not a listed HDRI"],
		["flat ambient colour", func(e: Environment, _s: DirectionalLight3D) -> void: e.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR, "ambient light"],
		["sky source but zero sky share, flat colour", func(e: Environment, _s: DirectionalLight3D) -> void:
			e.ambient_light_sky_contribution = 0.0
			e.ambient_light_color = Color(0.6, 0.6, 0.6), "flat colour"],
		["reflections off", func(e: Environment, _s: DirectionalLight3D) -> void: e.reflected_light_source = Environment.REFLECTION_SOURCE_DISABLED, "reflections"],
		["linear tone map", func(e: Environment, _s: DirectionalLight3D) -> void: e.tonemap_mode = Environment.TONE_MAPPER_LINEAR, "tone map"],
		["SSAO off", func(e: Environment, _s: DirectionalLight3D) -> void: e.ssao_enabled = false, "SSAO is off"],
		["SDFGI off", func(e: Environment, _s: DirectionalLight3D) -> void: e.sdfgi_enabled = false, "SDFGI is off"],
		["glow off", func(e: Environment, _s: DirectionalLight3D) -> void: e.glow_enabled = false, "glow is off"],
		["fog off", func(e: Environment, _s: DirectionalLight3D) -> void: e.fog_enabled = false, "fog is off"],
		["fog thick enough to hide the yard", func(e: Environment, _s: DirectionalLight3D) -> void: e.fog_density = 0.05, "fog density"],
		["sun shadows off", func(_e: Environment, s: DirectionalLight3D) -> void: s.shadow_enabled = false, "no shadows"],
		["hard-edged sun shadows", func(_e: Environment, s: DirectionalLight3D) -> void: s.light_angular_distance = 0.0, "hard edge"],
	]
	for c in cases:
		var env: Environment = base_env.duplicate(true)
		var sun: DirectionalLight3D = base_sun.duplicate()
		(c[1] as Callable).call(env, sun)
		var from := fails.size()
		audit(env, sun, "<control: %s>" % c[0])
		var found := false
		for i in range(from, fails.size()):
			if fails[i].contains(c[2]):
				found = true
		fails.resize(from)
		sun.free()
		if found:
			print("control %s: caught" % c[0])
		else:
			_fail("control not caught: %s (no finding containing '%s')" % [c[0], c[2]])
