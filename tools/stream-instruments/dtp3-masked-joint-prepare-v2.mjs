// PROVES: Pin canonical visible RGBA and a pre-existing hidden-only mask before a provider call.
// PAID-FAILURE: Generative visible boundary invention changed the canonical hand design.
// proven-at: pending output byte verification in this instrument revision
import {readFile,writeFile,mkdir} from 'node:fs/promises';
import {createRequire} from 'node:module';
import {createHash} from 'node:crypto';
import path from 'node:path';
import assert from 'node:assert/strict';
const [codeRoot,mediaRoot,out]=process.argv.slice(2);assert(codeRoot&&mediaRoot&&out);
const sharp=createRequire(codeRoot+'/packages/rigging/package.json')('sharp');
const hash=b=>'sha256:'+createHash('sha256').update(b).digest('hex');
const plans=JSON.parse(await readFile(path.join(mediaRoot,'cast-commissioning-v1/prepared-requests-v1.json'),'utf8')).requests;
await mkdir(out);const records=[];
for(const id of ['mator','profrod','quackster']) {
 const root=path.join(out,id);await mkdir(root);
 const prior=path.join(mediaRoot,'paper-construction-comparison-v2',id);
 const canonical=await readFile(path.join(mediaRoot,'cross-cast-canonical-parts-v3',id,'canonical.png'));
 const rgba=await sharp(canonical).ensureAlpha().raw().toBuffer();
 const ownership=await sharp(path.join(prior,'proposed-hand-ownership.png')).greyscale().raw().toBuffer();assert.equal(ownership.length,1024*1024);
 const inventory=JSON.parse(await readFile(path.join(prior,'B/assets.json'),'utf8'));
 const hand=inventory.assets[2];const priorPng=await readFile(path.join(prior,'B',hand.file));assert.equal(hash(priorPng),hand.digest);
 const previous=await sharp(priorPng).ensureAlpha().raw().toBuffer();
 const base=Buffer.alloc(rgba.length),mask=Buffer.alloc(1024*1024);let minX=1024,minY=1024,maxX=0,maxY=0;
 for(let i=0;i<mask.length;i++) {
  if(ownership[i])rgba.copy(base,i*4,i*4,i*4+4);
  if(previous[i*4+3]!==0&&base[i*4+3]===0)mask[i]=1;
  if(base[i*4+3]||mask[i]) {const x=i%1024,y=Math.floor(i/1024);minX=Math.min(minX,x);minY=Math.min(minY,y);maxX=Math.max(maxX,x);maxY=Math.max(maxY,y);}
 }
 const fill=JSON.parse(await readFile(path.join(prior,'fill.json'),'utf8'));assert.equal(hash(base),fill.baseRgbaDigest);assert.equal(hash(mask),fill.allowedMaskDigest);
 const side=Math.max(maxX-minX+1,maxY-minY+1)+64;
 const left=Math.max(0,Math.min(1024-side,Math.floor((minX+maxX+1-side)/2)));
 const top=Math.max(0,Math.min(1024-side,Math.floor((minY+maxY+1-side)/2)));
 const crop={left,top,width:side,height:side};
 const basePng=await sharp(base,{raw:{width:1024,height:1024,channels:4}}).png().toBuffer();
 const fullMask=await sharp(mask,{raw:{width:1024,height:1024,channels:1}}).linear(255).png().toBuffer();
 const target=await sharp(basePng).extract(crop).resize(1024,1024,{kernel:'nearest'}).flatten({background:'#00ff00'}).png().toBuffer();
 const editMask=await sharp(fullMask).extract(crop).resize(1024,1024,{kernel:'nearest'}).png().toBuffer();
 const identity={mator:'cream robot hand and narrow wrist with turquoise mechanisms',profrod:'warm-skinned cartoon hand and short wrist, not red sweater fabric',quackster:'warm cream duck hand and short wrist, not purple robe fabric'}[id];
 const prompt=`Edit only the missing hidden wrist material of this paper-cutout part. Image 1 is the canonical ${id} character for identity and material context. Image 2 is the isolated existing hand on flat #00FF00 green, and is the exact coordinate and scale target. Image 3 is a binary edit mask in the same coordinates: white pixels are the only permitted new material, black pixels must remain unchanged. Return Image 2 at exactly 1024 by 1024 pixels, preserving its location, orientation and scale. Fill the white mask region with a short solid continuation of the ${identity}. Continue the adjacent local colors and shading smoothly so the visible hand flows into this hidden overlap. This area will tuck behind a separate forearm cutout. Do not paint the forearm itself, armor barrel, sleeve, new fingers, a black socket, an outline across the internal overlap, a cap disc or a new accessory. Do not move, rotate, mirror, relight, reshape or redraw the existing visible hand. Keep unfilled background exactly flat green. Do not add labels, guides, a checkerboard or shadows. Return only the edited part, not the full character and not the mask. The mask defines allowed paint, not new anatomy. If an area is uncertain keep the continuation modest and consistent with the adjacent wrist.`;
 const plan=plans.find(p=>p.requestId===id+'-parts-v1');assert(plan);
 const svgPath='packages/assets/src/assets/'+id+'/'+(id==='quackster'?'quackster-default.svg':'default.svg');
 assert.equal(hash(await readFile(path.join(codeRoot,svgPath))),plan.sourceSvgDigest);assert.equal(hash(canonical),plan.inputImage.digest);
 const files={'canonical.png':canonical,'base.png':basePng,'allowed-mask.png':fullMask,'edit-target.png':target,'edit-mask.png':editMask};
 for(const [name,bytes] of Object.entries(files))await writeFile(path.join(root,name),bytes,{flag:'wx'});
 await writeFile(path.join(root,'prompt.txt'),prompt,{flag:'wx'});
 const record={id,sourceSvg:{file:svgPath,digest:plan.sourceSvgDigest},crop,baseRgbaDigest:hash(base),allowedMaskDigest:hash(mask),allowedPixels:mask.reduce((a,b)=>a+b,0),promptDigest:hash(prompt),references:['canonical.png','edit-target.png','edit-mask.png'].map(file=>({file,digest:hash(files[file])})),model:'gemini-3.1-flash-image',response_format:{type:'image',mime_type:'image/jpeg',aspect_ratio:'1:1',image_size:'1K'},status:'PREPARED_NOT_DISPATCHED',provenance:'direct-operator-pilot',qualification:'UNKNOWN',maxPosts:1,policy:'Retain and inspect original before processing. Crop registration is declared, not fitted. Clip generated color strictly to the pinned binary mask; restore canonical base elsewhere. Reject wrong dimensions and green fill. No Runtime receipt.'};
 await writeFile(path.join(root,'plan.json'),JSON.stringify(record,null,2)+'\n',{flag:'wx'});records.push(record);
}
await writeFile(path.join(out,'prepared.json'),JSON.stringify({providerCalls:0,records},null,2)+'\n',{flag:'wx'});
console.log(JSON.stringify(records.map(r=>({id:r.id,crop:r.crop,allowedPixels:r.allowedPixels}))));
