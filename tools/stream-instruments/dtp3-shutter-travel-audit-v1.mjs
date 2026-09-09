// PROVES: Reduced mechanical travel preserves speech timing, closed art and more visible metal at maximum opening.
// PAID-FAILURE: Operator saw a missing jaw when the old shutter exposed almost the whole grille.
// proven-at: rodriveracom/ducktyper@85631309e04b3153f971aaefb77149a5d17ebe43
import {readFile,writeFile} from 'node:fs/promises';
import {createRequire} from 'node:module';
import assert from 'node:assert/strict';
const [code,media,out]=process.argv.slice(2),sharp=createRequire(code+'/package.json')('sharp');
const json=async p=>JSON.parse(await readFile(media+'/'+p,'utf8'));
const old=await json('mechanical-shutter-prepared-v1/mator/receipt.json'),next=await json('mechanical-shutter-prepared-v2/mator/receipt.json');
assert.equal(next.baseDigest,old.baseDigest);
assert.equal(next.variants[0].files[0].digest,old.variants[0].files[0].digest);
assert.deepEqual(next.variants[0].files.map(f=>f.shutterTranslation[1]),[0,12,24,0]);
assert.deepEqual(await json('mechanical-shutter-speech-v2/mator-100/moment.json'),await json('mechanical-shutter-speech-v1/mator-100/moment.json'));
const priorSpeech=await json('mechanical-shutter-speech-v1/mator-100/report.json'),speech=await json('mechanical-shutter-speech-v2/mator-100/report.json');
assert.equal(speech.audioDigest,priorSpeech.audioDigest);assert.equal(speech.frames,priorSpeech.frames);
async function metal(version,cell){const p=await sharp(media+'/mechanical-shutter-prepared-v'+version+'/mator/mouth-100-'+cell+'.png').ensureAlpha().raw().toBuffer();let n=0;for(let i=0;i<p.length;i+=4)if(p[i]===244&&p[i+1]===232&&p[i+2]===192&&p[i+3]===255)n++;return n;}
const closed=await metal(2,0),priorOpen=await metal(1,2),limitedOpen=await metal(2,2);
assert(limitedOpen>priorOpen);assert(limitedOpen>closed/2);
const result={travelPixels:[0,12,24,0],previousTravelPixels:[0,28,62,0],momentByteStructureEqual:true,audioDigest:speech.audioDigest,frames:speech.frames,baseAndClosedCelEqual:true,opaqueCreamPixels:{closed,priorOpen,limitedOpen,limitedOpenFractionOfClosed:limitedOpen/closed},qualification:'Counts measure exact cream fill only, not jaw geometry or aesthetic acceptance. Operator verdict pending.'};
await writeFile(out,JSON.stringify(result,null,2)+'\n',{flag:'wx'});console.log(JSON.stringify(result));
