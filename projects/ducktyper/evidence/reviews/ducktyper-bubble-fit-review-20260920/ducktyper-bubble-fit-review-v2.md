# Ducktyper bubble-fit diagnostics and opening repair — review v2

Bound to `eff4fa37ad5f8a225e513584f093b5931f28b0de` on `codex/bubble-fit-diagnostics`, base `bb1900cb7242b66a6db17e0a3820efff3a112e32`.

The real 9:16 episode now renders. **This is a diagnostic and opening-staging repair, not all-five-profile or artistic acceptance.** The matrix exposed pre-existing later failures in 4:5 and square, and an unsupported horizontal delivery contract. Those remain open. The complete patch follows this explanation in the same Markdown file.

## Diagnosis before repair

Commit `32d3e04a31662a182e2fe87462bc1d46964de2ac` adds structured diagnostics without changing the candidate search or acceptance limits. Before any source repair, production run `20260920153518` reproduced frame 18 / `hook-01` / source line 72. The renderer's error survived the real Remotion process boundary into the digest-bound failure log and `dt episode-observe` packet.

Seven widths (432, 408, 384, 360, 336, 312, 288 px) all failed only tail reach, each by **12.886 px**. At authored size `lg`, Mator occupies 432×432 px; moving the speech body clear leaves a 101.011 px anchor gap against the existing 88.125 px limit including tolerance. The candidate contours otherwise clear the viewport, head and obstacles. Changing wrap width does not resolve this fixed gap. This establishes infeasibility of the selected staging under the current constraints, not a proof that every possible scene layout is infeasible.

The repair is one authored line: opening Mator `size: lg` → `size: md`. No per-episode, per-moment or per-ratio branch was added to the fitter. No font, reach, collision or containment limit was relaxed. The CTA's separate `lg` character remains unchanged.

## What the diagnostic means

`failure.bubbleFit` carries the input, safe rectangle, hard rectangles, candidate widths, stage of rejection and pixel deficits. Studio presents it in an expandable section beside the failed-run/source jump. Original renderer logs remain available. Truncated/malformed diagnostic transport yields null.

- Viewport: flattened baked contour including tail, checked against an inset reserving camera/outline/stroke budgets. **Not decoded painted support.**
- Speaker body: expanded body box, with the tail allowed to address its speaker.
- Head and other obstacles: actual contour polygon intersection, without a separate stroke expansion.
- Overflow and reach excess: direct pixel deficits.
- Collision: conservative AABB axis-separation bound after polygon intersection; not exact polygon penetration and not an automatically valid correction.
- An early size rejection has size deficits only; unexecuted placement checks are not claimed.

## Five delivery rows, honest outcomes

The matrix comes from org painted-bounds SOW-02. Source-backed tests compile current authored Markdown and call the real dispatcher/obstacle math at every frame. A separate survey uses the exact successful run's materialized IR (996 content frames); its comparison changes only the opening entrance back to `lg`. This is layout regression evidence, not five independent production renders.

| Target | Geometry | Original failed content frames | Repaired failed content frames | Disposition |
|---|---|---:|---:|---|
| YouTube vertical | 1080×1920 | 70 | 0 | Full production render completed |
| Instagram Reels | 1080×1920 | 70 | 0 | Same geometry; platform safe-zone qualification not claimed |
| LinkedIn feed | 1080×1350 | 688 | 618 | Opening fixed; explain-01 through explain-04 still fail |
| Square social | 1080×1080 | 768 | 698 | Opening fixed; intro-01 and explain-01 through explain-04 still fail |
| YouTube horizontal | 1920×1080 | unsupported | unsupported | Episode CLI / AspectRatio / dimensionsFor do not expose 16x9 |

The regression asserts no new failure frame or failed-constraint set on supported profiles. The horizontal row asserts the current unsupported contract; **a passing test for that refusal is not a passing horizontal render**. An exploratory forced-string fallback was rejected as qualification evidence.

## Render and observation

- Successful run: `20260920154429`; 1,117 frames at 30 fps, including outro.
- Movie SHA-256: `sha256:b5f3da9332f1d76a0da6dc8de05f0f41b2b2d6fafbbcb1706faa903feeaf4d4f`.
- Receipt: `$SA_MEDIA_ROOT/renders/zero-employee/episodes/001-memory-architecture/20260920154429/receipt.json`.
- Observation: same directory, `observations/48fd745514de648433bdda65e39b06f6562bf972777956cab66486734ea1bc87/packet.json`.
- Render identity: diagnostic commit `32d3e04a...` plus the recorded dirty-worktree digest `sha256:b40b65fc002c158355cdd407bbebf28c38f1d57c645869414ea44cb15699c2f9`. This was the authored-repair candidate, not a claimed clean render of the final review commit. Later changes wire tests and document evidence.
- All 1,117 decoded frames hashed; representative stills and per-moment clips retained, plus decoded audio.
- Inspected decoded stills: frame 18 (previous failure), 59, 178, 382, 638, 867 and 1116. Opening text is readable and inside frame; no artistic approval inferred.
- Remaining visual findings: whisper tail crosses Quackster's hat at frame 867; substantial unused vertical space; actual painted head/tail clearance needs qualification, including the opening crown contact. These are not solved by the source-size change.
- Final mix: FFmpeg loudnorm measured −18.54 LUFS, −4.16 dBTP, 5.70 LU range. All eight speech intervals have nonzero mix energy, which cannot attribute speech or prove intelligibility. The model session cannot accept audio input (attempted playback-to-model was rejected), so **listening/intelligibility is not performed**.
- Correction to the advisory note: current observation code lists `painted bounds` as missing. Decoded hashes and manual still inspection are not an automated edge-containment verdict. No such qualification is claimed.

## Studio browser inspection

A real local Studio server and Playwright opened the exact failed run through
`/episodes/001-memory-architecture`, selected Evidence, inspected the run and
expanded the diagnostic. The browser read back all seven attempts and the
12.886 px tail deficit. There were zero page errors; screenshots at 1440×1000
and 390×844 are retained locally. The server and browser were shut down afterward.

This proves the diagnostic reaches the operator surface. It does not prove
usability: the compact view is visibly cramped, with clipped tabs/controls and a
narrow source editor beside the evidence pane. The selected-moment card also
continues to show estimated live timing beneath exact historical render evidence.
Those are concrete inputs to the next shared-context/responsiveness Studio slice.

## Validation and CI

