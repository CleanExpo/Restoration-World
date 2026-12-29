shader_type spatial;
// Leaf cards for the garden. Light is taken as if each leaf faced partly upward, so a bush shades as one soft mass
// instead of a stack of flat cards, and some light comes through from behind.
render_mode cull_disabled, depth_draw_opaque;

uniform sampler2D albedo_tex : source_color, filter_linear_mipmap_anisotropic, repeat_disable;
uniform vec4 tint : source_color = vec4(1.0);

void fragment() {
	vec4 c = texture(albedo_tex, UV);
	ALBEDO = c.rgb * tint.rgb;
	ALPHA = c.a;
	ALPHA_SCISSOR_THRESHOLD = 0.4;
	ROUGHNESS = 0.7;
	SPECULAR = 0.25;
	vec3 up = normalize((VIEW_MATRIX * vec4(0.0, 1.0, 0.0, 0.0)).xyz);
	NORMAL = normalize(mix(NORMAL, up, 0.65));
	BACKLIGHT = vec3(0.18, 0.22, 0.08);
}
