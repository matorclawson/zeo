# PR173 consolidated observation review

Candidate: `6a4641ab91529655102211fde8dad1be9d01cc86` against main `6022dda8ecab4ebbe5c2ee9ba6e78e7f0b3c8606`. PR: https://github.com/rodriveracom/ducktyper/pull/173

This supersedes the separate PR173 and PR174 reviews for current scope; old heads and evidence remain historical. PR174 head `027e77da288830437e8135a1b243b2dcdf9af654` is fully incorporated here. Neither PR is represented as merged.

## Behavior

Select first, middle, last and adjacent frames for declared half-open stance/stress windows, and two samples on each side of carry/cut boundaries. Limit contract samples to64 distributed over the sorted timeline; retain existing moment/outlier samples. Invalid/off-grid windows contribute no frames. Measurements and findings are unchanged.

Decode all selected frames in one ffmpeg process into temporary sequential PNGs, verify count and names before publishing actual movie-frame filenames, and remove temporary files in finally. Invalid/duplicate/unsorted requests refuse. The helper bytes participate in analyzer identity.

## Validation

Four selection tests and two real-ffmpeg tests pass. Full `dt verify` and normal pre-push pass. Logs are retained locally in `SA_Media/recon/overnight-20260921/inspection-frames/verify-consolidated.log` and `push-consolidated.log`.

Existing clean PR171 movie: `992-fixture-walking-contact/20260921045718`. This candidate re-observed that movie; no new movie or new movie-render qualification is claimed. The 46 PNG digests and frame metadata, all18 findings and all360 decoded-frame hashes match the old selection-only packet exactly:

```json
{
  "new_head": "6a4641ab91529655102211fde8dad1be9d01cc86",
  "new_packet": "15dc7eda7a36a1a7f3db2cbf2cc976b864784910fcb6d1394f24cb253fd5b8e6",
  "reference_packet": "f11fc91aa3b391c887721014ae8465a889c2ca21d6d77343a5851ea3adfe709c",
  "frames": 46,
  "same_pngs_and_frame_metadata": true,
  "same_performance": true,
  "same_all_frame_hashes": true
}
```

## Extraction timing, not command latency

Three warm-host trials,46 frames. Separate decode:8.271/8.639/9.916seconds. Batched:0.859/0.909/0.892seconds. All46 PNG digests matched in every trial. These measure only extraction and are not an end-to-end SLO or a universal speedup. Actual piped end-to-end measurement subsequently exposed an existing CLI stdout truncation bug (exit0 with65536-byte incomplete JSON); that independent defect is being fixed, and no end-to-end timings are qualified here.

## Review and CI

Old-head pipeline53 and separate pipeline54 passed trusted verification. Neither qualifies this new candidate. New-head hosted CI and independent review are required. After PR174 closes as superseded, only its terminal record and PR173’s superseded terminal record may be archived with signed receipt verification and byte-preserving manifests, retaining existing source quotas and current-head records.

## Complete candidate patch

