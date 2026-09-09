// PROVES: Prepared facial parts reach the shared speech resolver and actual EpisodeComposition props with pinned existing audio.
// PAID-FAILURE: Source sheets alone do not prove wiring, outside-face preservation or complete moving contours.
// proven-at: rodriveracom/ducktyper@85631309e04b3153f971aaefb77149a5d17ebe43
import {readFile,writeFile,mkdir} from 'node:fs/promises';
import {createRequire} from 'node:module';
import {pathToFileURL} from 'node:url';
import path from 'node:path';
import assert from 'node:assert/strict';
const [code,media,prepared,out]=process.argv.slice(2);assert(code&&media&&prepared&&out);
const sharp=createRequire(code+'/packages/rigging/package.json')('sharp');
const node=await import(pathToFileURL(code+'/packages/rigging/src/node/index.ts').href);
const rig=await import(pathToFileURL(code+'/packages/rigging/src/index.ts').href);
const ep=await import(pathToFileURL(code+'/packages/episode-ir/src/index.ts').href);
const {buildDebugSummary}=await import(pathToFileURL(code+'/packages/episode-compiler/src/stages/06-debug-summary.ts').href);
const readJson=async f=>JSON.parse(await readFile(f,'utf8'));
const inside=(x,y,p)=>{let yes=false;for(let i=0,j=p.length-1;i<p.length;j=i++){const a=p[i],b=p[j];if((a[1]>y)!==(b[1]>y)&&x<(b[0]-a[0])*(y-a[1])/(b[1]-a[1])+a[0])yes=!yes;}return yes;};
await mkdir(out);const report=[];
for(const id of ['mator']){
 const recipe=await readJson(prepared+'/'+id+'/receipt.json');
 const old=await readJson(media+'/cast-speech-demo-v1/'+id+'/moment.json');
 const prior=media+'/paper-construction-comparison-v2/'+id+'/B';
 const priorProduction=await readJson(prior+'/production.json'),inventory=await readJson(prior+'/assets.json');
 const sourceRemainder=await sharp(prior+'/'+inventory.assets[0].file).ensureAlpha().raw().toBuffer();
 const fullBase=await sharp(prepared+'/'+id+'/base.png').ensureAlpha().raw().toBuffer();
 const body=Buffer.from(sourceRemainder),plate=Buffer.alloc(body.length),allowed=new Uint8Array(1024*1024);
 const polygon=recipe.polygon;
 for(let y=0;y<1024;y++)for(let x=0;x<1024;x++){
  const i=y*1024+x;
  if(inside(x+.5,y+.5,polygon)){fullBase.copy(plate,i*4,i*4,i*4+4);body.fill(0,i*4,i*4+4);allowed[i]=1;}
  if(id==='quackster'&&x>=302&&x<590&&y>=251&&y<469)allowed[i]=1;
 }
 const bodyPng=await sharp(body,{raw:{width:1024,height:1024,channels:4}}).png().toBuffer();
 const platePng=await sharp(plate,{raw:{width:1024,height:1024,channels:4}}).png().toBuffer();
 const baseline=await sharp(Buffer.from(rig.renderResolvedSvg(rig.resolveFrame(priorProduction,rig.tick(0)),await node.loadRasterInventory(prior+'/assets.json')))).ensureAlpha().raw().toBuffer();
 for(const variant of recipe.variants){
  const key=id+'-'+Math.round(variant.scale*100),dest=path.join(out,key);await mkdir(dest);await mkdir(dest+'/frames');
  const input=structuredClone(old.input),timing=structuredClone(old.timing),p=input.production,actor=p.actors[0];
  p.id=key+'-complete-facial-speech';p.revision++;
  const bindings=[];
  const bind=(assetRef,bytes)=>{const digest=node.byteDigest(bytes);bindings.push({assetRef,digest,dataUrl:'data:image/png;base64,'+bytes.toString('base64')});return digest;};
  for(const item of inventory.assets){
   const bytes=item===inventory.assets[0]?bodyPng:await readFile(prior+'/'+item.file);
   const digest=bind(item.assetRef,bytes);
   for(const part of [...actor.rig.parts,...actor.visuals.drawings])if(part.assetRef===item.assetRef)part.assetDigest=digest;
  }
  const faceRefs=['default','mouth-closed','mouth-mid','mouth-wide'];
  const cellByState={default:0,'mouth-closed':0,'mouth-mid':1,'mouth-wide':2};
  const mouthRegion=actor.visuals.regions.find(r=>r.id==='mouth');
  const registration=recipe.contact;
  for(const state of faceRefs){
   const file=variant.files.find(f=>f.cell===cellByState[state]);const bytes=await readFile(prepared+'/'+id+'/'+file.file);assert.equal(node.byteDigest(bytes),file.digest);
   const assetRef=id+'-face-'+state,digest=bind(assetRef,bytes);
   const drawing=actor.visuals.drawings.find(d=>d.assetRef===assetRef);assert(drawing);drawing.assetDigest=digest;drawing.contacts=[{id:'speech-registration',point:registration}];
   for(const part of actor.rig.parts)if(part.assetRef===assetRef)part.assetDigest=digest;
  }
  // Admit the fourth generated shape even when this preserved three-level amplitude clip does not select it.
  const extraState='rest-reference',extraCell=3;
  const extraFile=variant.files.find(f=>f.cell===extraCell),extraBytes=await readFile(prepared+'/'+id+'/'+extraFile.file);
  const extraRef=id+'-face-'+extraState,extraDigest=bind(extraRef,extraBytes);
  actor.visuals.drawings.push({id:extraRef,partRef:'face',bone:'body',attachment:[1,0,0,1,0,0],assetRef:extraRef,assetDigest:extraDigest,width:1024,height:1024,contacts:[{id:'speech-registration',point:registration}]});
  mouthRegion.states.push({id:extraState,representation:'cel',parts:[{partRef:'face',visible:true,drawingRef:extraRef}]});mouthRegion.contactIds=['speech-registration'];
  const plateRef=id+'-face-support',plateDigest=bind(plateRef,platePng);
  actor.rig.parts.push({id:'face-support',role:'face-base',kind:'rigid-raster',bone:'body',attachment:[1,0,0,1,0,0],assetRef:plateRef,assetDigest:plateDigest,width:1024,height:1024,drawOrder:998,visible:true,fill:'#00000000'});
  actor.visuals.drawings.push({id:plateRef,partRef:'face-support',bone:'body',attachment:[1,0,0,1,0,0],assetRef:plateRef,assetDigest:plateDigest,width:1024,height:1024,contacts:[]});
  actor.visuals.regions.push({id:'face-support',partRefs:['face-support'],contactIds:[],initialStateRef:'fixed',boundaryTransition:{kind:'pose-cut',reason:'Prepared registered face plate'},material:{kind:'paper-cutout',jointStyle:'unspecified',deformation:'rigid',maxStretchRatio:1,maxShearCosine:0},states:[{id:'fixed',representation:'cel',parts:[{partRef:'face-support',visible:true,drawingRef:plateRef}]}]});
  const faceIndex=p.composition.initialOrder.findIndex(a=>a.partRef==='face');assert(faceIndex>=0);p.composition.initialOrder.splice(faceIndex,0,{actorRef:id,partRef:'face-support'});
  input.rasterAssets=bindings;
  input.speech.alignment.provenance+=' Native vector mouth revision after operator verdict; fixed registered face-support plate; current canonical audio/exposure times retained; no phoneme or aesthetic acceptance claim.';
  assert.deepEqual(input.speech.alignment.exposures,old.input.speech.alignment.exposures);
  assert.equal(input.speech.audioDigest,old.input.speech.audioDigest);
  const stateMap={default:'shutter-rest','mouth-closed':'shutter-closed','mouth-mid':'shutter-half','mouth-wide':'shutter-open','rest-reference':'shutter-reference'};
  mouthRegion.id='mechanical-shutter';
  for(const state of mouthRegion.states)state.id=stateMap[state.id]??state.id;
  actor.rig.parts.find(part=>part.id==='face').role='mechanical-speaker';
  function renameReferences(value){if(!value||typeof value!=='object')return;for(const [key,item] of Object.entries(value)){if(key==='regionRef'&&item==='mouth')value[key]='mechanical-shutter';else if(['stateRef','initialStateRef','restStateRef'].includes(key)&&typeof item==='string'&&stateMap[item])value[key]=stateMap[item];else renameReferences(item);}}
  renameReferences(input);
  input.speech.alignment.provenance='Operator-defined 1950s robot mechanical shutter. Fixed rim, rigid retracting metal plate and dark speaker grille. Existing amplitude-derived exposure intervals retained with shutter state names; no organic mouth anatomy or phoneme alignment.';
  assert.deepEqual(input.speech.alignment.exposures.map(e=>[e.startMs,e.endMs,e.stateRef]),old.input.speech.alignment.exposures.map(e=>[e.startMs,e.endMs,stateMap[e.stateRef]]));
  const profile={width:1024,height:1024,fps:12,experimentalArticulated:true};
  const playback=await ep.createArticulatedPlayback(input,timing,profile);
  const frameCount=Math.round(timing.durationMs*12/1000),frames=[];let outsideChanges=0;
  for(let frame=0;frame<frameCount;frame++){
   const sample=playback.sample(frame);assert(sample);const bytes=await sharp(Buffer.from(sample.svg)).png().toBuffer();
   const rgba=await sharp(bytes).ensureAlpha().raw().toBuffer();
   let outside=0;for(let i=0;i<allowed.length;i++)if(!allowed[i]&&[0,1,2,3].some(c=>rgba[i*4+c]!==baseline[i*4+c]))outside++;
   outsideChanges+=outside;
   if(outside){const deltas=[];for(let i=0;i<allowed.length;i++)if(!allowed[i]&&[0,1,2,3].some(c=>rgba[i*4+c]!==baseline[i*4+c]))deltas.push({x:i%1024,y:Math.floor(i/1024),prior:[...baseline.subarray(i*4,i*4+4)],next:[...rgba.subarray(i*4,i*4+4)]});await writeFile(dest+'/outside-deltas.json',JSON.stringify(deltas,null,2));await writeFile(dest+'/failed-frame.png',bytes);}
   assert.equal(outside,0,'Non-facial baseline pixels changed');
   const file=String(frame).padStart(6,'0')+'.png';await writeFile(dest+'/frames/'+file,bytes,{flag:'wx'});frames.push({file,bytes:bytes.length,digest:node.byteDigest(bytes)});
  }
  assert.equal(playback.sample(frameCount),null);
  const template=await readJson(code+'/.llm/rigging/cast-consumer-v1/'+id+'.props.json');
  template.episode.moments[0].articulated=input;template.episode.debug=buildDebugSummary(template.episode);
  await writeFile(dest+'/props.json',JSON.stringify(template)+'\n',{flag:'wx'});
  await writeFile(dest+'/moment.json',JSON.stringify({input,timing},null,2)+'\n',{flag:'wx'});
  await writeFile(dest+'/voice.wav',Buffer.from(input.speech.audioDataUrl.split(',')[1],'base64'),{flag:'wx'});
  const record={key,id,scale:variant.scale,frames:frameCount,outsideChanges,allowedRegion:{polygon,additionalBeakEnvelope:id==='quackster'?[302,251,590,469]:null},audioDigest:input.speech.audioDigest,
   exposureTimingUnchanged:true,parts:actor.rig.parts.map(p=>p.id),faceRegistration:registration,qualification:'UNKNOWN',frameLedger:frames};
  await writeFile(dest+'/report.json',JSON.stringify(record,null,2)+'\n',{flag:'wx'});report.push(record);console.log(JSON.stringify({key,frames:frameCount,outsideChanges}));
 }
}
await writeFile(out+'/report.json',JSON.stringify(report,null,2)+'\n',{flag:'wx'});
