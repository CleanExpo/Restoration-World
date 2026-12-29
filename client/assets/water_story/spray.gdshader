shader_type spatial;
// Water leaving the split in the hose: each streak flies its own short path, hits the cupboard and starts again. Worked out
// from the time alone, so the story can be wound back. ILLUSTRATIVE.
render_mode blend_premul_alpha, cull_disabled, depth_draw_never, shadows_disabled;
#include "water_story.gdshaderinc"

uniform float flow = 1.0;
uniform float trace = 0.0;
// The inside of the sink cupboard, which stops the drops.
uniform vec3 low = vec3(9.57, 0.12, 0.27);
uniform vec3 high = vec3(10.43, 0.86, 0.82);

varying vec3 world;
varying float fade;

void vertex() {
	vec4 r = INSTANCE_CUSTOM;
	float life = 0.42;
	float t = fract(TIME / life + r.w) * life;
	vec3 start = (MODEL_MATRIX * vec4(0.0, 0.0, 0.0, 1.0)).xyz;
	// A flat fan out of the split, mostly forwards and to one side.
	vec3 go = vec3((r.x - 0.35) * 3.4, (r.y - 0.45) * 2.6, 1.3 + r.z * 1.6);
	vec3 p = start + go * t + vec3(0.0, -4.9 * t * t, 0.0);
	vec3 v = go + vec3(0.0, -9.8 * t, 0.0);
	bool hit = any(lessThan(p, low)) || any(greaterThan(p, high));
	vec3 side = normalize(cross(v, p - CAMERA_POSITION_WORLD));
	float size = hit ? 0.0 : mix(0.0012, 0.0032, r.z);
	vec3 q = p + side * VERTEX.x * size * 2.0 + normalize(v) * VERTEX.y * (0.012 + 0.010 * length(v)) * (hit ? 0.0 : 1.0);
	world = q;
	fade = step(r.w, flow);
	VERTEX = (inverse(MODEL_MATRIX) * vec4(q, 1.0)).xyz;
}

void fragment() {
	if (cut_away(world) || fade < 0.5) {
		discard;
	}
	float across = 1.0 - abs(UV.x * 2.0 - 1.0);
	float ends = smoothstep(0.0, 0.3, UV.y) * smoothstep(1.0, 0.7, UV.y);
	NORMAL = normalize(vec3(UV.x * 2.0 - 1.0, 0.0, 0.6));
	ALBEDO = mix(vec3(0.6, 0.66, 0.7), vec3(0.05, 0.42, 0.95), trace);
	EMISSION = vec3(0.10, 0.12, 0.13);
	ROUGHNESS = 0.08;
	ALPHA = across * ends * 0.55;
	PREMUL_ALPHA_FACTOR = ALPHA;
}
