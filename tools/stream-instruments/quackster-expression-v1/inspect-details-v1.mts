// PROVES: Head/collar and foot/hem edge changes are visible at production resolution.
// PAID-FAILURE: Whole-character previews hid small joint-outline defects.
// proven-at: pending
import{readFile,writeFile,mkdir}from'node:fs/promises';import{createRequire}from'node:module';
const[product,root]=process.argv.slice(2),sharp=createRequire(product+'/package.json')('sharp');await mkdir(root+'/detail-v1');
for(const f of[0,62,96]){const file=root+'/inspect-v2/frame-'+f+'.png';await sharp(file).extract({left:340,top:280,width:340,height:230}).resize(1020,690).png().toFile(root+'/detail-v1/neck-'+f+'.png');}
const roots=['/Users/rodbot/Documents/SA_Media/rigging/quackster-loose-sleeves-20260911-v1/quackster-v2',root+'/quackster-v2'];const raw=await Promise.all(roots.map(async r=>sharp(await readFile(r+'/smooth-0.svg')).resize(1024,1024).ensureAlpha().raw().toBuffer()));const marks=Buffer.alloc(1024*1024*4),points=[];for(let i=0;i<1024*1024;i++){let d=0;for(let c=0;c<4;c++)d=Math.max(d,Math.abs(raw[0][4*i+c]-raw[1][4*i+c]));if(d>32){marks.set([255,0,0,255],i*4);points.push([i%1024,Math.floor(i/1024),d]);}}
await sharp(marks,{raw:{width:1024,height:1024,channels:4}}).flatten({background:'#fff'}).png().toFile(root+'/detail-v1/rest-difference.png');await writeFile(root+'/detail-v1/rest-differences.json',JSON.stringify({count:points.length,bounds:points.length?[Math.min(...points.map(p=>p[0])),Math.min(...points.map(p=>p[1])),Math.max(...points.map(p=>p[0])),Math.max(...points.map(p=>p[1]))]:null,points},null,2),{flag:'wx'});console.log({significantRestPixels:points.length});
