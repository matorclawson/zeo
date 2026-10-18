# PR173 measured failure frames — complete current review

Candidate `6f564a7bb5dd3fedc13171fd8a10f344c0218589` against main `6022dda8ecab4ebbe5c2ee9ba6e78e7f0b3c8606`. https://github.com/rodriveracom/ducktyper/pull/173

## Behavior

Observation packets select authored half-open contract windows and carry/cut boundaries, retain ordinary moment/outlier frames, and decode selected PNGs in one ffmpeg pass. This revision also selects numeric failed-check locations: worst displacement/gaze frame, worst slip interval, gesture apices and carry boundary samples, each with adjacent-frame context. The measured-failure budget is a separate 64-frame deduplicated timeline sample. UNKNOWN text is never parsed into invented locations. Measurements remain unchanged.

The actual oscillating-sole packet previously omitted frames1 and3 despite reporting worst interval[0,1] and worst displacement at3. Re-observation adds exactly1,3,4:32→35 PNGs. Existing PNG metadata/digests, all360 decoded-frame hashes and all15 findings are unchanged. The historical repaired movie retains32 PNGs and15PASS. The later fresh72b movie had31 PNGs and is a different receipt; that count is not reassigned to this historical repair. The original walking movie retains46 PNGs,360 hashes and18findings.

## Regression caught and corrected

Intermediate pushed head `7bfc1a9636bc4e08f46d02b7b883ebb1a2065ca3` moved measurement before trace parsing and introduced a temporal-dead-zone ReferenceError. Helper tests and the then-existing full gate missed it. A real production observation caught it before qualification. The current correction parses the trace first and adds a complete packet regression using a real six-frame ffmpeg movie with explicitly synthetic bound trace/IR. That new regression fails before the correction and passes after; it validates observer plumbing, not rendered pose truth. The failed intermediate head and logs remain retained and are not represented as qualified.

Eleven focused tests pass. Corrected full verification initially failed an unrelated Postiz filesystem-watcher 3000ms timeout; isolated watcher rerun and a complete gate rerun pass. Normal pre-push and full combined verification pass. No timeout was increased and no check skipped.

```json
{
  "packet": "df4fa0bc43d5e27d70d6394e5be2204f10f6173ca2bf8946fd752f28574b91df",
  "reference": "15dc7eda7a36a1a7f3db2cbf2cc976b864784910fcb6d1394f24cb253fd5b8e6",
  "selectedFrames": 46,
  "same_png_metadata_and_digests": true,
  "same_all360_hashes": true,
  "same_all18_findings": true
}
```

## Identity and validation limits

Standalone observer `6f564a7bb5dd3fedc13171fd8a10f344c0218589`; standalone frontend `31f03e847c37355c38f1e6d40091c27e7ea4c9d9`; clean local combined code `54b68003aa21dc157990b42dabed44bd3116cc33`. The browser and negative moving-support assessment require the combined backend, which incorporates PR175. This is not a standalone-main backend or hosted qualification. Candidate file byte parity is recorded below. No new movie was rendered for these observer/viewer-only changes: the original bound movie receipts are retained. Numeric captured samples do not qualify natural acting, painted contact, subframe motion, or listening quality. Overall performance qualification remains UNKNOWN. Independent review and exact-head trusted CI remain required.

```json
[
  {
    "case": "negative",
    "originalPacket": "df983777ad5f8277cef3b2ae8439c2bd95b0485ba27b69cc90d1699e7f654965",
    "currentPacket": "c9d2d043ea5753f3f2ee2cc5a616faa2eb6546621c99f110c752391dc545a27e",
    "oldPngCount": 32,
    "newPngCount": 35,
    "addedFrames": [
      1,
      3,
      4
    ],
    "allOriginalPngDigestsAndMetadataIdentical": true,
    "all360FrameHashesIdentical": true,
    "all15FindingsIdentical": true
  },
  {
    "case": "positive",
    "originalPacket": "77836218e2f019f5928a1b1c268a51e1e430ebcb1324679f0706fb5287b66513",
    "currentPacket": "f37d163cd446781fec94c3885ea76ad59800fa97ba97d62c137bd818bd237e3e",
    "oldPngCount": 32,
    "newPngCount": 32,
    "addedFrames": [],
    "allOriginalPngDigestsAndMetadataIdentical": true,
    "all360FrameHashesIdentical": true,
    "all15FindingsIdentical": true
  }
]
```

