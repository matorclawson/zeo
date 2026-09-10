// PROVES: Synchronized labeled comparisons and their original videos are packaged with a portable review page and hash-checked sharing archive.
// PAID-FAILURE: A review video without source download links cannot be handed to a reviewer independently of the operator machine.
// proven-at: rodriveracom/ducktyper@fbc2086f
import {readFile,writeFile,mkdir,stat} from 'node:fs/promises';
import {createRequire} from 'node:module';
import {execFileSync} from 'node:child_process';
import {createHash} from 'node:crypto';
import assert from 'node:assert/strict';
const [code,root]=process.argv.slice(2);assert(root);
const sharp=createRequire(code+'/packages/rigging/package.json')('sharp');
const hash=b=>'sha256:'+createHash('sha256').update(b).digest('hex');
const report=JSON.parse(await readFile(root+'/browser-final-v1/report.json','utf8'));assert.equal(report.records.length,12);
const compare=root+'/comparisons';await mkdir(compare);const files=[],records=[];
for(const id of ['mator','profrod','quackster'])for(const mode of ['speech','idle']){
 const name=id+'-'+mode,natural='browser-final-v1/'+name+'-natural/scene.mp4',cutout='browser-final-v1/'+name+'-cutout/scene.mp4';
 const source=report.records.find(r=>r.key===name+'-natural');assert(source);
 const title=Buffer.from('<svg xmlns="http://www.w3.org/2000/svg" width="2048" height="96"><rect width="2048" height="96" fill="#151a24"/><text x="48" y="61" font-family="sans-serif" font-size="38" font-weight="600" fill="#f4f5f8">NATURAL · coordinated movement</text><text x="1072" y="61" font-family="sans-serif" font-size="38" font-weight="600" fill="#ffe4aa">CUTOUT · overlapping paper pieces</text></svg>');
 const titleFile='comparisons/'+name+'-title.png';await sharp(title).png().toFile(root+'/'+titleFile);
 const video='comparisons/'+name+'.mp4',poster='comparisons/'+name+'.png';
 execFileSync('ffmpeg',['-v','error','-n','-i',root+'/'+natural,'-i',root+'/'+cutout,'-loop','1','-framerate','12','-i',root+'/'+titleFile,'-filter_complex','[0:v][1:v]hstack=inputs=2,pad=iw:ih+96:0:96:black[base];[base][2:v]overlay=0:0:shortest=1[out]','-map','[out]','-map','0:a?','-frames:v',String(source.frames),'-c:v','libx264','-crf','18','-pix_fmt','yuv420p','-c:a','copy','-movflags','+faststart',root+'/'+video],{stdio:['ignore','ignore','pipe']});
 const left=await readFile(root+'/browser-final-v1/'+name+'-natural/apex.png'),right=await readFile(root+'/browser-final-v1/'+name+'-cutout/apex.png');
 await sharp({create:{width:2048,height:1120,channels:4,background:'#000000'}}).composite([{input:title,top:0,left:0},{input:left,top:96,left:0},{input:right,top:96,left:1024}]).png().toFile(root+'/'+poster);
 const probe=JSON.parse(execFileSync('ffprobe',['-v','error','-count_frames','-select_streams','v:0','-show_streams','-of','json',root+'/'+video],{encoding:'utf8'})).streams[0];assert.equal(Number(probe.nb_read_frames),source.frames);assert.equal(probe.width,2048);assert.equal(probe.height,1120);
 execFileSync('ffmpeg',['-v','error','-xerror','-i',root+'/'+video,'-f','null','-'],{stdio:['ignore','ignore','pipe']});
 files.push(natural,cutout,video,poster);records.push({id,mode,frames:source.frames,natural,cutout,video,poster,comparisonDigest:hash(await readFile(root+'/'+video))});console.log(JSON.stringify({comparison:name,frames:source.frames,decoded:true}));
}
const labels={mator:'Mator',profrod:'ProfRod',quackster:'Quackster'};
const card=r=>`<div class="study"><video controls playsinline preload="none" poster="${r.poster}" aria-label="${labels[r.id]} ${r.mode}: natural on the left, cutout on the right"><source src="${r.video}" type="video/mp4"></video><div class="downloads"><a href="${r.video}" download="${r.id}-${r.mode}-comparison.mp4">Download comparison</a><a href="${r.natural}" download="${r.id}-${r.mode}-natural.mp4">Natural MP4</a><a href="${r.cutout}" download="${r.id}-${r.mode}-cutout.mp4">Cutout MP4</a></div></div>`;
const sections=['mator','profrod','quackster'].map(id=>`<section id="${id}"><h2>${labels[id]}</h2><p class="caption">Speech · same voice, facial acting and body tilt in both versions</p>${card(records.find(r=>r.id===id&&r.mode==='speech'))}<details><summary>Silent motion study · 12 seconds</summary>${card(records.find(r=>r.id===id&&r.mode==='idle'))}</details></section>`).join('');
const html=`<!doctype html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>DuckTyper · Natural or paper?</title><style>*{box-sizing:border-box}body{margin:0;background:#10141d;color:#edf0f6;font:17px/1.55 system-ui,sans-serif}main{max-width:1400px;margin:auto;padding:36px 24px 80px}h1{font-size:clamp(32px,5vw,56px);line-height:1.1;margin:12px 0 20px}h2{font-size:30px;margin:0 0 6px}.eyebrow{letter-spacing:.13em;color:#9eafca;text-transform:uppercase;font-size:13px}.intro{max-width:900px;color:#c1ccdf}.styles{display:grid;grid-template-columns:1fr 1fr;gap:18px;margin:26px 0}.styles p{margin:0;padding:18px;border:1px solid #364257;border-radius:12px;background:#181f2d}.styles strong{display:block;color:#fff;margin-bottom:6px}a{color:#bbd6ff;text-underline-offset:4px}.pack{display:inline-block;background:#d7e8ff;color:#11223a;padding:12px 18px;border-radius:9px;font-weight:650;text-decoration:none}.review-note{border-left:3px solid #ffd594;padding:0 0 0 16px;max-width:1000px;color:#e0d8c7}section{margin-top:52px}.caption{margin:0 0 16px;color:#aebbd0}video{width:100%;display:block;border:1px solid #364257;background:#000;border-radius:10px}.downloads{display:flex;flex-wrap:wrap;gap:12px 26px;margin:13px 0 20px;font-size:15px}details{margin-top:18px}summary{cursor:pointer;padding:12px 0;color:#cbd9ee}footer{margin-top:52px;border-top:1px solid #354157;padding-top:20px;font-size:14px;color:#9eafca}@media(max-width:640px){main{padding:24px 14px}.styles{grid-template-columns:1fr}.downloads{gap:12px 18px}}</style></head><body><main><div class="eyebrow">DuckTyper · canonical cast motion study · 9 September 2026</div><h1>Natural movement or moving paper?</h1><p class="intro">Three characters, two treatments. Each video keeps the two versions synchronized, with natural movement on the left and layered cutout movement on the right. The speech plays once.</p><div class="styles"><p><strong>Natural</strong>Coordinated, eased arm and wrist accents. Plain joins keep attention on the character as a whole.</p><p><strong>Cutout</strong>Staggered, held arm and wrist poses. Separate borders and small shadows make the overlapping paper pieces visible.</p></div><p><a class="pack" href="ducktyper-motion-review-v1.zip" download>Download the review pack · 18 MP4s + this page</a></p><p class="review-note">Choose the treatment that fits each character. Watch the elbow and wrist joins, especially during the larger gestures: do they read as connected anatomy or intentional paper overlap? These are motion candidates for review; complete hand-pose and walking studies are still to follow.</p>${sections}<footer>Original approved faces, eye acting, speech and standing tilt are preserved. Individual source MP4s are linked below every comparison. Extract the ZIP and open review.html to share this page offline.</footer></main><script>document.querySelectorAll('video').forEach(video=>video.addEventListener('play',()=>document.querySelectorAll('video').forEach(other=>{if(other!==video)other.pause()})))</script></body></html>`;
await writeFile(root+'/review.html',html,{flag:'wx'});files.push('review.html');
const python=`import sys,json,zipfile,pathlib,hashlib
r=pathlib.Path(sys.argv[1]); names=json.loads(sys.stdin.read()); target=r/'ducktyper-motion-review-v1.zip'
with zipfile.ZipFile(target,'x',compression=zipfile.ZIP_DEFLATED,compresslevel=6) as z:
 for n in names:z.write(r/n,n)
with zipfile.ZipFile(target) as z:
 assert z.testzip() is None
 assert set(z.namelist())==set(names)
 for n in names:assert hashlib.sha256(z.read(n)).digest()==hashlib.sha256((r/n).read_bytes()).digest()
print(json.dumps({'zip':str(target),'files':len(names),'bytes':target.stat().st_size,'crcAndBytesVerified':True}))
`;
const zip=JSON.parse(execFileSync('python3',['-c',python,root],{input:JSON.stringify(files),encoding:'utf8'}));
const manifest={created:new Date().toISOString(),records,zip,files:await Promise.all(files.map(async file=>({file,bytes:(await stat(root+'/'+file)).size,digest:hash(await readFile(root+'/'+file))}))};
await writeFile(root+'/package-report.json',JSON.stringify(manifest,null,2)+'\n',{flag:'wx'});console.log(JSON.stringify(zip));
