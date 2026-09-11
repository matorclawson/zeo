// PROVES: A local SVG clip removes the source chin fringe while frame commands and other assets remain identical.
// PAID-FAILURE: Vectorization faithfully traced blurred source fringe beyond the neck concealment boundary.
// proven-at: rodriveracom/ducktyper@9d9b7a00f9547b90f6db6347231b7a5e646455d7
import{readFile,writeFile,mkdir,cp}from'node:fs/promises';import{pathToFileURL}from'node:url';import{createRequire}from'node:module';import{createHash}from'node:crypto';
const[product,source,out]=process.argv.slice(2),sharp=createRequire(product+'/package.json')('sharp');
const{createNativeVectorPlayback,nativeVectorDigest,normalizeNativeSvgNode}=await import(pathToFileURL(product+'/packages/rigging/src/native-vector.ts').href);
await mkdir(out);await cp(source+'/parts',out+'/parts',{recursive:true});
const node=(tag,attrs={},children=[])=>({tag,attrs,children}),clipId='profrod-clean-chin',d='M0,0L570,0L570,502L410,502L410,465C394,465 378,479 362,483L362,502L0,502Z',hash=b=>createHash('sha256').update(b).digest('hex');
const originalSvg=await readFile(source+'/parts/head.svg','utf8'),root=originalSvg.match(/<svg[^>]*>/)[0],body=originalSvg.slice(root.length,originalSvg.lastIndexOf('</svg>'));
const partSvg=root+`<defs><clipPath id="${clipId}" clipPathUnits="userSpaceOnUse"><path d="${d}" transform="scale(${2048/570} ${1804/502})"/></clipPath></defs><g clip-path="url(#${clipId})">`+body+'</g></svg>';
await writeFile(out+'/parts/head.svg',partSvg);
const report=[];
for(const style of ['paper','smooth']){
 const original=JSON.parse(await readFile(source+'/'+style+'-scene.json','utf8')),scene=structuredClone(original);
 const candidates=scene.assets.filter(a=>a.tree.attrs.transform?.startsWith('matrix(0.2783203125 '));
 if(candidates.length!==2)throw Error('Expected head and backing');
 const target=candidates.find(a=>a.tree.children.length>2);if(!target)throw Error('Head paint not found');
 const previous=target.digest;target.tree=normalizeNativeSvgNode(node('g',{},[node('defs',{},[node('clipPath',{id:clipId,clipPathUnits:'userSpaceOnUse'},[node('path',{d})])]),node('g',{'clip-path':'url(#'+clipId+')'},[target.tree])]));
 target.digest=await nativeVectorDigest(target.tree);scene.provenance.approvedReferenceDigest='sha256:a326dc051a5dee5022c7dd08d0afc25c1a50e05c455fa6833758a7cc5c2143df';
 if(JSON.stringify(original.frames)!==JSON.stringify(scene.frames))throw Error('Frame commands changed');
 const other=scene.assets.filter(a=>a.id!==target.id);if(JSON.stringify(other)!==JSON.stringify(original.assets.filter(a=>a.id!==target.id)))throw Error('Other asset changed');
 const playback=await createNativeVectorPlayback(scene);await writeFile(out+'/'+style+'-scene.json',JSON.stringify(scene),{flag:'wx'});
 for(const frame of [0,69,101,110,191]){const svg=playback.sample(frame).svg;await writeFile(out+'/'+style+'-'+frame+'.svg',svg,{flag:'wx'});const crop=svg.replace(/width="1024" height="1024" viewBox="0 0 1254 1254"/,'width="1000" height="680" viewBox="500 440 250 170"');await sharp(Buffer.from(crop)).png().toFile(out+'/'+style+'-neck-'+frame+'.png');}
 report.push({style,assetId:target.id,previousDigest:previous,currentDigest:target.digest,unchangedOtherAssets:other.length,frameCommandsUnchanged:true,sourceSvgDigest:hash(Buffer.from(originalSvg)),correctedSvgDigest:hash(Buffer.from(partSvg)),clipOriginalPixelCoordinates:d});
}
await writeFile(out+'/chin-edit-v2.json',JSON.stringify({report},null,2)+'\n',{flag:'wx'});
