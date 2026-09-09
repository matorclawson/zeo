// PROVES: All canonical style scenes render through the production HUD consumer in the observed browser and decode to their full declared clock.
// PAID-FAILURE: A native SVG thumbnail can disagree with the delivered browser image; neither file existence nor a first frame proves a complete video.
// proven-at: rodriveracom/ducktyper@fbc2086f
import {readFile,writeFile,mkdir} from 'node:fs/promises';
import {createRequire} from 'node:module';
import {pathToFileURL} from 'node:url';
import {execFileSync} from 'node:child_process';
import {createHash} from 'node:crypto';
import {hostname} from 'node:os';
import assert from 'node:assert/strict';
const [code,root]=process.argv.slice(2);assert(root);
const req=createRequire(code+'/package.json'),{bundle}=req('@remotion/bundler'),{selectComposition,renderMedia,renderStill}=req('@remotion/renderer');
const ep=await import(pathToFileURL(code+'/packages/episode-ir/src/index.ts').href);
const json=async f=>JSON.parse(await readFile(f,'utf8')),hash=b=>'sha256:'+createHash('sha256').update(b).digest('hex');
const save=(f,v)=>writeFile(f,JSON.stringify(v,null,2)+'\n',{flag:'wx'});
const report=await json(root+'/report.json'),out=root+'/browser-final-v1';await mkdir(out);
const codeHead=execFileSync('git',['rev-parse','HEAD'],{cwd:code,encoding:'utf8'}).trim();assert.equal(execFileSync('git',['status','--porcelain'],{cwd:code,encoding:'utf8'}).trim(),'');
const serveUrl=await bundle({entryPoint:code+'/packages/cli/src/render/articulated-surface-entry.ts',outDir:out+'/bundle',webpackOverride:config=>({...config,resolve:{...config.resolve,extensionAlias:{...config.resolve?.extensionAlias,'.js':['.js','.ts','.tsx']}}})});
const records=[];
for(const seq of report.sequences){
 const inputFile=root+'/'+seq.key+'/scene.json',sourceBytes=await readFile(inputFile),scene=JSON.parse(sourceBytes.toString());
 const {durationInFrames}=ep.admitArticulatedScene(scene);assert.equal(durationInFrames,seq.frames);
 const dest=out+'/'+seq.key;await mkdir(dest);
 const composition=await selectComposition({serveUrl,id:'ArticulatedHud',inputProps:scene});
 assert.equal(composition.durationInFrames,seq.frames);
 const tuples=new Set(),errors=[];
 const onBrowserLog=log=>{if(log.text.startsWith('ARTICULATED_RENDERER_TUPLE:'))tuples.add(log.text.slice('ARTICULATED_RENDERER_TUPLE:'.length));if(log.type==='error')errors.push(log.text);};
 await renderMedia({composition,serveUrl,inputProps:scene,outputLocation:dest+'/scene.mp4',codec:'h264',pixelFormat:'yuv420p',concurrency:2,onBrowserLog});
 const frame=Math.round(.38*(seq.frames-1));
 await renderStill({composition,serveUrl,inputProps:scene,output:dest+'/apex.png',frame,imageFormat:'png',onBrowserLog});
 assert.equal(tuples.size,1,'Renderer tuple absent or inconsistent');assert.equal(errors.length,0,'Browser errors');
 const probe=JSON.parse(execFileSync('ffprobe',['-v','error','-count_frames','-show_streams','-of','json',dest+'/scene.mp4'],{encoding:'utf8'}));
 const video=probe.streams.find(s=>s.codec_type==='video'),audio=probe.streams.filter(s=>s.codec_type==='audio');
 assert.equal(Number(video.nb_read_frames),seq.frames);assert.equal(video.width,1024);assert.equal(video.height,1024);assert.equal(video.avg_frame_rate,'12/1');
 assert.equal(audio.length,1);
 const pcm=execFileSync('ffmpeg',['-v','error','-i',dest+'/scene.mp4','-vn','-f','f32le','-acodec','pcm_f32le','-'],{maxBuffer:32*1024*1024});let audioPeak=0;for(let i=0;i<pcm.length;i+=4){const sample=pcm.readFloatLE(i);assert(Number.isFinite(sample));audioPeak=Math.max(audioPeak,Math.abs(sample));}
 if(seq.mode==='idle')assert.equal(audioPeak,0,'Idle track must decode to silence');else assert(audioPeak>.001,'Speech track must contain audio');
 execFileSync('ffmpeg',['-v','error','-xerror','-i',dest+'/scene.mp4','-f','null','-'],{stdio:['ignore','ignore','pipe']});
 const artifact=await readFile(dest+'/scene.mp4');
 const receipt={key:seq.key,mode:seq.mode,style:seq.style,frames:seq.frames,decodedFrames:Number(video.nb_read_frames),fps:12,sourceFile:inputFile,sourceDigest:hash(sourceBytes),artifact:'scene.mp4',artifactBytes:artifact.length,artifactDigest:hash(artifact),apexFrame:frame,apexDigest:hash(await readFile(dest+'/apex.png')),audioStreams:audio.length,audioPeak,rendererTuple:JSON.parse([...tuples][0]),codeHead,host:hostname(),node:process.version,qualification:'UNKNOWN'};
 await save(dest+'/receipt.json',receipt);records.push(receipt);console.log(JSON.stringify({key:seq.key,frames:seq.frames,bytes:artifact.length,decoded:true}));
}
await save(out+'/report.json',{codeHead,created:new Date().toISOString(),records});
