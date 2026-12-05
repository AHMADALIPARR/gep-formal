/* SPDX-License-Identifier: AGPL-3.0-only */
/* Copyright (C) 2026 AHMADALIPARR */
#include <stdio.h>
#include <stdint.h>
#include <string.h>
static uint8_t S[256],Si[256];
static uint8_t gmul(uint8_t a,uint8_t b){uint8_t r=0;while(b){if(b&1)r^=a;a=(a<<1)^((a&0x80)?0x1b:0);b>>=1;}return r;}
static uint8_t gpow(uint8_t a,int e){uint8_t r=1;while(e){if(e&1)r=gmul(r,a);a=gmul(a,a);e>>=1;}return r;}
static void init_sbox(void){for(int x=0;x<256;x++){uint8_t inv=x?gpow(x,254):0;uint8_t s=inv;for(int i=1;i<5;i++)s^=(inv<<i)|(inv>>(8-i));S[x]=s^0x63;Si[S[x]]=x;}}
static void aes(const uint8_t pt[16],const uint8_t key[16],uint8_t ct[16],uint8_t tweak){
 uint8_t rk[11][16];memcpy(rk[0],key,16);
 static const uint8_t rc[11]={0,1,2,4,8,16,32,64,128,0x1b,0x36};
 for(int r=1;r<=10;r++){uint8_t t[4]={S[rk[r-1][13]],S[rk[r-1][14]],S[rk[r-1][15]],S[rk[r-1][12]]};t[0]^=rc[r]^tweak;
  for(int i=0;i<4;i++)rk[r][i]=rk[r-1][i]^t[i];
  for(int i=4;i<16;i++)rk[r][i]=rk[r-1][i]^rk[r][i-4];}
 uint8_t st[16];for(int i=0;i<16;i++)st[i]=pt[i]^rk[0][i];
 for(int r=1;r<=10;r++){
  for(int i=0;i<16;i++)st[i]=S[st[i]];
  uint8_t sh[16];for(int c=0;c<4;c++)for(int row=0;row<4;row++)sh[c*4+row]=st[((c+row)%4)*4+row];
  memcpy(st,sh,16);
  if(r<10){uint8_t mc[16];for(int c=0;c<4;c++){uint8_t*a=st+c*4;
   mc[c*4+0]=gmul(2,a[0])^gmul(3,a[1])^a[2]^a[3];
   mc[c*4+1]=a[0]^gmul(2,a[1])^gmul(3,a[2])^a[3];
   mc[c*4+2]=a[0]^a[1]^gmul(2,a[2])^gmul(3,a[3]);
   mc[c*4+3]=gmul(3,a[0])^a[1]^a[2]^gmul(2,a[3]);}
   memcpy(st,mc,16);}
  for(int i=0;i<16;i++)st[i]^=rk[r][i];}
 memcpy(ct,st,16);}
static void metrics(const char*name,const uint8_t s[256]){
 int ddt=0;for(int a=1;a<256;a++){int cnt[256]={0};for(int x=0;x<256;x++)cnt[s[x]^s[x^a]]++;for(int y=0;y<256;y++)if(cnt[y]>ddt)ddt=cnt[y];}
 int lat=0;for(int a=1;a<256;a++)for(int b=1;b<256;b++){int sum=0;for(int x=0;x<256;x++){int p=__builtin_parity(a&x)^__builtin_parity(b&s[x]);sum+=p?-1:1;}if(sum<0)sum=-sum;if(sum>lat)lat=sum;}
 int deg=0;for(int b=1;b<256;b++){uint8_t tt[256];for(int x=0;x<256;x++)tt[x]=__builtin_parity(b&s[x]);
  for(int i=0;i<8;i++)for(int x=0;x<256;x++)if(x&(1<<i))tt[x]^=tt[x^(1<<i)];
  for(int x=0;x<256;x++)if(tt[x]){int w=__builtin_popcount(x);if(w>deg)deg=w;}}
 int fp=0,ofp=0;for(int x=0;x<256;x++){if(s[x]==x)fp++;if(s[x]==(x^0xff))ofp++;}
 printf("%s: DDTmax=%d LATmax=%d algdeg=%d fixed=%d opposite_fixed=%d\n",name,ddt,lat,deg,fp,ofp);}
int main(void){init_sbox();
 uint8_t pt[16],key[16],ct[16];for(int i=0;i<16;i++){pt[i]=i*0x11;key[i]=i;}
 aes(pt,key,ct,0);printf("AES std : ");for(int i=0;i<16;i++)printf("%02x",ct[i]);printf(" (KAT 69c4e0d86a7b0430d8cdb78070b4c55a)\n");
 aes(pt,key,ct,0xa5);printf("A5 tweak: ");for(int i=0;i<16;i++)printf("%02x",ct[i]);printf("\n");
 metrics("AES S-box      ",S);
 uint8_t t[256];for(int x=0;x<256;x++)t[x]=S[x^0xa5]^0xa5;metrics("S(x^A5)^A5     ",t);
 for(int x=0;x<256;x++)t[x]=x?gpow(x,253):0;metrics("x^253 raw      ",t);
 for(int x=0;x<256;x++){uint8_t v=x?gpow(x,247):0;uint8_t s=v;for(int i=1;i<5;i++)s^=(v<<i)|(v>>(8-i));t[x]=s^0x63;}
 metrics("x^247+affine   ",t);
 return 0;}
