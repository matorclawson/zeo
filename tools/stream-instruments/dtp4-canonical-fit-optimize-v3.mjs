// PROVES: A fixed canonical target drives bounded deterministic fitting of the actual socket graph.
// PAID-FAILURE: Hand-picked per-tile sizes and candidate-scaled references concealed proportion drift.
// proven-at: UNPROVEN until fit-report and counterexample checks.
import{readFile,writeFile,mkdir}from'node:fs/promises';import{createRequire}from'node:module';import{createHash}from'node:crypto';import{pathToFileURL}from'node:url';import assert from'node:assert/strict';
import{resolve,sceneSVG}from'./dtp4-canonical-fit-player-v1.mjs';
const[code,prior,root]=process.argv.slice(2),sharp=createRequire(code+'/packages/cast-art-pipeline/package.json')('sharp'),hash=b=>createHash('sha256').update(b).digest('hex');
// Invoke proven product machinery by reference at use, not a reimplementation bearing its name.
const{compareVectorFidelity}=await import(pathToFileURL(code+'/packages/cast-art-pipeline/src/core/vectorFidelity.ts'));
const{diffRawBuffers}=await import(pathToFileURL(code+'/packages/render-diagnostics/src/core/pixel-diff.ts'));
const save=(p,d)=>writeFile(root+'/'+p,typeof d==='string'||Buffer.isBuffer(d)?d:JSON.stringify(d,null,2)+'\n',{flag:'wx'});
// Manually annotated semantic full-part envelopes in the untouched 1024 reference, including inferred occluded paint.
// These annotations are fitting guides with ~10 source-pixel uncertainty; they are NOT pixel-exact segmentation truth.
const regions={profrod:{head:[253,28,744,476],torso:[369,450,678,760],pelvis:[389,740,650,806],'sleeve-r':[265,453,414,754],'sleeve-l':[646,462,753,753],'hand-r':[262,735,397,841],'hand-l':[654,744,754,831],'leg-r':[341,748,525,999],'leg-l':[517,747,729,999]},mator:{head:[365,45,709,343],torso:[165,90,803,724],'upper-r':[106,229,353,557],'upper-l':[718,149,906,428],'fore-r':[65,512,285,804],'fore-l':[770,388,971,653],'hand-r':[122,748,320,909],'hand-l':[796,608,947,758],'thigh-r':[317,633,494,777],'thigh-l':[572,592,749,724],'boot-r':[302,715,531,951],'boot-l':[573,645,802,872]}};
const joints={profrod:{head:[514,466],'sleeve-r':[406,498],'sleeve-l':[642,500],'hand-r':[325,762],'hand-l':[700,762],pelvis:[516,756],'leg-r':[438,758],'leg-l':[600,758]},mator:{head:[543,312],'upper-r':[267,304],'upper-l':[793,226],'fore-r':[183,523],'fore-l':[839,420],'hand-r':[208,797],'hand-l':[879,641],'thigh-r':[408,677],'thigh-l':[652,645],'boot-r':[405,753],'boot-l':[687,692]}};
const bbox=n=>{const d=n.drawing,a=(n.angle+d.imageAngle)*Math.PI/180,xs=[],ys=[];for(const x of[0,d.width])for(const y of[0,d.height]){const X=(x-d.pivotPixels[0])*d.scale,Y=(y-d.pivotPixels[1])*d.scale;xs.push(n.position[0]+X*Math.cos(a)-Y*Math.sin(a));ys.push(n.position[1]+X*Math.sin(a)+Y*Math.cos(a));}return[Math.min(...xs),Math.min(...ys),Math.max(...xs),Math.max(...ys)];};
async function embed(k,base){k.assets={};for(const d of Object.values(k.drawings))k.assets[d.id]='data:image/png;base64,'+(await readFile(base+'/'+k.character+'/'+d.file)).toString('base64');return k;}
const reports=[],views={};await mkdir(root+'/fit');
for(const id of ['profrod','mator','quackster']){
 const baseline=await embed(JSON.parse(await readFile(root+'/baseline/'+id+'.json','utf8')),prior),kit=JSON.parse(await readFile(root+'/'+id+'/'+(id==='profrod'?'repaired-seed.json':'seed.json'),'utf8'));
 const ref=await readFile(root+'/'+id+'/reference.png'),{data,info}=await sharp(ref).ensureAlpha().raw().toBuffer({resolveWithObject:true});let ab=[info.width,info.height,0,0];for(let y=0;y<info.height;y++)for(let x=0;x<info.width;x++)if(data[(y*info.width+x)*4+3]>128){ab[0]=Math.min(ab[0],x);ab[1]=Math.min(ab[1],y);ab[2]=Math.max(ab[2],x);ab[3]=Math.max(ab[3],y);}
 const factor=760/(ab[3]-ab[1]),tx=450-(ab[0]+ab[2])/2*factor,ty=980-ab[3]*factor,trans=b=>[b[0]*factor+tx,b[1]*factor+ty,b[2]*factor+tx,b[3]*factor+ty];
 const image='<image href="data:image/png;base64,'+ref.toString('base64')+'" x="'+tx+'" y="'+ty+'" width="'+info.width*factor+'" height="'+info.height*factor+'"/>';
 const target='<svg xmlns="http://www.w3.org/2000/svg" width="1100" height="1040" viewBox="-40 100 1100 1040">'+image+'</svg>';
 const targetPng=await sharp(Buffer.from(target)).png().toBuffer();await save('fit/'+id+'-target.png',targetPng);
 views[id]=target.replace(image,'<rect x="-40" y="100" width="1100" height="1040" fill="#f3eee4"/>'+image);
 const targets=Object.fromEntries(Object.entries(regions[id]??{}).map(([p,b])=>[p,trans(b)]));
 const jointTargets=Object.fromEntries(Object.entries(joints[id]??{}).map(([p,v])=>[p,[v[0]*factor+tx,v[1]*factor+ty]]));
 const geometric=k=>{let sum=0,w=0;for(const n of resolve(k).nodes){if(!targets[n.part.id])continue;const jt=jointTargets[n.part.id];if(jt)for(let j=0;j<2;j++){sum+=8*((n.position[j]-jt[j])/760)**2;w+=8;}const b=bbox(n),t=targets[n.part.id],weight=['head','torso'].includes(n.part.id)?2:1;for(let j=0;j<4;j++){sum+=weight*((b[j]-t[j])/760)**2;w+=weight;}}return w?sum/w:0;};
 const baselineGeometry=geometric(baseline),initialGeometry=geometric(kit),params=[],history=[];let evaluations=0;
 if(id!=='quackster'){
  const add=(name,get,set,step,min,max)=>params.push({name,get,set,step,min,max});
  add('rootX',()=>kit.rootPosition[0],v=>kit.rootPosition[0]=v,1,350,550);
  for(const p of kit.parts){const d=kit.drawings[p.drawing],s=d.scale;add(p.id+'.scale',()=>d.scale,v=>d.scale=v,s/200,s*.45,s*1.8);add(p.id+'.angle',()=>p.angle,v=>p.angle=v,.25,p.angle-32,p.angle+32);for(const[name,socket]of Object.entries(p.sockets)){if(['wrist','elbow','knee'].includes(name))continue;for(let j=0;j<2;j++)add(p.id+'.'+name+'.'+j,()=>socket[j],v=>socket[j]=v,.002,Math.max(-.1,socket[j]-.40),Math.min(1.1,socket[j]+.40));}}
  let loss=geometric(kit);history.push({evaluation:0,loss});
  for(const step of[32,16,8,4,2,.75,.25])for(let pass=0;pass<24;pass++){let improved=false;for(const p of params){const old=p.get();let best=old,bestLoss=loss;for(const sign of[-1,1]){const v=Math.max(p.min,Math.min(p.max,old+sign*step*p.step));p.set(v);const l=geometric(kit);evaluations++;if(l<bestLoss-1e-12){best=v;bestLoss=l;}}p.set(best);if(best!==old){loss=bestLoss;improved=true;history.push({evaluation:evaluations,parameter:p.name,value:best,loss});}}if(!improved)break;}
  // Refine against actual fixed-target raster residuals within the anatomical trust region.
  await embed(kit,root);
  const targetRaw=await sharp(targetPng).resize(138,130,{fit:'fill',kernel:'nearest'}).ensureAlpha().raw().toBuffer(),geometryCeiling=geometric(kit)*1.5+.00005;
  const rasterLoss=async()=>{const full=await sharp(Buffer.from(sceneSVG(kit,0,'cutout',{transparent:true}))).png().toBuffer(),raw=await sharp(full).resize(138,130,{fit:'fill',kernel:'nearest'}).ensureAlpha().raw().toBuffer();let mae=0,intersection=0,union=0;for(let p=0;p<raw.length;p+=4){const a=targetRaw[p+3]>128,b=raw[p+3]>128;if(a&&b)intersection++;if(a||b)union++;for(let c=0;c<4;c++)mae+=Math.abs(raw[p+c]-targetRaw[p+c]);}return mae/raw.length/255+.15*(1-intersection/union)+5*geometric(kit);};
  let visual=await rasterLoss();const pixelHistory=[{evaluation:evaluations,loss:visual}];
  for(const step of[8,3,1])for(let pass=0;pass<3;pass++){let improved=false;for(const p of params){const old=p.get();let best=old,bestLoss=visual;for(const sign of[-1,1]){p.set(Math.max(p.min,Math.min(p.max,old+sign*step*p.step)));evaluations++;if(geometric(kit)>geometryCeiling)continue;const l=await rasterLoss();if(l<bestLoss-1e-7){best=p.get();bestLoss=l;}}p.set(best);if(best!==old){visual=bestLoss;improved=true;pixelHistory.push({evaluation:evaluations,parameter:p.name,value:best,loss:visual});}}console.log(id,'raster search',step,pass,visual);if(!improved)break;}
  await save('fit/'+id+'-raster-search.json',{objective:'RGBA MAE / 255 + 0.15 silhouette disagreement + 5 geometric loss',geometryCeiling,history:pixelHistory});delete kit.assets;
  // Preserve variants' relative size to the fitted default drawing; never fit a swapped hand separately to a rest pose.
  const seed=JSON.parse(await readFile(root+'/'+id+'/'+(id==='profrod'?'repaired-seed.json':'seed.json'),'utf8'));
  for(const p of kit.parts)for(const other of Object.values(p.variants??{})){if(other!==p.drawing)kit.drawings[other].scale*=kit.drawings[p.drawing].scale/seed.drawings[p.drawing].scale;}
 }else{
  for(const side of['r','l']){const d=kit.drawings['hand-'+side+'-open'];d.pivot=[side==='r'?.88:.12,.62];d.pivotPixels=d.pivot.map((v,j)=>v*[d.width,d.height][j]);d.paintOrder=19;d.registrationEvidence={sourceLandmark:'center of short wrist tab, concealed behind sleeve cuff',normalized:d.pivot,uncertaintyPixels:4};}
 }
 kit.proportionGuide={basis:'Fixed canonical 760px alpha height, manual semantic envelopes and bounded coordinate descent',sourceSha256:hash(ref),transform:{factor,tx,ty},sourceEnvelopes:regions[id]??null,annotationUncertaintySourcePixels:10};kit.status='canonical-fit-operator-review';
 await save(id+'/kit.json',kit);await embed(kit,root);
 const metrics=async(k,label)=>{const svg=sceneSVG(k,0,'cutout',{transparent:true}),candidatePng=await sharp(Buffer.from(svg)).png().toBuffer();const m=await compareVectorFidelity(targetPng,candidatePng,275,260);await save('fit/'+id+'-'+label+'-difference.png',m.differencePng);const a=await sharp(targetPng).resize(275,260,{fit:'fill',kernel:'nearest'}).ensureAlpha().raw().toBuffer(),b=await sharp(candidatePng).resize(275,260,{fit:'fill',kernel:'nearest'}).ensureAlpha().raw().toBuffer();let intersection=0,union=0;const heat=Buffer.alloc(a.length);for(let p=0;p<a.length;p+=4){const aa=a[p+3]>128,bb=b[p+3]>128;if(aa&&bb)intersection++;if(aa||bb)union++;const delta=Math.max(...[0,1,2,3].map(c=>Math.abs(a[p+c]-b[p+c])));heat[p]=delta;heat[p+1]=Math.round(delta*.2);heat[p+2]=Math.round(delta*.12);heat[p+3]=255;}await sharp(heat,{raw:{width:275,height:260,channels:4}}).png().toFile(root+'/fit/'+id+'-'+label+'-heatmap.png');await sharp(Buffer.from(sceneSVG(k))).resize(550,520).png().toFile(root+'/fit/'+id+'-'+label+'.png');return{rgbaMAE:m.pixelMeanAbsoluteError,silhouetteIoU:union?intersection/union:0,changed:diffRawBuffers(a,b,275,260,4)};};
 const before=await metrics(baseline,'before'),after=await metrics(kit,'after');
 console.log('candidate metrics',id,JSON.stringify({before,after,geometry:[baselineGeometry,geometric(kit)]}));
 if(id!=='quackster'){assert(geometric(kit)<baselineGeometry);assert(after.rgbaMAE<before.rgbaMAE,id+' pixel residual must improve');assert(after.silhouetteIoU>before.silhouetteIoU,id+' silhouette must improve');}
 for(let i=1;i<history.length;i++)assert(history[i].loss<history[i-1].loss);
 const exact=await compareVectorFidelity(targetPng,targetPng,275,260);assert.equal(exact.pixelMeanAbsoluteError,0);
 const blank=await compareVectorFidelity(targetPng,Buffer.from('<svg xmlns="http://www.w3.org/2000/svg" width="1100" height="1040"/>'),275,260);assert(blank.pixelMeanAbsoluteError>after.rgbaMAE,'blank counterexample must lose');
 reports.push({id,referenceSha256:hash(ref),fixedTarget:{alphaBounds:ab,height:760,factor,tx,ty},annotationKind:'manual semantic full-part envelopes including inferred overlap, not segmentation ground truth',targets,jointTargets,baselineGeometry,initialGeometry,finalGeometry:geometric(kit),evaluations,acceptedSteps:history.length-1,history,before,after,controls:{exactMAE:exact.pixelMeanAbsoluteError,blankMAE:blank.pixelMeanAbsoluteError},limitations:'Rest-pose fitting is not perceptual acceptance. Geometry objective uses manually annotated approximate envelopes. Raw pixels retain pose, perspective and design residuals; Quackster global pose is intentionally unchanged.'});
 console.log(id,JSON.stringify({evaluations,before,after,geometry:[baselineGeometry,geometric(kit)]}));
}
await save('reference-views.json',views);await save('fit-report.json',{created:new Date().toISOString(),optimizer:'deterministic bounded coordinate descent, fixed schedule, monotonic accepted geometry loss',metricsReused:['cast-art-pipeline/vectorFidelity.ts:compareVectorFidelity','render-diagnostics/pixel-diff.ts:diffRawBuffers'],characters:reports});
