// PROVES: Authored atlas components become complete transparent assets with source provenance.
// PAID-FAILURE: A generated checkerboard is opaque artwork, not transparency.
// proven-at: UNPROVEN until import evidence and operator review are filed.
import {readFile,writeFile,mkdir,copyFile} from 'node:fs/promises';
import {createRequire} from 'node:module';
import {createHash} from 'node:crypto';
import assert from 'node:assert/strict';
const [code,root]=process.argv.slice(2);assert(root);
const sharp=createRequire(code+'/package.json')('sharp');
const gen=JSON.parse(await readFile(root+'/generation.json','utf8'));
const hash=b=>createHash('sha256').update(b).digest('hex');
const save=async(p,v)=>writeFile(p,Buffer.isBuffer(v)?v:JSON.stringify(v,null,2)+'\n',{flag:'wx'});
const ids={
 profrod:['head','torso','pelvis','sleeve-r-straight','sleeve-l-straight','sleeve-r-bent','sleeve-l-bent','leg-r','leg-l','hand-r-rest','hand-l-rest','hand-r-open','hand-l-open','hand-r-point','hand-l-point','head-blink'],
 mator:['head','torso','upper-r','upper-l','fore-r','fore-l','thigh-r','thigh-l','boot-r','boot-l','hand-r-rest','hand-l-rest','hand-r-open','hand-l-open','hand-r-point','hand-l-point'],
 quackster:['head','torso','tail','sleeve-r-bent','sleeve-l-bent','sleeve-r-straight','sleeve-l-straight','foot-r','foot-l','staff','hand-r-rest','hand-l-rest','hand-r-open','hand-l-open','hand-r-point','hand-l-point']
};
const all=[];
for(const id of Object.keys(ids)){
 const dir=root+'/'+id;await mkdir(dir);await mkdir(dir+'/parts');
 const source=await readFile(gen.generatedDirectory+'/'+gen.files[id]);await save(dir+'/source-atlas.png',source);
 const ref=await readFile(gen.sourceDirectory+'/'+id+'/canonical.png');await save(dir+'/reference.png',ref);
 const {data,info}=await sharp(source).ensureAlpha().raw().toBuffer({resolveWithObject:true});const {width:W,height:H}=info;
 // Import a uniform key matte. Preserve all non-key pixels, including cream contours.
 let keyed=0,fringe=0;const opaque=Buffer.from(data);
 for(let i=0;i<W*H;i++){
  const p=i*4,r=data[p],g=data[p+1],b=data[p+2],chroma=Math.min(r,b)-g;
  if(chroma>20&&r>140&&b>140){
   const a=Math.max(0,Math.min(1,g/240));
   if(a<.06){data.fill(0,p,p+4);keyed++;}
   else {for(let j=0;j<3;j++)data[p+j]=Math.max(0,Math.min(255,Math.round((data[p+j]-(1-a)*(j===1?0:255))/a)));data[p+3]=Math.round(a*255);fringe++;}
  }
 }
 const seen=new Uint8Array(W*H),components=[];
 for(let start=0;start<W*H;start++){
  if(seen[start]||data[start*4+3]<240)continue;
  const queue=[start];seen[start]=1;let x0=W,y0=H,x1=0,y1=0;
  for(let q=0;q<queue.length;q++){
   const at=queue[q],x=at%W,y=Math.floor(at/W);x0=Math.min(x0,x);x1=Math.max(x1,x);y0=Math.min(y0,y);y1=Math.max(y1,y);
   for(const next of [x>0?at-1:-1,x<W-1?at+1:-1,y>0?at-W:-1,y<H-1?at+W:-1])if(next>=0&&!seen[next]&&data[next*4+3]>=240){seen[next]=1;queue.push(next);}
  }
  if(queue.length>1000)components.push({indices:queue,pixels:queue.length,x:x0,y:y0,w:x1-x0+1,h:y1-y0+1,cx:(x0+x1)/2,cy:(y0+y1)/2});
 }
 assert.equal(components.length,16,id+' should have 16 distinct authored components');
 // Each component is associated by its centroid with the requested atlas slot.
 const slots=new Map();for(const c of components){const slot=Math.floor(c.cy/(H/4))*4+Math.floor(c.cx/(W/4));assert(!slots.has(slot),id+' duplicate slot '+slot);slots.set(slot,c);}
 const owners=new Uint16Array(W*H);components.forEach((c,i)=>{c.owner=i+1;for(const p of c.indices)owners[p]=c.owner;});
 const atlas=await sharp(data,{raw:{width:W,height:H,channels:4}}).png().toBuffer();await save(dir+'/atlas.png',atlas);
 const parts=[];
 for(let i=0;i<16;i++){
  const c=slots.get(i);assert(c,'missing slot '+i);const pad=4,x=Math.max(0,c.x-pad),y=Math.max(0,c.y-pad),w=Math.min(W-x,c.w+pad*2),h=Math.min(H-y,c.h+pad*2);
  const raw=await sharp(atlas).extract({left:x,top:y,width:w,height:h}).ensureAlpha().raw().toBuffer();
  // Preserve only this component and its nearest antialias fringe, never a neighbour in the padded rectangle.
  for(let yy=0;yy<h;yy++)for(let xx=0;xx<w;xx++){
   const local=(yy*w+xx)*4,global=(y+yy)*W+x+xx;if(!raw[local+3])continue;
   let owner=owners[global];
   if(owner===0){let distance=Infinity;for(let dy=-4;dy<=4;dy++)for(let dx=-4;dx<=4;dx++){const nx=x+xx+dx,ny=y+yy+dy;if(nx<0||nx>=W||ny<0||ny>=H)continue;const o=owners[ny*W+nx],dd=dx*dx+dy*dy;if(o&&dd<distance){owner=o;distance=dd;}}}
   if(owner!==c.owner)raw.fill(0,local,local+4);
  }
  const b=await sharp(raw,{raw:{width:w,height:h,channels:4}}).png().toBuffer();const name=ids[id][i];await save(dir+'/parts/'+name+'.png',b);
  parts.push({id:name,file:'parts/'+name+'.png',slot:i,width:w,height:h,sourceRect:[x,y,w,h],sha256:hash(b),solidPixels:c.pixels});
 }
 const result={id,sourceSha256:hash(source),referenceSha256:hash(ref),atlasSha256:hash(atlas),width:W,height:H,transparentPixels:keyed,edgePixelsConverted:fringe,parts};
 await save(dir+'/import.json',result);all.push(result);console.log(id,parts.map(p=>p.id+':'+p.width+'x'+p.height).join(' '));
}
await save(root+'/import-report.json',{created:new Date().toISOString(),method:'Built-in imagegen authored parts; uniform magenta matte imported as alpha; connected-component atlas slicing; no inferred anatomical cuts',characters:all});
