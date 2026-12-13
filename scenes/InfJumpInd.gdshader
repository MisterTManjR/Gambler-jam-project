shader_type canvas_item;

void vertex() {
	// Called for every vertex the material is visible on.
}

void fragment() {
	vec2 uv = SCREEN_UV;
	float edge = max(
		abs(uv.x - 0.5) * 2.0,
		abs(uv.y - 0.5) * 2.0
	);
	float vignette = smoothstep(0.75,1.0,edge);
	COLOR = vec4(0.8,0,0.05,vignette*0.35);
}

//void light() {
//	// Called for every pixel for every light affecting the CanvasItem.
//	// Uncomment to replace the default light processing function with this one.
//}
