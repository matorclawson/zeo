// PROVES: Actual displayed image states and separately decoded compatible MP4 frames contain pictures, not just advancing audio.
// PAID-FAILURE: Metadata-ready playback checks missed an operator report of grey video with working sound.
// proven-at: rodriveracom/ducktyper@85631309e04b3153f971aaefb77149a5d17ebe43
import{readFile,writeFile}from'node:fs/promises';import{createRequire}from'node:module';import assert from'node:assert/strict';
const[code,review,out]=process.argv.slice(2),{chromium}=createRequire(code+'/package.json')('playwright');
const browser=await chromium.launch({headless:true,executablePath:'/Users/rodbot/Library/Caches/ms-playwright/chromium_headless_shell-1234/chrome-headless-shell-mac-arm64/chrome-headless-shell'});
const results={engine:'Chromium headless',operatorGreyVideoCause:'Not reproduced; no unsupported-codec cause asserted',imageStates:[],compatibleVideoFrames:[],networkRequests:[]};
try{const page=await browser.newPage(),errors=[];page.on('pageerror',e=>errors.push(e.message));page.on('request',r=>{if(/^https?:/.test(r.url()))results.networkRequests.push(r.url());});
 await page.goto('file://'+review+'/review.html');await page.waitForFunction(()=>[...document.querySelectorAll('button')].every(b=>!b.disabled));
 for(const id of ['mator','profrod','quackster']){
  const indices=await page.evaluate(id=>{const c=window.reviewClips.find(c=>c.id===id);return [...new Set(c.schedule)].map(key=>c.schedule.indexOf(key));},id);
  for(const frame of [...indices,...[0,1].map(x=>x)]){
   await page.evaluate(({id,frame})=>{document.querySelector('#'+id+' audio').currentTime=(frame+.1)/12;},{id,frame});
   await page.waitForFunction(({id,frame})=>Number(document.querySelector('#'+id+' img').dataset.frame)===frame,{id,frame});
   const actual=await page.evaluate(async({id,frame})=>{const clip=window.reviewClips.find(c=>c.id===id),img=document.querySelector('#'+id+' img');await img.decode();const c=document.createElement('canvas');c.width=c.height=128;const x=c.getContext('2d');x.drawImage(img,0,0,128,128);const d=x.getImageData(0,0,128,128).data,colors=new Set();for(let i=0;i<d.length;i+=4)colors.add(d.slice(i,i+4).join(','));return {id,frame,srcMatchesSchedule:img.src===clip.images[clip.schedule[frame]],colors:colors.size,width:img.naturalWidth,height:img.naturalHeight};},{id,frame});
   assert(actual.srcMatchesSchedule);assert(actual.colors>500);assert.equal(actual.width,1024);results.imageStates.push(actual);
  }
  await page.click('#'+id+' button');await page.waitForFunction(id=>document.querySelector('#'+id+' audio').currentTime>.6&&!document.querySelector('#'+id+' audio').paused,id);
  const play=await page.evaluate(id=>{const a=document.querySelector('#'+id+' audio'),img=document.querySelector('#'+id+' img');return {delta:Math.floor(a.currentTime*12)-Number(img.dataset.frame),unpaused:[...document.querySelectorAll('audio')].filter(x=>!x.paused).length};},id);assert(play.delta>=0&&play.delta<=1);assert.equal(play.unpaused,1);await page.click('#'+id+' button');
 }
 for(const id of ['mator','profrod','quackster']){
  const bytes=await readFile(review+'/'+id+'-compatible.mp4');
  const row=await page.evaluate(async({id,src})=>{const v=document.createElement('video');v.src=src;v.muted=true;v.playsInline=true;document.body.append(v);await new Promise((resolve,reject)=>{v.onloadeddata=resolve;v.onerror=()=>reject(new Error('video decode error'));});v.currentTime=.5;await new Promise(resolve=>v.onseeked=resolve);const c=document.createElement('canvas');c.width=c.height=128;const x=c.getContext('2d');x.drawImage(v,0,0,128,128);const d=x.getImageData(0,0,128,128).data,colors=new Set();for(let i=0;i<d.length;i+=4)colors.add(d.slice(i,i+3).join(','));const result={id,colors:colors.size,width:v.videoWidth,height:v.videoHeight,time:v.currentTime};v.remove();return result;},{id,src:'data:video/mp4;base64,'+bytes.toString('base64')});assert(row.colors>500);assert.equal(row.width,1024);results.compatibleVideoFrames.push(row);
 }
 assert.deepEqual(errors,[]);assert.deepEqual(results.networkRequests,[]);results.pageErrors=errors;
 await writeFile(out,JSON.stringify(results,null,2)+'\n',{flag:'wx'});console.log(JSON.stringify(results));
}finally{await browser.close();}
