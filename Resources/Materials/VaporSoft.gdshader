
shader_type spatial;

render_mode blend_mix, cull_back,
    diffuse_lambert_wrap, specular_disabled;

uniform bool soft_edges_enabled = true;
uniform float edge_softness : hint_range(0.01, 1.0) = 0.8;
uniform float opacity_multiplier : hint_range(0.0, 2.0) = 1.0;

// Additional brightness independent of environmental lighting.
uniform float fill_light : hint_range(0.0, 1.0) = 0.25;

void fragment() {
    float facing = max(dot(normalize(NORMAL), VIEW), 0.0);
    float edge_fade = 1.0;

    if (soft_edges_enabled) {
        edge_fade = smoothstep(0.0, edge_softness, facing);
    }

    ALBEDO = COLOR.rgb;
    ALPHA = clamp(COLOR.a * edge_fade * opacity_multiplier, 0.0, 1.0);

    // Add subtle self-illumination to soften dark regions.
    EMISSION = COLOR.rgb * fill_light;

    ROUGHNESS = 1.0;
    SPECULAR = 0.0;
    METALLIC = 0.0;
}
