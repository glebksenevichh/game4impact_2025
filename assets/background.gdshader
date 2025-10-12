shader_type spatial;
render_mode unshaded, depth_test_disabled, cull_back;

uniform sampler2D background_texture : source_color;

void fragment() {
    ALBEDO = texture(background_texture, UV).rgb;
    ALPHA = 1.0;
}