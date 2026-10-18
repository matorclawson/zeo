# PR175 moving support and accumulated-slip review

Current candidate: `7f0ade73aaca525cff62f82e99411d7c8f936f43` against main `6022dda8ecab4ebbe5c2ee9ba6e78e7f0b3c8606`. https://github.com/rodriveracom/ducktyper/pull/175

Supersedes current-scope review of9fd157; that original head, positive/frozen-rider evidence and pipeline55 remain historical. Includes the full trace-index change from closed/superseded PR170. Complete final patch appears below. No independent approval or merge is claimed.

## Behavior and semantics

A stance can reference a distinct actor's captured support bone. First captured anchor position is inverted into support-local coordinates, then advected through each support matrix to measure maximum delivery-pixel drift. Existing fixed-point and first-frame supports are preserved. Missing/duplicate captures or actors, singular/non-finite support matrices yield UNKNOWN. Capture indexing retains duplicates rather than silently choosing one.

New optional `maxSlipPixels` sets a finite nonnegative accumulated-slip budget. For adjacent captures i−1 and i, compute the expected carried anchor `M_i inverse(M_(i−1)) p_(i−1)` and measure its distance to `p_i` in current delivery pixels. Sum those lengths over the declared half-open window. For stationary supports use ordinary adjacent anchor distances. Report total slip, mean/peak px/s, covered duration `(n−1)/fps`, worst adjacent pair and tolerance. At least two captures are required. Both displacement and slip budgets must pass. Omitting the new budget preserves the old assessment/result shape.

This is discrete sampled path length, not continuous/subframe travel or physical world distance. It is not painted contact, friction, balance, gait naturalness or artistic qualification. Support scale changes are measured in each destination frame's delivery pixels. Overall qualification stays UNKNOWN.

## Executed tests and production work

49 focused tests passed:25 prior performance tests,15 moving-support/math/refusal tests,9 compile/materialize/admission/authored-negative tests. Full `dt verify`, normal pre-push and generated-source content lint passed. Logs live under `SA_Media/recon/overnight-20260921/stance-slip/`.

Numeric counterexample: a stationary foot oscillates0→1→0px. Maximum drift1px passes its1px budget, but total slip2px fails1.5px. Moving support with local4→5→4 and destination scales2 and−2 yields4px total and60px/s peak. A locked anchor has zero slip under translation/rotation/scale/reflection. Missing intermediate samples and one-frame slip windows are UNKNOWN; malformed authored budgets refuse. A passing slip budget cannot hide a placement failure.

All following movies are canonical `dt episode-render --episode=991-fixture-moving-support --ratio=1x1 --quality=social --experimental-articulated` runs from clean engine head7f0ade73aaca525cff62f82e99411d7c8f936f43; the ignored authored-source hash distinguishes the controlled fault. Audio is the retained local PCM; no provider call/new speech generation is claimed.

| Run | Result | Packet |
|---|---|---|
|20260921063132|15PASS; both accumulated slips below7e-13px;360decoded frames exactly match old positive53516|cfe9bda704e7474ebe5258549f8eac809c97356a8184de2795e5b72261042578|
|20260921063252|2FAIL/13PASS; both soles0.4px maximum drift (passes0.5) but4px accumulated slip (fails0.5)|c8bb58bed71adc412dda945bdc27a2a6557bf1493c45ef7eeffdeef7aa0035e0|
|20260921063351|15PASS after byte-exact source restoration;360decoded frames exactly match63132|d1ac4bffbe7956686080b9b734e7eddccb5d1632c0ded1b8ff97e11a215b2ff7|

The injected source changes only the first-moment performer's two foot-translation tracks: five0.2local-pixel excursions returning to zero by1s, with the final rest unchanged. Root/support tracks, other moments and both budgets remain untouched. Delivery scale makes each excursion0.4px; five return trips accumulate4px. All later carry/gaze/gesture contracts still pass. This demonstrates a real fault invisible to displacement-only assessment. A decoded negative frame3 was inspected; at this subpixel amplitude the still does not establish visible slip or perceptual quality. Its footer remains the old9×16label, separately fixed by PR172.

