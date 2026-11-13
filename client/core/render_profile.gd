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
## Baked lighting: the mobile profile lights the home base with a LightmapGI bake. The home base is built in code, so
## harness/lightmap_scene.gd saves its static geometry as RWHomeBase.LIGHTMAP_SCENE, and the Godot editor bakes that
## scene on the GPU (tools/bake_home_base_lightmap.py; Godot 4.7 cannot bake from a script or headless). The bake carries
## the indirect light; the sun stays real-time for direct light and shadows, and the room probes carry reflections.

const FEATURE_TAG := "rw_mobile"
const DESKTOP := "desktop"
const MOBILE := "mobile"

## Per profile: the renderer it is for, its environment, the effects it must have on and must have off, whether it
## places reflection probes (true: exactly one interior, box-projected probe per room of RWHomeBase.roofed_rooms, on the
## room's box; false: none), its 3D MSAA, and its baked-light source ("none", or "lightmap": exactly one LightmapGI in the
## home base, whose light data is the file "lightmap_data" names and whose users are exactly the static meshes).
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
		"baked_light": "lightmap",
		"lightmap_data": "res://levels/l1_home_base/lightmap/home_base_lightmap.lmbake",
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
## RWRenderState.state_dump (harness/render_state.gd) both read the tree through it, so neither can look at less of it.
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
## of every WorldEnvironment, ReflectionProbe and LightmapGI anywhere under it (tree_nodes), every static mesh (GI
## mode static) anywhere under it, and the viewport's 3D MSAA. The look audit and harness/profile_live_check.gd both
## read the scene through this, never through the builders.
static func live_setup(node: Node, viewport: Viewport) -> Dictionary:
	var envs: Array = []
	var probes: Array = []
	var lightmaps: Array = []
	for c in tree_nodes(node):
		if c is WorldEnvironment:
			envs.append((c as WorldEnvironment).environment)
		elif c is ReflectionProbe:
			probes.append(c)
		elif c is LightmapGI:
			lightmaps.append(c)
	var meshes: Array = []
	for m in tree_nodes(node):
		if m is MeshInstance3D and (m as MeshInstance3D).gi_mode == GeometryInstance3D.GI_MODE_STATIC:
			meshes.append(m)
	return {"environments": envs, "probes": probes, "lightmaps": lightmaps, "static_meshes": meshes,
		"msaa_3d": int(viewport.msaa_3d)}


## Every way a live setup (live_setup) differs from a profile's entry `spec`, given the rooms that need a probe
## ({room id: box}, RWHomeBase.roofed_rooms). Exact, not a range: one environment, the profile's own; where the profile
## places probes, exactly one interior, box-projected probe on each room's box and no other probe; otherwise no probe;
## where the baked light is "lightmap", exactly one LightmapGI (lightmap_findings), otherwise none; the viewport at the
## profile's 3D MSAA. Empty = the live setup is the profile. The one owner of this comparison: the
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
	var lightmaps: Array = live["lightmaps"]
	if spec["baked_light"] != "lightmap":
		if not lightmaps.is_empty():
			out.append("%s: %d LightmapGI attached in a profile that bakes none" % [label, lightmaps.size()])
	elif lightmaps.size() != 1:
		out.append("%s: %d LightmapGI attached (needs exactly 1)" % [label, lightmaps.size()])
	else:
		out.append_array(lightmap_findings(lightmaps[0], live["static_meshes"], String(spec["lightmap_data"]), label))
	if int(live["msaa_3d"]) != int(spec["msaa_3d"]):
		out.append("%s: the viewport has 3D MSAA %d, the profile says %d" % [label, live["msaa_3d"], spec["msaa_3d"]])
	return out


## Every way a live LightmapGI differs from the bake a profile names: its light data must be the saved file `data_path`
## (not another bake, not an unsaved copy), hold lightmap textures with pixels, and cover exactly the static meshes the
## home base holds: every user reaches one of `static_meshes`, and every one of them is a user. Exact both ways.
static func lightmap_findings(lm: LightmapGI, static_meshes: Array, data_path: String, label: String) -> Array[String]:
	var out: Array[String] = []
	var data := lm.light_data
	if data == null:
		out.append("%s: LightmapGI has no light data (bake it: python tools/bake_home_base_lightmap.py)" % label)
		return out
	if data.resource_path != data_path:
		out.append("%s: the LightmapGI's light data is %s, not %s" % [label, data.resource_path if data.resource_path != "" else "<unsaved>", data_path])
	if data.lightmap_textures.is_empty():
		out.append("%s: the light data has no lightmap textures" % label)
	for tex in data.lightmap_textures:
		if tex == null or (tex as TextureLayered).get_layers() < 1 or (tex as TextureLayered).get_width() < 1:
			out.append("%s: the light data has an empty lightmap texture" % label)
	var wanted := {}
	for m in static_meshes:
		wanted[m] = true
	var users := {}
	for i in data.get_user_count():
		var user := lm.get_node_or_null(data.get_user_path(i))
		if user == null or not wanted.has(user):
			out.append("%s: lightmap user %s reaches no static mesh of the home base" % [label, data.get_user_path(i)])
		else:
			users[user] = true
	for m in static_meshes:
		if not users.has(m):
			out.append("%s: lightmap user missing: %s is static but not in the bake" % [label, lm.get_path_to(m)])
	return out


## The box a reflection probe covers, in its parent's space.
static func probe_box(probe: ReflectionProbe) -> AABB:
	return AABB(probe.position - probe.size / 2.0, probe.size)
