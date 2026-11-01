import fs from 'node:fs';
import path from 'node:path';
import crypto from 'node:crypto';
import {execFileSync} from 'node:child_process';
import {createRequire} from 'node:module';
import assert from 'node:assert/strict';
const root=process.cwd(),ev=path.dirname(new URL(import.meta.url).pathname);
const require=createRequire(path.join(root,'package.json'));
const {planTeachingApparatus}=await import(require.resolve('@sa/comic-primitives/scene/teachingApparatus'));
const {TeachingApparatusSchema}=await import(require.resolve('@sa/episode-ir/teaching-apparatus'));
const bytes=fs.readFileSync(path.join(ev,'comic-semantic-handoff-v3.json'));
const sha=crypto.createHash('sha256').update(bytes).digest('hex');
assert.equal(sha,'df7da97a78351bc0adf2c76c3114757c79f88d6dcb5843d2f11b9cce98b76c75');
const packet=JSON.parse(bytes);
function findMath(v){if(v&&typeof v==='object'){if(v.baselineY&&v.decisiveIntervention?.newY)return v;for(const value of Object.values(v)){const found=findMath(value);if(found)return found;}}}
const math=findMath(packet);assert(math);
const rows=values=>values.map((row,i)=>[String.fromCharCode(65+i),...row.map(String)]);
const input=TeachingApparatusSchema.parse({version:'teaching-apparatus/1',id:'current-story',layout:'workbench',selector:{beforeColumn:1,afterColumn:1},states:[{role:'before',label:'Before',widgets:[{kind:'table',id:'before',label:'Before',columns:['Row','y1','y2'],rows:rows(math.baselineY)}]},{role:'change',label:'Change',widgets:[{kind:'cards',id:'rule',label:'Change',items:['A: x1 +1; W fixed']}]},{role:'after',label:'After',widgets:[{kind:'table',id:'after',label:'After',columns:['Row','y1','y2'],rows:rows(math.decisiveIntervention.newY)}]}],controls:[{actor:'mator',role:'before',label:'Before',position:'after'},{actor:'quackster',role:'change',label:'Change',position:'after'},{actor:'profrod',role:'after',label:'After',position:'after'}]});
const results=[];
for(const viewingWidth of [440,360]){
 const plan=planTeachingApparatus(input,{x:0,y:0,w:1024,h:1268},viewingWidth,1120);
 assert.deepEqual(plan.source,input);
 assert.equal(plan.labels.filter(x=>x.role.endsWith('.cell')).length,24);
 assert(plan.labels.every(x=>x.fontSize*viewingWidth/1120>=12));
 assert(plan.ink.every(x=>Object.values(x.attrs).every(v=>typeof v!=='number'||Number.isFinite(v))));
 results.push({viewingWidth,minimumLogicalLabelPx:Math.min(...plan.labels.map(x=>x.fontSize*viewingWidth/1120)),retainedTableStrings:24});
}
const result={result:'PASS',head:execFileSync('git',['rev-parse','HEAD'],{cwd:root,encoding:'utf8'}).trim(),semanticPacketSha256:sha,beforeRows:rows(math.baselineY),afterRows:rows(math.decisiveIntervention.newY),results,limits:'Public source planner only; no Frame/viewport/export binding, cast, renderer, raster or actual phone paint acceptance.'};
fs.writeFileSync(path.join(ev,'apparatus-successor-story-consumer.json'),JSON.stringify(result,null,2)+'\n');console.log(JSON.stringify(result));
