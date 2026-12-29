shader_type spatial;
// The cut faces of the see-through house, painted the way an architect draws a section: one colour for each material
// (the vertex colour), with brick courses, soil and grain drawn from where the point is. UV.x picks the look:
// 0 flat, 1 brick courses with mortar joints, 2 topsoil over clay, 3 grain, 4 foam beads, 5 fibres, 6 timber rings.
render_mode cull_disabled;

varying vec3 world_pos;

float hash(vec2 p) {
	vec3 q = fract(vec3(p.xyx) * 0.1031);
	q += dot(q, q.yzx + 33.33);
	return fract((q.x + q.y) * q.z);
}

float grain(vec2 p) {
	vec2 i = floor(p);
	vec2 f = fract(p);
	f = f * f * (3.0 - 2.0 * f);
	return mix(mix(hash(i), hash(i + vec2(1, 0)), f.x), mix(hash(i + vec2(0, 1)), hash(i + vec2(1, 1)), f.x), f.y);
}

// Distance to the nearest of a scatter of points, one to a cell, and that cell's own number.
vec2 pebbles(vec2 p) {
	vec2 i = floor(p);
	vec2 best = vec2(9.0, 0.0);
	for (int x = -1; x <= 1; x++) {
		for (int y = -1; y <= 1; y++) {
			vec2 c = i + vec2(float(x), float(y));
			float d = length(p - c - vec2(hash(c), hash(c + 17.0)));
			if (d < best.x) {
				best = vec2(d, hash(c + 41.0));
			}
		}
	}
	return best;
}

void vertex() {
	world_pos = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
}

void fragment() {
	vec3 n = abs(normalize((INV_VIEW_MATRIX * vec4(NORMAL, 0.0)).xyz));
	vec2 p = n.y > 0.6 ? world_pos.xz : (n.x > 0.6 ? world_pos.zy : world_pos.xy);
	// Fine grain fades out where it would be smaller than a pixel.
	float fine = clamp(1.0 - length(fwidth(p)) * 120.0, 0.0, 1.0);
	float g = grain(p * 9.0) * 0.5 + grain(p * 31.0) * 0.3 + mix(0.5, grain(p * 160.0), fine) * 0.2;
	vec3 c = COLOR.rgb;
	int kind = int(UV.x + 0.5);
	if (kind == 1) {
		// Courses are 86 mm: a 76 mm brick and a 10 mm joint, counted from the underside of the brickwork.
		float course = (world_pos.y + 0.172) / 0.086;
		float joint = n.y > 0.6 ? 0.0 : smoothstep(0.872, 0.892, fract(course + (grain(p * 70.0) - 0.5) * 0.05));
		c = mix(c * (0.8 + 0.3 * hash(vec2(floor(course), 3.0)) + 0.7 * (g - 0.5)) * (1.0 - 0.45 * fine * step(0.86, grain(p * 210.0))), vec3(0.30, 0.275, 0.235) * (0.75 + 0.5 * g), joint);
	} else if (kind == 2) {
		float depth = -0.24 - world_pos.y + (g - 0.5) * 0.16;
		c = mix(vec3(0.07, 0.045, 0.03), c, smoothstep(0.14, 0.36, depth)) * (0.62 + 0.76 * (g * 0.6 + 0.4 * grain(p * 70.0)));
		// Scattered stones, more of them lower down, and fine roots near the top.
		vec2 stone = pebbles(p * 7.0);
		float is_stone = step(0.8, stone.y) * (1.0 - smoothstep(0.16, 0.2, stone.x + (grain(p * 40.0) - 0.5) * 0.08)) * smoothstep(0.1, 0.5, depth);
		c = mix(c, vec3(0.2, 0.175, 0.145) * (0.7 + 0.6 * grain(p * 50.0)), is_stone);
		float root = smoothstep(0.035, 0.0, abs(grain(vec2(p.x * 9.0, p.y * 2.5)) - 0.5)) * (1.0 - smoothstep(0.1, 0.45, depth));
		c = mix(c, vec3(0.16, 0.11, 0.07), root * 0.6);
	} else if (kind == 3) {
		c *= 0.82 + 0.36 * g;
	} else if (kind == 4) {
		vec2 bead = pebbles(p * 170.0);
		c *= mix(0.93, 0.80 + 0.2 * smoothstep(0.75, 0.25, bead.x) + 0.05 * bead.y, clamp(1.0 - length(fwidth(p)) * 170.0, 0.0, 1.0));
	} else if (kind == 5) {
		float fibre = grain(vec2(p.x * 14.0 + p.y * 40.0, p.y * 230.0)) * 0.5 + grain(vec2(p.x * 30.0 - p.y * 60.0, p.y * 320.0)) * 0.5;
		c *= 0.62 + 0.4 * mix(0.5, fibre, fine) + 0.4 * grain(p * 26.0);
	} else if (kind == 6) {
		vec2 stick = floor(p * 3.0);
		float ring = length(p - (stick + vec2(hash(stick), -0.4)) / 3.0) * 190.0 + grain(p * 22.0) * 2.0;
		c *= 0.86 + 0.12 * g + mix(0.06, 0.14 * smoothstep(-0.3, 0.9, sin(ring)), fine);
	}
	ALBEDO = c;
	if (!FRONT_FACING) {
		NORMAL = -NORMAL;
	}
	ROUGHNESS = 1.0;
	SPECULAR = 0.1;
	// A drawn section keeps its colours in shade.
	EMISSION = c * 0.05;
}
