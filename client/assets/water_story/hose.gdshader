shader_type spatial;
// A braided stainless flexible hose. UV.x goes round it, UV.y along it in metres.
render_mode cull_back;
#include "water_story.gdshaderinc"

// 1 = braided hose, 0 = plain chrome fitting.
uniform float braid = 1.0;
// A painted handle: rgb the colour, a how much of it.
uniform vec4 paint : source_color = vec4(0.0);

varying vec3 world;

void vertex() {
	world = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
}

void fragment() {
	if (cut_away(world)) {
		discard;
	}
	vec2 w = vec2(UV.x * 12.0 + UV.y * 260.0, UV.x * 12.0 - UV.y * 260.0);
	float over = sin(w.x * PI) * sin(w.y * PI);
	float far = clamp(1.0 - length(fwidth(w)) * 0.8, 0.0, 1.0);
	ALBEDO = vec3(0.62, 0.63, 0.64) * mix(0.8, 0.62 + 0.38 * over, far * braid);
	ALBEDO = mix(ALBEDO, paint.rgb, paint.a);
	METALLIC = 0.9 * (1.0 - paint.a);
	ROUGHNESS = mix(0.18, 0.36, braid);
	EMISSION = ALBEDO * 0.04;
}