```json
[
  {
    "file": "packages/render-cli/src/episode-observe.mjs",
    "standaloneBranch": "codex/contract-inspection-frames",
    "sha256": "e031871f92f2380261d1fe80c6024ce1f8904b2db9d1118853e26646c3cff91a",
    "identicalToCombined": true
  },
  {
    "file": "packages/render-cli/src/episode-observe.d.ts",
    "standaloneBranch": "codex/contract-inspection-frames",
    "sha256": "af059be3bc4f98c5f26b4dc209f63e5aa07829cec9fba6e7ded31f5739634bef",
    "identicalToCombined": true
  },
  {
    "file": "packages/render-cli/src/observation-frames.mjs",
    "standaloneBranch": "codex/contract-inspection-frames",
    "sha256": "69543aaa3d6f22396e6184990075599ce911745bc71e3614fc5365f6537a68e8",
    "identicalToCombined": true
  },
  {
    "file": "packages/render-cli/src/observation-packet.test.mjs",
    "standaloneBranch": "codex/contract-inspection-frames",
    "sha256": "55133a36cb431827cbdc5619e8c3d6447e99d6b507920474005672a4ae0bc4e9",
    "identicalToCombined": true
  },
  {
    "file": "apps/studio-web/src/app/components/EvidencePanel.tsx",
    "standaloneBranch": "codex/studio-performance-findings",
    "sha256": "294ac48f6a47afbedbcc4c22a8a2b1faae9323ac1ea8aa89644887f8b6d95c2c",
    "identicalToCombined": true
  },
  {
    "file": "apps/studio-web/src/app/components/EvidencePerformance.tsx",
    "standaloneBranch": "codex/studio-performance-findings",
    "sha256": "d35581c606298f3e15244513ce52f57be7fc285d186cc04cddf9aa6c85f0b972",
    "identicalToCombined": true
  },
  {
    "file": "apps/studio-web/src/app/lib/performance-checks.ts",
    "standaloneBranch": "codex/studio-performance-findings",
    "sha256": "9ac199278a46deb887adf942716d886f97c6be65b39a5ee68ab7fd29c7e97608",
    "identicalToCombined": true
  },
  {
    "file": "apps/studio-web/tests/performance-checks.test.ts",
    "standaloneBranch": "codex/studio-performance-findings",
    "sha256": "106aa41c417459930391741c5d4a8bb545a4af6d76dce658f461e5f7290cc947",
    "identicalToCombined": true
  }
]
```

Measured failures from the actual negative packet:

