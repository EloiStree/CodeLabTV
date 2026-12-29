shader_type spatial;
render_mode unshaded, cut_alpha, cull_disabled;
# is unlit shader cut alpha transparent


uniform vec4 outline_color : source_color = vec4(1.0, 0.2, 0.1, 1.0);
uniform float outline_width_inner : hint_range(0.0, 0.2) = 0.05;
uniform float outline_width_outer : hint_range(0.0, 0.2) = 0.05;

void fragment() {
	vec2 uv = UV * 2.0 - 1.0;
	float distance_from_center = length(uv);
	float inner_radius = 1.0 - outline_width_inner;
	float outer_radius = 1.0 - outline_width_outer;

	if (distance_from_center < inner_radius || distance_from_center > outer_radius) {
		discard;
	}

	ALBEDO = outline_color.rgb;
	ALPHA = outline_color.a;
}

void light() {
	// Keep the border color independent of scene lighting.
	DIFFUSE_LIGHT = vec3(0.0);
	SPECULAR_LIGHT = vec3(0.0);
}
