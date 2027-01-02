shader_type canvas_item;
// 屏幕受击暗角：血越少，四周越红
//
// intensity 由脚本控制（0 = 完全不红，1 = 最红）

uniform float intensity : hint_range(0.0, 1.0) = 0.0;
uniform vec4 tint : source_color = vec4(0.75, 0.05, 0.08, 1.0);

void fragment() {
	vec2 c = UV - vec2(0.5);
	float d = length(c) * 1.6;
	float edge = smoothstep(0.35, 1.0, d);
	COLOR = vec4(tint.rgb, edge * intensity * 0.85);
}
