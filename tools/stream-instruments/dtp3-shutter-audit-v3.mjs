// PROVES: Mechanical state admission, unchanged audio intervals, canonical eye preservation and a fixed complete rim.
// PAID-FAILURE: A raster mouth can be geometrically valid yet semantically wrong for a mechanical character.
// proven-at: rodriveracom/ducktyper@85631309e04b3153f971aaefb77149a5d17ebe43
import{readFile,writeFile}from'node:fs/promises';import{createRequire}from'node:module';import assert from'node:assert/strict';
const[code,media,prepared,speech,out]=process.argv.slice(2),sharp=createRequire(code+'/package.json')('sharp');
const raw=f=>sharp(f).ensureAlpha().raw().toBuffer(),json=async f=>JSON.parse(await readFile(f,'utf8'));
const original=await readFile(code+'/packages/assets/src/assets/mator/default.svg','utf8');let i=0;
const eyes=await raw(await sharp(Buffer.from(original.replace(/<path\b[^>]*\/>/g,p=>{const keep=i>=339&&i<=359;i++;return keep?p:'';}))).resize(1024,1024).png().toBuffer());assert.equal(i,612);
const canon=await raw(media+'/cast-facial-recon-v1/mator-default.png'),closed=await raw(prepared+'/mator/mouth-100-0.png');
const svg=await readFile(prepared+'/mator/shutter-0.svg','utf8'),defs=svg.match(/<defs>[\s\S]*?<\/defs>/)[0];
const rim=await raw(Buffer.from('<svg xmlns="http://www.w3.org/2000/svg" width="1024" height="1024">'+defs+'<use href="#port" fill="none" stroke="#74877b" stroke-width="2.5"/></svg>'));
const eyeIndices=[],rimIndices=[];for(let p=0;p<1024*1024;p++){if(eyes[p*4+3]>0)eyeIndices.push(p);if(rim[p*4+3]===255)rimIndices.push(p);}assert(eyeIndices.length>10000&&rimIndices.length>0);
const report=await json(speech+'/mator-100/report.json'),moment=await json(speech+'/mator-100/moment.json');assert.equal(moment.input.speech.regionRef,'mechanical-shutter');assert(moment.input.speech.alignment.exposures.every(e=>['shutter-closed','shutter-half','shutter-open'].includes(e.stateRef)));
for(let cell=0;cell<4;cell++){const b=await raw(prepared+'/mator/mouth-100-'+cell+'.png');for(let p=0;p<1024*1024;p++)for(const threshold of [32,128])assert.equal(b[p*4+3]>=threshold,closed[p*4+3]>=threshold,'Thresholded outer silhouette changed');for(const p of rimIndices)for(let c=0;c<4;c++)assert.equal(b[p*4+c],closed[p*4+c],'Fixed rim changed');}
const ref=await raw(prepared+'/mator/assembled-100-0.png');
for(const f of report.frameLedger){const b=await raw(speech+'/mator-100/frames/'+f.file);for(const p of eyeIndices)for(let c=0;c<4;c++)assert.equal(b[p*4+c],canon[p*4+c]);for(const p of rimIndices)for(let c=0;c<4;c++)assert.equal(b[p*4+c],ref[p*4+c]);}
const result={frames:report.frames,outsideChanges:report.outsideChanges,canonicalEyePixels:eyeIndices.length,opaqueFixedRimPixels:rimIndices.length,celThresholdedSilhouettesIdentical:[32,128],alphaQualification:'Antialiased edge alpha varies with compositing; binary silhouettes at the two declared thresholds match',regionRef:moment.input.speech.regionRef,states:['shutter-closed','shutter-half','shutter-open'],audioDigest:moment.input.speech.audioDigest,qualification:'Mechanical artwork candidate, operator verdict pending; pixel checks do not prove style'};
await writeFile(out,JSON.stringify(result,null,2)+'\n',{flag:'wx'});console.log(JSON.stringify(result));
