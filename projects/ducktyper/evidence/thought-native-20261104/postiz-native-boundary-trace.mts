import { PostizWatcher, MANIFEST_FILENAME } from '/Volumes/AIPEMedia1/code/ducktyper-ai/dt-animationstudio/worktrees/ducktyper-thought-evidence/packages/studio/src/postiz/watcher.ts';
import { promises as fs, mkdtempSync, watch } from 'node:fs';
import { tmpdir } from 'node:os';
import path from 'node:path';
const root=mkdtempSync(path.join(tmpdir(),'duck-postiz-trace-'));
const start=performance.now();const log=(kind:string,detail:unknown)=>console.log(JSON.stringify({ms:performance.now()-start,kind,detail}));
const folders=['2026-08-17','2026-08-18'].map(d=>path.join(root,d));
for(const dir of folders)await fs.mkdir(dir);
await fs.writeFile(path.join(folders[1],'clip-01.mp4'),'bytes');
const native=folders.map(dir=>watch(dir,(event,file)=>log('fs.watch',{dir,event,file})));
const watcher=new PostizWatcher(root,{settleMs:60});
const outcomes:string[]=[];
watcher.on('ready',e=>{outcomes.push('ready');log('outcome:ready',e)});
watcher.on('error',e=>{outcomes.push('error');log('outcome:error',{folder:e.folder,message:e.err.message})});
const watching=new Promise<void>(resolve=>watcher.once('watching',resolve));
watcher.start();
const backend=(watcher as unknown as {watcher:{on:(event:string,cb:(...args:unknown[])=>void)=>void,getWatched:()=>unknown}}).watcher;
backend.on('all',(...args)=>log('chokidar:all',args));backend.on('raw',(...args)=>log('chokidar:raw',args));
await watching;log('watching',{root,watched:backend.getWatched()});
try{
 for(const dir of folders){const manifest={manifestVersion:1,date:path.basename(dir),brand:'sa',videos:['clip-01.mp4'],channels:{x:{text:'hello',videoRefs:['clip-01.mp4']}}};log('write:begin',dir);await fs.writeFile(path.join(dir,MANIFEST_FILENAME),JSON.stringify(manifest));log('write:end',dir);}
 await new Promise(resolve=>setTimeout(resolve,3000));
 log('deadline',{outcomes,watched:backend.getWatched()});
}finally{await watcher.stop();for(const w of native)w.close();await fs.rm(root,{recursive:true,force:true});}
