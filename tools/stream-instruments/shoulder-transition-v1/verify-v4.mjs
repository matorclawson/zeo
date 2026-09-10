// PROVES: Local mesh fitting, held-out motion, protected artwork, shoulder-only measurements and actual offline browser delivery.
// PAID-FAILURE: Full-character agreement and joint overlap passed while the shoulder drawing was wrong.
// proven-at: rodriveracom/ducktyper@fbc2086f55cc7efe76b067ad34861c4a75099f07
import {readFile,writeFile,mkdir,stat} from 'node:fs/promises';
import {createRequire} from 'node:module';
import {createHash} from 'node:crypto';
import {execFileSync} from 'node:child_process';
import {pathToFileURL} from 'node:url';
import {resolve as absolute} from 'node:path';
import {state,sceneSVG,variants} from './player-v12.mjs';
import {sceneSVG as oldSVG,resolve as oldResolve,point} from '../open-pose-rig-v1/player-v3.mjs';
const [product,baseline,build,delivery,reportFile]=process.argv.slice(2);if(!reportFile)throw Error('Usage: verify-v4.mjs PRODUCT BASELINE BUILD DELIVERY NEW_REPORT');
const require=createRequire(product+'/package.json'),sharp=require('sharp'),{chromium}=require('playwright'),kit=JSON.parse(await readFile(build+'/kit.json')),old=JSON.parse(await readFile(baseline+'/kit.json')),checks=[];
const sha=b=>createHash('sha256').update(b).digest('hex'),area=([a,b,c])=>(b[0]-a[0])*(c[1]-a[1])-(b[1]-a[1])*(c[0]-a[0]);
const raster=(k,t,s,v,o={})=>sharp(Buffer.from(sceneSVG(k,t,s,v,o))).ensureAlpha().raw().toBuffer();
function check(name,passed,detail={}){checks.push({name,passed,detail});console.log((passed?'PASS ':'FAIL ')+name);}
const {shoulderStudy,...preserved}=kit;
check('The reviewed kit remains byte-identical outside the added shoulder model',JSON.stringify(preserved)===JSON.stringify(old));
check('Accepted canonical source is pinned independently',sha(await readFile(delivery+'/reference.png'))==='dbdbf5bded643abfc58561d178b3fba60b737a4d5f5092995704a65c4d7820cc');
check('Two authored pose families remain distinct',kit.poseFamilies.join(',')==='relaxed,present'&&kit.parts.filter(p=>p.variants).every(p=>p.variants.relaxed.texture.sha256!==p.variants.present.texture.sha256));
const fit=kit.shoulderStudy.fit;
check('Bounded joint fit changes only three shared weights',fit.evaluated===891&&fit.feasible>0&&fit.parameters.length===3&&Object.values(kit.shoulderStudy.shoulders).every(s=>s.vertices[5].armWeight===fit.selected.F&&s.vertices[9].armWeight===fit.selected.J&&s.vertices[10].armWeight===fit.selected.K),fit);
const sourceWidths=Object.fromEntries(Object.entries(kit.shoulderStudy.shoulders).map(([side,s])=>[side,Math.hypot(s.sourceCut[1][0]-s.sourceCut[0][0],s.sourceCut[1][1]-s.sourceCut[0][1])]));
check('Source sleeve probe excludes the detached torso run',Object.values(sourceWidths).every(w=>w>80&&w<115)&&kit.shoulderStudy.shoulders.r.sourceCut[0][0]<470,sourceWidths);
let fixed=true,minRatio=Infinity,maxRatio=0,outside=false;const motionBounds={};
for(const variant of ['cap','combined'])for(const style of ['paper','smooth'])for(let f=0;f<=192;f++){
 const s=state(kit,f/24,style,variant),b=oldResolve(old,f/24,style);
 for(const n of s.nodes)if(variant==='cap'||!n.part.id.startsWith('sleeve')&&!n.part.id.startsWith('hand')){if(JSON.stringify(n.matrix)!==JSON.stringify(b.nodes.find(q=>q.part.id===n.part.id).matrix))fixed=false;}
 for(const m of Object.values(s.meshes))for(const tri of m.triangles){const ratio=area(tri.map(i=>m.positions[i]))/area(tri.map(i=>m.vertices[i].p));minRatio=Math.min(minRatio,ratio);maxRatio=Math.max(maxRatio,ratio);}
 for(const m of Object.values(s.meshes))for(const p of m.positions)if(p.some(v=>v<0||v>1254))outside=true;
}
check('Cap-only preserves every original bone matrix; other variants preserve the non-arm matrices',fixed);
check('No mesh inversion or collapsed triangle in 772 held-out-and-fit motion states',minRatio>.1&&maxRatio<3,{minAreaRatio:minRatio,maxAreaRatio:maxRatio,fitSampleCount:8,sampledStates:772});
check('All transition vertices stay in frame',!outside);
let headErrors=0,headSamples=0,neckErrors=0,lowerErrors=0,chestErrors=0,baselineError=0,gapSamples=0,missingPaint=0;
for(const t of [0,.375,1.375,1.958333,2,2.85,4.6,5.708333,5.75,6.19,7.5]){
 const current=await raster(kit,t,'paper','current'),actual=await raster(kit,t,'paper','cap'),previous=await sharp(Buffer.from(oldSVG(old,t,'paper'))).ensureAlpha().raw().toBuffer();
 const withoutCollar=await raster(kit,t,'paper','cap',{collar:false});
 const s=state(kit,t,'paper','cap'),head=s.byId.head,tex=head.variant.texture;
 const headPaint=await sharp(Buffer.from(`<svg xmlns="http://www.w3.org/2000/svg" width="1024" height="1024" viewBox="0 0 1254 1254"><g transform="matrix(${head.matrix.join(' ')})"><image href="${tex.data}" x="${tex.x}" y="${tex.y}" width="${tex.width}" height="${tex.height}"/></g></svg>`)).ensureAlpha().raw().toBuffer();
 for(let y=0;y<1024;y++)for(let x=0;x<1024;x++){const j=(y*1024+x)*4;if(headPaint[j+3]===255)headSamples++;for(let c=0;c<4;c++){const i=j+c;baselineError+=Math.abs(current[i]-previous[i]);if(headPaint[j+3]===255&&actual[i]!==current[i])headErrors++;if(y>730&&actual[i]!==current[i])lowerErrors++;}}
 for(let y=510;y<548;y++)for(let x=555;x<696;x++){const p=point(s.byId.torso.matrix,[x,y]).map(v=>Math.round(v*1024/1254)),i=(p[1]*1024+p[0])*4;for(let c=0;c<4;c++)if(withoutCollar[i+c]!==current[i+c])neckErrors++;}
 for(let y=615;y<790;y+=2)for(let x=546;x<707;x+=2){const p=point(s.byId.torso.matrix,[x,y]).map(v=>Math.round(v*1024/1254)),i=(p[1]*1024+p[0])*4;for(let c=0;c<4;c++)if(actual[i+c]!==current[i+c])chestErrors++;}
 const transparent=await raster(kit,t,'paper','cap',{transparent:true});
 for(const m of Object.values(s.meshes))for(const vertex of [1,2,9,10]){const p=m.positions[vertex].map(v=>Math.round(v*1024/1254));for(let dy=-2;dy<=2;dy++)for(let dx=-2;dx<=2;dx++){if(vertex===1||vertex===2)continue;gapSamples++;if(transparent[((p[1]+dy)*1024+p[0]+dx)*4+3]<250)missingPaint++;}}
}
check('Current comparison actually reproduces the preceding renderer',baselineError/(11*1024*1024*4)<.01,{meanByteError:baselineError/(11*1024*1024*4)});
check('Head and lower body unchanged; neck unchanged with optional collar disabled',headErrors===0&&neckErrors===0&&lowerErrors===0&&headSamples>100000,{headErrors,headSamples,neckErrors,lowerErrors,neckRegion:[555,510,696,548],scope:'Neck preservation uses collar disabled because this revision intentionally redraws the collar. Head checks use actual revised output. The former y420 screen strip included removed shoulder backing outside the head. This check uses the actual opaque head paint footprint, with a separately specified neck region.'});
check('Chest and lettering region stays outside deformation',chestErrors===0,{chestErrors,region:[546,615,707,790]});
check('Transition interiors retain painted coverage at held-out times',missingPaint===0,{gapSamples,missingPaint,limitation:'This samples designated interior anchors; it does not certify the outer contour aesthetically.'});
const reference=await sharp(await readFile(delivery+'/reference.png')).ensureAlpha().raw().toBuffer(),metrics=[];
const redOrBlack=(b,i)=>(b[i]>80&&b[i]>b[i+1]*1.5&&b[i]>b[i+2]*1.5)||(Math.max(b[i],b[i+1],b[i+2])<65);
for(const v of variants){
 const construction=await raster(kit,0,'paper',v.id,{pose:0,angles:{torso:0,head:0,'sleeve-r':0,'sleeve-l':0,'leg-r':0,'leg-l':0}});let intersection=0,union=0;
 for(let y=545;y<670;y++)for(const [lo,hi]of [[375,535],[719,879]])for(let x=lo;x<hi;x++){const ri=(y*1254+x)*4,ci=(Math.round(y*1024/1254)*1024+Math.round(x*1024/1254))*4,a=redOrBlack(reference,ri),b=redOrBlack(construction,ci);if(a||b)union++;if(a&&b)intersection++;}
 const poseMetrics=[];
 for(const pose of [0,1]){const b=await raster(kit,0,'paper',v.id,{pose}),s=state(kit,0,'paper',v.id,{pose});let dark=0,count=0;
  for(let y=557;y<625;y++)for(const [lo,hi]of [[503,528],[726,751]])for(let x=lo;x<hi;x++){const p=point(s.byId.torso.matrix,[x,y]).map(v=>Math.round(v*1024/1254)),i=(p[1]*1024+p[0])*4;count++;if(Math.max(b[i],b[i+1],b[i+2])<75)dark++;}
  const edges=[];for(let y=550;y<650;y+=6){let found=null;for(let x=280;x<535;x++){const i=(Math.round(y*1024/1254)*1024+Math.round(x*1024/1254))*4;if(redOrBlack(b,i)){found=x;break;}}if(found!==null)edges.push(found);}
  const roughness=edges.slice(1,-1).reduce((sum,x,i)=>sum+Math.abs(edges[i]-2*x+edges[i+2]),0)/Math.max(1,edges.length-2);
  poseMetrics.push({pose,darkInteriorPixels:dark,interiorSamples:count,outerContourSecondDifference:roughness});
 }
 metrics.push({variant:v.id,constructionShoulderSilhouetteIoU:intersection/union,poseMetrics});
}
let stressMin=Infinity,stressInversions=0;
for(let f=0;f<192;f++){const t=f/24,family=t<4?0:1,local=Math.floor(t%4*8)/8,angle=(family===0?-20:0)+Math.sin(local/4*Math.PI)**2*55;for(const m of Object.values(state(kit,t,'paper','cap',{pose:family,angles:{torso:0,head:0,'sleeve-r':angle,'sleeve-l':-angle,'leg-r':0,'leg-l':0}}).meshes))for(const tri of m.triangles){const ratio=area(tri.map(i=>m.positions[i]))/area(tri.map(i=>m.vertices[i].p));stressMin=Math.min(stressMin,ratio);if(ratio<=0)stressInversions++;}}
const measurement={metrics,sourceWidths,fit,stress:{minAreaRatio:stressMin,invertedTriangles:stressInversions,status:stressInversions?'OUTSIDE_SUPPORTED_RANGE':'MECHANICALLY_NONINVERTING_VISUALLY_UNAPPROVED'},acceptance:{drawing:'PENDING_OPERATOR',reconstruction:'SHOULDER_METRICS_ONLY',motion:'PENDING_OPERATOR'},limitations:['Silhouette IoU is measured only in the construction pose against the accepted source.','Posed shoulder interiors and contour roughness are diagnostics, not approval scores.','The source sleeve width is shared; distal authored drawing widths differ and are fitted by each pose binding.','Large raised-arm poses have no approved drawing target.']};
await writeFile(delivery+'/metrics-v2.json',JSON.stringify(measurement,null,2)+'\n',{flag:'wx'});
let refused=false;try{execFileSync(process.execPath,[new URL('./prepare-v6.mjs',import.meta.url).pathname,product,baseline,build],{stdio:['ignore','pipe','pipe']});}catch(e){refused=String(e.stderr).includes('EEXIST');}check('Preparation refuses overwriting a build',refused);
const wrong=build+'/wrong-source-fixture-v4';await mkdir(wrong);await writeFile(wrong+'/kit.json','{}');let wrongRefused=false;try{execFileSync(process.execPath,[new URL('./prepare-v6.mjs',import.meta.url).pathname,product,wrong,wrong+'/out'],{stdio:['ignore','pipe','pipe']});}catch(e){wrongRefused=String(e.stderr).includes('Wrong baseline');}check('Wrong source refused before fitting',wrongRefused);
const movies=[...variants.map(v=>v.id+'-paper-8s.mp4'),'cap-smooth-8s.mp4','five-constructions-8s.mp4','stress-raise-unapproved-8s.mp4'];
for(const name of movies){const probe=JSON.parse(execFileSync('/opt/homebrew/bin/ffprobe',['-v','error','-show_entries','stream=width,height,nb_frames:format=duration','-of','json',delivery+'/'+name],{encoding:'utf8'}));execFileSync('/opt/homebrew/bin/ffmpeg',['-v','error','-i',delivery+'/'+name,'-f','null','-']);check('Fully decoded '+name,Number(probe.streams[0].nb_frames)===192&&Number(probe.format.duration)===8,probe);}
const browser=await chromium.launch({headless:true});try{
 const page=await browser.newPage({viewport:{width:1500,height:1100}}),errors=[];page.on('pageerror',e=>errors.push(e.message));await page.goto(pathToFileURL(delivery+'/index.html').href);await page.waitForFunction(()=>window.__study?.getTime()>0);await page.evaluate(()=>window.__study.setTime(0));await page.screenshot({path:delivery+'/review-desktop-v2.png',fullPage:true});
 for(const v of variants){await page.locator('[data-variant="'+v.id+'"]').click();check('Live variant control '+v.id,(await page.locator('#selection').textContent())===v.name);}
 for(const pose of [0,1]){await page.locator(pose?'#present':'#relaxed').click();check('Hold pose '+pose,(await page.locator('[data-variant="cap"] img').getAttribute('src')).includes('shoulders-'+pose));}
 for(const [variant,t,style]of [['current',0,'paper'],['angle',2.85,'paper'],['span',4.6,'paper'],['combined',.75,'paper'],['combined',4.6,'paper'],['cap',1.958333,'paper'],['cap',2,'paper'],['cap',2.85,'paper'],['cap',5.708333,'paper'],['cap',5.75,'paper'],['cap',6.19,'paper'],['cap',2.85,'smooth']]){
  await page.evaluate(({variant,t,style})=>{window.__study.setVariant(variant);window.__study.setStyle(style);window.__study.setTime(t);Object.assign(document.querySelector('#after svg').style,{position:'fixed',left:0,top:0,width:'1024px',height:'1024px',zIndex:999});},{variant,t,style});
  await page.evaluate(async()=>{await Promise.all([...document.querySelectorAll('#after image')].map(el=>new Promise((resolve,reject)=>{const i=new Image();i.onload=resolve;i.onerror=reject;i.src=el.getAttribute('href');})));await new Promise(r=>requestAnimationFrame(()=>requestAnimationFrame(r)));});
  const png=await page.screenshot({clip:{x:0,y:0,width:1024,height:1024}}),actual=await sharp(png).ensureAlpha().raw().toBuffer(),expected=await raster(kit,t,style,variant);let sum=0;for(let i=0;i<actual.length;i++)sum+=Math.abs(actual[i]-expected[i]);check('Browser/native '+variant+' '+style+' '+t,sum/actual.length<1.5,{meanByteError:sum/actual.length});
 }
 const phone=await browser.newPage({viewport:{width:390,height:844}});await phone.goto(pathToFileURL(delivery+'/index.html').href);await phone.evaluate(()=>window.__study.setTime(2.85));await phone.screenshot({path:delivery+'/review-mobile-v2.png',fullPage:true});check('Mobile stays within viewport',await phone.evaluate(()=>document.documentElement.scrollWidth<=innerWidth));
 const links=await phone.locator('a').evaluateAll(a=>a.map(e=>e.getAttribute('href'))),missing=[];for(const h of links){if(h.endsWith('.zip'))continue;try{await stat(absolute(delivery,h));}catch{missing.push(h);}}check('All video and source links resolve',missing.length===0,{missing});check('No uncaught browser errors',errors.length===0,{errors});
}finally{await browser.close();}
const tiles=[];for(const [i,t]of [0,1.375,1.958333,2,2.85,4.6,5.75,6.19].entries()){const png=execFileSync('/opt/homebrew/bin/ffmpeg',['-v','error','-ss',String(t),'-i',delivery+'/cap-paper-8s.mp4','-frames:v','1','-f','image2pipe','-vcodec','png','pipe:1'],{maxBuffer:8e6});await writeFile(delivery+'/decoded-cap-v2-'+t+'.png',png,{flag:'wx'});tiles.push({input:await sharp(png).resize(384,384).png().toBuffer(),left:i%4*384,top:Math.floor(i/4)*384});}
await sharp({create:{width:1536,height:768,channels:4,background:'#f4f0e7'}}).composite(tiles).png().toFile(delivery+'/decoded-motion-sheet-v2.png');
const report={checks,passed:checks.every(c=>c.passed),measurement,visualVerdict:'PENDING_OPERATOR'};await writeFile(reportFile,JSON.stringify(report,null,2)+'\n',{flag:'wx'});console.log(JSON.stringify({passed:report.passed,checks:checks.length,reportFile}));if(!report.passed)process.exitCode=1;
