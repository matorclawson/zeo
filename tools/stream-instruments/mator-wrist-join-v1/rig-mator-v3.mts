// PROVES: A frontal Mator master resolves to native articulated parts with shared joint centers.
// PAID-FAILURE: The previous angled kit substituted a smile and placed adjoining mechanical segments on different axes.
// proven-at: pending frontal candidate motion review
import{readFile,writeFile,mkdir}from'node:fs/promises';import{createRequire}from'node:module';import{pathToFileURL}from'node:url';import{createHash}from'node:crypto';
const[product,master,out]=process.argv.slice(2),require=createRequire(product+'/package.json'),{XMLParser}=require('fast-xml-parser'),sharp=require('sharp');await mkdir(out);
const{normalizeNativeSvgNode,nativeVectorDigest,createNativeVectorPlayback}=await import(pathToFileURL(product+'/packages/rigging/src/native-vector.ts').href),{createNativeCharacterPlayer}=await import(pathToFileURL(product+'/packages/rigging/src/native-character.ts').href);
const n=(tag,attrs={},children=[])=>({tag,attrs,children}),hash=b=>'sha256:'+createHash('sha256').update(b).digest('hex');
const raw=await readFile(master,'utf8'),parser=new XMLParser({preserveOrder:true,ignoreAttributes:false,attributeNamePrefix:'',parseAttributeValue:false}),entries=parser.parse(raw).find(x=>x.svg).svg;
function parse(list,prefix){return list.filter(e=>!Object.keys(e)[0].startsWith('#')).map(e=>{const tag=Object.keys(e).find(k=>k!==':@'),a={...e[':@']};delete a.class;for(const k of Object.keys(a)){a[k]=String(a[k]);if(k==='id')a[k]=prefix+a[k];else a[k]=a[k].replace(/url\(#([^)]*)\)/g,(_,id)=>'url(#'+prefix+id+')');}return n(tag,a,parse(e[tag],prefix));});}
const paths=entries.filter(e=>e.path);if(paths[0][':@'].d!=='M 0 0 L 2048 0 L 2048 2048 L 0 2048 L 0 0 z')throw Error('Unexpected background');entries.splice(entries.indexOf(paths[0]),1);
// Polygons follow visible separations. Joint sleeves extend inside the parent so rotation cannot expose a raw cut.
const pieces=[
{id:'torso',parent:null,pivot:[627,570],order:30,points:'300,135 430,90 520,55 730,55 823,95 957,135 968,491 936,697 878,795 713,851 540,851 389,787 327,687 297,506'},
{id:'upper-r',parent:'torso',pivot:[232,331],order:31,points:'140,242 300,221 315,471 267,560 218,608 99,607 75,506'},
{id:'fore-r',parent:'upper-r',pivot:[95,580],order:32,points:'20,534 115,536 223,588 265,789 248,819 40,813 18,649'},
{id:'hand-r',parent:'fore-r',pivot:[144,804],order:29,points:'35,793 249,793 305,908 276,998 43,1000'},
{id:'upper-l',parent:'torso',pivot:[1023,331],order:31,points:'954,221 1114,242 1179,506 1155,607 1036,608 987,560 939,471'},
{id:'fore-l',parent:'upper-l',pivot:[1160,580],order:32,points:'1139,536 1234,534 1236,649 1214,813 1006,819 989,789 1031,588'},
{id:'hand-l',parent:'fore-l',pivot:[1109,804],order:29,points:'1005,793 1219,793 1211,1000 978,998 949,908'},
{id:'thigh-r',parent:'torso',pivot:[460,788],order:20,points:'392,747 545,775 547,922 350,922 356,855'},
{id:'boot-r',parent:'thigh-r',pivot:[451,888],order:25,points:'344,872 546,872 590,1180 287,1180'},
{id:'thigh-l',parent:'torso',pivot:[795,788],order:20,points:'709,775 862,747 898,855 904,922 707,922'},
{id:'boot-l',parent:'thigh-l',pivot:[803,888],order:25,points:'708,872 910,872 967,1180 664,1180'}
];
// Authored ownership boundaries follow each actual surface; no adjacent chassis, thigh or boot contours ride along.
const localCuts={
 torso:'M278 235 L300 135 L430 90 L520 55 L730 55 L823 95 L957 135 L976 235 C988 302 978 407 948 460 L968 491 Q966 608 930 690 Q905 739 862 767 C844 739 795 766 753 804 L708 840 Q627 861 544 840 C506 800 427 735 393 763 Q350 735 327 660 Q304 578 305 509 Q302 483 310 456 C281 466 278 436 280 398 C264 337 260 275 278 235 Z',
 'upper-r':'M140 242 L268 249 C303 253 319 286 319 338 C319 383 306 404 287 416 Q283 422 287 433 Q282 466 269 496 L267 560 L218 608 L99 607 L75 506 Z',
 'fore-r':'M20 534 L115 536 L223 588 L260 778 C247 786 222 793 200 796 C155 806 100 807 55 800 L40 792 L18 649 Z',
 'hand-r':'M43 807 L55 804 C100 811 155 810 200 801 C220 799 235 795 249 789 L305 908 L276 998 L43 1000 Z',
 'thigh-r':'M393 787 C391 761 404 752 425 758 C474 775 520 808 534 833 Q539 846 537 861 Q455 879 375 861 L389 794 Q390 789 393 787 Z',
 'boot-r':'M360 869 Q395 892 423 881 Q467 875 491 881 Q520 891 535 872 Q549 879 552 903 L590 1180 L287 1180 Z'
};
const masterTree=normalizeNativeSvgNode(n('g',{transform:'scale('+1254/2048+')'},parse(entries,'master-')));
const assets=[{id:'asset-master',tree:masterTree,digest:await nativeVectorDigest(masterTree),sourceDigest:hash(raw)}],drawings=[],parts=[];
for(const p of pieces){const prefix=p.id+'-',clip=prefix+'cut',paint=n('use',{href:'#asset-master'}),children=[n('defs',{},[n('clipPath',{id:clip},[(localCuts[p.id]||localCuts[p.id.replace('-l','-r')])?n('path',{d:localCuts[p.id]??localCuts[p.id.replace('-l','-r')],...(p.id.endsWith('-l')?{transform:'matrix(-1 0 0 1 1254 0)'}:{})}):n('polygon',{points:p.points})])])];
// Mechanical backing is local to a moving seam and matches the existing housing. It is covered at rest.
if(p.id.startsWith('upper-'))children.push(n('circle',{cx:String(p.pivot[0]),cy:String(p.pivot[1]),r:'79',fill:'#70cfcc',stroke:'#233134','stroke-width':'4'}));
if(p.id.startsWith('fore-'))children.push(n('ellipse',{cx:String(p.pivot[0]),cy:String(p.pivot[1]),rx:'28',ry:'33',fill:'#64c7c6',stroke:'#233134','stroke-width':'4'}));
if(p.id.startsWith('hand-'))children.push(n('path',{d:'M60 825 L60 778 Q144 781 229 772 L248 809 L221 830 Z',...(p.id.endsWith('-l')?{transform:'matrix(-1 0 0 1 1254 0)'}:{}),fill:'#fbf7d9',stroke:'#233134','stroke-width':'4','stroke-linejoin':'round'}));
if(p.id.startsWith('boot-'))children.push(n('ellipse',{cx:String(p.pivot[0]),cy:String(p.pivot[1]),rx:'68',ry:'32',fill:'#6dceca',stroke:'#233134','stroke-width':'3'}));
if(p.id.startsWith('thigh-'))children.push(n('ellipse',{cx:p.id==='thigh-r'?'452':'802',cy:'866',rx:'77',ry:'20',fill:'#61cbc9',stroke:'#233134','stroke-width':'4'}));
if(p.id.startsWith('hand-'))children.push(n('path',{d:'M235 781 Q244 789 250 800',...(p.id.endsWith('-l')?{transform:'matrix(-1 0 0 1 1254 0)'}:{}),fill:'none',stroke:'#233134','stroke-width':'5','stroke-linecap':'round'}));
children.push(n('g',{'clip-path':'url(#'+clip+')'},[paint]));
if(p.id.startsWith('fore-'))children.push(n('path',{d:'M55 800 C100 807 155 806 200 796 C222 793 242 786 252 782',...(p.id.endsWith('-l')?{transform:'matrix(-1 0 0 1 1254 0)'}:{}),fill:'none',stroke:'#233134','stroke-width':'3','stroke-linecap':'round'}));
// A clean outer contour replaces the chopped source boundary; joints retain their axes; the new demo exercises both legs.
if(p.id.startsWith('thigh-'))children.push(n('path',{d:localCuts['thigh-r'],...(p.id.endsWith('-l')?{transform:'matrix(-1 0 0 1 1254 0)'}:{}),fill:'none',stroke:'#233134','stroke-width':'4','stroke-linecap':'round','stroke-linejoin':'round'}));
const tree=normalizeNativeSvgNode(n('g',{},children)),asset='asset-'+p.id;assets.push({id:asset,tree,digest:await nativeVectorDigest(tree),sourceDigest:hash(raw)});
const sockets={};for(const c of pieces.filter(c=>c.parent===p.id))sockets[c.id]=c.pivot;
drawings.push({id:p.id,asset,transform:[1,0,0,1,-p.pivot[0],-p.pivot[1]],sockets});parts.push({id:p.id,parent:p.parent,socket:p.parent?p.id:null,drawing:p.id,angle:0,order:p.order,variants:[]});}
const pose=(time,angles={})=>({time,root:[0,0],parts:Object.fromEntries(parts.map(p=>[p.id,{angle:angles[p.id]??0}]))});
const gestures=[pose(0),pose(1.3,{'upper-l':-7,'fore-l':9,'hand-l':-4}),pose(2.6,{'upper-r':8,'fore-r':-10,'hand-r':3}),pose(4,{'upper-l':-10,'fore-l':14,'hand-l':-4}),pose(5.1,{'thigh-l':-4,'boot-l':7}),pose(5.7),pose(6.4,{'thigh-r':4,'boot-r':-7}),pose(7.1,{'thigh-l':-4,'boot-l':7,'thigh-r':4,'boot-r':-7}),pose(8)];
const actions=[{id:'gesture-demo',duration:8,keys:gestures},...['idle','present','point','explain'].map((id,i)=>({id,duration:2,keys:[{...gestures[i],time:0},{...gestures[i],time:2}]}))];
const kit={schemaVersion:'ducktyper-native-character/1',id:'mator',width:1024,height:1024,viewBox:[-75,0,1404,1254],assets,drawings,views:[{id:'canonical',facing:'front',root:[627,570],parts,actions,slots:[]}],equipment:[],cardboardMaterial:{depth:12,core:'#c6ab7c',coreFraction:.55},provenance:{approvedReferenceDigest:hash(await readFile('/Users/rodbot/Documents/SA_Media/rigging/dtp3-20260908/mechanical-shutter-prepared-v2/mator/assembled-100-0.png')),sourceRigDigest:hash(raw)}};
await writeFile(out+'/character.json',JSON.stringify(kit),{flag:'wx'});const player=await createNativeCharacterPlayer(kit);
for(const timing of['smooth','paper']){const scene=player.compile({view:'canonical',action:'gesture-demo',timing,equipment:[]},24,192);scene.frames=scene.frames.map(frame=>n('g',{},[n('rect',{x:'-1500',y:'-1500',width:'5000',height:'5000',fill:'#f3eee4'}),frame]));await writeFile(out+'/'+timing+'-scene.json',JSON.stringify(scene),{flag:'wx'});const playback=await createNativeVectorPlayback(scene);for(const frame of[0,31,54,62,63,101,122,123,129,154,170,191]){const svg=playback.sample(frame).svg;await writeFile(out+'/'+timing+'-'+frame+'.svg',svg,{flag:'wx'});await sharp(Buffer.from(svg)).resize(768,768).png().toFile(out+'/'+timing+'-'+frame+'.png');}}
await writeFile(out+'/construction.json',JSON.stringify({master,pieces,localCuts,qualification:'UNAPPROVED_DRAWING_AND_MOTION_CANDIDATE',motionRange:'Shoulders 10 degrees, forearms 14 degrees, wrist 4 degrees, knee 7 degrees; both hips and knees exercised separately and together; head and chassis held. Does not certify larger raises or walking.'},null,2),{flag:'wx'});console.log('Frontal Mator joint candidate ready');
