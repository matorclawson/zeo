import fs from 'node:fs'; import * as L from '/Volumes/AIPEMedia1/code/zeroemployeeorg/SA_Media/rigging/profrod-expression-heads-20260926-v1/../profrod-native-kit-20260926-v1/tools/lib.mjs';
const O=process.argv[2]; const A=L.readPng(fs.readFileSync(O+'/heads/figure-canonical.png'));
// face mask region in 1024 render: approved skin paths -> canonical: x=328+0.27832*u, y=40+0.27827*v ; scale 1024/1254
const res={};
for(const v of ['blink','determined','excited','happy-grin','laughing','puzzled','surprised','talking','worried']){const B=L.readPng(fs.readFileSync(`${O}/heads/figure-${v}.png`));
 let n=0,x0=1e9,y0=1e9,x1=-1,y1=-1; for(let y=0;y<1024;y++)for(let x=0;x<1024;x++){const i=(y*1024+x)*4;let d=0;for(let k=0;k<3;k++)d=Math.max(d,Math.abs(A.data[i+k]-B.data[i+k])); if(d>24){n++;x0=Math.min(x0,x);y0=Math.min(y0,y);x1=Math.max(x1,x);y1=Math.max(y1,y);}}
 res[v]={pixelsChanged:n,bbox1024:[x0,y0,x1,y1]};}
const s=1024/1254, fx=u=>(328+0.27832*u)*s, fy=v=>(40+0.27827*v)*s;
res.faceSkinBox1024=[fx(351),fy(472),fx(1683),fy(1736)].map(Math.round);
console.log(JSON.stringify(res,null,1)); const r=JSON.parse(fs.readFileSync(O+'/report.json'));r.changedVsCanonical=res;fs.writeFileSync(O+'/report.json',JSON.stringify(r,null,1));
await L.closeBrowser();
