#version 300 es
            precision highp float; in vec2 vUv; uniform sampler2D uMesh; uniform sampler2D uSplat; out vec4 color;
            vec3 toLin(vec3 c){ return mix(c / 12.92, pow((c + 0.055) / 1.055, vec3(2.4)), step(vec3(0.04045), c)); }
            vec3 toSrgb(vec3 l){ return mix(l * 12.92, 1.055 * pow(l, vec3(1.0 / 2.4)) - 0.055, step(vec3(0.0031308), l)); }
            void main(){
              vec4 m = texture(uMesh, vUv); vec4 s = texture(uSplat, vUv);
              float op = s.a;
              vec3 splat = op > 0.0 ? toLin(clamp(s.rgb / op, 0.0, 1.0)) * op : vec3(0.0);
              float outA = op + (1.0 - op) * m.a;
              if (outA <= 0.0) { color = vec4(0.0); return; }
              vec3 lin = splat + (1.0 - op) * m.a * toLin(m.rgb);
              color = vec4(toSrgb(lin / outA) * outA, outA); }
