// PROVES: Mator receives a broad three-quarter chassis and solid hip inserts, not duplicate lower legs.
// PAID-FAILURE: Global silhouette loss underweighted disconnected hip geometry and an exposed neck hole.
// proven-at: UNPROVEN until fitting and joint evidence.
import{readFile,writeFile}from'node:fs/promises';import{createRequire}from'node:module';import{createHash}from'node:crypto';import assert from'node:assert/strict';
const[code,root,source]=process.argv.slice(2),sharp=createRequire(code+'/package.json')('sharp'),hash=b=>createHash('sha256').update(b).digest('hex');
const bytes=await readFile(source),{data,info}=await sharp(bytes).ensureAlpha().raw().toBuffer({resolveWithObject:true}),W=info.width,H=info.height;
await writeFile(root+'/mator/repair-source.png',bytes,{flag:'wx'});
for(let p=0;p<data.length;p+=4){const r=data[p],g=data[p+1],b=data[p+2];if(Math.min(r,b)-g>20&&r>140&&b>140){const a=Math.max(0,Math.min(1,g/240));if(a<.06)data.fill(0,p,p+4);else{for(let j=0;j<3;j++)data[p+j]=Math.max(0,Math.min(255,Math.round((data[p+j]-(1-a)*(j===1?0:255))/a)));data[p+3]=Math.round(a*255);}}}
// Connected-component ownership follows the established authored atlas importer.
const seen=new Uint8Array(W*H),components=[];
for(let start=0;start<W*H;start++){if(seen[start]||data[start*4+3]<240)continue;const q=[start];seen[start]=1;let l=W,t=H,r=0,b=0;for(let j=0;j<q.length;j++){const at=q[j],x=at%W,y=Math.floor(at/W);l=Math.min(l,x);r=Math.max(r,x);t=Math.min(t,y);b=Math.max(b,y);for(const n of[x>0?at-1:-1,x<W-1?at+1:-1,y>0?at-W:-1,y<H-1?at+W:-1])if(n>=0&&!seen[n]&&data[n*4+3]>=240){seen[n]=1;q.push(n);}}if(q.length>1000)components.push({l,t,r,b,pixels:q.length});}
assert.equal(components.length,3);components.sort((a,b)=>a.l-b.l);
const kit=JSON.parse(await readFile(root+'/mator/seed.json','utf8')),records=[];
for(const [i,id]of['torso','thigh-r','thigh-l'].entries()){const c=components[i],width=c.r-c.l+9,height=c.b-c.t+9,png=await sharp(data,{raw:{width:W,height:H,channels:4}}).extract({left:c.l-4,top:c.t-4,width,height}).png().toBuffer(),old=kit.drawings[id];await writeFile(root+'/mator/parts/'+id+'.png',png);Object.assign(old,{width,height,scale:(id==='torso'?470:135)/height,sha256:hash(png),sourceRect:[c.l-4,c.t-4,width,height],solidPixels:c.pixels});if(id.startsWith('thigh')){old.pivot=[.5,.12];old.axis=[.5,.75];kit.parts.find(p=>p.id===id).order=17;}old.pivotPixels=old.pivot.map((v,j)=>v*[width,height][j]);records.push(old);}
for(const side of['r','l']){const d=kit.drawings['fore-'+side];d.pivot=[.5,.10];d.axis=[.5,.92];d.pivotPixels=d.pivot.map((v,j)=>v*[d.width,d.height][j]);}
await writeFile(root+'/mator/repaired-seed.json',JSON.stringify(kit,null,2)+'\n',{flag:'wx'});await writeFile(root+'/mator-repair-import.json',JSON.stringify({source,sourceSha256:hash(bytes),parts:records},null,2)+'\n',{flag:'wx'});console.log('Imported chassis and two solid hip inserts');
