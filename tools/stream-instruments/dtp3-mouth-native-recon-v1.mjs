// PROVES: Isolated source SVG paths are inspected before choosing complete mouth components.
// PAID-FAILURE: Rectangular extraction clipped upper mouth contours and discarded native geometry.
// proven-at: rodriveracom/ducktyper@85631309e04b3153f971aaefb77149a5d17ebe43
import {readFile,writeFile,mkdir} from 'node:fs/promises';
import {createRequire} from 'node:module';
import assert from 'node:assert/strict';
const [code,out]=process.argv.slice(2);assert(out);await mkdir(out);
const sharp=createRequire(code+'/package.json')('sharp');
for(const [id,state] of [['mator','default'],['mator','mouth-closed'],['mator','mouth-mid'],['mator','mouth-wide'],['profrod','mouth-closed']]){
 const f='packages/assets/src/assets/'+id+'/'+(state==='default'?'default':id+'-'+state)+'.svg';
 const svg=await readFile(code+'/'+f,'utf8'),paths=[...svg.matchAll(/<path\b[^>]*\/>/g)].map(m=>m[0]),records=[];
 const range=id==='mator'?[465,195,695,330]:[445,330,660,465];
 const full=await sharp(Buffer.from(svg)).resize(1024,1024).png().toBuffer();await writeFile(out+'/'+id+'-'+state+'.png',full,{flag:'wx'});
 for(let i=0;i<paths.length;i++){
  let index=0;const selected=svg.replace(/<path\b[^>]*\/>/g,p=>index++===i?p:'');
  const b=await sharp(Buffer.from(selected)).resize(256,256).ensureAlpha().raw().toBuffer();let bounds=[256,256,-1,-1];
  for(let j=0;j<256*256;j++)if(b[j*4+3]>32){let x=j%256,y=Math.floor(j/256);bounds=[Math.min(bounds[0],x),Math.min(bounds[1],y),Math.max(bounds[2],x),Math.max(bounds[3],y)];}
  bounds=bounds.map(v=>v*4);
  if(bounds[2]<0||bounds[0]<range[0]||bounds[1]<range[1]||bounds[2]>range[2]||bounds[3]>range[3])continue;
  const name=id+'-'+state+'-path-'+i;await writeFile(out+'/'+name+'.svg',selected,{flag:'wx'});
  await writeFile(out+'/'+name+'.png',await sharp(Buffer.from(selected)).resize(1024,1024).png().toBuffer(),{flag:'wx'});records.push({index:i,bounds,path:paths[i],file:name+'.svg'});
 }
 await writeFile(out+'/'+id+'-'+state+'-paths.json',JSON.stringify({file:f,pathCount:paths.length,records},null,2)+'\n',{flag:'wx'});console.log(JSON.stringify({id,state,pathCount:paths.length,records:records.map(({index,bounds})=>({index,bounds}))}));
}
