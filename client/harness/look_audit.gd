extends SceneTree
## Look audit for the L1 home base lighting (R1, docs/REALISM-GROWTH-PLAN.md), per render profile. Run:
##   <godot console exe> --headless --path client --script res://harness/look_audit.gd [-- --control]
## Audits every profile in RWRenderProfile.PROFILES, whichever renderer runs the audit, each against its own feature
## list. For each profile it runs RWHomeBase.apply_render_profile() on the real home base scene and a viewport, reads back
## what that attached (RWRenderProfile.live_setup: the environment, the reflection probes, the viewport's 3D MSAA), and
## checks that and the sun (build_sun()):
##   - the background is a sky drawn (demo slice item 1) by a PanoramaSkyMaterial whose image is a file listed in
##     HDRI_MANIFEST (provenance: tools/check_textures.py);
##   - ambient and reflected light come from that sky, and the sky gives at least MIN_SKY_AMBIENT of the ambient light;
##   - filmic tone map; fog, where on, light (density above 0, at most MAX_FOG);
##   - every effect in the profile's effects_on is on and every effect in its effects_off is off (desktop: SSAO, SDFGI,
##     glow and fog on; mobile: glow and fog on, and SSAO, SSIL, SDFGI, screen-space reflections and volumetric fog off,
##     which Godot's Mobile renderer does not have);
##   - what the home base attached is exactly the profile (RWRenderProfile.live_findings, the one owner of that
##     comparison): one environment, the profile's own; where it places probes, one interior, box-projected probe on
##     each room's box (RWHomeBase.roofed_rooms, read from the building plan) and no other; the viewport at the
##     profile's 3D MSAA; where the profile bakes light, exactly one LightmapGI whose data is the profile's saved
##     file, holds lightmap textures and covers exactly the static meshes attached; and no more rooms than the
##     MAX_PROBES a mesh can take;
##   - baked light: a mobile-renderer profile names LightmapGI; for "lightmap" the saved home-base scene
##     (RWHomeBase.LIGHTMAP_SCENE) places what a fresh generation from home_base.gd places, and each of its meshes records
##     the source bytes and unwrap settings a fresh generation names today (RWLightmapScene, so the bake is not stale);
##   - 3D MSAA: a mobile-renderer profile has at least 2x;
##   - the sun casts shadows with a soft edge (angular distance above 0).
## It also checks the selection: project.godot starts Forward+ by default and the Mobile renderer under the "mobile" and
## RWRenderProfile.FEATURE_TAG feature tags, the profile table maps each renderer back to its profile, the Windows
## Player preset does not carry the tag and at least one preset does, and the default 3D MSAA stays off.
## It does not check exposure, effect strengths, sun colour or energy, or shadow distance; those can change freely.
## This proves the settings, not the look; the filmed checkpoint frames carry the look.
## `--control` plants one change at a time, for each profile and for the selection, and fails unless each raises its
## own named finding; it also audits each profile's environment against the other profile's list, which must fail.
## Exit 0 = pass, 1 = a check failed, 2 = could not run.

const MAX_FOG := 0.01
## Share of ambient light the sky must give; below it, the constant ambient colour lights the scene flat.
const MIN_SKY_AMBIENT := 0.75
## Godot 4.7's Mobile renderer draws at most 8 reflection probes per mesh (godot-docs renderers.rst).
const MAX_PROBES := 8
const HDRI_DIR := "res://assets/environment/hdri/"
const HDRI_MANIFEST := HDRI_DIR + "hdri-manifest.json"
const HOME_SCENE := "res://levels/l1_home_base/home_base.tscn"
const PROJECT_FILE := "res://project.godot"
const PRESETS_FILE := "res://export_presets.cfg"
const RENDERER_KEY := "renderer/rendering_method"
const EFFECT_NAMES := {
	"ssao": "SSAO", "ssil": "SSIL", "sdfgi": "SDFGI", "ssr": "screen-space reflections",
	"volumetric_fog": "volumetric fog", "glow": "glow", "fog": "fog",
}

