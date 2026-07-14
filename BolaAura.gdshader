shader_type canvas_item;

void fragment() {
    vec2 uv = UV;

    // distância do centro da aura
    float dist = distance(uv, vec2(0.5, 0.5));

    // controla o espalhamento e suavidade
    float alpha = 1.0 - smoothstep(0.15, 0.5, dist);

    // cor do brilho externo #6CE525
    vec3 glow_color = vec3(0.424, 0.898, 0.145);

    // transparência do brilho
    COLOR = vec4(glow_color, alpha * 0.35);
}