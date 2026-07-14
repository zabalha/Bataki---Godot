shader_type canvas_item;

void fragment() {
    vec2 uv = UV;

    float dist = distance(uv, vec2(0.5, 0.5));

    if (dist > 0.5) {
        discard;
    }

    // Gradiente principal da bola
    float green = smoothstep(0.15, 0.5, dist);

    vec3 light_green = vec3(0.424, 0.898, 0.145); // #6CE525
    vec3 dark_green = vec3(0.239, 0.722, 0.0);    // #3DB800

    vec3 color = mix(light_green, dark_green, green);


    // Pequeno reflexo de luz no topo
    float shine = distance(uv, vec2(0.5, 0.35));

    float shine_strength = 1.0 - smoothstep(0.0, 0.18, shine);

    vec3 shine_color = vec3(0.874, 1.0, 0.796); // #DFFFCB

    color = mix(color, shine_color, shine_strength * 0.45);


    COLOR = vec4(color, 1.0);
}
