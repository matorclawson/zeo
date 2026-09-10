// PROVES: Original torso paint survives the entire intended motion, with the preceding renderer as a failing control.
// PAID-FAILURE: Sampling mesh interior anchors missed white armpit slits caused by excessive torso clipping.
// proven-at: rodriveracom/ducktyper@fbc2086f55cc7efe76b067ad34861c4a75099f07
import {readFile,writeFile} from 'node:fs/promises';
import {createRequire} from 'node:module';
import {sceneSVG,state} from './player-v12.mjs';
import {sceneSVG as previousSVG} from './player-v7.mjs';
import {point} from '../open-pose-rig-v1/player-v3.mjs';
const [product,build,out]=process.argv.slice(2),sharp=createRequire(product+'/package.json')('sharp'),kit=JSON.parse(await readFile(build+'/kit.json'));
const raw=svg=>sharp(Buffer.from(svg)).ensureAlpha().raw().toBuffer(),red=(b,i)=>b[i+3]===255&&((b[i]>110&&b[i]>b[i+1]*2&&b[i]>b[i+2]*2)||Math.max(b[i],b[i+1],b[i+2])<80),white=(b,i)=>Math.min(b[i],b[i+1],b[i+2])>170&&Math.max(b[i],b[i+1],b[i+2])-Math.min(b[i],b[i+1],b[i+2])<70;
const rows=[],deltas=[];let samples=0,oldMissing=0,newMissing=0;
for(const style of ['paper','smooth'])for(const variant of ['cap','combined'])for(let f=0;f<192;f++){
 const t=f/24,s=state(kit,t,style,variant),n=s.byId.torso,tex=n.variant.texture;
 // Independent footprint: uncut original torso paint including its outline in the lower shoulder/body region. No mesh vertices or current clip enter this mask.
 const expected=await raw(`<svg xmlns="http://www.w3.org/2000/svg" width="1024" height="1024" viewBox="0 0 1254 1254"><defs><clipPath id="roi"><rect x="430" y="630" width="390" height="170"/></clipPath></defs><g transform="matrix(${n.matrix.join(' ')})"><g clip-path="url(#roi)"><image href="${tex.data}" x="${tex.x}" y="${tex.y}" width="${tex.width}" height="${tex.height}"/></g></g></svg>`);
 const [a,b]=await Promise.all([raw(previousSVG(kit,t,style,variant)),raw(sceneSVG(kit,t,style,variant))]);let before=0,after=0,count=0;
 for(let y=480;y<700;y++)for(let x=320;x<720;x++){const i=(y*1024+x)*4;if(!red(expected,i)||![-4100,-4096,-4092,-4,4,4092,4096,4100].every(d=>red(expected,i+d)))continue;count++;if(white(a,i))before++;if(white(b,i))after++;}
 rows.push({style,variant,frame:f,time:t,samples:count,before,after});samples+=count;oldMissing+=before;newMissing+=after;
 if(f===0||f===68){const cap=state(kit,t,style,'cap'),combined=state(kit,t,style,'combined');for(const side of ['r','l'])for(const part of ['sleeve-','hand-']){const a=cap.byId[part+side],b=combined.byId[part+side],p=point(a.matrix,a.pivot),q=point(b.matrix,b.pivot);deltas.push({style,time:t,part:part+side,cap:p,combined:q,distanceCanonical:Math.hypot(q[0]-p[0],q[1]-p[1])});}}
 if(f%48===0)console.log(style+' '+variant+' '+f+'/192 gaps '+before+' -> '+after);
}
const report={passed:oldMissing>0&&newMissing===0,states:rows.length,samples,oldMissing,newMissing,rows,deltas,scope:'Eroded opaque red and dark outline original torso footprint, canonical y630–800. Near-white failure detection only; not an aesthetic or whole-sleeve coverage certificate.'};
await writeFile(out+'/fill-verification-v3.json',JSON.stringify(report,null,2)+'\n',{flag:'wx'});console.log(JSON.stringify({...report,rows:undefined,deltas}));if(!report.passed)process.exitCode=1;
