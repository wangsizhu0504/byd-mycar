#version 300 es
precision highp float;
in vec2 uv;
out vec4 pixel;
uniform sampler2D shade;
uniform vec2 wheels[4];
uniform float sun;
float softBox(vec2 point,vec2 size,float radius,float blur){
    vec2 q=abs(point)-size+radius;
    float d=length(max(q,vec2(0.)))+min(max(q.x,q.y),0.)-radius;
    return 1.-smoothstep(-blur,blur,d);
}
void main(){
    vec2 p=(uv-.5)*vec2(10.,6.);
    float a=.17*softBox(p+vec2(.07,.06),vec2(2.52,1.04),.98,1.07)
      +.33*softBox(p,vec2(2.29,.81),.74,.53)
      +.27*softBox(p,vec2(2.09,.65),.55,.34);
    for(int i=0;i<4;++i){
        vec2 q=p-wheels[i];
        a+=.39*softBox(q,vec2(.24,.145),.14,.25)+.70*softBox(q,vec2(.12,.12),.085,.08);
    }
    a+=(1.-a)*texture(shade,vec2(uv.x,1.-uv.y)).r*sun;
    pixel=vec4(.008,.011,.034,min(.96,a));
}
