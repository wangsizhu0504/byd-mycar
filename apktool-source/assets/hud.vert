#version 300 es
uniform vec4 rect;
out vec2 uv;
void main(){
    uv=vec2(gl_VertexID&1,gl_VertexID>>1);
    gl_Position=vec4((rect.xy+uv*rect.zw)*vec2(2.,-2.)+vec2(-1.,1.),0.,1.);
}
