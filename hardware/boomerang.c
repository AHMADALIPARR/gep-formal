/* SPDX-License-Identifier: AGPL-3.0-only */
/* Copyright (C) 2026 AHMADALIPARR */
#include <stdio.h>
#include <stdint.h>
#include <string.h>
static uint8_t gmul(uint8_t a,uint8_t b){uint8_t r=0;while(b){if(b&1)r^=a;a=(a<<1)^((a&0x80)?0x1b:0);b>>=1;}return r;}
static uint8_t gpow(uint8_t a,int e){uint8_t r=1;while(e){if(e&1)r=gmul(r,a);a=gmul(a,a);e>>=1;}return r;}
static uint8_t affine(uint8_t v,uint8_t c){uint8_t s=v;for(int i=1;i<5;i++)s^=(v<<i)|(v>>(8-i));return s^c;}
static int boomerang(const uint8_t s[256]){
 uint8_t si[256];for(int x=0;x<256;x++)si[s[x]]=x;
 int best=0;
 for(int a=1;a<256;a++)for(int b=1;b<256;b++){int cnt=0;
  for(int x=0;x<256;x++)if((si[s[x]^b]^si[s[x^a]^b])==a)cnt++;
  if(cnt>best)best=cnt;}
 return best;}
static void report(const char*name,const uint8_t s[256]){
 int seen[256]={0},bij=1;for(int x=0;x<256;x++){if(seen[s[x]])bij=0;seen[s[x]]=1;}
 printf("%-28s bijective=%d boomerang_uniformity=%d\n",name,bij,boomerang(s));}
int main(void){
 uint8_t S[256],t[256];
 for(int x=0;x<256;x++)S[x]=affine(x?gpow(x,254):0,0x63);
 report("AES S-box",S);
 for(int x=0;x<256;x++)t[x]=S[x^0xa5]^0xa5;report("S(x^A5)^A5",t);
 for(int x=0;x<256;x++)t[x]=affine(x?gpow(x,247):0,0x63);report("x^247+AESaffine",t);
 for(int x=0;x<256;x++)t[x]=affine(x?gpow(x,253):0,0x63);report("x^253+AESaffine",t);
 for(int x=0;x<256;x++)t[x]=affine(x?gpow(x,254):0,0xa5);report("inv+affine const A5",t);
 for(int x=0;x<256;x++){uint8_t v=x?gpow(x,254):0;t[x]=affine(gmul(0x53,v),0x63);}report("inv*0x53+affine",t);
 for(int x=0;x<256;x++){uint8_t v=(x^0xa5)?gpow(x^0xa5,254):0;t[x]=affine(v,0x63)^0x5a;}report("inv(x^A5)+affine^5A",t);
 return 0;}
