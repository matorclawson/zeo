// PROVES: Wrist anchors sit in painted cuff openings and the staff axis passes behind closed fingers.
// PAID-FAILURE: Coincident nominal sockets were outside the visible cuff and tilted the grip away from the staff.
// proven-at: pending cast canonical repair verification
import {readFile,writeFile,mkdir} from 'node:fs/promises';
import {pathToFileURL} from 'node:url';
import {createRequire} from 'node:module';
const [product,source,out]=process.argv.slice(2);await mkdir(out);
const {createNativeCharacterPlayer}=await import(pathToFileURL(product+'/packages/rigging/src/native-character.ts').href);
const {createNativeVectorPlayback,nativeVectorDigest}=await import(pathToFileURL(product+'/packages/rigging/src/native-vector.ts').href);
const sharp=createRequire(product+'/package.json')('sharp');
const kit=JSON.parse(await readFile(source+'/character.json','utf8')),view=kit.views[0],drawing=id=>kit.drawings.find(d=>d.id===id),part=id=>view.parts.find(p=>p.id===id);
// Landmarks in original painted drawing pixels, independently read from the cuff and wrist artwork.
const cuffs={'sleeve-r-bent':[40,156],'sleeve-l-bent':[223,164],'sleeve-r-straight':[81,214],'sleeve-l-straight':[82,215]};
for(const [id,point]of Object.entries(cuffs))drawing(id).sockets.wrist=point;
const wrists={'hand-r-rest':[176,94],'hand-l-rest':[16,95],'hand-r-open':[207,128],'hand-l-open':[18,128],'hand-r-point':[209,95],'hand-l-point':[18,98]};
for(const [id,[x,y]]of Object.entries(wrists)){const d=drawing(id),[a,b,c,e]=d.transform;d.transform=[a,b,c,e,-a*x-c*y,-b*x-e*y];}
part('hand-r').angle=-56.96353649139546;part('hand-l').angle=56.10284994278572;
// Hold the staff in a closed grip through all gestures. The free hand retains its authored pose variants.
for(const action of view.actions)for(const key of action.keys){key.parts['hand-r']={angle:0,drawing:'hand-r-rest'};key.parts['hand-l'].angle*=.45;}
drawing('hand-r-rest').sockets.grip=[63,83];
kit.equipment[0].mounts[0].angle=-(part('sleeve-r').angle+part('hand-r').angle);
// Split the opening into a rear sleeve and a foreground lower cuff lip. The wrist must be visible inside the opening.
for(const side of ['r','l']){
 part('hand-'+side).order=21;
 const cuffId='cuff-'+side,sleeveId='sleeve-'+side+'-bent',d=drawing(sleeveId),id='asset-'+cuffId,clip='clip-'+cuffId;
 const inversePivot=[-(d.transform[3]*d.transform[4]-d.transform[2]*d.transform[5])/(d.transform[0]*d.transform[3]-d.transform[1]*d.transform[2]),-(-d.transform[1]*d.transform[4]+d.transform[0]*d.transform[5])/(d.transform[0]*d.transform[3]-d.transform[1]*d.transform[2])];
 for(const sid of ['sleeve-'+side+'-bent','sleeve-'+side+'-straight']){const sd=drawing(sid),[a,b,c,e,x,y]=sd.transform;sd.sockets.cuff=[-(e*x-c*y)/(a*e-b*c),-(-b*x+a*y)/(a*e-b*c)];}
 const tree={tag:'g',attrs:{},children:[{tag:'defs',attrs:{},children:[{tag:'clipPath',attrs:{id:clip},children:[{tag:'rect',attrs:{x:side==='r'?'0':'204',y:side==='r'?'198':'204',width:'60',height:'45'},children:[]}]}]},{tag:'g',attrs:{'clip-path':'url(#'+clip+')'},children:[{tag:'use',attrs:{href:'#'+d.asset},children:[]}]}]};
 const digest=await nativeVectorDigest(tree);kit.assets.push({id,tree,digest,sourceDigest:digest});kit.drawings.push({id:cuffId,asset:id,transform:[...d.transform],sockets:{}});view.parts.push({id:cuffId,parent:'sleeve-'+side,socket:'cuff',drawing:cuffId,angle:0,order:22,variants:[]});for(const action of view.actions)for(const key of action.keys)key.parts[cuffId]={angle:0};
}
const player=await createNativeCharacterPlayer(kit);
await writeFile(out+'/character.json',JSON.stringify(kit),{flag:'wx'});
for(const timing of ['smooth','paper']){const scene=player.compile({view:'canonical',action:'gesture-demo',timing,equipment:['staff']},24,192);scene.frames=scene.frames.map(frame=>({tag:'g',attrs:{},children:[{tag:'rect',attrs:{x:'-1200',y:'-1200',width:'4000',height:'4000',fill:'#f3eee4'},children:[]},frame]}));await writeFile(out+'/'+timing+'-scene.json',JSON.stringify(scene),{flag:'wx'});const playback=await createNativeVectorPlayback(scene);for(const frame of[0,31,63,101,149]){const svg=playback.sample(frame).svg;await writeFile(out+'/'+timing+'-'+frame+'.svg',svg,{flag:'wx'});await sharp(Buffer.from(svg)).resize(768,768).png().toFile(out+'/'+timing+'-'+frame+'.png');}}
await writeFile(out+'/landmarks.json',JSON.stringify({source,cuffs,wrists,grip:drawing('hand-r-rest').sockets.grip,handAngles:[part('hand-r').angle,part('hand-l').angle],qualification:'operator-review'},null,2),{flag:'wx'});
console.log('Quackster cuff and grip candidate ready');
