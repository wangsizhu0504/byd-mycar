#version 300 es
precision highp float;
uniform sampler2D scene;
uniform vec2 extent;
in vec2 uv;
out vec4 pixel;

const vec3 luma=vec3(.299,.587,.114);
void main(){
    vec2 texel=1./vec2(textureSize(scene,0));
    vec2 p=min(uv*extent,extent-.5*texel);
    vec3 c=texture(scene,p).rgb;
    pixel=vec4(c,1.);
    float l=dot(c,luma);
    float edge=max(abs(dFdx(l)),abs(dFdy(l)));
    if(edge<.035)return;
    // Smaller viewports share the full-size texture. Don't sample beyond the last written texel.
    if(any(greaterThan(p,extent-1.5*texel)))return;
    vec2 h=texel*.5;
    float nw=dot(textureLod(scene,p-h,0.).rgb,luma);
    float ne=dot(textureLod(scene,p+vec2(h.x,-h.y),0.).rgb,luma);
    float sw=dot(textureLod(scene,p+vec2(-h.x,h.y),0.).rgb,luma);
    float se=dot(textureLod(scene,p+h,0.).rgb,luma);
    vec2 along=vec2(nw+ne-sw-se,ne+se-nw-sw);
    along*=texel*.85/max(.045,max(abs(along.x),abs(along.y)));
    vec3 avg=.5*(textureLod(scene,p-along,0.).rgb+textureLod(scene,p+along,0.).rgb);
    float detail=abs(dot(avg-c,luma));
    float amount=mix(.65,.16,smoothstep(.16,.46,detail));
    // Retain fine chrome and grille contrast when resampling in either direction.
    float contrast=l-.25*(nw+ne+sw+se);
    float restore=clamp(contrast*.32,-.024,.024);
    pixel.rgb=mix(c,avg,amount*smoothstep(.035,.19,edge))+restore;
}