var fails: Array[String] = []
## The rooms that need a probe where a profile places them (RWHomeBase.roofed_rooms), read once.
var rooms := {}
## RWLightmapScene.findings() on the saved scene, read once (it builds and unwraps the whole home base).
var lightmap_scene_findings: Array[String] = []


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
	var project := ConfigFile.new()
	var presets := ConfigFile.new()
	if project.load(PROJECT_FILE) != OK or presets.load(PRESETS_FILE) != OK:
		printerr("cannot read ", PROJECT_FILE, " or ", PRESETS_FILE)
		quit(2)
		return
	rooms = RWHomeBase.roofed_rooms()
	lightmap_scene_findings = RWLightmapScene.findings()
	var scenes := {}
	var complete := true
	for profile in RWRenderProfile.PROFILES:
		var scene := _build(profile)
		scenes[profile] = scene
		if scene["env"] == null:
			for f in RWRenderProfile.live_findings(scene["live"], RWRenderProfile.PROFILES[profile], rooms, profile):
				_fail(f)
			complete = false
			continue
		audit(scene["env"], scene["sun"], scene["live"], RWRenderProfile.PROFILES[profile], profile)
	audit_selection(project, presets, RWRenderProfile.PROFILES, "selection")
	print("profiles audited: ", ", ".join(PackedStringArray(scenes.keys())), " (running renderer: ",
		RenderingServer.get_current_rendering_method(), ")")
	if "--control" in OS.get_cmdline_user_args():
		if complete:
			_controls(scenes, project, presets)
		else:
			_fail("controls not run: a profile attached no single environment with a resource")
	_free(scenes)
	if fails.is_empty():
		print("LOOK AUDIT: PASS")
		quit(0)
	else:
		print("LOOK AUDIT: FAIL (", fails.size(), " problems)")
		quit(1)


## What the home base itself attaches for one profile: RWHomeBase.apply_render_profile run on the real scene and a
## viewport, read back through RWRenderProfile.live_setup (release review of e6b0ea3, P1: the audit had checked the
## builders' output, so a home base that never attached its probes or never set MSAA still passed). The viewport starts
## at a 3D MSAA the profile does not use, so a profile that never sets it is seen.
func _build(profile: String) -> Dictionary:
	var home: RWHomeBase = (load(HOME_SCENE) as PackedScene).instantiate()
	var vp := SubViewport.new()
	vp.msaa_3d = _other_msaa(int(RWRenderProfile.PROFILES[profile]["msaa_3d"]))
	home.apply_render_profile(profile, vp)
	var live := RWRenderProfile.live_setup(home, vp)
	var envs: Array = live["environments"]
	return {"home": home, "viewport": vp, "env": envs[0] if envs.size() == 1 else null, "sun": RWHomeBase.build_sun(), "live": live}


## A 3D MSAA value other than `msaa`.
static func _other_msaa(msaa: int) -> int:
	return Viewport.MSAA_8X if msaa != Viewport.MSAA_8X else Viewport.MSAA_DISABLED


func _free(scenes: Dictionary) -> void:
	for profile in scenes:
		for key in ["sun", "home", "viewport"]:
			(scenes[profile][key] as Node).free()


