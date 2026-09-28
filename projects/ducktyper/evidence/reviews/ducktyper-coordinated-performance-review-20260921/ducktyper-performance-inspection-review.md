# Performance-window inspection frames

PR: https://github.com/rodriveracom/ducktyper/pull/173

Head: ec6790056732a5752123bf437fbd8e0dcc161367
Base: 6022dda8ecab4ebbe5c2ee9ba6e78e7f0b3c8606

Observation packets previously sampled moment holds and pixel outliers but could miss short authored stance or emphasis windows. Add first/middle/last and neighboring samples from performance windows, plus displayed carry/cut boundary context. Contract-derived extraction is capped at 64 frames spread through the timeline; existing samples remain.

Validation: four focused tests and full dt verify passed. Re-analyzing the retained clean walking movie expands its packet from 17 to 46 stills while preserving all 18 contract findings, all 360 frame hashes and every existing PNG digest. Sampling improves inspection coverage, not motion or artistic qualification.

## Production evidence

Receipt: SA_Media/renders/zero-employee/episodes/992-fixture-walking-contact/20260921045718/receipt.json. The movie belongs to PR171 clean head 5aadfd74b027b3be2346fd40464b5361b5204922; this change only re-analyzes its retained IR and movie. No new render is claimed. Newly selected decoded frame 7 was visually inspected and exposes a raised foot. Fixed facial expression and simple cutout motion remain. The old 9×16 footer on this square historical movie is independently addressed by PR172, not altered retroactively.

Local evidence: SA_Media/recon/overnight-20260921/inspection-frames. These paths are not remote pixel access.

Four tests cover global frame offsets, half-open intervals, short stress windows, both sides of carry/cut, movie clipping, deduplication, the cap reaching late moments, invalid windows and off-grid moments. Full verification output is retained. Normal pre-push checks passed. Hosted CI and independent approval are pending.

## Limits

A 64-frame contract budget can omit individual windows in larger episodes; it samples evenly across sorted candidate frames. Existing moment/hold/outlier selections are additional, so 64 is not a total-packet cap. No inference of complete visual coverage, painted contact, natural motion, acoustic stress or continuous-time continuity. No measurement semantics change. Invalid intervals add no invented sample and the independent assessor retains UNKNOWN behavior. A moment-filtered carry may include predecessor context.

## Recorded parity

```json
{
  "old_packet": "6d0d5194197eeed7eb6e9a6f0b316ec6f0cde53d9b5a3a2ea8ed9310f8a97a2f",
  "new_packet": "f11fc91aa3b391c887721014ae8465a889c2ca21d6d77343a5851ea3adfe709c",
  "same_movie": true,
  "same_all_frame_hashes": true,
  "same_contract_findings": true,
  "before_frames": [
    0,
    2,
    30,
    59,
    60,
    90,
    119,
    120,
    150,
    179,
    180,
    210,
    239,
    240,
    247,
    248,
    359
  ],
  "after_frames": [
    0,
    2,
    7,
    14,
    15,
    16,
    22,
    29,
    30,
    31,
    37,
    44,
    45,
    46,
    52,
    54,
    55,
    57,
    58,
    59,
    60,
    61,
    89,
    90,
    104,
    118,
    119,
    120,
    121,
    146,
    147,
    149,
    150,
    153,
    154,
    178,
    179,
    180,
    181,
    209,
    210,
    239,
    240,
    247,
    248,
    359
  ],
  "added_frames": [
    7,
    14,
    15,
    16,
    22,
    29,
    31,
    37,
    44,
    45,
    46,
    52,
    54,
    55,
    57,
    58,
    61,
    89,
    104,
    118,
    121,
    146,
    147,
    149,
    153,
    154,
    178,
    181,
    209
  ],
  "same_existing_png_digests": true
}
```

## Complete patch

