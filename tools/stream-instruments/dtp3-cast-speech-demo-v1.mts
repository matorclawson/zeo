// PROVES: Canonical body pixels remain fixed while localized registered mouth cels play against real pinned audio.
// PAID-FAILURE: Whole-body mouth variants alter Quackster arm pose and placeholder timing can truncate actual voice.
// proven-at: pending native cast playback verification
import {readFile,writeFile,mkdir} from 'node:fs/promises';
import {createRequire} from 'node:module';
import {spawnSync} from 'node:child_process';
import {pathToFileURL} from 'node:url';
import path from 'node:path';
import assert from 'node:assert/strict';
const [codeRoot,mediaRoot,out]=process.argv.slice(2);assert(codeRoot&&mediaRoot&&out);
const sharp=createRequire(codeRoot+'/packages/rigging/package.json')('sharp');
const rig=await import(pathToFileURL(codeRoot+'/packages/rigging/src/index.ts').href);
const node=await import(pathToFileURL(codeRoot+'/packages/rigging/src/node/index.ts').href);
const episode=await import(pathToFileURL(codeRoot+'/packages/episode-ir/src/index.ts').href);
const {inspectPcmWave}=await import(pathToFileURL(codeRoot+'/packages/episode-ir/src/articulated-audio.ts').href);
const source=JSON.parse(await readFile(codeRoot+'/packages/assets/public/episodes/902-fixture-attention-video-overlay.ir.json','utf8'));
const areas={mator:[478,218,676,307],profrod:[463,342,638,450],quackster:[298,262,572,449]};
const phase=['default','mouth-closed','mouth-mid','mouth-wide'];
await mkdir(out);const records=[];
for(const id of ['mator','profrod','quackster']) {
 const dest=path.join(out,id);await mkdir(dest);await mkdir(dest+'/frames');await mkdir(dest+'/preview-frames');
 const audio=source.moments.find((m:any)=>m.audio.speaker===id).audio;
 const mp3='/Users/rodbot/Documents/SA_Media/'+audio.audioFile;const sourceAudio=await readFile(mp3);
 const wavPath=dest+'/voice.wav';const transcode=spawnSync('ffmpeg',['-v','error','-nostdin','-i',mp3,'-ac','1','-ar','48000','-c:a','pcm_s16le',wavPath],{encoding:'utf8'});assert.equal(transcode.status,0,transcode.stderr);
 const wav=await readFile(wavPath);const seconds=inspectPcmWave(wav);const durationMs=Math.ceil(seconds*1000);const frameCount=Math.ceil(durationMs*12/1000);const durationTicks=frameCount*4000;
 // Render-bound duration must land on the episode's integral millisecond and frame grid.
 const gridFrames=Math.ceil(frameCount/3)*3;const momentDurationMs=gridFrames*1000/12;
 const prior=path.join(mediaRoot,'paper-construction-comparison-v2',id,'B');
 const p=JSON.parse(await readFile(prior+'/production.json','utf8'));p.id=id+'-registered-face-speech';p.delivery.interval=[0,gridFrames*4000];
 const actor=p.actors[0];for(const perf of actor.performances)for(const track of perf.tracks)for(const key of track.keys)key.value=[0];
 const inv=JSON.parse(await readFile(prior+'/assets.json','utf8'));const rasterAssets=[];
 const remainder=await sharp(prior+'/'+inv.assets[0].file).ensureAlpha().raw().toBuffer();const [x0,y0,x1,y1]=areas[id];const refs=[];
 for(const state of phase){const png=await readFile(path.join(mediaRoot,'cast-facial-recon-v1',id+'-'+state+'.png'));const raw=await sharp(png).ensureAlpha().raw().toBuffer();const region=Buffer.alloc(raw.length);for(let y=y0;y<y1;y++)for(let x=x0;x<x1;x++){const i=(y*1024+x)*4;raw.copy(region,i,i,i+4);if(state==='default')remainder.fill(0,i,i+4);}
  const bytes=await sharp(region,{raw:{width:1024,height:1024,channels:4}}).png().toBuffer();const assetRef=id+'-face-'+state;const digest=node.byteDigest(bytes);await writeFile(path.join(dest,assetRef+'.png'),bytes,{flag:'wx'});refs.push({state,assetRef,digest});rasterAssets.push({assetRef,digest,dataUrl:'data:image/png;base64,'+bytes.toString('base64')});
 }
 for(const [index,item] of inv.assets.entries()){const bytes=index===0?await sharp(remainder,{raw:{width:1024,height:1024,channels:4}}).png().toBuffer():await readFile(prior+'/'+item.file);const digest=node.byteDigest(bytes);await writeFile(path.join(dest,item.file),bytes,{flag:'wx'});rasterAssets.push({assetRef:item.assetRef,digest,dataUrl:'data:image/png;base64,'+bytes.toString('base64')});for(const part of [...actor.rig.parts,...actor.visuals.drawings])if(part.assetRef===item.assetRef)part.assetDigest=digest;}
 const base=refs[0];actor.rig.parts.push({id:'face',role:'mouth',kind:'rigid-raster',bone:'body',attachment:[1,0,0,1,0,0],assetRef:base.assetRef,assetDigest:base.digest,width:1024,height:1024,drawOrder:999,visible:true,fill:'#00000000'});
 for(const ref of refs)actor.visuals.drawings.push({id:ref.assetRef,partRef:'face',bone:'body',attachment:[1,0,0,1,0,0],assetRef:ref.assetRef,assetDigest:ref.digest,width:1024,height:1024,contacts:[]});
 actor.visuals.regions.push({id:'mouth',partRefs:['face'],contactIds:[],initialStateRef:'default',boundaryTransition:{kind:'pose-cut',reason:'Paper mouth exposure'},material:{kind:'paper-cutout',jointStyle:'unspecified',deformation:'rigid',maxStretchRatio:1,maxShearCosine:0},states:refs.map(ref=>({id:ref.state,representation:'cel',parts:[{partRef:'face',visible:true,drawingRef:ref.assetRef}]}))});p.composition.initialOrder.push({actorRef:id,partRef:'face'});
 // Amplitude-derived proposal, explicitly not phonetic alignment. Read actual PCM data chunk.
 let offset=12,dataStart=0,dataEnd=0;while(offset<wav.length){const n=wav.readUInt32LE(offset+4);if(wav.toString('ascii',offset,offset+4)==='data'){dataStart=offset+8;dataEnd=dataStart+n;break;}offset+=8+n+n%2;}assert(dataStart);
 const exposures=[];for(let startMs=0;startMs<durationMs;startMs+=100){const endMs=Math.min(durationMs,startMs+100);let energy=0,count=0;for(let pos=dataStart+Math.floor(startMs*48)*2;pos<Math.min(dataEnd,dataStart+Math.floor(endMs*48)*2);pos+=2){const value=wav.readInt16LE(pos)/32768;energy+=value*value;count++;}const rms=Math.sqrt(energy/Math.max(1,count));const stateRef=rms<.018?'mouth-closed':rms<.085?'mouth-mid':'mouth-wide';exposures.push({startMs,endMs,stateRef,label:'100ms amplitude proposal; no phoneme claim'});}
 const speech={actorRef:id,regionRef:'mouth',speaker:id,audioFile:'voice.wav',audioDigest:node.byteDigest(wav),audioDataUrl:'data:audio/wav;base64,'+wav.toString('base64'),durationMs,text:audio.text,restStateRef:'default',alignment:{method:'authored-exposures',provenance:'Existing voice MP3 decoded by FFmpeg to 48k mono PCM. 100ms RMS thresholds 0.018 and 0.085 propose exposures; no word or phoneme alignment available. Localized mouth rectangles are authored candidates, not independent anatomical masks.',wordTimings:[],exposures}};
 const input={schemaVersion:'ducktyper-episode-articulated/1',intent:'EXPERIMENTAL',qualification:'UNKNOWN',castOwnership:'whole-moment',production:p,rasterAssets,speech};const timing={startMs:0,endMs:momentDurationMs,durationMs:momentDurationMs,characters:[],audio:{kind:'speech',speaker:id,audioFile:'voice.wav',durationMs,text:audio.text,wordTimings:[]}};
 const admitted=episode.admitArticulatedMoment(input,timing,{width:1024,height:1024,fps:12,experimentalArticulated:true});const playback=await episode.createArticulatedPlayback(input,timing,{width:1024,height:1024,fps:12,experimentalArticulated:true});
 await writeFile(dest+'/moment.json',JSON.stringify({input,timing},null,2)+'\n',{flag:'wx'});await writeFile(dest+'/lowered-production.json',JSON.stringify(admitted.production,null,2)+'\n',{flag:'wx'});
 let first;const selected=[];
 for(let frame=0;frame<gridFrames;frame++){const sample=playback.sample(frame);assert(sample);const svg=sample.svg;const png=await sharp(Buffer.from(svg)).png().toBuffer();const name=String(frame).padStart(6,'0');await writeFile(dest+'/frames/'+name+'.png',png,{flag:'wx'});if(frame===0)first=svg;await sharp(png).flatten({background:'#555555'}).resize(512,512).png().toFile(dest+'/preview-frames/'+name+'.png');if(frame<12)selected.push({input:await sharp(png).resize(256,256).png().toBuffer(),left:frame%4*256,top:Math.floor(frame/4)*256});}
 assert.equal(playback.sample(0).svg,first);assert.equal(playback.sample(gridFrames),null);
 await sharp({create:{width:1024,height:768,channels:4,background:'#555555'}}).composite(selected).png().toFile(dest+'/first-second.png');
 const video=spawnSync('ffmpeg',['-v','error','-nostdin','-framerate','12','-i',dest+'/preview-frames/%06d.png','-i',wavPath,'-c:v','libx264','-crf','18','-pix_fmt','yuv420p','-c:a','aac','-shortest',dest+'/speech-preview.mp4'],{encoding:'utf8'});assert.equal(video.status,0,video.stderr);
 records.push({id,sourceAudio:mp3,sourceAudioDigest:node.byteDigest(sourceAudio),staleFixtureDurationMs:audio.durationMs,actualPcmDurationMs:seconds*1000,boundDurationMs:durationMs,momentDurationMs,frames:gridFrames,mouthRectangle:areas[id],qualification:'UNKNOWN',alignment:'amplitude-only candidate, not lip-sync acceptance',video:'speech-preview.mp4'});
}
await writeFile(out+'/report.json',JSON.stringify({records},null,2)+'\n',{flag:'wx'});console.log(JSON.stringify(records));
