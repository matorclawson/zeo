// PROVES: Source-hash pinned cast parts use the existing cache and genuine vector admission.
// PAID-FAILURE: Whole-sheet SVG animation did not prove limb articulation.
// proven-at: pending native cast production gate
import {readFile,writeFile,mkdir} from 'node:fs/promises';
import {pathToFileURL} from 'node:url';
import {createHash} from 'node:crypto';
const [product,source,out]=process.argv.slice(2);process.loadEnvFile(product+'/.env');
const {vectorizeWithCache}=await import(pathToFileURL(product+'/packages/cast-art-pipeline/src/core/vectorizeCache.ts').href);
const {createRecraftVectorizeGenerator,verifyGenuineVector}=await import(pathToFileURL(product+'/packages/cast-art-pipeline/src/adapters/recraftVectorizeAdapter.ts').href);
const {vectorizeStagingDir}=await import(pathToFileURL(product+'/packages/cast-art-pipeline/src/core/stagingPath.ts').href);
const {VectorizationCapGuard}=await import(pathToFileURL(product+'/packages/cast-art-pipeline/src/core/vectorizationCap.ts').href);
await mkdir(out,{recursive:true});const receipts=[],results=[];
const generator=createRecraftVectorizeGenerator({env:process.env,onReceipt:async r=>{receipts.push(r);await writeFile(out+'/provider-receipts.json',JSON.stringify(receipts,null,2));}});
const kits=await Promise.all(['quackster','mator'].map(async character=>({character,kit:JSON.parse(await readFile(source+'/'+character+'/kit.json','utf8'))})));
const cap=new VectorizationCapGuard(kits.reduce((n,k)=>n+Object.keys(k.kit.drawings).length,0));
for(const {character,kit} of kits){await mkdir(out+'/'+character,{recursive:true});for(const d of Object.values(kit.drawings) as any[]){
const file=source+'/'+character+'/'+d.file,bytes=await readFile(file),r=await vectorizeWithCache(bytes,file,generator,process.env,cap),svg=await readFile(vectorizeStagingDir(process.env)+'/'+r.entry.artifactRelPath),v=verifyGenuineVector(svg);
if(!v.pathElementCount||v.containsImageElement||v.containsEmbeddedRaster)throw Error('Native admission failed '+character+'/'+d.id);
const target=out+'/'+character+'/'+d.id+'.svg';try{await writeFile(target,svg,{flag:'wx'});}catch(e){if(e.code!=='EEXIST'||!(await readFile(target)).equals(svg))throw e;}
results.push({character,drawing:d.id,sourceHash:createHash('sha256').update(bytes).digest('hex'),svgHash:createHash('sha256').update(svg).digest('hex'),cacheHit:r.wasCacheHit,verification:v});
await writeFile(out+'/manifest.json',JSON.stringify({authorization:'Operator canonical animated cast migration 2026-09-10',providerCalls:cap.callsMade,results},null,2));console.log(character+'/'+d.id+' cached='+r.wasCacheHit);
}}
