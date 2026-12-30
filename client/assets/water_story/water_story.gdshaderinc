// Shared by the water story's shaders: when the water reaches a place, and what the cut leaves out.
// The map is tools/water_story/make_hose_map.py: r is when water arrives (1 = the tap is turned off), g how deep it settles.
// ILLUSTRATIVE: the map and every rate here are chosen to look right. Nothing here is a reading.
uniform sampler2D water_map : filter_linear, repeat_disable, hint_default_black;
// Where the story is, 0 to 1 (RWWaterStory.set_time).
uniform float story = 0.0;
// The water map's clock at this point of the story.
uniform float clock = 0.0;
uniform vec4 cut_plane = vec4(0.0);
const vec2 HOUSE = vec2(12.0, 10.0);
// The story reaches the tap going off here, and the water has settled here (RWWaterStory.TAP_OFF and SETTLED).
const float TAP_OFF = 0.40;
const float SETTLED = 0.56;

float arrival(vec3 p) {
	return texture(water_map, p.xz / HOUSE).r;
}

// The map's clock as a point of the story; places the water never reaches come out past 1.
float in_story(float a) {
	return a < 1.0 ? a * TAP_OFF : (a < 3.0 ? mix(TAP_OFF, SETTLED, (a - 1.0) * 0.5) : 2.0 + a);
}

float hash2(vec2 p) {
	vec3 q = fract(vec3(p.xyx) * 0.1031);
	q += dot(q, q.yzx + 33.33);
	return fract((q.x + q.y) * q.z);
}

float grain2(vec2 p) {
	vec2 i = floor(p);
	vec2 f = fract(p);
	f = f * f * (3.0 - 2.0 * f);
	return mix(mix(hash2(i), hash2(i + vec2(1, 0)), f.x), mix(hash2(i + vec2(0, 1)), hash2(i + vec2(1, 1)), f.x), f.y);
}

bool cut_away(vec3 world) {
	return dot(cut_plane.xyz, cut_plane.xyz) > 0.5 && dot(cut_plane.xyz, world) > cut_plane.w + 0.004;
}
