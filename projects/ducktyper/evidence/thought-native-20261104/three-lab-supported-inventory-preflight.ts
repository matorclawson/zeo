import fs from "node:fs";
import crypto from "node:crypto";
import { assertDeckPaperWorlds } from "/Volumes/AIPEMedia1/code/ducktyper-ai/dt-animationstudio/worktrees/ducktyper-thought-wallpanel-fit/packages/comic-slides/src/compositions/helpers/paperWorldPreflight.ts";
import { loadAnchors } from "/Volumes/AIPEMedia1/code/ducktyper-ai/dt-animationstudio/worktrees/ducktyper-thought-wallpanel-fit/packages/comic-primitives/src/layout/anchors.ts";
import { loadBrandTypeSpec } from "/Volumes/AIPEMedia1/code/ducktyper-ai/dt-animationstudio/worktrees/ducktyper-thought-wallpanel-fit/packages/comic-primitives/src/brand/brandTypeSpec.ts";
const path="/Volumes/ZeoWorkCS/dt-comic-slides-editor/thought6-20261104/NATIVE-SLIDES-4X5-v10.json";
const bytes=fs.readFileSync(path); const input=JSON.parse(bytes.toString());
import { SlideDataSchema } from "/Volumes/AIPEMedia1/code/ducktyper-ai/dt-animationstudio/worktrees/ducktyper-thought-wallpanel-fit/packages/comic-slides/src/schemas/index.ts";
const patch=[];
for (const [slide,panel] of [[1,0],[2,2],[3,0]]) {
 const value={version:1,reference:"neutral-standing-character",objects:[]};
 input.slides[slide].panels[panel].background.worldProps={spatial:value};
 patch.push({op:"add",path:`/slides/${slide}/panels/${panel}/background/worldProps`,value:{spatial:value}});
}
input.slides=input.slides.map(s=>SlideDataSchema.parse(s));
fs.writeFileSync("/Volumes/ZeoWorkCS/zeo-evidence/ducktyper/thought-native-20261104/THREE-LAB-SUPPORTED-EMPTY-INVENTORY-PATCH.json",JSON.stringify({scope:"PROPOSED_SOURCE_CONFIGURATION_NOT_CANONICAL",baseSha256:crypto.createHash("sha256").update(bytes).digest("hex"),patch},null,2)+"\n");
const anchors=Object.fromEntries(["profrod","mator","quackster"].map(id=>[id+"/default",loadAnchors(id,"default")]));
const request={...input,slides:[{layout:"single",panels:[]},...input.slides],cta:{placement:"outro"},width:1080,height:1350,aspectRatio:"4x5",anchorsByKey:anchors,typeSpec:loadBrandTypeSpec("profrod")};
assertDeckPaperWorlds(request);
console.log(JSON.stringify({status:"PASS",stage:"NODE_ONLY_SUPPORTED_EMPTY_INVENTORY_PROPOSAL_PREFLIGHT",input:path,sha256:crypto.createHash("sha256").update(bytes).digest("hex"),panels:input.slides.reduce((n,s)=>n+s.panels.length,0),coverIndexOffset:1,width:1080,height:1350,productionRender:false}));
