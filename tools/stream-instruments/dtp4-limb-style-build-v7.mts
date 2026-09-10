// PROVES: Identical accepted speech and face assets reach shared playback with two explicit limb timing and appearance profiles.
// PAID-FAILURE: Standing-cel hides the retained limb pieces; moving its bones alone renders a motionless arm.
// proven-at: rodriveracom/ducktyper@fbc2086f
import {readFile,writeFile,mkdir} from 'node:fs/promises';
import {createRequire} from 'node:module';
import {pathToFileURL} from 'node:url';
import {execFileSync} from 'node:child_process';
import assert from 'node:assert/strict';
const [code,source,profileFile,out]=process.argv.slice(2);assert(out);await mkdir(out);
const sharp=createRequire(code+'/packages/rigging/package.json')('sharp');
const ep=await import(pathToFileURL(code+'/packages/episode-ir/src/index.ts').href);
const rig=await import(pathToFileURL(code+'/packages/rigging/src/index.ts').href);
const node=await import(pathToFileURL(code+'/packages/rigging/src/node/index.ts').href);
const json=async f=>JSON.parse(await readFile(f,'utf8'));
const save=async(f,v)=>writeFile(f,typeof v==='string'||Buffer.isBuffer(v)?v:JSON.stringify(v,null,2)+'\n',{flag:'wx'});
const pin=async f=>({file:f,digest:node.byteDigest(await readFile(f))});
const profiles=await json(profileFile),fps=profiles.fps,all=[];
function envelope(phase){
 const beats=profiles.phaseBeats;
 for(let i=1;i<beats.length;i++){const[a,av]=beats[i-1],[b,bv]=beats[i];if(phase<=b){const u=Math.max(0,(phase-a)/(b-a)),e=u*u*(3-2*u);return av+(bv-av)*e;}}
 return 0;
}
for(const spec of profiles.characters)for(const mode of profiles.modes){
 const sourceFile=source+'/'+spec.id+'/'+mode+'/moment.json',original=await json(sourceFile);
 const timing=structuredClone(original.timing);
 if(mode==='speech'){const accepted=await json(source+'/../../dtp4-20260909/'+spec.id+'-hud-final-v1/scene.json');timing.audio=accepted.moment.audio;}
 else timing.audio={kind:'hold',durationMs:timing.durationMs};
 const N=Math.round(timing.durationMs*fps/1000);
 for(const style of profiles.styles){
  const key=spec.id+'-'+mode+'-'+style,dest=out+'/'+key;await mkdir(dest);await mkdir(dest+'/stills');
  const input=structuredClone(original.input),p=input.production,a=p.actors[0],end=p.delivery.interval[1],step=p.ticksPerSecond/fps;
  assert(Number.isSafeInteger(step));p.id=key;p.revision++;a.rig.revision++;
  const construction=a.visuals.regions.find(r=>r.id==='construction');assert(construction);
  construction.initialStateRef='pieces';construction.material.jointStyle=style==='cutout'?'authored-edge':'concealed-overlap';
  const limbs=a.rig.parts.filter(part=>part.bone==='proximal'||part.bone==='wrist').map(part=>part.id);assert.equal(limbs.length,2);
  const transfers=[];
  const inside=(x,y,poly)=>{let yes=false;for(let i=0,j=poly.length-1;i<poly.length;j=i++){const aa=poly[i],bb=poly[j];if((aa[1]>y)!==(bb[1]>y)&&x<(bb[0]-aa[0])*(y-aa[1])/(bb[1]-aa[1])+aa[0])yes=!yes;}return yes;};
  for(const [index,transfer] of [...(spec.ownershipTransfers??[]),...(spec.sourceOverlaps??[]).map(t=>({...t,overlap:true}))].entries()){
   const activeDrawing=part=>a.visuals.drawings.find(d=>d.id===construction.states.find(s=>s.id==='pieces').parts.find(p=>p.partRef===part).drawingRef);
   const from=activeDrawing(transfer.from),to=activeDrawing(transfer.to);assert(from&&to);
   const asset=d=>input.rasterAssets.find(r=>r.assetRef===d.assetRef);
   const decode=async d=>sharp(Buffer.from(asset(d).dataUrl.split(',')[1],'base64')).ensureAlpha().raw().toBuffer();
   const fromRaw=await decode(from),toRaw=await decode(to),beforeFrom=Buffer.from(fromRaw),beforeTo=Buffer.from(toRaw);let count=0;
   for(let y=0;y<1024;y++)for(let x=0;x<1024;x++){const at=(y*1024+x)*4;if(fromRaw[at+3]&&inside(x+.5,y+.5,transfer.polygon)){if(transfer.overlap&&(fromRaw[at+3]!==255||toRaw[at+3]!==0))continue;assert.equal(toRaw[at+3],0,'Transfer recipient already paints this source pixel');fromRaw.copy(toRaw,at,at,at+4);if(!transfer.overlap)fromRaw.fill(0,at,at+4);count++;}}
   assert(count>0);
   // This is ownership transfer, not new paint: exactly one owner and identical RGBA at every moved pixel.
   for(let at=0;at<fromRaw.length;at+=4)if(!fromRaw.subarray(at,at+4).equals(beforeFrom.subarray(at,at+4))){assert.equal(beforeTo[at+3],0);assert(toRaw.subarray(at,at+4).equals(beforeFrom.subarray(at,at+4)));}
   for(const [drawing,raw] of [[from,fromRaw],[to,toRaw]]){
    const bytes=await sharp(raw,{raw:{width:1024,height:1024,channels:4}}).png().toBuffer(),ref=spec.id+'-limb-study-'+index+'-'+drawing.partRef,digest=node.byteDigest(bytes);
    input.rasterAssets.push({assetRef:ref,digest,dataUrl:'data:image/png;base64,'+bytes.toString('base64')});a.visuals.drawings.push({...drawing,id:ref,assetRef:ref,assetDigest:digest});
    construction.states.find(s=>s.id==='pieces').parts.find(p=>p.partRef===drawing.partRef).drawingRef=ref;
    const part=a.rig.parts.find(p=>p.id===drawing.partRef);part.assetRef=ref;part.assetDigest=digest;
   }
   transfers.push({...transfer,pixelsMoved:count,exactSourcePixelConservation:true,opaqueSourceOverlap:!!transfer.overlap});
  }

  if(style==='cutout')for(const drawing of a.visuals.drawings)if(limbs.includes(drawing.partRef))drawing.paperAppearance=profiles.cutoutAppearance;
  const poses=Array.from({length:N+1},(_,frame)=>{
   const exposed=style==='cutout'?Math.floor(frame/2)*2:frame;
   const lag=style==='cutout'?3:1;
   return{frame,tick:frame*step,proximal:spec.proximalRad*envelope(exposed/(N-1)),wrist:spec.wristRad*envelope(Math.max(0,exposed-lag)/(N-1))};
  });
  // Exact final rest is visible before the half-open scene ends.
  for(const pose of poses)if(pose.frame>=Math.ceil(.96*(N-1))){pose.proximal=0;pose.wrist=0;}
  a.performances.push({id:'limb-style',interval:[0,end],segments:[{id:'gesture',kind:'play',destination:[0,end],sourceTrim:[0,end],rate:{num:'1',den:'1'},repeatCount:1}],tracks:['proximal','wrist'].map(bone=>({id:bone+'-gesture',bone,channel:'rotationDelta',rotationChannelRef:bone+'-rotation',operation:'replace',weight:1,priority:30,interpolation:'stepAfter',keys:poses.map(pose=>({id:'pose-'+pose.frame,tick:pose.tick,value:[pose[bone]]}))})),constraints:[],events:[{id:'start',kind:'boundary',edge:'start'},{id:'end',kind:'boundary',edge:'end'}],intervals:[]});
  assert.deepEqual(input.speech,original.input.speech);for(const asset of original.input.rasterAssets)assert.deepEqual(input.rasterAssets.find(r=>r.assetRef===asset.assetRef),asset);
  assert.deepEqual(a.performances.find(p=>p.id==='standing-life'),original.input.production.actors[0].performances.find(p=>p.id==='standing-life'));
  const scene={schemaVersion:'ducktyper-articulated-scene/1',experimentalArticulated:true,width:1024,height:1024,fps,moment:{id:key,...timing,articulated:input}};
  const {playback,durationInFrames}=await ep.createArticulatedScenePlayback(scene);assert.equal(durationInFrames,N);
  const admitted=ep.admitArticulatedMoment(input,timing,scene);
  const baseline=ep.admitArticulatedMoment(original.input,timing,scene);
  const stills=[...new Set([0,...[.18,.38,.49,.68,.81].map(t=>Math.round(t*(N-1))),N-1])];
  const ledger=[];
  for(let f=0;f<N;f++){
   const resolved=rig.resolveFrame(admitted.production,rig.tick(f*step));
   const actor=resolved.actors[0],originalActor=rig.resolveFrame(baseline.production,rig.tick(f*step)).actors[0];
   for(const part of ['face','eyes'])assert.deepEqual(actor.parts.find(p=>p.id===part),originalActor.parts.find(p=>p.id===part),'Approved facial channel changed');
   assert.deepEqual(actor.boneMatrices.body,originalActor.boneMatrices.body);
   assert.equal(actor.parts.filter(p=>limbs.includes(p.id)&&p.visible).length,2);
   for(const id of ['proximal','wrist']){const m=actor.boneMatrices[id];assert(Math.abs(m[0]*m[3]-m[1]*m[2]-1)<1e-10,'Limb must stay rigid');}
   ledger.push({frame:f,tick:f*step,...poses[f],resolvedDigest:node.byteDigest(Buffer.from(JSON.stringify(resolved))),limbMatrices:Object.fromEntries(limbs.map(id=>[id,actor.parts.find(p=>p.id===id).attachmentToDelivery]))});
   if(stills.includes(f)){
    const sample=playback.sample(f);assert(sample);const svg=sample.svg;
    const bytes=await sharp(Buffer.from(svg)).png().toBuffer();
    const raw=await sharp(bytes).ensureAlpha().raw().toBuffer();let minX=1024,minY=1024,maxX=-1,maxY=-1;
    for(let y=0;y<1024;y++)for(let x=0;x<1024;x++)if(raw[(y*1024+x)*4+3]>=128){minX=Math.min(minX,x);minY=Math.min(minY,y);maxX=Math.max(maxX,x);maxY=Math.max(maxY,y);}
    assert(minX>0&&minY>0&&maxX<1023&&maxY<1023,'Paint clipped at '+key+' frame '+f);
    const file='stills/'+String(f).padStart(6,'0')+'.png';await save(dest+'/'+file,bytes);ledger[f].still={file,digest:node.byteDigest(bytes),paintBounds:[minX,minY,maxX,maxY]};
   }
  }
  assert.equal(playback.sample(N),null);
  for(const f of [N-1,0,stills[2],0]){const frame=rig.resolveFrame(admitted.production,rig.tick(f*step));assert.equal(node.byteDigest(Buffer.from(JSON.stringify(frame))),ledger[f].resolvedDigest);}
  await save(dest+'/scene.json',scene);await save(dest+'/moment.json',{input,timing});
  const report={key,id:spec.id,label:spec.label,mode,style,intent:spec.intent,frames:N,fps,source:await pin(sourceFile),profiles:await pin(profileFile),approvedSpeechAndOriginalRasterBytesRetained:true,ownershipTransfers:transfers,approvedStandingTracksUnchanged:true,approvedFacialResolvedChannelsExactEveryFrame:true,rigidLimbTransforms:true,entryAndExitRest:true,qualification:'UNKNOWN',stills,frameLedger:ledger};
  await save(dest+'/report.json',report);all.push({...report,frameLedger:undefined});console.log(JSON.stringify({key,frames:N,stills,qualification:'UNKNOWN'}));
 }
}
await save(out+'/report.json',{created:new Date().toISOString(),codeHead:execFileSync('git',['rev-parse','HEAD'],{cwd:code,encoding:'utf8'}).trim(),source,profiles:await pin(profileFile),sequences:all});
