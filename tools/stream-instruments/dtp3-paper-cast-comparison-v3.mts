// PROVES: Replays the canonical paper construction or moving contact candidate using public rigging APIs.
// PAID-FAILURE: Compound-motion comparison and overbroad staff masking confounded the one-joint and prop controls.
// proven-at: rodriveracom/ducktyper@311e8067852628b4611a5d3d61a19ba2564a5c2f
import {readFile,writeFile,mkdir} from 'node:fs/promises';
import path from 'node:path';
import assert from 'node:assert/strict';
import {createRequire} from 'node:module';
import {pathToFileURL} from 'node:url';
const [codeRoot,sourceRoot,root]=process.argv.slice(2);assert(codeRoot&&sourceRoot&&root);
const {partitionCanonicalPixels,constrainHiddenFill,buildProduction,verifyBuild,byteDigest,loadRasterInventory} = await import(pathToFileURL(path.join(codeRoot,'packages/rigging/src/node/index.ts')).href);
const {admitProduction,resolveFrame,renderResolvedSvg,tick} = await import(pathToFileURL(path.join(codeRoot,'packages/rigging/src/index.ts')).href);
const sharp=createRequire(codeRoot+'/packages/rigging/package.json')('sharp');
assert(sourceRoot&&root,'source and exclusive output directory required');
await mkdir(root);const N=1024;
const save=(name:string,value:unknown)=>writeFile(path.join(root,name),JSON.stringify(value,null,2)+'\n',{flag:'wx'});
const protocol=JSON.parse(await readFile(path.join(sourceRoot,'protocol.json'),'utf8'));
const corrections={
 mator:[[91,759],[155,766],[202,756],[239,738],[255,723],[282,724],[319,766],[319,831],[306,880],[276,908],[215,916],[160,916],[108,884]],
 profrod:[[247,739],[364,739],[383,767],[390,782],[390,803],[377,814],[370,830],[349,844],[313,851],[278,841],[249,823]],
 quackster:[[691,382],[746,375],[769,332],[813,328],[840,339],[875,340],[897,361],[910,399],[916,432],[899,474],[858,524],[816,552],[773,553],[736,532],[710,495],[691,445],[686,412]],
};
const exposures=[0,0,-.12,-.22,-.1,.14,.34,.5,.64,.7,.7,.7,.7,.7,.58,.42,.25,.1,-.08,-.04,0,0,0,0];
const positions=exposures.map((wrist,index)=>({index,tick:index*4000,wrist,proximal:0}));
const inside=(x:number,y:number,p:number[][])=>{let yes=false;for(let i=0,j=p.length-1;i<p.length;j=i++){const a=p[i],b=p[j];if((a[1]>y)!==(b[1]>y)&&x<(b[0]-a[0])*(y-a[1])/(b[1]-a[1])+a[0])yes=!yes;}return yes;};
const records=[];
for(const cfg of protocol.configs){
 await mkdir(path.join(root,cfg.id));
 const canonical=await readFile(path.join(sourceRoot,cfg.id,'canonical.png'));
 const rgba=await sharp(canonical).ensureAlpha().raw().toBuffer();
 const handMask=new Uint8Array(N*N),armMask=new Uint8Array(N*N);
 for(let y=0;y<N;y++)for(let x=0;x<N;x++){const i=y*N+x;handMask[i]=+inside(x+.5,y+.5,corrections[cfg.id]);armMask[i]=+(!handMask[i]&&inside(x+.5,y+.5,cfg.arm));}
 const partition=partitionCanonicalPixels({width:N,height:N,rgba},[{id:cfg.proximal,mask:armMask},{id:cfg.distal,mask:handMask}]);
 const restored=new Uint8Array(rgba.length);for(let i=0;i<N*N;i++)restored.set(partition.parts[partition.ownership[i]].rgba.subarray(i*4,i*4+4),i*4);assert.deepEqual(restored,new Uint8Array(rgba));
 const base=partition.parts[2].rgba,allowed=new Uint8Array(N*N),candidate=new Uint8Array(rgba.length);
 const [wx,wy]=cfg.wrist;const rx=cfg.fill[2]*1.4,ry=cfg.fill[3]*1.7;
 for(let y=0;y<N;y++)for(let x=0;x<N;x++){const i=y*N+x;if(((x-wx)/rx)**2+((y-wy)/ry)**2<=1&&base[i*4+3]===0&&partition.parts[1].rgba[i*4+3]===255){allowed[i]=1;candidate.set(cfg.paint,i*4);}}
 const filled=constrainHiddenFill({width:N,height:N,rgba:base},candidate,allowed);
 await save(cfg.id+'/partition.json',partition.receipt);await save(cfg.id+'/fill.json',filled.receipt);
 await sharp(handMask,{raw:{width:N,height:N,channels:1}}).linear(255).png().toFile(path.join(root,cfg.id,'proposed-hand-ownership.png'));
 const pngByMode=new Map();
 const corrected=await Promise.all(partition.parts.map((p:any,i:number)=>sharp(i===2?filled.rgba:p.rgba,{raw:{width:N,height:N,channels:4}}).png().toBuffer()));
 pngByMode.set('B',corrected);
 // Authored SVG edge art is an explicit construction alternative, not an inferred intent label.
 const edgeRx=Math.round(cfg.fill[2]*.83),edgeRy=cfg.id==='quackster'?10:7;
 const edge=Buffer.from(`<svg xmlns="http://www.w3.org/2000/svg" width="1024" height="1024"><ellipse cx="${wx}" cy="${wy}" rx="${edgeRx}" ry="${edgeRy}" fill="none" stroke="#fff4d6" stroke-width="8"/><ellipse cx="${wx}" cy="${wy}" rx="${edgeRx}" ry="${edgeRy}" fill="none" stroke="#24221f" stroke-width="3"/></svg>`);
 await writeFile(path.join(root,cfg.id,'authored-joint-edge.svg'),edge,{flag:'wx'});
 const visible=[...corrected];visible[2]=await sharp(corrected[2]).composite([{input:edge}]).png().toBuffer();pngByMode.set('C',visible);
 const modes=[];
 for(const mode of ['A','B','C']){
  const out=path.join(root,cfg.id,mode);await mkdir(out);
  const p=JSON.parse(await readFile(path.join(sourceRoot,cfg.id,'extraction-only/build/authored.json'),'utf8'));
  p.id=cfg.id+'-paper-'+mode;p.revision=1;p.delivery.fps={num:'12',den:'1'};p.delivery.interval=[0,96000];
  const actor=p.actors[0];actor.id=cfg.id;const posePositions=[[0,0],cfg.pivot,cfg.wrist];
  const assets=[];
  for(let i=0;i<actor.rig.parts.length;i++){
   const part=actor.rig.parts[i];let png;
   if(mode==='A')png=await readFile(path.join(sourceRoot,cfg.id,'extraction-only',part.id+'.png'));
   else {png=pngByMode.get(mode)[i];part.width=N;part.height=N;part.attachment=[1,0,0,1,-posePositions[i][0],-posePositions[i][1]];}
   part.assetRef=cfg.id+'-'+mode+'-'+part.id;part.assetDigest=byteDigest(png);
   const file=part.id+'.png';await writeFile(path.join(out,file),png,{flag:'wx'});assets.push({assetRef:part.assetRef,file,digest:part.assetDigest});
  }
  const perf=actor.performances[0];perf.interval=[0,192000];perf.segments=[{id:'action',kind:'play',destination:[0,192000],sourceTrim:[0,96000],rate:{num:'1',den:'1'},repeatCount:2}];
  perf.tracks=['proximal','wrist'].map(bone=>({id:bone+'-action',bone,channel:'rotationDelta',rotationChannelRef:bone+'-rotation',operation:'replace',weight:1,priority:0,interpolation:'stepAfter',keys:positions.map(pose=>({id:'exposure-'+pose.index,tick:pose.tick,value:[pose[bone]]}))}));
  perf.events=[{id:'start',kind:'boundary',edge:'start'},{id:'end',kind:'boundary',edge:'end'}];perf.intervals=[{id:'all',startEvent:'start',endEvent:'end'}];perf.constraints=[];
  actor.visuals={drawings:actor.rig.parts.map(part=>({id:part.id,partRef:part.id,bone:part.bone,assetRef:part.assetRef,assetDigest:part.assetDigest,width:part.width,height:part.height,attachment:part.attachment,contacts:[]})),
   regions:[{id:'construction',partRefs:actor.rig.parts.map(p=>p.id),contactIds:[],initialStateRef:'pieces',boundaryTransition:{kind:'pose-cut',reason:'Discrete paper exposures'},material:{kind:'paper-cutout',jointStyle:mode==='C'?'authored-edge':mode==='B'?'concealed-overlap':'unspecified',deformation:'rigid',maxStretchRatio:1,maxShearCosine:0},states:[{id:'pieces',representation:'articulated',parts:actor.rig.parts.map(part=>({partRef:part.id,visible:true,drawingRef:part.id}))}]}]};
  p.composition={initialOrder:[...actor.rig.parts].sort((a,b)=>a.drawOrder-b.drawOrder).map(part=>({actorRef:actor.id,partRef:part.id})),events:[]};
  const production=admitProduction(p);await save(cfg.id+'/'+mode+'/production.json',p);
  const inventory=path.join(out,'assets.json');await writeFile(inventory,JSON.stringify({schemaVersion:'ducktyper-raster-inventory/1',assets},null,2)+'\n',{flag:'wx'});
  const options=await loadRasterInventory(inventory);const build=await buildProduction(p,path.join(out,'build'),options);await verifyBuild(path.join(out,'build'),build.manifestDigest);
  const initial=renderResolvedSvg(resolveFrame(p,tick(0)),options);
  const loop=renderResolvedSvg(resolveFrame(p,tick(96000)),options);assert.equal(loop,initial);
  const times=[0,28000,40000,60000,92000];const direct=times.map(t=>JSON.stringify(resolveFrame(p,tick(t))));
  for(const t of [92000,40000,12000,80000,0])resolveFrame(p,tick(t));assert.deepEqual(times.map(t=>JSON.stringify(resolveFrame(p,tick(t)))),direct);
  const renderedRest=await sharp(path.join(out,'build/frames/000000.png')).ensureAlpha().raw().toBuffer();let changed=0,max=0;
  for(let i=0;i<N*N;i++){let d=0;for(let c=0;c<4;c++){const v=Math.abs(renderedRest[i*4+c]-rgba[i*4+c]);d=Math.max(d,v);max=Math.max(max,v);}if(d)changed++;}
  const tiles=[];for(let frame=0;frame<24;frame++)tiles.push({input:await sharp(path.join(out,'build/frames/'+String(frame).padStart(6,'0')+'.png')).resize(256,256).png().toBuffer(),left:frame%6*256,top:Math.floor(frame/6)*256});
  await sharp({create:{width:1536,height:1024,channels:4,background:'#454545'}}).composite(tiles).png().toFile(path.join(out,'all-exposures.png'));
  modes.push({mode,manifestDigest:build.manifestDigest,frames:build.frameCount,loopPaintIdentical:true,arbitraryTimeIdentical:true,restChangedPixels:changed,restMaxChannelDelta:max,qualification:'UNKNOWN'});
 }
 records.push({id:cfg.id,canonicalDigest:byteDigest(canonical),exactConservation:true,proposedOwnership:corrections[cfg.id],modes});
}
await save('protocol.json',{schemaVersion:'ducktyper-paper-construction-comparison/1',sourceProtocolDigest:byteDigest(await readFile(path.join(sourceRoot,'protocol.json'))),delivery:{width:N,height:N,fps:12,frames:24,ticksPerSecond:48000},positions,variants:{A:'Prior extraction',B:'Proposed ownership correction and concealed overlap',C:'Same proposed correction and overlap plus authored closed edge'},qualification:'UNKNOWN',coverage:'Every delivered discrete exposure and loop paint boundary. No continuous-angle envelope or anatomical semantic mask certification.',records});
const cells=records.map(r=>`<h2>${r.id}</h2><div class="row">${['A','B','C'].map(mode=>`<figure><figcaption>${mode}: ${mode==='A'?'existing extraction':mode==='B'?'concealed overlap candidate':'visible joint candidate'}</figcaption><img data-base="${r.id}/${mode}/build/frames/" src="${r.id}/${mode}/build/frames/000000.png"><a href="${r.id}/${mode}/all-exposures.png">Every exposure</a> · <a href="${r.id}/${mode}/production.json">Authored IR</a></figure>`).join('')}</div>`).join('');
await writeFile(path.join(root,'review.html'),`<!doctype html><meta charset="utf-8"><title>Paper construction candidates</title><style>body{font:16px system-ui;background:#242424;color:#eee;margin:20px}.row{display:flex}figure{margin:8px;width:32%}img{width:100%;background:#454545}a{color:#8df}header{position:sticky;top:0;background:#242424;padding:12px}input{width:50%}</style><header><h1>Three casts, one action, three constructions</h1><p>Candidate artwork · paint and semantic ownership qualification UNKNOWN. Same 24 exposures at 12 fps, full 1024-pixel renders. Inspect wrist seams, stationary fragments and silhouette gaps.</p><button id="play">Play / pause</button> <input id="frame" type="range" min="0" max="23" value="0"><output id="label">0 / 23</output></header>${cells}<script>let index=0,playing=false;const range=document.getElementById('frame');function show(n){index=n;range.value=n;document.getElementById('label').textContent=n+' / 23';document.querySelectorAll('img[data-base]').forEach(img=>img.src=img.dataset.base+String(n).padStart(6,'0')+'.png')}range.oninput=()=>{playing=false;show(Number(range.value))};document.getElementById('play').onclick=()=>playing=!playing;setInterval(()=>{if(playing)show((index+1)%24)},1000/12)</script>`,{flag:'wx'});
console.log(JSON.stringify({root,records}));
