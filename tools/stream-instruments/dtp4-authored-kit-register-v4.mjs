// PROVES: Every imported drawing is assigned to a named socket and reusable part slot.
// PAID-FAILURE: Arbitrary raster cuts do not provide complete interchangeable attachment geometry.
// proven-at: UNPROVEN until assembly review and mechanical registration checks.
import {readFile,writeFile} from 'node:fs/promises';import assert from 'node:assert/strict';
const root=process.argv[2];assert(root);const save=(p,v)=>writeFile(p,JSON.stringify(v,null,2)+'\n',{flag:'wx'});
const characters=[];
for(const id of ['profrod','mator','quackster']){
 const imp=JSON.parse(await readFile(root+'/'+id+'/import.json','utf8')),drawings={};
 for(const a of imp.parts)drawings[a.id]={...a,pivot:[.5,.1],axis:[.5,.9],scale:1};
 const draw=(id,pivot,axis,scale)=>Object.assign(drawings[id],{pivot,axis,scale});
 const parts=[];const part=(id,drawing,parent,socket,angle=0,order=0,sockets={},variants={})=>parts.push({id,drawing,parent,socket,angle,order,sockets,variants});
 if(id==='profrod'){
  draw('torso',[.50,.16],[.50,.85],1.12);draw('head',[.50,.93],[.50,.1],1.14);draw('head-blink',[.50,.93],[.50,.1],1.14);
  draw('pelvis',[.50,.18],[.50,.85],.82);
  draw('upper-r',[.44,.12],[.69,.87],.63);draw('upper-l',[.56,.12],[.31,.87],.63);
  draw('fore-r',[.39,.13],[.59,.88],.61);draw('fore-l',[.59,.13],[.43,.88],.61);
  draw('leg-r',[.55,.12],[.5,.86],.62);draw('leg-l',[.4,.12],[.5,.86],.62);
  for(const side of ['r','l']){
   draw('hand-'+side+'-rest',[.43,.17],[.5,.85],.64);
   draw('hand-'+side+'-open',[side==='r'?.47:.48,.16],[.5,.85],.64);
   draw('hand-'+side+'-point',[side==='r'?.32:.70,.16],[.5,.85],.64);
  }
  part('torso','torso',null,null,0,20,{neck:[.50,.16],shoulderR:[.12,.34],shoulderL:[.88,.34],waist:[.50,.90]});
  part('head','head','torso','neck',0,40,{}, {rest:'head',blink:'head-blink'});
  part('pelvis','pelvis','torso','waist',0,10,{hipR:[.26,.70],hipL:[.74,.70]});
  for(const [side,angle]of[['r',10],['l',-10]]){
   part('upper-'+side,'upper-'+side,'torso',side==='r'?'shoulderR':'shoulderL',angle,15,{elbow:drawings['upper-'+side].axis});
   part('fore-'+side,'fore-'+side,'upper-'+side,'elbow',-angle,25,{wrist:drawings['fore-'+side].axis});
   part('hand-'+side,'hand-'+side+'-rest','fore-'+side,'wrist',0,30,{},Object.fromEntries(['rest','open','point'].map(k=>[k,'hand-'+side+'-'+k])));
   part('leg-'+side,'leg-'+side,'pelvis',side==='r'?'hipR':'hipL',0,5);
  }
 }else if(id==='mator'){
  draw('torso',[.50,.12],[.50,.88],1.20);draw('head',[.50,.91],[.50,.1],.97);
  draw('upper-r',[.46,.23],[.30,.92],.72);draw('upper-l',[.58,.23],[.72,.92],.72);
  draw('fore-r',[.52,.09],[.52,.92],.62);draw('fore-l',[.48,.09],[.48,.92],.62);
  for(const side of ['r','l']){
   draw('thigh-'+side,[.5,.08],[.52,.92],.40);draw('boot-'+side,[.45,.10],[.5,.9],.53);
   draw('hand-'+side+'-rest',[.5,.12],[.5,.85],.55);
   draw('hand-'+side+'-open',[.5,.12],[.5,.85],.55);
   draw('hand-'+side+'-point',[side==='r'?.73:.3,.14],[.5,.85],.55);
  }
  part('torso','torso',null,null,0,20,{neck:[.50,.12],shoulderR:[.07,.24],shoulderL:[.92,.24],hipR:[.27,.85],hipL:[.70,.85]});
  part('head','head','torso','neck',0,40);
  for(const[side,angle]of[['r',12],['l',-12]]){
   part('upper-'+side,'upper-'+side,'torso',side==='r'?'shoulderR':'shoulderL',angle,25,{elbow:drawings['upper-'+side].axis});
   part('fore-'+side,'fore-'+side,'upper-'+side,'elbow',-angle,30,{wrist:drawings['fore-'+side].axis});
   part('hand-'+side,'hand-'+side+'-rest','fore-'+side,'wrist',0,35,{},Object.fromEntries(['rest','open','point'].map(k=>[k,'hand-'+side+'-'+k])));
   part('thigh-'+side,'thigh-'+side,'torso',side==='r'?'hipR':'hipL',0,10,{knee:drawings['thigh-'+side].axis});
   part('boot-'+side,'boot-'+side,'thigh-'+side,'knee',0,15);
  }
 }else{
  draw('torso',[.50,.13],[.50,.88],1.23);draw('head',[.40,.92],[.40,.1],1.17);draw('tail',[.10,.65],[.75,.40],.70);
  draw('sleeve-r-bent',[.86,.13],[.14,.63],.78);draw('sleeve-l-bent',[.16,.13],[.86,.63],.78);
  draw('sleeve-r-straight',[.30,.12],[.73,.88],.74);draw('sleeve-l-straight',[.72,.12],[.29,.88],.74);
  draw('foot-r',[.61,.13],[.5,.85],.72);draw('foot-l',[.30,.13],[.5,.85],.72);
  draw('staff',[.46,.63],[.46,.9],1.85);
  for(const side of ['r','l'])for(const state of ['rest','open','point'])draw('hand-'+side+'-'+state,[side==='r'?.85:.15,.57],[side==='r'?.15:.85,.57],.64);
  part('torso','torso',null,null,0,20,{neck:[.50,.13],shoulderR:[.18,.34],shoulderL:[.82,.34],hipR:[.33,.87],hipL:[.68,.87],tail:[.84,.69]});
  part('head','head','torso','neck',0,40);part('tail','tail','torso','tail',0,5);
  for(const[side,angle]of[['r',28],['l',-28]]){
   part('sleeve-'+side,'sleeve-'+side+'-bent','torso',side==='r'?'shoulderR':'shoulderL',angle,15,{wrist:drawings['sleeve-'+side+'-bent'].axis},{bent:'sleeve-'+side+'-bent',straight:'sleeve-'+side+'-straight'});
   part('hand-'+side,'hand-'+side+'-rest','sleeve-'+side,'wrist',side==='r'?-65:65,30,{grip:[side==='r'?.30:.70,.55]},Object.fromEntries(['rest','open','point'].map(k=>[k,'hand-'+side+'-'+k])));
   part('foot-'+side,'foot-'+side,'torso',side==='r'?'hipR':'hipL',0,10);
  }
  part('staff','staff','hand-r','grip',37,25);
 }
 if(id==='profrod'){
  draw('upper-r',[.44,.24],[.63,.73],.63);draw('upper-l',[.56,.24],[.37,.73],.63);
  draw('fore-r',[.42,.28],[.57,.76],.61);draw('fore-l',[.58,.28],[.43,.76],.61);
  for(const side of ['r','l']){for(const state of ['rest','open','point'])drawings['hand-'+side+'-'+state].pivot[1]=.30;drawings['leg-'+side].pivot[1]=.26;}
  parts.find(p=>p.id==='pelvis').sockets={hipR:[.26,.54],hipL:[.74,.54]};
  for(const p of parts){if(p.id.startsWith('upper-'))p.order=15;if(p.id.startsWith('fore-'))p.order=14;if(p.id.startsWith('hand-'))p.order=13;}
 }else if(id==='mator'){
  for(const side of ['r','l']){drawings['upper-'+side].axis[1]=.85;drawings['fore-'+side].pivot[1]=.18;drawings['fore-'+side].axis[1]=.84;drawings['thigh-'+side].pivot[1]=.18;drawings['thigh-'+side].axis[1]=.82;drawings['boot-'+side].pivot[1]=.25;for(const state of ['rest','open','point'])drawings['hand-'+side+'-'+state].pivot[1]=.20;}
  for(const p of parts){if(p.id.startsWith('fore-'))p.order=24;if(p.id.startsWith('hand-'))p.order=23;}
 }else{
  for(const side of ['r','l']){drawings['sleeve-'+side+'-bent'].pivot[1]=.25;drawings['sleeve-'+side+'-straight'].pivot[1]=.25;}
  drawings['head'].pivot[1]=.87;
  drawings.staff.pivot[1]=.70;parts.find(p=>p.id==='sleeve-r').angle=60;parts.find(p=>p.id==='hand-r').angle=-97;
 }
 // Head and decorative parts keep their native orientation. Long limb drawings align their authored socket axis downward.
 for(const [key,d]of Object.entries(drawings)){
  d.pivotPixels=d.pivot.map((v,i)=>v*[d.width,d.height][i]);
  const delta=d.axis.map((v,i)=>(v-d.pivot[i])*[d.width,d.height][i]);
  d.imageAngle=/^(upper|fore|thigh|leg|boot|sleeve)-/.test(key)?Math.atan2(delta[0],delta[1])*180/Math.PI:0;
 }
 for(const p of parts){assert(drawings[p.drawing]);if(p.parent)assert(parts.find(q=>q.id===p.parent)?.sockets[p.socket]);}
 const kit={schemaVersion:'ducktyper-authored-parts-kit/1',character:id,status:'review-candidate',units:'pixels',canvas:{width:1100,height:1040,viewBox:[-40,100,1100,1040]},rootPosition:[450,400],sideConvention:'r and l mean character sides; r is viewer left in this view',drawingRegistration:'normalized authored source coordinates and absolute pixel pivots; alternate drawing attaches at identical parent socket',drawings,parts};
 await save(root+'/'+id+'/kit.json',kit);characters.push({id,file:id+'/kit.json',drawings:Object.keys(drawings).length,parts:parts.length});
}
await save(root+'/kit-index.json',{schemaVersion:'ducktyper-authored-parts-kit-index/1',characters});
