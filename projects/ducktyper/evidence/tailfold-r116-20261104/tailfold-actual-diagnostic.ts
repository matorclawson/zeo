import {assertDeckPaperWorlds} from '/Volumes/AIPEMedia1/code/ducktyper-ai/dt-animationstudio/worktrees/ducktyper-mobile-ingestion/packages/comic-slides/src/compositions/helpers/paperWorldPreflight.ts';
import fs from 'node:fs';
import {SlideDataSchema} from '/Volumes/AIPEMedia1/code/ducktyper-ai/dt-animationstudio/worktrees/ducktyper-mobile-ingestion/packages/comic-slides/src/schemas/index.ts';
import {applyC3LadderForRender} from '/Volumes/AIPEMedia1/code/ducktyper-ai/dt-animationstudio/worktrees/ducktyper-mobile-ingestion/packages/comic-slides/src/compositions/helpers/c3Ladder.ts';
import {paintedCharacterIdentityCovers,paintedStagedKeyCovers} from '/Volumes/AIPEMedia1/code/ducktyper-ai/dt-animationstudio/worktrees/ducktyper-mobile-ingestion/packages/comic-slides/src/compositions/helpers/stagedKeyCoverage.ts';
import {computePlacements} from '/Volumes/AIPEMedia1/code/ducktyper-ai/dt-animationstudio/worktrees/ducktyper-mobile-ingestion/packages/comic-slides/src/compositions/helpers/panelPlacements.ts';
import {allocateSlideForeground} from '/Volumes/AIPEMedia1/code/ducktyper-ai/dt-animationstudio/worktrees/ducktyper-mobile-ingestion/packages/comic-slides/src/compositions/helpers/foregroundAllocation.ts';
import {panelW,panelH} from '/Volumes/AIPEMedia1/code/ducktyper-ai/dt-animationstudio/worktrees/ducktyper-mobile-ingestion/packages/comic-slides/src/compositions/helpers/panelGeometry.ts';
import {baseFontPx} from '/Volumes/AIPEMedia1/code/ducktyper-ai/dt-animationstudio/worktrees/ducktyper-mobile-ingestion/packages/comic-slides/src/compositions/helpers/fontSize.ts';
import {loadAnchors} from '/Volumes/AIPEMedia1/code/ducktyper-ai/dt-animationstudio/worktrees/ducktyper-mobile-ingestion/packages/comic-primitives/src/layout/anchors.ts';
import {loadBrandTypeSpec} from '/Volumes/AIPEMedia1/code/ducktyper-ai/dt-animationstudio/worktrees/ducktyper-mobile-ingestion/packages/comic-primitives/src/brand/brandTypeSpec.ts';
import {bakeLegacyBubblePlacement} from '/Volumes/AIPEMedia1/code/ducktyper-ai/dt-animationstudio/worktrees/ducktyper-mobile-ingestion/packages/comic-primitives/src/layout/bakeBubble.ts';
import {largestFoldPx2} from '/Volumes/AIPEMedia1/code/ducktyper-ai/dt-animationstudio/worktrees/ducktyper-mobile-ingestion/packages/comic-primitives/src/layout/tailFold.ts';
const frozen=JSON.parse(fs.readFileSync(process.argv[2],'utf8'));
const slides=[{layout:'single',panels:[]},...frozen.slides.map(s=>SlideDataSchema.parse(s))];
const anchors=Object.fromEntries(slides.flatMap(s=>s.panels.flatMap(p=>p.characters.map(c=>[c.id+'/'+c.variant,loadAnchors(c.id,c.variant)]))));
const input={slides,width:1080,height:1350,aspectRatio:'4x5',typeSpec:loadBrandTypeSpec('profrod'),anchorsByKey:anchors,cta:{placement:'outro'},identityCovers:paintedCharacterIdentityCovers,keyCovers:paintedStagedKeyCovers};
try {const repairs=applyC3LadderForRender(input,{legacyLayout:false});console.log(JSON.stringify({phase:'C3',pass:true,repairs}));}catch(error){console.log(JSON.stringify({phase:'C3',error:String(error)}));}
try{assertDeckPaperWorlds(input);console.log(JSON.stringify({phase:"WORLD_AND_CAST",pass:true}));}catch(error){console.log(JSON.stringify({phase:"WORLD_AND_CAST",error:String(error)}));}
for(const [si,s] of slides.entries())for(const [pi,p] of s.panels.entries()){
 const h=allocateSlideForeground(input,si).contentHeight;const font=Math.round(baseFontPx(1080,s.layout)*(s.layout==='single'?1.05:0.9));
 const result=computePlacements(p,panelW(s.layout,pi,1080),panelH(s.layout,pi,h),'4x5',font,anchors,input.typeSpec,{slideType:s.type,isFirstSlide:si===0,panelContext:{layout:s.layout,panelIndex:pi}},false);
 for(const [line,pl]of result.placements.entries())if(pl?.tailDir&&['speech','whisper'].includes(p.dialogue[line].type)){
 const binput={...pl,text:p.dialogue[line].text,fontSize:pl.fontSize??font,maxW:pl.maxW??pl.rect.w,headHard:{x:0,y:0,w:0,h:0}};const baked=bakeLegacyBubblePlacement(binput);console.log(JSON.stringify({si,pi,line,input:binput,fold:largestFoldPx2(baked.polygon),d:baked.d}));}
}
