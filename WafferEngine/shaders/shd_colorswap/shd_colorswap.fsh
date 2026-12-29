// Fragment Shader
precision mediump float;

varying vec2 v_vTexcoord;
varying vec4 v_vColour;

uniform vec3 u_color_black;
uniform vec3 u_color_other;
uniform float u_color_black_alpha;
uniform float u_color_other_alpha;

void main() {
    vec4 tex = texture2D(gm_BaseTexture, v_vTexcoord);

    // Ignore fully transparent pixels
    if (tex.a == 0.0) discard;

    float threshold = 0.05;
    float is_black = step(length(tex.rgb), threshold); // 1.0 if black

    vec3 color_out = mix(u_color_other, u_color_black, is_black);
    float alpha_out = mix(u_color_other_alpha, u_color_black_alpha, is_black);

    gl_FragColor = vec4(color_out, alpha_out) * v_vColour;
}