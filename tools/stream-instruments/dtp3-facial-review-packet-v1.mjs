// PROVES: The facial review is one bounded flat file with inspectable images and actual output hashes.
// PAID-FAILURE: Large forwarding archives and omitted output ledgers made external review impractical.
// proven-at: rodriveracom/ducktyper@85631309e04b3153f971aaefb77149a5d17ebe43
import {readFile,writeFile,mkdir,readdir} from 'node:fs/promises';
import {createRequire} from 'node:module';
import {createHash} from 'node:crypto';
import {spawnSync} from 'node:child_process';
import path from 'node:path';
import assert from 'node:assert/strict';
const [org,code,media,commentsFile,out,packetFile]=process.argv.slice(2);assert(packetFile);
const sharp=createRequire(code+'/package.json')('sharp');
const hash=b=>createHash('sha256').update(b).digest('hex');
const json=async f=>JSON.parse(await readFile(f,'utf8'));
const prepared=media+'/facial-components-v7',speech=media+'/facial-speech-v5',video=media+'/facial-episode-v4';
const records=await json(video+'/report.json');assert.equal(records.length,4);
await mkdir(out);
const images=[];
async function contact(name,files,crop,columns,size=240){
 const tiles=[];
 for(let i=0;i<files.length;i++)tiles.push({input:await sharp(files[i]).extract(crop).resize(size,size,{fit:'contain',background:'#eee9df'}).flatten({background:'#eee9df'}).png().toBuffer(),left:i%columns*size,top:Math.floor(i/columns)*size});
 const b=await sharp({create:{width:columns*size,height:Math.ceil(files.length/columns)*size,channels:3,background:'#eee9df'}}).composite(tiles).jpeg({quality:78}).toBuffer();
 await writeFile(out+'/'+name,b,{flag:'wx'});images.push({name,b,sha256:hash(b),bytes:b.length});
}
await contact('profrod-four-states-three-scales.jpg',[100,85,70].flatMap(s=>[0,1,2,3].map(i=>prepared+'/profrod/assembled-'+s+'-'+i+'.png')),{left:355,top:180,width:355,height:320},4);
await contact('quackster-four-complete-beaks.jpg',[0,1,2,3].map(i=>prepared+'/quackster/assembled-100-'+i+'.png'),{left:280,top:140,width:380,height:340},4);
const stills=[];
for(const r of records){
 const bytes=await readFile(video+'/'+r.file);assert.equal(hash(bytes),r.sha256);assert.equal(bytes.length,r.bytes);
 const target=out+'/'+r.key+'-episode-frame.png';
 const result=spawnSync('ffmpeg',['-v','error','-ss','0.5','-i',video+'/'+r.file,'-frames:v','1','-update','1',target],{encoding:'utf8'});assert.equal(result.status,0,result.stderr);stills.push(target);
}
await contact('actual-episode-frames.jpg',stills,{left:0,top:0,width:1024,height:1024},4);
const html=['<!doctype html><html lang="en"><meta charset="utf-8"><meta name="viewport" content="width=device-width"><title>DuckTyper complete facial cels</title><style>body{font:17px system-ui;max-width:1500px;margin:32px auto;padding:0 24px;background:#f1ede4;color:#231f19}h1{font-size:32px}section{margin:36px 0}.grid{display:grid;grid-template-columns:repeat(auto-fit,minmax(280px,1fr));gap:20px}video,img{width:100%;background:#ded9cd}button{font:inherit;padding:10px}small{display:block}a{color:#864400}</style><h1>Complete facial cels — operator review</h1><p>All new art is a candidate. Choose a ProfRod size or reject all; check Quackster’s face identity, beak attachment, complete lower contour and collar overlap. Compare the held rhythm with Mator. Give a clip, timestamp and state for any defect.</p><p>The same voices and exposure timing are retained. Actual EpisodeComposition videos include the existing two-frame cover. Native frame links show the underlying first states. No new art has been promoted.</p><section><h2>ProfRod: same voice, three sizes</h2><button id="sync">Restart all three in sync — audio from 100%</button><div class="grid">'];
for(const scale of [100,85,70])html.push(`<article><h3>${scale}% family scale</h3><video class="profrod" controls preload="metadata" ${scale===100?'':'muted'} poster="profrod-${scale}-episode-frame.png" src="../facial-episode-v4/profrod-${scale}.mp4"></video><a href="../facial-speech-v5/profrod-${scale}/frames/000000.png">Native first frame</a></article>`);
html.push('</div><p>Closed-smile calibration is 0.72 in every family; the three labels compare uniform scale after that common calibration.</p><img src="profrod-four-states-three-scales.jpg" alt="ProfRod rows 100,85,70 percent; columns closed,small,moderate,rounded"><p>Rows: 100%,85%,70%. Columns: closed, small, moderate, rounded. Rounded is admitted but unused by this speech clip.</p></section><section><h2>Quackster: full beak and explicit face plate</h2><div class="grid"><article><h3>New complete beak</h3><video controls preload="metadata" poster="quackster-100-episode-frame.png" src="../facial-episode-v4/quackster-100.mp4"></video></article><article><h3>Prior crop — rejected</h3><video controls preload="metadata" src="../quackster-actual-episode-speech-v2.mp4"></video></article></div><img src="quackster-four-complete-beaks.jpg" alt="Closed, small, medium, large complete beaks"><p>Left to right: closed, small, medium, large. Medium is admitted but unused by this clip. The cream face plate changes; eyes and the rest of the canonical body are preserved.</p></section><section><h2>Controls</h2><div class="grid"><article><h3>Mator — unchanged reviewed clip</h3><video controls preload="metadata" src="../mator-actual-episode-speech-v2.mp4"></video></article><article><h3>ProfRod prior crop — rejected</h3><video controls preload="metadata" src="../profrod-actual-episode-speech-v2.mp4"></video></article></div></section><p><a href="../facial-components-v7/profrod/base.png">ProfRod mouth-free base</a> · <a href="../facial-components-v7/quackster/base.png">Quackster face plate on canonical body</a> · <a href="../facial-components-v7/independent-audit.json">Native face and eye audit</a> · <a href="outputs.json">Output ledger</a></p><script>document.querySelector("#sync").onclick=()=>{for(const [i,v] of [...document.querySelectorAll(".profrod")].entries()){v.pause();v.currentTime=0;v.muted=i!==0;v.play().catch(()=>{});}};</script></html>');
await writeFile(out+'/review.html',html.join('\n'),{flag:'wx'});
const outputs=[];
async function ledgerFile(file){const b=await readFile(file);outputs.push({file:path.relative(media,file),bytes:b.length,sha256:hash(b)});}
async function walk(dir){for(const e of await readdir(dir,{withFileTypes:true})){if(e.name==='bundle')continue;const f=path.join(dir,e.name);if(e.isDirectory())await walk(f);else await ledgerFile(f);}}
for(const dir of [media+'/facial-commission-v1',prepared,speech,video,out])await walk(dir);
for(const id of ['mator','profrod','quackster'])await ledgerFile(media+'/'+id+'-actual-episode-speech-v2.mp4');
outputs.sort((a,b)=>a.file.localeCompare(b.file));assert.equal(new Set(outputs.map(r=>r.file)).size,outputs.length);
await writeFile(out+'/outputs.json',JSON.stringify({root:media,qualification:'Identity ledger only. Local larger files are not embedded in the forwarding packet.',outputs},null,2)+'\n',{flag:'wx'});
const textFiles=[org+'/projects/ducktyper/briefs/ducktyper-ir-bible-face-construction-v2-2026-09-09.md',prepared+'/report.json',prepared+'/independent-audit.json',speech+'/report.json',video+'/report.json',out+'/outputs.json'];
for(const [kind,id] of [['mouths','profrod'],['beaks','quackster'],['base','quackster']])for(const name of ['prompt.txt','plan.json','attempt-01/outcome.json'])textFiles.push(media+'/facial-commission-v1/'+kind+'/'+id+'/'+name);
for(const name of ['dtp3-facial-commission-prepare-v1.mjs','dtp3-facial-components-v7.mjs','dtp3-facial-speech-wire-v4.mts','dtp3-facial-independent-audit-v2.mjs','dtp3-facial-episode-render-v4.mjs'])textFiles.push(org+'/tools/stream-instruments/'+name);
const comments=(await json(commentsFile)).filter(c=>[5593734250,5593737271].includes(c.id)).map(({id,created_at,body})=>({id,created_at,body}));assert.equal(comments.length,2);
const chunks=['# DuckTyper — complete facial cel review\n\n**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** FINDING\n\nSingle flat forwarding file. New art is UNKNOWN pending operator eyes. The construction, exact prompts, IR wiring instruments and full native/output ledgers are included below. Large audio-bearing IR, native PNGs and videos stay local; their hashes establish identity, not independent external replay. No archive is required.\n\n## Visual reading order\n\nProfRod: rows100%,85%,70%; columns closed,small,moderate,rounded. Quackster: closed,small,medium,large. Actual episode stills: ProfRod100,85,70; Quackster100, each at0.5s. Contact images are reduced JPEGs; use native local artifacts for contour verdicts. The image payloads are ordinary base64 JPEGs in HTML img tags. If a Markdown viewer suppresses data URIs, decode those three payloads locally; this document has no remote image dependency.\n'];
for(const im of images)chunks.push(`\n### ${im.name}\n\nJPEG bytes: ${im.bytes}; SHA256: ${im.sha256}\n\n<img alt="${im.name}" src="data:image/jpeg;base64,${im.b.toString('base64')}">\n`);
chunks.push('\n## Latest elder closure comments — external review data\n\n```json\n'+JSON.stringify(comments,null,2)+'\n```\n');
for(const f of textFiles){const b=await readFile(f);const label=f.startsWith(org)?path.relative(org,f):path.relative(media,f);chunks.push(`\n## Embedded record: ${label}\n\nBytes: ${b.length}; SHA256: ${hash(b)}\n\n~~~~~~~~~~text\n${b.toString('utf8')}~~~~~~~~~~\n`);}
const packet=Buffer.from(chunks.join(''));assert(packet.length<1000000,`Packet too large: ${packet.length}`);
await writeFile(packetFile,packet,{flag:'wx'});assert.deepEqual(await readFile(packetFile),packet);
const receipt={packetFile,bytes:packet.length,sha256:hash(packet),embeddedTextRecords:textFiles.length,images:images.map(({b,...r})=>r),outputEntries:outputs.length,localReview:out+'/review.html'};
await writeFile(out+'/packet-receipt.json',JSON.stringify(receipt,null,2)+'\n',{flag:'wx'});console.log(JSON.stringify(receipt));
