# Comic2244: scoped lint passes; actual typecheck fails

sow: dt-animationstudio-SOW-01 / dt-comic-slides-SOW-01 receiving

## Selected original and result

Scheduler selected `sched-Comic57-IMAGE2244-RUSAGE-RSS8-ONE900-20261029T225305Z`, exact FULLd98e11d8a950cb93547218710190938963a7b93dda15676a100d8b5b8ef445f3/profile574e19b08826dd8c6efeb44c8b70f910931b45bc0078635545ed9105bbe3f9d7/G `/Users/rodbot/zeo/seat-gates/ducktyper/comic1029q-image-only-step-rusage`. Actual native caller entry22:56:29.668695Z/commonE23:11:29.668695Z; typed terminal22:57:10.397704Z. Foreground SSH awaited exit2. No replay, second E or later window work.

Fresh entry UID503, clean HEAD222d76e799acc014c9958b6b411de2a8cf483c50/all57 preimages/all13 payload pins. Load6.12695 (also below exact profile8), reclaim26717732864B from free+inactive+speculative only, newRSS8 and named17<=40GiB under corrected2230 RAM rule. Disk149792952320B is separate. Seat15417909248B. Official host-lock status held=false; no lock acquired. Driver71174/watch71944/launcher71945.

Formatting exited0; strict lint over packages/image with unchanged strict config/rules/no-cache/zero warnings/default heap exited0. Its65 GC observations show max observed used1007.3MB/total1094.0MB, not an exhaustive peak. Image typecheck exited2 with the exact nine diagnostics below. Controller monitoredPG peak1795MiB, below8192. These figures measure source-check work, not drawing. Tests, scale probes, bundle, DOM, browser, captures and encode were NOT_RUN; all drawing rusage/aggregate browser/encoder peaks remain UNAVAILABLE. No <2GiB drawing target or final image acceptance is claimed.

## Exact first-failure diagnostics

- ../comic-slides/src/compositions/PanelCore.tsx(402,17): error TS2322: Type 'AspectRatio' is not assignable to type '"1x1" | "9x16" | "4x5" | undefined'.
- ../covers/src/targets/registry.ts(23,12): error TS1360: Type '{ readonly "instagram-story": { readonly aspect: "9x16"; readonly mobileReviewWidth: 200; }; readonly "instagram-post": { readonly aspect: "4x5"; readonly mobileReviewWidth: 200; }; readonly "aipe-cover": { ...; }; ... 8 more ...; readonly "substack-header": { ...; }; }' does not satisfy the expected type 'Record<FormatName, { readonly aspect: CoverAspect; readonly mobileReviewWidth: 200 | 320; }>'.
- ../covers/src/targets/registry.ts(61,20): error TS7053: Element implicitly has an 'any' type because expression of type 'FormatName' can't be used to index type '{ readonly "instagram-story": { readonly aspect: "9x16"; readonly mobileReviewWidth: 200; }; readonly "instagram-post": { readonly aspect: "4x5"; readonly mobileReviewWidth: 200; }; readonly "aipe-cover": { ...; }; ... 8 more ...; readonly "substack-header": { ...; }; }'.
- src/renderer/capturedInputs.test.ts(153,37): error TS2345: Argument of type '{ browser: Browser; inputPaths: { bundleFile: string; registryFile: string; publicDir: string; }; onCapturedInputs: (records: readonly CapturedInputRecord[]) => void; }' is not assignable to parameter of type 'RenderComponentContext'.
- src/renderer/capturedInputs.test.ts(183,35): error TS2345: Argument of type '{ browser: Browser; inputPaths: { bundleFile: string; registryFile: string; publicDir: string; }; onCapturedInputs: (records: readonly CapturedInputRecord[]) => void; }' is not assignable to parameter of type 'RenderComponentContext'.
- src/renderer/capturedInputs.test.ts(229,26): error TS2345: Argument of type '{ browser: Browser; inputPaths: { bundleFile: string; registryFile: string; publicDir: string; }; onCapturedInputs: (records: readonly CapturedInputRecord[]) => void; }' is not assignable to parameter of type 'RenderComponentContext'.
- src/renderer/capturedInputs.test.ts(246,26): error TS2345: Argument of type '{ inputPaths: { bundleFile: string; registryFile: string; publicDir: string; }; browser: Browser; onCapturedInputs: (records: readonly CapturedInputRecord[]) => void; }' is not assignable to parameter of type 'RenderComponentContext'.
- src/renderer/capturedInputs.test.ts(261,37): error TS2345: Argument of type '{ browser: Browser; inputPaths: { bundleFile: string; registryFile: string; publicDir: string; }; onCapturedInputs: (records: readonly CapturedInputRecord[]) => void; }' is not assignable to parameter of type 'RenderComponentContext'.
- src/renderer/lateFontRaster.test.ts(122,45): error TS2345: Argument of type '{ browser: Browser; }' is not assignable to parameter of type 'RenderComponentContext'.

The required production brand context, valid aspect ratio/newsletter format and type coverage must remain enforced. A finite source/test repair was requested from the owning Comic author, with no assertions/any/suppression/exclude/optional-brand workaround. DuckTyper retains the sole packet composer; no competing source/native job or memory increase. Normal source review, exact refreeze and fresh Scheduler selection are required before any further original. The browser-PID normal PR and separate bulk-eslint software fix remain pending; render qualification is not a substitute for the full repository PR gate.

## Terminal custody and preserved evidence

Controller launcher2/watch0, qualified=false, drain clean/TMP removed/archive written/not late. Independent22:58:00.666971 positive census found no originalIDs71174/71944/71945 or members of original workerPG72614. All57 nullable preimages matched, HEAD222 clean, new paths absent, official held=false. Release8GiB returned ONCE on that positive evidence; Gq FAILED/SPENT. Thought remains unstarted because positive Comic qualification was not obtained.

Complete local readback22:58:11.580376 before the originalE: `/Volumes/ZeoWorkCS/zeo-evidence/ducktyper/comic-v2b-and-carriers-20261029/image2244-actual-225629/`; all13 payload pins matched. Lint raw interval[3872,15331) SHA9bc35fa698c9eeb9d1efb607f059ac8881393cc1eadae1de8e45a24062dea1aa. First failure interval[15353,21092) matches the phase receipt. Original source_head:null summary field is preserved; source restored_head and independent Git/preimage proof establish actual restoration.

| Evidence | Bytes | SHA256 |
|---|---:|---|
| gate.log | 52800 | 3f970512e8a9b534902ba3657b3bf5dfd7be617fc5de968ece439d746a0c8371 |
| evidence.tgz | 11915 | 4f3589b7b285668bf48ab129c6d8d62c9443187b8de269eeff461f3c31269e87 |
| receiving-result.json | 34929 | b66153575e3ec644da2aef942d670f5e9ab13fe6877b76b021b197c57efaf4b4 |
| independent-terminal-receiving.json | 17478 | ff61ddf81497befee51453ecac601c2c11179810f2022db4bc03b628135090d7 |
| first-failure.txt | 5739 | 7842a08eb18ad3fdc02e8126537b43ce2277d01c2d34eae7e54c8493b43fc1b2 |
| gc-observations.json | 373 | e6bc90af6f4d0a9cb173ca54d1ec115dc74fcda8d1a402d1a1330da18021df64 |
| private-all-files.tar | 2631680 | e4ea4ca146018037ce4b11535cfccd7eed7b84a0f628f166b0ad47068c6aaa8b |
