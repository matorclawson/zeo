// PROVES: One production material processes moving silhouettes, multiple cast poses, props and scenery.
// PAID-FAILURE: ProfRod-specific offsets and part lists left shoulders and hips without a consistent rim.
// proven-at: rodriveracom/ducktyper@99c2ad48c598c698b031f744e37d0033bf724e5b
import {readFile,writeFile,mkdir,cp,readdir} from 'node:fs/promises';
import {createRequire} from 'node:module';import {createHash} from 'node:crypto';import {pathToFileURL} from 'node:url';
const [product,prior,old,kitRoot,out]=process.argv.slice(2),require=createRequire(product+'/package.json'),sharp=require('sharp'),{XMLParser}=require('fast-xml-parser');
const {createNativeVectorPlayback,nativeVectorDigest,normalizeNativeSvgNode}=await import(pathToFileURL(product+'/packages/rigging/src/native-vector.ts').href);
const {nativeCardboardSheet:sheet}=await import(pathToFileURL(product+'/packages/rigging/src/native-cardboard.ts').href);
const n=(tag,attrs={},children=[])=>({tag,attrs:Object.fromEntries(Object.entries(attrs).map(([k,v])=>[k,String(v)])),children});const use=(id,attrs={})=>n('use',{href:'#'+id,...attrs});
const hash=b=>createHash('sha256').update(b).digest('hex');
await mkdir(out);await cp(prior+'/parts',out+'/parts',{recursive:true});await mkdir(out+'/cast');
const backing=new Set();for(const file of (await readdir(kitRoot+'/parts')).filter(f=>f.endsWith('-backing.png')))backing.add('asset-'+hash(await readFile(kitRoot+'/parts/'+file)));
const oldScene=JSON.parse(await readFile(old+'/flat-smooth-scene.json','utf8'));const flatWorld=oldScene.assets.find(a=>a.id==='depth-world').tree;
const world=n('g',{},flatWorld.children.map(p=>p.tag==='path'?sheet(p,[0,0,1254,1254]):p));const worldDigest=await nativeVectorDigest(world);
const report={source:prior,material:'shared native playback',backingLayersRemoved:[],scenes:[],qualification:'UNKNOWN'};
function withoutBackings(frame,assets){
 const ids=new Map();const collect=p=>{if(p.attrs.id)ids.set(p.attrs.id,p);p.children.forEach(collect);};collect(frame);assets.forEach(a=>ids.set(a.id,a.tree));
 const assetIds=new Set(assets.map(a=>a.id));const refs=p=>{const result=new Set(),visited=new Set();const walk=t=>{for(const [k,v]of Object.entries(t.attrs)){const ref=k==='href'?v.slice(1):/^url\(#([^)]*)\)$/.exec(v)?.[1];if(!ref||visited.has(ref))continue;visited.add(ref);if(assetIds.has(ref))result.add(ref);else if(ids.has(ref))walk(ids.get(ref));}t.children.forEach(walk);};walk(p);return [...result];};
 let removed=0;const paint=frame.children.slice(2).filter(p=>{const leaves=refs(p),isBacking=leaves.length>0&&leaves.every(id=>backing.has(id));if(isBacking)removed++;return !isBacking;});
 if(removed!==9)throw Error('Expected nine legacy backing layers, saw '+removed);
 return {paint,removed};
}
const material={rim:5,depth:9,grain:.055};
async function emit(name,scene){await writeFile(out+'/'+name+'-scene.json',JSON.stringify(scene),{flag:'wx'});const player=await createNativeVectorPlayback(scene);for(const f of [0,69,101,138,191]){const svg=player.sample(f).svg;await sharp(Buffer.from(svg)).png().toFile(out+'/'+name+'-'+f+'.png');if(f===138)await writeFile(out+'/'+name+'-frame138.svg',svg,{flag:'wx'});}report.scenes.push({name,frames:scene.frames.length,assets:scene.assets.length});console.log('compiled '+name);}
let smooth;
for(const timing of ['smooth','paper']){
 const original=JSON.parse(await readFile(prior+'/'+timing+'-scene.json','utf8'));if(timing==='smooth')smooth=original;
 const scene=structuredClone(original);scene.id='cardboard-'+timing;scene.cardboardMaterial=material;scene.assets.push({id:'cardboard-world',tree:world,digest:worldDigest,sourceDigest:worldDigest});
 scene.frames=original.frames.map(frame=>{const {paint,removed}=withoutBackings(frame,original.assets);report.backingLayersRemoved.push(removed);return n('g',{},[structuredClone(frame.children[0]),use('cardboard-world'),n('ellipse',{cx:627,cy:1148,rx:235,ry:18,fill:'#5b4935',opacity:.13}),n('g',{transform:'translate(170 320) scale(.73)'},[sheet(n('g',{},structuredClone(paint)),[0,0,1254,1254])])]);});
 await emit('profrod-'+timing,scene);
}
const parser=new XMLParser({preserveOrder:true,ignoreAttributes:false,attributeNamePrefix:'',parseAttributeValue:false,processEntities:false});
function children(entries,prefix){return entries.filter(e=>!Object.keys(e)[0].startsWith('?')&&!Object.keys(e)[0].startsWith('#')).map(e=>{const tag=Object.keys(e).find(k=>k!==':@'),attrs={...e[':@']};delete attrs.class;for(const k of Object.keys(attrs)){attrs[k]=String(attrs[k]);if(k==='id')attrs[k]=prefix+attrs[k];else attrs[k]=attrs[k].replace(/url\(#([^)]*)\)/g,(_,id)=>'url(#'+prefix+id+')');}return n(tag,attrs,children(e[tag],prefix));});}
const cast=[];for(const [id,file]of [['mator-a','mator/mator-greeting-1024x1024.svg'],['mator-b','mator/mator-studying-1024x1024.svg'],['quackster-a','quackster/quackster-explaining.svg'],['quackster-b','quackster/quackster-smug.svg']]){
 const xml=await readFile(product+'/packages/assets/src/assets/'+file,'utf8'),root=parser.parse(xml).find(e=>e.svg),vb=root[':@'].viewBox.split(/[ ,]+/).map(Number);
 const tree=normalizeNativeSvgNode(n('g',{transform:`scale(${1254/vb[2]} ${1254/vb[3]})`},children(root.svg,id+'-')));const digest=await nativeVectorDigest(tree);cast.push({id,tree,digest,sourceDigest:'sha256:'+hash(xml)});await writeFile(out+'/cast/'+id+'.svg',xml,{flag:'wx'});
}
const mug=n('path',{d:'M60 15H165V110Q165 145 113 145Q60 145 60 110Z M165 35H205Q237 35 237 73Q237 115 205 115H165V98H202Q220 98 220 73Q220 52 202 52H165Z',fill:'#b96544',stroke:'#3d3429','stroke-width':3,'fill-rule':'evenodd'});
const book=n('g',{},[n('path',{d:'M10 20L130 4L183 36L63 53Z',fill:'#edc66e',stroke:'#3d3429','stroke-width':3}),n('path',{d:'M10 20V58L63 90V53Z',fill:'#668d8b',stroke:'#3d3429','stroke-width':3}),n('path',{d:'M63 53L183 36V72L63 90Z',fill:'#f4ecd8',stroke:'#3d3429','stroke-width':3}),n('path',{d:'M70 65L175 50M70 76L175 62',fill:'none',stroke:'#bdac8d','stroke-width':2})]);
const props=n('g',{},[n('g',{transform:'translate(910 1060) scale(.7)'},[sheet(mug,[40,0,210,155])]),n('g',{transform:'translate(60 1080) scale(.9)'},[sheet(book,[0,0,200,100])])]);
const gallery=structuredClone(smooth);gallery.id='cardboard-cast-world';gallery.cardboardMaterial=material;gallery.assets.push(...cast,{id:'cardboard-world',tree:world,digest:worldDigest,sourceDigest:worldDigest});
gallery.frames=smooth.frames.map((frame,i)=>{const t=i/24,{paint}=withoutBackings(frame,smooth.assets),variant=i<96?'a':'b';return n('g',{},[structuredClone(frame.children[0]),use('cardboard-world'),n('g',{transform:'translate(-15 495) scale(.57)'},[sheet(n('g',{},structuredClone(paint)),[0,0,1254,1254])]),n('g',{transform:`translate(347 648) scale(.4) rotate(${Math.sin(t*1.2)*2} 627 1100)`},[sheet(use('mator-'+variant),[0,0,1254,1254])]),n('g',{transform:`translate(713 604) scale(.44) rotate(${Math.sin(t*1.2+1)*2} 627 1100)`},[sheet(use('quackster-'+variant),[0,0,1254,1254])]),structuredClone(props)]);});
await emit('cast-world',gallery);await writeFile(out+'/construction.json',JSON.stringify(report,null,2)+'\n',{flag:'wx'});
