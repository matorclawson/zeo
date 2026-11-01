import fs from 'node:fs';
import path from 'node:path';
import vm from 'node:vm';
import assert from 'node:assert/strict';
import crypto from 'node:crypto';
import {createRequire} from 'node:module';
const root=process.cwd(), ev=path.dirname(new URL(import.meta.url).pathname);
const require=createRequire(path.join(root,'package.json')), esbuild=require('esbuild');
const files=[path.join(ev,'return-original-teachingApparatus-plan.ts'),path.join(root,'packages/comic-primitives/src/scene/teachingApparatus.ts')];
function load(file){const module={exports:{}};const code=esbuild.buildSync({stdin:{contents:fs.readFileSync(file,'utf8'),resolveDir:path.join(root,'packages/comic-primitives/src/scene'),loader:'ts'},bundle:true,format:'cjs',platform:'node',write:false,logLevel:'silent'}).outputFiles[0].text;vm.runInNewContext(code,{module,exports:module.exports,require,console,process,Buffer,TextEncoder,TextDecoder});return module.exports;}
const [original,current]=files.map(load), normal=x=>JSON.parse(JSON.stringify(x));
const common={id:'data',label:'Data'};
const widgets=[{kind:'cards',items:['A','B']},{kind:'table',columns:['Row','Value'],rows:[['A','1'],['B','2']]},{kind:'gauge',domain:[0,2],value:1},{kind:'bars',domain:[-1,2],items:[{label:'A',value:-1},{label:'B',value:2}]},{kind:'intervals',domain:[0,2],target:1,items:[{label:'A',low:0,high:2}]},{kind:'plot',domainX:[0,2],domainY:[0,4],series:[{label:'A',points:[[0,0],[2,4]]}]},{kind:'graph',nodes:[{id:'a',label:'A',x:0,y:0},{id:'b',label:'B',x:1,y:1}],edges:[{from:'a',to:'b',label:'Edge'}]}].map(w=>({...common,...w}));
const source=w=>({version:'teaching-apparatus/1',id:'comparison',states:['before','change','after'].map(role=>({role,label:role,widgets:[structuredClone(w)]}))});
const bounds={x:24,y:24,w:1600,h:1800}, cases=[];
for(const widget of widgets)for(const width of [440,360])cases.push({name:widget.kind+'-'+width,args:[source(widget),bounds,width,1648],success:true});
const workbench={version:'teaching-apparatus/1',id:'workbench',layout:'workbench',selector:{beforeColumn:1,afterColumn:1},states:[{role:'before',label:'Input',widgets:[{kind:'table',id:'input',label:'Input',columns:['Row','x'],rows:[['A','1']]}]},{role:'change',label:'Change',widgets:[{kind:'cards',id:'rule',label:'Change',items:['W fixed']}]},{role:'after',label:'Output',widgets:[{kind:'table',id:'output',label:'Output',columns:['Row','y'],rows:[['A','2']]}]}],controls:[{actor:'mator',role:'before',label:'Input',position:'after'},{actor:'quackster',role:'change',label:'Change',position:'before'},{actor:'profrod',role:'after',label:'Output',position:'after'}]};
for(const position of ['before','after'])for(const width of [440,360]){const x=structuredClone(workbench);x.controls[1].position=position;cases.push({name:'workbench-'+position+'-'+width,args:[x,bounds,width,1648],success:true});}
for(const [name,mutate,b] of [['label-refusal',x=>x.states[1].widgets[0].items=['This complete source label cannot fit inside a narrow phone cell'],bounds],['height-refusal',()=>{},{...bounds,h:50}],['zero-viewport',()=>{},bounds]]){const x=source(widgets[0]);mutate(x);cases.push({name,args:[x,b,name==='zero-viewport'?0:440,1648],success:false});}
const graph=source(widgets[6]);for(const state of graph.states)for(const n of state.widgets[0].nodes)n.x=n.y=.5;cases.push({name:'graph-collision',args:[graph,bounds,440,1648],success:false});
const invalid=source(widgets[2]);invalid.states[1].widgets[0].value=3;cases.push({name:'domain-refusal',args:[invalid,bounds,440,1648],success:false});
for(let i=0;i<3;i++){const x=structuredClone(workbench);x.states[i].widgets=[];cases.push({name:'empty-workbench-'+i,args:[x,bounds,440,1648],success:false});}
const run=(module,args)=>{try{return {success:true,plan:normal(module.planTeachingApparatus(...structuredClone(args)))}}catch(e){return {success:false,name:e.name,message:e.message}}};
const results=[];
for(const c of cases){const a=run(original,c.args),b=run(current,c.args);assert.equal(a.success,c.success,c.name);assert.deepEqual(b,a,c.name);results.push({name:c.name,result:'IDENTICAL',success:a.success});}
const summary={originalSha256:crypto.createHash('sha256').update(fs.readFileSync(files[0])).digest('hex'),currentSha256:crypto.createHash('sha256').update(fs.readFileSync(files[1])).digest('hex'),cases:results,result:'PASS',limits:'Finite original/refactor parity using the same regenerated pinned-font metrics and already repaired IR. Separate old-font interval failure is retained; no renderer, raster, cast or continuous-layout certification.'};fs.writeFileSync(path.join(ev,'apparatus-successor-parity.json'),JSON.stringify(summary,null,2)+'\n');console.log(JSON.stringify({result:'PASS',cases:results.length,success:results.filter(x=>x.success).length,refusals:results.filter(x=>!x.success).length}));
