shader_type spatial;
render_mode unshaded,cull_disabled;

uniform float transparency_percent : hint_range(0.0, 1.0) = 0.5;

void fragment() {
	ALBEDO = COLOR.rgb;
	ALPHA = COLOR.a * (1.0 - transparency_percent );
}
