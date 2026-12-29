class_name RWHouseMaterials
extends RefCounted
## The materials of the see-through house, by the names its parts carry (tools/see_through_house/build_house.py).
## Each row: the texture set, the real size one tile covers in metres, a tint, a roughness multiplier, added metalness,
## normal strength and the colour the solid shows where it is cut. Every texture is made here
## (tools/see_through_house/make_textures.py).

const TEX := "res://assets/see_through_house/textures/"
const HOUSE_SHADER := preload("res://assets/see_through_house/house.gdshader")
const CUT_SHADER := preload("res://assets/see_through_house/house_cut.gdshader")
const GLASS_SHADER := preload("res://assets/see_through_house/house_glass.gdshader")
const LEAF_SHADER := preload("res://assets/see_through_house/leaves.gdshader")

const SIZES := {"brick": Vector2(1.92, 1.376), "pine": Vector2(2.4, 0.6), "walnut": Vector2(2.4, 0.6), "oak_floor": Vector2(3.6, 1.44),
	"wall_tile": Vector2(1.2, 1.2), "floor_tile": Vector2(1.2, 1.2), "paver": Vector2(1.2, 1.2), "paint": Vector2(0.8, 0.8),
	"board_paper": Vector2(1.2, 1.2), "concrete": Vector2(2, 2), "glasswool": Vector2(0.6, 0.6), "wall_wrap": Vector2(1, 1),
	"sarking": Vector2(1.2, 1.2), "carpet": Vector2(0.4, 0.4), "vinyl": Vector2(1, 1), "stone": Vector2(0.6, 0.6),
	"roof_tile": Vector2(1.2, 1.2), "roof_far": Vector2(1.2, 1.28), "mulch": Vector2(1, 1), "lawn": Vector2(1.6, 1.6), "fabric": Vector2(0.35, 0.35), "art_a": Vector2(1, 1), "art_b": Vector2(1, 1)}