```diff
commit ec6790056732a5752123bf437fbd8e0dcc161367
Author:     Mator Clawson <mator@aiautomators.club>
AuthorDate: Mon Sep 21 05:14:00 2026 +0100
Commit:     Mator Clawson <mator@aiautomators.club>
CommitDate: Mon Sep 21 05:14:00 2026 +0100

    Select observation stills from authored performance windows

diff --git a/docs/EPISODE_OBSERVATION.md b/docs/EPISODE_OBSERVATION.md
index e32e88cf..d8e60898 100644
--- a/docs/EPISODE_OBSERVATION.md
+++ b/docs/EPISODE_OBSERVATION.md
@@ -20,6 +20,19 @@ Full-sequence reference comparison checks every frame. Neither comparison is
 an aesthetic verdict. Reveal-aware hold selection is shared with the existing
 midpoint command.
 
+Declared performance windows also contribute decoded inspection frames: their
+first, middle and last displayed samples plus adjacent context inside the moment.
+Gesture contracts include the authored stress window; carry/cut boundaries include
+two displayed samples on each side where the movie permits. These are inspection
+candidates, not new measurements or acoustic/paint qualification. Contract samples
+are deduplicated and capped at 64 per packet, evenly distributed through their
+sorted timeline when over budget. Existing moment/hold and temporal-outlier frames
+remain additional samples; the cap does not limit total packet frames. A moment
+filter limits contract selection to those moments (carry context may include its
+predecessor). Invalid/off-grid intervals add no invented frames; contract assessment
+retains its independent UNKNOWN behavior. The full movie and per-moment excerpts
+remain necessary for motion review; sampled stills do not prove complete coverage.
+
 ## Binding and trace
 
 The movie composition and its dispatchers emit their already-resolved values.
diff --git a/packages/render-cli/src/episode-observe.d.ts b/packages/render-cli/src/episode-observe.d.ts
index c2f1851e..cee1d397 100644
--- a/packages/render-cli/src/episode-observe.d.ts
+++ b/packages/render-cli/src/episode-observe.d.ts
@@ -63,3 +63,20 @@ export function temporalCandidates(distances: number[]): {
   kind: string;
 }[];
 export function compareFrameHashes(before: string[], after: string[]): number[];
+
+export function performanceInspectionFrames(
+  moments: {
+    startMs: number;
+    durationMs: number;
+    articulated?: {
+      performance?: {
+        kind: string;
+        frames?: number[];
+        stressFrames?: number[];
+      }[];
+    };
+  }[],
+  fps: number,
+  frameCount: number,
+  limit?: number,
+): number[];
diff --git a/packages/render-cli/src/episode-observe.mjs b/packages/render-cli/src/episode-observe.mjs
index a91eccff..44f08651 100644
--- a/packages/render-cli/src/episode-observe.mjs
+++ b/packages/render-cli/src/episode-observe.mjs
@@ -43,6 +43,76 @@ export function compareFrameHashes(before, after) {
     (_, frame) => frame,
   ).filter((frame) => before[frame] !== after[frame]);
 }
+/** Inspection samples, not qualification: authored intervals are half-open. */
+export function performanceInspectionFrames(
+  moments,
+  fps,
+  frameCount,
+  limit = 64,
+) {
+  if (
+    !Number.isFinite(fps) ||
+    fps <= 0 ||
+    !Number.isSafeInteger(frameCount) ||
+    frameCount < 1 ||
+    !Number.isSafeInteger(limit) ||
+    limit < 2
+  )
+    throw new Error("Invalid inspection frame grid or limit");
+  const selected = new Set();
+  const add = (frame) => {
+    if (Number.isSafeInteger(frame) && frame >= 0 && frame < frameCount)
+      selected.add(frame);
+  };
+  for (const moment of moments) {
+    const first = (moment.startMs * fps) / 1000;
+    const count = (moment.durationMs * fps) / 1000;
+    if (
+      !Number.isSafeInteger(first) ||
+      !Number.isSafeInteger(count) ||
+      count < 1
+    )
+      continue;
+    const interval = (window) => {
+      if (!Array.isArray(window) || window.length !== 2) return;
+      const [start, end] = window;
+      if (
+        !Number.isSafeInteger(start) ||
+        !Number.isSafeInteger(end) ||
+        start < 0 ||
+        end <= start ||
+        end > count
+      )
+        return;
+      for (const local of [
+        start - 1,
+        start,
+        Math.floor((start + end - 1) / 2),
+        end - 1,
+        end,
+      ])
+        if (local >= 0 && local < count) add(first + local);
+    };
+    for (const contract of moment.articulated?.performance ?? []) {
+      if (contract.kind === "carry" || contract.kind === "cut") {
+        // Adjacent displayed samples on both sides, including velocity context.
+        for (const frame of [first - 2, first - 1, first, first + 1])
+          add(frame);
+      } else {
+        interval(contract.frames);
+        if (contract.kind === "gesture-stress") interval(contract.stressFrames);
+      }
+    }
+  }
+  const frames = [...selected].sort((a, b) => a - b);
+  // Spread a bounded extraction budget across the full timeline, preserving ends.
+  return frames.length <= limit
+    ? frames
+    : Array.from(
+        { length: limit },
+        (_, i) => frames[Math.round((i * (frames.length - 1)) / (limit - 1))],
+      );
+}
 async function buildObservation({
   receiptPath,
   episode,
@@ -304,6 +374,8 @@ async function buildObservation({
       selected.add(frame);
     }
   }
+  for (const frame of performanceInspectionFrames(moments, fps, frameCount))
+    selected.add(frame);
   for (const finding of candidates.slice(0, 24)) selected.add(finding.frame);
   const frames = [];
   for (const frame of [...selected].sort((a, b) => a - b)) {
diff --git a/packages/render-cli/src/performance-inspection.test.mjs b/packages/render-cli/src/performance-inspection.test.mjs
new file mode 100644
index 00000000..82ddbcef
--- /dev/null
+++ b/packages/render-cli/src/performance-inspection.test.mjs
@@ -0,0 +1,55 @@
+import { describe, expect, it } from "vitest";
+import { performanceInspectionFrames } from "./episode-observe.mjs";
+const moment = (performance, startMs = 2000) => ({
+  startMs,
+  durationMs: 2000,
+  articulated: { performance },
+});
+describe("performance inspection samples", () => {
+  it("samples narrow half-open stance and stress windows with surrounding context at the global offset", () => {
+    const frames = performanceInspectionFrames(
+      [
+        moment([
+          { kind: "stance", frames: [15, 31] },
+          { kind: "gesture-stress", frames: [0, 60], stressFrames: [27, 34] },
+        ]),
+      ],
+      30,
+      180,
+    );
+    expect(frames).toEqual([60, 74, 75, 82, 86, 87, 89, 90, 91, 93, 94, 119]);
+    expect(frames).not.toContain(120);
+  });
+  it("includes both displayed sides of a carry and clips at the movie boundary", () => {
+    expect(
+      performanceInspectionFrames([moment([{ kind: "carry" }])], 30, 61),
+    ).toEqual([58, 59, 60]);
+    expect(
+      performanceInspectionFrames([moment([{ kind: "cut" }], 0)], 30, 60),
+    ).toEqual([0, 1]);
+  });
+  it("deduplicates and spreads a bounded budget through late moments", () => {
+    const moments = Array.from({ length: 100 }, (_, i) =>
+      moment([{ kind: "stance", frames: [0, 60] }], i * 2000),
+    );
+    const frames = performanceInspectionFrames(moments, 30, 6000);
+    expect(frames).toHaveLength(64);
+    expect(new Set(frames).size).toBe(64);
+    expect(frames[0]).toBe(0);
+    expect(frames.at(-1)).toBe(5999);
+    expect(frames).toEqual([...frames].sort((a, b) => a - b));
+  });
+  it("does not manufacture frames for invalid intervals or off-grid moments", () => {
+    expect(
+      performanceInspectionFrames(
+        [
+          moment([{ kind: "stance", frames: [-1, 80] }]),
+          moment([{ kind: "stance", frames: [0, 10] }], 1),
+        ],
+        30,
+        180,
+      ),
+    ).toEqual([]);
+    expect(() => performanceInspectionFrames([], 0, 180)).toThrow();
+  });
+});

```
