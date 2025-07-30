shader_type canvas_item;

uniform vec4 base_color : source_color = vec4(1.0, 0.0, 0.0, 0.5);
uniform vec4 stripe_color : source_color = vec4(1.0, 1.0, 1.0, 0.5);
uniform float effect_strength : hint_range(0.0, 1.0) = 0.0;
uniform float time : hint_range(0.0, 5.0) = 0.0;

uniform float stripe_frequency : hint_range(1.0, 100.0) = 50.0;
uniform float stripe_speed : hint_range(0.0, 10.0) = 5.0;
uniform float stripe_sharpness : hint_range(0.0, 20.0) = 8.0;

void fragment() {
    vec4 tex_color = texture(TEXTURE, UV);
    float pulse = sin(time * 3.14159) * 0.5 + 0.5;

    float diagonal_uv = UV.x + UV.y;
    float wave = sin(diagonal_uv * stripe_frequency - time * stripe_speed);
    float stripe = smoothstep(0.5 - 0.5 / stripe_sharpness, 0.5 + 0.5 / stripe_sharpness, (wave + 1.0) * 0.5);

    vec4 base_overlay   = base_color * pulse * effect_strength * 1.2;
    vec4 stripe_overlay = stripe_color * stripe * pulse * effect_strength * 0.3;
    vec4 final_overlay  = base_overlay + stripe_overlay;

    final_overlay.a *= tex_color.a;
    COLOR = mix(tex_color, final_overlay, final_overlay.a);
}
