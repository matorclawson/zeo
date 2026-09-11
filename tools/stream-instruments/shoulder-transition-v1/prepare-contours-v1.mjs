// PROVES: Visible sleeve edge continuations are measured from the authored paint, separately from hidden construction edges.
// PAID-FAILURE: Unmasking only the mesh edge left its end detached from the existing sleeve border.
// proven-at: rodriveracom/ducktyper@fbc2086f55cc7efe76b067ad34861c4a75099f07
import {readFile,writeFile,mkdir,copyFile} from 'node:fs/promises';import {createRequire} from 'node:module';
const [product,source,out]=process.argv.slice(2),sharp=createRequire(product+'/package.json')('sharp'),kit=JSON.parse(await readFile(source+'/kit.json'));
await mkdir(out);for(const name of ['reference.png','canonical-shoulder-paint.png','fit-search-v1.json'])await copyFile(source+'/'+name,out+'/'+name);
for(const side of ['r','l']){const shoulder=kit.shoulderStudy.shoulders[side];shoulder.contours={};for(const family of kit.poseFamilies){const variant=kit.parts.find(p=>p.id==='sleeve-'+side).variants[family],tex=variant.texture,b=await sharp(Buffer.from(tex.data.split(',')[1],'base64')).ensureAlpha().raw().toBuffer(),d=shoulder.variants[family].direction,n=[-d[1],d[0]],inner=[],outer=[];
for(const depth of [100,108,116,124,132,140]){const center=shoulder.pivot.map((v,i)=>v+d[i]*depth),runs=[];for(let v=-90;v<=90;v+=.25){const p=center.map((x,i)=>x+n[i]*v),x=Math.round(p[0])-tex.x,y=Math.round(p[1])-tex.y;if(x<0||y<0||x>=tex.width||y>=tex.height)continue;const i=(y*tex.width+x)*4;if(b[i+3]>230&&Math.max(b[i],b[i+1],b[i+2])<65){if(!runs.length||v-runs.at(-1).at(-1)>.3)runs.push([]);runs.at(-1).push(v);}}
if(runs.length<2)throw Error('Missing outline '+side+' '+family+' '+depth);const lo=runs[0],hi=runs.at(-1),at=run=>{const v=(run[0]+run.at(-1))/2;return center.map((x,i)=>x+n[i]*v);};inner.push(at(side==='r'?lo:hi));outer.push(at(side==='r'?hi:lo));}
shoulder.contours[family]={inner,outer};}}
await writeFile(out+'/kit.json',JSON.stringify(kit)+'\n',{flag:'wx'});console.log('Prepared measured sleeve contour continuations');
