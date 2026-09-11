// PROVES: Source-pinned complete generated parts are fitted to the approved open-pose proportions with explicit transforms.
// PAID-FAILURE: SOW77 identified absent hidden artwork and self-blessed static fit as motion blind spots.
// proven-at: rodriveracom/ducktyper@fbc2086f55cc7efe76b067ad34861c4a75099f07
import {readFile,writeFile,mkdir,copyFile} from 'node:fs/promises';
import {createRequire} from 'node:module';
import {createHash} from 'node:crypto';
import {sceneSVG} from './player-v2.mjs';
const [product,input,out]=process.argv.slice(2);
if(!out)throw Error('Usage: build-v1.mjs PRODUCT INPUT NEW_OUTPUT');
const sharp=createRequire(product+'/package.json')('sharp'),size=1254;
const sha=b=>createHash('sha256').update(b).digest('hex');
const sources={};
for(const name of ['reference.png','parts-source-v2.png','presentation-source-v1.png']){
  const bytes=await readFile(input+'/'+name),{data,info}=await sharp(bytes).ensureAlpha().raw().toBuffer({resolveWithObject:true});
  if(info.width!==size||info.height!==size)throw Error('Source coordinate dimensions changed');
  if(name==='reference.png'&&sha(bytes)!=='dbdbf5bded643abfc58561d178b3fba60b737a4d5f5092995704a65c4d7820cc')throw Error('Wrong construction reference');
  const pins={'parts-source-v2.png':'26e45db6834ee27760b5581eb16a16d90655519f071243f2670a7652ef655276','presentation-source-v1.png':'8af198cec3cbb336ccb41fc14c5e6b1437f16ac31b7fcf46245fe22c6c982815'};
  if(pins[name]&&sha(bytes)!==pins[name])throw Error('Wrong authored asset '+name);
  // Exterior-connected matte removal. Enclosed eye whites and lettering remain untouched.
  const seen=new Uint8Array(size*size),queue=[];
  const bg=i=>Math.min(data[i*4],data[i*4+1],data[i*4+2])>165&&Math.max(data[i*4],data[i*4+1],data[i*4+2])-Math.min(data[i*4],data[i*4+1],data[i*4+2])<80;
  const add=i=>{if(!seen[i]&&bg(i)){seen[i]=1;queue.push(i);}};
  for(let k=0;k<size;k++){add(k);add((size-1)*size+k);add(k*size);add(k*size+size-1);}
  for(let j=0;j<queue.length;j++){const i=queue[j],x=i%size,y=Math.floor(i/size);if(x>0)add(i-1);if(x<size-1)add(i+1);if(y>0)add(i-size);if(y<size-1)add(i+size);}
  for(let i=0;i<seen.length;i++)if(seen[i])data[i*4+3]=0;
  sources[name]={bytes,data,sha256:sha(bytes),removed:queue.length};
}
await mkdir(out);await mkdir(out+'/parts');
function similarity(a,b,A,B){const ux=b[0]-a[0],uy=b[1]-a[1],vx=B[0]-A[0],vy=B[1]-A[1],den=ux*ux+uy*uy,c=(ux*vx+uy*vy)/den,s=(ux*vy-uy*vx)/den;return [c,s,-s,c,A[0]-c*a[0]+s*a[1],A[1]-s*a[0]-c*a[1]];}
const I=[1,0,0,1,0,0];
const pantsPlacement=[1,0,0,1,0,-14];
const torsoScale=(854-500)/(603-164);
const specs=[
 {id:'pelvis',parent:null,pivot:[625,871],order:0,source:'reference.png',box:[430,843,815,950],matrix:pantsPlacement,mask:(x,y)=>y<940},
 {id:'torso',parent:'pelvis',pivot:[625,843],order:7,source:'parts-source-v2.png',box:[390,130,865,635],matrix:[torsoScale,0,0,torsoScale,625-625*torsoScale,500-164*torsoScale]},
 {id:'head',parent:'torso',pivot:[625,528],order:8,source:'reference.png',box:[300,15,925,530],matrix:I,mask:(x,y)=>y<516||(x>=548&&x<=705)},
 {id:'sleeve-r',parent:'torso',pivot:[490,581],order:5,variants:{
 relaxed:{source:'parts-source-v2.png',box:[20,310,385,780],matrix:similarity([289,411],[117,713],[490,581],[309,778])},
 present:{source:'presentation-source-v1.png',box:[25,185,575,665],matrix:[0.56,0,0,0.56,490-453*.56,581-309*.56]},
 }},
 {id:'hand-r',parent:'sleeve-r',order:3,pivot:[309,778],variants:{
 relaxed:{source:'parts-source-v2.png',box:[90,830,322,1125],pivot:[309,778],matrix:[.53,0,0,.53,309-205*.53,778-887*.53]},
 present:{source:'presentation-source-v1.png',box:[75,742,567,1080],pivot:[290.64,715.96],matrix:[.36,0,0,.36,290.64-510*.36,715.96-946*.36]},
 }},
 {id:'sleeve-l',parent:'torso',pivot:[760,581],order:6,variants:{
 relaxed:{source:'parts-source-v2.png',box:[863,310,1235,780],matrix:similarity([959,411],[1135,713],[760,581],[941,778])},
 present:{source:'presentation-source-v1.png',box:[677,185,1230,665],matrix:[.56,0,0,.56,760-798*.56,581-309*.56]},
 }},
 {id:'hand-l',parent:'sleeve-l',order:4,pivot:[941,778],variants:{
 relaxed:{source:'parts-source-v2.png',box:[935,830,1160,1125],pivot:[941,778],matrix:[.53,0,0,.53,941-1044*.53,778-887*.53]},
 present:{source:'presentation-source-v1.png',box:[680,742,1175,1080],pivot:[959.92,715.96],matrix:[.36,0,0,.36,959.92-743*.36,715.96-946*.36]},
 }},
 {id:'leg-r',parent:'pelvis',pivot:[536,881],order:1,source:'reference.png',box:[385,866,639,1168],matrix:pantsPlacement,mask:(x,y)=>x<625},
 {id:'leg-l',parent:'pelvis',pivot:[714,881],order:2,source:'reference.png',box:[611,866,870,1168],matrix:pantsPlacement,mask:(x,y)=>x>=625},
];
async function bake(spec,name){
  const source=sources[spec.source],d=Buffer.from(source.data),[x0,y0,x1,y1]=spec.box;
  for(let y=0;y<size;y++)for(let x=0;x<size;x++)if(x<x0||x>=x1||y<y0||y>=y1||(spec.mask&&!spec.mask(x,y)))d[(y*size+x)*4+3]=0;
  // Each declared slot is one contiguous drawing. Remove detached exterior-border remnants,
  // preserving every pixel of the largest painted component and its enclosed details.
  const seen=new Uint8Array(size*size);let largest=[];
  for(let seed=y0*size+x0;seed<y1*size;seed++){
    if(seen[seed]||!d[seed*4+3])continue;
    const component=[seed];seen[seed]=1;
    for(let j=0;j<component.length;j++){
      const i=component[j],x=i%size,y=Math.floor(i/size);
      for(const [dx,dy] of [[-1,0],[1,0],[0,-1],[0,1],[-1,-1],[1,-1],[-1,1],[1,1]]){
        const X=x+dx,Y=y+dy,k=Y*size+X;
        if(X>=x0&&X<x1&&Y>=y0&&Y<y1&&!seen[k]&&d[k*4+3]){seen[k]=1;component.push(k);}
      }
    }
    if(component.length>largest.length)largest=component;
  }
  if(largest.length<1000)throw Error('Incomplete main component '+name);
  const keep=new Uint8Array(size*size);for(const i of largest)keep[i]=1;
  for(let i=0;i<keep.length;i++)if(!keep[i])d[i*4+3]=0;
  const raw=await sharp(d,{raw:{width:size,height:size,channels:4}}).png().toBuffer();
  const svg=`<svg xmlns="http://www.w3.org/2000/svg" width="1254" height="1254"><g transform="matrix(${spec.matrix.join(' ')})"><image width="1254" height="1254" href="data:image/png;base64,${raw.toString('base64')}"/></g></svg>`;
  const paint=await sharp(Buffer.from(svg)).png().toBuffer();
  const alpha=await sharp(paint).extractChannel(3).png().toBuffer();
  const expanded=await sharp(alpha).erode(12).blur(.4).png().toBuffer();
  const paper=await sharp({create:{width:size,height:size,channels:3,background:'#f8f2e3'}}).joinChannel(expanded).png().toBuffer();
  const {data:px}=await sharp(paper).ensureAlpha().raw().toBuffer({resolveWithObject:true});
  let left=size,top=size,right=0,bottom=0;
  for(let y=0;y<size;y++)for(let x=0;x<size;x++)if(px[(y*size+x)*4+3]>0){left=Math.min(left,x);right=Math.max(right,x+1);top=Math.min(top,y);bottom=Math.max(bottom,y+1);}
  if(right<=left)throw Error('Empty part '+name);
  const rectangle={left,top,width:right-left,height:bottom-top};
  const texture=async(buffer,suffix)=>{const b=await sharp(buffer).extract(rectangle).png().toBuffer();await writeFile(out+'/parts/'+name+suffix+'.png',b,{flag:'wx'});return {x:left,y:top,width:right-left,height:bottom-top,data:'data:image/png;base64,'+b.toString('base64'),sha256:sha(b),file:'parts/'+name+suffix+'.png'};};
  return {pivot:spec.pivot,texture:await texture(paint,''),backing:await texture(paper,'-backing'),source:spec.source,sourceBox:spec.box,sourceToCanonical:spec.matrix};
}
const parts=[];
for(const s of specs){const p={id:s.id,parent:s.parent,pivot:s.pivot,order:s.order};if(s.variants){p.variants={};for(const [family,v] of Object.entries(s.variants))p.variants[family]=await bake(v,s.id+'-'+family);}else Object.assign(p,await bake(s,s.id));parts.push(p);}
const kit={schema:'open-pose-rig/1',character:'ProfRod',created:new Date().toISOString(),width:size,height:size,source:{file:'reference.png',sha256:sources['reference.png'].sha256},sources:Object.fromEntries(Object.entries(sources).map(([k,v])=>[k,{sha256:v.sha256,removedExteriorPixels:v.removed}])),parts,poseFamilies:['relaxed','present'],status:'MOTION_CANDIDATE_UNREVIEWED',blink:'<g data-expression="blink"><ellipse cx="591" cy="315" rx="33" ry="45" fill="#ffc275"/><path d="M568 316Q591 339 614 316" fill="none" stroke="#090703" stroke-width="8" stroke-linecap="round"/><ellipse cx="730" cy="314" rx="31" ry="43" fill="#ffc275"/><path d="M710 315Q731 337 751 315" fill="none" stroke="#090703" stroke-width="8" stroke-linecap="round"/></g>',contract:{identity:'Source head and lower body; separately authored completed torso, sleeves and hands. No claim of entire canonical pixel identity.',hands:'Fixed hand-before-cuff paint order. Relaxed finger axes follow the vertical feet direction.',motion:'Two drawing families, discrete substitutions, independent shoulder/wrist/head/torso/leg motion.'}};
await writeFile(out+'/kit.json',JSON.stringify(kit)+'\n',{flag:'wx'});await copyFile(input+'/reference.png',out+'/reference.png');
for(let p=0;p<2;p++)await sharp(Buffer.from(sceneSVG(kit,0,'paper',{pose:p}))).png().toFile(out+'/pose-'+p+'.png');
await sharp(Buffer.from(sceneSVG(kit,0,'paper',{family:'relaxed',angles:{torso:0,head:0,'sleeve-r':0,'sleeve-l':0,'leg-r':0,'leg-l':0}}))).png().toFile(out+'/construction.png');
console.log(JSON.stringify({out,parts:parts.length,families:kit.poseFamilies,sources:kit.sources}));
