// PROVES: Native depth studies retain approved ink assets and front command trees with identical motion.
// PAID-FAILURE: Material depth must not reconstruct the repaired shoulder, neck or waist boundaries.
// proven-at: rodriveracom/ducktyper@9d9b7a00f9547b90f6db6347231b7a5e646455d7
import {readFile,writeFile,mkdir,cp} from 'node:fs/promises';
import {pathToFileURL} from 'node:url';
import {createRequire} from 'node:module';
const [product,prior,out]=process.argv.slice(2),sharp=createRequire(product+'/package.json')('sharp');
const {createNativeVectorPlayback,nativeVectorDigest}=await import(pathToFileURL(product+'/packages/rigging/src/native-vector.ts').href);
const n=(tag,attrs={},children=[])=>({tag,attrs:Object.fromEntries(Object.entries(attrs).map(([k,v])=>[k,String(v)])),children});
const use=(id,attrs={})=>n('use',{href:'#'+id,...attrs});
const isolated=(input)=>{const copy=structuredClone(input);const walk=(node)=>{for(const[k,v]of Object.entries(node.attrs)){if(k==='id')node.attrs[k]='relief-'+v;else if(k==='href'&&v.startsWith('#'))node.attrs[k]='#relief-'+v.slice(1);else node.attrs[k]=v.replace(/url\(#([^)]*)\)/g,'url(#relief-$1)');}node.children.forEach(walk);};walk(copy);return copy;};
const fillFilter=(id,color)=>{const rgb=color.match(/../g).map(x=>parseInt(x,16)/255);return n('filter',{id,x:'-30%',y:'-30%',width:'160%',height:'160%','color-interpolation-filters':'sRGB'},[n('feColorMatrix',{type:'matrix',values:`0 0 0 0 ${rgb[0]} 0 0 0 0 ${rgb[1]} 0 0 0 0 ${rgb[2]} 0 0 0 1 0`})]);};
let seed=672;const rand=()=>{seed=(1664525*seed+1013904223)>>>0;return seed/4294967296;};let grain='';for(let i=0;i<2100;i++){const x=(rand()*1254).toFixed(2),y=(rand()*1254).toFixed(2);grain+=`M${x} ${y}l${(1+rand()*2.7).toFixed(2)} ${(rand()*.7).toFixed(2)}`;}
const world=(material)=>{const raised=material!=='flat',thick=material==='cardboard'?13:4,items=[];
 const paper=(id,path,color)=>{if(raised){items.push(n('path',{d:path,fill:'#64513d',opacity:.12,transform:'translate(8 15)'}));items.push(n('path',{d:path,fill:'#b5986f',transform:`translate(3 ${thick})`}));}items.push(n('path',{d:path,fill:color,stroke:raised?'#eee9db':'none','stroke-width':3,'stroke-linejoin':'round'}));};
 items.push(n('rect',{x:0,y:0,width:1254,height:1254,fill:'#e8ebe2'}));
 paper('sun','M1100 188a70 70 0 1 0 -140 0a70 70 0 1 0 140 0','#edc76f');
 paper('cloud1','M76 282C35 269 48 218 85 216C91 167 158 160 181 205C220 181 264 206 259 239C299 237 317 279 285 296L93 296Q76 296 76 282Z','#faf7eb');
 paper('cloud2','M853 370C820 334 847 293 881 302C907 265 956 279 965 311C1004 292 1047 318 1032 352C1085 340 1100 393 1062 401L879 401Q853 401 853 370Z','#f6f2e4');
 paper('hill-back','M0 784C146 590 267 593 397 766C535 643 692 673 805 794C949 621 1131 641 1254 760L1254 1161L0 1161Z','#a8b6a5');
 paper('hill-front','M0 916C217 736 364 802 531 926C812 768 1034 792 1254 960L1254 1161L0 1161Z','#6f9290');
 items.push(n('path',{d:'M0 1095L1254 1095L1254 1254L0 1254Z',fill:'#d4bf9d'}));
 paper('stage','M92 1100L1127 1100L1226 1188L28 1188Z','#eee2c8');
 if(raised)items.push(n('path',{d:'M28 1188L1226 1188L1226 1210L28 1210Z',fill:'#b39568'}),n('path',{d:'M28 1195L1226 1195M28 1203L1226 1203',fill:'none',stroke:'#d1b389','stroke-width':2}));
 if(raised)items.push(n('path',{d:grain,fill:'none',stroke:'#4b412d','stroke-width':.7,opacity:.075}));
 return n('g',{'data-surface':'paper-world'},items);
};
await mkdir(out);await cp(prior+'/parts',out+'/parts',{recursive:true});
const report={variants:[],qualification:'UNKNOWN',lighting:'upper-left fixed in scene coordinates',projection:'SVG 2.5D relief; no volumetric character model',source:prior};
for(const timing of ['paper','smooth']){
 const original=JSON.parse(await readFile(prior+'/'+timing+'-scene.json','utf8'));
 for(const material of ['flat','sticker','cardboard']){
  const scene=structuredClone(original),depth=material==='cardboard'?12:material==='sticker'?4:0,raised=depth>0;
  const worldTree=world(material),worldId='depth-world';const worldDigest=await nativeVectorDigest(worldTree),grainTree=n('path',{d:grain,fill:'none',stroke:'#251b12','stroke-width':.7,'stroke-linecap':'round'}),grainDigest=await nativeVectorDigest(grainTree);scene.assets.push({id:worldId,tree:worldTree,digest:worldDigest,sourceDigest:worldDigest},{id:'depth-grain',tree:grainTree,digest:grainDigest,sourceDigest:grainDigest});
  for(const a of original.assets){const tree=isolated(a.tree);scene.assets.push({...a,id:'relief-'+a.id,tree,digest:await nativeVectorDigest(tree)});}
  scene.provenance.approvedReferenceDigest='sha256:2d84c327d1b6f751431d1500e8f30c08acfc3e66fb5ff1311c5818c2b36408ba';
  scene.frames=original.frames.map((frame,index)=>{
   const [originalDefs,background,...paint]=structuredClone(frame.children);const defs=structuredClone(originalDefs);
   defs.children.push(...isolated(originalDefs).children);const ink=n('g',{id:'depth-ink'},paint.map(isolated));defs.children.push(ink,fillFilter('depth-white','ffffff'),fillFilter('depth-shadow','423626'),fillFilter('depth-edge','9a7950'),fillFilter('depth-edge-light','c6ab7c'));
   defs.children.push(n('radialGradient',{id:'depth-ground'},[n('stop',{'stop-color':'#423525','stop-opacity':.3}),n('stop',{offset:1,'stop-color':'#423525','stop-opacity':0})]));
   const layered=[];
   if(raised){
    // A close shadow and physically thin sidewall. The entire silhouette is composited once per depth slice.
    for(const [x,y,o] of [[10,16,.045],[8,13,.06],[6,10,.075]])layered.push(use('depth-ink',{filter:'url(#depth-shadow)',transform:`translate(${x} ${y})`,opacity:o}));
    for(let z=depth;z>=1;z--)layered.push(use('depth-ink',{filter:z>depth*.55?'url(#depth-edge)':'url(#depth-edge-light)',transform:`translate(${z*.55} ${z})`}));
   }
   const front=[];
   paint.forEach((part,i)=>{
    const partName=part.attrs['data-part']??part.children[0]?.attrs['data-part'];
    const contact=raised&&i>=13&&['torso','hand-r','hand-l'].includes(partName);
    if(contact){const id='depth-part-'+i;defs.children.push(n('g',{id},[isolated(part)]));front.push(use(id,{filter:'url(#depth-shadow)',opacity:material==='cardboard'?.13:.07,transform:'translate(2 4)'}));}
    front.push(part);
    if(material==='cardboard'&&i>=13&&['torso','hand-r','hand-l','head','sleeve-r','sleeve-l'].includes(partName)){
     const id='depth-grainmask-'+i;defs.children.push(n('mask',{id,maskUnits:'userSpaceOnUse',x:0,y:0,width:1254,height:1254},[n('g',{filter:'url(#depth-white)'},[isolated(part)])]));
     let transform='matrix(1 0 0 1 0 0)';const pending=[part];while(pending.length){const a=pending.shift();if(a.tag==='g'&&a.attrs.transform){transform=a.attrs.transform;break;}pending.push(...a.children);}
     front.push(n('g',{mask:`url(#${id})`,opacity:.10,'data-surface':'paper-grain'},[use('depth-grain',{transform})]));
    }
   });
   layered.push(n('g',{'data-surface':'front-artwork'},front));
   const shadow=raised?n('ellipse',{cx:627,cy:1148,rx:245,ry:27,fill:'url(#depth-ground)','data-surface':'ground-shadow'}):n('g');
   return n('g',{},[defs,background,use(worldId,{'data-surface':'world'}),shadow,n('g',{transform:'translate(170 320) scale(.73)','data-surface':'character'},layered)]);
  });
  const playback=await createNativeVectorPlayback(scene);await writeFile(out+'/'+material+'-'+timing+'-scene.json',JSON.stringify(scene),{flag:'wx'});
  for(const f of [0,69,101,138,191]){const svg=playback.sample(f).svg;await sharp(Buffer.from(svg)).png().toFile(out+'/'+material+'-'+timing+'-'+f+'.png');if(f===138)await writeFile(out+'/'+material+'-'+timing+'-138.svg',svg,{flag:'wx'});}
  report.variants.push({material,timing,depth,frames:scene.frames.length,assetsPreserved:JSON.stringify(scene.assets.slice(0,26))===JSON.stringify(original.assets),frontCommandsPreserved:scene.frames.every((f,i)=>{const front=f.children[4].children.at(-1).children.filter(x=>x.tag==='g'&&x.attrs['data-surface']!=='paper-grain');return JSON.stringify(front)===JSON.stringify(original.frames[i].children.slice(2));})});
  console.log(material+' '+timing+' compiled');
 }
}
await writeFile(out+'/depth-construction-v1.json',JSON.stringify(report,null,2)+'\n',{flag:'wx'});
