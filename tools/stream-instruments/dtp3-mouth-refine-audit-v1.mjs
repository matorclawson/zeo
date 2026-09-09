// PROVES: ProfRod's closed smile is lower/wider/heavier and Mator retains complete contours and canonical eyes.
// PAID-FAILURE: Rectangle-only preservation passed visually rejected proportions and cropped native contours.
// proven-at: rodriveracom/ducktyper@85631309e04b3153f971aaefb77149a5d17ebe43
import {readFile,writeFile} from 'node:fs/promises';
import {createRequire} from 'node:module';
import {createHash} from 'node:crypto';
import assert from 'node:assert/strict';
const [code,media,prepared,speech,out]=process.argv.slice(2);assert(out);
const sharp=createRequire(code+'/package.json')('sharp'),raw=f=>sharp(f).ensureAlpha().raw().toBuffer();
const json=async f=>JSON.parse(await readFile(f,'utf8'));
async function mask(file,indices,count){const svg=await readFile(code+'/'+file,'utf8');let i=0;const selected=svg.replace(/<path\b[^>]*\/>/g,p=>indices.includes(i++)?p:'');assert.equal(i,count);return raw(await sharp(Buffer.from(selected)).resize(1024,1024).png().toBuffer());}
function metrics(b){let count=0,ySum=0,bounds=[1024,1024,-1,-1];for(let i=0;i<1024*1024;i++)if(b[i*4+3]>=32){const x=i%1024,y=Math.floor(i/1024);count++;ySum+=y;bounds=[Math.min(x,bounds[0]),Math.min(y,bounds[1]),Math.max(x,bounds[2]),Math.max(y,bounds[3])];}return {bounds,paintPixels:count,width:bounds[2]-bounds[0]+1,centroidY:ySum/count,paintAreaPerWidth:count/(bounds[2]-bounds[0]+1)};}
const prior=metrics(await raw(media+'/facial-components-v7/profrod/mouth-100-0.png')),next=metrics(await raw(prepared+'/profrod/mouth-100-0.png'));
assert(next.width>prior.width);assert(next.centroidY>prior.centroidY);assert(next.paintAreaPerWidth>prior.paintAreaPerWidth);
const face=await mask('packages/assets/src/assets/profrod/default.svg',[85],203);let faceSamples=0;
for(let cell=0;cell<4;cell++){const b=await raw(prepared+'/profrod/mouth-100-'+cell+'.png');for(let i=0;i<1024*1024;i++)if(b[i*4+3]>=32){faceSamples++;assert(face[i*4+3]>=250,'ProfRod mouth leaves opaque source face fill');}}
const eyes=await mask('packages/assets/src/assets/mator/default.svg',Array.from({length:21},(_,i)=>339+i),612),canonical=await raw(media+'/cast-facial-recon-v1/mator-default.png');let eyePixels=0;
for(let i=0;i<1024*1024;i++)if(eyes[i*4+3]>0)eyePixels++;
async function eyeCheck(file){const b=await raw(file);for(let i=0;i<1024*1024;i++)if(eyes[i*4+3]>0)for(let c=0;c<4;c++)assert.equal(b[i*4+c],canonical[i*4+c],'Mator canonical eye feature changed at '+i%1024+','+Math.floor(i/1024));}
for(const file of ['base.png',...Array.from({length:4},(_,i)=>'assembled-100-'+i+'.png')])await eyeCheck(prepared+'/mator/'+file);
const m=await json(speech+'/mator-100/report.json');for(const f of m.frameLedger)await eyeCheck(speech+'/mator-100/frames/'+f.file);
const q=await json(media+'/facial-episode-v4/quackster-100-receipt.json'),qb=await readFile(media+'/facial-episode-v4/'+q.file);assert.equal(createHash('sha256').update(qb).digest('hex'),q.sha256);
const result={profrod:{priorClosed:prior,newClosed:next,faceFillSamples:faceSamples,statesChecked:4},mator:{sourceEyePaths:[339,359],eyePixels,preparedBaseAndStates:5,frames:m.frames,changedEyeChannels:0,wideContourPaintOutsidePriorCrop:(await json(prepared+'/mator/receipt.json')).variants[0].files.find(f=>f.cell===2).oldCropWouldDiscardPaintPixels},quackster:{disposition:'Operator accepted this exact bounded construction; retained unchanged',file:q.file,sha256:q.sha256},qualification:'New Mator/ProfRod art UNKNOWN pending operator verdict; dimensions and pixels do not judge beauty'};
assert(result.mator.wideContourPaintOutsidePriorCrop>0);await writeFile(out,JSON.stringify(result,null,2)+'\n',{flag:'wx'});console.log(JSON.stringify(result));
