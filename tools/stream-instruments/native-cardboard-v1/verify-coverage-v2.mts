// PROVES: Approved ink commands survive materialization and alpha coverage improves over the rejected depth study.
// PAID-FAILURE: Preserved front commands alone did not detect missing cardboard at moving shoulder and hip edges.
// proven-at: rodriveracom/ducktyper@99c2ad48c598c698b031f744e37d0033bf724e5b
import{readFile,writeFile}from'node:fs/promises';import{createRequire}from'node:module';import{pathToFileURL}from'node:url';import assert from'node:assert/strict';
const[product,prior,old,source,out]=process.argv.slice(2),sharp=createRequire(product+'/package.json')('sharp');
const{createNativeVectorPlayback}=await import(pathToFileURL(product+'/packages/rigging/src/native-vector.ts').href);
const load=async p=>JSON.parse(await readFile(p,'utf8'));const fresh=await load(source+'/profrod-smooth-scene.json'),rejected=await load(old+'/cardboard-smooth-scene.json');const report={checks:[],coverage:[],qualification:'UNKNOWN'};
for(const timing of ['smooth','paper']){const approved=await load(prior+'/'+timing+'-scene.json'),next=await load(source+'/profrod-'+timing+'-scene.json');assert.deepEqual(next.assets.slice(0,26),approved.assets);for(let i=0;i<192;i++)assert.deepEqual(next.frames[i].children.at(-1).children[0].children[0].children,approved.frames[i].children.slice(11));report.checks.push(timing+': all 192 approved ink command trees and 26 native assets preserved; legacy backing layers replaced');}
async function pixels(scene,frame){const input={...scene,width:512,height:512,durationInFrames:1,frames:[frame]};const player=await createNativeVectorPlayback(input);return sharp(Buffer.from(player.sample(0).svg)).ensureAlpha().raw().toBuffer();}
const n=(children)=>({tag:'g',attrs:{},children});
for(const f of [0,45,69,101,110,138,191]){
 const defs=structuredClone(fresh.frames[f].children[0]),sheet=structuredClone(fresh.frames[f].children.at(-1).children[0]);
 const base=await pixels(fresh,n([defs,...structuredClone(sheet.children)]));
 const current=await pixels(fresh,n([structuredClone(defs),sheet]));
 const prev=await pixels(rejected,n([structuredClone(rejected.frames[f].children[0]),...structuredClone(rejected.frames[f].children[4].children)]));
 for(const [region,y0,y1]of [['whole',0,1254],['shoulder',470,815],['hip',800,970]]){
  let probes=0,missingNew=0,missingOld=0;const marked=Buffer.alloc(512*512*4);
  for(let y=Math.max(1,Math.ceil(y0*512/1254));y<Math.min(511,y1*512/1254);y++)for(let x=1;x<511;x++){
   const p=y*512+x,a=base[p*4+3];if(a>15||![p-1,p+1,p-512,p+512].some(q=>base[q*4+3]>240))continue;
   probes++;const badNew=current[p*4+3]<128,badOld=prev[p*4+3]<128;missingNew+=Number(badNew);missingOld+=Number(badOld);
   if(region==='whole'){marked[p*4]=badNew?255:20;marked[p*4+1]=badNew?20:180;marked[p*4+3]=255;}
  }
  assert(probes>10,'insufficient boundary probes');assert.equal(missingNew,0,'new rim misses a visible silhouette boundary');report.coverage.push({frame:f,region,probes,missingNew,missingOld});
  if(region==='whole')await sharp(marked,{raw:{width:512,height:512,channels:4}}).png().toFile(source+'/coverage-'+f+'.png');
 }
 console.log('coverage frame '+f);
}
assert(report.coverage.some(c=>c.missingOld>0),'old material must demonstrate the reported coverage failure');
report.checks.push('All independently selected boundary probes covered; rejected material fails the same probe set');await writeFile(out,JSON.stringify(report,null,2)+'\n',{flag:'wx'});console.log(JSON.stringify(report.coverage));
