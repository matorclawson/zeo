'use strict';
// Diagnostic-only preload. No extra watcher, timer, read, retry or outcome change.
const fs = require('node:fs');
const {performance} = require('node:perf_hooks');
const {EventEmitter} = require('node:events');
const {syncBuiltinESMExports} = require('node:module');
const crypto = require('node:crypto');
const prefix = process.env.TASK_POSTIZ_TRACE_PREFIX;
const calibration=process.env.TASK_POSTIZ_CALIBRATION==='1';
const rows=[];let dropped=0;let bindingVerified=false;let fsNamespace;let touched=false;
const roots=new Set();const wrapped=new WeakSet();
const target=p=>typeof p==='string' && /(?:^|\/)postiz-watcher-[^/]+(?:\/|$)/.test(p);
const asPath=p=>typeof p==='string'?p:Buffer.isBuffer(p)?p.toString():'';
function trace(phase,data={}){
 if(rows.length>=5000){dropped++;return;}
 rows.push({pid:process.pid,ms:performance.now(),utc:new Date().toISOString(),phase,elu:performance.eventLoopUtilization(),...data});
}
function fingerprint(value){return value===undefined?null:crypto.createHash('sha256').update(String(value)).digest('hex');}
function state(w,file){return {alive:!!w.watcher,pending:[...w.pending],inFlight:[...w.inFlight],lastEmittedSha256:fingerprint(w.lastEmitted.get(file))};}
function wrapPostiz(w){
 if(wrapped.has(w))return;wrapped.add(w);
 const handle=w.handleManifestAppeared;
 w.handleManifestAppeared=function(file){trace('handler-enter',{root:this.inboundRoot,file,...state(this,file)});const p=handle.call(this,file);p.then(()=>trace('handler-settled',{root:this.inboundRoot,file,...state(this,file)}),error=>trace('handler-rejected',{root:this.inboundRoot,file,error:String(error)}));return p;};
 const decide=w.shouldEmitOutcome;
 w.shouldEmitOutcome=function(file,revision,outcome){const before=state(this,file);const result=decide.call(this,file,revision,outcome);trace('outcome-decision',{root:this.inboundRoot,file,revisionSha256:fingerprint(revision),outcome,result,before,after:state(this,file)});return result;};
 const stop=w.stop;
 w.stop=function(){trace('stop-enter',{root:this.inboundRoot});const p=stop.call(this);p.then(()=>{trace('stop-settled',{root:this.inboundRoot});if(calibration){this.handleManifestAppeared=handle;this.shouldEmitOutcome=decide;this.stop=stop;restoreBindings();trace('instance-bindings-restored',{root:this.inboundRoot,handler:this.handleManifestAppeared===handle,decision:this.shouldEmitOutcome===decide,stop:this.stop===stop});}flush('watcher-stop-settled');},error=>trace('stop-rejected',{root:this.inboundRoot,error:String(error)}));return p;};
}
const originalWatch=fs.watch;
function observedWatch(...args){
 const watchedPath=asPath(args[0]);
 if(!target(watchedPath))return originalWatch.apply(this,args);
 touched=true;trace('native-watch-created',{watchedPath,bindingVerified,actualRegistrationStack:new Error().stack,callbackArguments:args.length});
 const i=args.findLastIndex(x=>typeof x==='function');
 if(i>=0){const listener=args[i];args[i]=function(...event){trace('native-fs-watch-callback',{watchedPath,event:event.map(String)});return listener.apply(this,event);};}
 return originalWatch.apply(this,args);
}
fs.watch=observedWatch;
const promiseOriginals={};
for(const name of ['writeFile','readdir']){
 const original=fs.promises[name];promiseOriginals[name]=original;
 fs.promises[name]=function(...args){
  const file=asPath(args[0]);if(!target(file))return original.apply(this,args);
  touched=true;trace(name+'-enter',{file});const p=original.apply(this,args);
  p.then(result=>trace(name+'-settled',{file,...(name==='readdir'?{entries:result.map(x=>typeof x==='string'?x:x.name)}:{})}),error=>trace(name+'-rejected',{file,error:String(error)}));return p;
 };
}
// Before any Chokidar import: named fs_watch must see the identical wrapper.
syncBuiltinESMExports();
import('node:fs').then(namespace=>{fsNamespace=namespace;bindingVerified=namespace.watch===observedWatch;});
const originalEmit=EventEmitter.prototype.emit;
EventEmitter.prototype.emit=function(event,...args){
 const ctor=this.constructor?.name;
 if(ctor==='PostizWatcher' && target(this.inboundRoot)){
  touched=true;roots.add(this.inboundRoot);wrapPostiz(this);
  if(['watching','ready','error'].includes(event))trace('public-'+event,{root:this.inboundRoot,folder:args[0]?.folder,error:args[0]?.err?.message,bindingVerified});
 }else if(ctor==='FSWatcher'){
  const direct=asPath(args[0]);const rawPath=asPath(args[2]?.watchedPath);
  if((event==='raw' && target(rawPath)) || (['add','addDir','change','unlink','unlinkDir'].includes(event) && target(direct))){
   touched=true;trace('chokidar-'+event,{event:event==='raw'?args[0]:event,file:event==='raw'?asPath(args[1]):direct,watchedPath:rawPath});
  }
 }
 return originalEmit.call(this,event,...args);
};
function restoreBindings(){
 fs.watch=originalWatch;for(const [name,original]of Object.entries(promiseOriginals))fs.promises[name]=original;EventEmitter.prototype.emit=originalEmit;syncBuiltinESMExports();
 trace('native-binding-restored',{defaultRestored:fs.watch===originalWatch,namedRestored:fsNamespace?.watch===originalWatch,emitRestored:EventEmitter.prototype.emit===originalEmit});
}
function flush(reason){
 if(!touched || !prefix)return;
 const output=rows.map(x=>JSON.stringify(x)).join('\n')+'\n'+JSON.stringify({phase:'trace-summary',pid:process.pid,rows:rows.length,dropped,bindingVerified,flushReason:reason})+'\n';
 fs.writeFileSync(prefix+'-'+process.pid+'.jsonl',output);
}
process.once('exit',code=>{if(!touched || !prefix)return;restoreBindings();trace('process-exit',{code,bindingVerified,roots:[...roots]});flush('process-exit');});
