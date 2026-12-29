shader_type spatial;
// Window glass, cut on the same plane as the house.
render_mode cull_back, depth_draw_never, shadows_disabled;

uniform vec4 tint : source_color = vec4(0.86, 0.93, 0.92, 0.10);
uniform float rough = 0.02;
uniform vec4 cut_plane = vec4(0.0);

varying vec3 world_pos;

void vertex() {
	world_pos = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
}

void fragment() {
	if (dot(cut_plane.xyz, cut_plane.xyz) > 0.5 && dot(cut_plane.xyz, world_pos) > cut_plane.w) {
		discard;
	}
	float edge = pow(1.0 - clamp(dot(NORMAL, VIEW), 0.0, 1.0), 5.0);
	ALBEDO = tint.rgb;
	ALPHA = mix(tint.a, 1.0, edge * 0.8);
	ROUGHNESS = rough;
	SPECULAR = 0.6;
}