## `live` is what the home base attached (RWRenderProfile.live_setup).
func audit(env: Environment, sun: DirectionalLight3D, live: Dictionary, spec: Dictionary, label: String) -> void:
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
	for effect in spec["effects_on"]:
		if not RWRenderProfile.effect_on(env, effect):
			_fail("%s: %s is off" % [label, EFFECT_NAMES[effect]])
	for effect in spec["effects_off"]:
		if RWRenderProfile.effect_on(env, effect):
			_fail("%s: %s is on, and the %s renderer does not have it" % [label, EFFECT_NAMES[effect], spec["rendering_method"]])
	if env.fog_enabled and (env.fog_density <= 0.0 or env.fog_density > MAX_FOG):
		_fail("%s: fog density %.4f is not in (0, %.2f]" % [label, env.fog_density, MAX_FOG])
	for f in RWRenderProfile.live_findings(live, spec, rooms, label):
		_fail(f)
	if spec["reflection_probes"] and (rooms.is_empty() or rooms.size() > MAX_PROBES):
		_fail("%s: %d rooms to probe (needs 1 to %d, the probes a mesh can take)" % [label, rooms.size(), MAX_PROBES])
	_audit_baked_light(spec, label)
	_audit_msaa(spec, label)
	if not sun.shadow_enabled:
		_fail("%s: sun casts no shadows" % label)
	if sun.light_angular_distance <= 0.0:
		_fail("%s: sun shadows have a hard edge (angular distance 0)" % label)


func _audit_baked_light(spec: Dictionary, label: String) -> void:
	match spec["baked_light"]:
		"lightmap":
			# The attached LightmapGI and its data are RWRenderProfile.live_findings; this is the saved scene's freshness.
			audit_lightmap_scene(lightmap_scene_findings, label)
		"none":
			if spec["rendering_method"] != "forward_plus":
				_fail("%s: no baked light in a %s profile (needs LightmapGI)" % [label, spec["rendering_method"]])
		_:
			_fail("%s: unknown baked light '%s'" % [label, spec["baked_light"]])


## The findings RWLightmapScene gives on the saved baked scene, each a failure of the profile.
func audit_lightmap_scene(findings: Array[String], label: String) -> void:
	for f in findings:
		_fail("%s: %s" % [label, f])


## The profile's own 3D MSAA; that the viewport holds it is RWRenderProfile.live_findings.
func _audit_msaa(spec: Dictionary, label: String) -> void:
	if spec["rendering_method"] != "forward_plus" and int(spec["msaa_3d"]) < Viewport.MSAA_2X:
		_fail("%s: no 3D MSAA in a %s profile" % [label, spec["rendering_method"]])


## How an export picks its profile: project.godot's renderer and its feature-tag overrides, the profile table, and the
## export presets.
func audit_selection(project: ConfigFile, presets: ConfigFile, profiles: Dictionary, label: String) -> void:
	var base := String(project.get_value("rendering", RENDERER_KEY, ""))
	if base != "forward_plus":
		_fail("%s: project.godot starts '%s' by default, not forward_plus (the desktop profile)" % [label, base])
	for tag in ["mobile", RWRenderProfile.FEATURE_TAG]:
		var v := String(project.get_value("rendering", RENDERER_KEY + "." + tag, ""))
		if v != "mobile":
			_fail("%s: the '%s' feature tag starts '%s', not the Mobile renderer" % [label, tag, v])
	if int(project.get_value("rendering", "anti_aliasing/quality/msaa_3d", 0)) != 0:
		_fail("%s: project-wide 3D MSAA is on; the desktop look must stay as it was" % label)
	var methods := {}
	for profile in profiles:
		var method := String(profiles[profile]["rendering_method"])
		methods[method] = true
		if RWRenderProfile.for_rendering_method(method) != profile:
			_fail("%s: renderer %s runs profile %s, not %s" % [label, method, RWRenderProfile.for_rendering_method(method), profile])
	if not methods.has("forward_plus") or not methods.has("mobile"):
		_fail("%s: the profile table does not cover both forward_plus and mobile" % label)
	var tagged := 0
	for section in presets.get_sections():
		if section.ends_with(".options"):
			continue
		var has_tag := false
		for f in String(presets.get_value(section, "custom_features", "")).split(",", false):
			if f.strip_edges() == RWRenderProfile.FEATURE_TAG:
				has_tag = true
		if has_tag:
			tagged += 1
			if String(presets.get_value(section, "name", "")) == "Windows Player":
				_fail("%s: the Windows Player preset carries the %s tag; the desktop export must stay Forward+" % [label, RWRenderProfile.FEATURE_TAG])
	if tagged == 0:
		_fail("%s: no export preset carries the %s tag, so no export runs the mobile profile" % [label, RWRenderProfile.FEATURE_TAG])


