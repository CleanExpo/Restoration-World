shader_type spatial;
// Water that has soaked in: darkens a part from the bottom up (board, timber, insulation) or from the top down (floor,
// slab), starting when the water map says the water got there. ILLUSTRATIVE, see water_story.gdshaderinc.
render_mode unshaded, blend_premul_alpha, cull_disabled, depth_draw_never, shadows_disabled;
#include "water_story.gdshaderinc"

// How far the soak has climbed, and sunk, by the end of the story, in metres. Drawing sizes, not measurements.
uniform float climb = 0.3;
uniform float sink = 0.0;
uniform float darken = 0.4;
// How soft the edge is, and how much darker the tide line at the edge.
uniform float soft = 0.03;
uniform float tide = 0.0;
// Moves the part back to where it stands in the house, for a house that is pulled apart. Cut faces are already in place.
uniform bool in_place = false;
uniform float trace = 0.0;
uniform vec3 trace_colour : source_color = vec3(0.05, 0.42, 0.95);

varying vec3 at;
varying vec3 world;

void vertex() {
	world = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
	at = in_place ? world : VERTEX + vec3(0.0, 0.0, 10.0);
	VERTEX += NORMAL * 0.0004;
}

void fragment() {
	if (cut_away(world)) {
		discard;
	}
	float age = story - in_story(arrival(at));
	if (age <= 0.0) {
		discard;
	}
	vec2 along = vec2(at.x + at.z, at.y);
	float uneven = grain2(vec2(along.x * 2.6, 1.0)) * 0.6 + grain2(vec2(along.x * 7.0, 4.0)) * 0.28 + grain2(vec2(along.x * 40.0, at.y * 40.0)) * 0.12;
	// Soaking slows as it goes: it goes with the square root of the time.
	float gone = sqrt(clamp(age / 0.8, 0.0, 1.0));
	float up = climb * gone * (0.65 + 0.7 * uneven);
	float down = sink * gone * (0.75 + 0.5 * uneven);
	float edge = at.y >= 0.0 ? up - at.y : (sink > 0.0 ? down + at.y : up);
	float wet = smoothstep(-soft * 0.5, soft * 0.5, edge) * smoothstep(0.0, 0.03, age);
	// The outer edge is a guess, so it fades out in patches instead of stopping at a line.
	float sure = mix(0.30, 1.0, smoothstep(3.02, 2.2, arrival(at) + (grain2(at.xz * 3.0) - 0.5) * 0.7));
	wet *= mix(1.0, sure * mix(0.7, 1.0, grain2(at.xz * 6.0)), step(0.001, sink));
	float line = tide * wet * (1.0 - smoothstep(0.0, soft * 1.6, edge));
	if (wet < 0.004) {
		discard;
	}
	// The trace is paler where the water has only just arrived, so the way it came can be read.
	float here = smoothstep(0.0, 0.42, age);
	ALBEDO = mix(vec3(0.06, 0.52, 0.95), trace_colour, here) * wet * trace * mix(0.55, 0.75, uneven);
	ALPHA = clamp(wet * mix(darken * (0.8 + 0.4 * uneven) + line, mix(0.62, 0.86, here), trace), 0.0, 0.95);
}
