#version 300 es
precision highp float;
uniform highp sampler2D depthMap;
uniform vec2 ratio,extent;
uniform bool snow;
in vec3 tone;
in float fade,blur;
out vec4 pixel;
void main(){
    vec2 p=min(gl_FragCoord.xy*ratio*extent,extent-.5/vec2(textureSize(depthMap,0)));
    if(gl_FragCoord.z>texture(depthMap,p).r+.000012)discard;
    float alpha=fade;
    if(snow){
        float r=2.*length(gl_PointCoord-.5);
        float core=1.-smoothstep(.18,.92,r);
        alpha*=mix(core,exp(-r*r*3.),blur);
    }
    pixel=vec4(tone,alpha);
}
