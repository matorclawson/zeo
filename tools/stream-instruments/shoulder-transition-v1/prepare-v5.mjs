// PROVES: Canonical sweater shoulder pixels supply a bounded transition mesh; assembled poses are not fitting targets.
// PAID-FAILURE: SOW80 improved layer order but preserved the unwanted capsule outline.
// proven-at: rodriveracom/ducktyper@fbc2086f55cc7efe76b067ad34861c4a75099f07
import {readFile,writeFile,mkdir,copyFile} from 'node:fs/promises';
import {createRequire} from 'node:module';
import {createHash} from 'node:crypto';
const [product,baseline,out]=process.argv.slice(2);
if(!out)throw Error('Usage: prepare-v5.mjs PRODUCT BASELINE NEW_OUTPUT');
const sharp=createRequire(product+'/package.json')('sharp'),sha=b=>createHash('sha256').update(b).digest('hex');
const bytes=await readFile(baseline+'/kit.json');
if(sha(bytes)!=='1ff258238032bf4d6bd98dd07dad172b59c0ef82eedc9c531076787199e6f962')throw Error('Wrong baseline');
const kit=JSON.parse(bytes),ref=await readFile(baseline+'/reference.png');
if(sha(ref)!=='dbdbf5bded643abfc58561d178b3fba60b737a4d5f5092995704a65c4d7820cc')throw Error('Wrong canonical source');
await mkdir(out);await copyFile(baseline+'/reference.png',out+'/reference.png');
const raw=await sharp(ref).ensureAlpha().raw().toBuffer(),mask=new Uint8Array(1254*1254);
for(let y=518;y<780;y++)for(let x=300;x<950;x++){const i=y*1254+x,j=i*4;mask[i]=raw[j]>90&&raw[j]>raw[j+1]*1.65&&raw[j]>raw[j+2]*1.8?1:0;}
const paint=Buffer.from(raw);
for(let y=0;y<1254;y++)for(let x=0;x<1254;x++){
 const i=y*1254+x,j=i*4;let keep=mask[i];
 if(!keep&&y>=518&&y<780&&x>300&&x<950&&Math.max(raw[j],raw[j+1],raw[j+2])<110){
  for(let dy=-9;dy<=9&&!keep;dy++)for(let dx=-9;dx<=9;dx++)if(dx*dx+dy*dy<=81&&mask[(y+dy)*1254+x+dx]){keep=1;break;}
 }
 const fadeX=x<627?Math.max(0,Math.min(1,(535-x)/20)):Math.max(0,Math.min(1,(x-719)/20)); const fadeY=Math.max(0,Math.min(1,(720-y)/30)); const side=x<627?-1:1, sx=side<0?490:764, depth=(x-sx)*side*.68+(y-581)*.733212; const distalFade=Math.max(0,Math.min(1,(103-depth)/22)); paint[j+3]=keep?Math.round(255*fadeX*fadeY*distalFade):0;
}
const shoulders={};
for(const side of ['r','l']){
 const sign=side==='r'?-1:1,pivot=kit.parts.find(p=>p.id==='sleeve-'+side).pivot;
 const dir=[sign*.68,.733212],normal=[-dir[1],dir[0]],depth=100;
 const sourcePivot=side==='r'?[490,581]:[764,581];
 function edges(pixels,t,center,d,n){let hit=[];for(let v=-90;v<=90;v+=.5){const x=Math.round(center[0]+n[0]*v),y=Math.round(center[1]+n[1]*v);if(x>=t.x&&x<t.x+t.width&&y>=t.y&&y<t.y+t.height&&pixels[((y-t.y)*t.width+x-t.x)*4+3]>200)hit.push(v);}if(!hit.length)throw Error('No cross section');return [hit[0]-1,hit.at(-1)+1].map(v=>[center[0]+n[0]*v,center[1]+n[1]*v]);}
 const opaque=Buffer.from(paint);for(let i=3;i<opaque.length;i+=4)opaque[i]=paint[i]>0?255:0; const center=sourcePivot.map((v,i)=>v+dir[i]*depth),srcEdges=edges(opaque,{x:0,y:0,width:1254,height:1254},center,dir,normal);
 const variants={};
 for(const family of ['relaxed','present']){
  const part=kit.parts.find(p=>p.id==='sleeve-'+side).variants[family],t=part.texture,b=await sharp(Buffer.from(t.data.split(',')[1],'base64')).ensureAlpha().raw().toBuffer();
  const angle=family==='present'?sign*20*Math.PI/180:0,c=Math.cos(angle),s=Math.sin(angle),d=[dir[0]*c-dir[1]*s,dir[0]*s+dir[1]*c],n=[-d[1],d[0]],ctr=pivot.map((v,i)=>v+d[i]*depth);
  let best=null;for(let z=80;z<=145;z++){const center=pivot.map((v,i)=>v+d[i]*z),cut=edges(b,t,center,d,n),width=Math.hypot(cut[1][0]-cut[0][0],cut[1][1]-cut[0][1]),error=Math.abs(width-105);if(!best||error<best.error)best={direction:d,center,cut,depth:z,width,error,targetWidth:105};}variants[family]=best;
 }
 const mirror=([x,y])=>side==='r'?[x,y]:[1254-x,y];
 // Boundary segments: A-B-C-D outer silhouette; D-E hidden weld; E-F armpit; F-G torso edge; G-H-I-A hidden chest boundary.
 const [D,E]=side==='r'?[srcEdges[1],srcEdges[0]]:[srcEdges[0],srcEdges[1]];
 const vertices=[[[535,525],0],[[480,539],.12],[[433,577],.48],[null,1],[null,1],[[480,640],.15],[[475,720],0],[[535,720],0],[[535,610],0],[[498,587],.2],[[510,669],0]].map(([p,w],i)=>({p:i===3?D:i===4?E:mirror(p),armWeight:w}));
 const torso=kit.parts.find(p=>p.id==='torso').texture,torsoRaw=await sharp(Buffer.from(torso.data.split(',')[1],'base64')).ensureAlpha().raw().toBuffer();const xs=[];for(let x=torso.x;x<torso.x+torso.width;x++)if(torsoRaw[((720-torso.y)*torso.width+x-torso.x)*4+3]>200)xs.push(x);vertices[6].bodyPoint=[side==='r'?xs[0]+4:xs.at(-1)-4,720];
 shoulders[side]={pivot,sourcePivot,sourceCut:srcEdges,variants,vertices,triangles:[[0,1,9],[1,2,9],[2,3,9],[3,4,9],[4,5,9],[5,10,9],[10,8,9],[8,0,9],[5,6,10],[6,7,10],[7,8,10]],boundaries:{outer:[0,1,2,3],hiddenCut:[3,4],armpit:[4,5,6],hiddenChest:[6,7,8,0]}};
}
const garment=await sharp(paint,{raw:{width:1254,height:1254,channels:4}}).png().toBuffer();await writeFile(out+'/canonical-shoulder-paint.png',garment,{flag:'wx'});
kit.shoulderStudy={schema:1,sourceSha256:sha(ref),paint:{data:'data:image/png;base64,'+garment.toString('base64'),width:1254,height:1254,x:0,y:0},shoulders,acceptance:{drawing:'PENDING_OPERATOR',reconstruction:'NOT_A_VISUAL_VERDICT',motion:'PENDING_OPERATOR',raisedArm:'UNCONSTRAINED_NO_APPROVED_TARGET'}};
await writeFile(out+'/kit.json',JSON.stringify(kit,null,2)+'\n',{flag:'wx'});
console.log(JSON.stringify({out,partsUnchanged:true,meshVertices:22,triangles:22}));
