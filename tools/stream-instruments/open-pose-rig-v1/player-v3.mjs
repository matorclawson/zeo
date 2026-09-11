// PROVES: Two authored sleeve and hand families share a connected transform graph in browser and native output.
// PAID-FAILURE: SOW77 records that positive joint overlap missed chopped moving contours.
// proven-at: rodriveracom/ducktyper@fbc2086f55cc7efe76b067ad34861c4a75099f07
export const identity = () => [1, 0, 0, 1, 0, 0];
export function multiply(a, b) {
  return [a[0]*b[0]+a[2]*b[1],a[1]*b[0]+a[3]*b[1],a[0]*b[2]+a[2]*b[3],a[1]*b[2]+a[3]*b[3],a[0]*b[4]+a[2]*b[5]+a[4],a[1]*b[4]+a[3]*b[5]+a[5]];
}
export function point(m,p){return [m[0]*p[0]+m[2]*p[1]+m[4],m[1]*p[0]+m[3]*p[1]+m[5]];}
export function rotateAround(p,angle){const a=angle*Math.PI/180,c=Math.cos(a),s=Math.sin(a);return [c,s,-s,c,p[0]-c*p[0]+s*p[1],p[1]-s*p[0]-c*p[1]];}
export const poses = [
  {name:'Relaxed',family:'relaxed',angles:{torso:0,head:0,'sleeve-r':-20,'sleeve-l':20,'leg-r':0,'leg-l':0}},
  {name:'Present',family:'present',angles:{torso:-1.5,head:2,'sleeve-r':0,'sleeve-l':0,'leg-r':1,'leg-l':-1}},
];
export function sample(time=0,style='paper',fixedPose=null){
  if(fixedPose!==null){if(!poses[fixedPose])throw Error('Unknown pose');return {...poses[fixedPose],blink:false};}
  const t=Math.max(0,Math.min(8,time));
  // Drawing substitutions are discrete in both styles; they are never cross-faded.
  const present=t>=2&&t<5.75;
  const pose=poses[present?1:0],angles={...pose.angles};
  let local=present?t-2:t<2?t:t-5.75;
  if(style==='paper')local=Math.floor(local*8)/8;
  const wave=Math.sin(local*2.1),settle=Math.min(1,local/0.18);
  angles.torso+=wave*(present?2.5:1.5);
  angles.head-=wave*2.5;
  angles['sleeve-r']+=wave*(present?12:6);
  angles['sleeve-l']-=wave*(present?10:6);
  if(present){angles['hand-r']=Math.sin(local*2.1+.6)*8;angles['hand-l']=-Math.sin(local*2.1+.6)*8;}
  angles['leg-r']+=Math.sin(local*1.6)*0.7;
  angles['leg-l']-=Math.sin(local*1.6)*0.7;
  return {...pose,angles,blink:(t>=1.35&&t<1.5)||(t>=4.6&&t<4.75),bob:present?(1-settle)*-3:0};
}
export function resolve(kit,time=0,style='paper',options={}){
  const pose=sample(time,style,options.pose??null);
  if(options.angles)pose.angles={...pose.angles,...options.angles};
  if(options.blink!==undefined)pose.blink=options.blink;
  if(options.family)pose.family=options.family;
  const map={},nodes=[];
  for(const p of kit.parts){
    const variant=p.variants?.[pose.family]??p;
    const pivot=variant.pivot??p.pivot;
    const parent=p.parent?map[p.parent]:null;
    if(p.parent&&!parent)throw Error('Unresolved parent '+p.parent);
    let angle=pose.angles[p.id]??0;
    // Relaxed hands keep their finger axis parallel to the feet. Presentation palms follow the sleeve.
    if(p.id.startsWith('hand')&&pose.family==='relaxed')angle=-(parent.worldAngle??0);
    const local=rotateAround(pivot,angle),matrix=multiply(parent?.matrix??identity(),local);
    if(!parent)matrix[5]+=pose.bob??0;
    const n={part:p,variant,pivot,matrix,anchor:point(matrix,pivot),worldAngle:(parent?.worldAngle??0)+angle};
    map[p.id]=n;nodes.push(n);
  }
  return {nodes,pose};
}
export function sceneSVG(kit,time=0,style='paper',options={}){
  const {nodes,pose}=resolve(kit,time,style,options);
  let s=options.transparent?'':'<rect width="1254" height="1254" fill="#f4f0e7"/>';
  const ordered=[...nodes].sort((a,b)=>a.part.order-b.part.order);
  const draw=(n,key)=>{const tex=n.variant[key];if(!tex)return '';return `<g data-backing="${n.part.id}" transform="matrix(${n.matrix.join(' ')})"><image href="${tex.data}" x="${tex.x}" y="${tex.y}" width="${tex.width}" height="${tex.height}"/></g>`;};
  // Backings precede all paint; no cream stripe can occlude the neighboring painted joint.
  for(const n of ordered)if(!options.only||options.only===n.part.id)s+=draw(n,'backing');
  for(const n of ordered){
    if(options.only&&options.only!==n.part.id)continue;
    s+=`<g data-part="${n.part.id}" data-family="${pose.family}" transform="matrix(${n.matrix.join(' ')})">`;
    const t=n.variant.texture;
    s+=`<image href="${t.data}" x="${t.x}" y="${t.y}" width="${t.width}" height="${t.height}"/>`;
    if(n.part.id==='head'&&pose.blink)s+=kit.blink;
    s+='</g>';
    if(options.joints)s+=`<circle cx="${n.anchor[0]}" cy="${n.anchor[1]}" r="5" fill="#098b8c" stroke="white" stroke-width="2"/>`;
  }
  return `<svg xmlns="http://www.w3.org/2000/svg" width="1024" height="1024" viewBox="0 0 1254 1254">${s}</svg>`;
}
