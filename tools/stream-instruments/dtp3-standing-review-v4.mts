// PROVES: All cast standing and speech pictures use exact shared-renderer SVGs with deduplicated raster definitions and audio clocks.
// PAID-FAILURE: Grey video requires a decoder-independent review path; encoding every moving PNG would create an oversized local player.
// proven-at: rodriveracom/ducktyper@85631309e04b3153f971aaefb77149a5d17ebe43
import {readFile,writeFile,mkdir} from 'node:fs/promises';
import {pathToFileURL} from 'node:url';
import assert from 'node:assert/strict';
import {createHash} from 'node:crypto';
const [code,source,out]=process.argv.slice(2);await mkdir(out);
const ep=await import(pathToFileURL(code+'/packages/episode-ir/src/index.ts').href);
const hash=b=>createHash('sha256').update(b).digest('hex'),json=async p=>JSON.parse(await readFile(p,'utf8'));
const assets=[],assetIndex=new Map(),clips={},evidence=[];
for(const id of ['mator','profrod','quackster']){
 clips[id]={};
 for(const mode of ['idle','speech']){
  const folder=source+'/'+id+'/'+mode,{input,timing}=await json(folder+'/moment.json'),report=await json(folder+'/report.json');
  const playback=await ep.createArticulatedPlayback(input,timing,{width:1024,height:1024,fps:12,experimentalArticulated:true});
  const frames=[];for(let f=0;f<report.frames;f++){
   const svg=playback.sample(f).svg;
   const compact=svg.replace(/<image width="([^"]+)" height="([^"]+)" transform="([^"]+)" href="([^"]+)"\/>/g,(_,w,h,transform,url)=>{
    const key=hash(url)+'-'+w+'-'+h;let index=assetIndex.get(key);if(index===undefined){index=assets.length;assetIndex.set(key,index);assets.push({id:'paint-'+index,w,h,url});}
    return '<use transform="'+transform+'" href="#paint-'+index+'"/>';
   });
   const expanded=compact.replace(/<use transform="([^"]+)" href="#paint-(\d+)"\/>/g,(_,transform,n)=>{const a=assets[Number(n)];return '<image width="'+a.w+'" height="'+a.h+'" transform="'+transform+'" href="'+a.url+'"/>';});
   assert.equal(expanded,svg,'Deduplication must round-trip to exact shared SVG bytes');
   frames.push(compact);evidence.push({id,mode,frame:f,sharedSvgSha256:hash(svg),compactSha256:hash(compact)});
  }
  clips[id][mode]={frames,fps:12,frameCount:report.frames,report:{eyeBounds:report.eyeBounds,blinkStarts:report.blinkStarts,personality:report.personality},audio:input.speech?.audioDataUrl??null};
 }
}
const defs='<svg width="0" height="0" aria-hidden="true" style="position:absolute"><defs>'+assets.map(a=>'<image id="'+a.id+'" width="'+a.w+'" height="'+a.h+'" href="'+a.url+'"/>').join('')+'</defs></svg>';
const cards=['mator','profrod','quackster'].map(id=>'<section id="'+id+'"><h2>'+({mator:'Mator',profrod:'ProfRod',quackster:'Quackster'})[id]+'</h2><div class="stage">'+clips[id].idle.frames[0]+'</div><p>'+clips[id].idle.report.personality+'.</p><div class="buttons"><button class="speak" disabled>Hear '+id+'</button><button class="idle">Standing</button><button class="blink">Inspect blink</button><button class="next">Next frame</button></div><audio controls preload="auto"></audio><label>Frame <input class="scrub" aria-label="'+id+' frame" type="range" min="0" max="143" value="0"></label><p class="status" role="status">Loading artwork…</p></section>').join('');
const script=`const clips=${JSON.stringify(clips)};window.reviewClips=clips;
const ids=['mator','profrod','quackster'];const state={running:false,elapsed:0,started:0,sequence:[],cards:{}};window.reviewState=state;
const clock=()=>state.elapsed+(state.running?(performance.now()-state.started)/1000:0);
function display(id,mode,frame){const s=state.cards[id],c=clips[id][mode];frame=Math.max(0,Math.min(c.frameCount-1,frame));s.mode=mode;s.frame=frame;s.stage.innerHTML=c.frames[frame];s.stage.dataset.mode=mode;s.stage.dataset.frame=frame;s.scrub.max=c.frameCount-1;s.scrub.value=frame;s.status.textContent=(mode==='speech'?'Speaking':'Standing')+' · frame '+frame+' / '+(c.frameCount-1);}
window.showReviewFrame=(id,mode,frame)=>{pauseAll();state.cards[id].inspection=true;if(mode==='speech')state.cards[id].audio.currentTime=(frame+.05)/12;else state.elapsed=frame/12;display(id,mode,frame);};
function pauseAll(){if(state.running){state.elapsed=clock();state.running=false;}for(const id of ids)state.cards[id].audio.pause();document.querySelector('#run').textContent='Resume standing';}
function startAll(){if(!state.running){state.started=performance.now();state.running=true;}document.querySelector('#run').textContent='Pause all';}
async function speak(id){for(const other of ids){const s=state.cards[other];s.audio.pause();if(other!==id)display(other,'idle',Math.floor(clock()*12)%144);}const s=state.cards[id];s.inspection=false;display(id,'speech',0);s.audio.currentTime=0;startAll();try{await s.audio.play();}catch(e){s.status.textContent=e.message;}}
for(const id of ids){const section=document.getElementById(id),s={mode:'idle',frame:0,stage:section.querySelector('.stage'),audio:section.querySelector('audio'),scrub:section.querySelector('.scrub'),status:section.querySelector('.status')};state.cards[id]=s;s.audio.src=clips[id].speech.audio;
 section.querySelector('.speak').onclick=()=>{state.sequence=[];speak(id);};
 section.querySelector('.idle').onclick=()=>{s.audio.pause();display(id,'idle',Math.floor(clock()*12)%144);startAll();};
 section.querySelector('.blink').onclick=()=>window.showReviewFrame(id,s.mode,clips[id][s.mode].report.blinkStarts[0]);
 section.querySelector('.next').onclick=()=>window.showReviewFrame(id,s.mode,(s.frame+1)%clips[id][s.mode].frameCount);
 s.scrub.oninput=()=>{pauseAll();s.inspection=true;if(s.mode==='speech')s.audio.currentTime=(Number(s.scrub.value)+.05)/12;display(id,s.mode,Number(s.scrub.value));};
 s.audio.onplay=()=>{if(s.audio.paused)return;s.inspection=false;for(const other of ids)if(other!==id){state.cards[other].audio.pause();if(state.cards[other].mode==='speech')display(other,'idle',Math.floor(clock()*12)%144);}s.mode='speech';startAll();};
 s.audio.onpointerdown=()=>{s.inspection=false;};s.audio.onkeydown=()=>{s.inspection=false;};s.audio.onseeked=()=>{if(s.mode==='speech'&&!s.inspection)display(id,'speech',Math.floor(s.audio.currentTime*12));};
 s.audio.onended=()=>{if(s.mode!=='speech'||s.inspection)return;display(id,'idle',Math.floor(clock()*12)%144);if(state.sequence.length)speak(state.sequence.shift());};
}
document.querySelector('#run').onclick=()=>{if(state.running)pauseAll();else{startAll();for(const id of ids)if(state.cards[id].mode==='speech')state.cards[id].audio.play().catch(e=>state.cards[id].status.textContent=e.message);}};
document.querySelector('#conversation').onclick=()=>{state.sequence=['quackster','profrod'];speak('mator');};
document.querySelector('#reset').onclick=()=>{pauseAll();state.elapsed=0;state.sequence=[];for(const id of ids){state.cards[id].audio.currentTime=0;display(id,'idle',0);}};
Promise.all([...document.querySelectorAll('defs image')].map(el=>{const i=new Image();i.src=el.getAttribute('href');return i.decode();})).then(()=>{for(const b of document.querySelectorAll('button'))b.disabled=false;for(const id of ids)display(id,'idle',0);document.querySelector('#loading').textContent='Ready — play the conversation or inspect each character.';window.reviewReady=true;}).catch(e=>document.querySelector('#loading').textContent='Artwork failed to decode: '+e.message);
function loop(){if(state.running)for(const id of ids){const s=state.cards[id];const f=s.mode==='speech'?Math.min(clips[id].speech.frameCount-1,Math.floor(s.audio.currentTime*12)):Math.floor(clock()*12)%144;if(f!==s.frame)display(id,s.mode,f);}requestAnimationFrame(loop);}requestAnimationFrame(loop);`;
const html='<!doctype html><html lang="en"><meta charset="utf-8"><meta name="viewport" content="width=device-width"><title>DuckTyper — blinking and standing cast</title><style>body{font:17px system-ui;background:#f2eddf;color:#252823;max-width:1600px;margin:24px auto;padding:0 20px}h1{font-size:28px}main{display:grid;grid-template-columns:repeat(3,minmax(0,1fr));gap:24px}.stage{background:#e6e0d3;border-radius:14px}.stage svg{display:block;width:100%;height:auto}button{font:inherit;padding:9px 12px;margin:3px;border-radius:8px;border:1px solid #a3a48f;background:#faf7ee;cursor:pointer}audio,input{width:100%}label{display:block}.buttons{min-height:88px}section>p{min-height:64px;font-size:15px}.status{min-height:24px}header{margin-bottom:24px}@media(max-width:800px){main{grid-template-columns:1fr}.stage{max-width:512px}}</style><header><h1>Blinks and standing motion</h1><p>All three accepted speaking faces, with independent blinks and small paper-cutout tilts. Play the conversation to see the others remain alive while one speaks. Pause, scrub or inspect a blink to check any held pose.</p><button id="run" disabled>Start standing</button><button id="conversation" disabled>Play conversation</button><button id="reset">Reset all</button><p id="loading">Loading artwork…</p></header>'+defs+'<main>'+cards+'</main><script>'+script+'</script></html>';
await writeFile(out+'/review.html',html,{flag:'wx'});await writeFile(out+'/svg-equivalence.json',JSON.stringify({method:'Expand every shared SVG use reference back into the original image element and require exact string equality',frames:evidence},null,2)+'\n',{flag:'wx'});
await writeFile(out+'/manifest.json',JSON.stringify({created:'2026-09-09',source,bytes:Buffer.byteLength(html),sha256:hash(html),assets:assets.length,frames:evidence.length,playback:'Exact shared-rendered SVG bodies with byte-reversible asset deduplication; original audio clock selects speech; bounded wall clock selects pre-rendered idle frames',qualification:'UNKNOWN',networkDependencies:0},null,2)+'\n',{flag:'wx'});console.log(JSON.stringify({bytes:Buffer.byteLength(html),assets:assets.length,frames:evidence.length}));
