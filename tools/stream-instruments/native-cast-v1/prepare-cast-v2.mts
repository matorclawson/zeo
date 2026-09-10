// PROVES: Native cast parts preserve source joint placement and compile through the shared production resolver.
// PAID-FAILURE: Whole-sheet sway does not exercise articulated joints or equipment mounts.
// proven-at: pending native cast production gate
import{readFile,writeFile,mkdir}from'node:fs/promises';import{createRequire}from'node:module';import{pathToFileURL}from'node:url';import{createHash}from'node:crypto';import assert from'node:assert/strict';
import{resolve}from'../dtp4-canonical-fit-player-v2.mjs';
const[product,source,vectors,out]=process.argv.slice(2),require=createRequire(product+'/package.json'),{XMLParser}=require('fast-xml-parser');
const {normalizeNativeSvgNode,nativeVectorDigest,createNativeVectorPlayback}=await import(pathToFileURL(product+'/packages/rigging/src/native-vector.ts').href);
const {createNativeCharacterPlayer}=await import(pathToFileURL(product+'/packages/rigging/src/native-character.ts').href);
const{compose,translation,rotation,scaling}=await import(pathToFileURL(product+'/packages/rigging/src/affine.ts').href);
const hash=b=>'sha256:'+createHash('sha256').update(b).digest('hex');const node=(tag,attrs={},children=[])=>({tag,attrs,children});
const parser=new XMLParser({preserveOrder:true,ignoreAttributes:false,attributeNamePrefix:'',parseAttributeValue:false,processEntities:false});
function children(entries,prefix){return entries.filter(x=>!Object.keys(x)[0].startsWith('?')&&!Object.keys(x)[0].startsWith('#')).map(entry=>{const tag=Object.keys(entry).find(x=>x!==':@'),attrs={...entry[':@']};delete attrs.class;for(const key of Object.keys(attrs)){attrs[key]=String(attrs[key]);if(key==='id')attrs[key]=prefix+attrs[key];else if(key==='href'||key==='xlink:href'){if(!attrs[key].startsWith('#'))throw Error('External ref');attrs.href='#'+prefix+attrs[key].slice(1);if(key==='xlink:href')delete attrs[key];}else attrs[key]=attrs[key].replace(/url\(#([^)]*)\)/g,(_,id)=>'url(#'+prefix+id+')');}return node(tag,attrs,children(entry[tag],prefix));});}
await mkdir(out);const report={characters:[],qualification:'UNKNOWN',source};
for(const character of ['quackster','mator']){
 const root=source+'/'+character,original=JSON.parse(await readFile(root+'/kit.json','utf8')),assets=[],drawings=[];await mkdir(out+'/'+character);await mkdir(out+'/'+character+'/parts');
 for(const d of Object.values(original.drawings) as any[]){const svg=await readFile(vectors+'/'+character+'/'+d.id+'.svg','utf8');if(/<!DOCTYPE|<!ENTITY/i.test(svg))throw Error('XML declaration');const parsed=parser.parse(svg).find(x=>x.svg),vb=parsed[':@'].viewBox.split(/[ ,]+/).map(Number),id='asset-'+d.id;
 const tree=normalizeNativeSvgNode(node('g',{transform:`matrix(${d.width/vb[2]} 0 0 ${d.height/vb[3]} ${-vb[0]*d.width/vb[2]} ${-vb[1]*d.height/vb[3]})`},children(parsed.svg,id+'-')));
 assets.push({id,tree,sourceDigest:hash(await readFile(root+'/'+d.file)),digest:await nativeVectorDigest(tree)});
 const owner=original.parts.find(p=>p.drawing===d.id||Object.values(p.variants).includes(d.id)),sockets={};
 for(const[name,point]of Object.entries(owner?.sockets??{}) as any){const p=['elbow','wrist','knee'].includes(name)&&/^(upper|fore|thigh|sleeve)-/.test(owner.id)?d.axis:point;sockets[name]=[p[0]*d.width,p[1]*d.height];}
 // Authored equipment anchor on head; adding a mount later does not replace the head drawing.
 if(owner?.id==='head')sockets.crown=[d.width*.5,d.height*.08];
 drawings.push({id:d.id,asset:id,transform:compose(compose(rotation(d.imageAngle*Math.PI/180),scaling([d.scale,d.scale])),translation([-d.pivotPixels[0],-d.pivotPixels[1]])),sockets});
 await writeFile(out+'/'+character+'/parts/'+d.id+'.svg',svg,{flag:'wx'});
 }
 const body=original.parts.filter(p=>p.id!=='staff');const parts=body.map(p=>({id:p.id,parent:p.parent,socket:p.socket,drawing:p.drawing,angle:p.angle,order:original.drawings[p.drawing].paintOrder??p.order,variants:[...new Set(Object.values(p.variants))]}));
 const rootPosition=resolve(original,0,'cutout').nodes[0].position;
 const makeKey=(time,pose)=>{const r=resolve(original,0,'cutout',{pose}),states={};for(const p of body){const n=r.nodes.find(n=>n.part.id===p.id),parent=r.nodes.find(n=>n.part.id===p.parent);states[p.id]={angle:n.angle-(parent?.angle??0)-p.angle,drawing:n.drawingId};}return{time,root:r.nodes[0].position.map((v,i)=>v-rootPosition[i]),parts:states};};
 const gesture={id:'gesture-demo',duration:8,keys:[...[[0,0],[1.3,1],[2.6,2],[4,3],[5.4,4],[6.8,5]].map(([t,p])=>makeKey(t,p)),makeKey(8,5)]};
 const actions=[gesture,...[['idle',0],['present',1],['point',2],['explain',3]].map(([id,pose])=>({id,duration:2,keys:[makeKey(0,pose),makeKey(2,pose)]}))];
 const slots=[{id:'headwear',part:'head',socket:'crown'}],equipment=[];if(character==='quackster'){slots.push({id:'right-hand',part:'hand-r',socket:'grip'});const staff=original.parts.find(p=>p.id==='staff');equipment.push({id:'staff',slot:'right-hand',mounts:[{view:'canonical',drawing:'staff',angle:staff.angle,order:staff.order}]});}
 const kit={schemaVersion:'ducktyper-native-character/1',id:character,width:1024,height:1024,viewBox:original.canvas?.viewBox??[-40,100,1100,1040],assets,drawings,views:[{id:'canonical',facing:character==='quackster'?'three-quarter-left':'three-quarter-right',root:rootPosition,parts,actions,slots}],equipment,cardboardMaterial:{depth:12,core:'#c6ab7c',coreFraction:.55},provenance:{approvedReferenceDigest:hash(await readFile(root+'/reference.png')),sourceRigDigest:hash(await readFile(root+'/kit.json'))}};
 const player=await createNativeCharacterPlayer(kit),equipmentIds=equipment.map(e=>e.id),checks=[];
 for(let pose=0;pose<6;pose++){const expected=resolve(original,0,'cutout',{pose}),sample=player.sample({view:'canonical',action:'gesture-demo',time:[0,1.3,2.6,4,5.4,6.8][pose],timing:'paper',equipment:equipmentIds});for(const p of body){const old=expected.nodes.find(n=>n.part.id===p.id),newPart=sample.parts.find(n=>n.id===p.id),d=old.drawing;const wanted=compose(compose(translation(old.position),rotation(old.angle*Math.PI/180)),compose(compose(rotation(d.imageAngle*Math.PI/180),scaling([d.scale,d.scale])),translation([-d.pivotPixels[0],-d.pivotPixels[1]])));assert(wanted.every((v,i)=>Math.abs(v-newPart.frame[i])<1e-7));}checks.push({pose,partTransformsPreserved:body.length});}
 await writeFile(out+'/'+character+'/character.json',JSON.stringify(kit),{flag:'wx'});
 for(const timing of ['smooth','paper']){const scene=player.compile({view:'canonical',action:'gesture-demo',timing,equipment:equipmentIds},24,192);const [x,y,w,h]=scene.viewBox;scene.frames=scene.frames.map(frame=>node('g',{},[node('rect',{x:String(x-w),y:String(y-h),width:String(w*3),height:String(h*3),fill:'#f3eee4'}),frame]));await createNativeVectorPlayback(scene);await writeFile(out+'/'+character+'/'+timing+'-scene.json',JSON.stringify(scene),{flag:'wx'});}
 report.characters.push({character,parts:parts.length,drawings:drawings.length,equipment:equipmentIds,checks});console.log('compiled '+character);
}
await writeFile(out+'/construction.json',JSON.stringify(report,null,2),{flag:'wx'});
