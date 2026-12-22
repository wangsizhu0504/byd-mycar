#version 300 es
layout(location=0) in vec4 posSize;
layout(location=1) in vec4 turnData;
layout(location=2) in vec3 meta;
uniform mat4 vp,lid;
uniform vec3 eye;
uniform float focal;
uniform vec4 lights;
uniform vec2 flash;
uniform bool hanDmiRearLampTest;
out vec3 color;
out float gain;
flat out int kind;

void main(){
    float side=meta.y;
    float amber=side<0.?flash.x:flash.y;
    kind=int(meta.x+.5);
    // Han testing: retain the marker bar red. The independently anchored rear turn
    // points below are the only additional amber bloom, gated by the existing flash phase.
    if(hanDmiRearLampTest&&kind==2)amber=0.;
    vec3 anchor=mix(posSize.xyz,turnData.xyz,amber*turnData.w);
    if(meta.z>.5)anchor=(lid*vec4(anchor,1.)).xyz;
    if(kind==3){
        color=vec3(1.,.12,.055);
        gain=lights.w;
    }else if(kind==4){
        color=vec3(1.,.43,.009);
        gain=.94*amber;
    }else if(kind<2){
        color=mix(vec3(.55,.78,1.),vec3(1.,.34,.006),amber);
        gain=kind==0?lights.x:mix(lights.y*.34,.92,amber);
    }else{
        color=mix(vec3(.92,.05,.056),vec3(1.,.44,.01),amber);
        gain=(turnData.w>.5&&amber>.5)?.72:lights.z*.43;
    }
    vec3 v=normalize(eye-anchor);
    vec3 dir=normalize(vec3(kind>=2?-1.:1.,.035,anchor.z*.45));
    gain*=smoothstep(0.,.7,dot(dir,v));
    gl_Position=vp*vec4(anchor+v*.032,1.);
    gl_PointSize=clamp(posSize.w*focal/gl_Position.w,2.,170.);
}
