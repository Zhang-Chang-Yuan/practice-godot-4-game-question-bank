shader_type canvas_item;
// 屏幕受击暗角：血越少，四周越红
//
// intensity 由脚本控制（0 = 完全不红，1 = 最红）

uniform float intensity : hint_range(0.0, 1.0) = 0.0;
uniform vec4 tint : source_color = vec4(0.75, 0.05, 0.08, 1.0);

void fragment() {
    // TODO V04-3：算出「离屏幕中心越远越红」的暗角
    //   vec2 c = UV - vec2(0.5);
    //   float d = length(c) * 1.6;                       // 0（中心）→ 约 1（边缘）
    //   float edge = smoothstep(0.35, 1.0, d);           // 只让边缘出现
    //   COLOR = vec4(tint.rgb, edge * intensity * 0.85);

    // 占位：全透明，所以一开始看不到任何红色
    COLOR = vec4(0.0);
}
