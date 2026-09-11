// PROVES: Local weighted shoulder meshes and rigid artwork share one render command stream.
// PAID-FAILURE: Connected overlapping capsules did not reproduce the canonical continuous sweater shoulder.
// proven-at: rodriveracom/ducktyper@fbc2086f55cc7efe76b067ad34861c4a75099f07
import {resolve as baseResolve,point,multiply,rotateAround} from '../open-pose-rig-v1/player-v3.mjs';
export const variants=[{id:'current',name:'Current construction',angle:0,span:0,cap:false},{id:'angle',name:'Angle only',angle:7,span:0,cap:false},{id:'span',name:'Local span only',angle:0,span:12,cap:false},{id:'cap',name:'Cap and outline only',angle:0,span:0,cap:true},{id:'combined',name:'Combined',angle:7,span:12,cap:true}];
export function affine(a,b){const u=[a[1][0]-a[0][0],a[1][1]-a[0][1]],v=[a[2][0]-a[0][0],a[2][1]-a[0][1]],U=[b[1][0]-b[0][0],b[1][1]-b[0][1]],V=[b[2][0]-b[0][0],b[2][1]-b[0][1]],det=u[0]*v[1]-u[1]*v[0];if(Math.abs(det)<1e-6)throw Error('Degenerate source triangle');const m=[(U[0]*v[1]-V[0]*u[1])/det,(U[1]*v[1]-V[1]*u[1])/det,(V[0]*u[0]-U[0]*v[0])/det,(V[1]*u[0]-U[1]*v[0])/det,0,0];m[4]=b[0][0]-m[0]*a[0][0]-m[2]*a[0][1];m[5]=b[0][1]-m[1]*a[0][0]-m[3]*a[0][1];return m;}
const I=[1,0,0,1,0,0],path=ps=>'M'+ps.map(p=>p.join(',')).join('L')+'Z';
export function state(kit,time=0,style='paper',variant='cap',options={}){
 const config=typeof variant==='string'?variants.find(v=>v.id===variant):variant;if(!config)throw Error('Unknown study variant');
 const original=baseResolve(kit,time,style,options),angles={...original.pose.angles};
 for(const side of ['r','l'])angles['sleeve-'+side]+=(side==='r'?1:-1)*config.angle;
 const resolved=baseResolve(kit,time,style,{...options,angles}),byId=Object.fromEntries(resolved.nodes.map(n=>[n.part.id,n]));
 for(const side of ['r','l']){const dx=(side==='r'?-1:1)*config.span,torso=byId.torso.matrix,translation=[1,0,0,1,torso[0]*dx,torso[1]*dx];for(const name of ['sleeve-','hand-']){const n=byId[name+side];n.matrix=multiply(translation,n.matrix);}}
 const meshes={};
 for(const side of ['r','l']){
  const s=kit.shoulderStudy.shoulders[side],arm=byId['sleeve-'+side],family=resolved.pose.family,bind=affine([s.sourcePivot,...s.sourceCut],[s.pivot,...s.variants[family].cut]);
  const matrix=multiply(arm.matrix,bind),torso=byId.torso.matrix;
  const vertices=s.vertices.map(v=>({...v,p:[...v.p]})),triangles=[];
  for(const [a,b,c]of s.triangles){const mid=(i,j)=>{vertices.push({p:vertices[i].p.map((x,k)=>(x+vertices[j].p[k])/2),armWeight:(vertices[i].armWeight+vertices[j].armWeight)/2});return vertices.length-1;},ab=mid(a,b),bc=mid(b,c),ca=mid(c,a);triangles.push([a,ab,ca],[ab,b,bc],[ca,bc,c],[ab,bc,ca]);}
  meshes[side]={...s,vertices,triangles,positions:vertices.map(v=>{const a=point(torso,v.p),b=point(matrix,v.p),w=v.armWeight*v.armWeight*(3-2*v.armWeight);return a.map((x,i)=>x*(1-w)+b[i]*w);}),armMatrix:matrix};
 }
 return {...resolved,byId,config,meshes};
}
export function commands(kit,time=0,style='paper',variant='cap',options={}){
 const st=state(kit,time,style,variant,options),cmd=[],ordered=[...st.nodes].sort((a,b)=>a.part.order-b.part.order);
 const torsoClip=[[510,0],[744,0],[744,695],[1254,695],[1254,1254],[0,1254],[0,695],[510,695]];
 function clip(n){if(!st.config.cap)return null;if(n.part.id==='torso')return torsoClip.map(p=>point(n.matrix,p));if(!n.part.id.startsWith('sleeve'))return null;const s=kit.shoulderStudy.shoulders[n.part.id.at(-1)].variants[st.pose.family],d=s.direction,norm=[-d[1],d[0]],c=s.center.map((v,i)=>v-d[i]*24);return [[-1000,0],[1000,0],[1000,1500],[-1000,1500]].map(([u,v])=>point(n.matrix,[c[0]+norm[0]*u+d[0]*v,c[1]+norm[1]*u+d[1]*v]));}
 function image(n,key){const t=n.variant[key];if(t)cmd.push({kind:'image',part:n.part.id,texture:t,matrix:n.matrix,clip:clip(n)});}
 for(const n of ordered)image(n,'backing');
 for(const n of ordered){if(n.part.id==='head')continue;image(n,'texture');}
 if(st.config.cap)for(const [side,m]of Object.entries(st.meshes))for(const indices of m.triangles){const a=indices.map(i=>m.vertices[i].p),b=indices.map(i=>m.positions[i]);cmd.push({kind:'image',part:'transition-'+side,texture:kit.shoulderStudy.paint,matrix:affine(a,b),clip:b.map(p=>{const center=[0,1].map(k=>b.reduce((sum,v)=>sum+v[k],0)/3),dx=p[0]-center[0],dy=p[1]-center[1],l=Math.hypot(dx,dy);return [p[0]+dx/l*2,p[1]+dy/l*2];})});}
 image(st.byId.head,'texture');
 if(st.pose.blink)cmd.push({kind:'svg',part:'blink',svg:kit.blink,matrix:st.byId.head.matrix});
 if(options.mesh)for(const m of Object.values(st.meshes))for(const t of m.triangles)cmd.push({kind:'path',points:t.map(i=>m.positions[i]),stroke:'#008b9c',width:1.5});
 return {commands:cmd,state:st};
}
export function sceneSVG(kit,time=0,style='paper',variant='cap',options={}){
 const {commands:cmd}=commands(kit,time,style,variant,options);const images=new Map();let defs='',body=options.transparent?'':'<rect width="1254" height="1254" fill="#f4f0e7"/>';
 for(let i=0;i<cmd.length;i++){const c=cmd[i];if(c.kind==='path'){body+=`<path d="${path(c.points)}" fill="none" stroke="${c.stroke}" stroke-width="${c.width}"/>`;continue;}if(c.clip)defs+=`<clipPath id="c${i}" clipPathUnits="userSpaceOnUse"><path d="${path(c.clip)}"/></clipPath>`;let content=c.svg;if(c.kind!=='svg'){let id=images.get(c.texture.data);if(!id){id='t'+images.size;images.set(c.texture.data,id);defs+=`<image id="${id}" href="${c.texture.data}" x="${c.texture.x}" y="${c.texture.y}" width="${c.texture.width}" height="${c.texture.height}"/>`;}content=`<use href="#${id}"/>`;}body+=`<g data-part="${c.part}" ${c.clip?`clip-path="url(#c${i})"`:''}><g transform="matrix(${c.matrix.join(' ')})">${content}</g></g>`;}
 return `<svg xmlns="http://www.w3.org/2000/svg" width="1024" height="1024" viewBox="0 0 1254 1254"><defs>${defs}</defs>${body}</svg>`;
}
