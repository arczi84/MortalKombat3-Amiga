// Home console on a TV: the colour runs sideways, soft scanlines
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
const vec3 Y = vec3(0.299, 0.587, 0.114);
void main() {
    float px = 1.0 / TextureSize.x;
    vec2 uv = vTexCoord;
    vec3 c0 = texture2D(Texture, uv).rgb;
    vec3 l1 = texture2D(Texture, uv - vec2(px, 0.0)).rgb, r1 = texture2D(Texture, uv + vec2(px, 0.0)).rgb;
    vec3 l2 = texture2D(Texture, uv - vec2(px * 2.5, 0.0)).rgb, r2 = texture2D(Texture, uv + vec2(px * 2.5, 0.0)).rgb;
    vec3 l3 = texture2D(Texture, uv - vec2(px * 4.0, 0.0)).rgb;
    float y0 = dot(c0, Y);
    float ys = dot(l1 + r1, Y) * 0.5;
    float y = y0 + (y0 - ys) * 0.35;
    vec3 soft = c0 * 0.22 + (l1 + r1) * 0.18 + (l2 + r2) * 0.14 + l3 * 0.14;
    vec3 c = y + (soft - dot(soft, Y)) * 1.15;
    float d = fract(uv.y * TextureSize.y) - 0.5;
    c *= 1.08 - 0.75 * d * d;
    gl_FragColor = vec4(c, 1.0);
}
#endif
