#version 300 es
layout(location=0) in vec3 position;
layout(location=1) in vec3 normal;
layout(location=2) in vec2 coord;
uniform mat4 vp,part;
uniform vec3 camera,offset;
out vec3 eye,world,normalW;
out vec2 uv;
out vec4 frostLocal;
void main(){
    world=vec3(position.z,position.y,-position.x)+offset;
    normalW=vec3(normal.z,normal.y,-normal.x);
    frostLocal=vec4(world,normalW.y);
    world=(part*vec4(world,1.)).xyz;
    normalW=mat3(part)*normalW;
    eye=camera-world;
    uv=coord;
    gl_Position=vp*vec4(world,1.);
}
