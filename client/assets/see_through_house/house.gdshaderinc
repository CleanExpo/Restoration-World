// The parts of the see-through house. Two shaders include this file: house.gdshader (the whole house) and
// house_cut.gdshader (CUT defined), which leaves out everything past the cut plane, in the shadow pass as well, so the sun
// reaches the rooms that the cut opens. The cut faces themselves are drawn by house_cap.gdshader.
uniform sampler2D albedo_tex : source_color, filter_linear_mipmap_anisotropic, repeat_enable;
uniform sampler2D normal_tex : hint_normal, filter_linear_mipmap_anisotropic, repeat_enable;
uniform sampler2D orm_tex : hint_default_white, filter_linear_mipmap_anisotropic, repeat_enable;
uniform vec4 tint : source_color = vec4(1.0);
// Real width and height one tile of the texture covers, in metres.
uniform vec2 tile_m = vec2(1.0);
uniform float normal_depth = 1.0;
uniform float roughness_mul = 1.0;
uniform float metallic_add = 0.0;
// xyz: the way the cut faces, w: how far along it.
uniform vec4 cut_plane = vec4(0.0);

varying vec3 world_pos;

void vertex() {
	world_pos = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
	UV = UV / tile_m;
}

void fragment() {
#ifdef CUT
	if (dot(cut_plane.xyz, world_pos) > cut_plane.w) {
		discard;
	}
#endif
	vec3 orm = texture(orm_tex, UV).rgb;
	ALBEDO = texture(albedo_tex, UV).rgb * tint.rgb;
	AO = orm.r;
	ROUGHNESS = clamp(orm.g * roughness_mul, 0.02, 1.0);
	METALLIC = clamp(orm.b + metallic_add, 0.0, 1.0);
	NORMAL_MAP = texture(normal_tex, UV).rgb;
	NORMAL_MAP_DEPTH = normal_depth;
}
