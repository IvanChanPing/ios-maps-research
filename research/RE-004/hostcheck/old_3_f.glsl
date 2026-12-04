#version 300 es
            precision highp float; in vec4 vCol; in vec3 vBary; uniform float uAlphaK; out vec4 color;
            void main(){
              float p = vBary.x * vBary.y * vBary.z;
              if (p <= 0.0 || vCol.a <= 0.0) discard;
              color = vec4(vCol.rgb, min(0.99, vCol.a * p * uAlphaK)); }
