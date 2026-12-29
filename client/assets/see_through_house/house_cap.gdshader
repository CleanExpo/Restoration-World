shader_type spatial;
// The cut faces of the see-through house, painted the way an architect draws a section: one colour for each material
// (the vertex colour), with brick courses, soil and grain drawn from where the point is. UV.x picks the look:
// 0 flat, 1 brick courses with mortar joints, 2 topsoil over clay, 3 grain.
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
		float joint = n.y > 0.6 ? 0.0 : smoothstep(0.878, 0.89, fract(course));
		c = mix(c * (0.8 + 0.3 * hash(vec2(floor(course), 3.0)) + 0.25 * (g - 0.5)), vec3(0.42, 0.39, 0.34), joint);
	} else if (kind == 2) {
		float depth = -0.24 - world_pos.y + (g - 0.5) * 0.16;
		c = mix(vec3(0.07, 0.045, 0.03), c, smoothstep(0.14, 0.36, depth)) * (0.55 + 0.9 * g);
	} else if (kind == 3) {
		c *= 0.82 + 0.36 * g;
	}
	ALBEDO = c;
	if (!FRONT_FACING) {
		NORMAL = -NORMAL;
	}
	ROUGHNESS = 1.0;
	SPECULAR = 0.1;
	// A drawn section keeps its colours in shade.
	EMISSION = c * 0.12;
}
