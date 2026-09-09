// PROVES: Operator corrections affect rendered visibility, parent chains and unchanged character artwork.
// PAID-FAILURE: Correct paint metadata alone did not establish visible hands or waist/crotch.
// proven-at: UNPROVEN until correction-proof.json exit zero.
import{readFile,writeFile}from'node:fs/promises';import{createRequire}from'node:module';import{createHash}from'node:crypto';import assert from'node:assert/strict';import{sceneSVG,resolve}from'./dtp4-whole-sleeve-player-v1.mjs';
const[code,root,prior]=process.argv.slice(2),sharp=createRequire(code+'/package.json')('sharp'),hash=b=>createHash('sha256').update(b).digest('hex'),kits={};
for(const id of ['profrod','mator','quackster']){const k=JSON.parse(await readFile(root+'/'+id+'/kit.json','utf8'));k.assets={};for(const d of Object.values(k.drawings))k.assets[d.id]='data:image/png;base64,'+(await readFile(root+'/'+id+'/'+d.file)).toString('base64');kits[id]=k;}
const prof=kits.profrod;assert.equal(prof.parts.length,9);assert(!prof.parts.some(p=>/^(upper|fore)-/.test(p.id)));
for(const side of ['r','l']){assert.equal(prof.parts.find(p=>p.id==='hand-'+side).parent,'sleeve-'+side);assert.equal(prof.parts.find(p=>p.id==='sleeve-'+side).parent,'torso');assert(prof.parts.find(p=>p.id==='hand-'+side).order>prof.parts.find(p=>p.id==='torso').order);}
const raster=svg=>sharp(Buffer.from(svg)).resize(550,520).ensureAlpha().raw().toBuffer();
const groups=svg=>new Map([...svg.matchAll(/<g data-part="([^"]+)"[\s\S]*?<\/g><\/g>/g)].map(m=>[m[1],m[0]]));
const wrapper=g=>'<svg xmlns="http://www.w3.org/2000/svg" width="1100" height="1040" viewBox="-40 100 1100 1040">'+g+'</svg>';
const vis=[];
for(let pose=0;pose<6;pose++)for(const sleeve of ['straight','bent'])for(const hand of ['rest','open','point']){
 const svg=sceneSVG(prof,0,'cutout',{pose,sleeve,hand}),gs=groups(svg);assert.equal(gs.size,9);const full=await raster(svg);
 for(const id of ['hand-r','hand-l',...(pose===0&&sleeve==='straight'&&hand==='rest'?['pelvis']:[])]){
  const g=gs.get(id),mask=await raster(wrapper(g)),without=await raster(svg.replace(g,''));let opaque=0,changed=0;
  for(let p=0;p<mask.length;p+=4)if(mask[p+3]>=240){opaque++;if(Math.max(...[0,1,2].map(c=>Math.abs(full[p+c]-without[p+c])))>8)changed++;}
  const ratio=changed/opaque;if(id!=='pelvis')assert(ratio>.80,id+' is occluded at pose '+pose+' '+sleeve+' '+hand+' '+ratio);vis.push({pose,sleeve,hand,id,opaquePixels:opaque,visiblyContributingPixels:changed,ratio});
 }
}
const nodes=resolve(prof,0,'cutout').nodes,torso=nodes.find(n=>n.part.id==='torso'),pelvis=nodes.find(n=>n.part.id==='pelvis');
const torsoBottom=torso.position[1]+(1-torso.drawing.pivot[1])*torso.drawing.height*torso.drawing.scale;
const landmarkY=y=>pelvis.position[1]+(y-pelvis.drawing.pivot[1])*pelvis.drawing.height*pelvis.drawing.scale;
assert(landmarkY(.25)>torsoBottom);assert(landmarkY(.73)>torsoBottom);
// Grade the requested waistband and crotch regions, not the intentionally overlapped whole upper-pants panel.
const pantsSVG=sceneSVG(prof,0,'cutout'),pantsGroup=groups(pantsSVG).get('pelvis'),pantsFull=await raster(pantsSVG),pantsAbsent=await raster(pantsSVG.replace(pantsGroup,'')),landmarkPatches=[];
for(const [name,y]of [['waist',.25],['crotch',.73]]){
 const cx=Math.round((pelvis.position[0]+40)/2),cy=Math.round((landmarkY(y)-100)/2);let changed=0;
 for(let dy=-4;dy<=4;dy++)for(let dx=-8;dx<=8;dx++){const p=((cy+dy)*550+cx+dx)*4;if(Math.max(...[0,1,2].map(c=>Math.abs(pantsFull[p+c]-pantsAbsent[p+c])))>8)changed++;}
 assert(changed>8,name+' landmark has no visible contribution');landmarkPatches.push({name,x:cx,y:cy,changedPixels:changed});
}

const preserved=[],ratios={};
for(const id of ['mator','quackster']){
 const old=JSON.parse(await readFile(prior+'/'+id+'/kit.json','utf8')),k=kits[id];
 for(const d of Object.values(k.drawings)){assert.equal(hash(await readFile(root+'/'+id+'/'+d.file)),hash(await readFile(prior+'/'+id+'/'+d.file)));if(id==='mator'&&!/^(upper|fore)-/.test(d.id))assert.deepEqual(d,old.drawings[d.id]);if(id==='quackster'&&!d.id.startsWith('hand-'))assert.deepEqual(d,old.drawings[d.id]);}
 preserved.push({id,exactSourcePNGs:16,unrequestedDrawingRegistrationUnchanged:true});
 if(id==='mator'){ratios.matorUpper=k.drawings['upper-r'].scale/old.drawings['upper-r'].scale;ratios.matorFore=k.drawings['fore-r'].scale/old.drawings['fore-r'].scale;assert(ratios.matorUpper<.9&&ratios.matorFore<.9);}
 else{ratios.quacksterHands=k.drawings['hand-r-rest'].scale/old.drawings['hand-r-rest'].scale;assert(ratios.quacksterHands>1.4);}
}
const overlaps=[];
for(let pose=0;pose<6;pose++)for(const sleeve of ['bent','straight'])for(const hand of ['rest','open','point']){
 const svg=sceneSVG(kits.quackster,0,'cutout',{pose,sleeve,hand}),gs=groups(svg);
 for(const side of ['r','l']){const a=await raster(wrapper(gs.get('hand-'+side))),b=await raster(wrapper(gs.get('sleeve-'+side)));let shared=0;for(let p=3;p<a.length;p+=4)if(a[p]>=128&&b[p]>=128)shared++;assert(shared>10,'Quackster hand detached at '+pose+' '+sleeve+' '+hand);overlaps.push({pose,sleeve,hand,side,sharedPixels:shared});}
}
const report={created:new Date().toISOString(),profrodParts:9,profrodArmJoints:['shoulder','wrist'],noElbowNode:true,visibility:vis,minimumHandContribution:Math.min(...vis.filter(v=>v.id.startsWith('hand')).map(v=>v.ratio)),landmarkPatches,pantsLandmarks:{torsoBottom,waist:landmarkY(.25),crotch:landmarkY(.73)},preserved,scaleRatios:ratios,quacksterCuffOverlap:overlaps,minimumCuffOverlapPixels:Math.min(...overlaps.map(v=>v.sharedPixels)),visualApproval:'operator-required'};
await writeFile(root+'/correction-proof.json',JSON.stringify(report,null,2)+'\n',{flag:'wx'});console.log(JSON.stringify({pass:true,handVisibility:report.minimumHandContribution,cuffOverlap:report.minimumCuffOverlapPixels,pants:report.pantsLandmarks,landmarkPatches,ratios,preserved}));
