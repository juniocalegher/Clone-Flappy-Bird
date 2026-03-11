shader_type canvas_item;
// Controle de velocidade e direcao do parallax
uniform vec2 scroll_speed = vec2(0.2, 0.0); 
void fragment() {
	vec2 uv = UV;
	 
	// adiciona o movimento parallax com base no tempo
	uv -= scroll_speed * TIME;
	
	// aplica a textura com as coordenadas UV ajustadas
	vec4 tex_color = texture(TEXTURE, fract(uv)); // "fract" mantem os valores de UV entre 0 e 1
	COLOR = tex_color;
	}