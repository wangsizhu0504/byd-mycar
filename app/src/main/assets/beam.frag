#version 300 es
precision highp float;
out vec4 pixel;
in vec3 world,origin;
      uniform vec3 cameraPosition;
      uniform float headlights, high;
      uniform int samples;
      void main(){
        vec3 dir=normalize(world-cameraPosition);
        vec3 p=world-origin;
        vec3 edge=(sign(dir)*vec3(2.7,.61,1.02)+vec3(2.7,.61-origin.y,0.)-p)/(dir+vec3(1.e-7));
        float stepLen=min(edge.x,min(edge.y,edge.z))/float(samples);
        vec3 delta=dir*stepLen;
        p+=delta*.5;
        float glow=0.;
        for(int i=0;i<14;i++){
          if(i>=samples) break;
          float d=max(0.,p.x);
          vec2 path=vec2(p.y+mix(.174,.105,high)*d,p.z-.058*d*sign(origin.z));
          vec2 spread=vec2(.064,.078)+d*vec2(.054,.080);
          vec2 q=path/spread;
          float r=dot(q,q);
          float fog=(mix(1.50,2.7,smoothstep(.4,2.8,d))*exp(-r*1.45)+.13*exp(-r*.47))/(.158+d*.54);
          float weight=fog*smoothstep(0.,.093,d)*(1.-smoothstep(.94,mix(3.85,5.35,high),d))*smoothstep(0.,.155,p.y+origin.y);
          glow+=weight;
          p+=delta;
        }
        if(glow<.001) discard;
        float amount=(1.-exp(-glow*stepLen*1.04))*(1.-.68*pow(abs(dir.x),8.));
        pixel=vec4(vec3(.59,.79,1.)*amount,headlights*(.78+.18*high));
      }
