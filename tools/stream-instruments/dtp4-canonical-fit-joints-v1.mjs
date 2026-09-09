// PROVES: Parent/child paint intersects over the delivered pose/drawing envelope, and pixel controls reject displacement.
// PAID-FAILURE: A lower global error permitted empty space at limb attachments.
// proven-at: UNPROVEN until joint-regression.json.
import{readFile,writeFile}from'node:fs/promises';import{createRequire}from'node:module';import{pathToFileURL}from'node:url';import assert from'node:assert/strict';import{sceneSVG}from'./dtp4-canonical-fit-player-v1.mjs';
const[code,root]=process.argv.slice(2),sharp=createRequire(code+'/packages/cast-art-pipeline/package.json')('sharp'),{compareVectorFidelity}=await import(pathToFileURL(code+'/packages/cast-art-pipeline/src/core/vectorFidelity.ts')),records=[];
for(const id of['profrod','mator','quackster']){
 const kit=JSON.parse(await readFile(root+'/'+id+'/kit.json','utf8'));kit.assets={};for(const d of Object.values(kit.drawings))kit.assets[d.id]='data:image/png;base64,'+(await readFile(root+'/'+id+'/'+d.file)).toString('base64');
 const pairs=new Map(),failures=[];
 for(const sleeve of id==='mator'?[null]:['straight','bent'])for(const hand of['rest','open','point'])for(let pose=0;pose<6;pose++){
  const options={pose,hand,sleeve:sleeve??undefined,transparent:true},svg=sceneSVG(kit,0,'cutout',options),masks={};
  for(const part of kit.parts){const one=svg.replace(/<g data-part="([^"]+)"[\s\S]*?<\/g><\/g>/g,(group,name)=>name===part.id?group:'');masks[part.id]=await sharp(Buffer.from(one)).resize(275,260).ensureAlpha().raw().toBuffer();}
  for(const part of kit.parts.filter(p=>p.parent)){const a=masks[part.id],b=masks[part.parent];let shared=0;for(let i=3;i<a.length;i+=4)if(a[i]>128&&b[i]>128)shared++;const key=part.parent+' → '+part.id;pairs.set(key,Math.min(pairs.get(key)??Infinity,shared));if(shared===0)failures.push({parent:part.parent,child:part.id,pose,hand,sleeve});}
 }
 const target=await readFile(root+'/fit/'+id+'-target.png'),shiftedSvg='<svg xmlns="http://www.w3.org/2000/svg" width="1100" height="1040"><image x="40" y="0" width="1100" height="1040" href="data:image/png;base64,'+target.toString('base64')+'"/></svg>',shifted=await sharp(Buffer.from(shiftedSvg)).png().toBuffer(),aa=await compareVectorFidelity(target,target,550,520),ab=await compareVectorFidelity(target,shifted,550,520),candidate=await sharp(Buffer.from(sceneSVG(kit,0,'cutout',{transparent:true}))).png().toBuffer(),large=await compareVectorFidelity(target,candidate,550,520);assert.equal(aa.pixelMeanAbsoluteError,0);assert(ab.pixelMeanAbsoluteError>0);records.push({id,combinations:id==='mator'?18:36,minimumSharedPixels:Object.fromEntries(pairs),disconnected:failures,controls:{exactMAE:aa.pixelMeanAbsoluteError,translated40pxMAE:ab.pixelMeanAbsoluteError},candidateMAEAt550:large.pixelMeanAbsoluteError});console.log(id,JSON.stringify(records.at(-1)));
}
await writeFile(root+'/joint-regression.json',JSON.stringify({created:new Date().toISOString(),maskResolution:[275,260],records,scope:'Every part-to-parent pair for six poses, all three hand states, and both authored sleeve states. Quackster gripping staff hand stays gripping; its separate open-hand cuff sweep is in fit-evidence.json.'},null,2)+'\n',{flag:'wx'});
assert(records.every(r=>r.disconnected.length===0),'Disconnected parent/child artwork; inspect recorded pose before delivery');
