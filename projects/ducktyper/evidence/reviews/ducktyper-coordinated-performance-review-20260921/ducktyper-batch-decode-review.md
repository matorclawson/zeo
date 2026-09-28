# Batch decoding of observation stills

PR: https://github.com/rodriveracom/ducktyper/pull/174

Head: 027e77da288830437e8135a1b243b2dcdf9af654
Base: 6022dda8ecab4ebbe5c2ee9ba6e78e7f0b3c8606

The observation command decoded the same movie once for each selected PNG. Extract all selected frames in one pass with frame synchronization disabled, verify the complete output sequence, then publish filenames using the original movie frame numbers. Missing requested frames fail and temporary files are cleaned. Extractor bytes participate in packet identity.

Validation: full dt verify and two real-ffmpeg tests passed, including sparse-frame byte parity, missing-frame refusal and cleanup. Re-analysis of the retained walking movie preserves all 17 PNGs, 360 frame hashes and 18 contract findings. A separate three-run, 46-frame extraction probe measured 0.86–0.91s versus 8.27–9.92s with identical PNG digests; this is local extraction time, not an end-to-end SLO.

## Evidence and boundaries

The production movie is the clean PR171 render 992-fixture-walking-contact/20260921045718; no new render is claimed. This branch starts from main and retains the existing 17-frame selection. PR173 independently adds contract-window samples. The 46-frame probe uses PR173's retained selection but calls ffmpeg directly to measure only the extraction stage, with the same select/no-sync arguments; it does not claim that both PRs are merged or full-command timing. Three sequential warm-host runs per method, concurrent local/CI activity and one movie; no percentile/SLO inference. An initial probe accessed a nonexistent raw-receipt outputPath field and failed before decoding; corrected probe resolves receipt.output.file. No failed attempt is counted as a timing.

Tests synthesize a nine-frame testsrc FFV1 movie, select sparse frames 0,2,8 and compare each PNG against separate decoding. Out-of-range frame 99 refuses before publication and leaves no partial PNGs. Unsorted/duplicate/noninteger/negative requests refuse; decoder failure cleans temporary state. Empty selection is a no-op. There is no new source authoring or rendering behavior.

Local evidence: SA_Media/recon/overnight-20260921/batch-decode and inspection-frames/{batch,separate}-decode-probe.json. These paths do not expose pixels remotely. The new analyzer digest changes packet identity even when pixels are identical. Normal pre-push checks passed. Hosted CI and independent approval pending.

## Production parity
```json
{
  "old_packet": "6d0d5194197eeed7eb6e9a6f0b316ec6f0cde53d9b5a3a2ea8ed9310f8a97a2f",
  "new_packet": "12773e12a650b34728232e617fcea285b7b23c8f25eb5b252471d9b95d82f5c0",
  "frame_count": 17,
  "same_frames_and_png_digests": true,
  "same_movie_hashes": true,
  "same_performance": true
}
```

## Extraction probes
```json
{
  "movie": "/Users/rodbot/Documents/SA_Media/renders/zero-employee/episodes/992-fixture-walking-contact/20260921045718/992-fixture-walking-contact_1x1_social_articulated-experimental.mp4",
  "packet": "f11fc91aa3b391c887721014ae8465a889c2ca21d6d77343a5851ea3adfe709c",
  "batch_runs": [
    {
      "seconds": 0.8589902909006923,
      "frames": 46,
      "all_png_digests_identical": true
    },
    {
      "seconds": 0.9093051250092685,
      "frames": 46,
      "all_png_digests_identical": true
    },
    {
      "seconds": 0.891509999986738,
      "frames": 46,
      "all_png_digests_identical": true
    }
  ]
}

{
  "movie": "/Users/rodbot/Documents/SA_Media/renders/zero-employee/episodes/992-fixture-walking-contact/20260921045718/992-fixture-walking-contact_1x1_social_articulated-experimental.mp4",
  "packet": "f11fc91aa3b391c887721014ae8465a889c2ca21d6d77343a5851ea3adfe709c",
  "separate_runs": [
    {
      "seconds": 8.271134875016287,
      "frames": 46,
      "all_png_digests_identical": true
    },
    {
      "seconds": 8.639230290893465,
      "frames": 46,
      "all_png_digests_identical": true
    },
    {
      "seconds": 9.915622708154842,
      "frames": 46,
      "all_png_digests_identical": true
    }
  ]
}
```

## Complete patch
```diff
commit 027e77da288830437e8135a1b243b2dcdf9af654
Author:     Mator Clawson <mator@aiautomators.club>
AuthorDate: Mon Sep 21 05:21:46 2026 +0100
Commit:     Mator Clawson <mator@aiautomators.club>
CommitDate: Mon Sep 21 05:21:46 2026 +0100

    Decode observation stills in one pass

diff --git a/docs/EPISODE_OBSERVATION.md b/docs/EPISODE_OBSERVATION.md
index e32e88cf..df8968a8 100644
--- a/docs/EPISODE_OBSERVATION.md
+++ b/docs/EPISODE_OBSERVATION.md
@@ -18,7 +18,10 @@ and explicit unknown/not-run checks. Frame candidates use downsampled 96×96
 luma and a median/MAD threshold; small local defects can escape that heuristic.
 Full-sequence reference comparison checks every frame. Neither comparison is
 an aesthetic verdict. Reveal-aware hold selection is shared with the existing
-midpoint command.
+midpoint command. Selected PNGs are extracted in one decoding pass with frame
+synchronization disabled, then mapped from extraction order to actual movie-frame
+filenames. Missing requested frames refuse the packet; partial temporary files are
+removed. The extractor's bytes participate in the analyzer digest.
 
 ## Binding and trace
 
diff --git a/packages/render-cli/src/episode-observe.mjs b/packages/render-cli/src/episode-observe.mjs
index a91eccff..1c85036a 100644
--- a/packages/render-cli/src/episode-observe.mjs
+++ b/packages/render-cli/src/episode-observe.mjs
@@ -1,3 +1,4 @@
+import { extractObservationFrames } from "./observation-frames.mjs";
 import { observeFailedEpisode } from "./render-failure.mjs";
 import { fileURLToPath } from "node:url";
 import { measurePerformance } from "./performance-observation.mjs";
@@ -173,6 +174,7 @@ async function buildObservation({
     JSON.stringify(
       [
         "episode-observe.mjs",
+        "observation-frames.mjs",
         "performance-observation.mjs",
         "performance-contracts.mjs",
       ].map((name) => [
@@ -305,25 +307,11 @@ async function buildObservation({
     }
   }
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

```