```json
{
  "positiveSourceSha256": "025799879630d804e2513c3cfbcf0c3bb93fc3266be0676474d62ac4bdaa124c",
  "negativeSourceSha256": "a5b9595314b2da7d78b594a85e7bb9eaec78e8d4e1a134b3b62ff09796c71e5f",
  "change": "Only first-moment performer foot translation tracks: five local0.2px excursions returning to zero by1s; root/support/other moments/contracts unchanged",
  "tracks": [
    {
      "id": "travel-left-foot",
      "bone": "left-foot",
      "channel": "translationDelta",
      "operation": "replace",
      "weight": 1,
      "priority": 0,
      "interpolation": "linear",
      "keys": [
        {
          "id": "slip-0",
          "tick": 0,
          "value": [
            0,
            0
          ]
        },
        {
          "id": "slip-1",
          "tick": 4800,
          "value": [
            0.2,
            0
          ]
        },
        {
          "id": "slip-2",
          "tick": 9600,
          "value": [
            0,
            0
          ]
        },
        {
          "id": "slip-3",
          "tick": 14400,
          "value": [
            0.2,
            0
          ]
        },
        {
          "id": "slip-4",
          "tick": 19200,
          "value": [
            0,
            0
          ]
        },
        {
          "id": "slip-5",
          "tick": 24000,
          "value": [
            0.2,
            0
          ]
        },
        {
          "id": "slip-6",
          "tick": 28800,
          "value": [
            0,
            0
          ]
        },
        {
          "id": "slip-7",
          "tick": 33600,
          "value": [
            0.2,
            0
          ]
        },
        {
          "id": "slip-8",
          "tick": 38400,
          "value": [
            0,
            0
          ]
        },
        {
          "id": "slip-9",
          "tick": 43200,
          "value": [
            0.2,
            0
          ]
        },
        {
          "id": "slip-10",
          "tick": 48000,
          "value": [
            0,
            0
          ]
        },
        {
          "id": "rest-1",
          "tick": 72000,
          "value": [
            0,
            0
          ]
        },
        {
          "id": "rest-2",
          "tick": 96000,
          "value": [
            0,
            0
          ]
        }
      ]
    },
    {
      "id": "travel-right-foot",
      "bone": "right-foot",
      "channel": "translationDelta",
      "operation": "replace",
      "weight": 1,
      "priority": 0,
      "interpolation": "linear",
      "keys": [
        {
          "id": "slip-0",
          "tick": 0,
          "value": [
            0,
            0
          ]
        },
        {
          "id": "slip-1",
          "tick": 4800,
          "value": [
            0.2,
            0
          ]
        },
        {
          "id": "slip-2",
          "tick": 9600,
          "value": [
            0,
            0
          ]
        },
        {
          "id": "slip-3",
          "tick": 14400,
          "value": [
            0.2,
            0
          ]
        },
        {
          "id": "slip-4",
          "tick": 19200,
          "value": [
            0,
            0
          ]
        },
        {
          "id": "slip-5",
          "tick": 24000,
          "value": [
            0.2,
            0
          ]
        },
        {
          "id": "slip-6",
          "tick": 28800,
          "value": [
            0,
            0
          ]
        },
        {
          "id": "slip-7",
          "tick": 33600,
          "value": [
            0.2,
            0
          ]
        },
        {
          "id": "slip-8",
          "tick": 38400,
          "value": [
            0,
            0
          ]
        },
        {
          "id": "slip-9",
          "tick": 43200,
          "value": [
            0.2,
            0
          ]
        },
        {
          "id": "slip-10",
          "tick": 48000,
          "value": [
            0,
            0
          ]
        },
        {
          "id": "rest-1",
          "tick": 72000,
          "value": [
            0,
            0
          ]
        },
        {
          "id": "rest-2",
          "tick": 96000,
          "value": [
            0,
            0
          ]
        }
      ]
    }
  ]
}
```

## Actual failed findings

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

## Repair evidence

```json
{
  "packet": "d1ac4bffbe7956686080b9b734e7eddccb5d1632c0ded1b8ff97e11a215b2ff7",
  "comparison": {
    "status": "pass",
    "changedFrames": [],
    "referenceDigest": "sha256:787ddd19046c649edffdc9bf7f452b6e9310c9b27deb3eb174496181147f954e",
    "interpretation": "Exact decoded-pixel difference, not aesthetic quality or renderer qualification"
  },
  "code": {
    "revision": "7f0ade73aaca525cff62f82e99411d7c8f936f43",
    "dirty": false,
    "excludedGeneratedPaths": [
      ".episode-cache/",
      ".content-collections/generated/",
      "packages/assets/public/episodes/"
    ],
    "worktreeDigest": "sha256:7b7383352d6981aa28548748fbd882be7ad1395f8e473c36d3f0a6dd192d1c3a"
  }
}
```

## Integration and review status

The earlier combined175oldhead/171/172/173/174 fault-repair report remains a different exact head, not qualification of this revision. Studio PR176 is being extended to display slip metrics independently of displacement; its browser qualification is separate. Old pipeline55 success does not qualify this new175head. New-head hosted CI and independent review are required. No current-head evidence or source quota is discarded to force admission.

## Complete final patch

