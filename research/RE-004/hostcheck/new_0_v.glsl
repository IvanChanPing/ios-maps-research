#version 300 es
            layout(location=0) in vec3 aPos; layout(location=1) in vec2 aUv;
            uniform mat4 uMvp; uniform vec2 uOff;
            out vec2 vUv;
            void main(){
              gl_Position = uMvp * vec4(aPos.x + uOff.x, aPos.y + uOff.y, aPos.z, 1.0);
              vUv = aUv; }
