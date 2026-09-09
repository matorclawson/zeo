// PROVES: Four repaired drawings enter the real kit with fresh hashes; accepted source parts stay intact.
// PAID-FAILURE: Repeated full-sheet regeneration changed unrequested character details.
// proven-at: UNPROVEN until import and fit evidence.
import {readFile,writeFile,mkdir,copyFile} from 'node:fs/promises';
import {createRequire} from 'node:module';
import {createHash} from 'node:crypto';
import assert from 'node:assert/strict';
const [code,prior,root,repair]=process.argv.slice(2),sharp=createRequire(code+'/package.json')('sharp');
const hash=b=>createHash('sha256').update(b).digest('hex');
await mkdir(root); await mkdir(root+'/baseline');
for(const id of ['profrod','mator','quackster']){
 await mkdir(root+'/'+id); await mkdir(root+'/'+id+'/parts');
 for(const file of ['reference.png','source-atlas.png','atlas.png','import.json'])await copyFile(prior+'/'+id+'/'+file,root+'/'+id+'/'+file);
 const kit=JSON.parse(await readFile(prior+'/'+id+'/kit.json','utf8'));
 await writeFile(root+'/baseline/'+id+'.json',JSON.stringify(kit,null,2)+'\n',{flag:'wx'});
 for(const d of Object.values(kit.drawings))await copyFile(prior+'/'+id+'/'+d.file,root+'/'+id+'/'+d.file);
 await writeFile(root+'/'+id+'/seed.json',JSON.stringify(kit,null,2)+'\n',{flag:'wx'});
}
const bytes=await readFile(repair); await writeFile(root+'/profrod/repair-source.png',bytes,{flag:'wx'});
const {data,info}=await sharp(bytes).ensureAlpha().raw().toBuffer({resolveWithObject:true});
// Same uniform-matte arithmetic as whole-sleeve-import-v1, four isolated cells instead of sixteen.
for(let p=0;p<data.length;p+=4){const r=data[p],g=data[p+1],b=data[p+2];if(Math.min(r,b)-g>20&&r>140&&b>140){const a=Math.max(0,Math.min(1,g/240));if(a<.06)data.fill(0,p,p+4);else{for(let j=0;j<3;j++)data[p+j]=Math.max(0,Math.min(255,Math.round((data[p+j]-(1-a)*(j===1?0:255))/a)));data[p+3]=Math.round(a*255);}}}
const kit=JSON.parse(await readFile(root+'/profrod/seed.json','utf8')),imports=[];
for(const [slot,id]of ['torso','pelvis','leg-r','leg-l'].entries()){
 const x0=Math.floor(slot%2*info.width/2),x1=Math.floor((slot%2+1)*info.width/2),y0=Math.floor(Math.floor(slot/2)*info.height/2),y1=Math.floor((Math.floor(slot/2)+1)*info.height/2);let l=x1,t=y1,r=x0,b=y0;
 for(let y=y0;y<y1;y++)for(let x=x0;x<x1;x++)if(data[(y*info.width+x)*4+3]>=240){l=Math.min(l,x);r=Math.max(r,x);t=Math.min(t,y);b=Math.max(b,y);}
 assert(l>x0+4&&r<x1-4&&t>y0+4&&b<y1-4,'component crosses cell boundary');
 const width=r-l+9,height=b-t+9,raw=await sharp(data,{raw:{width:info.width,height:info.height,channels:4}}).extract({left:l-4,top:t-4,width,height}).raw().toBuffer();
 let solidPixels=0;for(let i=3;i<raw.length;i+=4)if(raw[i]>=240)solidPixels++;
 const png=await sharp(raw,{raw:{width,height,channels:4}}).png().toBuffer(),file='parts/'+id+'-repair.png';await writeFile(root+'/profrod/'+file,png,{flag:'wx'});
 const old=kit.drawings[id],d={...old,width,height,file,sha256:hash(png),sourceRect:[l-4,t-4,width,height],solidPixels,scale:old.scale*old.height/height};kit.drawings[id]=d;imports.push(d);
}
// Replace copied old component files only in the new, unconsumed candidate; keep sixteen canonical names.
for(const d of imports){await copyFile(root+'/profrod/'+d.file,root+'/profrod/parts/'+d.id+'.png');d.file='parts/'+d.id+'.png';}
kit.drawings.torso.pivot=[.5,.12];kit.drawings.pelvis.pivot=[.5,.1];
for(const side of ['r','l']){kit.drawings['leg-'+side].pivot=[.5,.10];kit.drawings['leg-'+side].axis=[.5,.94];}
const torso=kit.parts.find(p=>p.id==='torso');Object.assign(torso.sockets,{shoulderR:[.03,.15],shoulderL:[.97,.15],waist:[.5,.93]});
const pelvis=kit.parts.find(p=>p.id==='pelvis');Object.assign(pelvis.sockets,{hipR:[.23,.2],hipL:[.77,.2]});pelvis.order=21;
for(const d of Object.values(kit.drawings)){d.pivotPixels=d.pivot.map((v,i)=>v*[d.width,d.height][i]);if(/^leg-/.test(d.id))d.imageAngle=0;}
await writeFile(root+'/profrod/repaired-seed.json',JSON.stringify(kit,null,2)+'\n',{flag:'wx'});
await writeFile(root+'/repair-import.json',JSON.stringify({source:repair,sourceSha256:hash(bytes),method:'Existing uniform magenta importer arithmetic, isolated 2x2 cells',parts:imports},null,2)+'\n',{flag:'wx'});
console.log('Prepared immutable baseline and four repaired drawings',root);