```diff
diff --git a/.gitignore b/.gitignore
index 69fe96ce..b919fc40 100644
--- a/.gitignore
+++ b/.gitignore
@@ -247,3 +247,8 @@ packages/image/assets/fonts
 /.episode-cache/993-fixture-coordinated-performance.*.json
 /packages/assets/public/episodes/993-fixture-coordinated-performance.*.json
 /.episode-cache/fixture-coordinated-performance.audio-report.json
+
+# Locally generated moving-support study; generator and contracts are committed.
+content/episodes/991-fixture-moving-support.md
+.episode-cache/*moving-support*
+packages/assets/public/episodes/991-fixture-moving-support.*
diff --git a/docs/COORDINATED_PERFORMANCE.md b/docs/COORDINATED_PERFORMANCE.md
index 0451c9df..d16a101d 100644
--- a/docs/COORDINATED_PERFORMANCE.md
+++ b/docs/COORDINATED_PERFORMANCE.md
@@ -64,6 +64,20 @@ qualification stays UNKNOWN even if every declared numeric check passes.
 The observation key includes the performance analyzer modules' file digests, so
 changing measurement code produces a new packet identity for the same movie.
 
+Contract lookup indexes each invocation's captured records by entity and frame.
+Every matching record is retained: duplicate captures still yield UNKNOWN, and
+missing frames or duplicate actors are not replaced or collapsed. The index is
+rebuilt for each analysis, so changed evidence cannot reuse a stale lookup. This
+removes a whole-trace scan per contract sample without changing measurements.
+
+A local synthetic probe on Node 24.19.0 (Apple M4 Pro) used six stance contracts,
+1,800 sampled frames and 18,000 trace records. Three calls before indexing took
+1,485/1,476/1,478 ms; indexed calls took 4.73/2.13/3.78 ms. These are analyzer-only
+measurements, not episode-render or full observation-packet latency guarantees.
+Replaying the retained 960-record production trace for the four-moment study
+produced identical results for all four groups and thirteen contracts. The new
+analyzer digest still produces a distinct packet identity.
+
 ## Reproduce through production
 
 The tracked builder uses `996-fixture-agent-observation.md` as its base and
@@ -116,3 +130,66 @@ moving supports, continuous-time extrema, acoustic stress, phonetic accuracy,
 listening/intelligibility, dynamic asset closure, painted support and natural
 acting remain unqualified. Rig-anchored captions are still a separate contract;
 legacy bubbles have not been restored.
+
+## Moving supports
+
+A stance may use `support: { kind: bone, actorRef: platform, boneRef: root }`.
+The named bone must belong to a different actor in the same production; missing
+actors/bones and self-support are rejected during admission. Existing point and
+`first-frame` supports retain their behavior.
+
+The observer takes the foot's first captured delivery point, maps it into the
+support bone's local coordinates with the inverse first-frame affine matrix, then
+carries that fixed offset through each captured support matrix. The maximum
+Euclidean difference from the actual foot is measured in **delivery pixels**, using
+the existing `maxDistancePixels` tolerance. This handles translated, rotated,
+scaled and reflected support frames; subtracting world-space translations alone
+would not handle rotating supports. All matrices and anchors come from the render
+trace; the observer does not resolve the rig again.
+
+Missing/duplicate support actors or captures, invalid matrices and matrices with
+absolute determinant below `1e-12` yield UNKNOWN. This is drift relative to an
+initial offset, not proof that the foot began on a painted surface. It does not
+establish contact area, friction, weight transfer, balance or continuous-time
+motion. Maximum drift is not integrated slip distance.
+
+The generated `991-fixture-moving-support` study carries the performer 160 pixels
+on a visible platform in its first two seconds, then retains the existing plant,
+turn, speech/gesture and continuity study. Both feet have support-relative stance
+contracts. The platform remains present in later moments. It is deliberately a
+carried pose, not walking. Removing the rider's root motion while retaining the
+platform's motion makes both support contracts fail by more than 150 pixels.
+
+```sh
+npx tsx packages/episode-materializer/scripts/moving-support-fixture.ts <two-second-right-here.wav> "$SA_MEDIA_ROOT"
+npx dt content-lint --path=content/episodes/991-fixture-moving-support.md
+npx dt episode-render --episode=991-fixture-moving-support --ratio=1x1 --quality=social --experimental-articulated
+npx dt episode-observe --episode=991-fixture-moving-support --receipt=<exact-run>/receipt.json --json
+```
+
+The generator refuses existing output files and embeds only supplied PCM; it does
+not invoke a speech provider. Generated source, IR and movie bytes remain local.
+
+### Accumulated stance slip
+
+A stance may additionally declare `maxSlipPixels` (finite, nonnegative). The
+observer then sums the length of every adjacent captured anchor step within the
+half-open stance interval. For a moving support, it first maps the previous
+anchor through the inverse previous support matrix and the current support
+matrix, then measures the remaining displacement in current delivery pixels.
+This subtracts captured support translation, rotation, scale and reflection;
+it does not re-run the rig solver. Repeated back-and-forth slip accumulates even
+when the anchor returns to its initial location.
+
+The result exposes `integratedSlipPixels`, mean/maximum slip speed in px/s,
+`slipDurationSeconds`, the worst adjacent frame pair, and the authored slip
+budget. Duration is `(sampleCount - 1) / fps`: a `[0, 3)` window covers two
+observed motion intervals, not three. At least two captured frames are required.
+Missing, duplicate, singular or non-finite evidence remains UNKNOWN. Both the
+existing displacement budget and the optional slip budget must pass. Omitting
+`maxSlipPixels` preserves the previous result and assessment exactly.
+
+These are discrete-frame path lengths (speed integrated over the sampled
+intervals), not continuous/subframe travel, painted sole contact, friction,
+physical world units or a natural-gait qualification. The moving-support study
+opts into a 0.5 px accumulated-slip budget for each sole.
diff --git a/packages/episode-ir/src/articulated-performance.ts b/packages/episode-ir/src/articulated-performance.ts
index dd886d5b..258a9b54 100644
--- a/packages/episode-ir/src/articulated-performance.ts
+++ b/packages/episode-ir/src/articulated-performance.ts
@@ -18,8 +18,15 @@ export const PerformanceContractSchema = z.discriminatedUnion("kind", [
       kind: z.literal("stance"),
       frames: interval,
       anchorRef: id,
-      support: z.union([point, z.literal("first-frame")]),
+      support: z.union([
+        point,
+        z.literal("first-frame"),
+        z
+          .object({ kind: z.literal("bone"), actorRef: id, boneRef: id })
+          .strict(),
+      ]),
       maxDistancePixels: positive,
+      maxSlipPixels: positive.optional(),
     })
     .strict(),
   z
@@ -102,6 +109,7 @@ export function admitPerformanceContracts(
       refs.every((ref) => anchors.has(ref)),
       "anchor missing",
     );
+    admitSupport(contract, production, fail);
     if ("frames" in contract)
       fail(contract.frames[1] <= frameCount, "interval outside moment");
     if (contract.kind === "gesture-stress") {
@@ -117,3 +125,30 @@ export function admitPerformanceContracts(
     }
   }
 }
+
+function admitSupport(
+  contract: PerformanceContract,
+  production: AuthoredProduction,
+  fail: (condition: unknown, message: string) => void,
+) {
+  if (contract.kind !== "stance") return;
+  if (contract.maxSlipPixels !== undefined)
+    fail(
+      contract.frames[1] - contract.frames[0] >= 2,
+      "slip requires at least two captured frames",
+    );
+  const reference = contract.support;
+  if (typeof reference !== "object" || Array.isArray(reference)) return;
+  const support = production.actors.find(
+    (actor) => actor.id === reference.actorRef,
+  );
+  fail(
+    reference.actorRef !== contract.actorRef,
+    "support must belong to a distinct actor",
+  );
+  fail(support, "support actor missing");
+  fail(
+    support?.rig.bones.some((bone) => bone.id === reference.boneRef),
+    "support bone missing",
+  );
+}
diff --git a/packages/episode-materializer/scripts/moving-support-fixture.ts b/packages/episode-materializer/scripts/moving-support-fixture.ts
new file mode 100644
index 00000000..93734626
--- /dev/null
+++ b/packages/episode-materializer/scripts/moving-support-fixture.ts
@@ -0,0 +1,30 @@
+import { readFile, writeFile, mkdir } from "node:fs/promises";
+import path from "node:path";
+import { fileURLToPath } from "node:url";
+import { movingSupportSource } from "../tests/support/moving-support-fixture";
+const [audioPath, mediaRoot] = process.argv.slice(2);
+if (!audioPath || !mediaRoot)
+  throw new Error(
+    "Usage: tsx scripts/moving-support-fixture.ts <two-second PCM WAVE saying Right here.> <media-root>",
+  );
+const root = fileURLToPath(new URL("../../../", import.meta.url));
+const wav = await readFile(audioPath);
+const source = movingSupportSource(
+  await readFile(
+    path.join(root, "content/episodes/996-fixture-agent-observation.md"),
+    "utf8",
+  ),
+  wav,
+);
+const audio = path.join(
+  mediaRoot,
+  "compiled/991-fixture-moving-support/voice/gesture-03.wav",
+);
+await mkdir(path.dirname(audio), { recursive: true });
+await writeFile(audio, wav, { flag: "wx" });
+const output = path.join(
+  root,
+  "content/episodes/991-fixture-moving-support.md",
+);
+await writeFile(output, source, { flag: "wx" });
+console.log(output);
diff --git a/packages/episode-materializer/tests/support/moving-support-fixture.ts b/packages/episode-materializer/tests/support/moving-support-fixture.ts
new file mode 100644
index 00000000..2ff0994b
--- /dev/null
+++ b/packages/episode-materializer/tests/support/moving-support-fixture.ts
@@ -0,0 +1,83 @@
+import { parse, stringify } from "yaml";
+import type { MomentArticulated } from "@sa/episode-ir";
+import { coordinatedSource } from "./coordinated-performance-fixture";
+/** A carried stance, not walking or a physics simulation. Uses supplied two-second PCM. */
+export function movingSupportSource(source: string, wav: Buffer) {
+  source = coordinatedSource(source, wav);
+  const match = /```yaml moments\n([\s\S]*?)```/.exec(source)!;
+  const moments = parse(match[1]) as {
+    id: string;
+    articulated: MomentArticulated;
+  }[];
+  for (const [index, moment] of moments.entries()) {
+    const actor = moment.articulated.production.actors[0];
+    const rootTrack = actor.performances[0].tracks.find(
+      (track) => track.id === "travel-root",
+    );
+    if (index === 0) plantFeet(actor);
+    const platform = structuredClone(actor);
+    platform.id = "platform";
+    delete platform.visuals;
+    platform.rig.id = "support-platform";
+    platform.rig.morphology = "platform";
+    platform.rig.bones = platform.rig.bones.filter(
+      (bone) => bone.id === "root",
+    );
+    platform.rig.rotationChannels = [];
+    platform.rig.anchors = [{ id: "deck", bone: "root", point: [0, 8] }];
+    platform.rig.parts = [
+      {
+        id: "deck",
+        role: "deck",
+        kind: "rigid-polygon",
+        bone: "root",
+        attachment: [1, 0, 0, 1, 0, 0],
+        visible: true,
+        fill: "#526b78",
+        drawOrder: 0,
+        vertices: [
+          [-90, 8],
+          [90, 8],
+          [90, 22],
+          [-90, 22],
+        ],
+      },
+    ];
+    platform.performances[0].tracks = rootTrack
+      ? [structuredClone(rootTrack)]
+      : [];
+    platform.performances[0].constraints = [];
+    moment.articulated.production.actors.unshift(platform);
+    if (index === 0)
+      moment.articulated.performance = ["left-sole", "right-sole"].map(
+        (anchorRef) => ({
+          id: `ride-${anchorRef}`,
+          kind: "stance",
+          actorRef: actor.id,
+          anchorRef,
+          frames: [0, 60],
+          support: { kind: "bone", actorRef: platform.id, boneRef: "root" },
+          maxDistancePixels: 0.5,
+          maxSlipPixels: 0.5,
+        }),
+      );
+  }
+  return source
+    .replace(
+      match[0],
+      "```yaml moments\n" + stringify(moments, { lineWidth: 0 }) + "```",
+    )
+    .replace('id: "993"', 'id: "991"')
+    .replaceAll("fixture-coordinated-performance", "fixture-moving-support")
+    .replaceAll("993-fixture-moving-support/", "991-fixture-moving-support/")
+    .replace(
+      "Coordinated travel, attention and spoken gesture study",
+      "Moving support and carried stance study",
+    );
+}
+
+function plantFeet(actor: MomentArticulated["production"]["actors"][number]) {
+  for (const track of actor.performances[0].tracks)
+    if (track.id.startsWith("travel-") && track.id !== "travel-root")
+      for (const key of track.keys) key.value = [0, 0];
+}
diff --git a/packages/render-cli/src/moving-support-fixture.test.mjs b/packages/render-cli/src/moving-support-fixture.test.mjs
new file mode 100644
index 00000000..b7d35065
--- /dev/null
+++ b/packages/render-cli/src/moving-support-fixture.test.mjs
@@ -0,0 +1,132 @@
+import { afterAll, beforeAll, expect, it, vi } from "vitest";
+import { readFile, writeFile, mkdtemp, rm, mkdir } from "node:fs/promises";
+import { tmpdir } from "node:os";
+import path from "node:path";
+import { compile } from "@sa/episode-compiler";
+import {
+  CompiledEpisodeSchema,
+  createArticulatedPlayback,
+} from "@sa/episode-ir";
+import { materialize } from "@sa/episode-materializer";
+import { movingSupportSource } from "../../episode-materializer/tests/support/moving-support-fixture.ts";
+import { silentWave } from "../../episode-materializer/tests/support/articulated-speech-fixture.ts";
+import { measurePerformance } from "./performance-observation.mjs";
+let root, episode, records;
+beforeAll(async () => {
+  root = await mkdtemp(path.join(tmpdir(), "moving-support-study-"));
+  const source = await readFile(
+    new URL(
+      "../../../content/episodes/996-fixture-agent-observation.md",
+      import.meta.url,
+    ),
+    "utf8",
+  );
+  const filePath = path.join(root, "991-fixture-moving-support.md");
+  await writeFile(filePath, movingSupportSource(source, silentWave()));
+  const result = await compile({ filePath, now: "2026-09-21T00:00:00Z" });
+  expect(result.diagnostics.filter((d) => d.level === "error")).toEqual([]);
+  const compiled = CompiledEpisodeSchema.parse(result.episode);
+  const speech = compiled.moments[2].articulated.speech;
+  const file = path.join(root, speech.audioFile);
+  await mkdir(path.dirname(file), { recursive: true });
+  await writeFile(file, silentWave());
+  vi.stubEnv("SA_MEDIA_ROOT", root);
+  episode = CompiledEpisodeSchema.parse(
+    (await materialize(compiled, { skipMusicBed: true })).episode,
+  );
+  expect(episode.moments.map((m) => m.articulated.performance)).toEqual(
+    compiled.moments.map((m) => m.articulated.performance),
+  );
+  expect(
+    episode.moments[0].articulated.performance.map((c) => c.maxSlipPixels),
+  ).toEqual([0.5, 0.5]);
+  records = [];
+  for (const m of episode.moments) {
+    const player = await createArticulatedPlayback(m.articulated, m, {
+      width: 1080,
+      height: 1080,
+      fps: 30,
+      experimentalArticulated: true,
+    });
+    for (
+      let frame = (m.startMs * 30) / 1000;
+      frame < (m.endMs * 30) / 1000;
+      frame++
+    )
+      records.push({
+        frame,
+        entity: `articulated:${m.id}`,
+        data: { resolved: player.sample(frame).resolvedFrame },
+      });
+  }
+}, 30000);
+afterAll(async () => {
+  vi.unstubAllEnvs();
+  if (root) await rm(root, { recursive: true, force: true });
+});
+const assess = (r = records, e = episode) =>
+  measurePerformance(r, 30, e).flatMap((m) => m.contracts);
+it("preserves external support intent through compile and materialize and passes the captured study", () => {
+  const findings = assess();
+  expect(findings).toHaveLength(15);
+  expect(findings.filter((c) => c.status !== "pass")).toEqual([]);
+  expect(
+    findings.filter((c) => c.mode === "support-relative-drift"),
+  ).toHaveLength(2);
+});
+it.each(["missing-actor", "missing-bone", "self-support"])(
+  "rejects authored %s references",
+  (kind) => {
+    const e = structuredClone(episode);
+    const support = e.moments[0].articulated.performance[0].support;
+    if (kind === "missing-actor") support.actorRef = "missing";
+    if (kind === "missing-bone") support.boneRef = "missing";
+    if (kind === "self-support") support.actorRef = "performer";
+    expect(() => CompiledEpisodeSchema.parse(e)).toThrow();
+  },
+);
+it("detects authored rider slip when the platform still moves", async () => {
+  const e = structuredClone(episode),
+    m = e.moments[0];
+  const track = m.articulated.production.actors
+    .find((a) => a.id === "performer")
+    .performances[0].tracks.find((t) => t.id === "travel-root");
+  for (const key of track.keys) key.value = [-80, 0];
+  const player = await createArticulatedPlayback(m.articulated, m, {
+    width: 1080,
+    height: 1080,
+    fps: 30,
+    experimentalArticulated: true,
+  });
+  const changed = records.map((record) =>
+    record.entity === `articulated:${m.id}`
+      ? {
+          ...record,
+          data: { resolved: player.sample(record.frame).resolvedFrame },
+        }
+      : record,
+  );
+  const findings = assess(changed, e).filter(
+    (c) => c.mode === "support-relative-drift",
+  );
+  expect(findings).toHaveLength(2);
+  expect(
+    findings.every(
+      (c) =>
+        c.status === "fail" &&
+        c.maximumDistancePixels > 150 &&
+        c.integratedSlipPixels > 150,
+    ),
+  ).toBe(true);
+});
+
+it.each([-1, Infinity, NaN])("rejects invalid slip tolerance %s", (limit) => {
+  const e = structuredClone(episode);
+  e.moments[0].articulated.performance[0].maxSlipPixels = limit;
+  expect(() => CompiledEpisodeSchema.parse(e)).toThrow();
+});
+it("rejects a slip declaration with only one sampled frame", () => {
+  const e = structuredClone(episode);
+  e.moments[0].articulated.performance[0].frames = [0, 1];
+  expect(() => CompiledEpisodeSchema.parse(e)).toThrow(/slip requires/);
+});
diff --git a/packages/render-cli/src/moving-support.test.mjs b/packages/render-cli/src/moving-support.test.mjs
new file mode 100644
index 00000000..9236c80e
--- /dev/null
+++ b/packages/render-cli/src/moving-support.test.mjs
@@ -0,0 +1,171 @@
+import { expect, it } from "vitest";
+import {
+  assessPerformanceContracts,
+  indexPerformanceRecords,
+} from "./performance-contracts.mjs";
+const contract = {
+  id: "ride",
+  kind: "stance",
+  actorRef: "rider",
+  anchorRef: "sole",
+  frames: [0, 3],
+  support: { kind: "bone", actorRef: "platform", boneRef: "root" },
+  maxDistancePixels: 0.01,
+};
+const moment = {
+  id: "ride",
+  startMs: 0,
+  durationMs: 100,
+  articulated: { performance: [contract] },
+};
+const episode = { moments: [moment] };
+const matrices = [
+  [1, 0, 0, 1, 20, 30],
+  [0, 2, -3, 0, 50, 60],
+  [-2, 0, 0, 0.5, 80, 90],
+];
+const captures = () =>
+  matrices.map((m, frame) => ({
+    frame,
+    entity: "articulated:ride",
+    data: {
+      resolved: {
+        actors: [
+          {
+            id: "rider",
+            anchors: {
+              sole: [m[0] * 4 + m[2] * 5 + m[4], m[1] * 4 + m[3] * 5 + m[5]],
+            },
+          },
+          { id: "platform", boneMatrices: { root: m } },
+        ],
+      },
+    },
+  }));
+const assess = (records, m = moment) =>
+  assessPerformanceContracts(
+    indexPerformanceRecords(records),
+    30,
+    episode,
+    m,
+    "rider",
+  )[0];
+it("measures drift relative to translated, rotated, scaled and reflected support in delivery pixels", () => {
+  const result = assess(captures());
+  expect(result.status).toBe("pass");
+  expect(result.referenceLocalPoint).toEqual([4, 5]);
+  expect(result.maximumDistancePixels).toBe(0);
+  const world = structuredClone(moment);
+  world.articulated.performance[0].support = "first-frame";
+  expect(assess(captures(), world).status).toBe("fail");
+  const records = captures();
+  records[1].data.resolved.actors[0].anchors.sole[0] += 2;
+  expect(assess(records)).toMatchObject({
+    status: "fail",
+    maximumDistancePixels: 2,
+    worstFrame: 1,
+  });
+});
+it.each([
+  "missing-actor",
+  "duplicate-actor",
+  "missing-matrix",
+  "singular-first",
+  "singular-later",
+  "non-finite",
+  "duplicate-capture",
+  "missing-capture",
+])("keeps %s support evidence UNKNOWN", (kind) => {
+  const records = captures();
+  const actors = records[1].data.resolved.actors;
+  if (kind === "missing-actor") actors.pop();
+  if (kind === "duplicate-actor") actors.push(actors[1]);
+  if (kind === "missing-matrix") actors[1].boneMatrices = {};
+  if (kind === "singular-first")
+    records[0].data.resolved.actors[1].boneMatrices.root = [0, 0, 0, 0, 0, 0];
+  if (kind === "singular-later")
+    actors[1].boneMatrices.root = [0, 0, 0, 0, 0, 0];
+  if (kind === "non-finite") actors[1].boneMatrices.root = [NaN, 0, 0, 1, 0, 0];
+  if (kind === "duplicate-capture") records.push(records[1]);
+  if (kind === "missing-capture") records.splice(1, 1);
+  expect(assess(records).status).toBe("unknown");
+});
+
+const withSlip = (support = contract.support, limit = 0.01) => {
+  const m = structuredClone(moment);
+  Object.assign(m.articulated.performance[0], {
+    support,
+    maxDistancePixels: 1000,
+    maxSlipPixels: limit,
+  });
+  return m;
+};
+it("keeps a locked anchor slip-free through affine support motion", () => {
+  expect(assess(captures(), withSlip())).toMatchObject({
+    status: "pass",
+    integratedSlipPixels: 0,
+    maximumSlipPixelsPerSecond: 0,
+    slipDurationSeconds: 2 / 30,
+  });
+});
+it.each(["first-frame", [24, 35]])(
+  "detects back-and-forth slide with static support %j even inside displacement tolerance",
+  (support) => {
+    const records = captures();
+    for (const [i, record] of records.entries())
+      record.data.resolved.actors[0].anchors.sole = [i === 1 ? 25 : 24, 35];
+    const m = withSlip(support, 1.5);
+    m.articulated.performance[0].maxDistancePixels = 1;
+    expect(assess(records, m)).toMatchObject({
+      status: "fail",
+      maximumDistancePixels: 1,
+      integratedSlipPixels: 2,
+      meanSlipPixelsPerSecond: 30,
+      maximumSlipPixelsPerSecond: 30,
+      worstSlipFrames: [0, 1],
+    });
+    delete m.articulated.performance[0].maxSlipPixels;
+    const legacy = assess(records, m);
+    expect(legacy.status).toBe("pass");
+    expect(legacy).not.toHaveProperty("integratedSlipPixels");
+  },
+);
+it("sums moving-support slip in each destination frame's delivery pixels", () => {
+  const records = captures();
+  // Local X moves 4 -> 5 -> 4. Destination X scales are 2 and -2.
+  const m = matrices[1];
+  records[1].data.resolved.actors[0].anchors.sole = [
+    m[0] * 5 + m[2] * 5 + m[4],
+    m[1] * 5 + m[3] * 5 + m[5],
+  ];
+  expect(assess(records, withSlip(contract.support, 3))).toMatchObject({
+    status: "fail",
+    integratedSlipPixels: 4,
+    maximumSlipPixelsPerSecond: 60,
+    meanSlipPixelsPerSecond: 60,
+    maximumDistancePixels: 2,
+  });
+  expect(assess(records, withSlip(contract.support, 4)).status).toBe("pass");
+});
+it("does not let a passing slip budget hide a placement failure", () => {
+  const records = captures();
+  for (const record of records)
+    record.data.resolved.actors[0].anchors.sole = [24, 35];
+  const m = withSlip([0, 0], 0);
+  m.articulated.performance[0].maxDistancePixels = 1;
+  expect(assess(records, m)).toMatchObject({
+    status: "fail",
+    integratedSlipPixels: 0,
+  });
+});
+it("keeps missing intermediate samples and a one-frame slip window UNKNOWN", () => {
+  const records = captures();
+  records.splice(1, 1);
+  expect(assess(records, withSlip()).status).toBe("unknown");
+  const m = withSlip();
+  m.articulated.performance[0].frames = [0, 1];
+  expect(assess(captures(), m)).toMatchObject({
+    status: "unknown",
+    reason: "Slip needs two captured frames",
+  });
+});
diff --git a/packages/render-cli/src/performance-contracts.mjs b/packages/render-cli/src/performance-contracts.mjs
index bb6f1e7a..b4907583 100644
--- a/packages/render-cli/src/performance-contracts.mjs
+++ b/packages/render-cli/src/performance-contracts.mjs
@@ -1,5 +1,18 @@
 /** Assess authored intentions using captured delivery anchors, never a second resolver. */
 const distance = (a, b) => Math.hypot(a[0] - b[0], a[1] - b[1]);
+/** Index this invocation's captures without resolving or deduplicating evidence. */
+export function indexPerformanceRecords(records) {
+  const entities = new Map();
+  for (const record of records) {
+    if (!record.entity.startsWith("articulated:")) continue;
+    let frames = entities.get(record.entity);
+    if (!frames) entities.set(record.entity, (frames = new Map()));
+    let captures = frames.get(record.frame);
+    if (!captures) frames.set(record.frame, (captures = []));
+    captures.push(record);
+  }
+  return entities;
+}
 const point = (actor, id) => {
   const p = actor?.anchors?.[id];
   if (!p || p.length !== 2 || !p.every(Number.isFinite))
@@ -7,9 +20,7 @@ const point = (actor, id) => {
   return p;
 };
 function sample(records, moment, actor, frame) {
-  const matches = records.filter(
-    (r) => r.entity === `articulated:${moment}` && r.frame === frame,
-  );
+  const matches = records.get(`articulated:${moment}`)?.get(frame) ?? [];
   if (matches.length !== 1)
     throw new Error(`Missing or duplicate capture at frame ${frame}`);
   const actors = matches[0].data.resolved.actors.filter((a) => a.id === actor);
@@ -33,22 +44,124 @@ function intervalSamples(records, moment, fps, c) {
     return { frame, actor: sample(records, moment.id, c.actorRef, frame) };
   });
 }
-function stance(samples, c) {
+function toLocal(p, m) {
+  const dx = p[0] - m[4],
+    dy = p[1] - m[5];
+  const determinant = m[0] * m[3] - m[1] * m[2];
+  return [
+    (m[3] * dx - m[2] * dy) / determinant,
+    (-m[1] * dx + m[0] * dy) / determinant,
+  ];
+}
+function toWorld(p, m) {
+  return [m[0] * p[0] + m[2] * p[1] + m[4], m[1] * p[0] + m[3] * p[1] + m[5]];
+}
+function withStanceSlip(result, samples, c, fps, matrices) {
+  if (c.maxSlipPixels === undefined) return result;
+  if (samples.length < 2) throw new Error("Slip needs two captured frames");
+  const steps = samples.slice(1).map((s, i) => {
+    const previous = point(samples[i].actor, c.anchorRef);
+    const expected = matrices
+      ? toWorld(toLocal(previous, matrices[i]), matrices[i + 1])
+      : previous;
+    const slip = distance(point(s.actor, c.anchorRef), expected);
+    if (!Number.isFinite(slip)) throw new Error("Non-finite stance slip");
+    return slip;
+  });
+  const integratedSlipPixels = steps.reduce((sum, step) => sum + step, 0);
+  if (!Number.isFinite(integratedSlipPixels))
+    throw new Error("Non-finite integrated stance slip");
+  const durationSeconds = (samples.length - 1) / fps;
+  const peak = Math.max(...steps);
+  const meanSpeed = integratedSlipPixels / durationSeconds;
+  const peakSpeed = peak * fps;
+  if (![durationSeconds, meanSpeed, peakSpeed].every(Number.isFinite))
+    throw new Error("Non-finite stance slip speed");
+  return {
+    ...result,
+    status:
+      result.status === "pass" && integratedSlipPixels <= c.maxSlipPixels
+        ? "pass"
+        : "fail",
+    integratedSlipPixels,
+    meanSlipPixelsPerSecond: meanSpeed,
+    maximumSlipPixelsPerSecond: peakSpeed,
+    slipDurationSeconds: durationSeconds,
+    slipTolerancePixels: c.maxSlipPixels,
+    worstSlipFrames: [
+      samples[steps.indexOf(peak)].frame,
+      samples[steps.indexOf(peak) + 1].frame,
+    ],
+    slipScope:
+      "Discrete captured anchor path length in delivery pixels; moving support advects the previous anchor to the next frame. No subframe or painted-contact claim",
+  };
+}
+function stance(samples, c, fps) {
   const relative = c.support === "first-frame";
   const support = relative ? point(samples[0].actor, c.anchorRef) : c.support;
   const errors = samples.map((s) =>
     distance(point(s.actor, c.anchorRef), support),
   );
   const maximum = Math.max(...errors);
-  return {
-    status: maximum <= c.maxDistancePixels ? "pass" : "fail",
-    mode: relative ? "drift" : "placement",
-    referencePoint: [...support],
-    referenceFrame: relative ? samples[0].frame : null,
-    maximumDistancePixels: maximum,
-    worstFrame: samples[errors.indexOf(maximum)].frame,
-    tolerancePixels: c.maxDistancePixels,
-  };
+  return withStanceSlip(
+    {
+      status: maximum <= c.maxDistancePixels ? "pass" : "fail",
+      mode: relative ? "drift" : "placement",
+      referencePoint: [...support],
+      referenceFrame: relative ? samples[0].frame : null,
+      maximumDistancePixels: maximum,
+      worstFrame: samples[errors.indexOf(maximum)].frame,
+      tolerancePixels: c.maxDistancePixels,
+    },
+    samples,
+    c,
+    fps,
+  );
+}
+function movingStance(records, moment, samples, c, fps) {
+  const matrices = samples.map(({ frame }) => {
+    const matrix = sample(records, moment.id, c.support.actorRef, frame)
+      .boneMatrices?.[c.support.boneRef];
+    if (
+      !Array.isArray(matrix) ||
+      matrix.length !== 6 ||
+      !matrix.every(Number.isFinite)
+    )
+      throw new Error("Missing or invalid support bone matrix");
+    const determinant = matrix[0] * matrix[3] - matrix[1] * matrix[2];
+    if (!Number.isFinite(determinant) || Math.abs(determinant) < 1e-12)
+      throw new Error("Singular support bone matrix");
+    return matrix;
+  });
+  const initial = point(samples[0].actor, c.anchorRef),
+    m = matrices[0];
+  const local = toLocal(initial, m);
+  const errors = samples.map((s, i) => {
+    const expected = toWorld(local, matrices[i]);
+    const error = distance(point(s.actor, c.anchorRef), expected);
+    if (!Number.isFinite(error))
+      throw new Error("Non-finite support-relative distance");
+    return error;
+  });
+  const maximum = Math.max(...errors);
+  return withStanceSlip(
+    {
+      status: maximum <= c.maxDistancePixels ? "pass" : "fail",
+      mode: "support-relative-drift",
+      referencePoint: [...initial],
+      referenceLocalPoint: local,
+      referenceFrame: samples[0].frame,
+      maximumDistancePixels: maximum,
+      worstFrame: samples[errors.indexOf(maximum)].frame,
+      tolerancePixels: c.maxDistancePixels,
+      scope:
+        "Delivery-pixel drift from the first-frame offset carried by the captured support bone; not painted contact, friction or balance",
+    },
+    samples,
+    c,
+    fps,
+    matrices,
+  );
 }
 function gaze(samples, c) {
   const errors = samples.map((s) => {
@@ -182,7 +295,11 @@ export function assessPerformanceContracts(
       else {
         const samples = intervalSamples(records, moment, fps, c);
         if (!samples.length) throw new Error("No captured interval");
-        if (c.kind === "stance") result = stance(samples, c);
+        if (c.kind === "stance")
+          result =
+            typeof c.support === "object" && !Array.isArray(c.support)
+              ? movingStance(records, moment, samples, c, fps)
+              : stance(samples, c, fps);
         else if (c.kind === "gaze") result = gaze(samples, c);
         else if (c.kind === "gesture-stress")
           result = gesture(
diff --git a/packages/render-cli/src/performance-contracts.test.mjs b/packages/render-cli/src/performance-contracts.test.mjs
index 50e69dcc..21780fdf 100644
--- a/packages/render-cli/src/performance-contracts.test.mjs
+++ b/packages/render-cli/src/performance-contracts.test.mjs
@@ -107,6 +107,38 @@ it("does not certify missing, duplicate or degenerate captures", () => {
     assess(changed).some((c) => c.kind === "gaze" && c.status === "unknown"),
   ).toBe(true);
 });
+it("keeps interleaved entities and shuffled capture order from changing contract findings", () => {
+  const interleaved = records
+    .flatMap((r) => [
+      { frame: r.frame, entity: "bubble:unrelated", data: {} },
+      { ...r, entity: "articulated:unrelated" },
+      r,
+    ])
+    .reverse();
+  const sorted = (findings) =>
+    findings.sort((a, b) =>
+      `${a.momentId}/${a.id}`.localeCompare(`${b.momentId}/${b.id}`),
+    );
+  expect(sorted(assess(interleaved))).toEqual(sorted(assess()));
+});
+it("keeps duplicate actors unknown and rebuilds capture lookup after input changes", () => {
+  const changed = structuredClone(records);
+  const record = changed.find((r) => r.frame === 95);
+  record.data.resolved.actors.push(record.data.resolved.actors[0]);
+  const gaze = (findings) =>
+    findings.find((c) => c.kind === "gaze" && c.momentId === "plant-turn-02");
+  expect(gaze(assess(changed))).toMatchObject({
+    status: "unknown",
+    reason: "Missing or duplicate actor at frame 95",
+  });
+  record.data.resolved.actors.pop();
+  expect(gaze(assess(changed)).status).toBe("pass");
+  changed.splice(changed.indexOf(record), 1);
+  expect(gaze(assess(changed))).toMatchObject({
+    status: "unknown",
+    reason: "Missing or duplicate capture at frame 95",
+  });
+});
 it("refuses a flat gesture even when a plateau overlaps the stress window", () => {
   const changed = structuredClone(records);
   for (const r of changed.filter((r) => r.entity === "articulated:gesture-03"))
diff --git a/packages/render-cli/src/performance-observation.mjs b/packages/render-cli/src/performance-observation.mjs
index 4e328d04..14bbb6a7 100644
--- a/packages/render-cli/src/performance-observation.mjs
+++ b/packages/render-cli/src/performance-observation.mjs
@@ -1,6 +1,10 @@
-import { assessPerformanceContracts } from "./performance-contracts.mjs";
+import {
+  assessPerformanceContracts,
+  indexPerformanceRecords,
+} from "./performance-contracts.mjs";
 /** Measurements from render-emitted geometry only. No rig resolver is invoked here. */
 export function measurePerformance(records, fps, episode) {
+  const captures = indexPerformanceRecords(records);
   const groups = new Map();
   for (const record of records) {
     if (!record.entity.startsWith("articulated:")) continue;
@@ -61,7 +65,7 @@ export function measurePerformance(records, fps, episode) {
       anchorTravel: anchors,
       status: "unknown",
       contracts: assessPerformanceContracts(
-        records,
+        captures,
         fps,
         episode,
         episode.moments.find((m) => m.id === momentId),
```
