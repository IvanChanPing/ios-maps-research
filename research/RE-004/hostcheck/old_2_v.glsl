#version 300 es
            layout(location=0) in vec3 aPos; layout(location=1) in vec4 aCol;
            uniform mat4 uMvp; uniform vec2 uOff;
            out vec4 vCol; out vec3 vBary;
            void main(){
              gl_Position = uMvp * vec4(aPos.x + uOff.x, aPos.y + uOff.y, aPos.z, 1.0);
              int k = gl_VertexID % 3;
              vBary = vec3(k == 0 ? 1.0 : 0.0, k == 1 ? 1.0 : 0.0, k == 2 ? 1.0 : 0.0);
              vCol = aCol; }
