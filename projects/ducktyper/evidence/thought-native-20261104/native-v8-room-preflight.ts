import fs from 'node:fs';
import crypto from 'node:crypto';
import { allocateSlideForeground } from '/Volumes/AIPEMedia1/code/ducktyper-ai/dt-animationstudio/worktrees/ducktyper-thought-evidence/packages/comic-slides/src/compositions/helpers/foregroundAllocation.ts';
import { nativeEvidenceFontSize,nativeSpeechFontSize,evidenceReservationCandidates,allocateExplanation } from '/Volumes/AIPEMedia1/code/ducktyper-ai/dt-animationstudio/worktrees/ducktyper-thought-evidence/packages/comic-slides/src/compositions/helpers/explanationAllocation.ts';
import { PanelDataSchema, SlideDataSchema } from '/Volumes/AIPEMedia1/code/ducktyper-ai/dt-animationstudio/worktrees/ducktyper-thought-evidence/packages/comic-slides/src/schemas/index.ts';
import { computePlacements } from '/Volumes/AIPEMedia1/code/ducktyper-ai/dt-animationstudio/worktrees/ducktyper-thought-evidence/packages/comic-slides/src/compositions/helpers/panelPlacements.ts';
import { loadAnchors } from '/Volumes/AIPEMedia1/code/ducktyper-ai/dt-animationstudio/worktrees/ducktyper-thought-evidence/packages/comic-primitives/src/layout/anchors.ts';
import { loadBrandTypeSpec } from '/Volumes/AIPEMedia1/code/ducktyper-ai/dt-animationstudio/worktrees/ducktyper-thought-evidence/packages/comic-primitives/src/brand/brandTypeSpec.ts';
import { panelW,panelH } from '/Volumes/AIPEMedia1/code/ducktyper-ai/dt-animationstudio/worktrees/ducktyper-thought-evidence/packages/comic-slides/src/compositions/helpers/panelGeometry.ts';
import { baseFontPx } from '/Volumes/AIPEMedia1/code/ducktyper-ai/dt-animationstudio/worktrees/ducktyper-thought-evidence/packages/comic-slides/src/compositions/helpers/fontSize.ts';
import { allocatePanelLabels } from '/Volumes/AIPEMedia1/code/ducktyper-ai/dt-animationstudio/worktrees/ducktyper-thought-evidence/packages/comic-slides/src/compositions/helpers/foregroundLabels.ts';
import { evidenceCardLayout } from '/Volumes/AIPEMedia1/code/ducktyper-ai/dt-animationstudio/worktrees/ducktyper-thought-evidence/packages/episode-visuals/src/shared/relationship.ts';
function room(panel,frame,font,typeSpec){if(!panel.explanation?.evidence)return undefined;const labels=allocatePanelLabels(panel,frame,nativeSpeechFontSize(panel,font),typeSpec);try{const layout=evidenceCardLayout(panel.explanation,{w:frame.w-48,h:1000000},nativeEvidenceFontSize(panel,font),true,false);return{evidenceWidth:frame.w-48,availableHeight:labels.bottom-labels.top-48,requiredHeight:layout.usedHeight}}catch(error){return{error:String(error)}}}
const input=JSON.parse(fs.readFileSync(process.argv[2],'utf8'));
const anchors=Object.fromEntries(['profrod','mator','quackster'].map(id=>[id+'/default',loadAnchors(id,'default')]));
console.log(JSON.stringify({inputPath:process.argv[2],inputSha256:crypto.createHash('sha256').update(fs.readFileSync(process.argv[2])).digest('hex'),base:'2cef6d0948b62de833fc3c07fded16d5bc60bd94',qualification:'UNCOMMITTED_ENGINE_DIAGNOSTIC',frame:{w:1080,h:1350},speechFloor:57,evidenceFloor:31}));
for(const [slideIndex,raw] of input.slides.entries()){
 const slide=SlideDataSchema.parse(process.argv[3] === "stack-3" ? { ...raw, layout: "stack-3" } : raw);const font=Math.round(baseFontPx(1080,slide.layout)*0.9);
 for(const [i,panel] of slide.panels.entries()){
  if(process.argv[3] === "strip-evidence") panel.explanation=undefined;
  const frame={w:panelW(slide.layout,i,1080),h:panelH(slide.layout,i,allocateSlideForeground({...input,cta:{placement:'outro'},width:1080,height:1350,typeSpec:loadBrandTypeSpec('profrod')},slideIndex,slide.layout).contentHeight)};
  const actualFont=nativeEvidenceFontSize(panel,font);
  try {const placed=computePlacements(panel,frame.w,frame.h,'4x5',font,anchors,loadBrandTypeSpec('profrod'),{slideType:slide.type,isFirstSlide:true,panelContext:{layout:slide.layout,panelIndex:i}});console.log(JSON.stringify({slide:slide.id,panel:i,frame,evidenceFont:actualFont,speechFont:nativeSpeechFontSize(panel,font),result:'PASS',evidenceBounds:placed.explanationBounds,speakers:placed.resolvedSpeakerPlacements,room:room(panel,frame,font,loadBrandTypeSpec('profrod'))}));}
  catch(error){console.log(JSON.stringify({slide:slide.id,panel:i,frame,evidenceFont:actualFont,speechFont:nativeSpeechFontSize(panel,font),result:'REFUSED',error:String(error),room:room(panel,frame,font,loadBrandTypeSpec('profrod')),evidenceCandidates:panel.explanation?.evidence&&panel.characters.length?evidenceReservationCandidates(panel,frame,actualFont,loadBrandTypeSpec('profrod')):undefined}));}
 }
}
