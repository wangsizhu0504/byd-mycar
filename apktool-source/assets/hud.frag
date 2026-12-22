#version 300 es
precision mediump float;
in vec2 uv;
uniform sampler2D ink;
uniform float opacity;
out vec4 pixel;
void main(){pixel=opacity<0.?vec4(.009,.021,.047,.58):texture(ink,uv)*opacity;}
