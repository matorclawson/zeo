# PR172: episode frame ratio label

PR: https://github.com/rodriveracom/ducktyper/pull/172
Head: de01b92d210c325c1d6322104ff3fbe4db068bf7
Base: 6022dda8ecab4ebbe5c2ee9ba6e78e7f0b3c8606

The episode brand frame printed 9×16 for square output. It now receives the composition’s resolved, typed aspect ratio and formats that value. No new runtime dependencies or brand imports.

## Validation

Full dt verify and normal pre-push checks passed. Actual canonical 993-fixture-coordinated-performance render 20260921045703 is 1080×1080; its decoded frame 30 visibly reads LIVE FIELD · 1×1. Observation packet a54d4b912fee90512ff2772c9c28c1ff1a0cbc2366641b0e88c448e8358b7725. The render used the candidate working tree before commit (base 6022dda8, dirty:true, worktree digest sha256:8e4088e3f6d130b2bdb90c6df38168d881fcf42865107ee10969756c079fbcd4). It is not a clean-head render claim.

A comparison with the prior 993 movie found changed frames 2–248, expected for changed painted text. No full-pixel parity claim. Only square output was visually checked; typed plumbing covers the supported ratio values but is not all-profile visual proof. A direct SSR experiment failed virtual-brand alias resolution and is not counted as validation. The first render failed ENOSPC; generated dependency/cache cleanup allowed a fresh complete render. Failure artifact remains retained.

Local evidence: SA_Media/recon/overnight-20260921/frame-ratio; full verify log in parent frame-ratio-verify.log. Movie receipt: SA_Media/renders/zero-employee/episodes/993-fixture-coordinated-performance/20260921045703/receipt.json. These local paths do not make pixels remotely visible. Hosted CI and independent approval are still pending at filing.

## Complete patch

```diff
commit de01b92d210c325c1d6322104ff3fbe4db068bf7
Author:     Mator Clawson <mator@aiautomators.club>
AuthorDate: Mon Sep 21 05:01:05 2026 +0100
Commit:     Mator Clawson <mator@aiautomators.club>
CommitDate: Mon Sep 21 05:01:05 2026 +0100

    Show the selected episode ratio in the brand frame

diff --git a/packages/comic-episodes/src/EpisodeComposition.tsx b/packages/comic-episodes/src/EpisodeComposition.tsx
index 2b894957..b32b288e 100644
--- a/packages/comic-episodes/src/EpisodeComposition.tsx
+++ b/packages/comic-episodes/src/EpisodeComposition.tsx
@@ -357,7 +357,11 @@ export const EpisodeComposition: React.FC<EpisodeProps> = ({
         {/* Frame chrome. */}
         {frame >= COVER_FRAMES &&
         frame < durationInFrames - OUTRO_DURATION_F ? (
-          <EpisodeBrandFrame width={width} height={height} />
+          <EpisodeBrandFrame
+            width={width}
+            height={height}
+            aspectRatio={ratio}
+          />
         ) : null}
         <EpisodeCover
           episode={episode}
diff --git a/packages/comic-episodes/src/brand/EpisodeBrandFrame.tsx b/packages/comic-episodes/src/brand/EpisodeBrandFrame.tsx
index e36dbd63..c9f4f8c7 100644
--- a/packages/comic-episodes/src/brand/EpisodeBrandFrame.tsx
+++ b/packages/comic-episodes/src/brand/EpisodeBrandFrame.tsx
@@ -1,22 +1,25 @@
 import React from "react";
 import { AbsoluteFill } from "remotion";
+import type { AspectRatio } from "@sa/comic-primitives";
 import { infoPropChrome } from "@sa/comic-primitives/brand/active";
 import { brandIdentity } from "./descriptor";
 
 export interface EpisodeBrandFrameProps {
   width: number;
   height: number;
+  aspectRatio: AspectRatio;
 }
 
 /** Persistent franchise grammar around authored episode content. */
 export const EpisodeBrandFrame: React.FC<EpisodeBrandFrameProps> = ({
   width,
   height,
+  aspectRatio,
 }) =>
   infoPropChrome.treatment === "schematic" ? (
-    <SchematicFrame width={width} height={height} />
+    <SchematicFrame width={width} height={height} aspectRatio={aspectRatio} />
   ) : (
-    <InstrumentFrame width={width} height={height} />
+    <InstrumentFrame width={width} height={height} aspectRatio={aspectRatio} />
   );
 
 const SchematicFrame: React.FC<EpisodeBrandFrameProps> = ({
@@ -77,6 +80,7 @@ const SchematicFrame: React.FC<EpisodeBrandFrameProps> = ({
 const InstrumentFrame: React.FC<EpisodeBrandFrameProps> = ({
   width,
   height,
+  aspectRatio,
 }) => {
   const inset = width * 0.026;
   return (
@@ -96,7 +100,7 @@ const InstrumentFrame: React.FC<EpisodeBrandFrameProps> = ({
         top={height * 0.018}
       />
       <FrameLabel
-        text="LIVE FIELD · 9×16"
+        text={`LIVE FIELD · ${aspectRatio.replace("x", "×")}`}
         left={width * 0.63}
         top={height * 0.955}
       />

```
