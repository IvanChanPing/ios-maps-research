#version 300 es
            out vec2 vUv;
            void main(){ vec2 q = vec2(float((gl_VertexID << 1) & 2), float(gl_VertexID & 2)); vUv = q;
              gl_Position = vec4(q * 2.0 - 1.0, 0.0, 1.0); }
