// PROVES: Full isolated generated cels are keyed, registered and wired onto preserved canonical facial surroundings.
// PAID-FAILURE: Scaling a skin rectangle and cropping an open lower beak damaged anatomy.
// proven-at: rodriveracom/ducktyper@85631309e04b3153f971aaefb77149a5d17ebe43
import {readFile,writeFile,mkdir} from 'node:fs/promises';
import {createRequire} from 'node:module';
import {createHash} from 'node:crypto';
import path from 'node:path';
import assert from 'node:assert/strict';
const [code,media,commission,out]=process.argv.slice(2);assert(code&&media&&commission&&out);
const sharp=createRequire(code+'/packages/rigging/package.json')('sharp');
const sha=b=>'sha256:'+createHash('sha256').update(b).digest('hex');
const N=1024,records=[];
await mkdir(out);
const save=async(file,b)=>writeFile(path.join(out,file),b,{flag:'wx'});
const json=(file,x)=>save(file,JSON.stringify(x,null,2)+'\n');
const raw=async b=>sharp(b).ensureAlpha().raw().toBuffer();
const png=(b,w=N,h=N)=>sharp(b,{raw:{width:w,height:h,channels:4}}).png().toBuffer();
function keyGreen(input){
 const b=Buffer.from(input);
 for(let i=0;i<b.length;i+=4){
  const other=Math.max(b[i],b[i+2]),excess=Math.max(0,b[i+1]-other);
  b[i+3]=Math.max(0,255-excess);
  if(excess>15)b[i+1]=other;
  if(b[i+3]<32)b.fill(0,i,i+4);
 }
 return b;
}
function mainComponent(b,w,h){
 const labels=new Int32Array(w*h),components=[];let label=0;
 for(let i=0;i<w*h;i++)if(b[i*4+3]>=32&&!labels[i]){
  label++;const queue=[i];labels[i]=label;let count=0,box=[w,h,0,0];
  for(let q=0;q<queue.length;q++){
   const k=queue[q],x=k%w,y=Math.floor(k/w);count++;box=[Math.min(box[0],x),Math.min(box[1],y),Math.max(box[2],x),Math.max(box[3],y)];
   for(const [xx,yy]of[[x-1,y],[x+1,y],[x,y-1],[x,y+1]])if(xx>=0&&yy>=0&&xx<w&&yy<h){const j=yy*w+xx;if(!labels[j]&&b[j*4+3]>=32){labels[j]=label;queue.push(j);}}
  }
  components.push({label,count,box});
 }
 components.sort((a,b)=>b.count-a.count);assert(components.length&&components[0].count>100);
 const winner=components[0];assert(winner.box[0]>8&&winner.box[1]>8&&winner.box[2]<w-9&&winner.box[3]<h-9,'component touches cell padding');
 for(let i=0;i<w*h;i++)if(labels[i]!==winner.label)b.fill(0,i*4,i*4+4);
 return {box:winner.box,keptPixels:winner.count,discarded:components.slice(1).map(c=>({pixels:c.count,box:c.box}))};
}
function inside(x,y,p){let yes=false;for(let i=0,j=p.length-1;i<p.length;j=i++){let a=p[i],b=p[j];if((a[1]>y)!==(b[1]>y)&&x<(b[0]-a[0])*(y-a[1])/(b[1]-a[1])+a[0])yes=!yes;}return yes;}
async function provider(kind,id){
 const dir=path.join(commission,kind,id),plan=JSON.parse(await readFile(dir+'/plan.json','utf8')),receipt=JSON.parse(await readFile(dir+'/attempt-01/outcome.json','utf8'));
 assert.equal(receipt.state,'RECEIVED_ORIGINAL_AWAITING_INSPECTION');
 const bytes=await readFile(dir+'/attempt-01/'+receipt.artifact.filename);assert.equal(sha(bytes),receipt.artifact.digest);
 assert.equal(sha(await readFile(code+'/'+plan.sourceSvg.file)),plan.sourceSvg.digest);
 const metadata=await sharp(bytes).metadata();assert.equal(metadata.width,N);assert.equal(metadata.height,N);
 return {bytes,receipt,plan};
}
for(const id of ['profrod','quackster']){
 await mkdir(path.join(out,id));
 const canonicalBytes=await readFile(path.join(media,'cast-facial-recon-v1',id+'-default.png'));
 const canonical=await raw(canonicalBytes);let base,baseRecipe;
 if(id==='profrod'){
  const svg=await readFile(code+'/packages/assets/src/assets/profrod/default.svg','utf8');let index=0;
  const removed=[88,89,90,91,92];const clean=svg.replace(/<path\b[^>]*\/>/g,p=>removed.includes(index++)?'':p);assert.equal(index,203);
  const baseBytes=await sharp(Buffer.from(clean)).resize(N,N).png().toBuffer();base=await raw(baseBytes);
  await save(id+'/mouth-free.svg',clean);baseRecipe={kind:'canonical-svg-path-removal',sourceDigest:sha(svg),removedZeroBasedPathIndices:removed};
 }else{
  const generated=await provider('base',id);const candidate=keyGreen(await raw(generated.bytes));base=Buffer.from(canonical);
  const polygon=[[396,178],[422,147],[453,151],[515,182],[580,230],[634,270],[634,330],[620,365],[574,396],[538,407],[492,411],[451,405],[418,391],[396,377],[298,389],[298,277],[371,277],[380,216]];
  const sourceSvg=await readFile(code+'/packages/assets/src/assets/quackster/quackster-default.svg','utf8');let eyeIndex=0;
  const eyeSvg=sourceSvg.replace(/<path\b[^>]*\/>/g,p=>[1180,1181].includes(eyeIndex++)?p:'');assert.equal(eyeIndex,1726);
  const eyeAlpha=await raw(await sharp(Buffer.from(eyeSvg)).resize(N,N).png().toBuffer());
  const protectedEyes={sourcePathIndices:[1180,1181],method:'exact canonical eye raster alpha'};
  for(let y=0;y<N;y++)for(let x=0;x<N;x++)if(inside(x+.5,y+.5,polygon)&&eyeAlpha[(y*N+x)*4+3]===0){const i=(y*N+x)*4;let weight=1;
   if(canonical[i+3]===255&&candidate[i+3]===255&&Math.min(...canonical.subarray(i,i+3))>100&&Math.min(...candidate.subarray(i,i+3))>100){
    let distance=Infinity;for(let k=0;k<polygon.length;k++){const a=polygon[k],b=polygon[(k+1)%polygon.length],dx=b[0]-a[0],dy=b[1]-a[1],t=Math.max(0,Math.min(1,((x+.5-a[0])*dx+(y+.5-a[1])*dy)/(dx*dx+dy*dy)));distance=Math.min(distance,Math.hypot(x+.5-a[0]-t*dx,y+.5-a[1]-t*dy));}
    weight=Math.min(1,distance/12);
   }
   for(let c=0;c<4;c++)base[i+c]=Math.round(candidate[i+c]*weight+canonical[i+c]*(1-weight));}
  baseRecipe={kind:'registered-face-plate-with-canonical-eyes',providerDigest:generated.receipt.artifact.digest,polygon,protectedEyes,semanticQualification:'UNKNOWN',boundaryBlend:'12px inside polygon only where source and candidate are fully opaque light facial paint; no black/colored component blending'};
 }
 let baseChangedPixels=0,changeBounds=[N,N,0,0];const changedMask=Buffer.alloc(N*N);
 for(let i=0;i<N*N;i++)if([0,1,2,3].some(c=>canonical[i*4+c]!==base[i*4+c])){baseChangedPixels++;changedMask[i]=255;const x=i%N,y=Math.floor(i/N);changeBounds=[Math.min(changeBounds[0],x),Math.min(changeBounds[1],y),Math.max(changeBounds[2],x),Math.max(changeBounds[3],y)];}
 await save(id+'/base.png',await png(base));await save(id+'/base-changed-mask.png',await sharp(changedMask,{raw:{width:N,height:N,channels:1}}).png().toBuffer());
 const sheet=await provider(id==='profrod'?'mouths':'beaks',id),cells=[];
 for(let cell=0;cell<4;cell++){
  const input=await sharp(sheet.bytes).extract({left:cell%2*512,top:Math.floor(cell/2)*512,width:512,height:512}).ensureAlpha().raw().toBuffer();
  const keyed=keyGreen(input),component=mainComponent(keyed,512,512),box=component.box;
  let ax=(box[0]+box[2])/2,ay;
  if(id==='profrod'){
   const x=Math.round(ax);for(let y=0;y<512;y++)if(keyed[(y*512+x)*4+3]>=128){ay=y;break;}
  }else{
   let minimum=512,points=[];
   for(let y=box[1];y<Math.min(512,box[1]+20);y++)for(let x=Math.round(ax)-40;x<=Math.round(ax)+40;x++)if(keyed[(y*512+x)*4+3]>=128){if(y<minimum){minimum=y;points=[];}if(y===minimum)points.push(x);}
   assert(points.length);ax=points.reduce((a,b)=>a+b,0)/points.length;ay=minimum+1;
  }
  assert(Number.isFinite(ay));const bytes=await png(keyed,512,512);await save(id+'/cell-'+cell+'.png',bytes);
  cells.push({cell,bytes,component,anchor:[ax,ay]});
 }
 const scale=(id==='profrod'?128:248)/Math.max(...cells.map(c=>c.component.box[2]-c.component.box[0]+1));
 const anchor=id==='profrod'?[546,363]:[446,276],variants=[];
 for(const factor of id==='profrod'?[1,.85,.7]:[1]){
  const scaleId=Math.round(factor*100),assetFiles=[];
  for(const cell of cells){
   const closedCalibration=id==='profrod'&&cell.cell===0?.72:1;
   const s=scale*factor*closedCalibration,tx=anchor[0]-s*cell.anchor[0],ty=anchor[1]-s*cell.anchor[1];
   const svg=`<svg xmlns="http://www.w3.org/2000/svg" width="1024" height="1024"><image width="512" height="512" transform="matrix(${s} 0 0 ${s} ${tx} ${ty})" href="data:image/png;base64,${cell.bytes.toString('base64')}"/></svg>`;
   const bytes=await sharp(Buffer.from(svg)).png().toBuffer(),name=`mouth-${scaleId}-${cell.cell}.png`;await save(id+'/'+name,bytes);
   const combined=await sharp(await png(base)).composite([{input:bytes}]).png().toBuffer();await save(id+`/assembled-${scaleId}-${cell.cell}.png`,combined);
   assetFiles.push({cell:cell.cell,file:name,digest:sha(bytes),sourceCellDigest:sha(cell.bytes),imageRegistration:anchor,closedCalibration,transform:[s,0,0,s,tx,ty]});
  }
  variants.push({scale:factor,files:assetFiles});
 }
 const record={id,canonicalDigest:sha(canonicalBytes),sourceSheetDigest:sheet.receipt.artifact.digest,providerId:sheet.receipt.providerId,
  baseRecipe,baseChangedPixels,changeBounds,baseDigest:sha(await png(base)),
  keying:{method:'green excess over max red/blue; despill; alpha below32 removed; largest 4-connected component per isolated cell',alphaThreshold:32},
  cells:cells.map(({bytes,...c})=>({...c,digest:sha(bytes)})),variants,qualification:'UNKNOWN'};
 records.push(record);await json(id+'/receipt.json',record);
}
await json('report.json',{records,scope:'Two prepared facial families; operator visual acceptance required. No generated art automatically promoted.'});
console.log(JSON.stringify(records.map(r=>({id:r.id,baseChangedPixels:r.baseChangedPixels,changeBounds:r.changeBounds,variants:r.variants.length}))));
