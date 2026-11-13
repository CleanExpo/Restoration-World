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


## Node classes that carry no render-profile feature: geometry, text, layout, timers and networking. Matched by exact
## class name (Node.get_class), never by `is`, so a subclass that renders differently is not covered by its parent.
## Every other node under the home base is render-affecting and is written into the render manifest (manifest below).
## Materials on meshes are outside this list's reach: the material audit owns them.
const INERT_CLASSES := [
	"Node", "Node3D", "MeshInstance3D", "Label3D", "AnimationPlayer", "Timer", "HTTPRequest",
	"CanvasLayer", "Control", "Label", "Button", "PanelContainer", "GridContainer", "HBoxContainer", "VBoxContainer",
]


## Every node at or under `root`, internal children included, in tree order. The one tree walk: render_nodes and the
## manifest's hidden and parent lines all read the tree through it, so none of them can look at less of it.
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


## Every node of tree_nodes(root) whose exact class is not in INERT_CLASSES, in tree order. live_setup and manifest
## both read the render-affecting nodes through it.
static func render_nodes(root: Node) -> Array[Node]:
	var out: Array[Node] = []
	for n in tree_nodes(root):
		if not INERT_CLASSES.has(n.get_class()):
			out.append(n)
	return out


## What a profile actually left on a live node and its viewport (RWHomeBase.apply_render_profile): the environments
## of every WorldEnvironment and every ReflectionProbe anywhere under it (render_nodes), and the viewport's 3D MSAA.
## The look audit and harness/profile_live_check.gd both read the scene through this, never through the builders.
static func live_setup(node: Node, viewport: Viewport) -> Dictionary:
	var envs: Array = []
	var probes: Array = []
	for c in render_nodes(node):
		if c is WorldEnvironment:
			envs.append((c as WorldEnvironment).environment)
		elif c is ReflectionProbe:
			probes.append(c)
	return {"environments": envs, "probes": probes, "msaa_3d": int(viewport.msaa_3d)}


## The committed render manifest a profile must produce on the live home base (harness/profile_live_check.gd).
static func expected_manifest_path(profile: String) -> String:
	return "res://harness/expected/render_manifest_%s.txt" % profile


## The closed-world statement of what renders, one sorted line each:
## - "renderer <method>" and the viewport's anti-aliasing;
## - "node": every render-affecting node under `root` (render_nodes) with its path, exact class and render properties.
##   A node of a class this function has no property list for is still written down, by path and class;
## - "hidden": every node of any class, inert ones included, that is switched off (visible = false on a Node3D,
##   CanvasItem or CanvasLayer), so hiding the world or a render node changes the manifest;
## - "parent": every node above a render node, up to and including `root`, with its local transform and visibility, so
##   moving or hiding what a render node hangs from changes the manifest.
## Named limit: where meshes and other inert nodes sit, when they are visible and are not above a render node, is not in
## the manifest; the scene audit (harness/scene_audit.gd) is the named owner of mesh placement.
## harness/profile_live_check.gd compares this byte for byte with expected_manifest_path(profile).
static func manifest(root: Node, viewport: Viewport, renderer: String) -> String:
	var lines: Array[String] = []
	var parents := {}
	for n in render_nodes(root):
		lines.append("node " + _manifest_line(root, n))
		if n != root:
			var a := n.get_parent()
			while a != null:
				parents[a] = true
				if a == root:
					break
				a = a.get_parent()
	for n in tree_nodes(root):
		if _switched_off(n):
			lines.append("hidden %s %s" % [_path(root, n), n.get_class()])
	for a in parents:
		var node := a as Node
		var xf := _xf((node as Node3D).transform) if node is Node3D else "-"
		lines.append("parent %s %s transform=%s visible=%s" % [_path(root, node), node.get_class(), xf, not _switched_off(node)])
	lines.sort()
	var head: Array[String] = [
		"renderer %s" % renderer,
		"viewport msaa_3d=%d screen_space_aa=%d use_taa=%s" % [int(viewport.msaa_3d), int(viewport.screen_space_aa), viewport.use_taa],
	]
	return "\n".join(PackedStringArray(head + lines)) + "\n"


static func _switched_off(n: Node) -> bool:
	if n is Node3D:
		return not (n as Node3D).visible
	if n is CanvasItem:
		return not (n as CanvasItem).visible
	if n is CanvasLayer:
		return not (n as CanvasLayer).visible
	return false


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


static func _manifest_line(root: Node, n: Node) -> String:
	var path := _path(root, n)
	var props := ""
	if n is WorldEnvironment:
		var we := n as WorldEnvironment
		var fx: Array[String] = []
		for effect in ["ssao", "ssil", "sdfgi", "ssr", "volumetric_fog", "glow", "fog"]:
			fx.append("%s=%d" % [effect, int(we.environment != null and effect_on(we.environment, effect))])
		props = "environment=%s camera_attributes=%s compositor=%s %s" % [_res(we.environment), _res(we.camera_attributes),
			_res(we.compositor), " ".join(PackedStringArray(fx))]
	elif n is ReflectionProbe:
		var p := n as ReflectionProbe
		props = "position=%s size=%s interior=%s box_projection=%s update_mode=%d ambient_mode=%d shadows=%s" % [_v3(p.position),
			_v3(p.size), p.interior, p.box_projection, p.update_mode, p.ambient_mode, p.enable_shadows]
	elif n is Light3D:
		var l := n as Light3D
		props = "transform=%s energy=%s color=%s shadow=%s bake_mode=%d" % [_xf(l.transform), _f(l.light_energy),
			l.light_color.to_html(), l.shadow_enabled, l.light_bake_mode]
	elif n is Camera3D:
		var c := n as Camera3D
		props = "environment=%s attributes=%s compositor=%s" % [_res(c.environment), _res(c.attributes), _res(c.compositor)]
	return ("%s %s %s" % [path, n.get_class(), props]).strip_edges()


static func _res(r: Resource) -> String:
	if r == null:
		return "-"
	return r.resource_path if r.resource_path != "" else "<inline %s>" % r.get_class()


static func _f(x: float) -> String:
	var r := snappedf(x, 0.001)
	return "%.3f" % (0.0 if absf(r) < 0.0005 else r)


static func _v3(v: Vector3) -> String:
	return "(%s,%s,%s)" % [_f(v.x), _f(v.y), _f(v.z)]


static func _xf(t: Transform3D) -> String:
	return "[%s %s %s %s]" % [_v3(t.basis.x), _v3(t.basis.y), _v3(t.basis.z), _v3(t.origin)]


## The lines one manifest has and the other lacks, for a readable failure: "- " expected only, "+ " live only.
static func manifest_diff(expected: String, live: String) -> Array[String]:
	var e := expected.split("\n", false)
	var l := live.split("\n", false)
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
