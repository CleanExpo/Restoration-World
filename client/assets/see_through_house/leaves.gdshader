shader_type spatial;
// Leaf cards for the garden. Light is taken as if each leaf faced partly upward, so a bush shades as one soft mass
// instead of a stack of flat cards, and some light comes through from behind.
render_mode cull_disabled, depth_draw_opaque;

uniform sampler2D albedo_tex : source_color, filter_linear_mipmap_anisotropic, repeat_enable;
uniform vec4 tint : source_color = vec4(1.0);
// Room light on indoor plants (RWHouseMaterials.ROOM_FILL).
uniform float fill = 0.0;
uniform vec4 cut_plane = vec4(0.0);

varying vec3 world_pos;

void vertex() {
	world_pos = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
}

void fragment() {
	if (dot(cut_plane.xyz, cut_plane.xyz) > 0.5 && dot(cut_plane.xyz, world_pos) > cut_plane.w) {
		discard;
	}
	vec4 c = texture(albedo_tex, UV);
	ALBEDO = c.rgb * tint.rgb;
	EMISSION = ALBEDO * fill;
	ALPHA = c.a;
	ALPHA_SCISSOR_THRESHOLD = 0.4;
	ROUGHNESS = 0.7;
	SPECULAR = 0.25;
	vec3 up = normalize((VIEW_MATRIX * vec4(0.0, 1.0, 0.0, 0.0)).xyz);
	NORMAL = normalize(mix(NORMAL, up, 0.65));
	BACKLIGHT = vec3(0.18, 0.22, 0.08);
}
