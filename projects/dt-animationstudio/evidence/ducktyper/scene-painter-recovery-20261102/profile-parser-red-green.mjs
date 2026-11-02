import fs from 'node:fs';import path from 'node:path';import vm from 'node:vm';import assert from 'node:assert/strict';import {execFileSync} from 'node:child_process';import {createRequire} from 'node:module';
const root=process.cwd(),require=createRequire(path.join(root,'package.json')),{buildSync}=require('esbuild');
const {parseBrandDescriptor}=await import(require.resolve('@sa/brand-descriptor'));
const oldSource=execFileSync('git',['show','0d7c8195c5ffccac396cfe85387ca843b8281ec5:packages/brand-descriptor/src/schema.ts'],{encoding:'utf8'});
const built=buildSync({stdin:{contents:oldSource,loader:'ts',resolveDir:path.join(root,'packages/brand-descriptor/src')},bundle:true,platform:'node',format:'cjs',write:false,logLevel:'silent'}).outputFiles[0].text;
const module={exports:{}};vm.runInNewContext(built,{module,exports:module.exports,require,process,console,Buffer,URL,TextEncoder,TextDecoder});
const base=structuredClone(parseBrandDescriptor(fs.readFileSync(path.join(root,'content/definitions/brand/zero-employee.brand.yaml'),'utf8')));base.meta.id='fixture-a';
const policy={version:1,brandId:'fixture-a',approved:true,approvalReference:'test-fixture-only',destinations:['fixture-a'],publicHosts:['example.test'],frameTreatment:'plain',fileBadge:false,frameLabels:{hook:'',intro:'',explainer:'',cta:'',cover:''},diagramTreatment:'fixture-diagram',treatments:['fixture-diagram'],backgrounds:['plain'],chrome:['none'],assets:['none']};
const input={...base,production:policy};let oldIssues;
try{module.exports.BrandDescriptorSchema.parse(input);throw Error('old unexpectedly accepted')}catch(e){oldIssues=e.issues;assert(oldIssues?.some(x=>x.code==='unrecognized_keys'&&x.keys.includes('production')));}
const current=parseBrandDescriptor(JSON.stringify(input));assert.deepEqual(current.production,policy);assert(Object.isFrozen(current.production.assets));
const result={result:'RED_GREEN_PASS',base:'0d7c8195c5ffccac396cfe85387ca843b8281ec5',candidateHead:execFileSync('git',['rev-parse','HEAD'],{encoding:'utf8'}).trim(),oldRefusal:oldIssues.map(x=>({code:x.code,keys:x.keys})),newRetainsPolicy:true,newDeepFrozen:true,fixtureOnly:true,limits:'Structural loader contract only; not real property approval, trusted profile provenance or caller/scene activation.'};
fs.writeFileSync('/Volumes/ZeoWorkCS/zeo-evidence/ducktyper/scene-painter-recovery-20261102/profile-parser-red-green.json',JSON.stringify(result,null,2)+'\n');console.log(JSON.stringify(result));
