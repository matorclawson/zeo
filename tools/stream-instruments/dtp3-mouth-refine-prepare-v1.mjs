// PROVES: Native complete Mator mouths and a proportionate ProfRod smile replace rejected crop/calibration choices.
// PAID-FAILURE: Facial paint inside a safe rectangle can still be cropped or aesthetically disproportionate.
// proven-at: rodriveracom/ducktyper@85631309e04b3153f971aaefb77149a5d17ebe43
import {readFile,writeFile,mkdir} from 'node:fs/promises';
import {createRequire} from 'node:module';
import {createHash} from 'node:crypto';
import assert from 'node:assert/strict';
const [code,media,out]=process.argv.slice(2);assert(out);await mkdir(out);
const sharp=createRequire(code+'/package.json')('sharp'),N=1024;
const digest=b=>'sha256:'+createHash('sha256').update(b).digest('hex');
const raster=s=>sharp(Buffer.from(s)).resize(N,N).png().toBuffer();
const raw=b=>sharp(b).ensureAlpha().raw().toBuffer();
const files=[];
async function save(file,b){await writeFile(out+'/'+file,b,{flag:'wx'});files.push({file,bytes:Buffer.byteLength(b),digest:digest(b)});}
async function select(file,indices,count,remove=false){const bytes=await readFile(code+'/'+file),svg=bytes.toString();let i=0;const selected=svg.replace(/<path\b[^>]*\/>/g,p=>indices.includes(i++)!==remove?p:'');assert.equal(i,count);return {svg:selected,source:{file,digest:digest(bytes),zeroBasedPaths:indices,sourcePathCount:count,operation:remove?'remove':'retain'}};}
function wrap(inner){return '<svg xmlns="http://www.w3.org/2000/svg" width="1024" height="1024" viewBox="0 0 1024 1024">'+inner+'</svg>';}
function warp(svg,matrix){return wrap('<g transform="matrix('+matrix.join(' ')+')">'+svg.replace(/<svg\b[^>]*>/,'<svg width="1024" height="1024" viewBox="0 0 2048 2048">')+'</g>');}
const records=[];
for(const id of ['profrod','mator']){
 await mkdir(out+'/'+id);
 const sourceFile='packages/assets/src/assets/'+id+'/default.svg',count=id==='profrod'?203:612,removed=id==='profrod'?[88,89,90,91,92]:[338];
 const base=await select(sourceFile,removed,count,true),basePng=await raster(base.svg);await save(id+'/base.svg',base.svg);await save(id+'/base.png',basePng);
 const shapes=[];
 if(id==='profrod'){
  const canonicalMouth=await select(sourceFile,removed,count),closed=wrap('<path d="M 488 374 C 518 393 572 397 605 377" fill="none" stroke="#0b0304" stroke-width="10" stroke-linecap="round"/><path d="M 484 377 Q 488 372 492 371" fill="none" stroke="#0b0304" stroke-width="7" stroke-linecap="round"/>');
  shapes.push({cell:0,state:'mouth-closed',svg:closed,source:{kind:'authored-native-svg',reason:'Operator requested lower wider thicker closed smile',curve:'M488 374 C518 393 572 397 605 377',strokeWidth:10,cornerStrokeWidth:7}});
  shapes.push({cell:1,state:'mouth-mid',svg:warp(canonicalMouth.svg,[1,0,0,.55,0,168]),source:{...canonicalMouth.source,preparationAffine:[1,0,0,.55,0,168],reason:'Compact opening derived from canonical smiling mouth, no runtime stretch'}});
  shapes.push({cell:2,state:'mouth-wide',svg:canonicalMouth.svg,source:{...canonicalMouth.source,reason:'Restore exact canonical friendly open smile'}});
  shapes.push({cell:3,state:'rest-reference',svg:canonicalMouth.svg,source:canonicalMouth.source});
 }else{
  const canonicalMouth=await select(sourceFile,[338],612);
  shapes.push({cell:0,state:'mouth-closed',svg:warp(canonicalMouth.svg,[1,0,0,.24,0,190]),source:{...canonicalMouth.source,preparationAffine:[1,0,0,.24,0,190],reason:'Complete canonical smile compressed into held closed state'}});
  const mid=await select('packages/assets/src/assets/mator/mator-mouth-mid.svg',Array.from({length:14},(_,i)=>611+i),721);
  const wide=await select('packages/assets/src/assets/mator/mator-mouth-wide.svg',Array.from({length:32},(_,i)=>161+i),846);
  shapes.push({cell:1,state:'mouth-mid',svg:mid.svg,source:mid.source},{cell:2,state:'mouth-wide',svg:wide.svg,source:wide.source},{cell:3,state:'rest-reference',svg:canonicalMouth.svg,source:canonicalMouth.source});
 }
 const variants=[{scale:1,files:[]}];
 for(const shape of shapes){const bytes=await raster(shape.svg),b=await raw(bytes);let bounds=[N,N,-1,-1],pixels=0,oldCropLoss=0;
  for(let i=0;i<N*N;i++)if(b[i*4+3]>=32){const x=i%N,y=Math.floor(i/N);pixels++;bounds=[Math.min(bounds[0],x),Math.min(bounds[1],y),Math.max(bounds[2],x),Math.max(bounds[3],y)];if(id==='mator'&&(x<478||x>=676||y<218||y>=307))oldCropLoss++;}
  assert(pixels>50);assert(bounds[0]>8&&bounds[1]>8&&bounds[2]<1016&&bounds[3]<1016);
  const file='mouth-100-'+shape.cell+'.png';await save(id+'/mouth-'+shape.cell+'.svg',shape.svg);await save(id+'/'+file,bytes);
  await save(id+'/assembled-100-'+shape.cell+'.png',await sharp(basePng).composite([{input:bytes}]).png().toBuffer());
  variants[0].files.push({cell:shape.cell,state:shape.state,file,digest:digest(bytes),bounds,paintPixels:pixels,oldCropWouldDiscardPaintPixels:oldCropLoss,source:shape.source});
 }
 const record={id,qualification:'UNKNOWN',canonicalDigest:digest(await readFile(media+'/cast-facial-recon-v1/'+id+'-default.png')),baseDigest:digest(basePng),baseRecipe:base.source,variants,
  polygon:id==='profrod'?[[465,337],[640,337],[640,438],[465,438]]:[[478,210],[676,210],[676,310],[478,310]],
  contact:id==='profrod'?[546,380]:[590,255],provenance:'native SVG preparation; no provider call; no runtime deformation'};
 records.push(record);await save(id+'/receipt.json',JSON.stringify(record,null,2)+'\n');
}
await save('report.json',JSON.stringify(records,null,2)+'\n');
await writeFile(out+'/outputs.json',JSON.stringify(files,null,2)+'\n',{flag:'wx'});console.log(JSON.stringify(records.map(r=>({id:r.id,states:r.variants[0].files.map(f=>({state:f.state,bounds:f.bounds,oldCropLoss:f.oldCropWouldDiscardPaintPixels}))}))));
