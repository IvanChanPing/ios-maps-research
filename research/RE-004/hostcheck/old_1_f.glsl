#version 300 es
            precision mediump float; in vec2 vUv; uniform sampler2D uTex; out vec4 color;
            void main(){ color = vec4(texture(uTex, vec2(vUv.x, 1.0 - vUv.y)).rgb, 1.0); }
