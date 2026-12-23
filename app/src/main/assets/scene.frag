#version 300 es
precision highp float;
in vec2 uv;
uniform sampler2D panorama;
uniform mat3 basis;
uniform vec4 lens;
out vec4 pixel;
void main(){
    vec2 p=(uv*2.-1.-vec2(0.,lens.z))*lens.xy;
    vec3 dir=normalize(basis*vec3(p,-1.));
    float u=atan(dir.x,dir.z+.0000001)/6.283185307;
    float v=.5-.5*atan(5.*(dir.y+lens.w))/atan(5.);
    pixel=texture(panorama,vec2(u,v));
}
