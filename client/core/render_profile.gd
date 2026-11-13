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
## Any renderer other than Forward+ takes the mobile profile: Compatibility lacks the same effects (and more).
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
## places reflection probes, its 3D MSAA, and its baked-light source ("lightmap", or "standin" with STANDIN_REASON).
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


## What a profile actually left on a live node and its viewport (RWHomeBase.apply_render_profile): the environments
## of its WorldEnvironment children, its ReflectionProbe children and the viewport's 3D MSAA. The look audit and
## tests/test_render_profile.gd both read the scene through this, never through the builders.
static func live_setup(node: Node, viewport: Viewport) -> Dictionary:
	var envs: Array = []
	var probes: Array = []
	for c in node.get_children():
		if c is WorldEnvironment:
			envs.append((c as WorldEnvironment).environment)
		elif c is ReflectionProbe:
			probes.append(c)
	return {"environments": envs, "probes": probes, "msaa_3d": int(viewport.msaa_3d)}
