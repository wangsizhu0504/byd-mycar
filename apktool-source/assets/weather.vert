#version 300 es
layout(location=0) in vec4 data;
layout(location=1) in vec2 param;
layout(location=2) in vec4 fan;
uniform mat4 vp;
uniform float sizePx;
uniform float light,time;
uniform vec2 ratio;
uniform vec3 lamp;
uniform bool snow;
out vec3 tone;
out float fade,blur;
mat2 rotate2(float angle){
    float c=cos(angle),s=sin(angle);
    return mat2(c,s,-s,c);
}
void main(){
    float x=max(0.,data.x-lamp.x);
    vec2 q=vec2(data.y-lamp.y+.174*x,abs(data.z)-lamp.z-.058*x)/vec2(.16+.185*x,.13+.21*x);
    float lit=light*exp(-dot(q,q))*smoothstep(.01,.2,x)*(1.-smoothstep(.9,4.,x));
    if(snow){
        gl_Position=vp*vec4(data.xyz,1.);
        float depth=gl_Position.w;
        float diameter=sizePx*data.w/max(1.,depth);
        blur=1.-smoothstep(1.,6.,depth);
        gl_PointSize=clamp(diameter*(1.+blur+.48*lit),1.,.048/ratio.y);
        fade=smoothstep(.45,2.6,depth)*smoothstep(0.,1.65,diameter)
            *(1.-.58*blur)*(1.-.55*smoothstep(10.,19.,depth));
        fade=min(1.,fade*(.94+lit));
        tone=vec3(.94,.976,1.)+vec3(.12,.164,.2)*lit;
    }else{
        vec3 p=fan.xyz;
        float seed=fract(param.y);
        if(param.y<1.){
            float phase=seed*21.+time*2.45;
            p.xy=rotate2(1.15*sin(phase*1.36))*p.xy;
            p.yz=rotate2(.6*sin(phase)+.25)*p.yz;
        }else p.yz=rotate2((seed-.5)*.3)*p.yz;
        p.xz=rotate2(param.x)*p.xz;
        gl_Position=vp*vec4(data.xyz+p*data.w,1.);
        float depth=gl_Position.w;
        gl_PointSize=1.;
        tone=mix(vec3(.93,.46,.06),vec3(1.,.90,.48),seed)*fan.w;
        if(param.y<2.)tone+=vec3(.6,.82,1.)*lit;
        float soft=1.-smoothstep(.06,.44,length(fan.xz));
        float focus=mix(soft,1.,smoothstep(2.5,4.7,depth));
        fade=param.y>=2.?1.:focus*smoothstep(1.6,3.8,depth)*(1.-.65*smoothstep(10.,16.,depth));
        blur=0.;
    }
}
