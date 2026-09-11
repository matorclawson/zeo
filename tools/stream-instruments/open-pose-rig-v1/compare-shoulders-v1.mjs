// PROVES: Shoulder ordering changes real rendered occlusion while preserving all artwork, kinematics and lower-body pixels.
// PAID-FAILURE: Contact overlap passed while the torso visually covered sleeve caps.
// proven-at: rodriveracom/ducktyper@fbc2086f55cc7efe76b067ad34861c4a75099f07
import {readFile,writeFile,mkdir,stat} from 'node:fs/promises';
import {createRequire} from 'node:module';
import {createHash} from 'node:crypto';
import {execFileSync} from 'node:child_process';
import {sceneSVG,resolve} from './player-v3.mjs';
const [product,baseline,build,delivery,reportFile]=process.argv.slice(2);
if(!reportFile)throw Error('Usage: compare-shoulders-v1.mjs PRODUCT BASELINE BUILD DELIVERY NEW_REPORT');
const sharp=createRequire(product+'/package.json')('sharp'),sha=b=>createHash('sha256').update(b).digest('hex');
const oldBytes=await readFile(baseline+'/kit.json'),newBytes=await readFile(build+'/kit.json'),old=JSON.parse(oldBytes),kit=JSON.parse(newBytes),checks=[];
function check(name,passed,detail={}){checks.push({name,passed,detail});console.log((passed?'PASS ':'FAIL ')+name);}
check('Independent pinned operator reviewed baseline',sha(oldBytes)==='043ccfae4b9726fea3334528689353e6da0184fc3816bc9106a3b3e33107e6c5');
const strip=k=>({...k,parts:k.parts.map(({order,...p})=>p)});
check('All source pixels, pivots, dimensions and non-order metadata unchanged',JSON.stringify(strip(old))===JSON.stringify(strip(kit)));
check('Both caps in front of torso and hands behind cuffs',kit.parts.filter(p=>p.id.startsWith('sleeve')).every(p=>p.order>kit.parts.find(q=>q.id==='torso').order)&&kit.parts.filter(p=>p.id.startsWith('hand')).every(p=>p.order<kit.parts.find(q=>q.id===p.parent).order));
let anchors=true;for(const style of ['paper','smooth'])for(let f=0;f<=192;f++){const a=resolve(old,f/24,style),b=resolve(kit,f/24,style);if(JSON.stringify(a.nodes.map(n=>n.matrix))!==JSON.stringify(b.nodes.map(n=>n.matrix)))anchors=false;}
check('All 386 motion states exactly match previous movement',anchors);
let outsideErrors=0;const coverage={},tiles=[];
for(const t of [0,.75,1.958333,2,2.85,4.6,5.708333,5.75,6.19,7.958333]){
 const raws=await Promise.all([old,kit].map(k=>sharp(Buffer.from(sceneSVG(k,t,'paper'))).ensureAlpha().raw().toBuffer()));
 for(let y=0;y<1024;y++)if(y<420||y>=710)for(let x=0;x<1024;x++)for(let c=0;c<4;c++){const i=(y*1024+x)*4+c;if(raws[0][i]!==raws[1][i])outsideErrors++;}
 const torso=await sharp(Buffer.from(sceneSVG(kit,t,'paper',{only:'torso',transparent:true}))).ensureAlpha().raw().toBuffer();
 for(const side of ['r','l']){
  const sleeve=await sharp(Buffer.from(sceneSVG(kit,t,'paper',{only:'sleeve-'+side,transparent:true}))).ensureAlpha().raw().toBuffer();let visible=0;
  for(let y=430;y<630;y++)for(let x=200;x<824;x++){const i=(y*1024+x)*4;if(torso[i+3]!==255||sleeve[i+3]!==255)continue;const near=(a,b)=>[0,1,2].every(c=>Math.abs(a[i+c]-b[i+c])<=2),diff=[0,1,2].some(c=>Math.abs(torso[i+c]-sleeve[i+c])>8);if(diff&&near(raws[0],torso)&&near(raws[1],sleeve))visible++;}
  coverage[t+'/'+side]=visible;
 }
 if([0,2.85,4.6,6.19].includes(t)){const row=[0,2.85,4.6,6.19].indexOf(t);for(let col=0;col<2;col++)tiles.push({input:await sharp(raws[col],{raw:{width:1024,height:1024,channels:4}}).extract({left:160,top:410,width:700,height:300}).png().toBuffer(),left:col*700,top:row*330+30});}
}
check('Head, neck above y420 and lower body below y710 retain rendered pixels',outsideErrors===0,{outsideErrors});
check('Both shoulders visibly replace torso occlusion in all sampled frames',Math.min(...Object.values(coverage))>100,{coverage});
const labels=[0,2.85,4.6,6.19].flatMap((t,row)=>['Previous','Revised'].map((s,col)=>`<text x="${col*700+15}" y="${row*330+22}">${s} · ${t}s</text>`)).join('');
await sharp(Buffer.from(`<svg xmlns="http://www.w3.org/2000/svg" width="1400" height="1320"><rect width="1400" height="1320" fill="#f4f0e7"/><g font-family="sans-serif" font-size="18">${labels}</g></svg>`)).composite(tiles).png().toFile(delivery+'/shoulder-before-after-sheet-v1.png');
let refusal=false;try{execFileSync(process.execPath,[new URL('./revise-shoulders-v1.mjs',import.meta.url).pathname,product,baseline,build],{stdio:['ignore','pipe','pipe']});}catch(e){refusal=String(e.stderr).includes('EEXIST');}
check('Revision refuses overwriting existing build',refusal&&sha(await readFile(build+'/kit.json'))===sha(newBytes));
const wrong=build+'/wrong-baseline-fixture';await mkdir(wrong);await writeFile(wrong+'/kit.json','{}');let wrongRefused=false;try{execFileSync(process.execPath,[new URL('./revise-shoulders-v1.mjs',import.meta.url).pathname,product,wrong,wrong+'/output'],{stdio:['ignore','pipe','pipe']});}catch(e){wrongRefused=String(e.stderr).includes('Wrong baseline kit');}
let exists=true;try{await stat(wrong+'/output');}catch{exists=false;}check('Revision refuses wrong baseline before output',wrongRefused&&!exists);
const movie=delivery+'/profrod-shoulder-before-after-8s.mp4';
execFileSync('/opt/homebrew/bin/ffmpeg',['-hide_banner','-loglevel','error','-n','-i',baseline+'/profrod-paper-8s.mp4','-i',delivery+'/profrod-paper-8s.mp4','-filter_complex','[0:v]crop=768:350:128:390[a];[1:v]crop=768:350:128:390[b];[a][b]hstack=inputs=2[v]','-map','[v]','-an','-c:v','libx264','-crf','18','-pix_fmt','yuv420p','-movflags','+faststart',movie]);
execFileSync('/opt/homebrew/bin/ffmpeg',['-v','error','-i',movie,'-f','null','-']);
const probe=JSON.parse(execFileSync('/opt/homebrew/bin/ffprobe',['-v','error','-show_entries','stream=width,height,nb_frames:format=duration','-of','json',movie],{encoding:'utf8'}));
check('Matched shoulder comparison fully decodes 192 frames',Number(probe.streams[0].nb_frames)===192&&Number(probe.format.duration)===8,probe);
const report={created:new Date().toISOString(),checks,passed:checks.every(c=>c.passed),visualVerdict:'PENDING_OPERATOR',scope:'Only order changed; residual sleeve seam shape remains an operator visual judgment.'};
await writeFile(reportFile,JSON.stringify(report,null,2)+'\n',{flag:'wx'});if(!report.passed)process.exitCode=1;
