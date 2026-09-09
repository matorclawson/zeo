// PROVES: Finite raster ownership disagreement, proposed-zone coverage and boundary ink measurements through the shared resolver.
// PAID-FAILURE: Exact neutral reconstruction cannot certify semantic ownership; sampled coverage and ink are not artistic intent.
// proven-at: rodriveracom/ducktyper@85631309e04b3153f971aaefb77149a5d17ebe43
import assert from 'node:assert/strict';
import {readFile, writeFile, mkdir} from 'node:fs/promises';
import {createHash} from 'node:crypto';
import {createRequire} from 'node:module';
import {pathToFileURL} from 'node:url';
import path from 'node:path';

const digest=(b:Uint8Array)=>createHash('sha256').update(b).digest('hex');
const inside=(x:number,y:number,p:number[][])=>{
 let yes=false; for(let i=0,j=p.length-1;i<p.length;j=i++){
  const a=p[i],b=p[j]; if((a[1]>y)!==(b[1]>y)&&x<(b[0]-a[0])*(y-a[1])/(b[1]-a[1])+a[0])yes=!yes;
 } return yes;
};
const point=(m:number[],x:number,y:number)=>[m[0]*x+m[2]*y+m[4],m[1]*x+m[3]*y+m[5]];
function validateRaster(rgba:Uint8Array,w:number,h:number){
 assert(Number.isInteger(w)&&Number.isInteger(h)&&w>0&&h>0&&w*h<=16_000_000);
 assert.equal(rgba.length,w*h*4);
}
function validateMask(mask:Uint8Array,n:number){
 assert.equal(mask.length,n); assert(mask.some(v=>v===1),'empty diagnostic region');
 assert(mask.every(v=>v===0||v===1),'mask must be binary');
}
function uncovered(rgba:Uint8Array,zone:Uint8Array,w:number,h:number){
 validateRaster(rgba,w,h);validateMask(zone,w*h);
 let count=0;for(let i=0;i<w*h;i++)if(zone[i]&&rgba[i*4+3]<128)count++;
 return count;
}
function edgeInk(rgba:Uint8Array,zone:Uint8Array,w:number,h:number){
 validateRaster(rgba,w,h);validateMask(zone,w*h);
 let boundaryPixels=0,inkedBoundaryPixels=0;
 const alpha=(x:number,y:number)=>x<0||y<0||x>=w||y>=h?0:rgba[(y*w+x)*4+3];
 for(let y=0;y<h;y++)for(let x=0;x<w;x++){
  const i=y*w+x;if(!zone[i]||alpha(x,y)<128)continue;
  if([[1,0],[-1,0],[0,1],[0,-1]].every(([dx,dy])=>alpha(x+dx,y+dy)>=128))continue;
  boundaryPixels++;let ink=false;
  for(let dy=-2;dy<=2;dy++)for(let dx=-2;dx<=2;dx++){
   const xx=x+dx,yy=y+dy;if(xx<0||yy<0||xx>=w||yy>=h)continue;
   const j=(yy*w+xx)*4;
   if(rgba[j+3]>=128&&Math.max(rgba[j],rgba[j+1],rgba[j+2])<=80)ink=true;
  }
  if(ink)inkedBoundaryPixels++;
 }
 return {boundaryPixels,inkedBoundaryPixels,uninkedBoundaryPixels:boundaryPixels-inkedBoundaryPixels,
  inkFraction:boundaryPixels?inkedBoundaryPixels/boundaryPixels:null,artisticIntent:'UNKNOWN'};
}
function ownershipDelta(actual:Uint8Array,reference:Uint8Array,alpha:Uint8Array){
 assert.equal(actual.length,reference.length);assert.equal(alpha.length,actual.length);
 assert(actual.every(v=>v<=2)&&reference.every(v=>v<=2));
 return Uint8Array.from(actual,(v,i)=>+(alpha[i]>=128&&v!==reference[i]));
}
function selfTest(){
 const n=9,w=3,h=3,zone=new Uint8Array(n).fill(1),rgba=new Uint8Array(n*4);
 for(let i=0;i<n;i++)rgba.set([240,240,240,255],i*4);
 assert.equal(uncovered(rgba,zone,w,h),0);rgba[4*4+3]=0;
 assert.equal(uncovered(rgba,zone,w,h),1);
 assert.equal(edgeInk(rgba,zone,w,h).inkedBoundaryPixels,0);
 for(let i=0;i<n;i++)rgba.set([20,20,20,rgba[i*4+3]],i*4);
 const ink=edgeInk(rgba,zone,w,h);assert.equal(ink.inkFraction,1);assert.equal(ink.artisticIntent,'UNKNOWN');
 assert.throws(()=>uncovered(rgba,new Uint8Array(n),w,h));
 assert.throws(()=>uncovered(rgba,new Uint8Array(n).fill(2),w,h));
 assert.throws(()=>uncovered(rgba,zone,0,h));
 const a=new Uint8Array([0,1,2]),b=new Uint8Array([0,2,1]);
 assert.deepEqual([...ownershipDelta(a,b,new Uint8Array([255,255,0]))],[0,1,0]);
 // Same RGB under either assignment does not erase a semantic ownership disagreement.
 assert.equal(ownershipDelta(a,b,new Uint8Array(3).fill(255)).reduce((s,v)=>s+v,0),2);
 assert.throws(()=>ownershipDelta(new Uint8Array([3]),new Uint8Array([0]),new Uint8Array([255])));
 console.log('Self-test PASS: gap, ink without intent, wrong ownership despite conservation, transparent pixels and invalid inputs');
}
if(process.argv[2]==='--self-test'){selfTest();process.exit(0);}

