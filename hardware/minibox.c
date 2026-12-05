/* SPDX-License-Identifier: AGPL-3.0-only */
/* Copyright (C) 2026 AHMADALIPARR */
#include <stdio.h>
#include <stdint.h>
#include <string.h>
static const uint8_t PRESENT[16]={0xC,0x5,0x6,0xB,0x9,0x0,0xA,0xD,0x3,0xE,0xF,0x8,0x4,0x7,0x1,0x2};
static const uint8_t GIFT[16]={0x1,0xA,0x4,0xC,0x6,0xF,0x3,0x9,0x2,0xD,0xB,0x7,0x5,0x0,0x8,0xE};
static uint8_t perm_bits(uint8_t x,const int p[8]){uint8_t y=0;for(int i=0;i<8;i++)if(x&(1<<i))y|=1<<p[i];return y;}
static void build(uint8_t s[256],const uint8_t s4[16],const int p[8],int rounds){
 for(int x=0;x<256;x++){uint8_t v=x;
  for(int r=0;r<rounds;r++){v=(s4[v>>4]<<4)|s4[v&15];if(r<rounds-1)v=perm_bits(v,p);}
  s[x]=v;}}
static void metrics(const char*name,const uint8_t s[256]){
 int seen[256]={0},bij=1;for(int x=0;x<256;x++){if(seen[s[x]])bij=0;seen[s[x]]=1;}
 int ddt=0;for(int a=1;a<256;a++){int c[256]={0};for(int x=0;x<256;x++)c[s[x]^s[x^a]]++;for(int y=0;y<256;y++)if(c[y]>ddt)ddt=c[y];}
 int lat=0;for(int a=1;a<256;a++)for(int b=1;b<256;b++){int sum=0;for(int x=0;x<256;x++)sum+=(__builtin_parity(a&x)^__builtin_parity(b&s[x]))?-1:1;if(sum<0)sum=-sum;if(sum>lat)lat=sum;}
 int deg=0;for(int b=1;b<256;b++){uint8_t tt[256];for(int x=0;x<256;x++)tt[x]=__builtin_parity(b&s[x]);
  for(int i=0;i<8;i++)for(int x=0;x<256;x++)if(x&(1<<i))tt[x]^=tt[x^(1<<i)];
  for(int x=0;x<256;x++)if(tt[x]&&__builtin_popcount(x)>deg)deg=__builtin_popcount(x);}
 uint8_t si[256];for(int x=0;x<256;x++)si[s[x]]=x;
 int boom=0;for(int a=1;a<256;a++)for(int b=1;b<256;b++){int cnt=0;
  for(int x=0;x<256;x++)if((si[s[x]^b]^si[s[x^a]^b])==a)cnt++;if(cnt>boom)boom=cnt;}
 int fp=0;for(int x=0;x<256;x++)if(s[x]==x)fp++;
 printf("%-34s bij=%d DDT=%d LAT=%d deg=%d boom=%d fixed=%d\n",name,bij,ddt,lat,deg,boom,fp);}
int main(void){
 uint8_t s[256];
 const int interleave[8]={0,4,1,5,2,6,3,7};
 const int reverse[8]={7,6,5,4,3,2,1,0};
 const int rotate[8]={1,2,3,4,5,6,7,0};
 build(s,PRESENT,interleave,2);metrics("PRESENT x2 interleave",s);
 build(s,PRESENT,interleave,3);metrics("PRESENT x3 interleave",s);
 build(s,PRESENT,reverse,2);metrics("PRESENT x2 reverse",s);
 build(s,PRESENT,rotate,3);metrics("PRESENT x3 rotate",s);
 build(s,GIFT,interleave,2);metrics("GIFT x2 interleave",s);
 build(s,GIFT,interleave,3);metrics("GIFT x3 interleave",s);
 build(s,GIFT,reverse,3);metrics("GIFT x3 reverse",s);
 return 0;}
