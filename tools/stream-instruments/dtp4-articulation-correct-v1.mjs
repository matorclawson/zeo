// PROVES: Operator articulation corrections produce a fresh candidate from hash-preserved source art.
// PAID-FAILURE: Pixel fitting hid the pelvis and variant paint order changed cuff ownership.
// proven-at: UNPROVEN until articulation QA and render review.
import{readFile,writeFile,mkdir,cp}from'node:fs/promises';import{createRequire}from'node:module';import{createHash}from'node:crypto';import assert from'node:assert/strict';import{sceneSVG}from'./dtp4-canonical-fit-player-v2.mjs';
const[code,source,root]=process.argv.slice(2),sharp=createRequire(code+'/package.json')('sharp'),hash=b=>createHash('sha256').update(b).digest('hex');await mkdir(root);const corrections=[];
for(const id of ['profrod','mator','quackster']){
 await mkdir(root+'/'+id);await cp(source+'/'+id+'/parts',root+'/'+id+'/parts',{recursive:true});for(const f of ['reference.png','source-atlas.png'])await cp(source+'/'+id+'/'+f,root+'/'+id+'/'+f);
 const k=JSON.parse(await readFile(source+'/'+id+'/kit.json','utf8')),p=Object.fromEntries(k.parts.map(p=>[p.id,p])),ds=k.drawings;delete k.proportionGuide;k.status='articulation-correction-operator-review';
 if(id==='profrod'){
  // Import the two editable neck paths from the canonical original, preserving the native art.
  const native=await readFile(code+'/packages/assets/src/assets/profrod/default.svg','utf8');const paths=[...native.matchAll(/<path[^>]+\/>/g)].map(x=>x[0]).filter(x=>x.includes('M 900.016 865.283')||x.includes('M 929.984 922.199'));assert.equal(paths.length,2);
  const svg='<svg xmlns="http://www.w3.org/2000/svg" width="270" height="145" viewBox="888 850 270 145">'+paths.join('')+'</svg>';await writeFile(root+'/'+id+'/parts/neck.svg',svg,{flag:'wx'});const png=await sharp(Buffer.from(svg)).png().toBuffer();await writeFile(root+'/'+id+'/parts/neck.png',png,{flag:'wx'});const raw=await sharp(png).ensureAlpha().raw().toBuffer();let solidPixels=0;for(let i=3;i<raw.length;i+=4)if(raw[i]>127)solidPixels++;
  ds.neck={id:'neck',file:'parts/neck.png',slot:16,width:270,height:145,sha256:hash(png),solidPixels,pivot:[.5,.9],axis:[.5,.15],scale:.38,pivotPixels:[135,130.5],imageAngle:0,source:'Canonical default.svg paths M 900.016 and M 929.984'};
  k.parts.splice(1,0,{id:'neck',drawing:'neck',parent:'torso',socket:'neck',angle:0,order:29,sockets:{head:[.5,.28]},variants:{}});p.head.parent='neck';p.head.socket='head';
  p.torso.sockets.waist=[.52,1.015];p.pelvis.order=23;p.pelvis.sockets.hipR=[.26,.64];p.pelvis.sockets.hipL=[.79,.64];
  for(const side of ['r','l']){const other=side==='r'?'l':'r',s=p['sleeve-'+side];s.drawing='sleeve-'+other+'-straight';s.variants={straight:s.drawing,bent:'sleeve-'+other+'-bent'};s.angle=side==='r'?7:-6;p['hand-'+side].angle=side==='r'?-5:4;p['hand-'+side].order=19;}
  // Keep actor-side sleeve lengths while reversing artwork handedness.
  for(const kind of ['straight','bent']){const r=ds['sleeve-r-'+kind],l=ds['sleeve-l-'+kind],rh=r.height*r.scale,lh=l.height*l.scale;r.scale=lh/r.height;l.scale=rh/l.height;}
  for(const d of Object.values(ds))if(d.id.startsWith('sleeve-'))d.axis=d.axis.map((v,i)=>d.pivot[i]+(v-d.pivot[i])*1.10);
  corrections.push({id,neck:'Two native canonical SVG paths, separate neck node',sleeves:'Swapped complete source assignments and variants',waist:'Hip sockets below waist, pelvis over leg tops',wrists:'10 percent more reach, stable behind-cuff hand order'});
 }
 if(id==='quackster'){
  for(const side of ['r','l'])p['hand-'+side].order=19;
  for(const d of Object.values(ds)){
   delete d.paintOrder;
   if(d.id.startsWith('sleeve-'))d.axis=d.axis.map((v,i)=>d.pivot[i]+(v-d.pivot[i])*1.075);
   if(d.id.startsWith('hand-')&&!d.id.endsWith('open')){const right=d.id.startsWith('hand-r');d.pivot=[right?.88:.12,.62];}
  }
  corrections.push({id,layering:'All hand variants behind sleeve at order19',wrists:'Register all variants at cuff tabs, extend sleeve reach 7.5 percent'});
 }
 if(id==='mator'){
  for(const d of Object.values(ds)){if(d.id.startsWith('fore-'))d.scale*=.80;if(d.id.startsWith('hand-'))d.scale*=1.45;}
  // Both boots face the same three-quarter direction as the canonical stance.
  p['boot-l'].drawing='boot-r';
  corrections.push({id,forearmsScale:.80,handsScale:1.45,feet:'Viewer-right boot now shares forward-facing right-toe artwork'});
 }
 for(const d of Object.values(ds))d.pivotPixels=[d.width*d.pivot[0],d.height*d.pivot[1]];
 k.jointConstruction=k.parts.filter(p=>p.parent).map(p=>({child:p.id,parent:p.parent,socket:p.socket,construction:'concealed-artwork-overlap',visibleConnector:false}));
 await writeFile(root+'/'+id+'/kit.json',JSON.stringify(k,null,2)+'\n',{flag:'wx'});
 const tiles=[];for(const d of Object.values(ds))tiles.push({input:await sharp(root+'/'+id+'/'+d.file).resize(250,250,{fit:'inside'}).png().toBuffer(),left:(d.slot%4)*280+15,top:Math.floor(d.slot/4)*280+15});await sharp({create:{width:1120,height:Math.ceil(Object.keys(ds).length/4)*280,channels:4,background:'#00000000'}}).composite(tiles).png().toFile(root+'/'+id+'/atlas.png');
 k.assets={};for(const d of Object.values(ds))k.assets[d.id]='data:image/png;base64,'+(await readFile(root+'/'+id+'/'+d.file)).toString('base64');await sharp(Buffer.from(sceneSVG(k))).resize(550,520).png().toFile(root+'/'+id+'/preview.png');
}
await cp(source+'/reference-views.json',root+'/reference-views.json');await cp(new URL('./dtp4-canonical-fit-player-v2.mjs',import.meta.url),root+'/player.mjs');await writeFile(root+'/corrections.json',JSON.stringify({created:new Date().toISOString(),source,corrections,limits:'Prior fit scores are historical and do not grade this revision.'},null,2)+'\n',{flag:'wx'});
console.log(root);
