shader_type canvas_item;
uniform float progress = -1.0;
uniform float noiseForce = 0.1;
uniform sampler2D noiseTexture;
uniform vec4 burnColor: source_color;
uniform float borderWidth;
uniform float direction = 180.0f;

vec2 degreesToPerpendicular(){
	return vec2(cos(radians((direction))), -sin(radians(direction)));
}
void fragment(){
    vec2 normUV = UV * 2.0 - 1.0;
    float noise_val = texture(noiseTexture, UV).r * noiseForce;
    float burnLine = dot(normUV, degreesToPerpendicular()) + noise_val;

    // Burn edge mask
    float edge = smoothstep(progress, progress + borderWidth, burnLine);

    // Blue only at the edge
    float blue_edge = smoothstep(progress, progress + borderWidth * 0.5, burnLine) - smoothstep(progress + borderWidth * 0.5, progress + borderWidth, burnLine);
    vec3 blue = vec3(0.2, 0.4, 1.0);

    vec3 color_out = COLOR.rgb;
    float alpha_out = COLOR.a;

    if (burnLine < progress) {
        // Fully burned: transparent
        color_out = burnColor.rgb;
        alpha_out = 0.0;
    } else if (burnLine < progress + borderWidth) {
        // At the edge: blend to burnColor and blue
        color_out = mix(COLOR.rgb, burnColor.rgb, 1.0 - edge);
        // color_out = mix(color_out, blue, blue_edge * clamp(noise_val * 5.0, 0.0, 1.0));
        alpha_out = COLOR.a;
    } else {
        // Unburned: show original
        color_out = COLOR.rgb;
        alpha_out = COLOR.a;
    }

    COLOR.rgb = color_out;
    COLOR.a = alpha_out;
}