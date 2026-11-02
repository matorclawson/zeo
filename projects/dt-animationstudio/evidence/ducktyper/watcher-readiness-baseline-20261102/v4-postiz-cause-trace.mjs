import {promises as fs} from 'node:fs';
import {PostizWatcher} from '/Volumes/ZeoWorkCS/zeo-evidence/ducktyper/composition-publish-clean-20261101/packages/studio/src/postiz/watcher.ts';
const trace=(kind,data={})=>console.log(JSON.stringify({ms:performance.now(),kind,...data}));
for(const scenario of ['missing-video','malformed-manifest']){
 const root=await fs.mkdtemp('/Users/rodbot/zeo/seat-gates/ducktyper/postiz-trace-'),folder=root+'/2026-08-17';await fs.mkdir(folder);
 const w=new PostizWatcher(root,{settleMs:60});const original=w.handleManifestAppeared.bind(w);
 w.handleManifestAppeared=async p=>{trace('handler-start',{scenario,path:p});await original(p);trace('handler-end',{scenario,path:p})};
 let result;const seen=new Promise(r=>{w.on('error',e=>{trace('error',{scenario,message:e.err.message});r('error')});w.on('ready',e=>{trace('ready',{scenario,folder:e.folder});r('ready')})});
 const watching=new Promise(r=>w.once('watching',r));w.start();w.watcher.on('raw',(...args)=>trace('raw',{scenario,args}));w.watcher.on('all',(...args)=>trace('all',{scenario,args}));await watching;trace('watching',{scenario,watched:w.watcher.getWatched()});
 const manifest={manifestVersion:scenario==='malformed-manifest'?999:1,date:'2026-08-17',brand:'sa',videos:['clip-01.mp4'],channels:{x:{text:'hello',videoRefs:['clip-01.mp4']}}};
 const before=performance.now();await fs.writeFile(folder+'/manifest.json',JSON.stringify(manifest));trace('write-complete',{scenario});let timer;result=await Promise.race([seen,new Promise(r=>{timer=setTimeout(()=>r('TIMEOUT'),3000)})]);clearTimeout(timer);trace('result',{scenario,result,elapsed:performance.now()-before});await w.stop();await fs.rm(root,{recursive:true,force:true});
}
