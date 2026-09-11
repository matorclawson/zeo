// PROVES: A local SVG path correction removes the source chin fringe while frame commands and other assets remain identical.
// PAID-FAILURE: Vectorization faithfully traced blurred source fringe beyond the neck concealment boundary.
// proven-at: rodriveracom/ducktyper@9d9b7a00f9547b90f6db6347231b7a5e646455d7
import{readFile,writeFile,mkdir,cp}from'node:fs/promises';import{pathToFileURL}from'node:url';import{createRequire}from'node:module';import{createHash}from'node:crypto';
const[product,source,out]=process.argv.slice(2),sharp=createRequire(product+'/package.json')('sharp');
const{createNativeVectorPlayback,nativeVectorDigest,normalizeNativeSvgNode}=await import(pathToFileURL(product+'/packages/rigging/src/native-vector.ts').href);
await mkdir(out);await cp(source+'/parts',out+'/parts',{recursive:true});
const hash=b=>createHash('sha256').update(b).digest('hex');
const oldEdge='C 1454.37 1681.27 1428.48 1696.77 1413 1701.98 L 1412.06 1703.55 C 1413.99 1707.75 1422.83 1709.09 1427.32 1710.28 C 1412.58 1711.43 1374.07 1712.3 1358.94 1711.01 C 1357.46 1732.45 1357.13 1739.96 1358.34 1761.23 C 1350.63 1761.31 1320.51 1762.08 1314.95 1761.27';
const newEdge='C 1415.635 1671.075 1358.175 1721.347 1314.95 1738.44 L 1314.95 1761.27';
function edit(s){if(s.split(oldEdge).length!==2)throw Error('Expected exact original chin segment');return s.replace(oldEdge,newEdge);}
const originalSvg=await readFile(source+'/parts/head.svg','utf8'),partSvg=edit(originalSvg);await writeFile(out+'/parts/head.svg',partSvg);console.log('head.svg lines '+originalSvg.split('\n').length+' -> '+partSvg.split('\n').length);
const report=[];
for(const style of ['paper','smooth']){
 const original=JSON.parse(await readFile(source+'/'+style+'-scene.json','utf8')),scene=structuredClone(original);
 const candidates=scene.assets.filter(a=>a.tree.attrs.transform?.startsWith('matrix(0.2783203125 '));
 if(candidates.length!==2)throw Error('Expected head and backing');
 const target=candidates.find(a=>a.tree.children.length>2);if(!target)throw Error('Head paint not found');
 const previous=target.digest;if(target.tree.children[0].tag!=='path'||target.tree.children[0].attrs.fill!=='rgb(0,0,0)')throw Error('Expected outer black head path');target.tree.children[0].attrs.d=edit(target.tree.children[0].attrs.d);
 target.digest=await nativeVectorDigest(target.tree);scene.provenance.approvedReferenceDigest='sha256:a326dc051a5dee5022c7dd08d0afc25c1a50e05c455fa6833758a7cc5c2143df';
 if(JSON.stringify(original.frames)!==JSON.stringify(scene.frames))throw Error('Frame commands changed');
 const other=scene.assets.filter(a=>a.id!==target.id);if(JSON.stringify(other)!==JSON.stringify(original.assets.filter(a=>a.id!==target.id)))throw Error('Other asset changed');
 const playback=await createNativeVectorPlayback(scene);await writeFile(out+'/'+style+'-scene.json',JSON.stringify(scene),{flag:'wx'});
 for(const frame of [0,69,101,110,191]){const svg=playback.sample(frame).svg;await writeFile(out+'/'+style+'-'+frame+'.svg',svg,{flag:'wx'});const crop=svg.replace(/width="1024" height="1024" viewBox="0 0 1254 1254"/,'width="1000" height="680" viewBox="500 440 250 170"');await sharp(Buffer.from(crop)).png().toFile(out+'/'+style+'-neck-'+frame+'.png');}
 report.push({style,assetId:target.id,previousDigest:previous,currentDigest:target.digest,unchangedOtherAssets:other.length,frameCommandsUnchanged:true,sourceSvgDigest:hash(Buffer.from(originalSvg)),correctedSvgDigest:hash(Buffer.from(partSvg)),oldEdge,newEdge});
}
await writeFile(out+'/chin-edit-v3.json',JSON.stringify({report},null,2)+'\n',{flag:'wx'});
