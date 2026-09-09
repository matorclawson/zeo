// PROVES: Real EpisodeComposition renders the newly wired face plates, mouth cels and existing audio.
// PAID-FAILURE: A standalone sprite video cannot establish the production episode consumer path.
// proven-at: pending revalidation after shared dispatcher extraction
import {readFile,writeFile,mkdir} from 'node:fs/promises';
import {createRequire} from 'node:module';
import {createHash} from 'node:crypto';
import {spawnSync} from 'node:child_process';
import assert from 'node:assert/strict';
const [code,source,out,browserExecutable]=process.argv.slice(2);assert(code&&source&&out&&browserExecutable);
const require=createRequire(code+'/package.json'),{renderMedia,selectComposition}=require('@remotion/renderer');
await mkdir(out);
const serveUrl=out+'/bundle';
const bundled=spawnSync(code+'/node_modules/.bin/remotion',['bundle',code+'/.llm/rigging/cast-consumer-v1/root.tsx','--out-dir='+serveUrl,'--log=error'],{cwd:code+'/packages/comic-episodes',encoding:'utf8',maxBuffer:16*1024*1024});
assert.equal(bundled.status,0,bundled.stderr+'\n'+bundled.stdout);
await readFile(serveUrl+'/index.html');
const head=spawnSync('git',['rev-parse','HEAD'],{cwd:code,encoding:'utf8'});assert.equal(head.status,0);
const dirty=spawnSync('git',['status','--porcelain'],{cwd:code,encoding:'utf8'});assert.equal(dirty.stdout.trim(),'','Render evidence must bind a clean source tree');
const records=[];
for(const key of ['mator/speech','profrod/speech','quackster/speech','mator/idle','profrod/idle','quackster/idle']){
 const name=key.replace('/','-');
 const inputProps=JSON.parse(await readFile(source+'/'+key+'/props.json','utf8'));
 const report=JSON.parse(await readFile(source+'/'+key+'/report.json','utf8'));
 const composition=await selectComposition({serveUrl,id:'CastSpeech',inputProps,browserExecutable});
 const outputLocation=out+'/'+name+'.mp4';
 await renderMedia({serveUrl,composition:{...composition,durationInFrames:Math.max(composition.durationInFrames,report.frames+120)},frameRange:[0,report.frames-1],inputProps,outputLocation,
  codec:'h264',pixelFormat:'yuv420p',crf:18,imageFormat:'png',concurrency:2,overwrite:false,browserExecutable,logLevel:'error'});
 const bytes=await readFile(outputLocation),probe=spawnSync('ffprobe',['-v','error','-show_streams','-show_format','-of','json',outputLocation],{encoding:'utf8'});assert.equal(probe.status,0);
 const info=JSON.parse(probe.stdout),video=info.streams.find(s=>s.codec_type==='video'),audio=info.streams.find(s=>s.codec_type==='audio');
 assert(video);if(key.endsWith('/speech'))assert(audio);else if(audio){const pcm=spawnSync('ffmpeg',['-v','error','-i',outputLocation,'-map','0:a:0','-f','s16le','-'],{maxBuffer:16*1024*1024});assert.equal(pcm.status,0);assert(pcm.stdout.length>0&&pcm.stdout.every(b=>b===0),'Idle audio track must decode to digital silence');}assert.equal(video.width,1024);assert.equal(video.height,1024);assert.equal(Number(video.nb_frames),report.frames);
 const receipt={key,file:name+'.mp4',bytes:bytes.length,sha256:createHash('sha256').update(bytes).digest('hex'),frames:report.frames,audioCodec:audio?.codec_name??null,
  audioDuration:audio?.duration??null,videoDuration:video.duration,compositionDuration:Math.max(composition.durationInFrames,report.frames+120),frameRange:[0,report.frames-1],firstTwoFrames:'Existing EpisodeCover remains; native ledger separately checks all speech frames',codeCommit:head.stdout.trim(),consumer:'EpisodeComposition',qualification:'UNKNOWN',browserExecutable};
 records.push(receipt);await writeFile(out+'/'+name+'-receipt.json',JSON.stringify(receipt,null,2)+'\n',{flag:'wx'});console.log(JSON.stringify(receipt));
}
await writeFile(out+'/report.json',JSON.stringify(records,null,2)+'\n',{flag:'wx'});
