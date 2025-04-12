shader_type canvas_item;

uniform vec4 outline_color = vec4(1.0, 1.0, 1.0, 1.0);
uniform float outline_thickness = 1.0;

void fragment() {
    vec2 size = vec2(textureSize(TEXTURE, 0));
    vec2 pixel = vec2(1.0) / size;
    
    float alpha = texture(TEXTURE, UV).a;

    // Jeżeli piksel jest przezroczysty, szukamy sąsiadów z alfą
    if (alpha == 0.0) {
        bool found = false;
        for (int x = -1; x <= 1; x++) {
            for (int y = -1; y <= 1; y++) {
                vec2 offset = vec2(float(x), float(y)) * pixel * outline_thickness;
                if (texture(TEXTURE, UV + offset).a > 0.0) {
                    found = true;
                }
            }
        }

        if (found) {
            COLOR = outline_color;
        } else {
            discard;
        }
    } else {
        COLOR = texture(TEXTURE, UV);
    }
}
