shader_type spatial;
// The thin sheet of water lying on a hard floor: a little darker, very shiny, with a rounded rim where it stops.
// ILLUSTRATIVE, see water_story.gdshaderinc.
render_mode blend_premul_alpha, cull_back, depth_draw_never, shadows_disabled;
#include "water_story.gdshaderinc"

// 1 while the hose is spraying, falling to 0 when the water is still.
uniform float stir = 0.0;
// 0 = all there, 1 = mopped up.
uniform float mopped = 0.0;
uniform float trace = 0.0;
// How many steps to look along the reflection for what is on the screen. 0 leaves it to the room's reflection probe.
uniform int look_steps = 44;
uniform sampler2D screen_tex : hint_screen_texture, repeat_disable, filter_linear;
uniform sampler2D depth_tex : hint_depth_texture, repeat_disable, filter_nearest;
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

// What the water mirrors, from the picture already on the screen: rgb the colour, a how sure it is.
vec4 mirrored(vec3 from, vec3 dir, mat4 proj, mat4 back) {
	float reach = 0.04;
	float last = 0.0;
	for (int i = 0; i < look_steps; i++) {
		float t = reach;
		vec3 q = from + dir * t;
		vec4 c = proj * vec4(q, 1.0);
		if (c.w <= 0.0) {
			break;
		}
		vec2 uv = c.xy / c.w * 0.5 + 0.5;
		if (uv.x < 0.0 || uv.x > 1.0 || uv.y < 0.0 || uv.y > 1.0) {
			break;
		}
		vec4 s = back * vec4(uv * 2.0 - 1.0, textureLod(depth_tex, uv, 0.0).r, 1.0);
		float behind = s.z / s.w - q.z;
		if (behind > 0.0) {
			if (behind < max(0.03, (t - last) * 1.15)) {
				// Close in on the place between the last two steps.
				float lo = last;
				float hi = t;
				for (int k = 0; k < 5; k++) {
					float mid = (lo + hi) * 0.5;
					vec3 m = from + dir * mid;
					vec4 mc = proj * vec4(m, 1.0);
					uv = mc.xy / mc.w * 0.5 + 0.5;
					vec4 ms = back * vec4(uv * 2.0 - 1.0, textureLod(depth_tex, uv, 0.0).r, 1.0);
					if (ms.z / ms.w - m.z > 0.0) {
						hi = mid;
					} else {
						lo = mid;
					}
				}
				vec3 end = from + dir * hi;
				vec4 es = back * vec4(uv * 2.0 - 1.0, textureLod(depth_tex, uv, 0.0).r, 1.0);
				if (abs(es.z / es.w - end.z) > 0.02 + 0.01 * hi) {
					// The ray only passed behind something: carry on.
					last = t;
					reach = reach * 1.12 + 0.01;
					continue;
				}
				vec2 rim = smoothstep(vec2(0.0), vec2(0.06), uv) * smoothstep(vec2(0.0), vec2(0.06), 1.0 - uv);
				return vec4(min(textureLod(screen_tex, uv, 0.0).rgb, vec3(8.0)), rim.x * rim.y);
			}
		}
		last = t;
		reach = reach * 1.12 + 0.01;
	}
	return vec4(0.0);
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
	vec2 tilt = rim + w * 0.02 * stir * near + (vec2(grain2(p * 5.0), grain2(p * 5.0 + 9.0)) - 0.5) * 0.006;
	NORMAL = normalize((VIEW_MATRIX * vec4(normalize(vec3(-tilt.x, 1.0, -tilt.y)), 0.0)).xyz);
	ALBEDO = trace_colour * trace * 0.8;
	ROUGHNESS = 0.03;
	vec4 seen = mirrored(VERTEX, reflect(-VIEW, NORMAL), PROJECTION_MATRIX, INV_PROJECTION_MATRIX);
	// Water sends back a fiftieth of the light straight on and nearly all of it at a glance.
	float mirror = 0.02 + 0.98 * pow(1.0 - clamp(dot(NORMAL, VIEW), 0.0, 1.0), 5.0);
	EMISSION = seen.rgb * seen.a * mirror * there;
	SPECULAR = 0.25 * (1.0 - seen.a);
	ALPHA = there * mix(0.36, 0.6, trace);
	PREMUL_ALPHA_FACTOR = there;
}