Diagnostic-only `dt verify`: PASS, followed by separate diagnostic commit. Repair `dt verify`: PASS. Focused diagnostic tests pass; all 41 tests in the episode package pass, including five matrix tests. Content lint and commit hooks pass. The episode package previously printed a no-tests message; `npm test` now runs its existing and new Vitest suites, so the regression participates in the repository gate and hosted CI. Only the brand YAML bundler injection is supplied in the matrix test; placement and obstacle implementations are real.

[PR #165](https://github.com/rodriveracom/ducktyper/pull/165) is ready for independent review. Hosted pipeline 37 passed all nine steps, including the 41 episode tests through the normal gate. Both GitHub checks are SUCCESS. Required `ci/zeo/ducktyper` carries verified signed receipt `d9b5ed3458ad677494b5e103a8f936149e81fcd6f2ea333ba4e42822d455e5fd`, PASSED, exit 0, bound to head `eff4fa37ad5f8a225e513584f093b5931f28b0de` and base `bb1900cb7242b66a6db17e0a3820efff3a112e32`. The installed receipt reader verified the signature, request and log digest. No policy limit or required check was weakened. The PR was marked ready because the runtime publisher excludes drafts; this is code-review readiness, not closure of the delivery-profile conditions. Independent approval/elder acceptance is still pending; no merge was performed.

## Reproduce

```sh
npm test -w @sa/comic-primitives
npm test -w @sa/render-cli
npm test -w @sa/comic-episodes
npx dt verify
npx dt episode-render --episode=001-memory-architecture --ratio=9x16 --quality=social
npx dt episode-observe --episode=001-memory-architecture --receipt=<exact-run>/receipt.json --json
```

Local evidence directory: `$SA_MEDIA_ROOT/recon/bubble-fit-20260920/`. Binaries, renderer props and vault media are not committed. The review includes the actual diagnostic below, then the complete source patch. Broader #721 work, the remaining delivery layouts, painted-output qualification and listening remain open; the connected Studio journey and articulated acting scene are separate follow-ups.

## Actual pre-repair diagnostic

```json
{
  "code": "PAINT_CONTAINMENT_NO_SOLUTION",
  "schemaVersion": 1,
  "geometry": "flattened-baked-contour-with-tail",
  "paintedSupportQualified": false,
  "strokePolicy": "Viewport inset reserves organic ring, wobble and full stroke width; contour is not decoded painted support. Speaker body uses ring + wobble + half stroke expansion. Head/obstacle contour checks do not expand the stroke.",
  "input": {
    "rect": {
      "x": 216,
      "y": 869.6399999999999,
      "w": 432,
      "h": 98.52
    },
    "tailDir": "down-left",
    "tailAnchorX": 280.8,
    "tailAnchorY": 1024.1599999999999,
    "maxW": 432,
    "fontSize": 27,
    "text": "It forgot about the ticket from yesterday.",
    "headHard": {
      "x": 64.8,
      "y": 1028.1599999999999,
      "w": 432,
      "h": 354.24
    },
    "frame": {
      "x": 0,
      "y": 0,
      "w": 1080,
      "h": 1920
    },
    "characterBoxes": [],
    "speakerBodyBox": {
      "x": 64.8,
      "y": 950.3999999999999,
      "w": 432,
      "h": 432
    },
    "obstacleBoxes": [
      {
        "x": 54,
        "y": 115.19999999999999,
        "w": 311.68166666666673,
        "h": 107.5
      },
      {
        "x": 0,
        "y": 0,
        "w": 1080,
        "h": 8
      },
      {
        "x": 0,
        "y": 1912,
        "w": 1080,
        "h": 8
      },
      {
        "x": 0,
        "y": 0,
        "w": 8,
        "h": 1920
      },
      {
        "x": 1072,
        "y": 0,
        "w": 8,
        "h": 1920
      }
    ]
  },
  "safe": {
    "x": 158.1,
    "y": 66.9,
    "w": 763.8,
    "h": 1786.2
  },
  "hardRectangles": [
    {
      "id": "head-hard",
      "box": {
        "x": 64.8,
        "y": 1028.1599999999999,
        "w": 432,
        "h": 354.24
      },
      "scope": "contour"
    },
    {
      "id": "obstacle.0",
      "box": {
        "x": 54,
        "y": 115.19999999999999,
        "w": 311.68166666666673,
        "h": 107.5
      },
      "scope": "contour"
    },
    {
      "id": "obstacle.1",
      "box": {
        "x": 0,
        "y": 0,
        "w": 1080,
        "h": 8
      },
      "scope": "contour"
    },
    {
      "id": "obstacle.2",
      "box": {
        "x": 0,
        "y": 1912,
        "w": 1080,
        "h": 8
      },
      "scope": "contour"
    },
    {
      "id": "obstacle.3",
      "box": {
        "x": 0,
        "y": 0,
        "w": 8,
        "h": 1920
      },
      "scope": "contour"
    },
    {
      "id": "obstacle.4",
      "box": {
        "x": 1072,
        "y": 0,
        "w": 8,
        "h": 1920
      },
      "scope": "contour"
    },
    {
      "id": "speaker-body",
      "box": {
        "x": 64.8,
        "y": 950.3999999999999,
        "w": 432,
        "h": 432
      },
      "scope": "body"
    }
  ],
  "candidatesTried": 7,
  "attempts": [
    {
      "wrapWidth": 432,
      "fontSize": 27,
      "layoutBox": {
        "x": 226.3487,
        "y": 826.1489999999999,
        "w": 432,
        "h": 98.52
      },
      "contourBounds": {
        "x": 168.88723559027778,
        "y": 803.8718999999999,
        "w": 540.8675144097222,
        "h": 203.75620000000004
      },
      "bodySupportBox": {
        "x": 199.0987,
        "y": 798.8989999999999,
        "w": 486.5,
        "h": 151.5
      },
      "phase": "placed",
      "deficits": [
        {
          "constraint": "tail-reach",
          "deficitPx": 12.885999999999967,
          "measurement": "reach-excess"
        }
      ]
    },
    {
      "wrapWidth": 408,
      "fontSize": 27,
      "layoutBox": {
        "x": 219.6,
        "y": 826.1489999999999,
        "w": 432,
        "h": 98.52
      },
      "contourBounds": {
        "x": 199.28946967592591,
        "y": 811.7370705439814,
        "w": 450.952305324074,
        "h": 193.77212945601843
      },
      "bodySupportBox": {
        "x": 192.35,
        "y": 798.8989999999999,
        "w": 462.5,
        "h": 151.5
      },
      "phase": "placed",
      "deficits": [
        {
          "constraint": "tail-reach",
          "deficitPx": 12.885999999999967,
          "measurement": "reach-excess"
        }
      ]
    },
    {
      "wrapWidth": 384,
      "fontSize": 27,
      "layoutBox": {
        "x": 223.2,
        "y": 826.1489999999999,
        "w": 432,
        "h": 98.52
      },
      "contourBounds": {
        "x": 204.7008625,
        "y": 804.3417730324073,
        "w": 435.3150930555556,
        "h": 205.81082696759256
      },
      "bodySupportBox": {
        "x": 195.95,
        "y": 798.8989999999999,
        "w": 438.5,
        "h": 151.5
      },
      "phase": "placed",
      "deficits": [
        {
          "constraint": "tail-reach",
          "deficitPx": 12.885999999999967,
          "measurement": "reach-excess"
        }
      ]
    },
    {
      "wrapWidth": 360,
      "fontSize": 27,
      "layoutBox": {
        "x": 226.8,
        "y": 826.1489999999999,
        "w": 432,
        "h": 98.52
      },
      "contourBounds": {
        "x": 172.75025555555555,
        "y": 798.3555449074073,
        "w": 474.6411560185185,
        "h": 210.10375509259256
      },
      "bodySupportBox": {
        "x": 199.55,
        "y": 798.8989999999999,
        "w": 414.5,
        "h": 151.5
      },
      "phase": "placed",
      "deficits": [
        {
          "constraint": "tail-reach",
          "deficitPx": 12.885999999999967,
          "measurement": "reach-excess"
        }
      ]
    },
    {
      "wrapWidth": 336,
      "fontSize": 27,
      "layoutBox": {
        "x": 230.4,
        "y": 826.1489999999999,
        "w": 432,
        "h": 98.52
      },
      "contourBounds": {
        "x": 187.5381125,
        "y": 803.5716859374999,
        "w": 425.7143500000001,
        "h": 206.29671406249997
      },
      "bodySupportBox": {
        "x": 203.15,
        "y": 798.8989999999999,
        "w": 390.5,
        "h": 151.5
      },
      "phase": "placed",
      "deficits": [
        {
          "constraint": "tail-reach",
          "deficitPx": 12.885999999999967,
          "measurement": "reach-excess"
        }
      ]
    },
    {
      "wrapWidth": 312,
      "fontSize": 27,
      "layoutBox": {
        "x": 234,
        "y": 826.1489999999999,
        "w": 432,
        "h": 98.52
      },
      "contourBounds": {
        "x": 219.06041440972223,
        "y": 808.3552208912035,
        "w": 347.0251855902778,
        "h": 196.91017910879634
      },
      "bodySupportBox": {
        "x": 206.75,
        "y": 798.8989999999999,
        "w": 366.5,
        "h": 151.5
      },
      "phase": "placed",
      "deficits": [
        {
          "constraint": "tail-reach",
          "deficitPx": 12.885999999999967,
          "measurement": "reach-excess"
        }
      ]
    },
    {
      "wrapWidth": 288,
      "fontSize": 27,
      "layoutBox": {
        "x": 237.60000000000002,
        "y": 826.1489999999999,
        "w": 432,
        "h": 98.52
      },
      "contourBounds": {
        "x": 213.96761521990743,
        "y": 810.9001999999999,
        "w": 323.3357524884259,
        "h": 191.50199999999995
      },
      "bodySupportBox": {
        "x": 210.35000000000002,
        "y": 798.8989999999999,
        "w": 342.5,
        "h": 151.5
      },
      "phase": "placed",
      "deficits": [
        {
          "constraint": "tail-reach",
          "deficitPx": 12.885999999999967,
          "measurement": "reach-excess"
        }
      ]
    }
  ]
}
```

## Complete patch

```diff
diff --git a/apps/studio-web/src/app/components/EvidencePanel.tsx b/apps/studio-web/src/app/components/EvidencePanel.tsx
index 0e04c276..203a62d5 100644
--- a/apps/studio-web/src/app/components/EvidencePanel.tsx
+++ b/apps/studio-web/src/app/components/EvidencePanel.tsx
@@ -153,6 +153,14 @@ export function EvidencePanel({
               Go to failing moment {packet.failure.momentId}
             </button>
           )}
+          {packet.failure.bubbleFit != null && (
+            <details>
+              <summary>Bubble fit constraints and pixel deficits</summary>
+              <pre className="overflow-auto text-xs">
+                {JSON.stringify(packet.failure.bubbleFit, null, 2)}
+              </pre>
+            </details>
+          )}
           <details>
             <summary>Renderer error and partial trace</summary>
             <pre className="overflow-auto text-xs">
diff --git a/content/episodes/001-memory-architecture.md b/content/episodes/001-memory-architecture.md
index f301f84c..55ba0e85 100644
--- a/content/episodes/001-memory-architecture.md
+++ b/content/episodes/001-memory-architecture.md
@@ -86,7 +86,7 @@ into the lesson, Mator into the CTA) are long diagonal glides.
     - id: mator
       variant: confused
       position: bottom-left
-      size: lg
+      size: md
   frameCaption: "Sound familiar?"
 
 - id: hook-02
diff --git a/docs/EPISODE_OBSERVATION.md b/docs/EPISODE_OBSERVATION.md
index a0b914a3..b056384e 100644
--- a/docs/EPISODE_OBSERVATION.md
+++ b/docs/EPISODE_OBSERVATION.md
@@ -155,8 +155,29 @@ A production check on `001-memory-architecture` (9:16) reproduced a
 when the first speech bubble becomes active at 600 ms. All eight voice cache
 entries were available; the failure is in final bubble placement, not absent
 audio. The failed-run packet retains 72 partial records and no completed movie.
-The containment constraint remains enforced. Repairing that layout requires a
-separate geometry regression; this observation slice does not qualify that episode.
+The diagnostic follow-up reproduced that failure before changing placement:
+all seven widths exceeded the tail-reach limit by 12.886 px after clearing the
+432 px speaker body. The authored opening now uses `md` instead of `lg`; the
+fitter's limits are unchanged. A complete 1,117-frame 9:16 production render then
+succeeded (run `20260920154429`), with exact-run observation and decoded frames.
+This is render completion, not artistic or all-profile qualification.
+
+The source-backed regression exercises every frame through the real dispatcher
+for YouTube vertical, Instagram Reels, LinkedIn feed and square social. It checks
+that the opening failure disappears and no later failure is added. Existing
+4:5 failures in `explain-01` through `explain-04`, and square failures in
+`intro-01` plus those four teaching moments, remain unqualified. The fifth target,
+YouTube horizontal, is explicitly unsupported by the current episode ratio
+contract; no fallback is counted as delivery proof. The episode workspace's
+normal `npm test` now runs these and the other dispatcher tests.
+
+Decoded still inspection found the opening bubble readable and inside the frame;
+it also found the whisper tail crossing Quackster's hat at frame 867 and large
+unused vertical areas. Those are remaining visual defects, not fixed by the
+opening-size change. Final-mix measurements are available, but intelligibility
+has not been listened to in this session: its model input cannot receive audio.
+The observer still lists painted bounds as a missing check; decoded-frame hashes
+and visual inspection must not be described as an automated edge-containment gate.
 
 ## Local receipt trust (Steward review R1/R2 and clauses C)
 
@@ -202,3 +223,25 @@ P2 work with encoded integration fixtures; current outliers stay heuristic and
 unknown. Structured bubble-fitter deficits are the next D5 item, not proof of
 paint qualification in this increment. The historical v1 dossier remains a
 verbatim snapshot of the old implementation, including its old counterexamples.
+
+### Bubble-fit failure diagnostics
+
+A failed legacy speech fit carries `PAINT_CONTAINMENT_NO_SOLUTION` with schema
+version 1. `failure.bubbleFit` in the observation packet preserves the original
+fit input, safe rectangle, hard rectangles, attempted wrap widths and per-candidate
+constraints/deficits in pixels. Studio exposes this separately from the error log.
+The transport is the digest-bound renderer log; malformed or truncated diagnostic
+JSON remains null rather than becoming invented evidence.
+
+Viewport deficits measure overflow; tail deficits measure excess over the existing
+reach limit and quantization tolerance. Collision deficits are conservative AABB
+axis-separation bounds after a real polygon intersection, **not** exact polygon
+penetration or a proposed globally feasible correction. Early size rejections
+report size constraints only, before placement. Exhausting this finite width/orbit
+search does not prove all possible authored layouts infeasible.
+
+The viewport check contains the flattened baked contour including its tail, with
+an inset reserving camera motion, organic outline and stroke budgets. It does not
+measure decoded painted support. Speaker-body clearance uses an expanded body
+box; head/other obstacle tests use the contour without a stroke expansion. These
+limits are recorded in the diagnostic and do not close D5 paint qualification.
diff --git a/package-lock.json b/package-lock.json
index edfed4c5..80a2ec10 100644
--- a/package-lock.json
+++ b/package-lock.json
@@ -22553,7 +22553,8 @@
         "@types/react-dom": "^19.0.0",
         "sharp": "^0.33.0",
         "tsx": "^4.0.0",
-        "typescript": "^5.8.3"
+        "typescript": "^5.8.3",
+        "vitest": "^3.2.4"
       },
       "peerDependencies": {
         "react": "^19",
diff --git a/packages/comic-episodes/package.json b/packages/comic-episodes/package.json
index e3c7d673..5bd3bc14 100644
--- a/packages/comic-episodes/package.json
+++ b/packages/comic-episodes/package.json
@@ -14,7 +14,7 @@
     "lint": "eslint . --cache --cache-location ../../node_modules/.cache/eslint",
     "lint:fix": "eslint . --fix --cache --cache-location ../../node_modules/.cache/eslint",
     "lint:ci": "ESLINT_STRICT=1 eslint . --max-warnings=0 --cache --cache-location ../../node_modules/.cache/eslint",
-    "test": "echo \"@sa/comic-episodes: no vitest suite \u2014 see verify:whisper-bubble-text (real-render check, Makefile-wired, same discipline as verify-chrome-presence.mjs)\"",
+    "test": "vitest run",
     "verify:whisper-bubble-text": "node ./scripts/verify-whisper-bubble-text.mjs"
   },
   "dependencies": {
@@ -42,7 +42,8 @@
     "@types/react-dom": "^19.0.0",
     "sharp": "^0.33.0",
     "tsx": "^4.0.0",
-    "typescript": "^5.8.3"
+    "typescript": "^5.8.3",
+    "vitest": "^3.2.4"
   },
   "peerDependencies": {
     "react": "^19",
diff --git a/packages/comic-episodes/src/dispatchers/BubbleDispatcher.deliveryMatrix.test.ts b/packages/comic-episodes/src/dispatchers/BubbleDispatcher.deliveryMatrix.test.ts
new file mode 100644
index 00000000..85bd50bb
--- /dev/null
+++ b/packages/comic-episodes/src/dispatchers/BubbleDispatcher.deliveryMatrix.test.ts
@@ -0,0 +1,114 @@
+import { readFileSync } from "node:fs";
+import { resolve } from "node:path";
+import { beforeAll, expect, it, vi } from "vitest";
+import type { CompiledEpisode } from "@sa/episode-ir";
+import { compile } from "@sa/episode-compiler";
+import { BubbleFitError } from "@sa/comic-primitives/layout/bakeBubble";
+import { isAspectRatio } from "../helpers/ratioToDimensions";
+
+// The production bundler injects raw YAML at this seam. Supply the same
+// committed brand bytes in Node; all placement/obstacle functions remain real.
+vi.mock("virtual-active-brand.brand.yaml", () => ({
+  default: readFileSync(
+    new URL(
+      "../../../../brands/zero-employee/zero-employee.brand.yaml",
+      import.meta.url,
+    ),
+    "utf8",
+  ),
+}));
+import { resolveBubbleLayout } from "./BubbleDispatcher";
+
+const root = resolve(import.meta.dirname, "../../../..");
+let episode: CompiledEpisode;
+beforeAll(async () => {
+  const result = await compile({
+    filePath: resolve(root, "content/episodes/001-memory-architecture.md"),
+    charactersDir: resolve(root, "content/definitions/characters"),
+    now: "2026-09-20T00:00:00.000Z",
+  });
+  expect(result.diagnostics.filter((item) => item.level === "error")).toEqual(
+    [],
+  );
+  if (!result.episode) throw new Error("Episode compilation failed");
+  episode = result.episode;
+});
+
+// Org painted-bounds SOW-02: five delivery targets, four geometries. This
+// regression does not silently bless 16:9 through the legacy fallback.
+const profiles = [
+  { id: "youtube-vertical", ratio: "9x16", width: 1080, height: 1920 },
+  { id: "instagram-reels", ratio: "9x16", width: 1080, height: 1920 },
+  { id: "linkedin-feed", ratio: "4x5", width: 1080, height: 1350 },
+  { id: "square-social", ratio: "1x1", width: 1080, height: 1080 },
+];
+
+function failuresAtEveryFrame(
+  input: CompiledEpisode,
+  profile: (typeof profiles)[number],
+) {
+  if (!isAspectRatio(profile.ratio))
+    throw new Error("Unsupported episode ratio");
+  const failures = new Map<number, string>();
+  const end = Math.max(...input.moments.map((moment) => moment.endMs));
+  for (
+    let frame = 0;
+    frame < Math.ceil((end * input.meta.fps) / 1000);
+    frame++
+  ) {
+    const tMs = (frame * 1000) / input.meta.fps;
+    const moment = input.moments.find(
+      (item) => item.startMs <= tMs && item.endMs > tMs,
+    );
+    try {
+      resolveBubbleLayout({
+        stageTimeline: input.stageTimeline,
+        audioTimeline: input.audioTimeline,
+        tMs,
+        canvasWidth: profile.width,
+        canvasHeight: profile.height,
+        aspectRatio: profile.ratio,
+        fontSize: Math.round(profile.width * 0.025),
+        furniture: moment?.furniture ?? [],
+        props: moment?.props ?? [],
+      });
+    } catch (error) {
+      if (!(error instanceof BubbleFitError)) throw error;
+      failures.set(
+        frame,
+        `${moment?.id}:${[...new Set(error.diagnostic.attempts.flatMap((attempt) => attempt.deficits.map((deficit) => deficit.constraint)))].sort().join(",")}`,
+      );
+    }
+  }
+  return failures;
+}
+
+it.each(profiles)(
+  "$id: opening repair removes failures without adding later failures",
+  (profile) => {
+    const original = structuredClone(episode);
+    const entrance = original.stageTimeline.find(
+      (event) =>
+        event.kind === "characterEntrance" && event.momentId === "hook-01",
+    );
+    if (entrance?.kind !== "characterEntrance")
+      throw new Error("Missing opening entrance");
+    expect(entrance.size).toBe("md");
+    entrance.size = "lg";
+    const before = failuresAtEveryFrame(original, profile);
+    const after = failuresAtEveryFrame(episode, profile);
+    expect(before.get(18)).toContain("tail-reach");
+    expect(after.has(18)).toBe(false);
+    expect(after.size).toBeLessThan(before.size);
+    for (const [frame, failure] of after)
+      expect(before.get(frame)).toBe(failure);
+    if (profile.ratio === "9x16") expect(after.size).toBe(0);
+    // 4:5 / square retain known later source-layout failures; this is a
+    // no-regression assertion, not whole-profile delivery qualification.
+  },
+  60000,
+);
+
+it("youtube-horizontal remains explicitly unsupported by the episode ratio contract", () => {
+  expect(isAspectRatio("16x9")).toBe(false);
+});
diff --git a/packages/comic-episodes/vitest.config.ts b/packages/comic-episodes/vitest.config.ts
index c5ae396a..40d21947 100644
--- a/packages/comic-episodes/vitest.config.ts
+++ b/packages/comic-episodes/vitest.config.ts
@@ -1,12 +1,12 @@
 import { fileURLToPath } from "node:url";
 import { defineConfig } from "vitest/config";
 
-const source = (path: string) =>
-  fileURLToPath(new URL(path, import.meta.url));
+const source = (path: string) => fileURLToPath(new URL(path, import.meta.url));
 
 export default defineConfig({
   resolve: {
     alias: {
+      "@sa/brand": source("../brand/src"),
       "@sa/assets": source("../assets/src"),
       "@sa/core": source("../core/src"),
       "@sa/comic-primitives": source("../comic-primitives/src"),
diff --git a/packages/comic-primitives/src/layout/bakeBubble.test.ts b/packages/comic-primitives/src/layout/bakeBubble.test.ts
index 16fccce4..a4a2a2e1 100644
--- a/packages/comic-primitives/src/layout/bakeBubble.test.ts
+++ b/packages/comic-primitives/src/layout/bakeBubble.test.ts
@@ -387,9 +387,9 @@ describe("RULING-350 §1 — H15 evaluates full baked tail geometry", () => {
     const baked = bakeLegacyBubblePlacement(fitted);
 
     expect(legacyBubbleBodyClearsBoxes(fitted, baked, [speaker])).toBe(true);
-    expect(fitted.tailAnchorY! - (fitted.rect.y + baked.boxH)).toBeLessThanOrEqual(
-      TAIL_REACH_MAX + 0.125,
-    );
+    expect(
+      fitted.tailAnchorY! - (fitted.rect.y + baked.boxH),
+    ).toBeLessThanOrEqual(TAIL_REACH_MAX + 0.125);
   });
 
   it("reports H15 from pass2 when a tail leg crosses head_hard while the nominal body clears", async () => {
@@ -629,3 +629,60 @@ describe("bakeBubble seed-key cross-check against OrganicBubbleBody.tsx's own de
     void TAIL_H; // referenced for documentation parity with the module import
   });
 });
+
+describe("failed fit evidence", () => {
+  it("records every rejected width and identifies hard geometry without changing the input", async () => {
+    const { BubbleFitError } = await import("./bakeBubble");
+    const input = {
+      rect: { x: 400, y: 500, w: 432, h: 100 },
+      tailDir: "down-left" as const,
+      tailAnchorX: 500,
+      tailAnchorY: 700,
+      maxW: 432,
+      fontSize: 28,
+      text: "A blocked bubble.",
+      headHard: { x: 400, y: 800, w: 200, h: 200 },
+      frame: { x: 0, y: 0, w: 1080, h: 1920 },
+      characterBoxes: [],
+      obstacleBoxes: [{ x: 0, y: 0, w: 1080, h: 1920 }],
+    };
+    const before = JSON.stringify(input);
+    let caught: unknown;
+    try {
+      fitLegacySpeechBubblePlacement(input);
+    } catch (error) {
+      caught = error;
+    }
+    expect(caught).toBeInstanceOf(BubbleFitError);
+    const diagnostic = (caught as InstanceType<typeof BubbleFitError>)
+      .diagnostic;
+    expect(diagnostic.candidatesTried).toBe(7);
+    expect(diagnostic.attempts.map((attempt) => attempt.wrapWidth)).toEqual([
+      432, 408, 384, 360, 336, 312, 288,
+    ]);
+    expect(diagnostic.hardRectangles).toContainEqual({
+      id: "obstacle.0",
+      box: input.frame,
+      scope: "contour",
+    });
+    for (const attempt of diagnostic.attempts) {
+      expect(
+        attempt.deficits.find((deficit) => deficit.constraint === "obstacle.0")
+          ?.measurement,
+      ).toBe("axis-separation-bound");
+      expect(
+        attempt.deficits.every(
+          (deficit) =>
+            Number.isFinite(deficit.deficitPx) && deficit.deficitPx >= 0,
+        ),
+      ).toBe(true);
+    }
+    expect(diagnostic.paintedSupportQualified).toBe(false);
+    expect(JSON.stringify(input)).toBe(before);
+    expect(
+      JSON.parse(
+        (caught as Error).message.split("PAINT_CONTAINMENT_NO_SOLUTION ")[1],
+      ),
+    ).toEqual(diagnostic);
+  });
+});
diff --git a/packages/comic-primitives/src/layout/bakeBubble.ts b/packages/comic-primitives/src/layout/bakeBubble.ts
index 9e7d82c4..02bffe43 100644
--- a/packages/comic-primitives/src/layout/bakeBubble.ts
+++ b/packages/comic-primitives/src/layout/bakeBubble.ts
@@ -50,6 +50,35 @@ import {
   translatePolygon,
 } from "./polygon";
 
+import {
+  containmentDeficits,
+  collisionDeficits,
+  type BubbleFitAttempt,
+  type BubbleFitHardRectangle,
+} from "./bubbleFitDiagnostic";
+
+export class BubbleFitError extends Error {
+  constructor(public readonly diagnostic: BubbleFitDiagnostic) {
+    super(
+      `bubble-viewport-containment: PAINT_CONTAINMENT_NO_SOLUTION ${JSON.stringify(diagnostic)}`,
+    );
+    this.name = "BubbleFitError";
+  }
+}
+
+export interface BubbleFitDiagnostic {
+  code: "PAINT_CONTAINMENT_NO_SOLUTION";
+  schemaVersion: 1;
+  geometry: "flattened-baked-contour-with-tail";
+  paintedSupportQualified: false;
+  strokePolicy: string;
+  input: FitLegacySpeechBubbleInput;
+  safe: Box;
+  hardRectangles: BubbleFitHardRectangle[];
+  candidatesTried: number;
+  attempts: BubbleFitAttempt[];
+}
+
 // ── Parse this codebase's OWN emitted `d` grammar back into control points
 //
 // Deliberately narrow (NOT a general SVG path parser): boxOrganicPath's own
@@ -312,9 +341,7 @@ function legacyBubbleBodyBox(
   baked: Pick<BakedBubble, "boxW" | "boxH">,
 ): Box {
   const margin =
-    ORGANIC_RING_MARGIN_PX +
-    WOBBLE_MAX_PX +
-    DEFAULT_BUBBLE_STROKE_WIDTH_PX / 2;
+    ORGANIC_RING_MARGIN_PX + WOBBLE_MAX_PX + DEFAULT_BUBBLE_STROKE_WIDTH_PX / 2;
   return {
     x: placement.rect.x - margin,
     y: placement.rect.y - margin,
@@ -478,35 +505,67 @@ function moveLegacyBubbleBodyAwayFromSpeaker(
   return bakeLegacyBubblePlacement(candidate);
 }
 
-function legacyTailReachesAnchor(
+function legacyTailReach(
   candidate: LegacyBubblePlacementGeometry,
   baked: Pick<BakedBubble, "boxW" | "boxH">,
-): boolean {
+): number {
   if (candidate.tailDir.startsWith("down")) {
     const baseY = candidate.rect.y + baked.boxH;
     const tipY = candidate.tailAnchorY ?? baseY + TAIL_H;
-    return (
-      tipY - baseY <=
-      TAIL_REACH_MAX + LEGACY_TAIL_REACH_QUANTIZATION_TOLERANCE_PX
-    );
+    return tipY - baseY;
   }
   if (candidate.tailDir === "left") {
     const baseX = candidate.rect.x;
     const tipX = candidate.tailAnchorX ?? baseX - TAIL_H;
-    return (
-      baseX - tipX <=
-      TAIL_REACH_MAX + LEGACY_TAIL_REACH_QUANTIZATION_TOLERANCE_PX
-    );
+    return baseX - tipX;
   }
   if (candidate.tailDir === "right") {
     const baseX = candidate.rect.x + baked.boxW;
     const tipX = candidate.tailAnchorX ?? baseX + TAIL_H;
-    return (
-      tipX - baseX <=
-      TAIL_REACH_MAX + LEGACY_TAIL_REACH_QUANTIZATION_TOLERANCE_PX
-    );
+    return tipX - baseX;
   }
-  return true;
+  return 0;
+}
+
+function legacyTailReachDeficit(
+  candidate: LegacyBubblePlacementGeometry,
+  baked: BakedBubble,
+  bodyNeededClearance: boolean,
+): number {
+  return bodyNeededClearance
+    ? Math.max(
+        0,
+        legacyTailReach(candidate, baked) -
+          (TAIL_REACH_MAX + LEGACY_TAIL_REACH_QUANTIZATION_TOLERANCE_PX),
+      )
+    : 0;
+}
+
+function fitHardRectangles(
+  input: FitLegacySpeechBubbleInput,
+): BubbleFitHardRectangle[] {
+  return [
+    { id: "head-hard", box: input.headHard, scope: "contour" },
+    ...input.characterBoxes.map((box, index) => ({
+      id: `character.${index}`,
+      box,
+      scope: "contour" as const,
+    })),
+    ...(input.obstacleBoxes ?? []).map((box, index) => ({
+      id: `obstacle.${index}`,
+      box,
+      scope: "contour" as const,
+    })),
+    ...(input.speakerBodyBox
+      ? [
+          {
+            id: "speaker-body",
+            box: input.speakerBodyBox,
+            scope: "body" as const,
+          },
+        ]
+      : []),
+  ];
 }
 
 /** Reflow and translate a final legacy speech placement until its REAL baked
@@ -533,8 +592,10 @@ export function fitLegacySpeechBubblePlacement(
   const minimumReadableWidth = Math.min(280, safe.w);
   const firstWidth = Math.min(input.maxW, safe.w);
 
+  const attempts: BubbleFitAttempt[] = [];
+  const hardRectangles = fitHardRectangles(input);
   const fontSize = input.fontSize;
-    for (let maxW = firstWidth; maxW >= minimumReadableWidth; maxW -= 24) {
+  for (let maxW = firstWidth; maxW >= minimumReadableWidth; maxW -= 24) {
     const candidate: LegacyBubblePlacementGeometry = {
       ...input,
       maxW,
@@ -546,7 +607,24 @@ export function fitLegacySpeechBubblePlacement(
         ? bakeLegacyBubblePlacement(candidate)
         : reflowLegacyBubbleForMeasuredWidth(input, candidate);
     const bounds = bakedBubbleBounds(baked);
-    if (bounds.w > safe.w || bounds.h > safe.h) continue;
+    if (bounds.w > safe.w || bounds.h > safe.h) {
+      attempts.push({
+        wrapWidth: maxW,
+        fontSize,
+        layoutBox: { ...candidate.rect },
+        contourBounds: bounds,
+        bodySupportBox: legacyBubbleBodyBox(candidate, baked),
+        phase: "size",
+        deficits: (["w", "h"] as const)
+          .filter((axis) => bounds[axis] > safe[axis])
+          .map((axis) => ({
+            constraint: `viewport.size.${axis}`,
+            deficitPx: bounds[axis] - safe[axis],
+            measurement: "overflow",
+          })),
+      });
+      continue;
+    }
 
     // Moving the nominal rect changes the tail's local anchor coordinates,
     // which can change the real baked contour. Iterate the containment
@@ -571,9 +649,14 @@ export function fitLegacySpeechBubblePlacement(
       fittedBounds.y >= safe.y - 1e-6 &&
       fittedBounds.x + fittedBounds.w <= safe.x + safe.w + 1e-6 &&
       fittedBounds.y + fittedBounds.h <= safe.y + safe.h + 1e-6;
+    const tailDeficit = legacyTailReachDeficit(
+      candidate,
+      baked,
+      bodyNeededClearance,
+    );
     if (
       contained &&
-      (!bodyNeededClearance || legacyTailReachesAnchor(candidate, baked)) &&
+      tailDeficit === 0 &&
       bakedBubbleClearsHeadHard(baked, input.headHard) &&
       bakedBubbleClearsBoxes(baked, [
         ...input.characterBoxes,
@@ -595,11 +678,48 @@ export function fitLegacySpeechBubblePlacement(
         },
       };
     }
+    const bodySupportBox = legacyBubbleBodyBox(candidate, baked);
+    attempts.push({
+      wrapWidth: maxW,
+      fontSize,
+      layoutBox: { ...candidate.rect },
+      contourBounds: fittedBounds,
+      bodySupportBox,
+      phase: "placed",
+      deficits: [
+        ...containmentDeficits(fittedBounds, safe),
+        ...collisionDeficits(
+          baked.polygon,
+          fittedBounds,
+          bodySupportBox,
+          hardRectangles,
+        ),
+        ...(tailDeficit > 0
+          ? [
+              {
+                constraint: "tail-reach",
+                deficitPx: tailDeficit,
+                measurement: "reach-excess" as const,
+              },
+            ]
+          : []),
+      ],
+    });
   }
 
-  throw new Error(
-    "bubble-viewport-containment: no wrapped width preserves viewport/head/character constraints",
-  );
+  throw new BubbleFitError({
+    code: "PAINT_CONTAINMENT_NO_SOLUTION",
+    schemaVersion: 1,
+    geometry: "flattened-baked-contour-with-tail",
+    paintedSupportQualified: false,
+    strokePolicy:
+      "Viewport inset reserves organic ring, wobble and full stroke width; contour is not decoded painted support. Speaker body uses ring + wobble + half stroke expansion. Head/obstacle contour checks do not expand the stroke.",
+    input,
+    safe,
+    hardRectangles,
+    candidatesTried: attempts.length,
+    attempts,
+  });
 }
 
 /** Every derived-from-tail term boxOrganicPath needs, resolved EXACTLY the
diff --git a/packages/comic-primitives/src/layout/bubbleFitDiagnostic.test.ts b/packages/comic-primitives/src/layout/bubbleFitDiagnostic.test.ts
new file mode 100644
index 00000000..692b764f
--- /dev/null
+++ b/packages/comic-primitives/src/layout/bubbleFitDiagnostic.test.ts
@@ -0,0 +1,41 @@
+import { expect, it } from "vitest";
+import { containmentDeficits, collisionDeficits } from "./bubbleFitDiagnostic";
+
+it("reports exact viewport overflow in pixels, including translated safe rectangles", () => {
+  expect(
+    containmentDeficits(
+      { x: 8, y: 17, w: 108, h: 106 },
+      { x: 10, y: 20, w: 100, h: 100 },
+    ),
+  ).toEqual([
+    { constraint: "viewport.left", deficitPx: 2, measurement: "overflow" },
+    { constraint: "viewport.top", deficitPx: 3, measurement: "overflow" },
+    { constraint: "viewport.right", deficitPx: 6, measurement: "overflow" },
+    { constraint: "viewport.bottom", deficitPx: 3, measurement: "overflow" },
+  ]);
+});
+
+it("requires polygon intersection before reporting a conservative separation bound", () => {
+  const triangle = [
+    { x: 0, y: 0 },
+    { x: 100, y: 0 },
+    { x: 0, y: 100 },
+  ];
+  const bounds = { x: 0, y: 0, w: 100, h: 100 };
+  expect(
+    collisionDeficits(triangle, bounds, bounds, [
+      {
+        id: "clear-corner",
+        box: { x: 80, y: 80, w: 10, h: 10 },
+        scope: "contour",
+      },
+      { id: "collision", box: { x: 5, y: 5, w: 10, h: 10 }, scope: "contour" },
+    ]),
+  ).toEqual([
+    {
+      constraint: "collision",
+      deficitPx: 15,
+      measurement: "axis-separation-bound",
+    },
+  ]);
+});
diff --git a/packages/comic-primitives/src/layout/bubbleFitDiagnostic.ts b/packages/comic-primitives/src/layout/bubbleFitDiagnostic.ts
new file mode 100644
index 00000000..7d1cac15
--- /dev/null
+++ b/packages/comic-primitives/src/layout/bubbleFitDiagnostic.ts
@@ -0,0 +1,83 @@
+import type { Box } from "../bubble";
+import { polygonsIntersect, type Polygon } from "./polygon";
+
+export interface BubbleFitDeficit {
+  constraint: string;
+  deficitPx: number;
+  /** Collision values are conservative AABB separation distances, not
+   * polygon penetration depths or a promise that moving fixes the layout. */
+  measurement: "overflow" | "axis-separation-bound" | "reach-excess";
+}
+
+export interface BubbleFitAttempt {
+  wrapWidth: number;
+  fontSize: number;
+  layoutBox: Box;
+  contourBounds: Box;
+  bodySupportBox: Box;
+  phase: "size" | "placed";
+  deficits: BubbleFitDeficit[];
+}
+
+export interface BubbleFitHardRectangle {
+  id: string;
+  box: Box;
+  scope: "contour" | "body";
+}
+
+export function containmentDeficits(
+  bounds: Box,
+  safe: Box,
+): BubbleFitDeficit[] {
+  return Object.entries({
+    left: safe.x - bounds.x,
+    top: safe.y - bounds.y,
+    right: bounds.x + bounds.w - safe.x - safe.w,
+    bottom: bounds.y + bounds.h - safe.y - safe.h,
+  })
+    .filter(([, value]) => value > 1e-6)
+    .map(([edge, deficitPx]) => ({
+      constraint: `viewport.${edge}`,
+      deficitPx,
+      measurement: "overflow",
+    }));
+}
+
+export function collisionDeficits(
+  polygon: Polygon,
+  bounds: Box,
+  body: Box,
+  rectangles: BubbleFitHardRectangle[],
+): BubbleFitDeficit[] {
+  const asPolygon = (box: Box): Polygon => [
+    { x: box.x, y: box.y },
+    { x: box.x + box.w, y: box.y },
+    { x: box.x + box.w, y: box.y + box.h },
+    { x: box.x, y: box.y + box.h },
+  ];
+  return rectangles.flatMap(({ id, box, scope }) => {
+    const support = scope === "body" ? body : bounds;
+    if (
+      !polygonsIntersect(
+        scope === "body" ? asPolygon(body) : polygon,
+        asPolygon(box),
+      )
+    )
+      return [];
+    return [
+      {
+        constraint: id,
+        deficitPx: Math.max(
+          0,
+          Math.min(
+            support.x + support.w - box.x,
+            box.x + box.w - support.x,
+            support.y + support.h - box.y,
+            box.y + box.h - support.y,
+          ),
+        ),
+        measurement: "axis-separation-bound" as const,
+      },
+    ];
+  });
+}
diff --git a/packages/render-cli/src/episode-observe.d.ts b/packages/render-cli/src/episode-observe.d.ts
index fee6f646..d40e2fd8 100644
--- a/packages/render-cli/src/episode-observe.d.ts
+++ b/packages/render-cli/src/episode-observe.d.ts
@@ -2,6 +2,7 @@ export interface ObservationPacket {
   status?: "complete" | "failed";
   failure?: {
     message: string;
+    bubbleFit?: unknown;
     frame: number | null;
     momentId: string | null;
     sourceLine: number | null;
diff --git a/packages/render-cli/src/render-failure.mjs b/packages/render-cli/src/render-failure.mjs
index 58bb0fe9..78345fd6 100644
--- a/packages/render-cli/src/render-failure.mjs
+++ b/packages/render-cli/src/render-failure.mjs
@@ -29,6 +29,25 @@ export function readRenderFailure(file, episode) {
   return { failure, directory, log, ir, trace };
 }
 
+// The diagnostic travels in the renderer error message because custom Error
+// properties do not survive Remotion's browser/process boundary. The log itself
+// is digest-bound by readRenderFailure; malformed/truncated payloads stay unknown.
+export function parseBubbleFitDiagnostic(log) {
+  const encoded = log.match(/PAINT_CONTAINMENT_NO_SOLUTION (\{[^\n]*\})/)?.[1];
+  if (!encoded) return null;
+  try {
+    const value = JSON.parse(encoded);
+    return value.code === "PAINT_CONTAINMENT_NO_SOLUTION" &&
+      value.schemaVersion === 1 &&
+      Array.isArray(value.attempts) &&
+      value.candidatesTried === value.attempts.length
+      ? value
+      : null;
+  } catch {
+    return null;
+  }
+}
+
 export function observeFailedEpisode(receiptPath, episode) {
   const { failure, directory, log, ir, trace } = readRenderFailure(
     receiptPath,
@@ -58,7 +77,12 @@ export function observeFailedEpisode(receiptPath, episode) {
     fps: ir.meta.fps,
     frameCount: 0,
     failure: {
-      message,
+      message:
+        message.split("PAINT_CONTAINMENT_NO_SOLUTION")[0].trim() +
+        (message.includes("PAINT_CONTAINMENT_NO_SOLUTION")
+          ? " PAINT_CONTAINMENT_NO_SOLUTION"
+          : ""),
+      bubbleFit: parseBubbleFitDiagnostic(cleanLog),
       frame,
       momentId: moment?.id ?? null,
       sourceLine: moment?.sourceLine ?? null,
diff --git a/packages/render-cli/src/render-failure.test.mjs b/packages/render-cli/src/render-failure.test.mjs
index 5922bcad..3a639e93 100644
--- a/packages/render-cli/src/render-failure.test.mjs
+++ b/packages/render-cli/src/render-failure.test.mjs
@@ -63,3 +63,32 @@ it("binds failed render evidence and maps the original frame to authored source"
     fs.rmSync(directory, { recursive: true, force: true });
   }
 });
+
+it("extracts structured fit evidence and leaves truncated or malformed diagnostics unknown", async () => {
+  const { parseBubbleFitDiagnostic } = await import("./render-failure.mjs");
+  const diagnostic = {
+    code: "PAINT_CONTAINMENT_NO_SOLUTION",
+    schemaVersion: 1,
+    candidatesTried: 1,
+    attempts: [
+      {
+        wrapWidth: 432,
+        deficits: [{ constraint: "tail-reach", deficitPx: 10 }],
+      },
+    ],
+  };
+  expect(
+    parseBubbleFitDiagnostic(
+      `Error bubble-viewport-containment: PAINT_CONTAINMENT_NO_SOLUTION ${JSON.stringify(diagnostic)}\n at fitter`,
+    ),
+  ).toEqual(diagnostic);
+  expect(
+    parseBubbleFitDiagnostic('PAINT_CONTAINMENT_NO_SOLUTION {"code":'),
+  ).toBeNull();
+  expect(
+    parseBubbleFitDiagnostic(
+      'PAINT_CONTAINMENT_NO_SOLUTION {"schemaVersion":1}',
+    ),
+  ).toBeNull();
+  expect(parseBubbleFitDiagnostic("old unstructured failure")).toBeNull();
+});

```
