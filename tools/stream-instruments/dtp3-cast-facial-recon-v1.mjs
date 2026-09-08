// PROVES: Rasterizes exact existing cast variants and measures unregistered pixel difference.
// PAID-FAILURE: Existing whole-body mouth assets cannot be assumed to change the mouth alone.
// proven-at: pending native output inspection
import {readFile,writeFile,mkdir} from 'node:fs/promises';
import {createRequire} from 'node:module';
import {createHash} from 'node:crypto';
import path from 'node:path';
import assert from 'node:assert/strict';
const [codeRoot,out]=process.argv.slice(2);assert(codeRoot&&out);
const sharp=createRequire(codeRoot+'/packages/rigging/package.json')('sharp');
const hash=b=>'sha256:'+createHash('sha256').update(b).digest('hex');
await mkdir(out);const records=[],tiles=[];
for(const [row,id] of ['mator','profrod','quackster'].entries()) {
 let base;for(const [col,state] of ['default','mouth-closed','mouth-mid','mouth-wide'].entries()) {
  const file='packages/assets/src/assets/'+id+'/'+(state==='default'&&id!=='quackster'?'default':id+'-'+state)+'.svg';
  const svg=await readFile(path.join(codeRoot,file));const png=await sharp(svg).resize(1024,1024,{fit:'contain',background:'#00000000'}).png().toBuffer();
  const rgba=await sharp(png).ensureAlpha().raw().toBuffer();if(state==='default')base=rgba;
  let changed=0,minX=1024,minY=1024,maxX=-1,maxY=-1;
  for(let i=0;i<1024*1024;i++)if(!rgba.subarray(i*4,i*4+4).equals(base.subarray(i*4,i*4+4))){changed++;minX=Math.min(minX,i%1024);minY=Math.min(minY,Math.floor(i/1024));maxX=Math.max(maxX,i%1024);maxY=Math.max(maxY,Math.floor(i/1024));}
  const name=id+'-'+state+'.png';await writeFile(path.join(out,name),png,{flag:'wx'});
  records.push({id,state,source:file,sourceDigest:hash(svg),png:name,pngDigest:hash(png),changedPixelsVsDefault:changed,differenceBounds:changed?[minX,minY,maxX+1,maxY+1]:null,qualification:'UNKNOWN'});
  tiles.push({input:await sharp(png).resize(320,320).png().toBuffer(),left:col*320,top:row*320});
 }
}
await sharp({create:{width:1280,height:960,channels:4,background:'#555555'}}).composite(tiles).png().toFile(path.join(out,'native-variant-contact.png'));
await writeFile(path.join(out,'inventory.json'),JSON.stringify({columns:['default','closed','mid','wide'],rows:['mator','profrod','quackster'],records},null,2)+'\n',{flag:'wx'});console.log(JSON.stringify(records.map(r=>({id:r.id,state:r.state,changed:r.changedPixelsVsDefault,bounds:r.differenceBounds}))));
