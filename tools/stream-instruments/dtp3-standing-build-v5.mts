// PROVES: Independent eye exposures and grounded rigid tilts reach admitted Episode IR and shared playback for all three accepted faces.
// PAID-FAILURE: Full-body blink swaps lose new mouth art; Quackster difference patches leave pupil remnants on his new faceplate.
// proven-at: rodriveracom/ducktyper@85631309e04b3153f971aaefb77149a5d17ebe43
import {readFile,writeFile,mkdir} from 'node:fs/promises';
import {createRequire} from 'node:module';
import {pathToFileURL} from 'node:url';
import assert from 'node:assert/strict';
const [code,media,profilesFile,out]=process.argv.slice(2);assert(out);await mkdir(out);
const sharp=createRequire(code+'/package.json')('sharp');
const ep=await import(pathToFileURL(code+'/packages/episode-ir/src/index.ts').href);
const rig=await import(pathToFileURL(code+'/packages/rigging/src/index.ts').href);
const node=await import(pathToFileURL(code+'/packages/rigging/src/node/index.ts').href);
const {buildDebugSummary}=await import(pathToFileURL(code+'/packages/episode-compiler/src/stages/06-debug-summary.ts').href);
const json=async f=>JSON.parse(await readFile(f,'utf8')),save=async(f,v)=>writeFile(f,typeof v==='string'||Buffer.isBuffer(v)?v:JSON.stringify(v,null,2)+'\n',{flag:'wx'});
const profiles=await json(profilesFile),fps=profiles.fps,cycle=profiles.cycleFrames;
const all=[];
for(const spec of profiles.characters){
 const id=spec.id,folder=out+'/'+id;await mkdir(folder);
 const original=await json(media+'/'+spec.source+'/moment.json');
 const canonicalFile=code+'/packages/assets/src/assets/'+id+'/'+spec.canonical,blinkFile=code+'/packages/assets/src/assets/'+id+'/'+id+'-blink.svg';
 const canonicalSvg=await readFile(canonicalFile,'utf8'),blinkSvg=await readFile(blinkFile,'utf8');
 const tail=blinkSvg.slice(blinkSvg.indexOf('<g id="'+id+'-blink-'),blinkSvg.lastIndexOf('</svg>'));assert(tail.startsWith('<g id='));
 let eyeSvg='<svg xmlns="http://www.w3.org/2000/svg" width="1024" height="1024" viewBox="0 0 2048 2048">'+tail+'</svg>';
 if(id==='quackster'){
  const paths=[...canonicalSvg.matchAll(/<path\b[^>]*\/>/g)].map(m=>m[0]);assert.equal(paths.length,1726);
  const wash=[1180,1181].map(i=>paths[i].replace('fill="rgb(8,4,1)"','fill="#fefaf0" stroke="#fefaf0" stroke-width="4"')).join('');
  const lids=tail.slice(tail.indexOf('<g id="quackster-blink-lids"'));
  eyeSvg='<svg xmlns="http://www.w3.org/2000/svg" width="1024" height="1024" viewBox="0 0 2048 2048">'+wash+lids+'</svg>';
 }
 let closed=await sharp(Buffer.from(eyeSvg)).png().toBuffer();
 const open=await sharp({create:{width:1024,height:1024,channels:4,background:'#00000000'}}).png().toBuffer();
 const resting=await ep.createArticulatedPlayback(original.input,original.timing,{width:1024,height:1024,fps,experimentalArticulated:true});
 const restingRaw=await sharp(Buffer.from(resting.sample(0).svg)).ensureAlpha().raw().toBuffer();
 if(id==='quackster'){
  const paths=[...canonicalSvg.matchAll(/<path\b[^>]*\/>/g)].map(m=>m[0]);
  const wash=Buffer.alloc(restingRaw.length);
  for(const index of [1180,1181]){
   const pupil='<svg xmlns="http://www.w3.org/2000/svg" width="1024" height="1024" viewBox="0 0 2048 2048">'+paths[index]+'</svg>';
   const raw=await sharp(Buffer.from(pupil)).ensureAlpha().raw().toBuffer();
   for(let y=200;y<280;y++){
    const xs=[];for(let x=380;x<550;x++)if([-2,-1,0,1,2].some(dy=>raw[((y+dy)*1024+x)*4+3]>0))xs.push(x);if(!xs.length)continue;
    const left=xs[0]-2,right=xs[xs.length-1]+2;
    const l=(y*1024+left-3)*4,r=(y*1024+right+3)*4;
    assert(Math.min(...restingRaw.subarray(l,l+3),...restingRaw.subarray(r,r+3))>180,'Eye wash samples must be light facial backing');
    for(let x=left;x<=right;x++){const at=(y*1024+x)*4,t=(x-left+3)/(right-left+6);for(let c=0;c<3;c++)wash[at+c]=Math.round(restingRaw[l+c]*(1-t)+restingRaw[r+c]*t);wash[at+3]=255;}
   }
  }
  const lids='<svg xmlns="http://www.w3.org/2000/svg" width="1024" height="1024" viewBox="0 0 2048 2048">'+tail.slice(tail.indexOf('<g id="quackster-blink-lids"'))+'</svg>';
  await save(folder+'/eye-wash.png',await sharp(wash,{raw:{width:1024,height:1024,channels:4}}).png().toBuffer());
  await save(folder+'/eyelid-strokes.svg',lids+'\n');
  closed=await sharp(wash,{raw:{width:1024,height:1024,channels:4}}).composite([{input:Buffer.from(lids)}]).png().toBuffer();
 }
 await save(folder+'/eyes-closed.svg',eyeSvg+'\n');await save(folder+'/eyes-closed.png',closed);await save(folder+'/eyes-open.png',open);
 const eyeRaw=await sharp(closed).ensureAlpha().raw().toBuffer();let eyeBounds=[1024,1024,0,0],eyePixels=0;
 for(let p=0;p<1024*1024;p++)if(eyeRaw[p*4+3]>0){const x=p%1024,y=Math.floor(p/1024);eyeBounds=[Math.min(x,eyeBounds[0]),Math.min(y,eyeBounds[1]),Math.max(x,eyeBounds[2]),Math.max(y,eyeBounds[3])];eyePixels++;}
 const baselinePlayback=await ep.createArticulatedPlayback(original.input,original.timing,{width:1024,height:1024,fps,experimentalArticulated:true});
 const baseline=await sharp(Buffer.from(baselinePlayback.sample(0).svg)).ensureAlpha().raw().toBuffer();
 const feet=[];let bottom=0;for(let x=0;x<1024;x++){for(let y=1023;y>=0;y--)if(baseline[(y*1024+x)*4+3]>=128){feet.push([x,y]);bottom=Math.max(bottom,y);break;}}
 const pivot=[spec.pivotX,bottom];
 function angleAt(f){const t=f%cycle;for(let n=1;n<spec.angleBeats.length;n++){const [end,b]=spec.angleBeats[n],[start,a]=spec.angleBeats[n-1];if(t<=end){const u=(t-start)/(end-start),e=u*u*(3-2*u);return (a+(b-a)*e)*Math.PI/180;}}throw Error('Missing cycle tail');}
 function poseAt(f){const angle=angleAt(f),c=Math.cos(angle),s=Math.sin(angle);const maxY=Math.max(...feet.map(([x,y])=>pivot[1]+s*(x-pivot[0])+c*(y-pivot[1])));return{angle,dy:bottom-maxY};}
 function eyeAt(f){const t=f%cycle;return spec.blinkStarts.some(start=>t>=start&&t<start+spec.blinkClosedFrames)?'closed':'open';}
 for(const mode of ['speech','idle']){
  const dest=folder+'/'+mode;await mkdir(dest);await mkdir(dest+'/frames');await mkdir(dest+'/preview');
  const input=structuredClone(original.input),timing=structuredClone(original.timing),p=input.production,a=p.actors[0];
  if(mode==='idle'){delete input.speech;delete timing.audio;timing.durationMs=cycle*1000/fps;timing.endMs=timing.startMs+timing.durationMs;p.delivery.interval=[0,timing.durationMs*p.ticksPerSecond/1000];}
  const frameCount=Math.round(timing.durationMs*fps/1000),end=p.delivery.interval[1],step=p.ticksPerSecond/fps;assert(Number.isSafeInteger(step));
  p.id=id+'-standing-'+mode;p.revision++;a.rig.revision++;
  // A standing cel combines pieces that share the same rigid motion, avoiding alpha-cut resampling seams.
  // Keep the existing articulated state and its assets intact for actual limb gestures.
  const originalAdmission=ep.admitArticulatedMoment(original.input,original.timing,{width:1024,height:1024,fps,experimentalArticulated:true});
  const backingFrame=structuredClone(rig.resolveFrame(originalAdmission.production,rig.tick(0)));
  backingFrame.actors[0].parts.find(part=>part.id==='face').visible=false;
  const originalBindings=new Map(original.input.rasterAssets.map(asset=>[asset.assetRef,{digest:asset.digest,dataUrl:asset.dataUrl}]));
  const fused=await sharp(Buffer.from(rig.renderResolvedSvg(backingFrame,{rasterAssets:originalBindings}))).png().toBuffer();
  const standingRef=id+'-standing-body',standingDigest=node.byteDigest(fused);
  input.rasterAssets.push({assetRef:standingRef,digest:standingDigest,dataUrl:'data:image/png;base64,'+fused.toString('base64')});
  a.visuals.drawings.push({id:standingRef,partRef:'remainder',bone:'body',attachment:[1,0,0,1,0,0],assetRef:standingRef,assetDigest:standingDigest,width:1024,height:1024,contacts:[]});
  const construction=a.visuals.regions.find(region=>region.id==='construction');
  construction.partRefs.push('face-support');
  for(const state of construction.states)state.parts.push({partRef:'face-support',visible:true,drawingRef:id+'-face-support'});
  construction.states.push({id:'standing-cel',representation:'cel',parts:construction.partRefs.map(partRef=>({partRef,visible:partRef==='remainder',drawingRef:partRef==='remainder'?standingRef:null}))});
  construction.initialStateRef='standing-cel';
  a.visuals.regions=a.visuals.regions.filter(region=>region.id!=='face-support');
  // Reparent the existing body without altering its rest world transform or any child attachment.
  const body=a.rig.bones.find(b=>b.id==='body');assert.equal(body.parent,null);assert.deepEqual(body.bind.translation,[0,0]);
  body.parent='standing-pivot';body.bind.translation=[-pivot[0],-pivot[1]];
  a.rig.bones.unshift({id:'standing-pivot',parent:null,bind:{translation:pivot,rotationRad:0,scale:[1,1],reflection:'none'}});
  a.rig.rotationChannels.push({id:'standing-rotation',bone:'standing-pivot',angleDomain:'unwrapped',windingReferenceRad:0});
  a.rig.anchors.push({id:'standing-pivot',bone:'standing-pivot',point:[0,0]});
  const drawings=[];
  for(const [state,bytes]of [['open',open],['closed',closed]]){
   const assetRef=id+'-eyes-'+state,digest=node.byteDigest(bytes);input.rasterAssets.push({assetRef,digest,dataUrl:'data:image/png;base64,'+bytes.toString('base64')});
   const drawing={id:assetRef,partRef:'eyes',bone:'body',attachment:[1,0,0,1,0,0],assetRef,assetDigest:digest,width:1024,height:1024,contacts:[]};a.visuals.drawings.push(drawing);drawings.push(drawing);
  }
  a.rig.parts.push({id:'eyes',role:id==='mator'?'optical-lids':'eyelids',kind:'rigid-raster',bone:'body',attachment:[1,0,0,1,0,0],assetRef:drawings[0].assetRef,assetDigest:drawings[0].assetDigest,width:1024,height:1024,drawOrder:1001,visible:true,fill:'#00000000'});
  const transition={kind:'pose-cut',reason:'Short held blink exposure on independent eye channel'};
  a.visuals.regions.push({id:'eyes',partRefs:['eyes'],contactIds:[],initialStateRef:'open',boundaryTransition:transition,material:{kind:'paper-cutout',jointStyle:'unspecified',deformation:'rigid',maxStretchRatio:1,maxShearCosine:0},states:['open','closed'].map(state=>({id:state,representation:'cel',parts:[{partRef:'eyes',visible:true,drawingRef:id+'-eyes-'+state}]}))});
  p.composition.initialOrder.push({actorRef:id,partRef:'eyes'});
  const frames=Array.from({length:frameCount+1},(_,f)=>({frame:f,tick:f*step,pose:poseAt(f),eye:eyeAt(f)}));
  const blinkKeys=frames.filter((r,i)=>i===0||r.eye!==frames[i-1].eye).map(r=>({id:'eye-'+r.frame,tick:r.tick,stateRef:r.eye,transition}));
  const standing={id:'standing-life',interval:[0,end],segments:[{id:'life',kind:'play',destination:[0,end],sourceTrim:[0,end],rate:{num:'1',den:'1'},repeatCount:1}],tracks:[
   {id:'standing-angle',bone:'standing-pivot',channel:'rotationDelta',rotationChannelRef:'standing-rotation',operation:'replace',weight:1,priority:20,interpolation:'stepAfter',keys:frames.map(r=>({id:'pose-'+r.frame,tick:r.tick,value:[r.pose.angle]}))},
   {id:'standing-floor',bone:'standing-pivot',channel:'translationDelta',operation:'replace',weight:1,priority:20,interpolation:'stepAfter',keys:frames.map(r=>({id:'floor-'+r.frame,tick:r.tick,value:[0,r.pose.dy]}))}
  ],visualTracks:[{id:'blink',regionRef:'eyes',priority:20,keys:blinkKeys}],constraints:[],events:[{id:'start',kind:'boundary',edge:'start'},{id:'end',kind:'boundary',edge:'end'}],intervals:[]};
  a.performances.push(standing);
  // Speech and its mouth catalog remain byte-exact. Eyes may overlap white facial backing but cannot recolor a beak.
  if(mode==='speech')assert.deepEqual(input.speech,original.input.speech);
  for(const oldAsset of original.input.rasterAssets)assert.deepEqual(input.rasterAssets.find(r=>r.assetRef===oldAsset.assetRef),oldAsset);
  const playback=await ep.createArticulatedPlayback(input,timing,{width:1024,height:1024,fps,experimentalArticulated:true});
  const admitted=ep.admitArticulatedMoment(input,timing,{width:1024,height:1024,fps,experimentalArticulated:true});
  const ledger=[];let maxPixelY=0;
  for(let f=0;f<frameCount;f++){
   const sample=playback.sample(f);assert(sample);const bytes=await sharp(Buffer.from(sample.svg)).png().toBuffer();
   const file=String(f).padStart(6,'0')+'.png';await save(dest+'/frames/'+file,bytes);
   const preview=await sharp(bytes).resize(512,512).webp({lossless:true}).toBuffer();await save(dest+'/preview/'+file.replace('.png','.webp'),preview);
   const resolved=rig.resolveFrame(admitted.production,rig.tick(f*step));
   const raw=await sharp(bytes).ensureAlpha().raw().toBuffer();let minX=1024,minY=1024,maxX=0,maxY=0;
   for(let y=0;y<1024;y++)for(let x=0;x<1024;x++)if(raw[(y*1024+x)*4+3]>=128){minX=Math.min(x,minX);minY=Math.min(y,minY);maxX=Math.max(x,maxX);maxY=Math.max(y,maxY);}
   assert(minX>0&&minY>0&&maxX<1023&&maxY<1023,'Paint clipped by delivery canvas');assert(Math.abs(maxY-bottom)<=2,'Ground drift exceeds two raster pixels');maxPixelY=Math.max(maxPixelY,maxY);
   ledger.push({file,bytes:bytes.length,digest:node.byteDigest(bytes),previewFile:file.replace('.png','.webp'),previewDigest:node.byteDigest(preview),frame:f,eye:frames[f].eye,angleRad:frames[f].pose.angle,floorDy:frames[f].pose.dy,paintBounds:[minX,minY,maxX,maxY],resolvedDigest:node.byteDigest(Buffer.from(JSON.stringify(resolved)))});
  }
  assert.equal(playback.sample(frameCount),null);
  // Nonsequential requests must reproduce identical paint, including a blink during speech.
  for(const f of [...new Set([frameCount-1,0,Math.min(spec.blinkStarts[0],frameCount-1),2,0])]){const bytes=await sharp(Buffer.from(playback.sample(f).svg)).png().toBuffer();assert.equal(node.byteDigest(bytes),ledger[f].digest);}
  const props=await json(media+'/'+spec.source+'/props.json');props.episode.moments[0].articulated=input;
  if(mode==='idle'){const m=props.episode.moments[0];m.startMs=timing.startMs;m.endMs=timing.endMs;m.durationMs=timing.durationMs;m.audio={kind:'hold',durationMs:timing.durationMs};props.episode.audioTimeline=[];props.episode.meta.totalDurationMs=timing.durationMs;}
  props.episode.debug=buildDebugSummary(props.episode);
  await save(dest+'/props.json',JSON.stringify(props)+'\n');await save(dest+'/moment.json',{input,timing});
  if(mode==='speech')await save(dest+'/voice.wav',Buffer.from(input.speech.audioDataUrl.split(',')[1],'base64'));
  const report={id,key:id+'-'+mode,mode,frames:frameCount,fps,source:spec.source,personality:spec.personality,pivot,eyeBounds,eyePixels,blinkStarts:spec.blinkStarts,blinkClosedFrames:spec.blinkClosedFrames,originalMouthArtAndSpeechUnchanged:true,standingBodyCel:true,articulatedStateRetained:true,groundReferenceY:bottom,maxPixelY,audioDigest:input.speech?.audioDigest??null,qualification:'UNKNOWN',frameLedger:ledger};
  await save(dest+'/report.json',report);all.push({...report,frameLedger:undefined});console.log(JSON.stringify({...report,frameLedger:undefined}));
 }
 await save(folder+'/construction.json',{id,canonicalFile,canonicalDigest:node.byteDigest(Buffer.from(canonicalSvg)),blinkFile,blinkDigest:node.byteDigest(Buffer.from(blinkSvg)),eyeSvgDigest:node.byteDigest(Buffer.from(eyeSvg+'\n')),eyeBounds,eyePixels,pivot,quacksterCorrection:id==='quackster'?'Canonical pupil masks 1180/1181 with a two-pixel margin on both axes; light face color interpolated between neighbouring actual backing samples. Original native eyelid strokes composited over this bounded wash. eyes-closed.png is authoritative; eyes-closed.svg preserves the earlier flat-color construction for comparison.':null});
}
await save(out+'/report.json',all);
