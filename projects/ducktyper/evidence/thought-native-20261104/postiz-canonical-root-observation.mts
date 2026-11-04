import { PostizWatcher, MANIFEST_FILENAME } from '/Volumes/AIPEMedia1/code/ducktyper-ai/dt-animationstudio/worktrees/ducktyper-image-fit-fixture/packages/studio/src/postiz/watcher.ts';
import { promises as fs, mkdtempSync } from 'node:fs';
import { tmpdir } from 'node:os';
import path from 'node:path';
const root=mkdtempSync(path.join(tmpdir(),'duck-postiz-recreation-'));const folder=path.join(root,'2026-08-17');
const began=performance.now();const log=(kind:string,detail:unknown)=>console.log(JSON.stringify({ms:performance.now()-began,kind,detail}));
await fs.mkdir(folder);await fs.writeFile(path.join(folder,'clip-01.mp4'),'bytes');
const manifestPath=path.join(folder,MANIFEST_FILENAME), replacement=path.join(folder,'replacement.json');
const valid=JSON.stringify({manifestVersion:1,date:'2026-08-17',brand:'sa',videos:['clip-01.mp4'],channels:{x:{text:'hello',videoRefs:['clip-01.mp4']}}});
const canonicalRoot=await fs.realpath(root);log("root-binding",{authored:root,canonical:canonicalRoot});
const w=new PostizWatcher(canonicalRoot,{settleMs:60});
w.on('error',e=>log('outcome:error',{folder:e.folder,message:e.err.message}));w.on('ready',e=>log('outcome:ready',e));
const watching=new Promise<void>(resolve=>w.once('watching',resolve));w.start();
const backend=(w as unknown as {watcher:{on:(event:string,cb:(...args:unknown[])=>void)=>void,getWatched:()=>unknown}}).watcher;
backend.on('raw',(...args)=>log('raw',args));backend.on('all',(...args)=>log('classified',args.slice(0,2)));
await watching;log('watching',backend.getWatched());
async function phase(name:string,event:string,write:()=>Promise<unknown>){
 const start=performance.now();let done:(value:unknown)=>void;const target=new Promise(resolve=>done=resolve);
 const handler=(data:unknown)=>done(data);w.on(event,handler);
 const original=setTimeout(()=>log('ORIGINAL_3000MS_MISSED',{name,watched:backend.getWatched()}),3000);
 let stop:ReturnType<typeof setTimeout>;
 const bound=new Promise((_,reject)=>{stop=setTimeout(()=>reject(Error(name+': no outcome within diagnostic10s')),10000)});
 log('phase:begin',name);
 try{await write();log('write:complete',name);await Promise.race([target,bound]);log('phase:complete',{name,latency:performance.now()-start});}
 finally{clearTimeout(original);clearTimeout(stop!);w.off(event,handler)}
}
try{
 await phase('initial-manifest','ready',()=>fs.writeFile(manifestPath,valid));
 await phase('atomic-invalid','error',async()=>{await fs.writeFile(replacement,'not valid JSON');await fs.rename(replacement,manifestPath)});
 await phase('atomic-valid','ready',async()=>{await fs.writeFile(replacement,valid);await fs.rename(replacement,manifestPath)});
 await phase('unlink','error',()=>fs.unlink(manifestPath));
 await phase('manifest-recreation','ready',()=>fs.writeFile(manifestPath,valid));
 await phase('quick-unlink-readd','ready',async()=>{await fs.unlink(manifestPath);await fs.writeFile(manifestPath,valid)});
}finally{await w.stop();await fs.rm(root,{recursive:true,force:true});}
