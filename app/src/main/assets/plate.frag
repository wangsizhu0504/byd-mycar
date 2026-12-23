#version 300 es
precision mediump float;
in vec2 uv;
out vec4 pixel;
uniform sampler2D plate;
uniform vec3 tint;
void main(){
    pixel=texture(plate,uv);
    if(pixel.a<.45) discard;
    pixel.rgb*=tint;
}
