shader_type canvas_item;

void fragment() {
	vec2 uv = UV;
	
	uv.y += cos(uv.y * 50.0 + TIME * 3.0) * 0.005;
	
	COLOR = texture(TEXTURE, uv);
}