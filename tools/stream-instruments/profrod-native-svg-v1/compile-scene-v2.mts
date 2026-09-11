// PROVES: Approved skeletal command output compiles into validated native SVG scenes for both production surfaces.
// PAID-FAILURE: Geometry and native paths existed separately but production still painted PNG attachments.
// proven-at: rodriveracom/ducktyper@77c33d406d41c08457dfac52d5f1313bcc1b0781
import {readFile,writeFile,mkdir,readdir} from 'node:fs/promises';
import {createRequire} from 'node:module';
import {createHash} from 'node:crypto';
import {pathToFileURL} from 'node:url';
import {sceneSVG} from '../shoulder-transition-v1/player-v25.mjs';
const [product,source,vectors,out]=process.argv.slice(2);
if(!product||!source||!vectors||!out)throw Error('PRODUCT APPROVED_SOURCE VECTOR_ROOT NEW_OUTPUT required');
const require=createRequire(product+'/package.json'),sharp=require('sharp'),{XMLParser}=require('fast-xml-parser');
const {normalizeNativeSvgNode,nativeVectorDigest,createNativeVectorPlayback}=await import(pathToFileURL(product+'/packages/rigging/src/native-vector.ts').href);
const {compareVectorFidelity}=await import(pathToFileURL(product+'/packages/cast-art-pipeline/src/core/vectorFidelity.ts').href);
const parser=new XMLParser({preserveOrder:true,ignoreAttributes:false,attributeNamePrefix:'',parseAttributeValue:false,processEntities:false});
const hash=(b)=>createHash('sha256').update(b).digest('hex');
const node=(tag,attrs={},children=[])=>({tag,attrs,children});
function parse(xml){if(/<!DOCTYPE|<!ENTITY/i.test(xml))throw Error('XML declarations forbidden');const entries=parser.parse(xml);const root=entries.find(x=>x.svg);if(!root)throw Error('No SVG root');return root;}
function children(entries,prefix='') {return entries.filter(x=>!Object.keys(x)[0].startsWith('?')&&!Object.keys(x)[0].startsWith('#')).map(entry=>{
 const tag=Object.keys(entry).find(x=>x!==':@'),attrs={...entry[':@']};delete attrs.class;
 for(const key of Object.keys(attrs)){attrs[key]=String(attrs[key]);if(key==='id')attrs[key]=prefix+attrs[key];else if(key==='href'||key==='xlink:href'){if(attrs[key].startsWith('#'))attrs[key]='#'+prefix+attrs[key].slice(1);if(key==='xlink:href'){attrs.href=attrs[key];delete attrs[key];}}else attrs[key]=attrs[key].replace(/url\(#([^)]*)\)/g,(_,id)=>'url(#'+prefix+id+')');}
 return node(tag,attrs,children(entry[tag],prefix));
});}
await mkdir(out);await mkdir(out+'/parts');await mkdir(out+'/fidelity');
const map=new Map(),assets=[],fidelity=[];
const dirs=['pilot-head-v1','pilot-torso-v1','remaining-parts-v2'];
for(const filename of (await readdir(source+'/parts')).filter(x=>x.endsWith('.png')).sort()){
 const name=filename.slice(0,-4),png=await readFile(source+'/parts/'+filename),sourceHash=hash(png);let svg;
 for(const dir of dirs){try{svg=await readFile(vectors+'/'+dir+'/'+name+'.svg','utf8');break;}catch(e){if(e.code!=='ENOENT')throw e;}}
 if(!svg)throw Error('Missing vector '+name);
 const root=parse(svg),a=root[':@'],vb=a.viewBox.trim().split(/[ ,]+/).map(Number),meta=await sharp(png).metadata();
 const id='asset-'+sourceHash,prefix=id+'-';
 const tree=normalizeNativeSvgNode(node('g',{transform:`matrix(${meta.width/vb[2]} 0 0 ${meta.height/vb[3]} ${-vb[0]*meta.width/vb[2]} ${-vb[1]*meta.height/vb[3]})`},children(root.svg,prefix)));
 assets.push({id,sourceDigest:'sha256:'+sourceHash,digest:await nativeVectorDigest(tree),tree});map.set(sourceHash,{id,width:meta.width,height:meta.height});
 await writeFile(out+'/parts/'+name+'.svg',svg,{flag:'wx'});
 const comparison=await compareVectorFidelity(png,Buffer.from(svg),meta.width,meta.height);
 await writeFile(out+'/fidelity/'+name+'.png',comparison.differencePng);
 const native=await sharp(Buffer.from(svg)).resize(meta.width,meta.height,{fit:'fill'}).ensureAlpha().raw().toBuffer();
 const original=await sharp(png).ensureAlpha().raw().toBuffer();let intersection=0,union=0;
 for(let i=3;i<original.length;i+=4){const a=original[i]>=128,b=native[i]>=128;intersection+=Number(a&&b);union+=Number(a||b);}
 fidelity.push({name,sourceHash,vectorHash:hash(Buffer.from(svg)),alphaIoU:intersection/union,...Object.fromEntries(Object.entries(comparison).filter(([k])=>!k.toLowerCase().includes('png')))});
}
function replaceImages(n){if(n.tag==='image'){
 const {href,x='0',y='0',width,height,...rest}=n.attrs;
 if(!href?.startsWith('data:image/png;base64,'))throw Error('Unexpected image source');
 const asset=map.get(hash(Buffer.from(href.split(',')[1],'base64')));if(!asset)throw Error('Unknown original texture');
 return node('g',rest,[node('use',{href:'#'+asset.id,transform:`matrix(${Number(width)/asset.width} 0 0 ${Number(height)/asset.height} ${x} ${y})`})]);
 }return node(n.tag,n.attrs,n.children.map(replaceImages));}
const kit=JSON.parse(await readFile(source+'/kit.json','utf8'));
const sourceRigDigest='sha256:'+hash(await readFile(new URL('../shoulder-transition-v1/player-v25.mjs',import.meta.url)));
for(const style of ['paper','smooth']){
 const frames=[];for(let frame=0;frame<192;frame++){const root=parse(sceneSVG(kit,frame/24,style,'cap'));frames.push(normalizeNativeSvgNode(replaceImages(node('g',{},children(root.svg)))));}
 const scene={schemaVersion:'ducktyper-native-vector-scene/1',experimentalArticulated:true,id:'profrod-native-'+style,width:1024,height:1024,fps:24,durationInFrames:192,viewBox:[0,0,1254,1254],assets,frames,provenance:{approvedReferenceDigest:'sha256:835bccaa3f5da9c55eb0b245914aed7ca57ff5fc502294dab08114eb82c08c69',sourceRigDigest}};
 const playback=await createNativeVectorPlayback(scene);
 await writeFile(out+'/'+style+'-scene.json',JSON.stringify(scene));
 for(const frame of [0,68,101,110,149,191]){
  const svg=playback.sample(frame).svg;await writeFile(out+'/'+style+'-'+frame+'.svg',svg);
  const native=await sharp(Buffer.from(svg)).png().toBuffer();await writeFile(out+'/'+style+'-'+frame+'.png',native);
  const approved=await sharp(Buffer.from(sceneSVG(kit,frame/24,style,'cap'))).png().toBuffer();
  await sharp({create:{width:2048,height:1024,channels:4,background:'#f4f0e7'}}).composite([{input:approved,left:0,top:0},{input:native,left:1024,top:0}]).png().toFile(out+'/'+style+'-'+frame+'-comparison.png');
 }
 console.log(style+' frames='+frames.length+' assets='+assets.length+' bytes='+JSON.stringify(scene).length);
}
await writeFile(out+'/fidelity.json',JSON.stringify({qualification:'UNKNOWN',note:'Measured conversion differences are not visual approval. Original source defines silhouette truth.',parts:fidelity},null,2)+'\n');
