// PROVES: One deterministic socket resolver drives SVG stills, video frames and the review player.
// PAID-FAILURE: Holding only limb channels leaves a different cadence in the torso.
// proven-at: UNPROVEN until frame and assembly evidence.
const rad=d=>d*Math.PI/180;
const rotate=(p,d)=>[p[0]*Math.cos(rad(d))-p[1]*Math.sin(rad(d)),p[0]*Math.sin(rad(d))+p[1]*Math.cos(rad(d))];
const add=(a,b)=>a.map((v,i)=>v+b[i]);
export const poseNames=['Rest','Present','Point','Explain','Step','Rest'];
const keys=[0,1.3,2.6,4,5.4,6.8];
const poses=[
 {tilt:0,head:0,arm:0,fore:0,hand:0,leg:0,state:'rest'},
 {tilt:-2,head:3,arm:-20,fore:-25,hand:10,leg:0,state:'open'},
 {tilt:-3,head:2,arm:-28,fore:-47,hand:5,leg:0,state:'point'},
 {tilt:2,head:-3,arm:-17,fore:-30,hand:0,leg:0,state:'open'},
 {tilt:0,head:0,arm:-4,fore:0,hand:0,leg:-12,state:'rest'},
 {tilt:0,head:0,arm:0,fore:0,hand:0,leg:0,state:'rest'}
];
export function sample(time=0,style='cutout',fixedPose=null){
 if(fixedPose!==null)return{...poses[fixedPose],pose:fixedPose};
 const t=Math.max(0,Math.min(8,time));let i=keys.findIndex((v,j)=>j<keys.length-1&&t>=v&&t<keys[j+1]);if(i<0)i=5;
 if(style==='cutout'||i===5)return{...poses[i],pose:i};
 let u=(t-keys[i])/(keys[i+1]-keys[i]);u=u*u*(3-2*u);const p={...poses[i],pose:i};for(const k of ['tilt','head','arm','fore','hand','leg'])p[k]+=u*(poses[i+1][k]-poses[i][k]);
 // Drawing identity is a discrete state even when motion interpolates.
 return p;
}
function sourceOffset(d,p){return rotate([(p[0]-d.pivot[0])*d.width*d.scale,(p[1]-d.pivot[1])*d.height*d.scale],d.imageAngle);}
export function resolve(kit,time=0,style='cutout',options={}){
 const pose=sample(time,style,options.pose??null),nodes=[],map={};
 for(const p of kit.parts){
  let drawing=p.drawing;
  const handState=options.hand??pose.state;if(p.id==='hand-l')drawing=p.variants[handState]??drawing;
  if(p.id==='hand-r'&&(kit.character!=='quackster'||options.inspectRightHand))drawing=p.variants[options.hand??(pose.pose===3?'open':'rest')]??drawing;
  if(options.sleeve&&p.id.startsWith('sleeve-'))drawing=p.variants[options.sleeve]??drawing;
  if(p.id==='head'&&options.blink)drawing=p.variants.blink??drawing;
  const d=kit.drawings[drawing];if(!d)throw Error('Missing drawing '+drawing);
  let angle=p.angle,position;
  if(p.parent){
   const parent=map[p.parent];if(!parent)throw Error('Parent is not resolved '+p.parent);
   let socket=parent.part.sockets[p.socket];
   if(['elbow','wrist','knee'].includes(p.socket)&&/^(upper|fore|thigh|sleeve)-/.test(parent.part.id))socket=parent.drawing.axis;
   if(!socket)throw Error('Missing socket '+p.socket);
   position=add(parent.position,rotate(sourceOffset(parent.drawing,socket),parent.angle));angle+=parent.angle;
  }else{position=kit.rootPosition.slice();angle+=pose.tilt;}
  if(p.id==='head')angle+=pose.head;
  if(p.id==='upper-l'||p.id==='sleeve-l')angle+=pose.arm+(kit.character==='profrod'?pose.fore:0); // One shoulder carries the full ProfRod gesture.
  if(p.id==='fore-l')angle+=pose.fore;
  if(p.id==='hand-l')angle+=pose.hand;
  if(p.id==='hand-l'&&handState==='point'&&kit.character==='mator')angle=pose.tilt;
  if(['leg-l','thigh-l','foot-l'].includes(p.id))angle+=pose.leg;
  const node={part:p,drawing:d,drawingId:drawing,position,angle};nodes.push(node);map[p.id]=node;
 }
 // Floor registration is based on lower-body geometry only, so raising a hand cannot move the floor.
 let floor=-Infinity;
 for(const n of nodes.filter(n=>/^(leg|boot|foot)-/.test(n.part.id))){const d=n.drawing;for(const point of [[0,1],[1,1]])floor=Math.max(floor,add(n.position,rotate(sourceOffset(d,point),n.angle))[1]);}
 const shift=980-floor;for(const n of nodes)n.position[1]+=shift;
 if(options.explode){for(const n of nodes){const slot=n.drawing.slot;n.position=[(slot%4)*215+125,Math.floor(slot/4)*240+125];n.angle=0;}}
 return{nodes,pose};
}
export function sceneSVG(kit,time=0,style='cutout',options={}){
 const {nodes,pose}=resolve(kit,time,style,options),bg=options.background??'#f3eee4';
 const view=kit.canvas?.viewBox??[-40,100,1100,1040];
 const esc=s=>String(s).replaceAll('&','&amp;').replaceAll('"','&quot;').replaceAll('<','&lt;');
 let body=`<rect x="${view[0]}" y="${view[1]}" width="${view[2]}" height="${view[3]}" fill="${esc(bg)}"/><ellipse cx="450" cy="987" rx="230" ry="12" fill="#1c2935" opacity=".09"/>`;
 if(options.transparent)body='';
 for(const n of [...nodes].sort((a,b)=>(a.drawing.paintOrder??a.part.order)-(b.drawing.paintOrder??b.part.order))){
  const d=n.drawing,src=kit.assets?.[n.drawingId]??kit.character+'/'+d.file;
  const isolated=options.isolate&&options.isolate!==n.part.id;
  body+=`<g data-part="${n.part.id}" data-drawing="${n.drawingId}" opacity="${isolated?.13:1}" transform="translate(${n.position.join(' ')}) rotate(${n.angle})"><g transform="rotate(${d.imageAngle}) scale(${d.scale})"><image href="${esc(src)}" x="${-d.pivotPixels[0]}" y="${-d.pivotPixels[1]}" width="${d.width}" height="${d.height}"/></g>`;
  if(options.sockets)body+='<circle r="5" fill="#087b96" stroke="white" stroke-width="2"/>';
  body+='</g>';
 }
 return`<svg xmlns="http://www.w3.org/2000/svg" width="1100" height="1040" viewBox="${view.join(' ')}" role="img" aria-label="${kit.character} ${poseNames[pose.pose]} ${style}">${body}</svg>`;
}