```json
[
  {
    "id": "ride-left-sole",
    "kind": "stance",
    "momentId": "travel-01",
    "sourceLine": 26,
    "sourcePath": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/walking-contact/content/episodes/991-fixture-moving-support.md",
    "contract": {
      "id": "ride-left-sole",
      "actorRef": "performer",
      "kind": "stance",
      "frames": [
        0,
        60
      ],
      "anchorRef": "left-sole",
      "support": {
        "kind": "bone",
        "actorRef": "platform",
        "boneRef": "root"
      },
      "maxDistancePixels": 0.5,
      "maxSlipPixels": 0.5
    },
    "status": "fail",
    "mode": "support-relative-drift",
    "referencePoint": [
      310,
      784
    ],
    "referenceLocalPoint": [
      -35,
      8
    ],
    "referenceFrame": 0,
    "maximumDistancePixels": 0.39999999999997726,
    "worstFrame": 3,
    "tolerancePixels": 0.5,
    "scope": "Delivery-pixel drift from the first-frame offset carried by the captured support bone; not painted contact, friction or balance",
    "integratedSlipPixels": 4.000000000000455,
    "meanSlipPixelsPerSecond": 2.033898305084977,
    "maximumSlipPixelsPerSecond": 3.9999999999997726,
    "slipDurationSeconds": 1.9666666666666666,
    "slipTolerancePixels": 0.5,
    "worstSlipFrames": [
      0,
      1
    ],
    "slipScope": "Discrete captured anchor path length in delivery pixels; moving support advects the previous anchor to the next frame. No subframe or painted-contact claim",
    "frames": [
      0,
      59
    ]
  },
  {
    "id": "ride-right-sole",
    "kind": "stance",
    "momentId": "travel-01",
    "sourceLine": 26,
    "sourcePath": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/walking-contact/content/episodes/991-fixture-moving-support.md",
    "contract": {
      "id": "ride-right-sole",
      "actorRef": "performer",
      "kind": "stance",
      "frames": [
        0,
        60
      ],
      "anchorRef": "right-sole",
      "support": {
        "kind": "bone",
        "actorRef": "platform",
        "boneRef": "root"
      },
      "maxDistancePixels": 0.5,
      "maxSlipPixels": 0.5
    },
    "status": "fail",
    "mode": "support-relative-drift",
    "referencePoint": [
      450,
      784
    ],
    "referenceLocalPoint": [
      35,
      8
    ],
    "referenceFrame": 0,
    "maximumDistancePixels": 0.39999999999997726,
    "worstFrame": 3,
    "tolerancePixels": 0.5,
    "scope": "Delivery-pixel drift from the first-frame offset carried by the captured support bone; not painted contact, friction or balance",
    "integratedSlipPixels": 4,
    "meanSlipPixelsPerSecond": 2.0338983050847457,
    "maximumSlipPixelsPerSecond": 3.9999999999997726,
    "slipDurationSeconds": 1.9666666666666666,
    "slipTolerancePixels": 0.5,
    "worstSlipFrames": [
      0,
      1
    ],
    "slipScope": "Discrete captured anchor path length in delivery pixels; moving support advects the previous anchor to the next frame. No subframe or painted-contact claim",
    "frames": [
      0,
      59
    ]
  }
]
```

## Reproduction and retained evidence

`npx dt verify` on each standalone branch and the combined branch; ordinary git push hooks; observer focused tests under packages/render-cli/src; UI tests under apps/studio-web/tests/performance-checks.test.ts. Re-observe exact receipts for991 movies20260921063252 and20260921063351 using `dt episode-observe --episode=991-fixture-moving-support --receipt=<receipt.json> --json`. Local logs and PNGs are retained under `SA_Media/recon/overnight-20260921/failure-navigation/`. Original media and generated PCM are not embedded in this document.

## Complete standalone candidate patch

