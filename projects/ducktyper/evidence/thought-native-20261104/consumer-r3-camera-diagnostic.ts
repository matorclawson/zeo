import fs from "node:fs";
import { computePlacements } from "/Volumes/AIPEMedia1/code/ducktyper-ai/dt-animationstudio/worktrees/ducktyper-thought-wallpanel-fit/packages/comic-slides/src/compositions/helpers/panelPlacements.ts";
import { allocateSlideForeground } from "/Volumes/AIPEMedia1/code/ducktyper-ai/dt-animationstudio/worktrees/ducktyper-thought-wallpanel-fit/packages/comic-slides/src/compositions/helpers/foregroundAllocation.ts";
import { panelW,panelH } from "/Volumes/AIPEMedia1/code/ducktyper-ai/dt-animationstudio/worktrees/ducktyper-thought-wallpanel-fit/packages/comic-slides/src/compositions/helpers/panelGeometry.ts";
import { baseFontPx } from "/Volumes/AIPEMedia1/code/ducktyper-ai/dt-animationstudio/worktrees/ducktyper-thought-wallpanel-fit/packages/comic-slides/src/compositions/helpers/fontSize.ts";
import { loadBrandTypeSpec } from "/Volumes/AIPEMedia1/code/ducktyper-ai/dt-animationstudio/worktrees/ducktyper-thought-wallpanel-fit/packages/comic-primitives/src/brand/brandTypeSpec.ts";
import { resolve,DEFAULT_GROUND_PLANE } from "/Volumes/AIPEMedia1/code/ducktyper-ai/dt-animationstudio/worktrees/ducktyper-thought-wallpanel-fit/packages/core/src/staging.ts";
const root="/Volumes/ZeoWorkCS/dt-comic-slides-maintainer/thought6-render-20261104/output/renders/comic-slides/1003-profrod-document-pipelines/20261104130348";
const jobs=JSON.parse(fs.readFileSync(root+"/carousel.inputs.json","utf8"));const props=jobs.find(j=>j.kind==="comic-slide").props,p=props.protocol;const typeSpec=loadBrandTypeSpec("profrod");const input={...props,slides:p.slides,cta:p.cta,anchorsByKey:p.anchorsByKey,typeSpec};
for (const [si,pi] of [[1,1],[2,0]]) {
 const slide=p.slides[si],panel=slide.panels[pi];const w=panelW(slide.layout,pi,props.width),h=panelH(slide.layout,pi,allocateSlideForeground(input,si).contentHeight);const font=Math.round(baseFontPx(props.width,slide.layout)*.9);const placed=computePlacements(panel,w,h,props.aspectRatio,font,p.anchorsByKey,typeSpec,{slideType:slide.type,isFirstSlide:false,panelContext:{layout:slide.layout,panelIndex:pi}});
 for (const ref of panel.characters) {
  const solved=placed.resolvedSpeakerPlacements.find(x=>x.characterId===ref.id);const r=resolve({lane:solved?.lane??ref.lane,x:solved?.x??ref.x},p.anchorsByKey[ref.id+"/"+ref.variant],DEFAULT_GROUND_PLANE,{w,h},solved?.scale??ref.size);
  const cam=placed.camera??{s:1,dy:0}; const projectedHead={x:w/2+(r.head.x-w/2)*cam.s,y:r.head.y*cam.s+cam.dy,w:r.head.w*cam.s,h:r.head.h*cam.s};const feet=r.feetY*cam.s+cam.dy;const a=p.anchorsByKey[ref.id+"/"+ref.variant];const shoulder=(r.tight.y+(a.shoulder.y-a.tight.y)*r.tight.h/a.tight.h)*cam.s+cam.dy;
  console.log(JSON.stringify({source:[si,pi+1],delivered:[si,pi],frame:{w,h},character:ref.id,authored:ref,solved,camera:placed.camera,chatRefusal:placed.chatRefusal,projectedHead,projectedShoulderY:shoulder,projectedFeetY:feet,bottomCutFraction:(h-projectedHead.y)/(feet-projectedHead.y),headInFrame:projectedHead.y>=0&&projectedHead.y+projectedHead.h<=h,shoulderInFrame:shoulder<=h,feetInFrame:feet<=h,evidence:placed.explanationBounds}));
 }
}
