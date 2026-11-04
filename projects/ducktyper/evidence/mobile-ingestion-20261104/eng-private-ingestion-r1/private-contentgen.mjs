import assert from 'node:assert/strict';
import fs from 'node:fs';
import path from 'node:path';
import {createHash} from 'node:crypto';
import {createRequire} from 'node:module';
import {spawnSync,execFileSync} from 'node:child_process';
import {pathToFileURL} from 'node:url';
const [engine,protocol,frozen,output]=process.argv.slice(2);
const sha=b=>createHash('sha256').update(b).digest('hex');
const text=fs.readFileSync(protocol,'utf8');const frozenBytes=fs.readFileSync(frozen);
assert.equal(sha(text),'40af674f4b67546f811036b537bea1841a808236182203303bdddec82374a99f');
assert.equal(sha(frozenBytes),'71ae38d1623ca48df8b8d154854cc39705d919e2033d0b3277972415767abbf7');
const require=createRequire(path.join(engine,'package.json'));const yaml=require('yaml');
const front=text.match(/^---\r?\n([\s\S]*?)\r?\n---(?:\r?\n|$)/u);assert.ok(front);
const authored=yaml.parse(front[1]);assert.deepEqual(authored.slides,JSON.parse(frozenBytes).slides);
fs.mkdirSync(output,{recursive:true});const temp=fs.mkdtempSync(path.join(process.env.TMPDIR,'contentgen-private-'));
const result={head:execFileSync('git',['-C',engine,'rev-parse','HEAD'],{encoding:'utf8'}).trim(),protocol_sha256:sha(text),frozen_sha256:sha(frozenBytes),production_render:false};
try{
 fs.mkdirSync(path.join(temp,'content/protocols'),{recursive:true});fs.symlinkSync(path.join(engine,'node_modules'),path.join(temp,'node_modules'),'dir');fs.writeFileSync(path.join(temp,'package.json'),JSON.stringify({type:'module'}));
 const config=path.join(temp,'content-collections.ts');fs.writeFileSync(config,`import actual from ${JSON.stringify(path.join(engine,'content-collections.ts'))};\nexport default { content: actual.content.filter(c => c.name === "protocols") };\n`);
 fs.writeFileSync(path.join(temp,'content/protocols/1003-profrod-document-pipelines.md'),text);
 const run=spawnSync(process.execPath,[path.join(engine,'node_modules/@content-collections/cli/dist/index.js'),'build','--config',config],{cwd:temp,encoding:'utf8',timeout:15000});fs.writeFileSync(path.join(output,'content-gen.log'),run.stdout+run.stderr);if(run.error)throw run.error;assert.equal(run.status,0,'actual content-gen must succeed');
 const generated=JSON.parse(fs.readFileSync(path.join(temp,'.content-collections/generated/allProtocols.js'),'utf8').replace(/^\s*export default\s*/u,'').trim().replace(/;$/u,''));assert.equal(generated.length,1);
 const slides=generated[0].slides;
 function project(actual,expected){if(Array.isArray(expected)){assert.ok(Array.isArray(actual));assert.equal(actual.length,expected.length);return expected.map((value,i)=>project(actual[i],value));}if(expected&&typeof expected==='object'){assert.ok(actual&&typeof actual==='object');return Object.fromEntries(Object.keys(expected).map(key=>{assert.ok(Object.hasOwn(actual,key),'authored field must survive');return [key,project(actual[key],expected[key])];}));}return actual;}
 assert.deepEqual(project(slides,authored.slides),authored.slides);
 const {PanelDataSchema}=await import(pathToFileURL(path.join(engine,'packages/comic-slides/src/schemas/index.ts')).href);
 const panels=slides.flatMap(slide=>slide.panels);assert.equal(panels.length,18);for(const panel of panels){const parsed=PanelDataSchema.parse(panel);assert.equal(parsed.evidencePresentation,'mobile');}
 Object.assign(result,{status:'PASS',panels:18,authored_fields_unchanged:true,input_slides_sha256:sha(JSON.stringify(authored.slides)),generated_authored_slides_sha256:sha(JSON.stringify(project(slides,authored.slides))),runtime_all18_accepted:true,content_gen_exit:run.status,log_sha256:sha(run.stdout+run.stderr)});
}catch(error){result.status='FAIL';result.error=String(error);throw error;}finally{fs.writeFileSync(path.join(output,'ingestion-receiving.json'),JSON.stringify(result,null,2)+'\n');fs.rmSync(temp,{recursive:true,force:true});}
console.log(JSON.stringify(result));
