// Sharp picture with stronger colours and contrast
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
vec3 sharp(vec2 uv) {
    vec2 k = OutputSize / TextureSize;
    vec2 t = uv * TextureSize;
    vec2 d = fract(t) - 0.5;
    vec2 r = 0.5 - 0.5 / k;
    return texture2D(Texture, (floor(t) + (d - clamp(d, -r, r)) * k + 0.5) / TextureSize).rgb;
}
void main() {
    vec3 c = sharp(vTexCoord);
    float y = dot(c, vec3(0.299, 0.587, 0.114));
    c = clamp(y + (c - y) * 1.4, 0.0, 1.0);
    c = mix(c, c * c * (3.0 - 2.0 * c), 0.45);
    gl_FragColor = vec4(c, 1.0);
}
#endif
