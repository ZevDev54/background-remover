shader_type canvas_item;
render_mode blend_mix;
uniform sampler2D gradient;


uniform vec4 setColor: source_color;

uniform vec4 fullTransparentColor : source_color;
uniform bool hiliteFullTransparent = false;

uniform vec4 fullOpaqueColor : source_color;
uniform bool hiliteFullOpaque = false;

uniform bool bypass = false;

void fragment() {
	vec4 ogCol = COLOR;
	
	//vec4 texCol = texture(TEXTURE, UV);
	float grayValue = (COLOR.r + COLOR.g + COLOR.b)/3.0;

	vec2 new_uv = vec2(grayValue);
	vec4 gradient_color = texture(gradient, new_uv);


	COLOR = vec4(setColor.rgb,gradient_color.a);

	if(hiliteFullTransparent && COLOR.a == 0.0){
		COLOR = fullTransparentColor;
	}
	else if(hiliteFullOpaque && COLOR.a == 1.0){
		COLOR = fullOpaqueColor;
	}
	
	if(bypass){
		COLOR = ogCol;
	}

	//COLOR = texture(gradient, );
}




//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
