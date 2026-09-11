// PROVES: Migration retains the latest glove ordering, wrist offsets and rebalanced Mator extremities.
// PAID-FAILURE: The first migration selected canonical-fit-v10, superseded by articulation-corrections-v3.
// proven-at: rodriveracom/ducktyper@fb4b2b0016d899b5d609c1a5ed6c6414d063d997
import{readFile,writeFile}from'node:fs/promises';import{pathToFileURL}from'node:url';import assert from'node:assert/strict';
const[product,root]=process.argv.slice(2),{createNativeCharacterPlayer}=await import(pathToFileURL(product+'/packages/rigging/src/native-character.ts').href),checks=[];
const kit=JSON.parse(await readFile(root+'/candidate-v3/quackster/character.json','utf8')),p=await createNativeCharacterPlayer(kit);
for(const time of[2.85,4.60,6.19])for(const timing of['smooth','paper']){const frame=p.sample({view:'canonical',action:'gesture-demo',time,timing,equipment:['staff']});for(const side of['r','l']){const hand=frame.parts.find(p=>p.id==='hand-'+side),sleeve=frame.parts.find(p=>p.id==='sleeve-'+side);assert(hand.order<sleeve.order);checks.push({time,timing,side,handOrder:hand.order,sleeveOrder:sleeve.order});}}
const before=JSON.parse(await readFile(root+'/candidate-v2/mator/character.json','utf8')),after=JSON.parse(await readFile(root+'/candidate-v3/mator/character.json','utf8'));
for(const d of after.drawings.filter(d=>d.id.startsWith('hand-')||d.id.startsWith('fore-'))){const old=before.drawings.find(p=>p.id===d.id),scale=Math.hypot(d.transform[0],d.transform[1]),oldScale=Math.hypot(old.transform[0],old.transform[1]);assert(d.id.startsWith('hand-')?scale>oldScale:scale<oldScale);checks.push({drawing:d.id,scale,oldScale});}
assert.equal(after.views[0].parts.find(p=>p.id==='boot-l').drawing,'boot-r');checks.push({leftBootUsesCorrectedDrawing:true});await writeFile(root+'/latest-corrections-v1.json',JSON.stringify({checks,passed:checks.length,source:'articulation-corrections-v3'},null,2),{flag:'wx'});console.log('latest corrections checks '+checks.length);
