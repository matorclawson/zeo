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
  const vertices=s.vertices.map(v=>({...v,p:[...v.p]})),triangles=s.triangles;
  meshes[side]={...s,vertices,triangles,positions:vertices.map(v=>{const a=point(torso,v.bodyPoint??v.p),b=point(matrix,v.p),w=v.armWeight*v.armWeight*(3-2*v.armWeight);return a.map((x,i)=>x*(1-w)+b[i]*w);}),armMatrix:matrix};
 }
 return {...resolved,byId,config,meshes};
}
export function commands(kit,time=0,style='paper',variant='cap',options={}){
 const st=state(kit,time,style,variant,options),cmd=[],ordered=[...st.nodes].sort((a,b)=>a.part.order-b.part.order);
 const torsoClip=[[510,0],[744,0],[744,620],[1254,620],[1254,1254],[0,1254],[0,620],[510,620]];
 function clip(n){if(!st.config.cap)return null;if(n.part.id==='torso')return torsoClip.map(p=>point(n.matrix,p));if(!n.part.id.startsWith('sleeve'))return null;const s=kit.shoulderStudy.shoulders[n.part.id.at(-1)].variants[st.pose.family],d=s.direction,norm=[-d[1],d[0]],c=s.center.map((v,i)=>v-d[i]*2);return [[-1000,0],[1000,0],[1000,1500],[-1000,1500]].map(([u,v])=>point(n.matrix,[c[0]+norm[0]*u+d[0]*v,c[1]+norm[1]*u+d[1]*v]));}
 function image(n,key){const t=n.variant[key];if(t){const c={kind:'image',part:n.part.id,texture:t,matrix:n.matrix,clip:clip(n)};if(['pelvis','leg-r','leg-l'].includes(n.part.id)&&st.config.cap&&options.waist!==false){const P=p=>point(n.matrix,p).join(',');c.clipPath='M'+P([472,800])+'L'+P([780,800])+'C'+P([778,830])+' '+P([783,875])+' '+P([790,920])+'L'+P([1254,920])+'L'+P([1254,1254])+'L'+P([0,1254])+'L'+P([0,920])+'L'+P([462,920])+'C'+P([469,875])+' '+P([474,830])+' '+P([472,800])+'Z';}if(n.part.id==='head'&&key==='texture'&&st.config.cap&&options.neck!==false){const H=p=>point(n.matrix,p).join(',');c.trimPath='M0,0L1254,0L1254,1254L0,1254Z M'+H([718,515])+'C'+H([698,521])+' '+H([675,533])+' '+H([650,531])+'L'+H([650,560])+'L'+H([725,560])+'L'+H([725,515])+'Z';if(options.trimNeck===false)c.trimPath='M0,0L1254,0L1254,1254L0,1254Z';c.clipPath='M'+H([0,0])+'L'+H([1254,0])+'L'+H([1254,1254])+'L'+H([718,1254])+'L'+H([718,517])+'C'+H([700,529])+' '+H([675,533])+' '+H([650,531])+'C'+H([611,534])+' '+H([570,516])+' '+H([540,487])+'L'+H([540,1254])+'L'+H([0,1254])+'Z';}if(n.part.id==='pelvis'&&key==='texture'&&st.config.cap&&options.waist!==false){const rise=1254/240;cmd.push({kind:'svg',part:'waist-overlap',matrix:n.matrix,clipPath:c.clipPath,svg:`<defs><clipPath id="waist-overlap-band"><rect x="${t.x}" y="${t.y-rise}" width="${t.width}" height="24"/></clipPath></defs><g clip-path="url(#waist-overlap-band)"><image href="${t.data}" x="${t.x}" y="${t.y-rise}" width="${t.width}" height="${t.height}"/></g>`});}cmd.push(c);}}
 for(const n of ordered)image(n,'backing');
 for(const n of ordered){if(n.part.id==='head')continue;image(n,'texture');}
 if(st.config.cap)for(const [side,m]of Object.entries(st.meshes)){
  const p=m.positions,A=p[0],B=p[1],D=p[3],E=p[4],F=p[5],G=p[6],H=p[7],J=p[8];
  const profile=m.contours[st.pose.family],arm=st.byId['sleeve-'+side].matrix,innerPoints=profile.inner.map(p=>point(arm,p)),outerPoints=profile.outer.map(p=>point(arm,p));
  const outerD=outerPoints[0],tangent=outerPoints[2].map((v,i)=>v-outerD[i]),length=Math.hypot(...tangent),C=outerD.map((v,i)=>v-tangent[i]/length*35);
  const outer='M'+A+'C'+B+' '+C+' '+outerD,fold='M'+F+'L'+G,hull=outer+'L'+E+'L'+F+'L'+G+'L'+H+'L'+J+'Z',seam='';
  const triangles=m.triangles.map(t=>t.map(i=>p[i]));
  const visibleInner='M'+F+'L'+innerPoints.map(p=>p.join(',')).join('L'),visibleOuter=outer+'L'+outerPoints.slice(1).map(p=>p.join(',')).join('L');
  cmd.push({kind:'mesh',part:'transition-'+side,side,hull,outer:visibleOuter,fold,inner:visibleInner,seam,triangles,torso:st.byId.torso.matrix,torsoTexture:st.byId.torso.variant.texture});
 }

 if(st.config.cap&&options.collar===true){
  const T=p=>point(st.byId.torso.matrix,p).join(','),H=p=>point(st.byId.head.matrix,p).join(',');
  const cover='M'+T([535,515])+'Q'+T([625,503])+' '+T([715,515])+'L'+T([726,552])+'Q'+T([625,647])+' '+T([524,552])+'Z';
  const rim='M'+T([544,527])+'C'+T([550,600])+' '+T([704,600])+' '+T([710,527]);
  const neck='M'+H([551,495])+'L'+H([700,495])+'L'+H([700,517])+'C'+H([697,570])+' '+H([554,570])+' '+H([551,517])+'Z';
  cmd.push({kind:'svg',part:'collar',matrix:I,svg:`<g data-garment="collar"><path d="${cover}" fill="#d5271c"/><path d="${rim}L${H([700,529])}C${H([697,574])} ${H([554,574])} ${H([551,529])}Z" fill="#e52b1e"/><path d="${rim}" fill="none" stroke="#742010" stroke-width="5" stroke-linecap="round"/><path d="${neck}" fill="#ffc275" stroke="#100d08" stroke-width="7" stroke-linejoin="round"/></g>`});
 }
 if(st.config.cap&&options.neck!==false){
  const T=p=>point(st.byId.torso.matrix,p).join(','),H=p=>point(st.byId.head.matrix,p).join(',');
  const neck='M'+H([537,480])+'L'+H([703,513])+'C'+T([701,523])+' '+T([699,529.76])+' '+T([690,542])+'C'+T([665,576])+' '+T([580,576])+' '+T([557,538])+'C'+T([545,518.173913])+' '+H([541,503])+' '+H([537,480])+'Z';
  cmd.push({kind:'svg',part:'continuous-neck',matrix:I,svg:`<path data-surface="continuous-neck" d="${neck}" fill="#fcb86e" stroke="#100d08" stroke-width="7" stroke-linejoin="round"/>`});
 }
 image(st.byId.head,'texture');
 if(st.pose.blink)cmd.push({kind:'svg',part:'blink',svg:kit.blink,matrix:st.byId.head.matrix});
 if(options.mesh)for(const m of Object.values(st.meshes))for(const t of m.triangles)cmd.push({kind:'path',points:t.map(i=>m.positions[i]),stroke:'#008b9c',width:1.5});
 return {commands:cmd,state:st};
}
export function sceneSVG(kit,time=0,style='paper',variant='cap',options={}){
 const {commands:cmd}=commands(kit,time,style,variant,options);const images=new Map();let defs='',body=options.transparent?'':'<rect width="1254" height="1254" fill="#f4f0e7"/>';
 for(let i=0;i<cmd.length;i++){const c=cmd[i];if(c.kind==='mesh'){
  const grad='g'+i,clip='h'+i,mask='m'+i,fade='f'+i,occlusion='o'+i,t=c.torsoTexture;defs+=`<filter id="black${i}"><feColorMatrix values="0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 1 0"/></filter><mask id="${occlusion}" maskUnits="userSpaceOnUse" x="0" y="0" width="1254" height="1254"><rect width="1254" height="1254" fill="white"/><g transform="matrix(${c.torso.join(' ')})"><image href="${t.data}" x="${t.x}" y="${t.y}" width="${t.width}" height="${t.height}" filter="url(#black${i})"/></g></mask>`;
  defs+=`<linearGradient id="bottom${i}" gradientUnits="userSpaceOnUse" x1="0" x2="0" y1="690" y2="720"><stop stop-color="white"/><stop offset="1" stop-color="black"/></linearGradient><mask id="bottomMask${i}" maskUnits="userSpaceOnUse" x="0" y="0" width="1254" height="1254"><g transform="matrix(${c.torso.join(' ')})"><rect width="1254" height="1254" fill="url(#bottom${i})"/></g></mask><linearGradient id="${grad}" gradientUnits="userSpaceOnUse" x1="400" y1="540" x2="850" y2="690"><stop stop-color="#d5271c"/><stop offset=".5" stop-color="#d4271b"/><stop offset="1" stop-color="#d4271b"/></linearGradient><clipPath id="${clip}"><path d="${c.hull}"/></clipPath><linearGradient id="${fade}" gradientUnits="userSpaceOnUse" x1="${c.side==='r'?510:744}" x2="${c.side==='r'?535:719}"><stop stop-color="white"/><stop offset="1" stop-color="black"/></linearGradient><mask id="${mask}" maskUnits="userSpaceOnUse" x="0" y="0" width="1254" height="1254"><g transform="matrix(${c.torso.join(' ')})"><rect width="1254" height="1254" fill="url(#${fade})"/></g></mask>`;
  body+=`<g data-part="${c.part}"><g clip-path="url(#${clip})" mask="url(#${mask})"><g mask="url(#bottomMask${i})">`;
  for(const triangle of c.triangles)body+=`<path d="${path(triangle)}" fill="url(#${grad})" stroke="url(#${grad})" stroke-width="2"/>`;
  body+=`</g></g><path d="${c.outer}" fill="none" stroke="#080906" stroke-width="8" stroke-linecap="round"/><path d="${c.fold}" mask="url(#${occlusion})" fill="none" stroke="#100d08" stroke-width="7" stroke-linejoin="round" stroke-linecap="round"/><path data-edge="inner-arm" d="${c.inner}" fill="none" stroke="#100d08" stroke-width="7" stroke-linecap="round"/></g>`;continue;
 }if(c.kind==='path'){body+=`<path d="${path(c.points)}" fill="none" stroke="${c.stroke}" stroke-width="${c.width}"/>`;continue;}if(c.clipPath)defs+=`<clipPath id="c${i}" clipPathUnits="userSpaceOnUse"><path d="${c.clipPath}"/></clipPath>`;if(c.clip)defs+=`<clipPath id="c${i}" clipPathUnits="userSpaceOnUse"><path d="${path(c.clip)}"/></clipPath>`;if(c.trimPath)defs+=`<clipPath id="trim${i}"><path d="${c.trimPath}" clip-rule="evenodd"/></clipPath>`;let content=c.svg;if(c.kind!=='svg'){let id=images.get(c.texture.data);if(!id){id='t'+images.size;images.set(c.texture.data,id);defs+=`<image id="${id}" href="${c.texture.data}" x="${c.texture.x}" y="${c.texture.y}" width="${c.texture.width}" height="${c.texture.height}"/>`;}content=`<use href="#${id}"/>`;}body+=`<g data-part="${c.part}" ${c.clip||c.clipPath?`clip-path="url(#c${i})"`:''}><g transform="matrix(${c.matrix.join(' ')})">${content}</g></g>`;if(c.trimPath){const start=body.lastIndexOf(`<g data-part="${c.part}"`);body=body.slice(0,start)+`<g clip-path="url(#trim${i})">`+body.slice(start)+`</g>`;}}
 return `<svg xmlns="http://www.w3.org/2000/svg" width="1024" height="1024" viewBox="0 0 1254 1254"><defs>${defs}</defs>${body}</svg>`;
}