## One planted change, audited on copies; it must raise a finding containing `expect`.
func _expect(name: String, expect: String, run: Callable) -> void:
	var from := fails.size()
	run.call()
	var found := false
	for i in range(from, fails.size()):
		if fails[i].contains(expect):
			found = true
	fails.resize(from)
	if found:
		print("control %s: caught" % name)
	else:
		_fail("control not caught: %s (no finding containing '%s')" % [name, expect])


func _cfg_copy(cfg: ConfigFile) -> ConfigFile:
	var c := ConfigFile.new()
	c.parse(cfg.encode_to_text())
	return c


func _env_cases() -> Array:
	return [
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
		["fog thick enough to hide the yard", func(e: Environment, _s: DirectionalLight3D) -> void: e.fog_density = 0.05, "fog density"],
		["sun shadows off", func(_e: Environment, s: DirectionalLight3D) -> void: s.shadow_enabled = false, "no shadows"],
		["hard-edged sun shadows", func(_e: Environment, s: DirectionalLight3D) -> void: s.light_angular_distance = 0.0, "hard edge"],
	]


func _controls(scenes: Dictionary, project: ConfigFile, presets: ConfigFile) -> void:
	var before := fails.size()
	for profile in scenes:
		audit(scenes[profile]["env"], scenes[profile]["sun"], scenes[profile]["live"], RWRenderProfile.PROFILES[profile], profile)
	audit_selection(project, presets, RWRenderProfile.PROFILES, "selection")
	if fails.size() != before:
		_fail("control baseline: the unchanged profiles produced findings")
	for profile in scenes:
		_profile_controls(profile, scenes[profile])
	# Each profile's environment held to the other profile's list.
	var desk: Dictionary = scenes[RWRenderProfile.DESKTOP]
	var mob: Dictionary = scenes[RWRenderProfile.MOBILE]
	_expect("desktop environment on the mobile list", "SSAO is on", func() -> void:
		audit(desk["env"], desk["sun"], mob["live"], RWRenderProfile.PROFILES[RWRenderProfile.MOBILE], "<control cross>"))
	_expect("mobile environment on the desktop list", "SSAO is off", func() -> void:
		audit(mob["env"], mob["sun"], desk["live"], RWRenderProfile.PROFILES[RWRenderProfile.DESKTOP], "<control cross>"))
	_selection_controls(project, presets)


