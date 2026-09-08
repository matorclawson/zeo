// PROVES: One durable direct operator pilot per prepared cast attempt, with no automatic retry.
// PAID-FAILURE: Recursive output selection can mistake echoed input for a generated result.
// proven-at: output selector reused from retained Mator pilot v4; new dispatcher awaiting execution
import { createHash } from 'node:crypto';
import { mkdir, open, readFile } from 'node:fs/promises';
import { createRequire } from 'node:module';
import path from 'node:path';
import assert from 'node:assert/strict';

const hash = bytes => 'sha256:' + createHash('sha256').update(bytes).digest('hex');
function finalImage(body) {
  assert.equal(body.status, 'completed', 'Interaction not completed');
  const outputs = body.steps?.filter(step => step.type === 'model_output') ?? [];
  assert.ok(outputs.length > 0, 'No final model output');
  const images = outputs.at(-1).content?.filter(c => c.type === 'image') ?? [];
  assert.equal(images.length, 1, 'Expected exactly one final output image');
  const image = images[0];
  assert.ok(['image/png', 'image/jpeg', 'image/webp'].includes(image.mime_type), 'Unsupported returned MIME');
  assert.ok(typeof image.data === 'string' && image.data.length <= 48 * 1024 * 1024, 'Missing or oversized image data');
  const bytes = Buffer.from(image.data, 'base64');
  assert.equal(bytes.toString('base64'), image.data, 'Noncanonical base64');
  return { bytes, mime: image.mime_type };
}
async function durable(file, bytes) {
  const fd = await open(file, 'wx', 0o600);
  try { await fd.writeFile(bytes); await fd.sync(); } finally { await fd.close(); }
}
const json = value => JSON.stringify(value, null, 2) + '\n';
const [codeRoot, preparedRoot, id]=process.argv.slice(2);
assert(codeRoot&&preparedRoot&&['mator','profrod','quackster'].includes(id));
const root=path.join(preparedRoot,id),out=path.join(root,'attempt-01');
const plan=JSON.parse(await readFile(path.join(root,'plan.json'),'utf8'));
assert.equal(plan.id,id);assert.equal(plan.maxPosts,1);assert.equal(plan.provenance,'direct-operator-pilot');
assert.equal(hash(await readFile(path.join(codeRoot,plan.sourceSvg.file))),plan.sourceSvg.digest);
const prompt=await readFile(path.join(root,'prompt.txt'),'utf8');assert.equal(hash(prompt),plan.promptDigest);
const input=[{type:'text',text:prompt}];
for(const ref of plan.references) {assert(['canonical.png','edit-target.png','edit-mask.png'].includes(ref.file));const bytes=await readFile(path.join(root,ref.file));assert.equal(hash(bytes),ref.digest);input.push({type:'image',mime_type:'image/png',data:bytes.toString('base64')});}
assert.equal(plan.model,'gemini-3.1-flash-image');
assert.deepEqual(plan.response_format,{type:'image',mime_type:'image/jpeg',aspect_ratio:'1:1',image_size:'1K'});
const requestBytes=Buffer.from(JSON.stringify({model:plan.model,input,store:true,response_format:plan.response_format}));
process.loadEnvFile(path.join(codeRoot,'.env'));
const apiKey=process.env.GEMINI_API_KEY?.trim();assert(apiKey,'GEMINI_API_KEY unavailable; no dispatch');
await mkdir(out);await durable(path.join(out,'request.json'),requestBytes);
const endpoint='https://generativelanguage.googleapis.com/v1beta/interactions';
const started=new Date().toISOString();
await durable(path.join(out,'dispatch-started.json'),json({started,endpoint,requestDigest:hash(requestBytes),provenance:'direct-operator-pilot',qualification:'UNKNOWN',state:'DISPATCH_STARTED',maximumPosts:1}));
const directory=await open(out,'r');try{await directory.sync();}finally{await directory.close();}
console.log(JSON.stringify({id,started,state:'DISPATCH_STARTED'}));
let received=false;
try {
 const response=await fetch(endpoint,{method:'POST',redirect:'error',headers:{'Content-Type':'application/json','x-goog-api-key':apiKey},body:requestBytes,signal:AbortSignal.timeout(240000)});
 const chunks=[];let total=0;for await(const chunk of response.body){total+=chunk.length;assert(total<=48*1024*1024,'Response exceeds budget');chunks.push(Buffer.from(chunk));}
 const raw=Buffer.concat(chunks);await durable(path.join(out,'response.raw.json'),raw);received=true;
 const body=JSON.parse(raw.toString('utf8'));
 const receipt={started,finished:new Date().toISOString(),httpStatus:response.status,providerId:body.id??null,providerStatus:body.status??null,responseDigest:hash(raw),requestedModel:plan.model,observedModel:body.model??null,usage:body.usage??null,requestedResponseFormat:plan.response_format,provenance:'direct-operator-pilot',qualification:'UNKNOWN'};
 if(!response.ok){await durable(path.join(out,'outcome.json'),json({...receipt,state:'HTTP_ERROR_NO_RETRY'}));console.log(JSON.stringify({id,httpStatus:response.status,state:'HTTP_ERROR_NO_RETRY'}));process.exitCode=1;}
 else{const image=finalImage(body);const filename='provider-original.'+({'image/jpeg':'jpg','image/png':'png','image/webp':'webp'}[image.mime]);await durable(path.join(out,filename),image.bytes);await durable(path.join(out,'outcome.json'),json({...receipt,state:'RECEIVED_ORIGINAL_AWAITING_INSPECTION',artifact:{filename,digest:hash(image.bytes),mime:image.mime,bytes:image.bytes.length}}));console.log(JSON.stringify({id,filename,usage:receipt.usage,state:'RECEIVED_ORIGINAL_AWAITING_INSPECTION'}));}
} catch(error){await durable(path.join(out,'failure.json'),json({state:received?'RESPONSE_RETAINED_PROCESSING_REFUSED':'AMBIGUOUS_NO_RETRY',errorType:error?.name??'Error',detail:'Inspect retained evidence. Do not redispatch this attempt.'}));console.error(received?'Response retained; processing refused':'Ambiguous provider outcome; no retry');process.exitCode=1;}
