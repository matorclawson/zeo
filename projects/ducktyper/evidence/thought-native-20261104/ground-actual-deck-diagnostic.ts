import fs from "node:fs";
import crypto from "node:crypto";
import { assertDeckPaperWorlds } from "/Volumes/AIPEMedia1/code/ducktyper-ai/dt-animationstudio/worktrees/ducktyper-thought-wallpanel-fit/packages/comic-slides/src/compositions/helpers/paperWorldPreflight.ts";
import { loadAnchors } from "/Volumes/AIPEMedia1/code/ducktyper-ai/dt-animationstudio/worktrees/ducktyper-thought-wallpanel-fit/packages/comic-primitives/src/layout/anchors.ts";
import { loadBrandTypeSpec } from "/Volumes/AIPEMedia1/code/ducktyper-ai/dt-animationstudio/worktrees/ducktyper-thought-wallpanel-fit/packages/comic-primitives/src/brand/brandTypeSpec.ts";
const path="/Volumes/ZeoWorkCS/dt-comic-slides-editor/thought6-20261104/NATIVE-SLIDES-4X5-v10.json";
const bytes=fs.readFileSync(path); const input=JSON.parse(bytes.toString());
const anchors=Object.fromEntries(["profrod","mator","quackster"].map(id=>[id+"/default",loadAnchors(id,"default")]));
const request={...input,slides:[{layout:"single",panels:[]},...input.slides],cta:{placement:"outro"},width:1080,height:1350,aspectRatio:"4x5",anchorsByKey:anchors,typeSpec:loadBrandTypeSpec("profrod")};
try { assertDeckPaperWorlds(request); } catch (error) {
 for (const panel of error.panels ?? []) console.log(JSON.stringify({slide:panel.slide,panel:panel.panel,referenceHeight:panel.plan.referenceHeight,objects:panel.plan.objects.map(o=>({object:o.object,projection:o.projection,geometry:o.geometry,conflicts:o.conflicts}))}));
 process.exit(1);
}
console.log(JSON.stringify({status:"PASS",stage:"NODE_ONLY_ACTUAL_DECK_WORLD_PREFLIGHT",input:path,sha256:crypto.createHash("sha256").update(bytes).digest("hex"),panels:input.slides.reduce((n,s)=>n+s.panels.length,0),coverIndexOffset:1,width:1080,height:1350,productionRender:false}));
