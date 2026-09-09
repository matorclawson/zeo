// PROVES: Revised drawing sizes follow a declared per-character proportion guide and overlapping joints.
// PAID-FAILURE: Per-tile scale constants exposed unmatched stems and changed canonical silhouettes.
// proven-at: UNPROVEN until revised assembly and reference comparison.
import {readFile,writeFile} from 'node:fs/promises';
import assert from 'node:assert/strict';
const root=process.argv[2]; assert(root);
const index=[];
for(const id of ['profrod','mator','quackster']){
 const imp=JSON.parse(await readFile(root+'/'+id+'/import.json','utf8')),drawings={},parts=[];
 for(const a of imp.parts)drawings[a.id]={...a,pivot:[.5,.1],axis:[.5,.9],scale:1};
 const d=(name,pivot,axis,size,dimension='height')=>Object.assign(drawings[name],{pivot,axis,scale:size/drawings[name][dimension]});
 const p=(id,drawing,parent,socket,angle,order,sockets={},variants={})=>parts.push({id,drawing,parent,socket,angle,order,sockets,variants});
 const hands=(side,pivot,axis,size)=>{for(const k of ['rest','open','point'])d('hand-'+side+'-'+k,pivot,axis,size);};
 const variants=side=>Object.fromEntries(['rest','open','point'].map(k=>[k,'hand-'+side+'-'+k]));
 let guide;
 if(id==='profrod'){
  guide={basis:'Visually estimated canonical relationships; design targets, not pixel identity',headHeight:365,torsoHeight:290,pelvisWidth:270,legHeight:205,upperLength:133,foreLength:112};
  d('head',[.50,.97],[.50,.1],365);d('head-blink',[.50,.97],[.50,.1],365);
  d('torso',[.50,.12],[.50,.9],290);d('pelvis',[.5,.55],[.5,.8],270,'width');
  p('torso','torso',null,null,0,30,{neck:[.50,.10],shoulderR:[.14,.38],shoulderL:[.86,.38],waist:[.50,.88]});
  p('head','head','torso','neck',0,40,{}, {rest:'head',blink:'head-blink'});
  p('pelvis','pelvis','torso','waist',0,18,{hipR:[.22,.60],hipL:[.78,.60]});
  for(const side of ['r','l']){
   const r=side==='r';
   d('upper-'+side,[r?.38:.62,.28],[r?.68:.32,.84],145);
   d('fore-'+side,[r?.37:.63,.20],[r?.59:.41,.86],105);
   d('leg-'+side,[.5,.05],[.5,.93],205);
   hands(side,[.50,.18],[.50,.85],90);
   d('hand-'+side+'-point',[r?.32:.70,.20],[r?.90:.10,.35],90);
   p('upper-'+side,'upper-'+side,'torso',r?'shoulderR':'shoulderL',r?8:-8,22,{elbow:drawings['upper-'+side].axis});
   p('fore-'+side,'fore-'+side,'upper-'+side,'elbow',r?-8:8,21,{wrist:drawings['fore-'+side].axis});
   p('hand-'+side,'hand-'+side+'-rest','fore-'+side,'wrist',0,20,{},variants(side));
   p('leg-'+side,'leg-'+side,'pelvis',r?'hipR':'hipL',0,19);
  }
 }else if(id==='mator'){
  guide={basis:'Canonical broad chassis with inset dome and substantial boots',headHeight:280,torsoHeight:470,upperHeight:235,foreHeight:210,bootHeight:205};
  d('torso',[.50,.15],[.50,.90],470);d('head',[.5,.91],[.5,.1],280);
  p('torso','torso',null,null,0,30,{neck:[.5,.30],shoulderR:[.04,.29],shoulderL:[.96,.29],hipR:[.30,.80],hipL:[.74,.80]});
  p('head','head','torso','neck',0,40);
  for(const side of ['r','l']){
   const r=side==='r';
   d('upper-'+side,[r?.64:.36,.22],[r?.32:.68,.84],235);
   d('fore-'+side,[.5,.20],[.5,.84],210);
   d('thigh-'+side,[.5,.23],[.5,.65],125);
   d('boot-'+side,[.5,.22],[.5,.94],205);
   hands(side,[.50,.20],[.50,.85],175);
   d('hand-'+side+'-point',[r?.73:.30,.20],[.5,.85],175);
   p('upper-'+side,'upper-'+side,'torso',r?'shoulderR':'shoulderL',r?7:-7,35,{elbow:drawings['upper-'+side].axis});
   p('fore-'+side,'fore-'+side,'upper-'+side,'elbow',r?-7:7,34,{wrist:drawings['fore-'+side].axis});
   p('hand-'+side,'hand-'+side+'-rest','fore-'+side,'wrist',0,33,{},variants(side));
   p('thigh-'+side,'thigh-'+side,'torso',r?'hipR':'hipL',0,15,{knee:drawings['thigh-'+side].axis});
   p('boot-'+side,'boot-'+side,'thigh-'+side,'knee',0,16);
  }
 }else{
  guide={basis:'Canonical hood meeting collar, broad cloak, short feet and staff near body height',headHeight:345,torsoHeight:435,footHeight:140,staffHeight:645};
  d('torso',[.50,.12],[.50,.88],435);d('head',[.44,.91],[.44,.1],345);d('tail',[.13,.68],[.8,.4],200);
  p('torso','torso',null,null,0,30,{neck:[.5,.08],shoulderR:[.25,.26],shoulderL:[.75,.26],hipR:[.31,.96],hipL:[.72,.96],tail:[.80,.69]});
  p('head','head','torso','neck',0,40);
  p('tail','tail','torso','tail',0,5);
  for(const side of ['r','l']){
   const r=side==='r';
   d('sleeve-'+side+'-bent',[r?.78:.22,.22],[r?.16:.84,.66],225);
   d('sleeve-'+side+'-straight',[r?.39:.61,.16],[r?.57:.43,.84],240);
   d('foot-'+side,[r?.64:.32,.37],[.5,.93],140);
   hands(side,[r?.80:.20,.57],[r?.2:.8,.57],105);
   p('sleeve-'+side,'sleeve-'+side+'-bent','torso',r?'shoulderR':'shoulderL',r?60:-65,20,{wrist:drawings['sleeve-'+side+'-bent'].axis},{bent:'sleeve-'+side+'-bent',straight:'sleeve-'+side+'-straight'});
   p('hand-'+side,'hand-'+side+'-rest','sleeve-'+side,'wrist',r?-97:95,25,{grip:[r?.32:.68,.55]},variants(side));
   p('foot-'+side,'foot-'+side,'torso',r?'hipR':'hipL',0,10);
  }
  d('staff',[.46,.56],[.46,.9],645);
  p('staff','staff','hand-r','grip',37,24);
 }
 for(const [key,a]of Object.entries(drawings)){
  a.pivotPixels=a.pivot.map((v,i)=>v*[a.width,a.height][i]);
  const delta=a.axis.map((v,i)=>(v-a.pivot[i])*[a.width,a.height][i]);
  a.imageAngle=(/^(upper|fore|thigh|leg|boot|sleeve)-/.test(key)||(id==='profrod'&&/^hand-.-point$/.test(key)))?Math.atan2(delta[0],delta[1])*180/Math.PI:0;
 }
 const joints=parts.filter(p=>p.parent).map(p=>({child:p.id,parent:p.parent,socket:p.socket,construction:id==='mator'?'nested-shell-overlap':'concealed-artwork-overlap',visibleConnector:false}));
 for(const part of parts)if(part.parent)assert(parts.find(p=>p.id===part.parent)?.sockets[part.socket]);
 const kit={schemaVersion:'ducktyper-authored-parts-kit/1',character:id,status:'operator-review-revision',units:'pixels',canvas:{width:1100,height:1040,viewBox:[-40,100,1100,1040]},rootPosition:[id==='mator'?415:450,400],sideConvention:'r and l are character sides; r is viewer left',proportionGuide:guide,jointConstruction:joints,drawings,parts};
 await writeFile(root+'/'+id+'/kit.json',JSON.stringify(kit,null,2)+'\n',{flag:'wx'});index.push({id,file:id+'/kit.json',drawings:16,parts:parts.length});
}
await writeFile(root+'/kit-index.json',JSON.stringify({characters:index},null,2)+'\n',{flag:'wx'});

