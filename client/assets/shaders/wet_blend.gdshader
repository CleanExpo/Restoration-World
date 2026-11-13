shader_type spatial;
// Demo slice item 3a (the Burst Hose: make it wet). The one shader of the three wet materials of the L2 claim house.
// It draws the zone's canonical texture set like its ORMMaterial3D twin (UVs are metres, so uv_scale = 1 / physical
// size; roughness multiplies the ORM green channel; AO is red; nothing is metallic) and, only inside the wet region,
// the wet look: the approved tint and roughness, standing water on the laundry tiles, a tide line at the top of the
// damp band on the wall. The claim site sizes the region per piece from the service's numbers (instance uniforms
// wet_radius and wet_height, RWClaimSite.wet_extent); the shader decides nothing. Audited by harness/material_audit.gd,
// which pins this file's sha256.

uniform sampler2D albedo_tex : source_color, filter_linear_mipmap_anisotropic, repeat_enable;
uniform sampler2D orm_tex : hint_default_white, filter_linear_mipmap_anisotropic, repeat_enable;
uniform sampler2D normal_tex : hint_normal, filter_linear_mipmap_anisotropic, repeat_enable;
uniform float uv_scale = 1.0;
uniform vec4 wet_tint : source_color = vec4(1.0);
uniform float wet_roughness = 1.0;
// 0: a disc on the floor round source_xz (where the water came from); 1: a band on the wall from the floor up.
uniform int region = 0;
uniform vec2 source_xz = vec2(0.0);
// Half-width of the soft, uneven edge of the wet region, in metres.
uniform float edge_m = 0.05;
uniform bool standing_water = false;
uniform float water_roughness = 0.04;
uniform vec4 tide_tint : source_color = vec4(1.0);
// Width of the wet front (tide line on a wall, ring on a floor), in metres; 0 draws none.
uniform float tide_m = 0.0;

instance uniform float wet_radius = 0.0;
instance uniform float wet_height = 0.0;

varying vec3 world_pos;

void vertex() {
	world_pos = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
}

// No sin(): a sin hash of a large argument differs between two calls for the same cell on the GPU, which drew a step in
// the tide line at a noise cell edge (item 4 frames, x 5.125 m on the lounge wall).
float hash(vec2 p) {
	vec3 p3 = fract(vec3(p.xyx) * 0.1031);
	p3 += dot(p3, p3.yzx + 33.33);
	return fract((p3.x + p3.y) * p3.z);
}

// Value noise in 0..1, so the edge of the wet region wanders by up to edge_m either way and keeps its area.
float noise(vec2 p) {
	vec2 i = floor(p);
	vec2 f = fract(p);
	vec2 u = f * f * (3.0 - 2.0 * f);
	return mix(mix(hash(i), hash(i + vec2(1.0, 0.0)), u.x), mix(hash(i + vec2(0.0, 1.0)), hash(i + vec2(1.0, 1.0)), u.x), u.y);
}

void fragment() {
	vec2 uv = UV * uv_scale;
	vec3 albedo = texture(albedo_tex, uv).rgb;
	vec3 orm = texture(orm_tex, uv).rgb;
	vec3 nmap = texture(normal_tex, uv).rgb;
	// Signed distance into the wet region, in metres: above 0 is inside.
	vec2 along = region == 0 ? world_pos.xz : vec2(world_pos.x + world_pos.z, world_pos.y);
	float wobble = (noise(along * 2.5) - 0.5) * 2.0 * edge_m;
	float size = region == 0 ? wet_radius : wet_height;
	float d = region == 0 ? wet_radius - distance(world_pos.xz, source_xz) : wet_height - world_pos.y;
	d += wobble;
	float wet = size > 0.0 ? smoothstep(-edge_m, edge_m, d) : 0.0;
	vec3 col = mix(albedo, albedo * wet_tint.rgb, wet);
	float rough = orm.g * mix(1.0, wet_roughness, wet);
	if (standing_water) {
		// A thin film over the tiles: near-mirror gloss and a slow ripple in the normal.
		float t = TIME;
		vec2 r = vec2(sin(world_pos.x * 7.0 + t * 1.1) + sin(world_pos.z * 5.3 - t * 0.9),
			cos(world_pos.z * 6.1 + t * 1.3) + cos(world_pos.x * 4.7 - t * 0.7)) * 0.1;
		nmap = mix(nmap, vec3(0.5 + r.x, 0.5 + r.y, 1.0), wet * 0.85);
		rough = mix(rough, water_roughness, wet);
		SPECULAR = mix(0.5, 1.0, wet);
	}
	// The wet front: a tide line at the top of the wall band, a darker ring at the edge of the patch on a floor.
	if (tide_m > 0.0 && size > 0.0) {
		float line = 1.0 - smoothstep(0.0, tide_m, abs(d - tide_m * 0.5));
		col = mix(col, albedo * tide_tint.rgb, line);
	}
	ALBEDO = col;
	ROUGHNESS = rough;
	AO = orm.r;
	METALLIC = 0.0;
	NORMAL_MAP = nmap;
}
