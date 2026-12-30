shader_type spatial;
// The thin sheet of water lying on a hard floor: a little darker, very shiny, with a rounded rim where it stops.
// ILLUSTRATIVE, see water_story.gdshaderinc.
render_mode blend_premul_alpha, cull_back, depth_draw_never, shadows_disabled;
#include "water_story.gdshaderinc"

// 1 while the hose is spraying, falling to 0 when the water is still.
uniform float stir = 0.0;
// 0 = all there, 1 = mopped up.
uniform float mopped = 0.0;
// How rough falling drops make it.
uniform float ripple = 0.02;
// How much it darkens what it lies on.
uniform float dark = 0.40;
uniform float trace = 0.0;
// The room as the floor sees it: drawn by a second camera under the floor (water_story.gd). Without it, on a phone, the
// room's ready-made reflection is used.
uniform sampler2D mirror : repeat_disable, filter_linear, hint_default_black;
uniform float mirror_on = 0.0;
uniform vec3 trace_colour : source_color = vec3(0.05, 0.42, 0.95);

varying vec3 world;

void vertex() {
	world = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
}

// Metres in from the edge of the water: how far behind the front this place is, over how steeply the map climbs.
float inside(vec2 p) {
	vec3 q = vec3(p.x, 0.0, p.y);
	float a = arrival(q);
	vec2 slope = vec2(arrival(q + vec3(0.04, 0.0, 0.0)) - arrival(q - vec3(0.04, 0.0, 0.0)), arrival(q + vec3(0.0, 0.0, 0.04)) - arrival(q - vec3(0.0, 0.0, 0.04))) / 0.08;
	return (clock - a) / max(length(slope), 0.08) + (grain2(p * 14.0) - 0.5) * 0.03;
}

float height(vec2 p) {
	float d = inside(p);
	return d <= 0.0 ? 0.0 : 1.0 - exp(-d / 0.010);
}

void fragment() {
	if (cut_away(world)) {
		discard;
	}
	vec2 p = world.xz;
	float h = height(p);
	// Mopping leaves the floor from the edges in.
	float left = 1.0 - smoothstep(0.0, 1.0, mopped * 1.6 - grain2(p * 3.0) * 0.6);
	float there = smoothstep(0.02, 0.35, h) * left;
	if (there < 0.01) {
		discard;
	}
	const float STEP = 0.003;
	vec2 rim = vec2(height(p + vec2(STEP, 0.0)) - h, height(p + vec2(0.0, STEP)) - h) / STEP * 0.0028;
	float near = exp(-length(p - vec2(10.0, 0.8)) * 0.55);
	vec2 w = vec2(0.0);
	for (int i = 0; i < 4; i++) {
		float k = 9.0 * pow(1.9, float(i));
		float dir = float(i) * 2.1 + 0.6;
		w += vec2(cos(dir), sin(dir)) * cos(dot(p, vec2(cos(dir), sin(dir))) * k + TIME * (2.5 + float(i) * 1.7) + 5.0 * grain2(p * 2.0 + float(i))) / (1.0 + float(i));
	}
	vec2 tilt = rim + w * ripple * stir * near + (vec2(grain2(p * 5.0), grain2(p * 5.0 + 9.0)) - 0.5) * 0.006;
	NORMAL = normalize((VIEW_MATRIX * vec4(normalize(vec3(-tilt.x, 1.0, -tilt.y)), 0.0)).xyz);
	ALBEDO = trace_colour * trace * 0.8;
	ROUGHNESS = 0.03;
	// Four samples side by side: the mirror is a smaller picture, and one sample shows its steps.
	vec2 way = vec2(SCREEN_UV.x, 1.0 - SCREEN_UV.y) + tilt * vec2(0.12, 0.25);
	vec2 dot_size = 0.75 / vec2(textureSize(mirror, 0));
	vec3 seen = vec3(0.0);
	for (int i = 0; i < 4; i++) {
		seen += 0.25 * min(textureLod(mirror, way + dot_size * vec2(float(i & 1) * 2.0 - 1.0, float(i >> 1) * 2.0 - 1.0), 0.0).rgb, vec3(4.0));
	}
	// Water sends back a fiftieth of the light straight on and nearly all of it at a glance.
	float mirror_part = 0.02 + 0.98 * pow(1.0 - clamp(dot(NORMAL, VIEW), 0.0, 1.0), 5.0);
	EMISSION = seen * mirror_on * mirror_part * there;
	SPECULAR = mix(0.9, 0.0, mirror_on);
	ALPHA = there * mix(dark, 0.6, trace);
	PREMUL_ALPHA_FACTOR = there;
}
