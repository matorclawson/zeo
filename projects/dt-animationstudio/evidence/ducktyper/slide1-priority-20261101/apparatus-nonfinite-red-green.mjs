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

const {execFileSync}=await import('node:child_process');
const prior=path.join(ev,'apparatus-d185-original.ts');
fs.writeFileSync(prior,execFileSync('git',['show','d185e5d25d72b03b447772ec65acd6fef3369d25:packages/comic-primitives/src/scene/teachingApparatus.ts'],{cwd:root}));
const old=load(prior), current=load(files[1]);
const input={version:'teaching-apparatus/1',id:'comparison',states:['before','change','after'].map(role=>({role,label:role,widgets:[{kind:'gauge',id:'data',label:'Data',domain:[-1e308,1e308],value:1e308}]}))};
const args=[input,{x:24,y:24,w:1600,h:1800},440,1648];
const original=old.planTeachingApparatus(...args);
const bad=original.ink.flatMap(x=>Object.entries(x.attrs).filter(([,v])=>typeof v==='number'&&!Number.isFinite(v)).map(([key,value])=>({tag:x.tag,key,value:String(value)})));
assert(bad.length>0);
assert.throws(()=>current.planTeachingApparatus(...args),/APPARATUS_UNSAFE_GEOMETRY/);
const result={result:'RED_GREEN_PASS',oldHead:'d185e5d25d72b03b447772ec65acd6fef3369d25',oldNonfiniteGeometry:bad,successorRefusal:'APPARATUS_UNSAFE_GEOMETRY',sourcePreserved:true,limit:'Node-only numeric reproduction; no render or phone paint acceptance'};
fs.writeFileSync(path.join(ev,'apparatus-nonfinite-red-green.json'),JSON.stringify(result,null,2)+'\n');
console.log(JSON.stringify(result));
