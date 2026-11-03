import fs from 'node:fs';
import path from 'node:path';
import {createRequire} from 'node:module';
import assert from 'node:assert/strict';
const require=createRequire(path.join(process.cwd(),'package.json')),{buildSync}=require('esbuild');
const results=[];
for(const name of ['@sa/brand-descriptor','@sa/brand-descriptor/production','@sa/brand-descriptor/react']){
 const built=buildSync({entryPoints:[require.resolve(name)],bundle:true,platform:'browser',format:'esm',write:false,metafile:true,logLevel:'silent'});
 const reactInputs=Object.keys(built.metafile.inputs).filter(x=>/node_modules\/(react|react-dom)\//.test(x));
 if(name.endsWith('/react'))assert(reactInputs.length>0);else assert.equal(reactInputs.length,0);
 results.push({entry:name,browserBundle:'PASS',reactInputCount:reactInputs.length});
}
const result={result:'PASS',results,limits:'Browser bundling/import boundary only; no actual brand approval, app caller or scene paint acceptance.'};fs.writeFileSync('/Volumes/ZeoWorkCS/zeo-evidence/ducktyper/scene-painter-recovery-20261102/production-browser-boundary-probe.json',JSON.stringify(result,null,2)+'\n');console.log(JSON.stringify(result));