```diff
diff --git a/docs/EPISODE_OBSERVATION.md b/docs/EPISODE_OBSERVATION.md
index e32e88cf..6ea8c204 100644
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
 
@@ -324,3 +340,11 @@ as source-linked numeric findings under `performance[].contracts`. See
 [Coordinated performance study](COORDINATED_PERFORMANCE.md) for the discrete-frame
 contract, reproduction and injected-violation evidence. Unasserted semantics and
 overall natural-acting/paint qualification remain UNKNOWN.
+
+Failed authored checks add their measured worst-displacement/slip frames,
+stress apex frames, or carry boundary frames plus one adjacent frame on each
+side to inspection selection. This separate budget is capped at64 frames,
+spread across the sorted timeline, in addition to declared-window and existing
+samples. No measurements are recomputed for selection; UNKNOWN reasons do not
+produce invented frame numbers. Large failure sets may exceed this inspection
+budget; the full numeric findings remain in the packet.
diff --git a/packages/render-cli/src/episode-observe.d.ts b/packages/render-cli/src/episode-observe.d.ts
index c2f1851e..18815465 100644
--- a/packages/render-cli/src/episode-observe.d.ts
+++ b/packages/render-cli/src/episode-observe.d.ts
@@ -63,3 +63,27 @@ export function temporalCandidates(distances: number[]): {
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
+
+/** Bounded measured-failure frames plus immediate movie-frame context. */
+export function performanceViolationFrames(
+  performance: ObservationPacket["performance"],
+  frameCount: number,
+  limit?: number,
+): number[];
diff --git a/packages/render-cli/src/episode-observe.mjs b/packages/render-cli/src/episode-observe.mjs
index a91eccff..174c1089 100644
--- a/packages/render-cli/src/episode-observe.mjs
+++ b/packages/render-cli/src/episode-observe.mjs
@@ -1,3 +1,4 @@
+import { extractObservationFrames } from "./observation-frames.mjs";
 import { observeFailedEpisode } from "./render-failure.mjs";
 import { fileURLToPath } from "node:url";
 import { measurePerformance } from "./performance-observation.mjs";
@@ -43,6 +44,112 @@ export function compareFrameHashes(before, after) {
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
+  return boundedFrames(selected, limit);
+}
+function boundedFrames(selected, limit) {
+  const frames = [...selected].sort((a, b) => a - b);
+  // Spread a bounded extraction budget across the full timeline, preserving ends.
+  return frames.length <= limit
+    ? frames
+    : Array.from(
+        { length: limit },
+        (_, i) => frames[Math.round((i * (frames.length - 1)) / (limit - 1))],
+      );
+}
+/** Select measured numeric violations, with adjacent movie-frame context. */
+export function performanceViolationFrames(
+  performance,
+  frameCount,
+  limit = 64,
+) {
+  if (
+    !Number.isSafeInteger(frameCount) ||
+    frameCount < 1 ||
+    !Number.isSafeInteger(limit) ||
+    limit < 2
+  )
+    throw new Error("Invalid violation frame grid or limit");
+  const selected = new Set();
+  const array = (value) => (Array.isArray(value) ? value : []);
+  for (const finding of performance.flatMap((group) => group.contracts ?? [])) {
+    if (finding.status !== "fail") continue;
+    const frames = [
+      finding.worstFrame,
+      ...array(finding.worstSlipFrames),
+      ...array(finding.kind === "gesture-stress" ? finding.apexFrames : null),
+      ...array(finding.kind === "carry" ? finding.frames : null),
+    ];
+    for (const frame of frames)
+      addViolationContext(selected, frame, frameCount);
+  }
+  return boundedFrames(selected, limit);
+}
+function addViolationContext(selected, frame, frameCount) {
+  if (!Number.isSafeInteger(frame) || frame < 0 || frame >= frameCount) return;
+  for (const nearby of [frame - 1, frame, frame + 1])
+    if (nearby >= 0 && nearby < frameCount) selected.add(nearby);
+}
 async function buildObservation({
   receiptPath,
   episode,
@@ -173,6 +280,7 @@ async function buildObservation({
     JSON.stringify(
       [
         "episode-observe.mjs",
+        "observation-frames.mjs",
         "performance-observation.mjs",
         "performance-contracts.mjs",
       ].map((name) => [
@@ -286,6 +394,12 @@ async function buildObservation({
         };
       });
   }
+  const trace = fs
+    .readFileSync(path.join(receipt.directory, receipt.trace.file), "utf8")
+    .trim()
+    .split("\n")
+    .map((line) => JSON.parse(line));
+  const performance = measurePerformance(trace, fps, ir);
   const selected = new Set([0, frameCount - 1]);
   for (const moment of moments) {
     for (const time of [
@@ -304,26 +418,16 @@ async function buildObservation({
       selected.add(frame);
     }
   }
+  for (const frame of performanceInspectionFrames(moments, fps, frameCount))
+    selected.add(frame);
+  for (const frame of performanceViolationFrames(performance, frameCount))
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
@@ -369,11 +473,6 @@ async function buildObservation({
       plane: "decoded-output-transcoded-excerpt",
     });
   }
-  const trace = fs
-    .readFileSync(path.join(receipt.directory, receipt.trace.file), "utf8")
-    .trim()
-    .split("\n")
-    .map((line) => JSON.parse(line));
   const packet = {
     schemaVersion: "ducktyper-episode-observation/1",
     analyzerDigest,
@@ -408,7 +507,7 @@ async function buildObservation({
         "audio stem attribution",
       ],
     },
-    performance: measurePerformance(trace, fps, ir),
+    performance,
     resolved: trace.filter((record) => selected.has(record.frame)),
   };
   // Re-verify after analysis so a concurrent output/trace replacement cannot produce a success packet.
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
diff --git a/packages/render-cli/src/observation-packet.test.mjs b/packages/render-cli/src/observation-packet.test.mjs
new file mode 100644
index 00000000..74ba9584
--- /dev/null
+++ b/packages/render-cli/src/observation-packet.test.mjs
@@ -0,0 +1,120 @@
+import { it, expect } from "vitest";
+import fs from "node:fs";
+import os from "node:os";
+import path from "node:path";
+import { execFileSync } from "node:child_process";
+import { observeEpisode } from "./episode-observe.mjs";
+import { fileDigest, writeRenderReceipt } from "./observation.mjs";
+
+it("builds a whole packet from bound media and trace before selecting measured failure frames", async () => {
+  const directory = fs.mkdtempSync(
+    path.join(os.tmpdir(), "observation-packet-"),
+  );
+  try {
+    const outputPath = path.join(directory, "fixture.mp4");
+    execFileSync("ffmpeg", [
+      "-v",
+      "error",
+      "-f",
+      "lavfi",
+      "-i",
+      "color=c=white:s=16x16:r=30:d=0.2",
+      "-c:v",
+      "libx264",
+      outputPath,
+    ]);
+    // Synthetic bound trace exercises the observer, not renderer/paint qualification.
+    const trace = Array.from({ length: 6 }, (_, frame) => ({
+      frame,
+      entity: "articulated:moment",
+      data: {
+        resolved: {
+          actors: [
+            {
+              id: "actor",
+              anchors: { sole: [frame === 1 ? 2 : 0, 0] },
+              boneMatrices: { root: [1, 0, 0, 1, 0, 0] },
+            },
+          ],
+        },
+      },
+    }));
+    fs.writeFileSync(
+      path.join(directory, "trace.ndjson"),
+      trace.map((row) => JSON.stringify(row)).join("\n") + "\n",
+    );
+    const ir = {
+      moments: [
+        {
+          id: "moment",
+          startMs: 0,
+          endMs: 200,
+          durationMs: 200,
+          sourceLine: 42,
+          articulated: {
+            production: {
+              actors: [
+                { id: "actor", rig: { bones: [{ id: "root", parent: null }] } },
+              ],
+            },
+            performance: [
+              {
+                id: "plant",
+                kind: "stance",
+                actorRef: "actor",
+                anchorRef: "sole",
+                support: "first-frame",
+                frames: [0, 6],
+                maxDistancePixels: 0.5,
+              },
+            ],
+          },
+        },
+      ],
+      stageTimeline: [],
+      audioTimeline: [],
+    };
+    fs.writeFileSync(
+      path.join(directory, "episode.ir.json"),
+      JSON.stringify(ir),
+    );
+    writeRenderReceipt(directory, {
+      exitStatus: 0,
+      runId: "synthetic",
+      episode: "fixture",
+      outputPath,
+      trace: {
+        file: "trace.ndjson",
+        digest: fileDigest(path.join(directory, "trace.ndjson")),
+        fps: 30,
+        frameCount: 6,
+      },
+      ir: {
+        file: "episode.ir.json",
+        digest: fileDigest(path.join(directory, "episode.ir.json")),
+      },
+    });
+    const packet = await observeEpisode({
+      episode: "fixture",
+      receiptPath: path.join(directory, "receipt.json"),
+    });
+    expect(packet.hashes).toHaveLength(6);
+    expect(packet.performance[0].contracts[0]).toMatchObject({
+      status: "fail",
+      worstFrame: 1,
+      maximumDistancePixels: 2,
+    });
+    const frame = packet.frames.find((frame) => frame.frame === 1);
+    expect(frame).toMatchObject({ momentId: "moment", sourceLine: 42 });
+    expect(frame.digest).toBe(
+      fileDigest(path.join(packet.directory, frame.file)),
+    );
+    expect(packet.analysis.performanceQualification).toBe("UNKNOWN");
+    expect(fs.existsSync(path.join(packet.directory, "packet.json"))).toBe(
+      true,
+    );
+    expect(fs.existsSync(path.join(directory, ".observe.lock"))).toBe(false);
+  } finally {
+    fs.rmSync(directory, { recursive: true, force: true });
+  }
+}, 30_000);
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
diff --git a/packages/render-cli/src/performance-violation-frames.test.mjs b/packages/render-cli/src/performance-violation-frames.test.mjs
new file mode 100644
index 00000000..32ba360b
--- /dev/null
+++ b/packages/render-cli/src/performance-violation-frames.test.mjs
@@ -0,0 +1,59 @@
+import { expect, it } from "vitest";
+import { performanceViolationFrames } from "./episode-observe.mjs";
+const select = (contracts, count = 120, limit) =>
+  performanceViolationFrames([{ contracts }], count, limit);
+it("includes measured displacement and slip intervals absent from window midpoints", () => {
+  expect(
+    select([
+      {
+        kind: "stance",
+        status: "fail",
+        worstFrame: 3,
+        worstSlipFrames: [0, 1],
+      },
+    ]),
+  ).toEqual([0, 1, 2, 3, 4]);
+});
+it("uses global gaze, stress apex and carry frames with clipped context", () => {
+  expect(
+    select([
+      { kind: "gaze", status: "fail", worstFrame: 60 },
+      { kind: "gesture-stress", status: "fail", apexFrames: [65, 66] },
+      { kind: "carry", status: "fail", frames: [116, 117, 118, 119] },
+    ]),
+  ).toEqual([59, 60, 61, 64, 65, 66, 67, 115, 116, 117, 118, 119]);
+});
+it("does not invent failure locations from unknown, passing or malformed evidence", () => {
+  expect(
+    select([
+      { kind: "stance", status: "pass", worstFrame: 3 },
+      {
+        kind: "stance",
+        status: "unknown",
+        worstFrame: 5,
+        reason: "Missing capture at frame 5",
+      },
+      { kind: "cut", status: "not-applicable", frames: [0, 10] },
+      {
+        kind: "stance",
+        status: "fail",
+        worstFrame: NaN,
+        worstSlipFrames: [-1, 120, 0.5, "7"],
+      },
+    ]),
+  ).toEqual([]);
+});
+it("deduplicates and spreads a bounded budget without dropping the timeline ends", () => {
+  const contracts = Array.from({ length: 100 }, (_, i) => ({
+    kind: "gaze",
+    status: "fail",
+    worstFrame: i * 10,
+  }));
+  const frames = select([...contracts, ...contracts], 1000, 8);
+  expect(frames).toHaveLength(8);
+  expect(new Set(frames).size).toBe(8);
+  expect(frames[0]).toBe(0);
+  expect(frames.at(-1)).toBe(991);
+  expect(() => select([], 0)).toThrow();
+  expect(() => select([], 100, 1)).toThrow();
+});
```
