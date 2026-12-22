#version 300 es
layout(location=0) in vec3 xyz;
layout(location=1) in vec3 base;
uniform mat4 vp;
out vec3 world,origin;
void main(){
    world=xyz;
    origin=base;
    gl_Position=vp*vec4(xyz,1.);
}
