shader_type canvas_item;

uniform float progress = -1.0;
uniform float noiseForce = 0.2;
uniform sampler2D noiseTexture;
uniform float borderWidth = 0.06;
uniform float direction = 180.0;
uniform float time = 0.0;

vec3 fire_gradient(float t) {
    return mix(vec3(1.0, 0.5, 0.0), vec3(1.0, 0.0, 0.0), clamp(t, 0.0, 1.0));
}

vec2 degreesToPerpendicular() {
    return vec2(cos(radians(direction)), -sin(radians(direction)));
}

void fragment() {
    vec2 normUV = UV * 2.0 - 1.0;

	float wrappedTime = mod(time, 20.0);

    float n1 = texture(noiseTexture, UV * 0.4 + vec2(wrappedTime * 0.05)).r;
    float n2 = texture(noiseTexture, UV * 1.2 + vec2(0.0, wrappedTime * 0.03)).g;
    float noise_val = (n1 + n2 * 0.5) * noiseForce;

    float burnLine = dot(normUV, degreesToPerpendicular()) + normUV.y * 0.1 + noise_val;

    float edge_t = smoothstep(progress, progress + borderWidth, burnLine);

    vec3 color_out;
    float alpha_out;

    if (burnLine < progress) {
        color_out = vec3(0.0);
        alpha_out = 0.0;
    } else if (burnLine < progress + borderWidth) {
        vec3 fireColor = fire_gradient(1.0 - edge_t);
        color_out = mix(COLOR.rgb, fireColor, 1.0 - 0.4 * edge_t);
        alpha_out = mix(COLOR.a, 0.0, 1.0 - edge_t);
    } else {
        color_out = COLOR.rgb;
        alpha_out = COLOR.a;
    }

    COLOR.rgb = color_out;
    COLOR.a = alpha_out;
}
