// Soft light spreading out from the focused window's border, in the theme's
// first accent colour.
vec4 border(vec2 uv) {
  vec4 ring = umbriel_sample(uv);
  float d = max(umbriel_border_distance(uv), 0.0);
  float glow = 0.6 * exp(-d / 5.0) * (1.0 - smoothstep(12.0, 20.0, d));
  vec4 tint = umbriel_palette_count > 0 ? umbriel_palette_at(0.0) : vec4(0.0, 1.0, 0.25, 1.0);
  return ring + tint * glow * (1.0 - ring.a);
}