## Planted changes for one profile: the environment and sun, each effect on its list flipped, what the home base
## attached (planted on a copy of its live setup), and its table entry.
func _profile_controls(profile: String, scene: Dictionary) -> void:
	var spec: Dictionary = RWRenderProfile.PROFILES[profile]
	var base_env: Environment = scene["env"]
	var base_sun: DirectionalLight3D = scene["sun"]
	var live: Dictionary = scene["live"]
	var probes: Array = live["probes"]
	var label := "<control %s>" % profile
	var cases := _env_cases()
	for effect in spec["effects_on"]:
		cases.append(["%s off" % EFFECT_NAMES[effect], _set_effect.bind(effect, false), "%s is off" % EFFECT_NAMES[effect]])
	for effect in spec["effects_off"]:
		cases.append(["%s on" % EFFECT_NAMES[effect], _set_effect.bind(effect, true), "%s is on" % EFFECT_NAMES[effect]])
	for c in cases:
		var env: Environment = base_env.duplicate(true)
		var sun: DirectionalLight3D = base_sun.duplicate()
		(c[1] as Callable).call(env, sun)
		_expect("%s / %s" % [profile, c[0]], c[2], func() -> void: audit(env, sun, live, spec, label))
		sun.free()
	var made: Array[Node] = []
	var other := RWRenderProfile.DESKTOP if profile == RWRenderProfile.MOBILE else RWRenderProfile.MOBILE
	var other_env: Environment = load(RWRenderProfile.PROFILES[other]["environment"])
	_expect("%s / no environment attached" % profile, "environments attached", func() -> void:
		audit(base_env, base_sun, _with(live, "environments", []), spec, label))
	_expect("%s / second environment attached" % profile, "environments attached", func() -> void:
		audit(base_env, base_sun, _with(live, "environments", [base_env, base_env]), spec, label))
	_expect("%s / the other profile's environment attached" % profile, "the attached environment is", func() -> void:
		audit(base_env, base_sun, _with(live, "environments", [other_env]), spec, label))
	if spec["reflection_probes"]:
		_expect("%s / no reflection probes" % profile, "reflection probes", func() -> void:
			audit(base_env, base_sun, _with(live, "probes", []), spec, label))
		_expect("%s / one room without its probe" % profile, "has 0 reflection probes on its box", func() -> void:
			audit(base_env, base_sun, _with(live, "probes", probes.slice(0, probes.size() - 1)), spec, label))
		_expect("%s / only one room probed" % profile, "has 0 reflection probes on its box", func() -> void:
			audit(base_env, base_sun, _with(live, "probes", probes.slice(0, 1)), spec, label))
		var shrunk := (probes[0] as ReflectionProbe).duplicate() as ReflectionProbe
		shrunk.size = shrunk.size / 2.0
		made.append(shrunk)
		_expect("%s / a probe half its room" % profile, "has 0 reflection probes on its box", func() -> void:
			audit(base_env, base_sun, _with(live, "probes", [shrunk] + probes.slice(1)), spec, label))
		var outside := (probes[0] as ReflectionProbe).duplicate() as ReflectionProbe
		outside.interior = false
		made.append(outside)
		_expect("%s / exterior probe" % profile, "not an interior", func() -> void:
			audit(base_env, base_sun, _with(live, "probes", [outside] + probes.slice(1)), spec, label))
		var flat := (probes[0] as ReflectionProbe).duplicate() as ReflectionProbe
		flat.box_projection = false
		made.append(flat)
		_expect("%s / probe without box projection" % profile, "box-projected", func() -> void:
			audit(base_env, base_sun, _with(live, "probes", [flat] + probes.slice(1)), spec, label))
		var extra := (probes[0] as ReflectionProbe).duplicate() as ReflectionProbe
		made.append(extra)
		_expect("%s / a second probe on one room" % profile, "has 2 reflection probes on its box", func() -> void:
			audit(base_env, base_sun, _with(live, "probes", probes + [extra]), spec, label))
		var many: Array = []
		for i in MAX_PROBES + 1:
			var p := (probes[0] as ReflectionProbe).duplicate() as ReflectionProbe
			made.append(p)
			many.append(p)
		_expect("%s / too many probes" % profile, "reflection probes", func() -> void:
			audit(base_env, base_sun, _with(live, "probes", many), spec, label))
		var saved := rooms
		rooms = {}
		_expect("%s / no rooms to probe" % profile, "rooms to probe", func() -> void:
			audit(base_env, base_sun, _with(live, "probes", []), spec, label))
		rooms = saved
	else:
		var stray := ReflectionProbe.new()
		stray.interior = true
		made.append(stray)
		_expect("%s / a reflection probe added" % profile, "places none", func() -> void:
			audit(base_env, base_sun, _with(live, "probes", [stray]), spec, label))
	if spec["baked_light"] != "lightmap":
		var stray_lm := LightmapGI.new()
		made.append(stray_lm)
		_expect("%s / a LightmapGI added" % profile, "bakes none", func() -> void:
			audit(base_env, base_sun, _with(live, "lightmaps", [stray_lm]), spec, label))
	_expect("%s / viewport 3D MSAA not set" % profile, "the viewport has 3D MSAA", func() -> void:
		audit(base_env, base_sun, _with(live, "msaa_3d", _other_msaa(int(spec["msaa_3d"]))), spec, label))
	if spec["rendering_method"] != "forward_plus":
		var no_msaa := spec.duplicate(true)
		no_msaa["msaa_3d"] = Viewport.MSAA_DISABLED
		_expect("%s / MSAA off" % profile, "no 3D MSAA", func() -> void: audit(base_env, base_sun, live, no_msaa, label))
		var no_bake := spec.duplicate(true)
		no_bake["baked_light"] = "none"
		_expect("%s / no baked light" % profile, "no baked light", func() -> void: audit(base_env, base_sun, live, no_bake, label))
	if spec["baked_light"] == "lightmap":
		_lightmap_controls(profile, base_env, base_sun, live, spec, label)
	for n in made:
		n.free()


