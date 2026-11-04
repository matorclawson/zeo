import { MomentWatcher } from "/Users/rodbot/zeo/seat-gates/ducktyper/ducktyper-studio17-mobile-ingestion-20261104/ducktyper-dt-animationstudio/packages/studio/src/preview/watcher.ts";
import { promises as fs } from "node:fs";
import path from "node:path";
const root=await fs.mkdtemp("/Users/rodbot/zeo/seat-gates/ducktyper/moment-recreation-observe-");
const target=path.join(root,"protocol.md");const start=performance.now();
const log=(event, data={})=>console.log(JSON.stringify({ms:performance.now()-start,event,...data}));
const body='---\nmoments:\n  - id: hook-01\n    text: Original\n---\nbody\n';
await fs.writeFile(target,body);const watcher=new MomentWatcher(target);
watcher.on("change", e=>log("logical-change",e));watcher.on("error", e=>log("error",{message:String(e.err)}));
const next=(name,ms)=>new Promise((resolve,reject)=>{const on=e=>{clearTimeout(t);resolve(e)};const t=setTimeout(()=>{watcher.off(name,on);reject(new Error(name+" timeout "+ms))},ms);watcher.once(name,on)});
try {
 const ready=next("watching",2500);watcher.start();
 watcher.watcher.on("all",(event,file)=>log("backend-all",{kind:event,file}));
 watcher.watcher.on("raw",(event,file,details)=>log("backend-raw",{kind:event,file,details}));
 await ready;log("watching");
 const removed=next("change",2500);await fs.unlink(target);log("unlinked");await removed;log("removed-observed");
 const recreated=next("change",2500);await fs.writeFile(target,body);log("recreated");await recreated;log("recreated-observed");
 log("PASS");
} catch(error) { log("FAIL",{error:String(error)});process.exitCode=1; }
finally {await watcher.stop();await fs.rm(root,{recursive:true,force:true});log("cleaned");}
