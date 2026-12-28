// Scale2x: crisp pixels with the corners of slanted lines cut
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
bool same(vec3 a, vec3 b) { vec3 d = abs(a - b); return d.r + d.g + d.b < 0.06; }
void main() {
    vec2 px = 1.0 / TextureSize;
    vec2 t = vTexCoord * TextureSize;
    vec2 uv = (floor(t) + 0.5) * px;
    vec2 s = sign(fract(t) - 0.5);
    vec3 e = texture2D(Texture, uv).rgb;
    vec3 v = texture2D(Texture, uv + vec2(0.0, px.y * s.y)).rgb;
    vec3 h = texture2D(Texture, uv + vec2(px.x * s.x, 0.0)).rgb;
    vec3 vo = texture2D(Texture, uv - vec2(0.0, px.y * s.y)).rgb;
    vec3 ho = texture2D(Texture, uv - vec2(px.x * s.x, 0.0)).rgb;
    if (same(v, h) && !same(v, ho) && !same(h, vo)) {
        vec2 q = abs(fract(t) - 0.5);
        e = mix(e, h, clamp((q.x + q.y - 0.5) * OutputSize.y * px.y + 0.5, 0.0, 1.0));
    }
    gl_FragColor = vec4(e, 1.0);
}
#endif
