shader_type canvas_item;

uniform float death_time : hint_range(0.0, 5.0) = 0.0;
uniform float duration : hint_range(0.1, 5.0) = 1.5;
uniform float gravity_strength : hint_range(0.0, 1000.0) = 300.0;
uniform float dissolve_threshold : hint_range(0.0, 1.0) = 0.0;

float rand(vec2 co) {
	return fract(sin(dot(co.xy, vec2(12.9898, 78.233))) * 43758.5453);
}

void fragment() {
	vec4 tex_color = texture(TEXTURE, UV);
	if (tex_color.a < 0.1) {
		discard;
	}

	float random_value = rand(UV * 100.0);
	float progress = clamp(death_time / duration, 0.0, 1.0);

	if (random_value < progress) {
		discard; // Pixel "znika"
	}

	// Opadanie w dół, imitujące rozsypkę pikseli
	vec2 displaced_uv = UV;
	displaced_uv.y += progress * progress * (random_value) * gravity_strength / 500.0;

	vec4 displaced_color = texture(TEXTURE, displaced_uv);

	if (displaced_color.a < 0.1) {
		discard;
	}

	COLOR = displaced_color;
}
