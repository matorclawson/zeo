// PROVES: Every native speech exposure preserves all pixels outside its declared facial rectangle.
// PAID-FAILURE: Whole-body mouth variants implicitly changed unrelated limbs.
// proven-at: pending all-frame pixel audit
import {readFile,writeFile} from 'node:fs/promises';import {createRequire} from 'node:module';import {createHash} from 'node:crypto';import assert from 'node:assert/strict';import path from 'node:path';
const [code,root,output]=process.argv.slice(2);assert(code&&root&&output);const sharp=createRequire(code+'/packages/rigging/package.json')('sharp');
const report=JSON.parse(await readFile(root+'/report.json','utf8'));const records=[];
for(const cast of report.records){const base=await sharp(path.join(root,cast.id,'frames/000000.png')).ensureAlpha().raw().toBuffer();const [x0,y0,x1,y1]=cast.mouthRectangle;let outside=0;const frames=[];
 for(let i=0;i<cast.frames;i++){const name=String(i).padStart(6,'0')+'.png';const png=await readFile(path.join(root,cast.id,'frames',name));const raw=await sharp(png).ensureAlpha().raw().toBuffer();let changed=0;
  for(let y=0;y<1024;y++)for(let x=0;x<1024;x++)if(x<x0||x>=x1||y<y0||y>=y1){const k=(y*1024+x)*4;for(let c=0;c<4;c++)if(raw[k+c]!==base[k+c])changed++;}
  outside+=changed;frames.push({file:name,bytes:png.length,sha256:createHash('sha256').update(png).digest('hex'),outsideRectangleChannelChanges:changed});}
 assert.equal(outside,0);records.push({id:cast.id,frames,mouthRectangle:cast.mouthRectangle,outsideRectangleChannelChanges:outside,qualification:'UNKNOWN',proves:'No unrelated limb or body pixel changes across this rendered speech sequence. Does not qualify the facial boundary or synchrony.'});}
await writeFile(output,JSON.stringify({records},null,2)+'\n',{flag:'wx'});console.log(JSON.stringify(records.map(r=>({id:r.id,frames:r.frames.length,outside:r.outsideRectangleChannelChanges}))));