## Planted changes to the attached bake, each undone before the next: its light data gone, an unsaved copy, no
## textures, a static mesh outside the bake, a user that reaches no static mesh, no LightmapGI and two; then the saved
## scene stale against a fresh generation (a piece moved) and missing.
func _lightmap_controls(profile: String, env: Environment, sun: DirectionalLight3D, live: Dictionary, spec: Dictionary, label: String) -> void:
	var lm: LightmapGI = (live["lightmaps"] as Array)[0]
	var statics: Array = live["static_meshes"]
	var data := lm.light_data
	lm.light_data = null
	_expect("%s / lightmap data removed" % profile, "no light data", func() -> void: audit(env, sun, live, spec, label))
	lm.light_data = data.duplicate()
	_expect("%s / lightmap data not the committed file" % profile, "light data is <unsaved>", func() -> void: audit(env, sun, live, spec, label))
	var bare: LightmapGIData = data.duplicate()
	bare.lightmap_textures = []
	lm.light_data = bare
	_expect("%s / lightmap textures removed" % profile, "no lightmap textures", func() -> void: audit(env, sun, live, spec, label))
	lm.light_data = data
	var extra := MeshInstance3D.new()
	extra.name = "unbaked"
	extra.mesh = BoxMesh.new()
	extra.gi_mode = GeometryInstance3D.GI_MODE_STATIC
	lm.get_parent().add_child(extra)
	_expect("%s / lightmap user missing" % profile, "lightmap user missing", func() -> void:
		audit(env, sun, _with(live, "static_meshes", statics + [extra]), spec, label))
	extra.free()
	_expect("%s / lightmap user outside the home base" % profile, "reaches no static mesh", func() -> void:
		audit(env, sun, _with(live, "static_meshes", statics.slice(1)), spec, label))
	_expect("%s / no LightmapGI attached" % profile, "0 LightmapGI attached", func() -> void:
		audit(env, sun, _with(live, "lightmaps", []), spec, label))
	_expect("%s / two LightmapGI attached" % profile, "2 LightmapGI attached", func() -> void:
		audit(env, sun, _with(live, "lightmaps", [lm, lm]), spec, label))
	var saved := (load(RWHomeBase.LIGHTMAP_SCENE) as PackedScene).instantiate()
	var meshes := {}
	var fresh := RWLightmapScene.build(meshes, null, false)
	_expect("%s / baked scene stale" % profile, "stale", func() -> void:
		(fresh.get_child(5) as Node3D).position.x += 0.5
		audit_lightmap_scene(RWLightmapScene.stale_findings(saved, fresh, meshes), label)
		(fresh.get_child(5) as Node3D).position.x -= 0.5)
	# The unwrap inputs a mesh records (RWLightmapScene.UNWRAP_META): a source file whose bytes changed, and another texel
	# size, each make the saved mesh stale. Planted in the fresh side's record; the saved files are not touched.
	var first: Mesh = meshes.keys()[0]
	var e: Dictionary = meshes[first]
	var was: String = e["inputs"]
	var src_file := was.split(" ")[4].split("=")[0]
	_expect("%s / lightmap mesh source changed" % profile, "was unwrapped from", func() -> void:
		e["inputs"] = was.replace(src_file + "=" + was.split(" ")[4].split("=")[1], src_file + "=" + "0".repeat(64))
		audit_lightmap_scene(RWLightmapScene.stale_findings(saved, fresh, meshes), label)
		e["inputs"] = was)
	_expect("%s / lightmap mesh texel changed" % profile, "was unwrapped from", func() -> void:
		e["inputs"] = was.replace(was.split(" ")[2], was.split(" ")[2] + "1")
		audit_lightmap_scene(RWLightmapScene.stale_findings(saved, fresh, meshes), label)
		e["inputs"] = was)
	fresh.free()
	saved.free()
	_expect("%s / no lightmap scene" % profile, "no lightmap scene", func() -> void:
		audit_lightmap_scene(RWLightmapScene.findings("res://levels/l1_home_base/lightmap/missing.tscn"), label))