const W := Color(1, 1, 1)
## name: [texture set, tint, roughness x, metal +, normal depth, cut colour]
const TABLE := {
	"brick": ["brick", Color(0.84, 0.8, 0.78), 1.0, 0.0, 1.0, Color(0.46, 0.27, 0.21)],
	"brick_sill": ["brick", Color(0.84, 0.8, 0.78), 1.0, 0.0, 1.0, Color(0.44, 0.26, 0.2)],
	"brick_pale": ["brick", Color(1.12, 1.15, 1.1), 1.0, 0.0, 0.6, Color(0.6, 0.5, 0.4)],
	"mortar": ["concrete", Color(1.1, 1.05, 0.97), 1.0, 0.0, 1.0, Color(0.55, 0.52, 0.46)],
	"bedding": ["concrete", Color(0.42, 0.42, 0.43), 1.0, 0.0, 1.0, Color(0.25, 0.25, 0.25)],
	"sealant": ["paint", Color(0.42, 0.36, 0.32), 0.9, 0.0, 0.0, Color(0.3, 0.26, 0.24)],
	"concrete": ["concrete", W, 1.0, 0.0, 1.0, Color(0.5, 0.5, 0.48)],
	"polystyrene": ["paint", Color(1.0, 1.0, 1.0), 1.2, 0.0, 2.0, Color(0.93, 0.94, 0.95)],
	"vapour_film": ["paint", Color(0.85, 0.42, 0.08), 0.4, 0.0, 2.0, Color(0.85, 0.4, 0.05)],
	"steel_bar": ["paint", Color(0.36, 0.3, 0.27), 0.7, 0.6, 1.0, Color(0.2, 0.2, 0.2)],
	"pine": ["pine", W, 1.0, 0.0, 1.0, Color(0.82, 0.62, 0.38)],
	"walnut": ["walnut", Color(0.95, 0.92, 0.9), 0.65, 0.0, 0.6, Color(0.33, 0.21, 0.14)],
	"walnut_cab": ["walnut", Color(1.15, 1.12, 1.08), 0.65, 0.0, 0.6, Color(0.36, 0.24, 0.16)],
	"glasswool": ["glasswool", W, 1.0, 0.0, 1.0, Color(0.93, 0.78, 0.42)],
	"wall_wrap": ["wall_wrap", W, 1.0, 0.0, 0.3, Color(0.3, 0.45, 0.62)],
	"sarking": ["sarking", W, 1.0, 0.0, 1.0, Color(0.6, 0.63, 0.66)],
	"sarking_under": ["paint", Color(0.56, 0.6, 0.63), 0.75, 0.0, 1.5, Color(0.6, 0.63, 0.66)],
	"black_plastic": ["paint", Color(0.05, 0.05, 0.055), 0.6, 0.0, 1.0, Color(0.02, 0.02, 0.02)],
	"dark_gap": ["paint", Color(0.03, 0.025, 0.02), 1.3, 0.0, 0.0, Color(0.02, 0.02, 0.02)],
	"galvanised": ["concrete", Color(1.02, 1.05, 1.08), 0.5, 0.85, 0.15, Color(0.4, 0.42, 0.44)],
	# Wall and ceiling white lean a little cool, as ceiling white does in the tin: the timber floor's bounced light is warm.
	"paint": ["paint", Color(0.945, 0.96, 0.97), 1.0, 0.0, 0.35, Color(0.9, 0.89, 0.86)],
	"ceiling_paint": ["paint", Color(0.97, 1.02, 1.07), 1.15, 0.0, 0.1, Color(0.9, 0.89, 0.86)],
	"white_paint": ["paint", W, 0.8, 0.0, 0.5, Color(0.85, 0.85, 0.83)],
	"soffit_paint": ["paint", Color(0.98, 0.98, 0.98), 0.95, 0.0, 0.5, Color(0.7, 0.7, 0.68)],
	"white_gloss": ["paint", W, 0.42, 0.0, 0.35, Color(0.8, 0.72, 0.6)],
	"cabinet_paint": ["paint", Color(0.96, 0.955, 0.94), 0.55, 0.0, 0.1, Color(0.72, 0.6, 0.45)],
	"cabinet_dark": ["paint", Color(0.2, 0.235, 0.24), 0.6, 0.0, 0.1, Color(0.72, 0.6, 0.45)],
	"fitting": ["paint", W, 0.4, 0.0, 0.0, Color(0.85, 0.85, 0.85)],
	"white_plastic": ["paint", W, 0.4, 0.0, 0.0, Color(0.85, 0.85, 0.85)],
	"fascia_paint": ["paint", Color(0.115, 0.125, 0.135), 0.6, 0.0, 0.1, Color(0.35, 0.36, 0.38)],
	"fence_paint": ["paint", Color(0.42, 0.43, 0.41), 0.65, 0.0, 0.1, Color(0.3, 0.3, 0.3)],
	"aluminium": ["paint", Color(0.115, 0.125, 0.135), 0.5, 0.15, 0.1, Color(0.6, 0.62, 0.64)],
	"black_metal": ["paint", Color(0.035, 0.035, 0.037), 0.55, 0.2, 0.0, Color(0.1, 0.1, 0.1)],
	"brushed_steel": ["paint", Color(0.72, 0.72, 0.72), 0.38, 1.0, 0.0, Color(0.5, 0.5, 0.5)],
	"stainless": ["paint", Color(0.66, 0.67, 0.68), 0.48, 0.95, 0.0, Color(0.5, 0.5, 0.5)],
	"mirror": ["paint", Color(0.93, 0.95, 0.95), 0.02, 1.0, 0.0, Color(0.5, 0.6, 0.6)],
	"glass_dark": ["paint", Color(0.018, 0.02, 0.022), 0.09, 0.0, 0.0, Color(0.1, 0.12, 0.12)],
	"screen": ["paint", Color(0.012, 0.012, 0.014), 0.2, 0.0, 0.0, Color(0.05, 0.05, 0.05)],
	"ceramic": ["paint", W, 0.14, 0.0, 0.0, Color(0.9, 0.9, 0.88)],
	"stone": ["stone", W, 1.0, 0.0, 0.2, Color(0.8, 0.79, 0.76)],
	"wall_tile": ["wall_tile", W, 1.0, 0.0, 1.0, Color(0.85, 0.82, 0.76)],
	"floor_tile": ["floor_tile", W, 1.0, 0.0, 1.0, Color(0.5, 0.48, 0.45)],
	"waterproofing": ["paint", Color(0.22, 0.48, 0.62), 0.6, 0.0, 2.0, Color(0.15, 0.4, 0.55)],
	"vinyl": ["vinyl", W, 1.0, 0.0, 1.0, Color(0.55, 0.54, 0.5)],
	"carpet": ["carpet", W, 1.0, 0.0, 1.0, Color(0.5, 0.46, 0.42)],
	"rug": ["carpet", Color(1.22, 1.2, 1.14), 1.0, 0.0, 1.0, Color(0.6, 0.57, 0.5)],
	"oak_floor": ["oak_floor", Color(0.93, 1.0, 1.14), 1.0, 0.0, 1.0, Color(0.6, 0.45, 0.3)],
	"roof_tile": ["roof_tile", W, 1.0, 0.0, 1.0, Color(0.25, 0.25, 0.26)],
	"roof_plain": ["roof_far", W, 1.0, 0.0, 1.0, Color(0.25, 0.25, 0.26)],
	"asphalt": ["roof_tile", Color(0.8, 0.8, 0.82), 1.05, 0.0, 1.5, Color(0.15, 0.15, 0.15)],
	"paver": ["paver", W, 1.0, 0.0, 1.0, Color(0.55, 0.52, 0.46)],
	"lawn": ["lawn", Color(0.84, 0.91, 0.78), 1.0, 0.0, 1.0, Color(0.27, 0.2, 0.13)],
	"soil": ["mulch", Color(0.9, 0.78, 0.66), 1.0, 0.0, 1.0, Color(0.40, 0.31, 0.23)],
	"sand": ["concrete", Color(1.15, 1.0, 0.75), 1.0, 0.0, 1.0, Color(0.76, 0.66, 0.47)],
	"mulch": ["mulch", W, 1.0, 0.0, 1.0, Color(0.3, 0.2, 0.14)],
	"bark": ["mulch", Color(2.3, 2.55, 2.9), 1.0, 0.0, 1.0, Color(0.4, 0.3, 0.2)],
	"pipe_hot": ["paint", Color(0.72, 0.07, 0.05), 0.5, 0.0, 0.0, Color(0.6, 0.05, 0.05)],
	"pipe_cold": ["paint", Color(0.05, 0.2, 0.62), 0.5, 0.0, 0.0, Color(0.05, 0.15, 0.5)],
	"pvc": ["paint", W, 0.5, 0.0, 0.0, Color(0.8, 0.8, 0.78)],
	"hose_grey": ["paint", Color(0.55, 0.56, 0.57), 0.6, 0.0, 0.0, Color(0.3, 0.3, 0.3)],
	"duct_foil": ["sarking", W, 1.0, 0.0, 1.5, Color(0.6, 0.6, 0.62)],
	"cable": ["paint", Color(0.95, 0.94, 0.9), 0.6, 0.0, 0.0, Color(0.7, 0.4, 0.2)],
	"cable_box": ["paint", Color(0.95, 0.42, 0.05), 0.6, 0.0, 0.0, Color(0.8, 0.35, 0.05)],
	"fabric_sofa": ["fabric", Color(0.92, 0.88, 0.8), 1.0, 0.0, 1.0, Color(0.75, 0.7, 0.6)],
	"fabric_dark": ["fabric", Color(0.36, 0.4, 0.42), 1.0, 0.0, 1.0, Color(0.75, 0.7, 0.6)],
	"cushion_rust": ["fabric", Color(0.72, 0.33, 0.19), 1.0, 0.0, 1.0, Color(0.7, 0.35, 0.2)],
	"linen_white": ["fabric", Color(1.08, 1.08, 1.07), 1.0, 0.0, 0.7, Color(0.85, 0.85, 0.85)],
	"linen_blue": ["fabric", Color(0.42, 0.52, 0.6), 1.0, 0.0, 0.7, Color(0.85, 0.85, 0.85)],
	"linen_green": ["fabric", Color(0.52, 0.58, 0.46), 1.0, 0.0, 0.7, Color(0.85, 0.85, 0.85)],
	"towel": ["fabric", Color(0.55, 0.66, 0.66), 1.0, 0.0, 1.5, Color(0.5, 0.6, 0.6)],
	"curtain": ["fabric", Color(1.1, 1.08, 1.03), 1.0, 0.0, 0.8, Color(0.85, 0.85, 0.82)],
	"lampshade": ["fabric", Color(1.12, 1.08, 0.98), 1.0, 0.0, 0.8, Color(0.85, 0.85, 0.82)],
	"lamp": ["paint", Color(1, 0.97, 0.9), 0.5, 0.0, 0.0, Color(1, 1, 0.9)],
	"book_a": ["paint", Color(0.15, 0.27, 0.34), 0.8, 0.0, 0.0, Color(0.9, 0.9, 0.85)],
	"book_b": ["paint", Color(0.75, 0.68, 0.55), 0.8, 0.0, 0.0, Color(0.9, 0.9, 0.85)],
	"art_a": ["art_a", W, 1.0, 0.0, 0.0, Color(0.9, 0.9, 0.85)],
	"art_b": ["art_b", W, 1.0, 0.0, 0.0, Color(0.9, 0.9, 0.85)],
	"fruit_green": ["paint", Color(0.42, 0.56, 0.14), 0.45, 0.0, 0.0, Color(0.9, 0.9, 0.7)],
	"fruit_orange": ["paint", Color(0.9, 0.42, 0.06), 0.6, 0.0, 0.3, Color(0.95, 0.6, 0.2)],
}

