// PROVES: Replays the canonical paper construction or moving contact candidate using public rigging APIs.
// PAID-FAILURE: Compound-motion comparison and overbroad staff masking confounded the one-joint and prop controls.
// proven-at: rodriveracom/ducktyper@311e8067852628b4611a5d3d61a19ba2564a5c2f
import {readFile,writeFile,mkdir} from 'node:fs/promises';
import path from 'node:path';
import assert from 'node:assert/strict';
import {createRequire} from 'node:module';
import {pathToFileURL} from 'node:url';
const [codeRoot,sourceRoot,root]=process.argv.slice(2);assert(codeRoot&&sourceRoot&&root);
const {buildProduction,verifyBuild,byteDigest,loadRasterInventory} = await import(pathToFileURL(path.join(codeRoot,'packages/rigging/src/node/index.ts')).href);
const {AuthoredProductionSchema,admitProduction,evaluateProduction,resolveFrame,renderResolvedSvg,tick} = await import(pathToFileURL(path.join(codeRoot,'packages/rigging/src/index.ts')).href);
const sharp=createRequire(codeRoot+'/packages/rigging/package.json')('sharp');
assert(sourceRoot&&root);await mkdir(root);const N=1024,I=[1,0,0,1,0,0],eventTick=46001;
const save=(file:string,value:unknown)=>writeFile(path.join(root,file),JSON.stringify(value,null,2)+'\n',{flag:'wx'});
const source=await readFile(path.join(sourceRoot,'quackster/canonical.png'));
const rgba=await sharp(source).ensureAlpha().raw().toBuffer();
const cut={kind:'pose-cut',reason:'Explicit start and end of grip motion'};
const material={kind:'paper-cutout',jointStyle:'concealed-overlap',deformation:'rigid',maxStretchRatio:1,maxShearCosine:0};
const inside=(x:number,y:number,p:number[][])=>{let yes=false;for(let i=0,j=p.length-1;i<p.length;j=i++){const a=p[i],b=p[j];if((a[1]>y)!==(b[1]>y)&&x<(b[0]-a[0])*(y-a[1])/(b[1]-a[1])+a[0])yes=!yes;}return yes;};
const gripPolygon=[[161,497],[211,488],[264,491],[288,512],[292,574],[280,621],[227,636],[176,625],[155,592],[151,542]];
const partBytes={body:Buffer.alloc(rgba.length),palm:Buffer.alloc(rgba.length),fingers:Buffer.alloc(rgba.length),staff:Buffer.alloc(rgba.length)};
for(let y=0;y<N;y++)for(let x=0;x<N;x++){
 const o=(y*N+x)*4;let owner='body';
 if(inside(x+.5,y+.5,gripPolygon))owner=x<239&&y>=541&&y<613?'fingers':'palm';
 else if(y>=218&&((y<490&&x>=125&&x<299)||(y>=490&&x>=180&&x<258)))owner='staff';
 rgba.copy(partBytes[owner],o,o,o+4);
}
// Complete the shaft underneath the canonically occluding hand. No provider-derived art.
const hidden=Buffer.from(`<svg xmlns="http://www.w3.org/2000/svg" width="1024" height="1024"><path d="M 225 490 L 225 641" stroke="#20160b" stroke-width="40"/><path d="M 225 490 L 225 641" stroke="#ffbf00" stroke-width="23"/><path d="M 217 490 L 217 641" stroke="#ffe451" stroke-width="5"/></svg>`);
const pngs=new Map();for(const [id,bytes] of Object.entries(partBytes))pngs.set(id,await sharp(bytes,{raw:{width:N,height:N,channels:4}}).png().toBuffer());
pngs.set('staff',await sharp(hidden).composite([{input:pngs.get('staff')}]).png().toBuffer());
const grip=await sharp({create:{width:N,height:N,channels:4,background:'#00000000'}}).composite([{input:pngs.get('palm')},{input:pngs.get('fingers')}]).png().toBuffer();
// A distinct padded canvas is an adversarial registration replacement. It is NOT claimed as new grip artwork.
pngs.set('grip-cel',await sharp(grip).extend({left:7,right:0,top:3,bottom:0,background:'#00000000'}).png().toBuffer());
pngs.set('mator',await readFile(path.join(sourceRoot,'mator/canonical.png')));
const assets=[];for(const [id,bytes] of pngs){const file=id+'.png';await writeFile(path.join(root,file),bytes,{flag:'wx'});assets.push({assetRef:id,file,digest:byteDigest(bytes)});}
await save('assets.json',{schemaVersion:'ducktyper-raster-inventory/1',assets});
const at=[224,567],through=[224,557];
const pose={translation:[0,0],rotationRad:0,scale:[1,1],reflection:'none'};
const part=(id,bone,order)=>({id,role:id,kind:'rigid-raster',bone,attachment:bone==='grip'?[1,0,0,1,-at[0],-at[1]]:I,assetRef:id,assetDigest:byteDigest(pngs.get(id)),width:N,height:N,visible:true,drawOrder:order,fill:'#000000'});
const drawing=(id,partRef,contact,padded=false)=>({id,partRef,bone:'grip',assetRef:id,assetDigest:byteDigest(pngs.get(id)),width:padded?1031:N,height:padded?1027:N,attachment:[1,0,0,1,-at[0]-(padded?7:0),-at[1]-(padded?3:0)],contacts:contact?[{id:'grip',point:padded?[at[0]+7,at[1]+3]:at,throughPoint:padded?[through[0]+7,through[1]+3]:through}]:[]});
const movement=()=>({id:'hold-staff',interval:[0,96000],segments:[{id:'action',kind:'play',destination:[0,96000],sourceTrim:[0,96000],rate:{num:'1',den:'1'},repeatCount:1}],tracks:[
 {id:'turn',bone:'grip',channel:'rotationDelta',rotationChannelRef:'grip-rotation',operation:'replace',weight:1,priority:0,interpolation:'linear',keys:[{id:'rest',tick:0,value:[0]},{id:'tilt',tick:48000,value:[-.1]},{id:'return',tick:96000,value:[0]}]},
 {id:'move',bone:'grip',channel:'translationDelta',operation:'replace',weight:1,priority:0,interpolation:'linear',keys:[{id:'rest',tick:0,value:[0,0]},{id:'lift',tick:48000,value:[12,-12]},{id:'return',tick:96000,value:[0,0]}]}],constraints:[],events:[{id:'start',kind:'boundary',edge:'start'},{id:'end',kind:'boundary',edge:'end'}],intervals:[{id:'hold',startEvent:'start',endEvent:'end'}]});
