// PROVES: Three local weight parameters are fitted jointly across both sleeves and poses; no other rig parameter is optimized.
// PAID-FAILURE: A disconnected torso hit polluted the source sleeve probe and hid local triangle inversions.
// proven-at: rodriveracom/ducktyper@fbc2086f55cc7efe76b067ad34861c4a75099f07
import {readFile,writeFile,mkdir,copyFile} from 'node:fs/promises';
import {state} from './player-v7.mjs';
const [input,out]=process.argv.slice(2);if(!out)throw Error('Usage: fit-v2.mjs INPUT NEW_OUTPUT');
const kit=JSON.parse(await readFile(input+'/kit.json')),rows=[],times=[0,.75,1.5,2,2.75,4.25,5.5,6.5];
const area=([a,b,c])=>(b[0]-a[0])*(c[1]-a[1])-(b[1]-a[1])*(c[0]-a[0]);
function assign(F,J,K){for(const s of Object.values(kit.shoulderStudy.shoulders)){s.vertices[5].armWeight=F;s.vertices[9].armWeight=J;s.vertices[10].armWeight=K;}}
for(let fi=12;fi<=20;fi++)for(let ji=8;ji<=18;ji++)for(let ki=4;ki<=12;ki++){
 const F=fi/20,J=ji/20,K=ki/20;assign(F,J,K);let min=Infinity,max=0,cost=0,count=0;
 for(const variant of ['cap','combined'])for(const t of times)for(const m of Object.values(state(kit,t,'paper',variant).meshes))for(const tri of m.triangles){const ratio=area(tri.map(i=>m.positions[i]))/area(tri.map(i=>m.vertices[i].p));min=Math.min(min,ratio);max=Math.max(max,ratio);cost+=ratio>0?Math.log(ratio)**2:100;count++;}
 rows.push({F,J,K,minAreaRatio:min,maxAreaRatio:max,meanLogAreaPenalty:cost/count});
}
const feasible=rows.filter(r=>r.minAreaRatio>=.1).sort((a,b)=>a.meanLogAreaPenalty-b.meanLogAreaPenalty);
if(!feasible.length)throw Error('No feasible local fit; do not export');
const selected=feasible[0];assign(selected.F,selected.J,selected.K);
kit.shoulderStudy.fit={parameters:['armpitWeight','upperInteriorWeight','lowerInteriorWeight'],sharedAcross:'both sides, relaxed and present, cap-only and combined',selected,fitTimes:times,objective:'Reject inversion and area ratio below 0.1, then minimize squared log area change. This is mechanical feasibility, not visual acceptance.',drawingTarget:'Canonical outer shoulder landmarks; assembled pose images are excluded as targets',bounds:{F:[.6,1],J:[.4,.9],K:[.2,.6],step:.05},evaluated:rows.length,feasible:feasible.length};
await mkdir(out);for(const name of ['reference.png','canonical-shoulder-paint.png'])await copyFile(input+'/'+name,out+'/'+name);
await writeFile(out+'/kit.json',JSON.stringify(kit,null,2)+'\n',{flag:'wx'});await writeFile(out+'/fit-search-v1.json',JSON.stringify({selected,feasible:feasible.length,rows},null,2)+'\n',{flag:'wx'});console.log(JSON.stringify(kit.shoulderStudy.fit));
