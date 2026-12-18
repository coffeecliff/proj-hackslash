shader_type canvas_item;
// Filtro de tela retrô (etapas 4 e 5 do documento de visão): compressão de cor e dithering
// ordenado Bayer 4x4, calculados no pixel da resolução interna. Aplicado no
// SubViewportContainer, que já amplia a imagem com filtro nearest.

uniform float color_levels : hint_range(2.0, 256.0) = 32.0;
uniform float dither_strength : hint_range(0.0, 1.0) = 1.0;
uniform float effect_mix : hint_range(0.0, 1.0) = 1.0;

const float BAYER[16] = float[16](
	0.0, 8.0, 2.0, 10.0,
	12.0, 4.0, 14.0, 6.0,
	3.0, 11.0, 1.0, 9.0,
	15.0, 7.0, 13.0, 5.0
);

void fragment() {
	vec4 color = texture(TEXTURE, UV);
	ivec2 pixel = ivec2(floor(UV * vec2(textureSize(TEXTURE, 0))));
	float threshold = BAYER[(pixel.x % 4) + (pixel.y % 4) * 4] / 16.0 - 0.5;
	float steps = color_levels - 1.0;
	vec3 quantized = floor(color.rgb * steps + 0.5 + threshold * dither_strength) / steps;
	COLOR = vec4(mix(color.rgb, clamp(quantized, 0.0, 1.0), effect_mix), 1.0);
}
