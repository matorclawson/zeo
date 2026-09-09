// PROVES: All source clips render the same socket graph used by the interactive reviewer.
// PAID-FAILURE: First-frame art cannot certify motion or a held whole-body pose.
// proven-at: UNPROVEN until full clip decoding and frame ledger checks.
import{readFile,writeFile,mkdir,stat}from'node:fs/promises';import{createRequire}from'node:module';import{spawn,execFileSync}from'node:child_process';import{once}from'node:events';import{createHash}from'node:crypto';import assert from'node:assert/strict';import{sceneSVG,resolve}from'./dtp4-canonical-fit-player-v2.mjs';
const[code,root]=process.argv.slice(2),sharp=createRequire(code+'/package.json')('sharp'),hash=b=>createHash('sha256').update(b).digest('hex'),records=[];await mkdir(root+'/videos',{recursive:true});
for(const id of ['profrod','mator','quackster']){
 const kit=JSON.parse(await readFile(root+'/'+id+'/kit.json','utf8'));kit.assets={};for(const d of Object.values(kit.drawings))kit.assets[d.id]='data:image/png;base64,'+(await readFile(root+'/'+id+'/'+d.file)).toString('base64');
 for(const style of ['natural','cutout']){
  const file=id+'-'+style+'.mp4',exists=await stat(root+'/videos/'+file).then(()=>true,()=>false),ff=exists?null:spawn('/opt/homebrew/bin/ffmpeg',['-hide_banner','-loglevel','error','-n','-f','image2pipe','-framerate','24','-i','pipe:0','-an','-c:v','libx264','-preset','fast','-crf','19','-pix_fmt','yuv420p','-movflags','+faststart',root+'/videos/'+file],{stdio:['pipe','ignore','pipe']});let errors='';ff?.stderr.on('data',b=>errors+=b);const exit=ff?once(ff,'close'):null,ledger=[];
  for(let frame=0;frame<192;frame++){
   const time=frame/24,res=resolve(kit,time,style),nodes=res.nodes.map(n=>({id:n.part.id,drawing:n.drawingId,position:n.position,angle:n.angle}));
   const png=await sharp(Buffer.from(sceneSVG(kit,time,style))).resize(550,520).png().toBuffer();if(ff&&!ff.stdin.write(png))await once(ff.stdin,'drain');
   ledger.push({frame,time,pose:res.pose.pose,state:hash(JSON.stringify(nodes)),png:hash(png)});
  }
  if(ff){ff.stdin.end();const[rc]=await exit;assert.equal(rc,0,errors);}assert.equal(ledger[0].state,ledger.at(-1).state,'scene must end at exact rest');
  const probe=JSON.parse(execFileSync('/opt/homebrew/bin/ffprobe',['-v','error','-count_frames','-show_entries','stream=codec_name,width,height,nb_read_frames,avg_frame_rate','-of','json',root+'/videos/'+file],{encoding:'utf8'}));assert.equal(Number(probe.streams[0].nb_read_frames),192);execFileSync('/opt/homebrew/bin/ffmpeg',['-v','error','-i',root+'/videos/'+file,'-f','null','-'],{stdio:'pipe'});
  const record={id,style,file:'videos/'+file,sha256:hash(await readFile(root+'/videos/'+file)),frames:192,fps:24,seconds:8,uniqueStates:new Set(ledger.map(x=>x.state)).size,probe,ledger};records.push(record);console.log(id,style,record.uniqueStates,'distinct poses',192,'decoded frames');
 }
 const title=Buffer.from('<svg xmlns="http://www.w3.org/2000/svg" width="1100" height="48"><rect width="1100" height="48" fill="#f3eee4"/><g font-family="Arial" font-size="22" fill="#263734"><text x="20" y="32">Natural</text><text x="570" y="32">Cutout</text></g></svg>');const titleFile=root+'/videos/'+id+'-labels.png';await sharp(title).png().toFile(titleFile);
 execFileSync('/opt/homebrew/bin/ffmpeg',['-hide_banner','-loglevel','error','-n','-i',root+'/videos/'+id+'-natural.mp4','-i',root+'/videos/'+id+'-cutout.mp4','-loop','1','-framerate','24','-i',titleFile,'-filter_complex','[0:v][1:v]hstack=inputs=2,pad=iw:ih+48:0:48:white[base];[base][2:v]overlay=0:0:shortest=1[v]','-map','[v]','-frames:v','192','-an','-c:v','libx264','-crf','19','-pix_fmt','yuv420p','-movflags','+faststart',root+'/videos/'+id+'-comparison.mp4'],{stdio:'pipe'});
}
await writeFile(root+'/video-report.json',JSON.stringify({created:new Date().toISOString(),sourceFrames:1152,records},null,2)+'\n',{flag:'wx'});
