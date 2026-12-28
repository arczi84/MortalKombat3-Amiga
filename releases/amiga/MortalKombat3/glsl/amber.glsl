// Amber computer monitor with scanlines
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
    float y = dot(sharp(vTexCoord), vec3(0.299, 0.587, 0.114));
    float d = fract(vTexCoord.y * TextureSize.y) - 0.5;
    y = pow(y, 0.85) * (1.2 - 1.9 * d * d);
    gl_FragColor = vec4(vec3(1.0, 0.68, 0.12) * y + vec3(0.05, 0.02, 0.0) + max(y - 0.8, 0.0) * 0.8, 1.0);
}
#endif
