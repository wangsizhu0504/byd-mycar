#version 300 es
precision highp float;
out vec4 pixel;
#define GLASS_FROST
uniform float cover;
in vec4 frostLocal;
#ifdef GLASS_FROST
in vec2 uv;
uniform int frostRole;
#endif

float grains(vec2 p) {
    vec3 h=fract(vec3(p.xyx)*vec3(.1031,.1030,.0973));
    h+=dot(h,h.yzx+33.33);
    return fract((h.x+h.y)*h.z);
}
float snowPatch(vec2 p){
    vec2 u=fract(p);
    u=u*u*(3.-2.*u);
    vec2 a=floor(p);
    return mix(mix(grains(a),grains(a+vec2(1,0)),u.x),
               mix(grains(a+vec2(0,1)),grains(a+vec2(1)),u.x),u.y);
}
vec3 frost(vec3 col,vec3 n,vec3 pos){
    // Use rest-pose coordinates: paint and glass patterns must move with the part.
    vec2 p=frostLocal.xz+frostLocal.y*vec2(.34,.17);
#ifdef GLASS_FROST
    if(frostRole==0)return col;
    // The adapter normalizes each real pane: y = 0 at the wipers, 1 at the roof.
    // Front: the soft outer limit is 15% even after a full minute, rear is thinner.
    float ridge=snowPatch(p*10.)*.7+snowPatch(p*27.)*.3;
    float d,band,alpha;
    if(frostRole==3){
        vec2 rim=min(uv,1.-uv);
        d=min(rim.x,rim.y);
        band=(.009+.032*ridge)*cover;
        alpha=.46;
    }else{
        float side=smoothstep(.08,.47,abs(uv.x-.5));
        d=uv.y;
        band=(.046+.047*side+.045*ridge)*cover;
        alpha=(.48+.35*side)*smoothstep(.12,.50,ridge+.32*side);
        if(frostRole==2){band*=.57;alpha*=.73;}
    }
    float mask=(1.-smoothstep(band-.016,band+.012,d))*alpha*cover;
#else
    float slope=smoothstep(.48,.91,abs(frostLocal.w));
    float height=smoothstep(.59,.89,frostLocal.y);
    if(slope*height<=0.)return col;
    float ridge=snowPatch(p*5.3)*.72+snowPatch(p*17.)*.28;
    // Keep contours and soft highlights. The noise textures the layer, not holes in the roof.
    float mask=slope*height*cover*(.60+.24*ridge);
#endif
    float speck=snowPatch(p*92.);
    vec3 crystal=vec3(.84,.90,.985)*(.86+.105*ridge+.06*speck);
    return mix(col,crystal,mask);
}


      in vec3 eye,normalW,world;
      uniform float night, amber, cut;
      void main(){
        if(world.y>cut) discard;
        vec3 n=normalize(normalW), e=normalize(eye);
        vec3 r=reflect(-e,n);
        float edge=pow(1.-abs(dot(n,e)),3.);
        float facing=max(dot(r,normalize(vec3(-.464,.21,.884))),0.);
        float warm=amber*facing*facing*(1.-night*.54);
        float horizon=r.y+.15*r.x-.04*r.z;
        float sweep=smoothstep(1.005,1.415,world.y);
        float side=smoothstep(.64,.74,abs(world.z))*(1.-smoothstep(.4,.85,abs(n.y)));
        float skyEdge=mix(horizon,.55*sweep+.46*r.y+.16*r.x,side);
        float skyline=smoothstep(.39,.44,skyEdge);
        float light=(.072+.19*sweep+.18*edge)*(.26+.74*skyline);
        float strip=exp(-abs(horizon-.72)*6.)*.097;
        strip+=side*skyline*(.09+.22*edge)*exp(-abs(r.x+.55)*2.1);
        float glare=.24*pow(facing,9.)+.18*pow(max(dot(r,normalize(vec3(.73,.56,-.39))),0.),22.);
        vec3 sky=mix(vec3(.68,.80,.94),vec3(.61,.66,.90),night);
        sky=mix(sky,vec3(1.,.78,.63),warm);
        vec3 tint=vec3(.021,.028,.046)+sky*(light+strip+glare)*mix(1.,.86,night);
        
        float front=smoothstep(.25,.8,world.x)*(1.-smoothstep(.64,.78,abs(world.z)));
        
        if(night>.5){
          tint=mix(tint,vec3(dot(tint,vec3(.21,.72,.07))),.70)*.71;
        }
        if(cover>0.)tint=frost(tint,n,world); pixel=vec4(tint,night>.5?.81-.11*front:.958-.053*front);
      }