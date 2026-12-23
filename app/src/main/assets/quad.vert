#version 300 es
uniform mat4 mvp;
out vec2 uv;
void main(){
    vec2 pos=vec2(gl_VertexID&1,gl_VertexID>>1);
    uv=vec2(pos.x,1.-pos.y);
    gl_Position=mvp*vec4(pos-.5,0.,1.);
}
