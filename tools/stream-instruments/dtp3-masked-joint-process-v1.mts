// PROVES: Generated hidden fill cannot modify canonical pixels outside the recorded mask.
// PAID-FAILURE: A good rest pose can hide green background or invented sockets under an occluder.
// proven-at: pending native masked output replay
import {readFile,writeFile,mkdir} from 'node:fs/promises';
import {createRequire} from 'node:module';
import {pathToFileURL} from 'node:url';
import path from 'node:path';
import assert from 'node:assert/strict';
const [codeRoot,mediaRoot,preparedRoot,out]=process.argv.slice(2);assert(codeRoot&&mediaRoot&&preparedRoot&&out);
const sharp=createRequire(codeRoot+'/packages/rigging/package.json')('sharp');
const {constrainHiddenFill,byteDigest,buildProduction,loadRasterInventory,verifyBuild}=await import(pathToFileURL(codeRoot+'/packages/rigging/src/node/index.ts').href);
await mkdir(out);const records=[];
for(const id of ['mator','profrod','quackster']) {
 const root=path.join(preparedRoot,id),dest=path.join(out,id);await mkdir(dest);
 const plan=JSON.parse(await readFile(path.join(root,'plan.json'),'utf8'));
 const outcome=JSON.parse(await readFile(path.join(root,'attempt-01/outcome.json'),'utf8'));
 if(!outcome.artifact){records.push({id,status:'NO_IMAGE_PROVIDER_REJECTED',httpStatus:outcome.httpStatus,qualification:'UNKNOWN'});continue;}
 const bytes=await readFile(path.join(root,'attempt-01',outcome.artifact.filename));assert.equal(byteDigest(bytes),outcome.artifact.digest);
 const metadata=await sharp(bytes,{limitInputPixels:16777216}).metadata();assert(metadata.width===1024&&metadata.height===1024&&(metadata.pages??1)===1);
 const base=await sharp(path.join(root,'base.png')).ensureAlpha().raw().toBuffer();
 const white=await sharp(path.join(root,'allowed-mask.png')).greyscale().raw().toBuffer();const mask=Uint8Array.from(white,(v)=>v===255?1:0);assert.equal(byteDigest(base),plan.baseRgbaDigest);assert.equal(byteDigest(mask),plan.allowedMaskDigest);
 const small=await sharp(bytes).ensureAlpha().resize(plan.crop.width,plan.crop.height,{kernel:'lanczos3'}).raw().toBuffer();
 const candidate=new Uint8Array(base.length);let green=0;
 for(let i=0;i<mask.length;i++)if(mask[i]){const x=i%1024-plan.crop.left,y=Math.floor(i/1024)-plan.crop.top;assert(x>=0&&y>=0&&x<plan.crop.width&&y<plan.crop.height);const j=(y*plan.crop.width+x)*4;candidate.set(small.subarray(j,j+4),i*4);if(small[j+1]>150&&small[j+1]>Math.max(small[j],small[j+2])+50)green++;}
 const constrained=constrainHiddenFill({width:1024,height:1024,rgba:base},candidate,mask);let outsideChanges=0;
 for(let i=0;i<mask.length;i++)if(!mask[i])for(let c=0;c<4;c++)if(constrained.rgba[i*4+c]!==base[i*4+c])outsideChanges++;
 assert.equal(outsideChanges,0);
 const handPng=await sharp(constrained.rgba,{raw:{width:1024,height:1024,channels:4}}).png().toBuffer();
 const prior=path.join(mediaRoot,'paper-construction-comparison-v2',id,'B');
 const p=JSON.parse(await readFile(path.join(prior,'production.json'),'utf8'));p.id=id+'-generated-hidden-fill-diagnostic';
 const inv=JSON.parse(await readFile(path.join(prior,'assets.json'),'utf8'));
 for(const [index,item] of inv.assets.entries()){const png=index===2?handPng:await readFile(path.join(prior,item.file));item.digest=byteDigest(png);await writeFile(path.join(dest,item.file),png,{flag:'wx'});for(const part of [...p.actors[0].rig.parts,...p.actors[0].visuals.drawings])if(part.assetRef===item.assetRef)part.assetDigest=item.digest;}
 await writeFile(path.join(dest,'production.json'),JSON.stringify(p,null,2)+'\n',{flag:'wx'});
 await writeFile(path.join(dest,'assets.json'),JSON.stringify(inv,null,2)+'\n',{flag:'wx'});
 const build=await buildProduction(p,path.join(dest,'build'),await loadRasterInventory(path.join(dest,'assets.json')));await verifyBuild(path.join(dest,'build'),build.manifestDigest);
 const tiles=[];for(let i=0;i<24;i++)tiles.push({input:await sharp(path.join(dest,'build/frames',String(i).padStart(6,'0')+'.png')).resize(256,256).png().toBuffer(),left:i%6*256,top:Math.floor(i/6)*256});
 await sharp({create:{width:1536,height:1024,channels:4,background:'#555555'}}).composite(tiles).png().toFile(path.join(dest,'all-exposures.png'));
 const result={id,qualification:'UNKNOWN',selection:'REJECTED_CANDIDATE',reason:id==='mator'?'Raw provider invented an open socket in the permitted area':'Raw provider extended the wrong side and left requested mask background',maskPixels:plan.allowedPixels,greenPixelsInAllowedFill:green,outsideMaskChannelChanges:outsideChanges,sourceOutputDigest:outcome.artifact.digest,constrained:constrained.receipt,manifestDigest:build.manifestDigest,frames:build.frameCount};
 await writeFile(path.join(dest,'report.json'),JSON.stringify(result,null,2)+'\n',{flag:'wx'});records.push(result);
}
await writeFile(path.join(out,'report.json'),JSON.stringify({provenance:'direct-operator-pilot',providerPosts:3,records},null,2)+'\n',{flag:'wx'});console.log(JSON.stringify(records));