## A copy of a live setup with one entry replaced.
static func _with(live: Dictionary, key: String, value: Variant) -> Dictionary:
	var out := live.duplicate()
	out[key] = value
	return out


func _selection_controls(project: ConfigFile, presets: ConfigFile) -> void:
	var tag := RWRenderProfile.FEATURE_TAG
	var cases := [
		["default renderer Mobile", func(p: ConfigFile, _e: ConfigFile) -> void: p.set_value("rendering", RENDERER_KEY, "mobile"), "starts 'mobile' by default"],
		["mobile tag starts Compatibility", func(p: ConfigFile, _e: ConfigFile) -> void: p.set_value("rendering", RENDERER_KEY + ".mobile", "gl_compatibility"), "'mobile' feature tag"],
		["custom tag missing", func(p: ConfigFile, _e: ConfigFile) -> void: p.erase_section_key("rendering", RENDERER_KEY + "." + tag), "'%s' feature tag" % tag],
		["project-wide MSAA", func(p: ConfigFile, _e: ConfigFile) -> void: p.set_value("rendering", "anti_aliasing/quality/msaa_3d", 2), "project-wide 3D MSAA"],
		["no preset carries the tag", func(_p: ConfigFile, e: ConfigFile) -> void:
			for s in e.get_sections():
				if e.has_section_key(s, "custom_features"):
					e.set_value(s, "custom_features", ""), "no export preset carries"],
		["Windows Player carries the tag", func(_p: ConfigFile, e: ConfigFile) -> void:
			for s in e.get_sections():
				if String(e.get_value(s, "name", "")) == "Windows Player":
					e.set_value(s, "custom_features", tag), "Windows Player preset"],
	]
	for c in cases:
		var p := _cfg_copy(project)
		var e := _cfg_copy(presets)
		(c[1] as Callable).call(p, e)
		_expect("selection / %s" % c[0], c[2], func() -> void: audit_selection(p, e, RWRenderProfile.PROFILES, "<control selection>"))
	var swapped := RWRenderProfile.PROFILES.duplicate()
	var on_forward: Dictionary = RWRenderProfile.PROFILES[RWRenderProfile.MOBILE].duplicate()  # a const table's nested copy stays read-only
	on_forward["rendering_method"] = "forward_plus"
	swapped[RWRenderProfile.MOBILE] = on_forward
	_expect("selection / mobile profile on Forward+", "does not cover both", func() -> void: audit_selection(project, presets, swapped, "<control selection>"))


func _set_effect(env: Environment, _sun: DirectionalLight3D, effect: String, on: bool) -> void:
	match effect:
		"ssao":
			env.ssao_enabled = on
		"ssil":
			env.ssil_enabled = on
		"sdfgi":
			env.sdfgi_enabled = on
		"ssr":
			env.ssr_enabled = on
		"volumetric_fog":
			env.volumetric_fog_enabled = on
		"glow":
			env.glow_enabled = on
		"fog":
			env.fog_enabled = on
