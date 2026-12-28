// Old black and white TV: noise, dark corners, a slow rolling band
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
uniform int FrameCount;
varying vec2 vTexCoord;
float noise(vec2 p) { return fract(sin(dot(p, vec2(12.9898, 78.233))) * 43758.5453); }
void main() {
    float t = mod(float(FrameCount), 500.0);
    vec2 uv = vTexCoord;
    vec2 k = uv - 0.5;
    float px = 1.0 / TextureSize.x;
    float y = dot(texture2D(Texture, uv).rgb * 0.5 + texture2D(Texture, uv - vec2(px, 0.0)).rgb * 0.25
                + texture2D(Texture, uv + vec2(px, 0.0)).rgb * 0.25, vec3(0.299, 0.587, 0.114));
    float d = fract(uv.y * TextureSize.y) - 0.5;
    y = y * (1.12 - 0.9 * d * d);
    y += (noise(floor(uv * TextureSize) + vec2(mod(t, 61.0), mod(t, 37.0))) - 0.5) * 0.10;
    y *= 1.0 + 0.10 * smoothstep(0.85, 1.0, 1.0 - abs(fract(uv.y + t * 0.004) - 0.5) * 2.0);
    y *= clamp(1.15 - dot(k, k) * 1.3, 0.0, 1.0);
    gl_FragColor = vec4(vec3(0.96, 1.0, 0.98) * y, 1.0);
}
#endif
