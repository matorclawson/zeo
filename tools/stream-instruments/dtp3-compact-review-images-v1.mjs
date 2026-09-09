// PROVES: Review figures derive from pinned existing frames with recorded crops and JPEG settings.
// PAID-FAILURE: Embedding full videos, sound and repeated raw rasters made review packets unforwardable.
// proven-at: DuckTyper 85631309e04b3153f971aaefb77149a5d17ebe43 media.
import {createRequire} from 'node:module';
import {readFile,writeFile,mkdir} from 'node:fs/promises';
import {createHash} from 'node:crypto';
import path from 'node:path';
const [code,media,out]=process.argv.slice(2);
if(!code||!media||!out)throw new Error('CODE MEDIA FRESH_OUTPUT required');
const sharp=createRequire(code+'/packages/rigging/package.json')('sharp');
await mkdir(out);const sources=[];
const digest=b=>createHash('sha256').update(b).digest('hex');
async function tile(file,crop,width,height){const raw=await readFile(file);sources.push({file:path.relative(media,file),sha256:digest(raw),crop,width,height});return sharp(raw).extract(crop).flatten({background:'#eeeeee'}).resize(width,height,{fit:'contain',background:'#eeeeee'}).png().toBuffer();}
const faceCrops={mator:{left:360,top:140,width:370,height:250},profrod:{left:380,top:270,width:320,height:270},quackster:{left:290,top:220,width:340,height:280}};
let tiles=[];const faceFrames={};
for(const [row,id] of ['mator','profrod','quackster'].entries()){
 const input=JSON.parse(await readFile(path.join(media,'cast-speech-demo-v1',id,'moment.json'),'utf8'));
 const speech=input.input.speech;let frame=-1;
 for(let f=0;f<input.timing.durationMs*12/1000;f++){const ms=f*1000/12;const e=speech.alignment.exposures.find(e=>e.startMs<=ms&&ms<e.endMs);if(e?.stateRef==='mouth-wide'){frame=f;break;}}
 if(frame<0)throw new Error('No wide frame for '+id);faceFrames[id]=frame;
 const files=[path.join(media,'cast-facial-recon-v1',id+'-mouth-wide.png'),path.join(media,'cast-speech-demo-v1',id,'frames',String(frame).padStart(6,'0')+'.png')];
 for(const [col,file]of files.entries())tiles.push({input:await tile(file,faceCrops[id],320,260),left:col*320,top:row*260});
}
await sharp({create:{width:640,height:780,channels:3,background:'#eeeeee'}}).composite(tiles).jpeg({quality:78,chromaSubsampling:'4:4:4'}).toFile(out+'/faces.jpg');
const wristCrops={mator:{left:0,top:570,width:470,height:454},profrod:{left:180,top:620,width:320,height:390},quackster:{left:570,top:210,width:430,height:470}};
tiles=[];
for(const[row,id]of ['mator','profrod','quackster'].entries())for(const[col,mode]of ['A','B','C'].entries())tiles.push({input:await tile(path.join(media,'paper-construction-comparison-v2',id,mode,'build/frames/000009.png'),wristCrops[id],256,256),left:col*256,top:row*256});
await sharp({create:{width:768,height:768,channels:3,background:'#eeeeee'}}).composite(tiles).jpeg({quality:78,chromaSubsampling:'4:4:4'}).toFile(out+'/joints.jpg');
const images=[];for(const file of ['faces.jpg','joints.jpg']){const raw=await readFile(out+'/'+file);images.push({file,bytes:raw.length,sha256:digest(raw)});}
const report={method:'Fixed diagnostic crops, contain-resize, gray alpha flatten, JPEG quality78 4:4:4. Derivatives are not native paint qualification evidence.',faceFrames,faceRows:['mator','profrod','quackster'],faceColumns:['original whole-character wide-mouth source','assembled wide-mouth frame'],jointRows:['mator','profrod','quackster'],jointColumns:['A prior extraction','B corrected ownership and concealed overlap candidate','C explicit visible-edge candidate'],jointFrame:9,sources,images};
await writeFile(out+'/images.json',JSON.stringify(report,null,2)+'\n',{flag:'wx'});console.log(JSON.stringify({faceFrames,images}));
