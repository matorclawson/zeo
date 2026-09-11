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
const cap=new VectorizationCapGuard(1),file=source,bytes=await readFile(file),r=await vectorizeWithCache(bytes,file,generator,process.env,cap),svg=await readFile(vectorizeStagingDir(process.env)+'/'+r.entry.artifactRelPath),verification=verifyGenuineVector(svg);
if(!verification.pathElementCount||verification.containsImageElement||verification.containsEmbeddedRaster)throw Error('Native admission failed');
await writeFile(out+'/quackster-master.svg',svg,{flag:'wx'});
await writeFile(out+'/manifest.json',JSON.stringify({source,sourceHash:createHash('sha256').update(bytes).digest('hex'),svgHash:createHash('sha256').update(svg).digest('hex'),verification,providerCalls:cap.callsMade},null,2),{flag:'wx'});
console.log('vectorized Quackster master '+verification.pathElementCount+' paths');
