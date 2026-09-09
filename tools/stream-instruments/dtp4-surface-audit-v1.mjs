// PROVES: Actual scene consumers preserve source, deliver frames/audio, and pin their output bytes.
// PAID-FAILURE: A progressing player clock or SVG hash cannot prove delivered video pictures.
// proven-at: pending first execution against principal/dtp4-completion-20260909
import assert from 'node:assert/strict';
import {readFile,writeFile} from 'node:fs/promises';
import {createHash} from 'node:crypto';
import {createRequire} from 'node:module';
import {spawnSync} from 'node:child_process';
const [code,root,accepted,output]=process.argv.slice(2); assert(code&&root&&accepted&&output);
const require=createRequire(code+'/package.json'),sharp=require('sharp');
const digest=b=>'sha256:'+createHash('sha256').update(b).digest('hex');
const json=async p=>JSON.parse(await readFile(p,'utf8'));
const run=(cmd,args)=>{const r=spawnSync(cmd,args,{maxBuffer:64*1024*1024});assert.equal(r.status,0,r.stderr?.toString());return r.stdout;};
const records=[];
for(const cast of ['mator','profrod','quackster']){
 for(const surface of ['hud','slide']){
  const dir=root+'/'+cast+'-'+surface+'-final-v1';
  const receipt=await json(dir+'/receipt.json'),bytes=await readFile(dir+'/'+receipt.artifact);
  assert.equal(digest(bytes),receipt.artifactDigest);
  assert.equal(digest(await readFile(dir+'/scene.json')),receipt.sceneDigest);
  assert.equal(digest(await readFile(dir+'/sample.svg')),receipt.sampleSvgDigest);
  assert.equal(receipt.qualification,'UNKNOWN');
  assert.equal(receipt.rendererTuple.remotion,'4.0.462');
  assert.equal(receipt.rendererTuple.devicePixelRatio,1);
  assert.match(receipt.rendererTuple.userAgent,/HeadlessChrome\/149\.0\.7790\.0/);
  const mode=surface==='hud'?'speech':'idle',source=await json(accepted+'/'+cast+'/'+mode+'/props.json');
  const scene=await json(root+'/'+cast+'-'+mode+'-scene-v1.json');
  assert.deepEqual(scene.moment.articulated,source.episode.moments[0].articulated);
  assert.deepEqual(scene.moment.audio,source.episode.moments[0].audio);
  const report=await json(accepted+'/'+cast+'/'+mode+'/report.json');
  const comparisons=[];
  if(surface==='hud'){
   const probe=JSON.parse(run('ffprobe',['-v','error','-show_streams','-of','json',dir+'/'+receipt.artifact]));
   const video=probe.streams.find(s=>s.codec_type==='video'),audio=probe.streams.find(s=>s.codec_type==='audio');
   assert(video&&audio);assert.equal(Number(video.nb_frames),report.frames);assert.equal(video.width,1024);assert.equal(video.height,1024);
   assert.equal(video.avg_frame_rate,'12/1');
   const pcm=run('ffmpeg',['-v','error','-i',dir+'/'+receipt.artifact,'-map','0:a:0','-f','s16le','-']);
   assert(pcm.length>0&&pcm.some(x=>x!==0),'Speech must decode to nonzero audio');
   for(const frame of [...new Set([0,20,Math.floor(report.frames/2),report.frames-1])]){
    const actual=run('ffmpeg',['-v','error','-i',dir+'/'+receipt.artifact,'-vf',`select=eq(n\\,${frame})`,'-frames:v','1','-f','rawvideo','-pix_fmt','rgb24','-']);
    const expected=await sharp(accepted+'/'+cast+'/'+mode+'/frames/'+String(frame).padStart(6,'0')+'.png').flatten({background:'#000000'}).removeAlpha().raw().toBuffer();
    assert.equal(actual.length,expected.length);let total=0,max=0;
    for(let i=0;i<actual.length;i++){const d=Math.abs(actual[i]-expected[i]);total+=d;max=Math.max(max,d);}
    const meanAbsoluteError=total/actual.length;assert(meanAbsoluteError<=8,'Decoded picture must track accepted paint within declared lossy tolerance');
    comparisons.push({frame,meanAbsoluteError,maxAbsoluteError:max});
   }
  }else{
   const actual=await sharp(bytes).ensureAlpha().raw().toBuffer();
   const native=await sharp(accepted+'/'+cast+'/idle/frames/000020.png').ensureAlpha().raw().toBuffer();
   assert.equal(actual.length,1024*1024*4);assert.equal(native.length,actual.length);
   let total=0,max=0,painted=0;
   for(let i=0;i<actual.length;i+=4){if(actual[i+3]>0)painted++;for(let c=0;c<3;c++){const d=Math.abs(actual[i+c]*actual[i+3]/255-native[i+c]*native[i+3]/255);total+=d;max=Math.max(max,d);}}
   const meanAbsoluteError=total/(1024*1024*3);assert(painted>50000&&meanAbsoluteError<=8);
   comparisons.push({frame:20,paintedPixels:painted,meanAbsolutePremultipliedError:meanAbsoluteError,maxAbsolutePremultipliedError:max});
  }
  records.push({cast,surface,receipt,comparisons}); console.log(cast,surface,JSON.stringify(comparisons));
 }
}
await writeFile(output,JSON.stringify({schemaVersion:'dtp4-consumer-audit/1',policy:{lossyMeanAbsoluteErrorLimit:8,perceptualQualification:'UNKNOWN'},records},null,2)+'\n',{flag:'wx'});
