shader_type canvas_item;

uniform vec4 glow_color : source_color = vec4(0.42, 0.9, 0.15, 0.9);
uniform float blur_size = 8.0;

void fragment() {
    vec4 result = vec4(0.0);
    float total = 0.0;

    for (float x = -4.0; x <= 4.0; x++) {
        for (float y = -4.0; y <= 4.0; y++) {

            vec2 offset = vec2(x, y) * blur_size / 1000.0;

            result += texture(TEXTURE, UV + offset);
            total += 1.0;
        }
    }

    result /= total;

    COLOR = vec4(
        glow_color.rgb,
        result.a * glow_color.a
    );
}