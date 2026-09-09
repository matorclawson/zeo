// PROVES: Mouth paint stays inside ProfRod's actual source face fill; Quackster's source eye pixels survive every frame.
// PAID-FAILURE: A generous facial rectangle can hide nose overlap or eye substitutions.
// proven-at: rodriveracom/ducktyper@85631309e04b3153f971aaefb77149a5d17ebe43
import {readFile,writeFile} from 'node:fs/promises';
import {createRequire} from 'node:module';
import assert from 'node:assert/strict';
const [code,media,prepared,speech,out]=process.argv.slice(2);assert(out);
const sharp=createRequire(code+'/packages/rigging/package.json')('sharp');
const raw=f=>sharp(f).ensureAlpha().raw().toBuffer();
async function sourceMask(file,indices,count){
 const svg=await readFile(code+'/'+file,'utf8');let index=0;
 const selected=svg.replace(/<path\b[^>]*\/>/g,p=>indices.includes(index++)?p:'');assert.equal(index,count);
 return raw(await sharp(Buffer.from(selected)).resize(1024,1024).png().toBuffer());
}
const face=await sourceMask('packages/assets/src/assets/profrod/default.svg',[85],203);
const recipe=JSON.parse(await readFile(prepared+'/profrod/receipt.json','utf8'));let mouthPixels=0;
for(const variant of recipe.variants)for(const entry of variant.files){
 const b=await raw(prepared+'/profrod/'+entry.file);
 for(let i=0;i<1024*1024;i++)if(b[i*4+3]>=32){mouthPixels++;assert(face[i*4+3]>=250,'Mouth component leaves opaque canonical facial fill');}
}
const eyes=await sourceMask('packages/assets/src/assets/quackster/quackster-default.svg',[1180,1181],1726);
const canonical=await raw(media+'/cast-facial-recon-v1/quackster-default.png'),eyePixels=[];
for(let i=0;i<1024*1024;i++)if(eyes[i*4+3]>0)eyePixels.push(i);
assert(eyePixels.length>100);
for(const file of ['base.png',...Array.from({length:4},(_,i)=>'assembled-100-'+i+'.png')]){
 const b=await raw(prepared+'/quackster/'+file);
 for(const i of eyePixels)for(let c=0;c<4;c++)assert.equal(b[i*4+c],canonical[i*4+c],file+' changes canonical eye pixel');
}
const q=JSON.parse(await readFile(speech+'/quackster-100/report.json','utf8'));
for(const frame of q.frameLedger){
 const b=await raw(speech+'/quackster-100/frames/'+frame.file);
 for(const i of eyePixels)for(let c=0;c<4;c++)assert.equal(b[i*4+c],canonical[i*4+c],'Canonical eye pixel changed');
}
const result={profrodMouthStatesChecked:12,profrodMouthPixelSamplesInsideSourceFace:mouthPixels,sourceFacePath:85,
 quacksterEyePathIndices:[1180,1181],quacksterProtectedEyePixels:eyePixels.length,quacksterFrames:q.frames,quacksterPreparedBaseAndStatesChecked:5,eyeChannelChanges:0,
 qualification:'Geometric/pixel checks only; not semantic or artistic acceptance'};
await writeFile(out,JSON.stringify(result,null,2)+'\n',{flag:'wx'});console.log(JSON.stringify(result));