const [codeRoot,sourceRoot,studyRoot,out]=process.argv.slice(2);
assert(codeRoot&&sourceRoot&&studyRoot&&out,'CODE_ROOT SOURCE_ROOT STUDY_ROOT NEW_OUTPUT');
const sharp=createRequire(path.join(codeRoot,'packages/rigging/package.json'))('sharp');
const {resolveFrame,renderResolvedSvg,tick}=await import(pathToFileURL(path.join(codeRoot,'packages/rigging/src/index.ts')).href);
const {loadRasterInventory,byteDigest}=await import(pathToFileURL(path.join(codeRoot,'packages/rigging/src/node/index.ts')).href);
const inputs:Record<string,string>={};
async function bytes(file:string){const b=await readFile(file);inputs[file]=digest(b);return b;}
const json=async(file:string)=>JSON.parse((await bytes(file)).toString());
const source=await json(path.join(sourceRoot,'protocol.json'));
const study=await json(path.join(studyRoot,'protocol.json'));
assert.equal(study.delivery.width,1024);assert.equal(study.delivery.height,1024);
await mkdir(out); // Refuse a rerun before writing output; never overwrite evidence.
const outputs:Array<{file:string,bytes:number,sha256:string}>=[];
async function writeProbe(file:string,data:Uint8Array){
 assert.equal(path.basename(file),file,'output ledger filenames must be local');
 assert(!outputs.some(entry=>entry.file===file),'duplicate output ledger entry');
 await writeFile(path.join(out,file),data,{flag:'wx'});
 const written=await readFile(path.join(out,file));assert.deepEqual(written,Buffer.from(data));
 outputs.push({file,bytes:written.byteLength,sha256:digest(written)});
}
const W=1024,H=1024,N=W*H,records=[];
for(const cfg of source.configs){
 const referencePolygon=study.records.find((r:any)=>r.id===cfg.id).proposedOwnership;
 const canonical=await sharp(await bytes(path.join(sourceRoot,cfg.id,'canonical.png'))).ensureAlpha().raw().toBuffer();
 validateRaster(canonical,W,H);
 const alpha=Uint8Array.from({length:N},(_,i)=>canonical[i*4+3]);
 const proposed=new Uint8Array(N),prior=new Uint8Array(N),zone=new Uint8Array(N);
 const [wx,wy]=cfg.wrist,rx=cfg.fill[2]*1.4,ry=cfg.fill[3]*1.7;
 for(let y=0;y<H;y++)for(let x=0;x<W;x++){
  const i=y*W+x;
  proposed[i]=inside(x+.5,y+.5,referencePolygon)?2:inside(x+.5,y+.5,cfg.arm)?1:0;
  prior[i]=inside(x+.5,y+.5,cfg.hand)?2:inside(x+.5,y+.5,cfg.arm)?1:0;
  zone[i]=+(alpha[i]>=128&&proposed[i]>0&&((x+.5-wx)/rx)**2+((y+.5-wy)/ry)**2<=1);
 }
 validateMask(zone,N);
 const ids=['remainder',cfg.proximal,cfg.distal];
 for(const mode of ['A','B','C']){
  const folder=path.join(studyRoot,cfg.id,mode),production=await json(path.join(folder,'production.json'));
  const inventory=await json(path.join(folder,'assets.json'));
  const options=await loadRasterInventory(path.join(folder,'assets.json'));
  const rest=resolveFrame(production,tick(0));
  assert.equal(rest.actors.length,1);
  // The declared ROI is in the stationary proximal frame. Refuse a different study.
  const actual=mode==='A'?prior:proposed;
  const delta=ownershipDelta(actual,proposed,alpha);
  const originalDisagreement=delta.reduce((sum,v)=>sum+v,0);
  const diagnosticBindings=new Map(),sourceMismatch=[0,0,0],restOffsets:number[][]=[];
  for(let partIndex=0;partIndex<3;partIndex++){
   const part=rest.actors[0].parts.find((p:any)=>p.id===ids[partIndex]);assert(part);
   const m=part.attachmentToDelivery;assert.deepEqual(m.slice(0,4),[1,0,0,1]);
   assert(Number.isInteger(m[4])&&Number.isInteger(m[5]));restOffsets.push([m[4],m[5]]);
   const entry=inventory.assets.find((a:any)=>a.assetRef===part.assetRef);assert(entry);
   const asset=await bytes(path.join(folder,entry.file));assert.equal(byteDigest(asset),part.assetDigest);
   const data=await sharp(asset).ensureAlpha().raw().toBuffer();validateRaster(data,part.width,part.height);
   const diagnostic=Buffer.from(data);
   for(let y=0;y<part.height;y++)for(let x=0;x<part.width;x++){
    const j=(y*part.width+x)*4,cx=x+m[4],cy=y+m[5];
    const valid=cx>=0&&cy>=0&&cx<W&&cy<H,i=cy*W+cx;
    let wrong=false;
    if(valid&&alpha[i]>=128&&actual[i]===partIndex){
     // Do not claim canonical paint correspondence where an authored edge repainted it.
     const same=[0,1,2,3].every(c=>data[j+c]===canonical[i*4+c]);
     if(!same)sourceMismatch[partIndex]++;else wrong=delta[i]===1;
    }
    diagnostic[j]=wrong?255:0;diagnostic[j+1]=0;diagnostic[j+2]=0;
   }
   const png=await sharp(diagnostic,{raw:{width:part.width,height:part.height,channels:4}}).png().toBuffer();
   diagnosticBindings.set(part.assetRef,{digest:byteDigest(png),dataUrl:'data:image/png;base64,'+png.toString('base64')});
  }
  for(let i=0;i<N;i++)if(alpha[i]>=128){
   const owner=actual[i],part=rest.actors[0].parts.find((p:any)=>p.id===ids[owner]);
   const x=i%W-restOffsets[owner][0],y=Math.floor(i/W)-restOffsets[owner][1];
   assert(x>=0&&y>=0&&x<part.width&&y<part.height,'owned source pixel outside component');
  }
  // Diagnostic derivatives preserve alpha and transforms and carry their own actual hashes.
  if(mode!=='C')assert.deepEqual(sourceMismatch,[0,0,0],'recipe must conserve owned source paint');
  const frames=[];
  const probe=structuredClone(production);
  const track=probe.actors[0].performances[0].tracks.find((t:any)=>t.bone==='wrist');
  for(const key of track.keys)key.value=[-.44];
  await writeProbe(cfg.id+'-'+mode+'-negative-probe.json',Buffer.from(JSON.stringify(probe,null,2)+'\n'));
  for(const exposure of [...study.positions,{index:24,tick:0,wrist:-.44,proximal:0,probe:true}]){
   const frame=resolveFrame(exposure.probe?probe:production,tick(exposure.tick));
   if(!exposure.probe){
    const saved=await json(path.join(folder,'build/frames',String(exposure.index).padStart(6,'0')+'.json'));
    assert.deepEqual(frame,saved,'live resolver must match the archived resolved frame');
   }
   assert.deepEqual(frame.actors[0].boneMatrices.proximal,rest.actors[0].boneMatrices.proximal);
   const raster=async(f:any,o:any)=>sharp(Buffer.from(renderResolvedSvg(f,o))).ensureAlpha().raw().toBuffer();
   const isolated=(partIds:string[])=>({...frame,drawList:frame.drawList.filter((a:any)=>partIds.includes(a.partRef))});
   const paint=await raster(frame,options);
   if(!exposure.probe){
    const native=await sharp(await bytes(path.join(folder,'build/frames',String(exposure.index).padStart(6,'0')+'.png'))).ensureAlpha().raw().toBuffer();
    assert.deepEqual(paint,native,'current render must equal archived native RGBA');
   }else{
    const png=await sharp(paint,{raw:{width:W,height:H,channels:4}}).png().toBuffer();
    await writeProbe(cfg.id+'-'+mode+'-negative-probe.png',png);
   }
   const pair=await raster(isolated([cfg.proximal,cfg.distal]),options);
   const diagnosticFrame={...frame,actors:frame.actors.map((a:any)=>({...a,parts:a.parts.map((p:any)=>({...p,assetDigest:diagnosticBindings.get(p.assetRef).digest}))}))};
   const wrongPaint=await raster(diagnosticFrame,{rasterAssets:diagnosticBindings});
   let visibleDisagreementPixels=0,movingDisagreementSourcePixels=0;
   for(let i=0;i<N;i++){
    if(wrongPaint[i*4+3]>=128&&wrongPaint[i*4]>=128)visibleDisagreementPixels++;
    if(!delta[i])continue;
    const x=i%W+.5,y=Math.floor(i/W)+.5;
    const at=(owner:number)=>{
     const part=frame.actors[0].parts.find((p:any)=>p.id===ids[owner]);
     return point(part.attachmentToDelivery,x-restOffsets[owner][0],y-restOffsets[owner][1]);
    };
    const a=at(actual[i]),b=at(proposed[i]);
    if(Math.hypot(a[0]-b[0],a[1]-b[1])>.5)movingDisagreementSourcePixels++;
   }
   const edges=[];
   for(const id of [cfg.proximal,cfg.distal])edges.push({part:id,...edgeInk(await raster(isolated([id]),options),zone,W,H)});
   frames.push({index:exposure.index,tick:exposure.tick,wristRad:exposure.wrist,additionalProbe:!!exposure.probe,
    movingDisagreementSourcePixels,visibleDisagreementPixels,
    proposedZoneUncoveredByPair:uncovered(pair,zone,W,H),
    proposedZoneUncoveredByScene:uncovered(paint,zone,W,H),edges});
  }
  records.push({character:cfg.id,mode,canonicalDisagreementPixels:originalDisagreement,
   sourcePaintMismatchByPart:Object.fromEntries(ids.map((id,i)=>[id,sourceMismatch[i]])),
   proposedZonePixels:zone.reduce((s,v)=>s+v,0),
   referenceAuthority:mode==='A'?'Prior ownership compared with separately proposed correction; both anatomically UNAPPROVED':'Same proposed masks as construction: consistency only, NOT independent ownership proof',
   frames});
  console.log(JSON.stringify({character:cfg.id,mode,originalDisagreement,sourceMismatch,
   maxGap:Math.max(...frames.map(f=>f.proposedZoneUncoveredByPair))}));
 }
}
assert.equal(outputs.length,18,'all nine IR and nine native PNG outputs must be recorded');
outputs.sort((a,b)=>a.file<b.file?-1:a.file>b.file?1:0);
const report={schemaVersion:'ducktyper-joint-diagnostics/1',created:'2026-09-09',
 codeCommit:'85631309e04b3153f971aaefb77149a5d17ebe43',
 definitions:{alphaThreshold:128,inkMaxRgb:80,inkSearchChebyshevRadius:2,boundaryConnectivity:4,
  ownership:'Canonical pixel-centre ownership from recorded recipes; source RGBA checked before red diagnostic paint. Visible red contribution is thresholded after real draw-order occlusion, not a count of original source pixels.',
  movement:'Original ownership disagreement whose actual-versus-proposed owner transforms differ by more than 0.5 delivery pixels; includes occluded pixels, separately from visible disagreement area.',
  zone:'UNAPPROVED candidate: canonical visible proposed arm/hand silhouette in ellipse at wrist with radii fill.rx*1.4 and fill.ry*1.7; stationary proximal required. Pair coverage and full scene background are separate counts.',
  edge:'Each part alpha boundary inside the proposed joint zone, with nearby dark pixels. The zone is not a certified cut-segment annotation; no closed-path or artistic-intent certification.',
  coverage:'24 archived delivered exposures per construction, 216 total, plus nine newly authored -0.44 rad wrist probes at tick 0, saved as explicit production JSON and native PNG. No intermediate-angle or continuous-envelope claim.',
  qualification:'UNKNOWN: no independent approved anatomical masks or joint zones, and no perceptual acceptance inferred.'},
 inputs,outputs,records};
await writeFile(path.join(out,'diagnostics.json'),JSON.stringify(report,null,2)+'\n',{flag:'wx'});
console.log(JSON.stringify({out,records:records.length,frames:records.reduce((n,r)=>n+r.frames.length,0)}));
