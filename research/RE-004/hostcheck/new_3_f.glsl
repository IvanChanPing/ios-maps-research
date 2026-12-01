#version 300 es
            precision highp float; flat in vec4 vCol; in vec3 vBary; flat in vec2 vAlpha; out vec4 color;
            void main(){
              float p = vBary.x * vBary.y * vBary.z;
              if (p <= 0.0 || vCol.a <= 0.0) discard;
              float a = min(0.99, vAlpha.y * vCol.a * pow(p, vAlpha.x));
              color = vec4(vCol.rgb * a, a); }
