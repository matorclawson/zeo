// Re-register Prof Rod's expression heads on the APPROVED head (scene digest 63366545, head.svg bf8f5980).
// Construction: approved head verbatim + the expression's face features (registered, palette-snapped) shown only
// through a mask = approved skin paths inset by INSET units. Hair, outline, ears, chin, neck stay approved.
import fs from 'node:fs';
import * as L from '/Volumes/AIPEMedia1/code/zeroemployeeorg/SA_Media/rigging/profrod-native-kit-20260926-v1/tools/lib.mjs';
const W=process.argv[2], OUT=process.argv[3]; fs.mkdirSync(OUT+'/heads',{recursive:true});
const S='/Volumes/AIPEMedia1/code/zeroemployeeorg/SA_Media', X=S+'/tmp/expression-set/20260926150005/vectorized/';
const R=S+'/rigging/native-cardboard-layers-20260910-v1/review-v1/';
const APP=R+'parts/head.svg', INSET=12, SKIN=[14,19,22,26];
const fit=JSON.parse(fs.readFileSync(W+'/fit.json','utf8'));
const node=(tag,attrs={},children=[])=>({tag,attrs,children});
const pathsOf=(file)=>[...fs.readFileSync(file,'utf8').matchAll(/<path\s([^>]*?)\/?>/g)].map(m=>{const a={};for(const am of m[1].matchAll(/([a-zA-Z0-9-]+)="([^"]*)"/g))a[am[1]]=am[2];return a;});
const pal=[[60,31,8],[0,0,0],[250,181,109],[254,254,254],[230,156,100],[80,43,12],[216,46,37]];
const snap=(fill)=>{const m=/rgb\((\d+),(\d+),(\d+)\)/.exec(fill);const c=[+m[1],+m[2],+m[3]];let bi=-1,bd=1e9;pal.forEach((q,i)=>{const d=Math.hypot(c[0]-q[0],c[1]-q[1],c[2]-q[2]);if(d<bd){bd=d;bi=i}});return bd<20?`rgb(${pal[bi].join(',')})`:`rgb(${c.join(',')})`;};
const P=(a,fill)=>node('path',{d:a.d.replace(/\s+/g,' ').trim(),fill:fill??a.fill});
const app=pathsOf(APP);
const scene=JSON.parse(fs.readFileSync(R+'profrod-paper-scene.json','utf8'));
const hi=scene.assets.findIndex(a=>a.id.startsWith('asset-dea0')); const headAsset=scene.assets[hi];
if(headAsset.digest!=='sha256:63366545d36c7fb5d994008a358ff848df9b303a9a0ea8492605b37e183d56ba') throw new Error('head digest');
const wrap=headAsset.tree.attrs.transform;
const headTree=(e)=>{const f=fit[e]; const xp=pathsOf(X+e+'.svg'); const id=`pr-face-${e}`;
  const mask=node('mask',{id,maskUnits:'userSpaceOnUse',x:'0',y:'0',width:'2048',height:'1804'},[...SKIN.map(i=>P(app[i],'#ffffff')),...SKIN.map(i=>node('path',{d:app[i].d.replace(/\s+/g,' ').trim(),fill:'none',stroke:'#000000','stroke-width':String(2*INSET),'stroke-linejoin':'round'}))]);
  return node('g',{transform:wrap},[node('defs',{},[mask]),...app.map(a=>P(a)),node('g',{mask:`url(#${id})`},[node('g',{transform:`matrix(${f.s} 0 0 ${f.s} ${f.tx} ${f.ty})`},xp.map(a=>P(a,snap(a.fill))))])]);};
const variants=['canonical','blink',...Object.keys(fit)];
const renders={}; const report={approvedHead:{sceneDigest:headAsset.digest,svg:'bf8f59806036ddad9a9a1a3d8400a708fd1bcf3dc5b134798a4947b0e2afedab'},inset:INSET,fit,heads:{}};
for(const v of variants){
  const sc=structuredClone(scene); let frame=0;
  if(v==='blink') frame=34; else if(v!=='canonical'){const t=headTree(v); sc.assets[hi]={...headAsset,digest:await L.nv.nativeVectorDigest(t),tree:t}; report.heads[v]={digest:sc.assets[hi].digest};
    fs.writeFileSync(`${OUT}/heads/head-${v}.native.json`,JSON.stringify(sc.assets[hi]));}
  const svg=await L.sceneSvg(sc,frame); const png=await L.renderSvg(svg,1024); fs.writeFileSync(`${OUT}/heads/figure-${v}.png`,png); renders[v]=png;
}
// sheet: head + shoulders crop (canonical space) and a small full figure
const items=[];
for(const v of variants){const c=await L.crop(renders[v],[385,340,460,460],1024/1254,500); items.push({png:c,label:v==='canonical'?'canonical (approved head)':v==='blink'?'blink (approved overlay)':v});}
const png=await L.sheet(items,{cols:5,cell:250,title:'Prof Rod — 10 heads on the APPROVED head (63366545), final (cardboard)',subtitle:'Each is the approved head verbatim; only the eyes, brows, glasses and mouth inside the face come from the expression drawing (registered by fit, palette snapped). Hair, outline, ears, chin and neck are the approved pixels. Rendered through the engine native-vector player, approved paper scene, rest frame.',bg:'#f7f3ea'});
fs.writeFileSync(OUT+'/expression-heads-approved.png',png);
// full-figure strip
const full=[];for(const v of variants){full.push({png:await L.sharp(renders[v]).resize({width:250}).png().toBuffer(),label:v});}
fs.writeFileSync(OUT+'/expression-figures-approved.png',await L.sheet(full,{cols:5,cell:250,title:'Same 10 heads on the approved figure (rest frame)',subtitle:'Approved paper scene; only the head asset differs.',bg:'#f7f3ea'}));
fs.writeFileSync(OUT+'/report.json',JSON.stringify(report,null,1));
await L.closeBrowser(); console.log('ok');