const LEAF_TINTS := {"leaves": Color(0.8, 0.84, 0.76), "gum": Color(0.82, 0.84, 0.8), "treeline": Color(0.8, 0.84, 0.82), "grass": Color(0.76, 0.85, 0.7), "leaves_in": Color(1.0, 1.04, 0.92)}

## Small indoor things are lit from the nearest light probe, which can sit inside a wall. This much of their own colour
## stands in for the room light they miss, and for the light that filters through a tree from leaf to leaf.
const ROOM_FILL := {"fitting": 0.2, "leaves_in": 0.3, "gum": 0.12, "leaves": 0.06}

## How the cut face of a material is drawn (house_cap.gdshader); the rest are flat.
const CAPS := {"brick": 1, "soil": 2, "concrete": 3, "mortar": 3, "brick_sill": 3, "stone": 3, "sand": 3, "polystyrene": 4, "glasswool": 5, "pine": 6, "walnut": 6}
## Things buried in another solid are lifted off the cut plane so they show, in metres.
const LIFTS := {"steel_bar": 0.004, "pipe_hot": 0.006, "pipe_cold": 0.006, "pvc": 0.005, "cable": 0.006, "cable_box": 0.004,
	"galvanised": 0.004, "black_plastic": 0.004, "dark_gap": 0.002, "brick_sill": 0.002, "paver": 0.003, "vapour_film": 0.002, "waterproofing": 0.002, "wall_wrap": 0.002}

