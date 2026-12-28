// Four shades of green with a dot-matrix grid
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
    vec2 p = floor(t);
    vec2 f = fract(t);
    float y = dot(texture2D(Texture, (p + 0.5) / TextureSize).rgb, vec3(0.299, 0.587, 0.114));
    vec2 q = mod(p, 2.0);
    float dith = (q.x * 2.0 + q.y * 3.0 - 4.0 * q.x * q.y) * 0.25 - 0.375;
    float n = clamp(floor(pow(y, 0.9) * 3.7 + dith * 0.9 + 0.3), 0.0, 3.0);
    vec3 c = n < 0.5 ? vec3(0.06, 0.22, 0.06) : n < 1.5 ? vec3(0.19, 0.38, 0.19) : n < 2.5 ? vec3(0.55, 0.67, 0.06) : vec3(0.61, 0.74, 0.06);
    float e = step(0.14, f.x) * step(0.14, f.y);
    gl_FragColor = vec4(mix(c * 0.86 + 0.03, c, e), 1.0);
}
#endif
