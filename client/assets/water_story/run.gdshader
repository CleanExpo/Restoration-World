shader_type spatial;
// Water running out under the cupboard doors and down the kickboard. ILLUSTRATIVE.
render_mode unshaded, blend_mix, cull_disabled, depth_draw_never, shadows_disabled;
#include "water_story.gdshaderinc"

uniform float flow = 0.0;
uniform float trace = 0.0;

varying vec3 world;

void vertex() {
	world = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
}

void fragment() {
	if (cut_away(world)) {
		discard;
	}
	float x = world.x * 34.0 + grain2(vec2(world.x * 9.0, world.y * 14.0)) * 1.6;
	float strand = grain2(vec2(x, 3.0 + world.y * 5.0 + TIME * 1.1));
	float a = smoothstep(1.0 - flow * 0.62, 1.15 - flow * 0.55, strand);
	float shine = smoothstep(0.5, 0.9, grain2(vec2(x * 2.0, world.y * 40.0 + TIME * 9.0)));
	ALBEDO = mix(vec3(0.34, 0.37, 0.39) + shine * 0.45, vec3(0.10, 0.50, 1.0), trace);
	ALPHA = a * mix(0.30, 0.6, shine);
}
