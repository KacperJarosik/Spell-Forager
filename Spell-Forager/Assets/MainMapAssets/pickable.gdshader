shader_type canvas_item;

uniform vec4 outline_color = vec4(1.0, 1.0, 1.0, 1.0);
uniform float outline_thickness = 1.0;

void fragment() {
    vec2 size = vec2(textureSize(TEXTURE, 0));
    vec2 pixel = vec2(1.0) / size;

    float alpha = texture(TEXTURE, UV).a;

    // Jeżeli piksel sam nie jest w pełni nieprzezroczysty — sprawdzamy, czy sąsiaduje z takimi
    if (alpha < 1.0) {
        bool found = false;
        for (int x = -1; x <= 1; x++) {
            for (int y = -1; y <= 1; y++) {
                vec2 offset = vec2(float(x), float(y)) * pixel * outline_thickness;
                float neighbor_alpha = texture(TEXTURE, UV + offset).a;

                // Obramowanie tylko dla sąsiadów z pełną nieprzezroczystością
                if (neighbor_alpha == 1.0) {
                    found = true;
                    break;
                }
            }
            if (found) break;
        }

        if (found) {
            COLOR = outline_color;
        } else {
            // Półprzezroczyste piksele zostają w tle
            COLOR = texture(TEXTURE, UV);
        }
    } else {
        // Pełne piksele po prostu są rysowane normalnie
        COLOR = texture(TEXTURE, UV);
    }
}
