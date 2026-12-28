// Arcade monitor: glowing scanlines and a slot mask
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
    vec2 px = 1.0 / TextureSize;
    vec2 t = vTexCoord * TextureSize;
    float y = fract(t.y) - 0.5;
    vec2 uv = vec2(vTexCoord.x, (floor(t.y) + 0.5) * px.y);
    vec3 c = texture2D(Texture, uv).rgb * 0.6
           + (texture2D(Texture, uv - vec2(px.x * 0.6, 0.0)).rgb + texture2D(Texture, uv + vec2(px.x * 0.6, 0.0)).rgb) * 0.2;
    vec3 g = (texture2D(Texture, vTexCoord + px * vec2(-1.5, -1.5)).rgb + texture2D(Texture, vTexCoord + px * vec2(1.5, -1.5)).rgb
            + texture2D(Texture, vTexCoord + px * vec2(-1.5, 1.5)).rgb + texture2D(Texture, vTexCoord + px * vec2(1.5, 1.5)).rgb) * 0.25;
    c *= c;
    float lum = max(c.r, max(c.g, c.b));
    c *= exp2(-y * y * mix(14.0, 5.0, lum));
    c += g * g * 0.22;
    vec2 p = floor(gl_FragCoord.xy);
    float col = floor(p.x / 3.0);
    float sub = mod(p.x, 3.0);
    vec3 m = sub < 0.5 ? vec3(1.35, 0.75, 0.75) : sub < 1.5 ? vec3(0.75, 1.35, 0.75) : vec3(0.75, 0.75, 1.35);
    m *= mod(p.y + mod(col, 2.0) * 2.0, 4.0) < 0.5 ? 0.65 : 1.05;
    gl_FragColor = vec4(sqrt(c * m * 1.45), 1.0);
}
#endif
