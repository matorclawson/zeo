// PROVES: Accepted speech/art survive neutralization; eyes and face share rigid transforms; actual native hashes and loop boundaries agree.
// PAID-FAILURE: A new animation can pass timing tests while changing accepted art, floating feet or exposing compositing seams.
// proven-at: rodriveracom/ducktyper@85631309e04b3153f971aaefb77149a5d17ebe43
import{readFile,writeFile}from'node:fs/promises';import{createRequire}from'node:module';import{pathToFileURL}from'node:url';import assert from'node:assert/strict';
const[code,media,source,profilesFile,out]=process.argv.slice(2),sharp=createRequire(code+'/package.json')('sharp');
const ep=await import(pathToFileURL(code+'/packages/episode-ir/src/index.ts').href),rig=await import(pathToFileURL(code+'/packages/rigging/src/index.ts').href),node=await import(pathToFileURL(code+'/packages/rigging/src/node/index.ts').href);
const json=async f=>JSON.parse(await readFile(f,'utf8')),profile={width:1024,height:1024,fps:12,experimentalArticulated:true},results=[];
for(const spec of (await json(profilesFile)).characters){
 const original=await json(media+'/'+spec.source+'/moment.json');
 const prior=await ep.createArticulatedPlayback(original.input,original.timing,profile);
 for(const mode of ['speech','idle']){
  const folder=source+'/'+spec.id+'/'+mode,{input,timing}=await json(folder+'/moment.json'),report=await json(folder+'/report.json');
  if(mode==='speech')assert.deepEqual(input.speech,original.input.speech);
  for(const asset of original.input.rasterAssets)assert.deepEqual(input.rasterAssets.find(a=>a.assetRef===asset.assetRef),asset);
  const admitted=ep.admitArticulatedMoment(input,timing,profile),neutral=structuredClone(input);
  neutral.production.actors[0].performances=neutral.production.actors[0].performances.filter(p=>p.id!=='standing-life');
  const control=await ep.createArticulatedPlayback(neutral,timing,profile);const articulated=structuredClone(neutral);articulated.production.actors[0].visuals.regions.find(r=>r.id==='construction').initialStateRef='pieces';const restored=await ep.createArticulatedPlayback(articulated,timing,profile);let maxRigidError=0,maxAngle=0,closedFrames=0,minGround=1024,maxGround=0;const eyeMouthPairs=new Set(),seen=new Set(),controls=[];
  for(const row of report.frameLedger){
   assert.equal(node.byteDigest(await readFile(folder+'/frames/'+row.file)),row.digest);assert.equal(node.byteDigest(await readFile(folder+'/preview/'+row.previewFile)),row.previewDigest);
   const frame=rig.resolveFrame(admitted.production,rig.tick(row.frame*4000));assert.equal(node.byteDigest(Buffer.from(JSON.stringify(frame))),row.resolvedDigest);
   const actor=frame.actors[0];assert.equal(actor.regions.find(r=>r.regionId==='eyes').state.id,row.eye);assert.equal(actor.regions.find(r=>r.regionId==='construction').state.id,'standing-cel');const face=actor.parts.find(p=>p.id==='face'),eyes=actor.parts.find(p=>p.id==='eyes'),matrix=face.attachmentToDelivery;assert.deepEqual(eyes.attachmentToDelivery,matrix,'Eye and speech registration separated');
   const [a,b,c,d]=matrix,error=Math.max(Math.abs(a*a+b*b-1),Math.abs(c*c+d*d-1),Math.abs(a*c+b*d),Math.abs(a*d-b*c-1));assert(error<1e-10);maxRigidError=Math.max(maxRigidError,error);maxAngle=Math.max(maxAngle,Math.abs(Math.atan2(b,a)));
   minGround=Math.min(minGround,row.paintBounds[3]);maxGround=Math.max(maxGround,row.paintBounds[3]);if(row.eye==='closed')closedFrames++;
   eyeMouthPairs.add(row.eye+':'+face.assetDigest);
   if(mode==='speech'&&!seen.has(face.assetDigest)){
    seen.add(face.assetDigest);
    const current=await sharp(Buffer.from(control.sample(row.frame).svg)).ensureAlpha().raw().toBuffer(),old=await sharp(Buffer.from(prior.sample(row.frame).svg)).ensureAlpha().raw().toBuffer();let maxDelta=0,maxPaintDelta=0,changed=0;
    for(let i=0;i<current.length;i++){const delta=Math.abs(current[i]-old[i]);maxDelta=Math.max(maxDelta,delta);if(delta)changed++;}
    for(let pixel=0;pixel<1024*1024;pixel++){const at=pixel*4;maxPaintDelta=Math.max(maxPaintDelta,Math.abs(current[at+3]-old[at+3]));for(let c=0;c<3;c++)maxPaintDelta=Math.max(maxPaintDelta,Math.abs(current[at+c]*current[at+3]/255-old[at+c]*old[at+3]/255));}
    const restoredRaw=await sharp(Buffer.from(restored.sample(row.frame).svg)).ensureAlpha().raw().toBuffer();assert(restoredRaw.equals(old),'Retained articulated state no longer reconstructs accepted rest paint');
    assert(maxPaintDelta<=2,'Accepted visible rest paint changed beyond two levels of compositing rounding: '+maxPaintDelta);controls.push({frame:row.frame,assetDigest:face.assetDigest,retainedArticulatedPixelsExact:true,maxRawChannelDelta:maxDelta,maxPremultipliedDelta:maxPaintDelta,changedChannels:changed});
   }
  }
  assert(closedFrames>0);assert(maxAngle>0&&maxAngle<=Math.PI/180);assert(maxGround-minGround<=2);
  const evalResult=rig.evaluateProduction(admitted.production);assert.notEqual(evalResult.verdict,'FAIL');
  if(mode==='idle'){assert.equal(report.frameLedger[0].digest,report.frameLedger.at(-1).digest,'Idle loop rest endpoints differ');assert.equal(control.speech,null);}
  // A blink may alter the eye allowance only, in every distinct speaking shape.
  const masks=[];
  if(mode==='speech')for(const state of original.input.production.actors[0].visuals.regions.find(r=>r.id===original.input.speech.regionRef).states){
   if(!state.parts[0].visible)continue;
   const pose=structuredClone(neutral);delete pose.speech;pose.production.actors[0].visuals.regions.find(r=>r.id===original.input.speech.regionRef).initialStateRef=state.id;
   const t={...timing};delete t.audio;
   const p1=await ep.createArticulatedPlayback(pose,t,profile);
   pose.production.actors[0].visuals.regions.find(r=>r.id==='eyes').initialStateRef='closed';const p2=await ep.createArticulatedPlayback(pose,t,profile);
   const x=await sharp(Buffer.from(p1.sample(0).svg)).ensureAlpha().raw().toBuffer(),y=await sharp(Buffer.from(p2.sample(0).svg)).ensureAlpha().raw().toBuffer();let changed=0,outside=0,beakRecolored=0;
   const box=report.eyeBounds;for(let pixel=0;pixel<1024*1024;pixel++)if([0,1,2,3].some(c=>x[pixel*4+c]!==y[pixel*4+c])){changed++;const xx=pixel%1024,yy=Math.floor(pixel/1024);if(xx<box[0]||xx>box[2]||yy<box[1]||yy>box[3])outside++;if(spec.id==='quackster'&&x[pixel*4]>170&&x[pixel*4+1]>75&&x[pixel*4+2]<100)beakRecolored++;}
   assert.equal(outside,0);assert.equal(beakRecolored,0);assert(changed>0);masks.push({speechState:state.id,changedEyePixels:changed,outsideEyeChanges:outside,beakRecolored});
  }
  const result={id:spec.id,mode,frames:report.frames,checkedNativeAndPreviewHashes:report.frames*2,maxRigidError,maxAngleDegrees:maxAngle*180/Math.PI,groundRange:[minGround,maxGround],closedFrames,eyeMouthCombinations:eyeMouthPairs.size,neutralArtControls:controls,blinkMaskControls:masks,loopRestEqual:mode==='idle',evaluation:evalResult};results.push(result);console.log(JSON.stringify({...result,evaluation:evalResult.verdict}));
 }
}
await writeFile(out,JSON.stringify({results,qualification:'Mechanical invariants verified; naturalness remains an operator visual judgment'},null,2)+'\n',{flag:'wx'});
