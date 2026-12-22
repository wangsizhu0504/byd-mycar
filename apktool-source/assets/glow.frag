#version 300 es
precision highp float;
in vec3 color;
in float gain;
flat in int kind;
out vec4 pixel;
void main(){
    vec2 q=gl_PointCoord*2.-1.;
    q.y*=kind==0?1.6:1.22;
    float r=dot(q,q);
    float strength=.65*exp(-24.*r)+.35*exp(-5.*r);
    if(kind==0)strength+=.23*exp(-7.*q.x*q.x-430.*q.y*q.y);
    if(kind==2)strength+=.5*exp(-12.*q.x*q.x-290.*q.y*q.y);
    pixel=vec4(color,gain*strength);
}
