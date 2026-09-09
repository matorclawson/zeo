// PROVES: synthetic animated bind-space deltas enter the actual shared scene consumer.
// PAID-FAILURE: constant mesh deltas do not prove animated deformation.
// proven-at: pending first canonical execution.
import { writeFile } from "node:fs/promises";
import { pathToFileURL } from "node:url";
const [code, output] = process.argv.slice(2);
const { admitArticulatedScene } = await import(pathToFileURL(code + "/packages/episode-ir/src/articulated-scene.ts").href);
const zero = [[0,0],[0,0],[0,0],[0,0]];
const source = {
 schemaVersion: "ducktyper-articulated-scene/1", experimentalArticulated: true,
 width:512, height:512, fps:12,
 moment: { id:"morph-study", startMs:0, endMs:2000, durationMs:2000, characters:[],
 audio:{kind:"hold",durationMs:2000},
 articulated:{schemaVersion:"ducktyper-episode-articulated/1",intent:"EXPERIMENTAL",qualification:"UNKNOWN",castOwnership:"whole-moment",rasterAssets:[],
 production:{schemaVersion:"ducktyper-articulated-production/1",profile:"DT-2D-1",id:"morph-study",revision:1,tenantId:"synthetic",projectId:"morph-study",ticksPerSecond:48000,
 delivery:{id:"square",width:512,height:512,fps:{num:"12",den:"1"},interval:[0,96000],originTick:0,sampleOffset:{num:"0",den:"1"},sceneToDelivery:[1,0,0,1,0,0],shutter:"none"},targets:[],
 evaluationContract:{id:"study",revision:1,assertions:[],patchAuthority:[],requiredPaintQualification:true},
 actors:[{id:"mesh",actorToScene:[1,0,0,1,0,0],facing:"front",mirrorPermission:false,
 rig:{id:"mesh",revision:1,morphology:"synthetic-panel",units:"rig-unit",capabilities:["lbs-mesh","pre-skin-morph"],
 bones:[{id:"root",parent:null,bind:{translation:[256,256],rotationRad:0,scale:[1,1],reflection:"none"}}],anchors:[],
 rotationChannels:[{id:"turn",bone:"root",angleDomain:"unwrapped",windingReferenceRad:0}],
 parts:[{id:"panel",role:"panel",kind:"lbs-mesh",drawOrder:0,visible:true,fill:"#28b8f0",vertices:[[180,180],[332,180],[332,332],[180,332]],triangles:[[0,1,2],[0,2,3]],weights:[0,1,2,3].map(()=>[{bone:"root",weight:1}]),preSkinMorphDomain:{maxDisplacement:50}}]},
 performances:[{id:"pulse",interval:[0,96000],segments:[{id:"loop",kind:"play",destination:[0,96000],sourceTrim:[0,48000],rate:{num:"1",den:"1"},repeatCount:2}],constraints:[],events:[],intervals:[],
 tracks:[{id:"turn",bone:"root",channel:"rotationDelta",rotationChannelRef:"turn",operation:"replace",weight:1,priority:0,interpolation:"linear",keys:[{id:"start",tick:0,value:[0]},{id:"end",tick:48000,value:[Math.PI/2]}]}],
 morphTracks:[{id:"pulse",partRef:"panel",operation:"replace",weight:1,priority:0,interpolation:"linear",keys:[{id:"start",tick:0,value:zero},{id:"peak",tick:24000,value:[[-30,-30],[30,-30],[30,30],[-30,30]]},{id:"end",tick:48000,value:zero}]}]}]}]
 }}}
};
admitArticulatedScene(source);
await writeFile(output, JSON.stringify(source,null,2)+"\n", {flag:"wx"});
console.log(JSON.stringify({output,frames:24,qualification:"UNKNOWN"}));
