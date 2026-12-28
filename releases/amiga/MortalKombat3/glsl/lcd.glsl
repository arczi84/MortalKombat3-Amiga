// Handheld LCD: every pixel is a cell of red, green and blue strips
// Mortal Kombat 3 Amiga, GL screen. Single-pass shader in RetroArch's .glsl layout.
#if defined(VERTEX)
attribute vec4 VertexCoord;
attribute vec4 TexCoord;
varying vec2 vTexCoord;
uniform mat4 MVPMatrix;
void main() {
    gl_Position = MVPMatrix * VertexCoord;
    vTexCoord = TexCoord.xy;
}
#elif defined(FRAGMENT)
precision highp float;
uniform sampler2D Texture;
uniform vec2 TextureSize;
uniform vec2 OutputSize;
varying vec2 vTexCoord;
void main() {
    vec2 t = vTexCoord * TextureSize;
    vec2 f = fract(t);
    vec3 c = texture2D(Texture, (floor(t) + 0.5) / TextureSize).rgb;
    vec3 w = clamp(1.6 - abs(f.x - vec3(0.17, 0.5, 0.83)) * 2.6, 0.55, 1.6);
    vec2 e = smoothstep(0.0, 0.16, f) * smoothstep(0.0, 0.16, 1.0 - f);
    gl_FragColor = vec4(c * w * mix(0.55, 1.0, e.x * e.y) * 1.08, 1.0);
}
#endif
