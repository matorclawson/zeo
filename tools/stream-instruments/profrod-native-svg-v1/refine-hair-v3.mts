// PROVES: A local SVG path correction removes the source hair fringe while frame commands and other assets remain identical.
// PAID-FAILURE: Vectorization faithfully traced blurred source fringe beyond the neck concealment boundary.
// proven-at: rodriveracom/ducktyper@9d9b7a00f9547b90f6db6347231b7a5e646455d7
import{readFile,writeFile,mkdir,cp}from'node:fs/promises';import{pathToFileURL}from'node:url';import{createRequire}from'node:module';import{createHash}from'node:crypto';
const[product,source,out]=process.argv.slice(2),sharp=createRequire(product+'/package.json')('sharp');
const{createNativeVectorPlayback,nativeVectorDigest,normalizeNativeSvgNode}=await import(pathToFileURL(product+'/packages/rigging/src/native-vector.ts').href);
await mkdir(out);await cp(source+'/parts',out+'/parts',{recursive:true});
const hash=b=>createHash('sha256').update(b).digest('hex');
const edits=[
 {indices:[0],oldEdge:'C 790.579 1744.41 790.679 1727.72 790.672 1711.02 C 759.155 1710.69 720.032 1712.32 689.823 1710.91 C 693.873 1708.29 700.019 1705.09 700.588 1699.93 C 698.471 1697.76 688.275 1695.16 684.224 1693.28 C 667.14 1685.34 650.192 1671.45 638.849 1656.47',newEdge:'L 762 1761.1 L 762 1606 C 754 1604 748 1625 748 1635 C 744 1661 685 1716 638.849 1656.47'},
 {indices:[3,4],oldEdge:'C 630.993 1508.27 704.318 1585.75 778.275 1632.6 C 777.781 1640.85 778.061 1649.86 778.147 1658.18',newEdge:'C 630.993 1508.27 704.318 1585.75 748 1608 C 748 1628 736 1643 720 1648'},
 {indices:[3],oldEdge:'C 741.878 1665.9 696.388 1661.1 674.521 1629.29',newEdge:'C 700 1655 684 1644 674.521 1629.29'},
 {indices:[4],oldEdge:'M 778.147 1658.18 C 741.878 1665.9 696.388 1661.1 674.521 1629.29',newEdge:'M 720 1648 C 700 1655 684 1644 674.521 1629.29'}
];
function edit(s,e,count=1){if(s.split(e.oldEdge).length!==count+1)throw Error('Expected exact original hair segment '+e.oldEdge);return s.split(e.oldEdge).join(e.newEdge);}
const originalSvg=await readFile(source+'/parts/head.svg','utf8');let partSvg=originalSvg;
// Both brown fill paths share an edge; replace their common segment twice.
for(const e of edits){if(e===edits[2])continue;partSvg=edit(partSvg,e,e.indices.length);}partSvg=edit(partSvg,edits[2]);
await writeFile(out+'/parts/head.svg',partSvg);console.log('head.svg lines '+originalSvg.split('\n').length+' -> '+partSvg.split('\n').length);
const report=[];
for(const style of ['paper','smooth']){
 const original=JSON.parse(await readFile(source+'/'+style+'-scene.json','utf8')),scene=structuredClone(original);
 const candidates=scene.assets.filter(a=>a.tree.attrs.transform?.startsWith('matrix(0.2783203125 '));
 if(candidates.length!==2)throw Error('Expected head and backing');
 const target=candidates.find(a=>a.tree.children.length>2);if(!target)throw Error('Head paint not found');
 const previous=target.digest;if(target.tree.children[0].tag!=='path'||target.tree.children[0].attrs.fill!=='rgb(0,0,0)')throw Error('Expected outer black head path');for(const e of edits)for(const i of e.indices)target.tree.children[i].attrs.d=edit(target.tree.children[i].attrs.d,e);
 target.digest=await nativeVectorDigest(target.tree);scene.provenance.approvedReferenceDigest='sha256:876f4775254ea086d3d22635c60cf44f414fd91771adca376cc34bb07dd98448';
 if(JSON.stringify(original.frames)!==JSON.stringify(scene.frames))throw Error('Frame commands changed');
 const other=scene.assets.filter(a=>a.id!==target.id);if(JSON.stringify(other)!==JSON.stringify(original.assets.filter(a=>a.id!==target.id)))throw Error('Other asset changed');
 const playback=await createNativeVectorPlayback(scene);await writeFile(out+'/'+style+'-scene.json',JSON.stringify(scene),{flag:'wx'});
 for(const frame of [0,69,101,110,138,191]){const svg=playback.sample(frame).svg;await writeFile(out+'/'+style+'-'+frame+'.svg',svg,{flag:'wx'});const crop=svg.replace(/width="1024" height="1024" viewBox="0 0 1254 1254"/,'width="1400" height="680" viewBox="440 430 350 170"');await sharp(Buffer.from(crop)).png().toFile(out+'/'+style+'-neck-'+frame+'.png');}
 report.push({style,assetId:target.id,previousDigest:previous,currentDigest:target.digest,unchangedOtherAssets:other.length,frameCommandsUnchanged:true,sourceSvgDigest:hash(Buffer.from(originalSvg)),correctedSvgDigest:hash(Buffer.from(partSvg)),edits});
}
await writeFile(out+'/hair-edit-v1.json',JSON.stringify({report},null,2)+'\n',{flag:'wx'});
