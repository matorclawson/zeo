// PROVES: Native SVG preserves approved silhouette and covered waist throughout both motion cycles, with a pre-fix gap control.
// PAID-FAILURE: Interior trouser checks missed gaps on the outer contour; transparent RGB inflated vector fidelity errors.
// proven-at: rodriveracom/ducktyper@77c33d406d41c08457dfac52d5f1313bcc1b0781
import{readFile,writeFile}from'node:fs/promises';import{createRequire}from'node:module';import{pathToFileURL}from'node:url';
import{sceneSVG,state}from'../shoulder-transition-v1/player-v25.mjs';import{sceneSVG as oldSVG}from'../shoulder-transition-v1/player-v22.mjs';import{point}from'../open-pose-rig-v1/player-v3.mjs';
const[product,source,out]=process.argv.slice(2),require=createRequire(product+'/packages/cast-art-pipeline/package.json'),sharp=require('sharp'),kit=JSON.parse(await readFile(source+'/kit.json','utf8')),scale=1024/1254;
const{createNativeVectorPlayback}=await import(pathToFileURL(product+'/packages/rigging/src/native-vector.ts').href);
const raw=s=>sharp(Buffer.from(s)).ensureAlpha().raw().toBuffer();
function gaps(b,s){let n=0;for(const x of [474,475,476,777,778,779]){const q=point(s.byId.pelvis.matrix,[x,810]).map(v=>Math.round(v*scale)),end=point(s.byId.pelvis.matrix,[x,860]).map(v=>Math.round(v*scale));let first=-1,last=-1;for(let y=q[1];y<=end[1];y++){const i=(y*1024+q[0])*4;if(b[i]<80&&b[i+1]<80&&b[i+2]<80){if(first<0)first=y;last=y;}}for(let y=first+1;y<last;y++){const i=(y*1024+q[0])*4;if(b[i]>220&&b[i+1]>210&&b[i+2]>180)n++;}}return n;}
const rows=[];let nativeGaps=0,referenceGaps=0,negativeControlGaps=0;
for(const style of ['paper','smooth']){
 const playback=await createNativeVectorPlayback(JSON.parse(await readFile(out+'/'+style+'-scene.json','utf8')));
 for(let frame=0;frame<192;frame++){
  const time=frame/24,s=state(kit,time,style),[a,b]=await Promise.all([raw(sceneSVG(kit,time,style)),raw(playback.sample(frame).svg)]);
  let intersection=0,union=0,error=0;const regions={neck:[410,360,615,500],waist:[355,635,680,805],shoulders:[260,385,760,620]},local=Object.fromEntries(Object.keys(regions).map(k=>[k,{error:0,bytes:0}]));
  for(let y=0;y<1024;y++)for(let x=0;x<1024;x++){const i=(y*1024+x)*4,fa=Math.abs(a[i]-244)+Math.abs(a[i+1]-240)+Math.abs(a[i+2]-231)>30,fb=Math.abs(b[i]-244)+Math.abs(b[i+1]-240)+Math.abs(b[i+2]-231)>30;intersection+=Number(fa&&fb);union+=Number(fa||fb);let e=0;for(let c=0;c<3;c++)e+=Math.abs(a[i+c]-b[i+c]);error+=e;for(const[k,r]of Object.entries(regions))if(x>=r[0]&&x<r[2]&&y>=r[1]&&y<r[3]){local[k].error+=e;local[k].bytes+=3;}}
  const ng=gaps(b,s),ag=gaps(a,s);nativeGaps+=ng;referenceGaps+=ag;
  rows.push({style,frame,alphaLikeForegroundIoU:intersection/union,rgbMeanAbsoluteError:error/(1024*1024*3),nativeGapPixels:ng,approvedGapPixels:ag,localMAE:Object.fromEntries(Object.entries(local).map(([k,v])=>[k,v.error/v.bytes]))});
 }
 const t=4.21;negativeControlGaps+=gaps(await raw(oldSVG(kit,t,style)),state(kit,t,style));console.log(style+' 192 states checked');
}
const report={passed:nativeGaps===0&&referenceGaps===0&&negativeControlGaps>0&&rows.every(r=>r.alphaLikeForegroundIoU>.99),states:rows.length,nativeGaps,referenceGaps,negativeControlGaps,minForegroundIoU:Math.min(...rows.map(r=>r.alphaLikeForegroundIoU)),meanRgbMAE:rows.reduce((s,r)=>s+r.rgbMeanAbsoluteError,0)/rows.length,qualification:'UNKNOWN',scope:'Foreground threshold excludes cream backing and background; original raster is independent truth. Six waist columns copied from proven waist instrument. Does not approve drawing or unmeasured contours.',rows};await writeFile(out+'/motion-verification-v1.json',JSON.stringify(report,null,2)+'\n',{flag:'wx'});console.log(JSON.stringify({...report,rows:undefined}));if(!report.passed)process.exitCode=1;
