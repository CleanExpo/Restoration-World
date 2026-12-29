shader_type spatial;
// Every solid part of the see-through house. Draws a real-scale texture set and lets the game cut the house open:
// anything on the far side of the cut plane is not drawn, and where the plane passes through a solid its inside is
// painted in the flat colour of that material, the way an architect draws a section.
// The parts are closed solids, so a back face seen through the cut is the cut face itself.
render_mode cull_disabled, depth_draw_opaque;

uniform sampler2D albedo_tex : source_color, filter_linear_mipmap_anisotropic, repeat_enable;
uniform sampler2D normal_tex : hint_normal, filter_linear_mipmap_anisotropic, repeat_enable;
uniform sampler2D orm_tex : hint_default_white, filter_linear_mipmap_anisotropic, repeat_enable;
uniform vec4 tint : source_color = vec4(1.0);
// Real width and height one tile of the texture covers, in metres.
uniform vec2 tile_m = vec2(1.0);
uniform float normal_depth = 1.0;
uniform float roughness_mul = 1.0;
uniform float metallic_add = 0.0;
uniform vec4 cap_colour : source_color = vec4(0.5, 0.5, 0.5, 1.0);
// xyz: the way the cut faces, w: how far along it. Off when xyz is zero.
uniform vec4 cut_plane = vec4(0.0);

varying vec3 world_pos;

void vertex() {
	world_pos = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
	UV = UV / tile_m;
}

void fragment() {
	bool cutting = dot(cut_plane.xyz, cut_plane.xyz) > 0.5;
	if (cutting && dot(cut_plane.xyz, world_pos) > cut_plane.w) {
		discard;
	}
	vec3 orm = texture(orm_tex, UV).rgb;
	ALBEDO = texture(albedo_tex, UV).rgb * tint.rgb;
	AO = orm.r;
	ROUGHNESS = clamp(orm.g * roughness_mul, 0.02, 1.0);
	METALLIC = clamp(orm.b + metallic_add, 0.0, 1.0);
	NORMAL_MAP = texture(normal_tex, UV).rgb;
	NORMAL_MAP_DEPTH = normal_depth;
	if (cutting && !FRONT_FACING) {
		ALBEDO = cap_colour.rgb;
		AO = 1.0;
		ROUGHNESS = 1.0;
		METALLIC = 0.0;
		SPECULAR = 0.1;
		NORMAL_MAP_DEPTH = 0.0;
		NORMAL = normalize((VIEW_MATRIX * vec4(cut_plane.xyz, 0.0)).xyz);
	}
}
