// PROVES: Actual authored part PNGs assemble through the shared socket resolver.
// PAID-FAILURE: A sprite atlas alone cannot establish assembled joint quality.
// proven-at: UNPROVEN until rendered still inspection.
import{readFile,writeFile,mkdir}from'node:fs/promises';import{createRequire}from'node:module';import{sceneSVG}from'./dtp4-canonical-fit-player-v1.mjs';
const[code,root]=process.argv.slice(2),sharp=createRequire(code+'/package.json')('sharp');
for(const id of ['profrod','mator','quackster']){
 const kit=JSON.parse(await readFile(root+'/'+id+'/kit.json','utf8'));kit.assets={};for(const d of Object.values(kit.drawings))kit.assets[d.id]='data:image/png;base64,'+(await readFile(root+'/'+id+'/'+d.file)).toString('base64');
 await mkdir(root+'/'+id+'/poses');
 for(let pose=0;pose<6;pose++){const svg=sceneSVG(kit,0,'cutout',{pose});await writeFile(root+'/'+id+'/poses/'+pose+'.svg',svg,{flag:'wx'});await sharp(Buffer.from(svg)).resize(550,520).png().toFile(root+'/'+id+'/poses/'+pose+'.png');}
 console.log(id,'six assembled poses');
}
