// PROVES: Mator speech artwork contains a rigid metal shutter and fixed complete rim, not organic mouth anatomy.
// PAID-FAILURE: Native source bytes preserved teeth and tongue that contradict the operator's robot design.
// proven-at: rodriveracom/ducktyper@85631309e04b3153f971aaefb77149a5d17ebe43
import {readFile,writeFile,mkdir} from 'node:fs/promises';
import {createRequire} from 'node:module';
import {createHash} from 'node:crypto';
import assert from 'node:assert/strict';
const [code,media,out]=process.argv.slice(2);assert(out);await mkdir(out);await mkdir(out+'/mator');
const sharp=createRequire(code+'/package.json')('sharp'),hash=b=>'sha256:'+createHash('sha256').update(b).digest('hex');
const sourceFile='packages/assets/src/assets/mator/mator-mouth-closed.svg',source=await readFile(code+'/'+sourceFile),paths=[...source.toString().matchAll(/<path\b[^>]*\/>/g)].map(m=>m[0]);assert.equal(paths.length,812);
const panelPath=paths[104].match(/\bd="([^"]+)"/)[1];
const baseFile=media+'/mouth-refine-prepared-v1/mator/base.png',base=await readFile(baseFile),variants=[{scale:1,files:[]}];
await writeFile(out+'/mator/base.png',base,{flag:'wx'});
const raw=async b=>sharp(b).ensureAlpha().raw().toBuffer();
const states=['shutter-closed','shutter-half','shutter-open','shutter-rest'],offsets=[0,12,24,0];
for(let cell=0;cell<4;cell++){
 const opening=offsets[cell];
 const grille=Array.from({length:10},(_,i)=>`<path d="M515 ${247+i*7} L675 ${232+i*7}" stroke="#465c55" stroke-width="2"/>`).join('');
 const svg=`<svg xmlns="http://www.w3.org/2000/svg" width="1024" height="1024" viewBox="0 0 1024 1024"><defs><path id="port" transform="scale(.5)" d="${panelPath}"/><clipPath id="housing"><use href="#port"/></clipPath></defs><use href="#port" fill="#263a38"/><g clip-path="url(#housing)">${grille}<g transform="translate(0 ${opening})"><use href="#port" fill="#f4e8c0" stroke="#74877b" stroke-width="2.5"/><path d="M551 255 Q598 253 642 239" fill="none" stroke="#ed eed2" stroke-width="2"/></g></g><use href="#port" fill="none" stroke="#74877b" stroke-width="2.5"/></svg>`.replace('#ed eed2','#edeed2');
 const bytes=await sharp(Buffer.from(svg)).png().toBuffer(),file='mouth-100-'+cell+'.png';
 await writeFile(out+'/mator/shutter-'+cell+'.svg',svg+'\n',{flag:'wx'});await writeFile(out+'/mator/'+file,bytes,{flag:'wx'});
 await writeFile(out+'/mator/assembled-100-'+cell+'.png',await sharp(base).composite([{input:bytes}]).png().toBuffer(),{flag:'wx'});
 const b=await raw(bytes);let bounds=[1024,1024,-1,-1];for(let i=0;i<1024*1024;i++)if(b[i*4+3]>=32){const x=i%1024,y=Math.floor(i/1024);bounds=[Math.min(x,bounds[0]),Math.min(y,bounds[1]),Math.max(x,bounds[2]),Math.max(y,bounds[3])];}
 variants[0].files.push({cell,state:states[cell],file,digest:hash(bytes),bounds,shutterTranslation:[0,opening],fixedRim:true});
}
const record={id:'mator',qualification:'UNKNOWN',construction:'1950s robot mechanical speaker shutter',semanticParts:['fixed-aperture-frame','retracting-metal-shutter','dark-speaker-grille'],forbiddenAnatomy:['teeth','tongue','gums','lips'],
 source:{file:sourceFile,digest:hash(source),panelPath:104,pathCount:812},baseDigest:hash(base),baseSource:'Canonical default with organic smile path338 removed',variants,polygon:[[478,210],[676,210],[676,312],[478,312]],contact:[590,255],
 travelPolicy:{units:'pixels at 1024 canvas',closed:0,half:12,open:24,priorOpen:62,timing:'unchanged original speech exposures',reason:'Retain visible lower metal panel when open; operator rejected jawless appearance at 62px'},
 occlusion:'Rigid plate translates downward behind the fixed housing. Housing clips the retracting plate; the complete stationary rim draws last and is never cropped.',provenance:'Authored native SVG mechanical assembly following operator correction; no provider call'};
await writeFile(out+'/mator/receipt.json',JSON.stringify(record,null,2)+'\n',{flag:'wx'});await writeFile(out+'/report.json',JSON.stringify([record],null,2)+'\n',{flag:'wx'});console.log(JSON.stringify(record));