const quackster={id:'quackster',facing:'down',mirrorPermission:false,actorToScene:I,rig:{id:'canonical-quackster-grip-study',revision:1,morphology:'duck',units:'rig-unit',capabilities:['rigid-raster'],bones:[{id:'root',parent:null,bind:pose},{id:'grip',parent:'root',bind:{...pose,translation:at}}],rotationChannels:[{id:'grip-rotation',bone:'grip',angleDomain:'unwrapped',windingReferenceRad:0}],anchors:[],parts:[part('body','root',0),part('palm','grip',1),part('fingers','grip',2)]},performances:[movement()],visuals:{drawings:[drawing('palm','palm',false),drawing('fingers','fingers',true),drawing('grip-cel','palm',true,true)],regions:[{id:'grip',partRefs:['palm','fingers'],contactIds:['grip'],initialStateRef:'pieces',boundaryTransition:cut,material,states:[{id:'pieces',representation:'articulated',parts:[{partRef:'palm',visible:true,drawingRef:'palm'},{partRef:'fingers',visible:true,drawingRef:'fingers'}]},{id:'cel',representation:'cel',parts:[{partRef:'palm',visible:true,drawingRef:'grip-cel'},{partRef:'fingers',visible:false,drawingRef:'fingers'}]}]}]}};
quackster.performances[0].visualTracks=[{id:'grip-representation',regionRef:'grip',priority:0,keys:[{id:'swap',tick:eventTick,stateRef:'cel',transition:{kind:'continuous',contactIds:['grip'],maxDistance:1e-7,maxAngleErrorRad:1e-7}}]}];
quackster.performances[0].events.push({id:'swap',kind:'visualKey',trackRef:'grip-representation',keyRef:'swap',segmentRef:'action',cycle:0});
const staff={...structuredClone(quackster),id:'staff',rig:{...structuredClone(quackster.rig),id:'independent-staff',parts:[part('staff','grip',0)]},performances:[movement()],visuals:{drawings:[drawing('staff','staff',true)],regions:[{id:'staff',partRefs:['staff'],contactIds:['grip'],initialStateRef:'staff',boundaryTransition:cut,material,states:[{id:'staff',representation:'cel',parts:[{partRef:'staff',visible:true,drawingRef:'staff'}]}]}]}};
const mator={...structuredClone(quackster),id:'mator',actorToScene:[.42,0,0,.42,20,370],rig:{...structuredClone(quackster.rig),id:'mator-background',parts:[part('mator','root',0)]},performances:[]};delete mator.visuals;
const oldOrder=[['mator','mator'],['quackster','body'],['quackster','palm'],['staff','staff'],['quackster','fingers']].map(([actorRef,partRef])=>({actorRef,partRef}));
const newOrder=[oldOrder[0],oldOrder[1],oldOrder[3],oldOrder[2],oldOrder[4]];
const p=AuthoredProductionSchema.parse({schemaVersion:'ducktyper-articulated-production/1',profile:'DT-2D-1',id:'quackster-canonical-moving-staff',revision:1,tenantId:'zeroemployeeorg',projectId:'ducktyper',ticksPerSecond:48000,delivery:{id:'native',width:N,height:N,fps:{num:'12',den:'1'},interval:[0,96000],originTick:0,sampleOffset:{num:'0',den:'1'},sceneToDelivery:I,shutter:'none'},actors:[mator,quackster,staff],targets:[],composition:{initialOrder:oldOrder,events:[{id:'grip-swap-order',actorRef:'quackster',performanceRef:'hold-staff',eventRef:'swap',priority:0,order:newOrder}]},evaluationContract:{id:'registered-moving-grip',revision:1,patchAuthority:[],requiredPaintQualification:true,assertions:[{id:'hand-to-staff',kind:'registeredContact',space:'delivery-pixel',scope:{kind:'interval',actorRef:'quackster',performanceRef:'hold-staff',intervalRef:'hold',coverage:'every-presented-sample-plus-start'},source:{actorRef:'quackster',regionRef:'grip',contactRef:'grip'},target:{actorRef:'staff',regionRef:'staff',contactRef:'grip'},maxDistance:1e-7,maxAngleErrorRad:1e-7}]}});
admitProduction(p);await save('production.json',p);const options=await loadRasterInventory(path.join(root,'assets.json'));
const evaluation=evaluateProduction(p);assert(evaluation.assertions.every(a=>a.verdict==='PASS'));await save('evaluation.json',evaluation);
const build=await buildProduction(p,path.join(root,'build'),options);await verifyBuild(path.join(root,'build'),build.manifestDigest);
for(const side of ['before','at'] as const){const frame=resolveFrame(p,tick(eventTick),side);await save('swap-'+side+'.json',frame);const svg=renderResolvedSvg(frame,options);await writeFile(path.join(root,'swap-'+side+'.svg'),svg,{flag:'wx'});await sharp(Buffer.from(svg)).png().toFile(path.join(root,'swap-'+side+'.png'));}
const wrong=structuredClone(p);wrong.actors[1].visuals!.drawings[2].contacts[0].point[0]+=10;const failed=evaluateProduction(wrong);assert(failed.assertions.some(a=>a.verdict==='FAIL'));await save('misregistered-counterexample.json',failed);
await save('receipt.json',{qualification:'UNKNOWN',buildDigest:build.manifestDigest,frames:build.frameCount,eventTick,sourceDigest:byteDigest(source),registeredContactAndC0SamplesPass:true,misregisteredVariantFails:true,staffPoseOwners:1,representation:'articulated palm and fingers to registered whole grip cel',limits:['Synthetic padded-canvas replacement of canonical grip, not a newly commissioned alternate grip drawing','Proposed visible-pixel partition and concealed shaft completion require visual review','Contact position and directed tangent plus complete scene order are measured; artistic intent and full continuous motion envelope are not certified']});
console.log(JSON.stringify({root,buildDigest:build.manifestDigest,evaluation:evaluation.verdict}));
