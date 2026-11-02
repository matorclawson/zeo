import {promises as fs} from 'node:fs';
import {MomentWatcher} from '/Volumes/ZeoWorkCS/zeo-evidence/ducktyper/composition-publish-clean-20261101/packages/studio/src/preview/watcher.ts';
const dir=await fs.mkdtemp('/Users/rodbot/zeo/seat-gates/ducktyper/editor-consumer-'),file=dir+'/protocol.md';
const raw=(one,two=true)=>`---\nmoments:\n  - id: one\n    text: ${one}\n${two?'  - id: two\n    text: stable\n':''}---\nbody\n`;
const w=new MomentWatcher(file),results=[];
function next(event){return new Promise((resolve,reject)=>{const t=setTimeout(()=>reject(new Error(event+' exceeded original2500ms')),2500);w.once(event,x=>{clearTimeout(t);resolve(x)});});}
try{
 await fs.writeFile(file,raw('initial'));const ready=next('watching');w.start();await ready;
 for(const [name,operation,expected] of [
 ['atomic replacement',async()=>{await fs.writeFile(dir+'/replacement.md',raw('atomic'));await fs.rename(dir+'/replacement.md',file)},['one']],
 ['edit after replacement',()=>fs.writeFile(file,raw('later')),['one']],
 ['logical unit deletion',()=>fs.writeFile(file,raw('later',false)),['two:removed']]]){
 const t=performance.now(),ev=next('change');await operation();const actual=(await ev).changedMomentIds;if(JSON.stringify(actual)!==JSON.stringify(expected))throw Error(name+': '+JSON.stringify(actual));results.push({name,ms:performance.now()-t,actual,expected,result:'PASS'});
 }
 console.log(JSON.stringify({sow:'dt-animationstudio-SOW-01 / Studio01',result:'PASS',source:'e527badc534e771382ab0d67701298567716ef53',observationBoundMs:2500,results},null,2));
}finally{await w.stop();await fs.rm(dir,{recursive:true,force:true});}
