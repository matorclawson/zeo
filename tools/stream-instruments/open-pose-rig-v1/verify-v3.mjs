// PROVES: Pinned artwork, two real drawing families, connected motion, wrist orientation, decoded videos and browser/native parity.
// PAID-FAILURE: SOW77 rejects static IoU and alpha overlap as sufficient perceptual motion certification.
// proven-at: rodriveracom/ducktyper@fbc2086f55cc7efe76b067ad34861c4a75099f07
import {readFile,writeFile,stat,mkdir,copyFile} from 'node:fs/promises';
import {createRequire} from 'node:module';
import {createHash} from 'node:crypto';
import {execFileSync} from 'node:child_process';
import {pathToFileURL} from 'node:url';
import {resolve as pathResolve} from 'node:path';
import {sceneSVG,resolve,point,sample} from './player-v3.mjs';
const [product,input,build,delivery,reportFile]=process.argv.slice(2);
if(!reportFile)throw Error('Usage: verify-v1.mjs PRODUCT INPUT BUILD DELIVERY NEW_REPORT');
const require=createRequire(product+'/package.json'),sharp=require('sharp'),{chromium}=require('playwright');
const kit=JSON.parse(await readFile(build+'/kit.json')),checks=[];
const sha=b=>createHash('sha256').update(b).digest('hex');
function check(name,passed,detail={}){checks.push({name,passed,detail});console.log((passed?'PASS ':'FAIL ')+name);}
const ref=await readFile(input+'/reference.png');
check('Accepted construction image is immutable',sha(ref)==='dbdbf5bded643abfc58561d178b3fba60b737a4d5f5092995704a65c4d7820cc'&&sha(ref)===kit.source.sha256);
for(const [name,s]of Object.entries(kit.sources))check('Pinned source '+name,sha(await readFile(input+'/'+name))===s.sha256);
check('Two distinct authored sleeve and hand families',kit.poseFamilies.join(',')==='relaxed,present'&&kit.parts.filter(p=>p.variants).length===4&&kit.parts.filter(p=>p.variants).every(p=>p.variants.relaxed.texture.sha256!==p.variants.present.texture.sha256));
const textures=new Map();
for(const p of kit.parts)for(const v of Object.values(p.variants??{shared:p})){
  const t=v.texture,b=Buffer.from(t.data.split(',')[1],'base64'),d=await sharp(b).ensureAlpha().raw().toBuffer();
  textures.set(t.sha256,{...t,pixels:d});
  check('Transparent complete part '+t.file,sha(b)===t.sha256&&d.some((v,i)=>i%4===3&&v===0)&&d.some((v,i)=>i%4===3&&v===255));
}
function pixel(t,x,y){const X=Math.round(x)-t.x,Y=Math.round(y)-t.y;if(X<0||Y<0||X>=t.width||Y>=t.height)return 0;return textures.get(t.sha256).pixels[(Y*t.width+X)*4+3];}
function inverse(m,p){const det=m[0]*m[3]-m[1]*m[2],x=p[0]-m[4],y=p[1]-m[5];return [(m[3]*x-m[2]*y)/det,(-m[1]*x+m[0]*y)/det];}
const original=await sharp(ref).ensureAlpha().raw().toBuffer(),head=kit.parts.find(p=>p.id==='head').texture;
let facePixels=0,faceErrors=0;
for(let y=210;y<460;y++)for(let x=465;x<795;x++){
  const i=(y*1254+x)*4,j=((y-head.y)*head.width+x-head.x)*4,h=textures.get(head.sha256).pixels;
  if(h[j+3]===255){facePixels++;for(let c=0;c<3;c++)if(original[i+c]!==h[j+c])faceErrors++;}
}
check('Independent face region retains original RGB pixels',facePixels>70000&&faceErrors===0,{facePixels,faceErrors,region:[465,210,795,460]});
const minContact={},families=new Set(),distinct={paper:new Set(),smooth:new Set()};let bounds=true,vertical=true,anchorError=0;
for(const style of ['paper','smooth'])for(let f=0;f<=192;f++){
  const state=resolve(kit,f/24,style),byId=Object.fromEntries(state.nodes.map(n=>[n.part.id,n]));families.add(state.pose.family);distinct[style].add(JSON.stringify(state.pose.angles));
  for(const n of state.nodes){
    const t=n.variant.texture;
    for(const p of [[t.x,t.y],[t.x+t.width,t.y],[t.x,t.y+t.height],[t.x+t.width,t.y+t.height]]){const q=point(n.matrix,p);if(q[0]<0||q[0]>1254||q[1]<0||q[1]>1254)bounds=false;}
    if(n.part.id.startsWith('hand')&&state.pose.family==='relaxed'&&Math.abs(n.worldAngle)>1e-8)vertical=false;
    if(!n.part.parent)continue;
    const parent=byId[n.part.parent],q=point(parent.matrix,n.pivot);
    anchorError=Math.max(anchorError,Math.hypot(q[0]-n.anchor[0],q[1]-n.anchor[1]));
    let count=0;
    for(let dy=-16;dy<=16;dy++)for(let dx=-16;dx<=16;dx++)if(dx*dx+dy*dy<=256){
      const world=[n.anchor[0]+dx,n.anchor[1]+dy],a=inverse(n.matrix,world),b=inverse(parent.matrix,world);
      if(pixel(t,...a)>200&&pixel(parent.variant.texture,...b)>200)count++;
    }
    const key=state.pose.family+'/'+n.part.id;minContact[key]=Math.min(minContact[key]??Infinity,count);
  }
}
check('Both drawing families are invoked during the clip',families.size===2);
check('Parent pivots remain coincident through 386 poses',anchorError<1e-8,{anchorError});
check('Painted connections overlap through 386 poses',Math.min(...Object.values(minContact))>=20,{minContact,limitation:'Geometric continuity only; exposed contour aesthetics require rendered motion review.'});
check('Relaxed finger axes remain vertical',vertical);
check('All moving textures remain inside the frame',bounds);
check('Fixed cuff ownership across both poses',kit.parts.filter(p=>p.id.startsWith('hand')).every(p=>p.order<kit.parts.find(a=>a.id===p.parent).order));
check('Paper holds geometry between steps',JSON.stringify(sample(1.26,'paper').angles)===JSON.stringify(sample(1.29,'paper').angles));
check('Smooth comparison has more unique transforms',distinct.smooth.size>distinct.paper.size*2,{paper:distinct.paper.size,smooth:distinct.smooth.size});
check('Drawing substitutions occur at declared boundaries',sample(1.999,'paper').family==='relaxed'&&sample(2,'paper').family==='present'&&sample(5.749,'paper').family==='present'&&sample(5.75,'paper').family==='relaxed');
const before=sha(await readFile(build+'/kit.json'));let refused=false;
try{execFileSync(process.execPath,[new URL('./build-v3.mjs',import.meta.url).pathname,product,input,build],{stdio:['ignore','pipe','pipe']});}catch(e){refused=String(e.stderr).includes('EEXIST');}
check('Existing build is never overwritten',refused&&before===sha(await readFile(build+'/kit.json')));
const wrong=input+'/refusal-fixture-v3';await mkdir(wrong);
await copyFile(input+'/parts-source-v2.png',wrong+'/reference.png');let wrongRefused=false;
try{execFileSync(process.execPath,[new URL('./build-v3.mjs',import.meta.url).pathname,product,wrong,wrong+'/output'],{stdio:['ignore','pipe','pipe']});}catch(e){wrongRefused=String(e.stderr).includes('Wrong construction reference');}
let outputExists=true;try{await stat(wrong+'/output');}catch{outputExists=false;}
check('Wrong image refused before creating output',wrongRefused&&!outputExists);
for(const file of ['profrod-paper-8s.mp4','profrod-smooth-8s.mp4','profrod-comparison-8s.mp4']){
  const p=JSON.parse(execFileSync('/opt/homebrew/bin/ffprobe',['-v','error','-show_entries','stream=codec_name,width,height,nb_frames,r_frame_rate:format=duration','-of','json',delivery+'/'+file],{encoding:'utf8'}));
  let decoded=false;try{execFileSync('/opt/homebrew/bin/ffmpeg',['-v','error','-i',delivery+'/'+file,'-f','null','-'],{stdio:['ignore','ignore','pipe']});decoded=true;}catch{}
  check('Full video decode '+file,decoded&&Number(p.streams[0].nb_frames)===192&&Number(p.format.duration)===8,{...p});
}
const browser=await chromium.launch({headless:true});
try{
  const page=await browser.newPage({viewport:{width:1500,height:1150}}),errors=[];page.on('pageerror',e=>errors.push(e.message));
  await page.goto(pathToFileURL(delivery+'/index.html').href);await page.waitForFunction(()=>window.__review?.getTime()>0);
  await page.evaluate(()=>window.__review.setTime(0));await page.screenshot({path:delivery+'/review-desktop-v1.png',fullPage:true});
  check('Both browser views mount nine real parts',(await page.locator('#paper [data-part]').count())===9&&(await page.locator('#smooth [data-part]').count())===9);
  await page.locator('#present').click();const held=await page.locator('#paper [data-part]').evaluateAll(a=>a.map(n=>n.dataset.family));
  check('Presentation control selects all four replacement drawings',held.every(x=>x==='present'));
  await page.locator('#relaxed').click();check('Relaxed control restores the first family',(await page.locator('#paper [data-part]').first().getAttribute('data-family'))==='relaxed');
  for(const t of [0,1.375,1.958333,2,2.85,4.6,5.708333,5.75,6.19,7.958333]){
    await page.evaluate(t=>window.__review.setTime(t),t);
    for(const style of ['paper','smooth']){
      await page.evaluate(style=>{for(const id of ['paper','smooth'])Object.assign(document.querySelector('#'+id+' svg').style,{position:'fixed',left:'0px',top:'0px',width:'1024px',height:'1024px',zIndex:'999',visibility:id===style?'visible':'hidden'});},style);
      // Image source substitution decodes asynchronously; wait for the browser's actual images.
      await page.evaluate(async style=>{await Promise.all([...document.querySelectorAll('#'+style+' image')].map(el=>new Promise((resolve,reject)=>{const i=new Image();i.onload=resolve;i.onerror=reject;i.src=el.getAttribute('href');})));await new Promise(r=>requestAnimationFrame(()=>requestAnimationFrame(r)));},style);
      const screenshot=await page.screenshot({clip:{x:0,y:0,width:1024,height:1024}}),actual=await sharp(screenshot).ensureAlpha().raw().toBuffer(),expected=await sharp(Buffer.from(sceneSVG(kit,t,style))).ensureAlpha().raw().toBuffer();
      let sum=0;for(let i=0;i<actual.length;i++)sum+=Math.abs(actual[i]-expected[i]);
      check('Browser/native '+style+' '+t,actual.length===expected.length&&sum/actual.length<1.5,{meanByteError:sum/actual.length});
      if(style==='paper'&&[2,4.6,6.19].includes(t))await writeFile(delivery+'/browser-frame-'+t+'.png',screenshot,{flag:'wx'});
    }
  }
  check('Browser has no uncaught errors',errors.length===0,{errors});
  const phone=await browser.newPage({viewport:{width:390,height:844}});await phone.goto(pathToFileURL(delivery+'/index.html').href);await phone.evaluate(()=>window.__review.setTime(3));await phone.screenshot({path:delivery+'/review-mobile-v1.png',fullPage:true});
  const layout=await phone.evaluate(()=>({width:innerWidth,scroll:document.documentElement.scrollWidth}));check('Offline mobile layout stays within viewport',layout.scroll<=layout.width,layout);
  const hrefs=await phone.locator('a').evaluateAll(a=>a.map(e=>e.getAttribute('href')));const missing=[];
  for(const href of hrefs){if(/^https?:/.test(href)||href==='profrod-shoulder-joins-v1.zip')continue;try{await stat(pathResolve(delivery,href));}catch{missing.push(href);}}
  check('Every part and source video link resolves',missing.length===0,{missing,archive:'Verified separately after packaging'});
}finally{await browser.close();}
const times=[0,1.375,1.958333,2,2.85,4.6,5.75,6.19],tiles=[];
for(let i=0;i<times.length;i++){
  const png=execFileSync('/opt/homebrew/bin/ffmpeg',['-v','error','-ss',String(times[i]),'-i',delivery+'/profrod-paper-8s.mp4','-frames:v','1','-f','image2pipe','-vcodec','png','pipe:1'],{maxBuffer:8*1024*1024});
  await writeFile(delivery+'/video-frame-'+times[i]+'.png',png,{flag:'wx'});
  tiles.push({input:await sharp(png).resize(384,384).png().toBuffer(),left:(i%4)*384,top:Math.floor(i/4)*414+30});
}
const labels=times.map((t,i)=>`<text x="${(i%4)*384+14}" y="${Math.floor(i/4)*414+22}">${t.toFixed(3)} seconds</text>`).join('');
const sheet=await sharp(Buffer.from(`<svg xmlns="http://www.w3.org/2000/svg" width="1536" height="828"><rect width="1536" height="828" fill="#f4f0e7"/><g fill="#25393a" font-family="sans-serif" font-size="17">${labels}</g></svg>`)).composite(tiles).png().toBuffer();await writeFile(delivery+'/motion-contact-sheet-v1.png',sheet,{flag:'wx'});
const report={created:new Date().toISOString(),kitSha256:sha(await readFile(build+'/kit.json')),checks,passed:checks.every(c=>c.passed),visualVerdict:'PENDING_OPERATOR',limitation:'These checks prove delivery, source use and kinematics; they do not approve proportions or moving contour aesthetics.'};
await writeFile(reportFile,JSON.stringify(report,null,2)+'\n',{flag:'wx'});if(!report.passed)process.exitCode=1;console.log(JSON.stringify({checks:checks.length,passed:report.passed,reportFile}));
