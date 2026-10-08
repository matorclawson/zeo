import {createRequire} from 'module'; import fs from 'fs';
const sharp=createRequire('/Volumes/AIPEMedia1/code/zeroemployeeorg/ducktyper/package.json')('sharp');
const S='/Volumes/AIPEMedia1/code/zeroemployeeorg/SA_Media', X=S+'/tmp/expression-set/20260926150005/vectorized/';
const APP=S+'/rigging/native-cardboard-layers-20260910-v1/review-v1/parts/head.svg';
const K=4, AW=512, AH=451; // approved frame 2048x1804 at 1/4
const raw=async(buf,w,h)=>(await sharp(buf,{density:72}).resize(w,h,{fit:'fill'}).flatten({background:'#fff'}).raw().toBuffer());
const mask=(d,n)=>{const m=new Uint8Array(n);for(let i=0;i<n;i++){const r=d[3*i],g=d[3*i+1],b=d[3*i+2];
  // 1 = hair/outline (dark), 2 = skin, 0 = other
  m[i]= (r<120&&g<80)?1 : (r>200&&g>130&&g<200&&b<140)?2:0;}return m;};
const A=mask(await raw(fs.readFileSync(APP),AW,AH),AW*AH);
const XR=1024; // expression rendered 1024 for 2048 frame
const out={};
for(const e of ['determined','excited','happy-grin','laughing','puzzled','surprised','talking','worried']){
  const E=mask(await raw(fs.readFileSync(X+e+'.svg'),XR,XR),XR*XR);
  const score=(s,tx,ty)=>{let bad=0,tot=0; for(let y=0;y<AH;y++){const Y=y*K; if(Y>1450)break; for(let x=0;x<AW;x++){const a=A[y*AW+x]; // approved frame px -> expr frame
      const ex=((x*K-tx)/s)/2, ey=((Y-ty)/s)/2; const xi=ex|0, yi=ey|0; const b=(xi<0||yi<0||xi>=XR||yi>=XR)?0:E[yi*XR+xi];
      if(a===1||b===1){tot++; if(a!==b)bad++;}}} return bad/tot;};
  let best={s:1.4126,tx:-422.4,ty:-547.4}; best.v=score(best.s,best.tx,best.ty); const init=best.v;
  for(const [ds,dt] of [[0.02,24],[0.008,8],[0.003,3],[0.001,1]]) {let imp=true; while(imp){imp=false;
    for(const [a,b,c] of [[ds,0,0],[-ds,0,0],[0,dt,0],[0,-dt,0],[0,0,dt],[0,0,-dt]]){const v=score(best.s+a,best.tx+b,best.ty+c); if(v<best.v-1e-6){best={s:best.s+a,tx:best.tx+b,ty:best.ty+c,v};imp=true;}}}}
  out[e]={...best,init}; console.log(e, JSON.stringify(out[e]));
}
fs.writeFileSync(process.argv[2]+'/fit.json', JSON.stringify(out,null,1));
