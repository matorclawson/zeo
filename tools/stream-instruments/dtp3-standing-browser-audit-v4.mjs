// PROVES: Visible blink/tilt pictures, held-frame inspection, paused clocks and simultaneous listening/speech work in the shipped local review.
// PAID-FAILURE: Advancing audio alone did not prove visible imagery in the operator's earlier player.
// proven-at: rodriveracom/ducktyper@85631309e04b3153f971aaefb77149a5d17ebe43
import {readFile,writeFile,mkdir} from 'node:fs/promises';
import {createRequire} from 'node:module';
import assert from 'node:assert/strict';
const [code,source,review,out]=process.argv.slice(2),require=createRequire(code+'/package.json'),{chromium}=require('playwright'),sharp=require('sharp');await mkdir(out);
const browser=await chromium.launch({headless:true,executablePath:'/Users/rodbot/Library/Caches/ms-playwright/chromium_headless_shell-1234/chrome-headless-shell-mac-arm64/chrome-headless-shell'});
const result={engine:'Chromium',imageCases:[],controls:[],network:[],errors:[]};
try{
 const page=await browser.newPage({viewport:{width:1500,height:1150}});page.on('pageerror',e=>result.errors.push(e.message));page.on('request',r=>{if(/^https?:/.test(r.url()))result.network.push(r.url());});
 await page.goto('file://'+review+'/review.html');await page.waitForFunction(()=>window.reviewReady);
 for(const id of ['mator','profrod','quackster'])for(const mode of ['idle','speech']){
  const report=JSON.parse(await readFile(source+'/'+id+'/'+mode+'/report.json'));const first=report.blinkStarts[0],max=report.frameLedger.reduce((a,b)=>Math.abs(a.angleRad)>Math.abs(b.angleRad)?a:b).frame;
  const frames=[...new Set([0,first-1,first,first+1,first+2,max,report.frames-1])];
  for(const frame of frames){
   await page.evaluate(({id,mode,frame})=>window.showReviewFrame(id,mode,frame),{id,mode,frame});
   const dom=await page.evaluate(({id,mode,frame})=>{const stage=document.querySelector('#'+id+' .stage'),expected=document.createElement('div');expected.innerHTML=window.reviewClips[id][mode].frames[frame];return {equal:stage.innerHTML===expected.innerHTML,uses:stage.querySelectorAll('use').length,allBound:[...stage.querySelectorAll('use')].every(u=>document.querySelector(u.getAttribute('href'))?.getAttribute('href')?.startsWith('data:image/'))};},{id,mode,frame});
   assert(dom.equal&&dom.allBound,JSON.stringify({id,mode,frame,dom}));assert.equal(dom.uses,3,'Standing body, speech face and eyes must all be present');
   const png=await page.locator('#'+id+' .stage').screenshot(),raw=await sharp(png).resize(128,128).raw().toBuffer();const colors=new Set();for(let i=0;i<raw.length;i+=3)colors.add(raw.subarray(i,i+3).toString('hex'));assert(colors.size>500,'Picture must contain actual cast colors');
   if([0,first,max].includes(frame))await writeFile(out+'/'+id+'-'+mode+'-'+frame+'.png',png,{flag:'wx'});
   result.imageCases.push({id,mode,frame,domExact:true,uses:dom.uses,colors:colors.size});
  }
 }
 await page.click('#reset');await page.click('#run');await page.waitForFunction(()=>window.reviewState.cards.mator.frame>=5);
 const moving=await page.evaluate(()=>Object.values(window.reviewState.cards).map(s=>({mode:s.mode,frame:s.frame})));assert(moving.every(s=>s.mode==='idle'&&s.frame>=5));result.controls.push('All three idle clocks advance');
 await page.click('#run');const before=await page.evaluate(()=>JSON.stringify(Object.values(window.reviewState.cards).map(s=>s.frame)));await page.waitForTimeout(250);assert.equal(await page.evaluate(()=>JSON.stringify(Object.values(window.reviewState.cards).map(s=>s.frame))),before);result.controls.push('Pause freezes all displayed frames');
 for(const id of ['mator','profrod','quackster']){
  await page.click('#'+id+' .speak');await page.waitForFunction(id=>window.reviewState.cards[id].audio.currentTime>.5,id);
  const check=await page.evaluate(id=>{const s=window.reviewState.cards[id];return {mode:s.mode,delta:Math.floor(s.audio.currentTime*12)-s.frame,active:Object.values(window.reviewState.cards).filter(s=>!s.audio.paused).length,listeners:Object.entries(window.reviewState.cards).filter(([k])=>k!==id).map(([,s])=>s.mode)};},id);
  assert.equal(check.mode,'speech');assert(check.delta>=0&&check.delta<=1);assert.equal(check.active,1);assert(check.listeners.every(m=>m==='idle'));
  await page.click('#'+id+' .blink');const r=JSON.parse(await readFile(source+'/'+id+'/speech/report.json'));assert.equal(await page.locator('#'+id+' .stage').getAttribute('data-frame'),String(r.blinkStarts[0]));
  await page.click('#'+id+' .next');assert.equal(await page.locator('#'+id+' .stage').getAttribute('data-frame'),String(r.blinkStarts[0]+1));result.controls.push(id+' speech clock, idle listeners, one audio, blink inspection and next-frame pass');
 }
 await page.click('#reset');await page.evaluate(()=>{window.reviewState.elapsed=11.8;});await page.click('#run');await page.waitForTimeout(600);const wrap=await page.evaluate(()=>Object.values(window.reviewState.cards).map(s=>s.frame));assert(wrap.every(f=>f<12));result.controls.push('12 second idle loop wraps without entering speech');
 await page.click('#reset');await page.click('#conversation');await page.waitForFunction(()=>window.reviewState.cards.mator.audio.currentTime>.2);
 await page.evaluate(()=>{const a=window.reviewState.cards.mator.audio;a.currentTime=a.duration-.1;});await page.waitForFunction(()=>window.reviewState.cards.quackster.mode==='speech'&&!window.reviewState.cards.quackster.audio.paused);
 await page.evaluate(()=>{const a=window.reviewState.cards.quackster.audio;a.currentTime=a.duration-.1;});await page.waitForFunction(()=>window.reviewState.cards.profrod.mode==='speech'&&!window.reviewState.cards.profrod.audio.paused);result.controls.push('Conversation advances Mator to Quackster to ProfRod on actual audio ended events');
 await page.click('#reset');await page.waitForTimeout(350);const reset=await page.evaluate(()=>({running:window.reviewState.running,cards:Object.values(window.reviewState.cards).map(s=>({mode:s.mode,frame:s.frame,time:s.audio.currentTime,paused:s.audio.paused}))}));assert(!reset.running);assert(reset.cards.every(s=>s.mode==='idle'&&s.frame===0&&s.time<.1&&s.paused));result.controls.push('Reset leaves all clocks at zero and all audio paused after pending events settle');await page.screenshot({path:out+'/cast-review.png',fullPage:true});
 assert.deepEqual(result.errors,[]);assert.deepEqual(result.network,[]);await writeFile(out+'/report.json',JSON.stringify(result,null,2)+'\n',{flag:'wx'});console.log(JSON.stringify({cases:result.imageCases.length,controls:result.controls,errors:result.errors,network:result.network}));
}finally{await browser.close();}
