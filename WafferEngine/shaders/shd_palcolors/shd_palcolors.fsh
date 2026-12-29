#define Transparent vec4(0, 0, 0, 0)
#define Tolerance 0.005
//If you feel like your colors should be matching but aren't, increase this number a bit.

varying vec2 v_vTexcoord;
varying vec4 v_vColour;

uniform vec4 u_Uvs;
uniform sampler2D u_palTexture;
uniform vec2 u_pixelSize;

vec4 findAltColor(vec4 inCol, vec2 corner) {
	// If transparent discard
    if (inCol.a == 0.)
		return Transparent;
    
	// Check for the pixel
    for(float i = corner.y; i < u_Uvs.w; i+=u_pixelSize.y ) {
		if (distance(texture2D(u_palTexture, vec2(corner.x,i)), inCol) < Tolerance)
			return vec4(1, 1, 1, inCol.a); // draw white if found
	}
	
    return Transparent;
}

void main() {
	vec4 col = texture2D( gm_BaseTexture, v_vTexcoord);
	
	DoAlphaTest( col );
	
	col = findAltColor(col, u_Uvs.xy);
	
	gl_FragColor = (v_vColour * col);
	
	if (gl_FragColor.a < Tolerance)
		discard;
}
