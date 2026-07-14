shader_type canvas_item;

void fragment() {
    vec2 uv = UV;

    float dist = distance(uv, vec2(0.5, 0.5));

    if (dist > 0.5) {
        discard;
    }

    // Gradiente da bola clicada
    float green = smoothstep(0.15, 0.5, dist);

    vec3 light_color = vec3(0.92, 1.0, 0.85);   // branco esverdeado
    vec3 dark_color = vec3(0.55, 0.95, 0.35);   // verde claro

    vec3 color = mix(light_color, dark_color, green * 0.55);


    // Reflexo de luz no topo
    float shine = distance(uv, vec2(0.5, 0.35));

    float shine_strength = 1.0 - smoothstep(0.0, 0.18, shine);

    vec3 shine_color = vec3(1.0, 1.0, 0.95);

    color = mix(color, shine_color, shine_strength * 0.55);


    COLOR = vec4(color, 1.0);
}