```diff
diff --git a/docs/EPISODE_OBSERVATION.md b/docs/EPISODE_OBSERVATION.md
index e32e88cf..ec170654 100644
--- a/docs/EPISODE_OBSERVATION.md
+++ b/docs/EPISODE_OBSERVATION.md
@@ -18,7 +18,23 @@ and explicit unknown/not-run checks. Frame candidates use downsampled 96×96
 luma and a median/MAD threshold; small local defects can escape that heuristic.
 Full-sequence reference comparison checks every frame. Neither comparison is
 an aesthetic verdict. Reveal-aware hold selection is shared with the existing
-midpoint command.
+midpoint command. Selected PNGs are extracted in one decoding pass with frame
+synchronization disabled, then mapped from extraction order to actual movie-frame
+filenames. Missing requested frames refuse the packet; partial temporary files are
+removed. The extractor's bytes participate in the analyzer digest.
+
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
 
 ## Binding and trace
 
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
index a91eccff..8f76f1a4 100644
--- a/packages/render-cli/src/episode-observe.mjs
+++ b/packages/render-cli/src/episode-observe.mjs
@@ -1,3 +1,4 @@
+import { extractObservationFrames } from "./observation-frames.mjs";
 import { observeFailedEpisode } from "./render-failure.mjs";
 import { fileURLToPath } from "node:url";
 import { measurePerformance } from "./performance-observation.mjs";
@@ -43,6 +44,76 @@ export function compareFrameHashes(before, after) {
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
@@ -173,6 +244,7 @@ async function buildObservation({
     JSON.stringify(
       [
         "episode-observe.mjs",
+        "observation-frames.mjs",
         "performance-observation.mjs",
         "performance-contracts.mjs",
       ].map((name) => [
@@ -304,26 +376,14 @@ async function buildObservation({
       selected.add(frame);
     }
   }
+  for (const frame of performanceInspectionFrames(moments, fps, frameCount))
+    selected.add(frame);
   for (const finding of candidates.slice(0, 24)) selected.add(finding.frame);
+  const selectedFrames = [...selected].sort((a, b) => a - b);
+  await extractObservationFrames(receipt.outputPath, directory, selectedFrames);
   const frames = [];
-  for (const frame of [...selected].sort((a, b) => a - b)) {
+  for (const frame of selectedFrames) {
     const name = `frame-${String(frame).padStart(6, "0")}.png`;
-    await exec(
-      "ffmpeg",
-      [
-        "-v",
-        "error",
-        "-y",
-        "-i",
-        receipt.outputPath,
-        "-vf",
-        `select=eq(n\\,${frame})`,
-        "-frames:v",
-        "1",
-        path.join(directory, name),
-      ],
-      options,
-    );
     frames.push({
       frame,
       file: name,
diff --git a/packages/render-cli/src/observation-frames.mjs b/packages/render-cli/src/observation-frames.mjs
new file mode 100644
index 00000000..647671d8
--- /dev/null
+++ b/packages/render-cli/src/observation-frames.mjs
@@ -0,0 +1,57 @@
+import fs from "node:fs";
+import path from "node:path";
+import { execFile } from "node:child_process";
+import { promisify } from "node:util";
+const exec = promisify(execFile);
+/** Decode selected movie frames once; publish only a complete numbered sequence. */
+export async function extractObservationFrames(movie, directory, frames) {
+  if (
+    frames.some(
+      (frame, i) =>
+        !Number.isSafeInteger(frame) ||
+        frame < 0 ||
+        (i > 0 && frame <= frames[i - 1]),
+    )
+  )
+    throw new Error(
+      "Inspection frames must be sorted unique nonnegative integers",
+    );
+  if (!frames.length) return;
+  const temporary = fs.mkdtempSync(path.join(directory, ".frames-"));
+  try {
+    await exec(
+      "ffmpeg",
+      [
+        "-v",
+        "error",
+        "-i",
+        movie,
+        "-vf",
+        `select=${frames.map((frame) => `eq(n\\,${frame})`).join("+")}`,
+        "-vsync",
+        "0",
+        "-start_number",
+        "0",
+        path.join(temporary, "frame-%06d.png"),
+      ],
+      { maxBuffer: 256 * 1024 * 1024, timeout: 180000 },
+    );
+    const names = fs.readdirSync(temporary).sort();
+    if (
+      names.length !== frames.length ||
+      names.some(
+        (name, i) => name !== `frame-${String(i).padStart(6, "0")}.png`,
+      )
+    )
+      throw new Error(
+        `Decoded inspection frame count ${names.length} differs from requested ${frames.length}`,
+      );
+    for (let i = 0; i < frames.length; i++)
+      fs.renameSync(
+        path.join(temporary, names[i]),
+        path.join(directory, `frame-${String(frames[i]).padStart(6, "0")}.png`),
+      );
+  } finally {
+    fs.rmSync(temporary, { recursive: true, force: true });
+  }
+}
diff --git a/packages/render-cli/src/observation-frames.test.mjs b/packages/render-cli/src/observation-frames.test.mjs
new file mode 100644
index 00000000..4d913ae7
--- /dev/null
+++ b/packages/render-cli/src/observation-frames.test.mjs
@@ -0,0 +1,80 @@
+import { it, expect } from "vitest";
+import fs from "node:fs";
+import os from "node:os";
+import path from "node:path";
+import { execFileSync } from "node:child_process";
+import { extractObservationFrames } from "./observation-frames.mjs";
+
+it("preserves exact sparse decoded pixels and their movie-frame filenames without duplicate frames", async () => {
+  const directory = fs.mkdtempSync(
+    path.join(os.tmpdir(), "observation-frames-"),
+  );
+  try {
+    const movie = path.join(directory, "movie.mkv");
+    execFileSync("ffmpeg", [
+      "-v",
+      "error",
+      "-f",
+      "lavfi",
+      "-i",
+      "testsrc=size=32x32:rate=30:duration=0.3",
+      "-c:v",
+      "ffv1",
+      movie,
+    ]);
+    const selected = [0, 2, 8];
+    await extractObservationFrames(movie, directory, selected);
+    for (const frame of selected) {
+      const expected = path.join(directory, "expected.png");
+      execFileSync("ffmpeg", [
+        "-v",
+        "error",
+        "-y",
+        "-i",
+        movie,
+        "-vf",
+        `select=eq(n\\,${frame})`,
+        "-frames:v",
+        "1",
+        expected,
+      ]);
+      expect(
+        fs.readFileSync(
+          path.join(directory, `frame-${String(frame).padStart(6, "0")}.png`),
+        ),
+      ).toEqual(fs.readFileSync(expected));
+    }
+    expect(
+      fs.readdirSync(directory).filter((name) => name.startsWith("frame-")),
+    ).toHaveLength(3);
+    expect(
+      fs.readdirSync(directory).some((name) => name.startsWith(".frames-")),
+    ).toBe(false);
+    const missing = path.join(directory, "missing");
+    fs.mkdirSync(missing);
+    await expect(
+      extractObservationFrames(movie, missing, [0, 99]),
+    ).rejects.toThrow("differs from requested");
+    expect(fs.readdirSync(missing)).toEqual([]);
+  } finally {
+    fs.rmSync(directory, { recursive: true, force: true });
+  }
+});
+it("refuses ambiguous frame order and cleans a failed decoder's temporary output", async () => {
+  const directory = fs.mkdtempSync(
+    path.join(os.tmpdir(), "observation-frames-invalid-"),
+  );
+  try {
+    for (const frames of [[2, 0], [1, 1], [-1], [0.5]])
+      await expect(
+        extractObservationFrames("missing.mp4", directory, frames),
+      ).rejects.toThrow("sorted unique");
+    await expect(
+      extractObservationFrames("missing.mp4", directory, [0]),
+    ).rejects.toThrow();
+    await extractObservationFrames("missing.mp4", directory, []);
+    expect(fs.readdirSync(directory)).toEqual([]);
+  } finally {
+    fs.rmSync(directory, { recursive: true, force: true });
+  }
+});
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
