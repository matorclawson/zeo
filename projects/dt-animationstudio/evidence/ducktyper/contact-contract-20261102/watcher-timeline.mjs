import {createRequire} from 'node:module';import path from 'node:path';import fs from 'node:fs/promises';import os from 'node:os';import {performance} from 'node:perf_hooks';
const require=createRequire(path.join(process.cwd(),'package.json'));const {PostizWatcher}=await import(require.resolve('@sa/studio'));
const records=[];
for(let cycle=0;cycle<4;cycle++){
 const root=await fs.mkdtemp(path.join(os.tmpdir(),'duck-watcher-timeline-'));const start=performance.now(),timeline=[];const add=(event,data)=>timeline.push({ms:performance.now()-start,event,...data});
 const good=path.join(root,'2026-08-18'),bad=path.join(root,'2026-08-17');await fs.mkdir(good);await fs.mkdir(bad);await fs.writeFile(path.join(good,'clip-01.mp4'),'bytes');
 const watcher=new PostizWatcher(root,{settleMs:60});let ready=false,error=false;watcher.on('ready',e=>{ready=true;add('ready',{folder:e.folder})});watcher.on('error',e=>{error=true;add('error',{message:e.err.message})});
 const watching=new Promise(resolve=>watcher.once('watching',()=>{add('watching',{});resolve()}));watcher.start();await watching;
 for(const [dir,date] of [[bad,'2026-08-17'],[good,'2026-08-18']]){await fs.writeFile(path.join(dir,'manifest.json'),JSON.stringify({manifestVersion:1,date,brand:'sa',videos:['clip-01.mp4'],channels:{x:{text:'hello',videoRefs:['clip-01.mp4']}}}));add('written',{date});}
 const deadline=performance.now()+10000;while((!ready||!error)&&performance.now()<deadline)await new Promise(r=>setTimeout(r,50));add('end',{ready,error});await watcher.stop();await fs.rm(root,{recursive:true,force:true});records.push({cycle,timeline});console.log(JSON.stringify(records.at(-1)));
}
await fs.writeFile('/Volumes/ZeoWorkCS/zeo-evidence/ducktyper/contact-contract-20261102/watcher-timeline.json',JSON.stringify({scope:'Diagnostic10s observation; source/test deadlines unchanged; no fullqualification',records},null,2));