static var _cache := {}


## The material for a part's material name. One shared copy per name, so the cut reaches every part at once.
static func material(name: String) -> Material:
	if _cache.has(name):
		return _cache[name]
	var out: Material
	match name:
		"glass", "glass_obscure":
			var g := ShaderMaterial.new()
			g.shader = GLASS_SHADER
			g.set_shader_parameter("tint", Color(0.86, 0.93, 0.92, 0.10) if name == "glass" else Color(0.9, 0.94, 0.94, 0.72))
			g.set_shader_parameter("rough", 0.02 if name == "glass" else 0.45)
			out = g
		"leaves", "leaves_in", "gum", "treeline", "grass":
			var l := ShaderMaterial.new()
			l.shader = LEAF_SHADER
			l.set_shader_parameter("albedo_tex", load("%s%s_diff.png" % [TEX, name.trim_suffix("_in")]))
			l.set_shader_parameter("fill", ROOM_FILL.get(name, 0.0))
			l.set_shader_parameter("tint", LEAF_TINTS[name])
			out = l
		_:
			if not TABLE.has(name):
				push_error("see-through house: no material called " + name)
				return null
			var r: Array = TABLE[name]
			var m := ShaderMaterial.new()
			m.shader = HOUSE_SHADER
			for slot: Array in [["albedo_tex", "diff"], ["normal_tex", "nor"], ["orm_tex", "orm"]]:
				m.set_shader_parameter(slot[0], load("%s%s_%s.jpg" % [TEX, r[0], slot[1]]))
			m.set_shader_parameter("tile_m", SIZES[r[0]])
			m.set_shader_parameter("tint", r[1])
			m.set_shader_parameter("roughness_mul", r[2])
			m.set_shader_parameter("metallic_add", r[3])
			m.set_shader_parameter("normal_depth", r[4])
			m.set_shader_parameter("glow", 6.0 if name == "lamp" else ROOM_FILL.get(name, 0.0))
			out = m
	out.resource_name = name
	_cache[name] = out
	return out


## How the cut face of a material is drawn: [colour, look (house_cap.gdshader), how far it is lifted off the cut].
static func cap(name: String) -> Array:
	return [(TABLE[name][5] if TABLE.has(name) else Color(0.7, 0.8, 0.8)).srgb_to_linear(), CAPS.get(name, 0), LIFTS.get(name, 0.0)]


## Light from the open sky on parts that are normally shut away, for a house that is cut, stripped or pulled apart. The
## baked light only knows the finished house. 0 when the house is whole.
static func open_up(amount: float) -> void:
	for m: Material in _cache.values():
		(m as ShaderMaterial).set_shader_parameter("open_fill", amount)


## Cuts every material on one plane (normal, distance along it), or stops cutting (normal zero). The whole house draws with
## the plain shader; only a cut house pays for the cutting one.
static func cut(normal: Vector3, distance: float) -> void:
	for m: Material in _cache.values():
		var sm := m as ShaderMaterial
		if sm.shader == HOUSE_SHADER or sm.shader == CUT_SHADER:
			var want := HOUSE_SHADER if normal == Vector3.ZERO else CUT_SHADER
			if sm.shader != want:
				sm.shader = want
		sm.set_shader_parameter("cut_plane", Vector4(normal.x, normal.y, normal.z, distance))
