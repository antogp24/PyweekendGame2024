shader_type canvas_item;

uniform float pixel_factor: hint_range(0.0, 1.0) = 0.5;

void fragment() {
	vec2 pixel_number = vec2(textureSize(TEXTURE, 0)) * pixel_factor;
	vec2 pixelated_UV = round(UV * pixel_number) / pixel_number;
	COLOR = texture(TEXTURE, pixelated_UV);
}
