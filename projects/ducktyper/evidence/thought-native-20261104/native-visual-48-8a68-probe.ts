import { assertDeckPaperWorlds } from '/Volumes/AIPEMedia1/code/ducktyper-ai/dt-animationstudio/worktrees/ducktyper-native-visual-repair/packages/comic-slides/src/compositions/helpers/paperWorldPreflight.ts';
import fs from 'node:fs';
import crypto from 'node:crypto';
import { allocateSlideForeground } from '/Volumes/AIPEMedia1/code/ducktyper-ai/dt-animationstudio/worktrees/ducktyper-native-visual-repair/packages/comic-slides/src/compositions/helpers/foregroundAllocation.ts';
import { nativeEvidenceFontSize,nativeSpeechFontSize,evidenceCaptionIsVisible,evidenceReservationCandidates,allocateExplanation } from '/Volumes/AIPEMedia1/code/ducktyper-ai/dt-animationstudio/worktrees/ducktyper-native-visual-repair/packages/comic-slides/src/compositions/helpers/explanationAllocation.ts';
import { PanelDataSchema, SlideDataSchema } from '/Volumes/AIPEMedia1/code/ducktyper-ai/dt-animationstudio/worktrees/ducktyper-native-visual-repair/packages/comic-slides/src/schemas/index.ts';
import { computePlacements } from '/Volumes/AIPEMedia1/code/ducktyper-ai/dt-animationstudio/worktrees/ducktyper-native-visual-repair/packages/comic-slides/src/compositions/helpers/panelPlacements.ts';
import { loadAnchors } from '/Volumes/AIPEMedia1/code/ducktyper-ai/dt-animationstudio/worktrees/ducktyper-native-visual-repair/packages/comic-primitives/src/layout/anchors.ts';
import { loadBrandTypeSpec } from '/Volumes/AIPEMedia1/code/ducktyper-ai/dt-animationstudio/worktrees/ducktyper-native-visual-repair/packages/comic-primitives/src/brand/brandTypeSpec.ts';
import { panelW,panelH } from '/Volumes/AIPEMedia1/code/ducktyper-ai/dt-animationstudio/worktrees/ducktyper-native-visual-repair/packages/comic-slides/src/compositions/helpers/panelGeometry.ts';
import { baseFontPx } from '/Volumes/AIPEMedia1/code/ducktyper-ai/dt-animationstudio/worktrees/ducktyper-native-visual-repair/packages/comic-slides/src/compositions/helpers/fontSize.ts';
import { allocatePanelLabels } from '/Volumes/AIPEMedia1/code/ducktyper-ai/dt-animationstudio/worktrees/ducktyper-native-visual-repair/packages/comic-slides/src/compositions/helpers/foregroundLabels.ts';
import { evidenceCardLayout } from '/Volumes/AIPEMedia1/code/ducktyper-ai/dt-animationstudio/worktrees/ducktyper-native-visual-repair/packages/episode-visuals/src/shared/relationship.ts';
function room(panel,frame,font,typeSpec){if(!panel.explanation?.evidence)return undefined;const labels=allocatePanelLabels(panel,frame,nativeSpeechFontSize(panel,font),typeSpec);try{const layout=evidenceCardLayout(panel.explanation,{w:frame.w-48,h:1000000},nativeEvidenceFontSize(panel,font),true,evidenceCaptionIsVisible(panel));return{evidenceWidth:frame.w-48,availableHeight:labels.bottom-labels.top-48,requiredHeight:layout.usedHeight}}catch(error){return{error:String(error)}}}
const input=JSON.parse(fs.readFileSync(process.argv[2],'utf8'));
for (const slide of input.slides) for (const panel of slide.panels) {
 panel.evidencePresentation="mobile";
 for (const entry of panel.explanation?.evidence ?? []) if(entry.status==="source-quotation") entry.sourceQuotationLabel="omit-redundant";
}
const anchors=Object.fromEntries(['profrod','mator','quackster'].map(id=>[id+'/default',loadAnchors(id,'default')]));
console.log(JSON.stringify({inputPath:process.argv[2],inputSha256:crypto.createHash('sha256').update(fs.readFileSync(process.argv[2])).digest('hex'),base:'86b15ea4a8690cad627c6fb945018300a65f335d',candidate:'8a68e89df12719bbf355cff5d99976c999bb0cc6',tree:'e987e632975d9b331ae56446290f3fca02549d26',qualification:'PROPOSED_MOBILE_PRESENTATION_NOT_CANONICAL',frame:{w:1080,h:1350},speechFloor:57,evidenceTarget:48,defaultEvidenceFloor:31,coverIndexOffset:1}));
const contentSlides=input.slides; input.slides=[{layout:"single",panels:[]},...contentSlides];
for(const [sourceSlideIndex,raw] of contentSlides.entries()){ const slideIndex=sourceSlideIndex+1;
 const slide=SlideDataSchema.parse(process.argv[3] ? { ...raw, layout: process.argv[3] } : raw);const font=Math.round(baseFontPx(1080,slide.layout)*(slide.layout==='single'?1.05:0.9));
 for(const [i,panel] of slide.panels.entries()){
  if(process.argv[3] === "strip-evidence") panel.explanation=undefined;
  const frame={w:panelW(slide.layout,i,1080),h:panelH(slide.layout,i,allocateSlideForeground({...input,cta:{placement:'outro'},width:1080,height:1350,typeSpec:loadBrandTypeSpec('profrod')},slideIndex,slide.layout).contentHeight)};
  const actualFont=nativeEvidenceFontSize(panel,font);
  try {const placed=computePlacements(panel,frame.w,frame.h,'4x5',font,anchors,loadBrandTypeSpec('profrod'),{slideType:slide.type,isFirstSlide:false,panelContext:{layout:slide.layout,panelIndex:i}});console.log(JSON.stringify({slide:slide.id,panel:i,frame,evidenceFont:actualFont,speechFont:nativeSpeechFontSize(panel,font),result:'PASS',evidenceBounds:placed.explanationBounds,speakers:placed.resolvedSpeakerPlacements,room:room(panel,frame,font,loadBrandTypeSpec('profrod'))}));}
  catch(error){console.log(JSON.stringify({slide:slide.id,panel:i,frame,evidenceFont:actualFont,speechFont:nativeSpeechFontSize(panel,font),result:'REFUSED',error:String(error),room:room(panel,frame,font,loadBrandTypeSpec('profrod')),evidenceCandidates:panel.explanation?.evidence&&panel.characters.length?evidenceReservationCandidates(panel,frame,actualFont,loadBrandTypeSpec('profrod')):undefined}));}
 }
}

try { assertDeckPaperWorlds({...input,slides:[input.slides[0],...contentSlides.map(s=>SlideDataSchema.parse(s))],cta:{placement:"outro"},width:1080,height:1350,aspectRatio:"4x5",anchorsByKey:anchors,typeSpec:loadBrandTypeSpec("profrod")}); console.log(JSON.stringify({phase:"WORLD_AND_CAST",result:"PASS"})); } catch(error) { console.log(JSON.stringify({phase:"WORLD_AND_CAST",result:"REFUSED",error:String(error)})); }
