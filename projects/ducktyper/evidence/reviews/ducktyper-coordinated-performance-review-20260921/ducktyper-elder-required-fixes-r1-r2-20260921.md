# Ducktyper R1 / R2 revision review — 2026-09-21

Review request: determine whether R1 on PR175 and R2 on PR177 satisfy steward verdict `msg_3115ef16-4f77-4fc8-a287-f344c3d57d8f` (issue721 comment5760785449). Only these two revised heads need a new advisory verdict. PR169/171/172/173/176 remain at the accepted heads. Merge decisions still require exact-head trusted checks.

This flat file includes the complete revision patches, current cumulative patches for both PRs, unchanged capture-chain source, and validation evidence. No linked private source file is necessary to read the changes. All test, render and CI statements below are implementer attestations, not elder executions.

## R1 — captured coordinate space

The existing resolver already emits boneMatrices and anchors in the same delivery-pixel space: `actorToDelivery = sceneToDelivery × actorToScene`; each captured bone matrix is `actorToDelivery × boneWorld`, and an anchor is that same matrix applied to its bone-local point. `createArticulatedPlayback.sample` returns the exact resolved frame used by `renderResolvedSvg`. No renderer or measurement algebra change was necessary. The documentation and runtime `slipScope` now state this contract.

Two integration cases use actual compilation/materialization and `createArticulatedPlayback`, a root/support rotating 0→30 degrees, actor translation (300,200), and either identity delivery or delivery transform [2,0,0,1.5,28,18]. Tests assert the actual captured matrix at frame 30 and check both authored sole contracts across 60 samples. Locked feet have maximum drift and accumulated slip below 1e-9px. A mixed-space control strips the delivery transform from only the support capture and fails both contracts above 100 px drift. A separate authored control freezes rider rotation while support rotates and fails both drift/slip above 10 px. The support remains separately authored; no foot-derived support or contact detection is introduced.

51 focused tests passed. The unchanged real positive movie (`991-fixture-moving-support/20260921063132`) was re-observed: all 17 PNG metadata/digests, 360 decoded frame hashes and 15 numeric findings match the previous packet exactly. Only the two slipScope descriptions differ. This is a translation movie; the rotating proof is the production playback integration test, not a newly encoded rotating movie.

## R2 — flush then terminate, clean JSON

Both fulfilled and rejected CLI paths now drain stdout, then stderr, then call `process.exit(code)`. Rejected JSON commands emit one structured environment-error document and code 3. The actual-main regression command deliberately leaves an interval open and emits 190 KB of stderr; success and check-failure cases emit 100 KB JSON payloads. Codes0/1/3 must finish within 5 seconds with parsed, complete JSON and complete diagnostics. Before the fix all three timed out under exitCode-only shutdown; after it they pass.

The bypass audit found a direct npm spawn in worktree provisioning. Under JSON it now routes child stdout/stderr to stderr, and command-scoped AsyncLocalStorage directs in-process `writeText` progress there too. Final `writeJson` remains stdout. Direct Git calls and brief-derive/boot subprocesses already capture output; standalone ops programs use the shared subprocess runner. The dossier includes the audit and source patches. This is an audit of the CLI tree, not a claim that arbitrary future imported libraries can never write stdout.

A real CLI missing-path provisioning refusal previously prefixed progress to stdout and failed JSON parsing; now it exits 3 with one parsed JSON result. A separate isolated Git/fake-npm fixture writes 140 KB installer output and exits 1: JSON stays clean, diagnostics survive, text mode remains unchanged. Together with catalog/usage and shared child-output tests,11 focused tests pass. Full verify initially caught test-only unsafe JSON/assertion typing; the final test narrows parsed output and passes lint.

The drain is not a timeout for a consumer that stops reading a pipe. Once queued writes drain, unrelated open command handles cannot keep the process alive.

## Scope and remaining conditions

- Accepted heads unchanged:169 9c20fda5;171 5aadfd74;172 de01b92d;173 6f564a7b;176 31f03e84.
- Reconcile PR171's obsolete square-output9×16 sentence when171/172 merge, as requested. Do not churn the accepted heads for this review.
- PR173 ffmpeg `-vsync` deprecation and `at64` typo remain nonblocking follow-ups.
- Overall performance qualification remains UNKNOWN. These checks do not establish painted contact, subframe motion, friction, balance, natural gait, listening quality or general natural acting.
- Local combined evidence does not replace either PR's exact-head trusted check. No merge, pipeline rerun, verifier relaxation or empty commit is part of these revisions.

## Reproduction commands

Run in a provisioned worktree with supported Node24, after checking out the exact revised PR head. These commands are provided for reviewer convenience; copying this dossier does not install the repository's private dependencies or media.

```sh
# PR175 production-playback and observer regressions
npm exec -w @sa/render-cli -- vitest run src/moving-support-fixture.test.mjs src/performance-contracts.test.mjs
# PR177 actual-main, direct-installer and shared child routing regressions
npm exec -w @ducktyper/cli -- vitest run tests/cli-open-handle.test.ts tests/cli-provision-output.test.ts tests/cli-output-pipe.test.ts tests/cli-subprocess-output.test.ts
# Complete local gate, on each branch and the combined worktree
npx dt verify
```

The complete patches below contain the test fixtures themselves, including their expected failure controls. The full workspace gates include these tests as well as lint, typechecks, repository tests, image bundle and Compose browser checks. Ordinary pre-push hooks were retained.

Historical CI evidence handling: after confirming each new remote head, the superseded175/177 signed terminal PASSED records were moved to retained archive directories, with every file's size and SHA256 checked before/after.483209470 and483209562 bytes were retained respectively; no current-head record was removed. CI source limits and qualification rules are unchanged. Historical passes are not assigned to revised heads.

Combined verification passed. Actual CLI observation through OS pipes returned one complete JSON document per movie (2790842 bytes negative,2534368 bytes positive), exit0. Against the reviewed combined packets, all35/32 selected PNG records,360 decoded hashes per movie and15 numeric findings per movie match exactly. The negative retains13PASS/2FAIL; the repaired movie retains15PASS. Only the two slipScope strings differ. The two command exits mean successful observation, not that every observed performance contract passed.

## CI snapshot at 2026-09-21T13:26:17.232153+00:00

- PR175 `d15ba32d73b161b5de642711cd65ee78e729337e` — ci/woodpecker/pr/ducktyper: SUCCESS; ci/zeo/ducktyper: SUCCESS.
- PR177 `94578d7f43ff1e583f515d5593503798b43c24be` — ci/zeo/ducktyper: ACTION_REQUIRED; ci/woodpecker/pr/ducktyper: PENDING.

PR177 has no new-head qualification receipt yet. The existing ACTION_REQUIRED says “awaiting fresh evidence”; pipeline66 is running. PR173 also still reports ACTION_REQUIRED on its trusted check, despite advisory acceptance. These are not merge-ready claims. The complete seven-head API snapshot is included below.

## Immutable head bindings

Generated 2026-09-21T13:26:57.342411+00:00

| PR | Reviewed parent | Revised head |
|---|---|---|
|175|7f0ade73aaca525cff62f82e99411d7c8f936f43|d15ba32d73b161b5de642711cd65ee78e729337e|
|177|82bed8b6f44f1a5f62ef11c7ad43fc095edb370c|94578d7f43ff1e583f515d5593503798b43c24be|

Local integration: `c0d3c9247c998e18d1aba137dd921529511d4987`, based on reviewed combined54b68003 plus only the two revision commits.

## PR175 complete revision patch

````diff
diff --git a/docs/COORDINATED_PERFORMANCE.md b/docs/COORDINATED_PERFORMANCE.md
index d16a101d..087187fc 100644
--- a/docs/COORDINATED_PERFORMANCE.md
+++ b/docs/COORDINATED_PERFORMANCE.md
@@ -145,7 +145,20 @@ Euclidean difference from the actual foot is measured in **delivery pixels**, us
 the existing `maxDistancePixels` tolerance. This handles translated, rotated,
 scaled and reflected support frames; subtracting world-space translations alone
 would not handle rotating supports. All matrices and anchors come from the render
-trace; the observer does not resolve the rig again.
+trace; the observer does not resolve the rig again. Captured `boneMatrices` map
+bone-local coordinates to delivery pixels: `resolveFrame` composes
+`sceneToDelivery × actorToScene × boneWorld` before emitting both the matrices
+and anchors. `createArticulatedPlayback` returns that same resolved frame for
+rendering and capture; the observer applies no additional actor/camera transform.
+
+The playback integration regression rotates the declared support bone by 30°
+under an actor translation of (300, 200), with both identity and non-identity
+(scale plus translation) delivery transforms. Independently authored matching
+rider motion measures drift and total slip below `1e-9` pixels. Removing only
+the support capture’s delivery transform fails by over 100 pixels; freezing
+the authored rider while the support turns fails drift and slip by over 10 pixels.
+This establishes the coordinate-space boundary through production playback,
+not painted-contact or continuous-time qualification.
 
 Missing/duplicate support actors or captures, invalid matrices and matrices with
 absolute determinant below `1e-12` yield UNKNOWN. This is drift relative to an
diff --git a/packages/render-cli/src/moving-support-fixture.test.mjs b/packages/render-cli/src/moving-support-fixture.test.mjs
index b7d35065..a03aa55b 100644
--- a/packages/render-cli/src/moving-support-fixture.test.mjs
+++ b/packages/render-cli/src/moving-support-fixture.test.mjs
@@ -130,3 +130,114 @@ it("rejects a slip declaration with only one sampled frame", () => {
   e.moments[0].articulated.performance[0].frames = [0, 1];
   expect(() => CompiledEpisodeSchema.parse(e)).toThrow(/slip requires/);
 });
+
+it.each([
+  [1, 1, 0, 0],
+  [2, 1.5, 28, 18],
+])(
+  "captures rotating support and anchors in the same delivery space (%j)",
+  async (sx, sy, tx, ty) => {
+    const e = structuredClone(episode),
+      m = e.moments[0];
+    e.moments = [m];
+    m.articulated.production.delivery.sceneToDelivery = [sx, 0, 0, sy, tx, ty];
+    for (const actor of m.articulated.production.actors) {
+      actor.actorToScene = [1, 0, 0, 1, 300, 200];
+      actor.rig.bones.find((bone) => bone.id === "root").bind.translation = [
+        0, 0,
+      ];
+      actor.rig.rotationChannels.push({
+        id: "support-turn",
+        bone: "root",
+        angleDomain: "unwrapped",
+        windingReferenceRad: 0,
+      });
+      actor.performances[0].constraints = [];
+      actor.performances[0].tracks = [
+        {
+          id: "support-turn",
+          bone: "root",
+          channel: "rotationDelta",
+          rotationChannelRef: "support-turn",
+          operation: "replace",
+          weight: 1,
+          priority: 0,
+          interpolation: { kind: "cubicBezier", controls: [0.4, 0, 0.6, 1] },
+          keys: [
+            { id: "start", tick: 0, value: [0] },
+            { id: "turned", tick: 48000, value: [Math.PI / 6] },
+            { id: "hold", tick: 96000, value: [Math.PI / 6] },
+          ],
+        },
+      ];
+    }
+    async function capture() {
+      const player = await createArticulatedPlayback(m.articulated, m, {
+        width: 1080,
+        height: 1080,
+        fps: 30,
+        experimentalArticulated: true,
+      });
+      return Array.from({ length: 60 }, (_, frame) => ({
+        frame,
+        entity: `articulated:${m.id}`,
+        data: { resolved: player.sample(frame).resolvedFrame },
+      }));
+    }
+    const captured = await capture();
+    const support = captured[30].data.resolved.actors.find(
+      (a) => a.id === "platform",
+    );
+    const expected = [
+      sx * Math.cos(Math.PI / 6),
+      sy / 2,
+      -sx / 2,
+      sy * Math.cos(Math.PI / 6),
+      sx * 300 + tx,
+      sy * 200 + ty,
+    ];
+    support.boneMatrices.root.forEach((value, i) =>
+      expect(value).toBeCloseTo(expected[i], 10),
+    );
+    const checks = assess(captured, e);
+    expect(checks).toHaveLength(2);
+    for (const check of checks) {
+      expect(check.status).toBe("pass");
+      expect(check.maximumDistancePixels).toBeLessThan(1e-9);
+      expect(check.integratedSlipPixels).toBeLessThan(1e-9);
+    }
+    // Deliberately remove the delivery transform from ONLY the captured support.
+    // This counterexample must fail: the positive fixture cannot hide mixed spaces.
+    const mixed = structuredClone(captured);
+    for (const row of mixed) {
+      const actor = row.data.resolved.actors.find((a) => a.id === "platform");
+      const [a, b, c, d, x, y] = actor.boneMatrices.root;
+      actor.boneMatrices.root = [
+        a / sx,
+        b / sy,
+        c / sx,
+        d / sy,
+        (x - tx) / sx - 300,
+        (y - ty) / sy - 200,
+      ];
+    }
+    expect(
+      assess(mixed, e).every(
+        (c) => c.status === "fail" && c.maximumDistancePixels > 100,
+      ),
+    ).toBe(true);
+    // Author a stationary rider while the independently declared support still turns.
+    for (const key of m.articulated.production.actors.find(
+      (a) => a.id === "performer",
+    ).performances[0].tracks[0].keys)
+      key.value = [0];
+    expect(
+      assess(await capture(), e).every(
+        (c) =>
+          c.status === "fail" &&
+          c.maximumDistancePixels > 10 &&
+          c.integratedSlipPixels > 10,
+      ),
+    ).toBe(true);
+  },
+);
diff --git a/packages/render-cli/src/performance-contracts.mjs b/packages/render-cli/src/performance-contracts.mjs
index b4907583..f3d94abf 100644
--- a/packages/render-cli/src/performance-contracts.mjs
+++ b/packages/render-cli/src/performance-contracts.mjs
@@ -93,7 +93,7 @@ function withStanceSlip(result, samples, c, fps, matrices) {
       samples[steps.indexOf(peak) + 1].frame,
     ],
     slipScope:
-      "Discrete captured anchor path length in delivery pixels; moving support advects the previous anchor to the next frame. No subframe or painted-contact claim",
+      "Discrete captured anchor path length in delivery pixels; captured boneMatrices map bone-local coordinates to delivery pixels after actorToScene and sceneToDelivery, matching captured anchors. Moving support advects the previous anchor to the next frame. No subframe or painted-contact claim",
   };
 }
 function stance(samples, c, fps) {
````

## PR175 complete cumulative PR patch (base6022dda8)

````diff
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
index 0451c9df..087187fc 100644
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
@@ -116,3 +130,79 @@ moving supports, continuous-time extrema, acoustic stress, phonetic accuracy,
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
+trace; the observer does not resolve the rig again. Captured `boneMatrices` map
+bone-local coordinates to delivery pixels: `resolveFrame` composes
+`sceneToDelivery × actorToScene × boneWorld` before emitting both the matrices
+and anchors. `createArticulatedPlayback` returns that same resolved frame for
+rendering and capture; the observer applies no additional actor/camera transform.
+
+The playback integration regression rotates the declared support bone by 30°
+under an actor translation of (300, 200), with both identity and non-identity
+(scale plus translation) delivery transforms. Independently authored matching
+rider motion measures drift and total slip below `1e-9` pixels. Removing only
+the support capture’s delivery transform fails by over 100 pixels; freezing
+the authored rider while the support turns fails drift and slip by over 10 pixels.
+This establishes the coordinate-space boundary through production playback,
+not painted-contact or continuous-time qualification.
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
index 00000000..a03aa55b
--- /dev/null
+++ b/packages/render-cli/src/moving-support-fixture.test.mjs
@@ -0,0 +1,243 @@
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
+
+it.each([
+  [1, 1, 0, 0],
+  [2, 1.5, 28, 18],
+])(
+  "captures rotating support and anchors in the same delivery space (%j)",
+  async (sx, sy, tx, ty) => {
+    const e = structuredClone(episode),
+      m = e.moments[0];
+    e.moments = [m];
+    m.articulated.production.delivery.sceneToDelivery = [sx, 0, 0, sy, tx, ty];
+    for (const actor of m.articulated.production.actors) {
+      actor.actorToScene = [1, 0, 0, 1, 300, 200];
+      actor.rig.bones.find((bone) => bone.id === "root").bind.translation = [
+        0, 0,
+      ];
+      actor.rig.rotationChannels.push({
+        id: "support-turn",
+        bone: "root",
+        angleDomain: "unwrapped",
+        windingReferenceRad: 0,
+      });
+      actor.performances[0].constraints = [];
+      actor.performances[0].tracks = [
+        {
+          id: "support-turn",
+          bone: "root",
+          channel: "rotationDelta",
+          rotationChannelRef: "support-turn",
+          operation: "replace",
+          weight: 1,
+          priority: 0,
+          interpolation: { kind: "cubicBezier", controls: [0.4, 0, 0.6, 1] },
+          keys: [
+            { id: "start", tick: 0, value: [0] },
+            { id: "turned", tick: 48000, value: [Math.PI / 6] },
+            { id: "hold", tick: 96000, value: [Math.PI / 6] },
+          ],
+        },
+      ];
+    }
+    async function capture() {
+      const player = await createArticulatedPlayback(m.articulated, m, {
+        width: 1080,
+        height: 1080,
+        fps: 30,
+        experimentalArticulated: true,
+      });
+      return Array.from({ length: 60 }, (_, frame) => ({
+        frame,
+        entity: `articulated:${m.id}`,
+        data: { resolved: player.sample(frame).resolvedFrame },
+      }));
+    }
+    const captured = await capture();
+    const support = captured[30].data.resolved.actors.find(
+      (a) => a.id === "platform",
+    );
+    const expected = [
+      sx * Math.cos(Math.PI / 6),
+      sy / 2,
+      -sx / 2,
+      sy * Math.cos(Math.PI / 6),
+      sx * 300 + tx,
+      sy * 200 + ty,
+    ];
+    support.boneMatrices.root.forEach((value, i) =>
+      expect(value).toBeCloseTo(expected[i], 10),
+    );
+    const checks = assess(captured, e);
+    expect(checks).toHaveLength(2);
+    for (const check of checks) {
+      expect(check.status).toBe("pass");
+      expect(check.maximumDistancePixels).toBeLessThan(1e-9);
+      expect(check.integratedSlipPixels).toBeLessThan(1e-9);
+    }
+    // Deliberately remove the delivery transform from ONLY the captured support.
+    // This counterexample must fail: the positive fixture cannot hide mixed spaces.
+    const mixed = structuredClone(captured);
+    for (const row of mixed) {
+      const actor = row.data.resolved.actors.find((a) => a.id === "platform");
+      const [a, b, c, d, x, y] = actor.boneMatrices.root;
+      actor.boneMatrices.root = [
+        a / sx,
+        b / sy,
+        c / sx,
+        d / sy,
+        (x - tx) / sx - 300,
+        (y - ty) / sy - 200,
+      ];
+    }
+    expect(
+      assess(mixed, e).every(
+        (c) => c.status === "fail" && c.maximumDistancePixels > 100,
+      ),
+    ).toBe(true);
+    // Author a stationary rider while the independently declared support still turns.
+    for (const key of m.articulated.production.actors.find(
+      (a) => a.id === "performer",
+    ).performances[0].tracks[0].keys)
+      key.value = [0];
+    expect(
+      assess(await capture(), e).every(
+        (c) =>
+          c.status === "fail" &&
+          c.maximumDistancePixels > 10 &&
+          c.integratedSlipPixels > 10,
+      ),
+    ).toBe(true);
+  },
+);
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
index bb6f1e7a..f3d94abf 100644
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
+      "Discrete captured anchor path length in delivery pixels; captured boneMatrices map bone-local coordinates to delivery pixels after actorToScene and sceneToDelivery, matching captured anchors. Moving support advects the previous anchor to the next frame. No subframe or painted-contact claim",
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
````

## PR177 complete revision patch

````diff
diff --git a/docs/CLI.md b/docs/CLI.md
index 13b6e2f1..030c5634 100644
--- a/docs/CLI.md
+++ b/docs/CLI.md
@@ -164,3 +164,17 @@ successful render; `--baseline=<render>` remains the visual-reference route.
 `rigging-lab-status` preserve exploratory inputs, failures, review packets and
 lineage under `$SA_MEDIA_ROOT/store/rigging-lab`. Grandfathered attempts must be forked;
 no disposition changes production acceptance. See [the lab contract](rigging/lab-v1.md).
+
+### JSON output and process termination
+
+Command-handler progress written through `writeText` is scoped to stderr under
+`--json`; text-mode output is unchanged. Subprocess wrappers route child stdout
+to stderr in JSON mode, including the direct npm installer used by worktree
+provisioning. Git subprocesses outside the wrapper capture their output rather
+than inheriting stdout. The CLI emits the outcome as the stdout JSON document,
+including a structured environment error when a command rejects unexpectedly.
+
+After the outcome or error, the process flushes queued stdout and stderr writes
+before explicitly exiting with the command's code. A leftover interval or other
+handle cannot keep a completed command alive. This waits for writable streams to
+drain; it does not impose a timeout on a consumer that stops reading a pipe.
diff --git a/packages/cli/src/commands/ops.ts b/packages/cli/src/commands/ops.ts
index 035c49ba..7c9f14cd 100644
--- a/packages/cli/src/commands/ops.ts
+++ b/packages/cli/src/commands/ops.ts
@@ -405,6 +405,7 @@ export const opsCommands: CommandDefinition[] = [
         branch: flagString(ctx, "branch"),
         from: flagString(ctx, "from") ?? "origin/main",
         skipCreate: flagBool(ctx, "skip-create"),
+        json: ctx.global.json,
       });
     },
   },
diff --git a/packages/cli/src/format.ts b/packages/cli/src/format.ts
index 4c17ba9f..6288f2af 100644
--- a/packages/cli/src/format.ts
+++ b/packages/cli/src/format.ts
@@ -1,5 +1,7 @@
 // packages/cli/src/format.ts — text / JSON output
 
+import { AsyncLocalStorage } from "node:async_hooks";
+
 import type {
   CatalogPayload,
   CliOutcome,
@@ -7,12 +9,21 @@ import type {
   GlobalFlags,
 } from "./types.js";
 
+const commandJsonMode = new AsyncLocalStorage<boolean>();
+
+/** Keep handler progress off JSON stdout without changing text-mode output. */
+export function withCommandOutput<T>(json: boolean, action: () => T): T {
+  return commandJsonMode.run(json, action);
+}
+
 export function writeJson(data: unknown): void {
   process.stdout.write(`${JSON.stringify(data, null, 2)}\n`);
 }
 
 export function writeText(line: string): void {
-  process.stdout.write(`${line}\n`);
+  (commandJsonMode.getStore() ? process.stderr : process.stdout).write(
+    `${line}\n`,
+  );
 }
 
 export function writeErr(line: string): void {
diff --git a/packages/cli/src/main.ts b/packages/cli/src/main.ts
index be1751c7..49abbf73 100644
--- a/packages/cli/src/main.ts
+++ b/packages/cli/src/main.ts
@@ -5,8 +5,9 @@ import {
   formatCommandHelp,
   formatRootHelp,
   writeErr,
+  withCommandOutput,
 } from "./format.js";
-import { exitCodeFor, usageError } from "./outcome.js";
+import { environmentError, exitCodeFor, usageError } from "./outcome.js";
 import { missingRequired, parseArgv } from "./parse.js";
 import { buildRegistry, CLI_VERSION } from "./registry.js";
 import { findRepoRoot } from "./repo.js";
@@ -38,7 +39,9 @@ export async function run(argv: string[]): Promise<number> {
   if (global.version && !commandName) {
     const versionCmd = commands.find((c) => c.name === "version")!;
     const ctx = makeCtx(args, positionals, raw, global);
-    const outcome = await versionCmd.handler(ctx);
+    const outcome = await withCommandOutput(global.json, () =>
+      versionCmd.handler(ctx),
+    );
     emitOutcome(outcome, global, versionCmd);
     return exitCodeFor(outcome);
   }
@@ -102,7 +105,7 @@ export async function run(argv: string[]): Promise<number> {
   }
 
   const ctx = makeCtx(args, positionals, raw, global);
-  const outcome = await cmd.handler(ctx);
+  const outcome = await withCommandOutput(global.json, () => cmd.handler(ctx));
   emitOutcome(outcome, global, cmd);
   return exitCodeFor(outcome);
 }
@@ -122,6 +125,13 @@ function makeCtx(
   };
 }
 
+/** Flush queued pipe writes, then terminate even if a handler leaked a handle. */
+function exitAfterFlush(code: number): void {
+  process.stdout.write("", () => {
+    process.stderr.write("", () => process.exit(code));
+  });
+}
+
 const isMain =
   process.argv[1] &&
   (process.argv[1].endsWith("main.ts") ||
@@ -131,12 +141,24 @@ const isMain =
 if (isMain) {
   run(process.argv.slice(2)).then(
     (code) => {
-      // Let pending stdout/stderr writes drain, including large piped JSON.
-      process.exitCode = code;
+      exitAfterFlush(code);
     },
     (err) => {
       writeErr(err instanceof Error ? (err.stack ?? err.message) : String(err));
-      process.exitCode = 3;
+      if (process.argv.includes("--json")) {
+        emitOutcome(
+          environmentError(err instanceof Error ? err.message : String(err)),
+          {
+            json: true,
+            tips: false,
+            dryRun: false,
+            noColor: Boolean(process.env.NO_COLOR),
+            help: false,
+            version: false,
+          },
+        );
+      }
+      exitAfterFlush(3);
     },
   );
 }
diff --git a/packages/cli/src/ops/worktree/provision.ts b/packages/cli/src/ops/worktree/provision.ts
index 3d944028..206af68e 100644
--- a/packages/cli/src/ops/worktree/provision.ts
+++ b/packages/cli/src/ops/worktree/provision.ts
@@ -56,6 +56,7 @@ export type ProvisionOpts = {
   readonly branch?: string;
   readonly from?: string;
   readonly skipCreate?: boolean;
+  readonly json?: boolean;
 };
 
 function git(
@@ -233,7 +234,7 @@ export async function provisionWorktree(
     cwd: target,
     encoding: "utf8",
     env: process.env,
-    stdio: "inherit",
+    stdio: opts.json ? ["inherit", 2, 2] : "inherit",
   });
   if (npm.status !== 0) {
     return checkFailure(`npm install failed (exit ${npm.status ?? 1})`);
diff --git a/packages/cli/tests/cli-open-handle.test.ts b/packages/cli/tests/cli-open-handle.test.ts
new file mode 100644
index 00000000..e7765c21
--- /dev/null
+++ b/packages/cli/tests/cli-open-handle.test.ts
@@ -0,0 +1,57 @@
+import { spawnSync } from "node:child_process";
+import { fileURLToPath } from "node:url";
+import { expect, it } from "vitest";
+
+const main = new URL("../src/main.ts", import.meta.url);
+const meta = new URL("../src/commands/meta.ts", import.meta.url);
+const repoRoot = fileURLToPath(new URL("../../../", import.meta.url));
+const diagnostic = "fixture diagnostic\n".repeat(10_000);
+
+it.each([0, 1, 3])(
+  "flushes JSON and stderr, then exits %s despite a command's open interval",
+  (code) => {
+    const program = `
+    import {metaCommands} from ${JSON.stringify(meta.href)};
+    metaCommands.push({...metaCommands[0], name:"fixture-open-handle", flags:[],
+      handler: async () => {
+        setInterval(() => {}, 1000);
+        process.stderr.write(${JSON.stringify(diagnostic)});
+        if (${code} === 3) throw new Error("fixture rejection");
+        return {kind:${JSON.stringify(code === 0 ? "ok" : "check-failure")}, data:{payload:"x".repeat(100000)}};
+      },
+    });
+    process.argv = [process.execPath, ${JSON.stringify(fileURLToPath(main))}, "fixture-open-handle", "--json"];
+    await import(${JSON.stringify(main.href)});
+  `;
+    const result = spawnSync(
+      process.execPath,
+      ["--import", "tsx", "--input-type=module", "--eval", program],
+      {
+        cwd: repoRoot,
+        encoding: "utf8",
+        timeout: 5000,
+        maxBuffer: 4 * 1024 * 1024,
+      },
+    );
+    expect(result.error).toBeUndefined();
+    expect(result.status).toBe(code);
+    expect(result.stderr.startsWith(diagnostic)).toBe(true);
+    const output: unknown = JSON.parse(result.stdout);
+    if (code === 3) {
+      expect(output).toMatchObject({ ok: false, kind: "environment-error" });
+      expect((output as { message: string }).message).toContain(
+        "fixture rejection",
+      );
+      expect(result.stderr).toContain("fixture rejection");
+    } else {
+      expect(Buffer.byteLength(result.stdout)).toBeGreaterThan(65_536);
+      expect(output).toMatchObject({
+        ok: code === 0,
+        kind: code === 0 ? "ok" : "check-failure",
+        data: { payload: "x".repeat(100000) },
+      });
+      expect(result.stderr).toBe(diagnostic);
+    }
+  },
+  10_000,
+);
diff --git a/packages/cli/tests/cli-output-pipe.test.ts b/packages/cli/tests/cli-output-pipe.test.ts
index cb7d8b0e..fc397cca 100644
--- a/packages/cli/tests/cli-output-pipe.test.ts
+++ b/packages/cli/tests/cli-output-pipe.test.ts
@@ -1,5 +1,7 @@
 import { spawnSync } from "node:child_process";
 import path from "node:path";
+import { randomUUID } from "node:crypto";
+import { tmpdir } from "node:os";
 import { fileURLToPath } from "node:url";
 import { describe, expect, it } from "vitest";
 
@@ -39,3 +41,19 @@ describe("CLI output through a pipe", () => {
     expect(result.stderr).toContain("Unknown command");
   });
 });
+
+it("keeps in-process progress off JSON stdout on provisioning refusal", () => {
+  const result = invoke(
+    "worktree-provision",
+    "--skip-create",
+    `--path=${path.join(tmpdir(), `dt-missing-${randomUUID()}`)}`,
+    "--json",
+  );
+  expect(result.error).toBeUndefined();
+  expect(result.status).toBe(3);
+  expect(JSON.parse(result.stdout)).toMatchObject({
+    ok: false,
+    kind: "environment-error",
+  });
+  expect(result.stderr).toContain("[1/4] skip-create");
+});
diff --git a/packages/cli/tests/cli-provision-output.test.ts b/packages/cli/tests/cli-provision-output.test.ts
new file mode 100644
index 00000000..d9d8d83d
--- /dev/null
+++ b/packages/cli/tests/cli-provision-output.test.ts
@@ -0,0 +1,74 @@
+import { execFileSync, spawnSync } from "node:child_process";
+import { mkdtempSync, mkdirSync, writeFileSync, rmSync } from "node:fs";
+import os from "node:os";
+import path from "node:path";
+import { fileURLToPath } from "node:url";
+import { expect, it } from "vitest";
+import { isolatedGitEnvironment } from "../src/ops/worktree/provision.js";
+
+const repoRoot = fileURLToPath(new URL("../../../", import.meta.url));
+it.each([true, false])(
+  "preserves provisioning output and exit status with json=%s",
+  (json) => {
+    const directory = mkdtempSync(
+      path.join(os.tmpdir(), "dt-provision-output-"),
+    );
+    try {
+      execFileSync("git", ["init", "-q", directory], {
+        env: isolatedGitEnvironment(),
+      });
+      writeFileSync(path.join(directory, ".env"), "# isolated test fixture\n");
+      const target = path.join(directory, "tree");
+      mkdirSync(target);
+      const bin = path.join(directory, "bin");
+      mkdirSync(bin);
+      // An isolated failing installer: no dependencies, network or real worktree changed.
+      writeFileSync(
+        path.join(bin, "npm"),
+        `#!${process.execPath}\nprocess.stdout.write("installer-out\\n".repeat(10000));process.stderr.write("installer-err\\n");process.exitCode=1;\n`,
+        { mode: 0o755 },
+      );
+      const program = `
+      import {provisionWorktree} from ${JSON.stringify(new URL("../src/ops/worktree/provision.ts", import.meta.url).href)};
+      import {emitOutcome, withCommandOutput} from ${JSON.stringify(new URL("../src/format.ts", import.meta.url).href)};
+      import {exitCodeFor} from ${JSON.stringify(new URL("../src/outcome.ts", import.meta.url).href)};
+      const outcome = await withCommandOutput(${json}, () => provisionWorktree(${JSON.stringify(directory)}, {path:${JSON.stringify(target)}, skipCreate:true, json:${json}}));
+      emitOutcome(outcome, {json:${json},tips:false,dryRun:false,noColor:true,help:false,version:false});
+      process.exitCode = exitCodeFor(outcome);
+    `;
+      const result = spawnSync(
+        process.execPath,
+        ["--import", "tsx", "--input-type=module", "--eval", program],
+        {
+          cwd: repoRoot,
+          encoding: "utf8",
+          timeout: 5000,
+          maxBuffer: 4 * 1024 * 1024,
+          env: {
+            ...isolatedGitEnvironment(),
+            PATH: `${bin}${path.delimiter}${process.env.PATH}`,
+          },
+        },
+      );
+      expect(result.error).toBeUndefined();
+      expect(result.status).toBe(1);
+      if (json) {
+        expect(JSON.parse(result.stdout)).toMatchObject({
+          ok: false,
+          kind: "check-failure",
+        });
+        expect(result.stderr).toContain("[3/4] npm install");
+        expect(result.stderr.replace("installer-err\n", "")).toContain(
+          "installer-out\n".repeat(10000),
+        );
+      } else {
+        expect(result.stdout).toContain("[3/4] npm install");
+        expect(result.stdout).toContain("installer-out\n".repeat(10000));
+      }
+      expect(result.stderr).toContain("installer-err\n");
+    } finally {
+      rmSync(directory, { recursive: true, force: true });
+    }
+  },
+  10_000,
+);
````

## PR177 complete cumulative PR patch (base6022dda8)

````diff
diff --git a/docs/CLI.md b/docs/CLI.md
index 9f0af350..030c5634 100644
--- a/docs/CLI.md
+++ b/docs/CLI.md
@@ -43,7 +43,7 @@ such as `sa-snapshot CMD=...` and `flatten-src` remain available.
 3. **Global flags** — `--json`, `--tips` / `--no-tips`, `--dry-run`, `--help`, `--version`, `--no-color`.
 4. **No prompts** — missing flags exit `2` with Fix / Did you mean.
 5. **Exit codes** — `0` ok, `1` check failure, `2` usage, `3` environment.
-6. **JSON** — `--json` → structured stdout only; tips/progress on stderr.
+6. **JSON** — `--json` → structured stdout only; tips/progress and inherited child-process output go to stderr. Pending writes drain before process exit, including large observation packets piped to agents.
 7. **Discovery** — `dt commands --json` is the machine catalog.
 
 ## Quick start
@@ -164,3 +164,17 @@ successful render; `--baseline=<render>` remains the visual-reference route.
 `rigging-lab-status` preserve exploratory inputs, failures, review packets and
 lineage under `$SA_MEDIA_ROOT/store/rigging-lab`. Grandfathered attempts must be forked;
 no disposition changes production acceptance. See [the lab contract](rigging/lab-v1.md).
+
+### JSON output and process termination
+
+Command-handler progress written through `writeText` is scoped to stderr under
+`--json`; text-mode output is unchanged. Subprocess wrappers route child stdout
+to stderr in JSON mode, including the direct npm installer used by worktree
+provisioning. Git subprocesses outside the wrapper capture their output rather
+than inheriting stdout. The CLI emits the outcome as the stdout JSON document,
+including a structured environment error when a command rejects unexpectedly.
+
+After the outcome or error, the process flushes queued stdout and stderr writes
+before explicitly exiting with the command's code. A leftover interval or other
+handle cannot keep a completed command alive. This waits for writable streams to
+drain; it does not impose a timeout on a consumer that stops reading a pipe.
diff --git a/packages/cli/src/commands/ops.ts b/packages/cli/src/commands/ops.ts
index 035c49ba..7c9f14cd 100644
--- a/packages/cli/src/commands/ops.ts
+++ b/packages/cli/src/commands/ops.ts
@@ -405,6 +405,7 @@ export const opsCommands: CommandDefinition[] = [
         branch: flagString(ctx, "branch"),
         from: flagString(ctx, "from") ?? "origin/main",
         skipCreate: flagBool(ctx, "skip-create"),
+        json: ctx.global.json,
       });
     },
   },
diff --git a/packages/cli/src/format.ts b/packages/cli/src/format.ts
index 4c17ba9f..6288f2af 100644
--- a/packages/cli/src/format.ts
+++ b/packages/cli/src/format.ts
@@ -1,5 +1,7 @@
 // packages/cli/src/format.ts — text / JSON output
 
+import { AsyncLocalStorage } from "node:async_hooks";
+
 import type {
   CatalogPayload,
   CliOutcome,
@@ -7,12 +9,21 @@ import type {
   GlobalFlags,
 } from "./types.js";
 
+const commandJsonMode = new AsyncLocalStorage<boolean>();
+
+/** Keep handler progress off JSON stdout without changing text-mode output. */
+export function withCommandOutput<T>(json: boolean, action: () => T): T {
+  return commandJsonMode.run(json, action);
+}
+
 export function writeJson(data: unknown): void {
   process.stdout.write(`${JSON.stringify(data, null, 2)}\n`);
 }
 
 export function writeText(line: string): void {
-  process.stdout.write(`${line}\n`);
+  (commandJsonMode.getStore() ? process.stderr : process.stdout).write(
+    `${line}\n`,
+  );
 }
 
 export function writeErr(line: string): void {
diff --git a/packages/cli/src/main.ts b/packages/cli/src/main.ts
index 6e117fdb..49abbf73 100644
--- a/packages/cli/src/main.ts
+++ b/packages/cli/src/main.ts
@@ -5,8 +5,9 @@ import {
   formatCommandHelp,
   formatRootHelp,
   writeErr,
+  withCommandOutput,
 } from "./format.js";
-import { exitCodeFor, usageError } from "./outcome.js";
+import { environmentError, exitCodeFor, usageError } from "./outcome.js";
 import { missingRequired, parseArgv } from "./parse.js";
 import { buildRegistry, CLI_VERSION } from "./registry.js";
 import { findRepoRoot } from "./repo.js";
@@ -38,7 +39,9 @@ export async function run(argv: string[]): Promise<number> {
   if (global.version && !commandName) {
     const versionCmd = commands.find((c) => c.name === "version")!;
     const ctx = makeCtx(args, positionals, raw, global);
-    const outcome = await versionCmd.handler(ctx);
+    const outcome = await withCommandOutput(global.json, () =>
+      versionCmd.handler(ctx),
+    );
     emitOutcome(outcome, global, versionCmd);
     return exitCodeFor(outcome);
   }
@@ -102,7 +105,7 @@ export async function run(argv: string[]): Promise<number> {
   }
 
   const ctx = makeCtx(args, positionals, raw, global);
-  const outcome = await cmd.handler(ctx);
+  const outcome = await withCommandOutput(global.json, () => cmd.handler(ctx));
   emitOutcome(outcome, global, cmd);
   return exitCodeFor(outcome);
 }
@@ -122,6 +125,13 @@ function makeCtx(
   };
 }
 
+/** Flush queued pipe writes, then terminate even if a handler leaked a handle. */
+function exitAfterFlush(code: number): void {
+  process.stdout.write("", () => {
+    process.stderr.write("", () => process.exit(code));
+  });
+}
+
 const isMain =
   process.argv[1] &&
   (process.argv[1].endsWith("main.ts") ||
@@ -130,10 +140,25 @@ const isMain =
 
 if (isMain) {
   run(process.argv.slice(2)).then(
-    (code) => process.exit(code),
+    (code) => {
+      exitAfterFlush(code);
+    },
     (err) => {
       writeErr(err instanceof Error ? (err.stack ?? err.message) : String(err));
-      process.exit(3);
+      if (process.argv.includes("--json")) {
+        emitOutcome(
+          environmentError(err instanceof Error ? err.message : String(err)),
+          {
+            json: true,
+            tips: false,
+            dryRun: false,
+            noColor: Boolean(process.env.NO_COLOR),
+            help: false,
+            version: false,
+          },
+        );
+      }
+      exitAfterFlush(3);
     },
   );
 }
diff --git a/packages/cli/src/ops/worktree/provision.ts b/packages/cli/src/ops/worktree/provision.ts
index 3d944028..206af68e 100644
--- a/packages/cli/src/ops/worktree/provision.ts
+++ b/packages/cli/src/ops/worktree/provision.ts
@@ -56,6 +56,7 @@ export type ProvisionOpts = {
   readonly branch?: string;
   readonly from?: string;
   readonly skipCreate?: boolean;
+  readonly json?: boolean;
 };
 
 function git(
@@ -233,7 +234,7 @@ export async function provisionWorktree(
     cwd: target,
     encoding: "utf8",
     env: process.env,
-    stdio: "inherit",
+    stdio: opts.json ? ["inherit", 2, 2] : "inherit",
   });
   if (npm.status !== 0) {
     return checkFailure(`npm install failed (exit ${npm.status ?? 1})`);
diff --git a/packages/cli/src/run.ts b/packages/cli/src/run.ts
index 3cd94b3c..84f16357 100644
--- a/packages/cli/src/run.ts
+++ b/packages/cli/src/run.ts
@@ -22,6 +22,8 @@ export type SpawnSpec = {
   env?: NodeJS.ProcessEnv;
   /** If true, inherit stdio; else pipe and capture (default inherit). */
   inherit?: boolean;
+  /** Keep child diagnostics off structured parent stdout. */
+  stdoutToStderr?: boolean;
 };
 
 export async function spawnExit(spec: SpawnSpec): Promise<number> {
@@ -30,7 +32,11 @@ export async function spawnExit(spec: SpawnSpec): Promise<number> {
     const child = spawn(spec.cmd, spec.args, {
       cwd: spec.cwd,
       env: spec.env ?? process.env,
-      stdio: inherit ? "inherit" : "pipe",
+      stdio: inherit
+        ? spec.stdoutToStderr
+          ? ["inherit", 2, 2]
+          : "inherit"
+        : "pipe",
       shell: false,
     });
     child.on("error", reject);
@@ -55,6 +61,7 @@ export async function runSpawn(
     const code = await spawnExit({
       ...spec,
       cwd: spec.cwd ?? ctx.repoRoot,
+      stdoutToStderr: ctx.global.json || spec.stdoutToStderr,
     });
     return fromExitCode(code, label);
   } catch (err) {
diff --git a/packages/cli/tests/cli-open-handle.test.ts b/packages/cli/tests/cli-open-handle.test.ts
new file mode 100644
index 00000000..e7765c21
--- /dev/null
+++ b/packages/cli/tests/cli-open-handle.test.ts
@@ -0,0 +1,57 @@
+import { spawnSync } from "node:child_process";
+import { fileURLToPath } from "node:url";
+import { expect, it } from "vitest";
+
+const main = new URL("../src/main.ts", import.meta.url);
+const meta = new URL("../src/commands/meta.ts", import.meta.url);
+const repoRoot = fileURLToPath(new URL("../../../", import.meta.url));
+const diagnostic = "fixture diagnostic\n".repeat(10_000);
+
+it.each([0, 1, 3])(
+  "flushes JSON and stderr, then exits %s despite a command's open interval",
+  (code) => {
+    const program = `
+    import {metaCommands} from ${JSON.stringify(meta.href)};
+    metaCommands.push({...metaCommands[0], name:"fixture-open-handle", flags:[],
+      handler: async () => {
+        setInterval(() => {}, 1000);
+        process.stderr.write(${JSON.stringify(diagnostic)});
+        if (${code} === 3) throw new Error("fixture rejection");
+        return {kind:${JSON.stringify(code === 0 ? "ok" : "check-failure")}, data:{payload:"x".repeat(100000)}};
+      },
+    });
+    process.argv = [process.execPath, ${JSON.stringify(fileURLToPath(main))}, "fixture-open-handle", "--json"];
+    await import(${JSON.stringify(main.href)});
+  `;
+    const result = spawnSync(
+      process.execPath,
+      ["--import", "tsx", "--input-type=module", "--eval", program],
+      {
+        cwd: repoRoot,
+        encoding: "utf8",
+        timeout: 5000,
+        maxBuffer: 4 * 1024 * 1024,
+      },
+    );
+    expect(result.error).toBeUndefined();
+    expect(result.status).toBe(code);
+    expect(result.stderr.startsWith(diagnostic)).toBe(true);
+    const output: unknown = JSON.parse(result.stdout);
+    if (code === 3) {
+      expect(output).toMatchObject({ ok: false, kind: "environment-error" });
+      expect((output as { message: string }).message).toContain(
+        "fixture rejection",
+      );
+      expect(result.stderr).toContain("fixture rejection");
+    } else {
+      expect(Buffer.byteLength(result.stdout)).toBeGreaterThan(65_536);
+      expect(output).toMatchObject({
+        ok: code === 0,
+        kind: code === 0 ? "ok" : "check-failure",
+        data: { payload: "x".repeat(100000) },
+      });
+      expect(result.stderr).toBe(diagnostic);
+    }
+  },
+  10_000,
+);
diff --git a/packages/cli/tests/cli-output-pipe.test.ts b/packages/cli/tests/cli-output-pipe.test.ts
new file mode 100644
index 00000000..fc397cca
--- /dev/null
+++ b/packages/cli/tests/cli-output-pipe.test.ts
@@ -0,0 +1,59 @@
+import { spawnSync } from "node:child_process";
+import path from "node:path";
+import { randomUUID } from "node:crypto";
+import { tmpdir } from "node:os";
+import { fileURLToPath } from "node:url";
+import { describe, expect, it } from "vitest";
+
+import { getCatalog } from "../src/catalog.js";
+
+const cli = fileURLToPath(new URL("../bin/dt.mjs", import.meta.url));
+const repoRoot = path.resolve(path.dirname(cli), "../../..");
+
+function invoke(...args: string[]) {
+  return spawnSync(process.execPath, [cli, ...args], {
+    cwd: repoRoot,
+    encoding: "utf8",
+    maxBuffer: 4 * 1024 * 1024,
+    timeout: 20_000,
+  });
+}
+
+describe("CLI output through a pipe", () => {
+  it("drains a complete catalog larger than the pipe buffer before exiting", () => {
+    const expected = `${JSON.stringify(getCatalog(), null, 2)}\n`;
+    expect(Buffer.byteLength(expected)).toBeGreaterThan(65_536);
+    const result = invoke("commands", "--json");
+    expect(result.error).toBeUndefined();
+    expect(result.status).toBe(0);
+    expect(result.stdout).toBe(expected);
+    expect(JSON.parse(result.stdout)).toEqual(getCatalog());
+  });
+
+  it("preserves usage exit status and its JSON error payload", () => {
+    const result = invoke("not-a-ducktyper-command", "--json");
+    expect(result.error).toBeUndefined();
+    expect(result.status).toBe(2);
+    expect(JSON.parse(result.stdout)).toMatchObject({
+      ok: false,
+      kind: "usage-error",
+    });
+    expect(result.stderr).toContain("Unknown command");
+  });
+});
+
+it("keeps in-process progress off JSON stdout on provisioning refusal", () => {
+  const result = invoke(
+    "worktree-provision",
+    "--skip-create",
+    `--path=${path.join(tmpdir(), `dt-missing-${randomUUID()}`)}`,
+    "--json",
+  );
+  expect(result.error).toBeUndefined();
+  expect(result.status).toBe(3);
+  expect(JSON.parse(result.stdout)).toMatchObject({
+    ok: false,
+    kind: "environment-error",
+  });
+  expect(result.stderr).toContain("[1/4] skip-create");
+});
diff --git a/packages/cli/tests/cli-provision-output.test.ts b/packages/cli/tests/cli-provision-output.test.ts
new file mode 100644
index 00000000..d9d8d83d
--- /dev/null
+++ b/packages/cli/tests/cli-provision-output.test.ts
@@ -0,0 +1,74 @@
+import { execFileSync, spawnSync } from "node:child_process";
+import { mkdtempSync, mkdirSync, writeFileSync, rmSync } from "node:fs";
+import os from "node:os";
+import path from "node:path";
+import { fileURLToPath } from "node:url";
+import { expect, it } from "vitest";
+import { isolatedGitEnvironment } from "../src/ops/worktree/provision.js";
+
+const repoRoot = fileURLToPath(new URL("../../../", import.meta.url));
+it.each([true, false])(
+  "preserves provisioning output and exit status with json=%s",
+  (json) => {
+    const directory = mkdtempSync(
+      path.join(os.tmpdir(), "dt-provision-output-"),
+    );
+    try {
+      execFileSync("git", ["init", "-q", directory], {
+        env: isolatedGitEnvironment(),
+      });
+      writeFileSync(path.join(directory, ".env"), "# isolated test fixture\n");
+      const target = path.join(directory, "tree");
+      mkdirSync(target);
+      const bin = path.join(directory, "bin");
+      mkdirSync(bin);
+      // An isolated failing installer: no dependencies, network or real worktree changed.
+      writeFileSync(
+        path.join(bin, "npm"),
+        `#!${process.execPath}\nprocess.stdout.write("installer-out\\n".repeat(10000));process.stderr.write("installer-err\\n");process.exitCode=1;\n`,
+        { mode: 0o755 },
+      );
+      const program = `
+      import {provisionWorktree} from ${JSON.stringify(new URL("../src/ops/worktree/provision.ts", import.meta.url).href)};
+      import {emitOutcome, withCommandOutput} from ${JSON.stringify(new URL("../src/format.ts", import.meta.url).href)};
+      import {exitCodeFor} from ${JSON.stringify(new URL("../src/outcome.ts", import.meta.url).href)};
+      const outcome = await withCommandOutput(${json}, () => provisionWorktree(${JSON.stringify(directory)}, {path:${JSON.stringify(target)}, skipCreate:true, json:${json}}));
+      emitOutcome(outcome, {json:${json},tips:false,dryRun:false,noColor:true,help:false,version:false});
+      process.exitCode = exitCodeFor(outcome);
+    `;
+      const result = spawnSync(
+        process.execPath,
+        ["--import", "tsx", "--input-type=module", "--eval", program],
+        {
+          cwd: repoRoot,
+          encoding: "utf8",
+          timeout: 5000,
+          maxBuffer: 4 * 1024 * 1024,
+          env: {
+            ...isolatedGitEnvironment(),
+            PATH: `${bin}${path.delimiter}${process.env.PATH}`,
+          },
+        },
+      );
+      expect(result.error).toBeUndefined();
+      expect(result.status).toBe(1);
+      if (json) {
+        expect(JSON.parse(result.stdout)).toMatchObject({
+          ok: false,
+          kind: "check-failure",
+        });
+        expect(result.stderr).toContain("[3/4] npm install");
+        expect(result.stderr.replace("installer-err\n", "")).toContain(
+          "installer-out\n".repeat(10000),
+        );
+      } else {
+        expect(result.stdout).toContain("[3/4] npm install");
+        expect(result.stdout).toContain("installer-out\n".repeat(10000));
+      }
+      expect(result.stderr).toContain("installer-err\n");
+    } finally {
+      rmSync(directory, { recursive: true, force: true });
+    }
+  },
+  10_000,
+);
diff --git a/packages/cli/tests/cli-subprocess-output.test.ts b/packages/cli/tests/cli-subprocess-output.test.ts
new file mode 100644
index 00000000..f06c1f42
--- /dev/null
+++ b/packages/cli/tests/cli-subprocess-output.test.ts
@@ -0,0 +1,60 @@
+import { spawnSync } from "node:child_process";
+import { fileURLToPath } from "node:url";
+import { expect, it } from "vitest";
+
+const repoRoot = fileURLToPath(new URL("../../../", import.meta.url));
+function invoke(json: boolean, code: number) {
+  const runUrl = new URL("../src/run.ts", import.meta.url).href;
+  const formatUrl = new URL("../src/format.ts", import.meta.url).href;
+  const outcomeUrl = new URL("../src/outcome.ts", import.meta.url).href;
+  const childProgram = `process.stdout.write("child-out\\n".repeat(10000)); process.stderr.write("child-err\\n"); process.exitCode=${code};`;
+  const program = `
+    import {runSpawn} from ${JSON.stringify(runUrl)};
+    import {emitOutcome} from ${JSON.stringify(formatUrl)};
+    import {exitCodeFor} from ${JSON.stringify(outcomeUrl)};
+    const global = {json: ${json}, tips:false, dryRun:false, noColor:true, help:false, version:false};
+    const ctx = {repoRoot:process.cwd(),args:{},positionals:[],raw:[],global};
+    const outcome = await runSpawn(ctx, 'fixture-child', {
+      cmd:process.execPath,
+      args:['--eval', ${JSON.stringify(childProgram)}],
+    });
+    emitOutcome(outcome, global);
+    process.exitCode = exitCodeFor(outcome);
+  `;
+  return spawnSync(
+    process.execPath,
+    ["--import", "tsx", "--input-type=module", "--eval", program],
+    {
+      cwd: repoRoot,
+      encoding: "utf8",
+      maxBuffer: 1024 * 1024,
+      timeout: 20_000,
+    },
+  );
+}
+
+it.each([0, 1])(
+  "keeps child logs out of JSON stdout on child exit %s",
+  (code) => {
+    const result = invoke(true, code);
+    expect(result.error).toBeUndefined();
+    expect(result.status).toBe(code);
+    expect(JSON.parse(result.stdout)).toMatchObject({
+      ok: code === 0,
+      kind: code === 0 ? "ok" : "check-failure",
+    });
+    // The two child streams may interleave when they share the stderr pipe.
+    expect(result.stderr.replace("child-err\n", "")).toBe(
+      "child-out\n".repeat(10000),
+    );
+    expect(result.stderr).toContain("child-err\n");
+  },
+);
+
+it("preserves inherited child stdout and stderr for text-mode commands", () => {
+  const result = invoke(false, 0);
+  expect(result.error).toBeUndefined();
+  expect(result.status).toBe(0);
+  expect(result.stdout.match(/child-out\n/g)).toHaveLength(10000);
+  expect(result.stderr).toBe("child-err\n");
+});
````

## Unchanged capture/output context: packages/episode-ir/src/articulated.ts

````typescript
 * Verify raw raster bytes before returning a playback closure. Browser and Node share
 * this admission; no caller-provided "verified" flag is trusted. Returned SVGs are
 * immutable strings and the closure never re-reads the input or a network resource.
 */
export async function createArticulatedPlayback(
  input: unknown,
  timing: ArticulatedMomentTiming,
  composition: ArticulatedComposition,
) {
  const admitted = admitArticulatedMoment(input, timing, composition);
  const rasterAssets = new Map<string, RasterBinding>();
  if (admitted.moment.speech) {
    const speech = admitted.moment.speech;
    const encoded = speech.audioDataUrl.slice(
      speech.audioDataUrl.indexOf(",") + 1,
    );
    const raw = atob(encoded);
    requireValue(
      raw.length > 0 && btoa(raw) === encoded,
      "ARTICULATED_AUDIO_ENCODING_INVALID",
    );
    const bytes = Uint8Array.from(raw, (char) => char.charCodeAt(0));
    const digest = await globalThis.crypto.subtle.digest("SHA-256", bytes);
    const actual =
      "sha256:" +
      Array.from(new Uint8Array(digest), (byte) =>
        byte.toString(16).padStart(2, "0"),
      ).join("");
    requireValue(
      actual === speech.audioDigest,
      "ARTICULATED_AUDIO_DIGEST_MISMATCH",
    );
    await verifyArticulatedAudioDuration(
      bytes,
      speech.audioDataUrl.startsWith("data:audio/wav;")
        ? "audio/wav"
        : "audio/mpeg",
      speech.durationMs,
    );
  }
  for (const asset of admitted.moment.rasterAssets) {
    const encoded = asset.dataUrl.slice(asset.dataUrl.indexOf(",") + 1);
    const raw = atob(encoded);
    requireValue(
      raw.length > 0 && btoa(raw) === encoded,
      "ARTICULATED_ASSET_ENCODING_INVALID",
    );
    const bytes = Uint8Array.from(raw, (char) => char.charCodeAt(0));
    const hash = await globalThis.crypto.subtle.digest("SHA-256", bytes);
    const digest =
      "sha256:" +
      Array.from(new Uint8Array(hash), (byte) =>
        byte.toString(16).padStart(2, "0"),
      ).join("");
    requireValue(digest === asset.digest, "ARTICULATED_ASSET_DIGEST_MISMATCH");
    rasterAssets.set(asset.assetRef, { digest, dataUrl: asset.dataUrl });
  }
  return {
    qualification: "UNKNOWN" as const,
    speech: admitted.moment.speech
      ? Object.freeze({
          dataUrl: admitted.moment.speech.audioDataUrl,
          durationMs: admitted.moment.speech.durationMs,
          firstFrame: admitted.firstFrame,
        })
      : null,
    sample(outputFrame: number) {
      requireValue(
        Number.isSafeInteger(outputFrame) && outputFrame >= 0,
        "ARTICULATED_FRAME_INVALID",
      );
      const local = outputFrame - admitted.firstFrame;
      if (local < 0 || local >= admitted.frameCount) return null;
      const { delivery, ticksPerSecond } = admitted.production;
      const time = frameTime(
        local,
        ticksPerSecond,
        delivery.fps,
        delivery.originTick,
        delivery.sampleOffset,
      );
      const frame = resolveFrame(admitted.production, time);
      return {
        sourceTime: toJson(time),
        qualification: "UNKNOWN" as const,
        resolvedFrame: frame,
        svg: renderResolvedSvg(frame, { rasterAssets }),
      };
    },
  };
}
````

## Unchanged capture/output context: packages/rigging/src/resolve.ts

````typescript
          ? ("before" as const)
          : ("at" as const);
      return [{ performance, source: mapped.source, sourceSide }];
    });
    const poses = samplePoses(actor, active, side);
    const { matrices, diagnostics } = solveConstraints(
      actor,
      active,
      poses,
      order,
      production.targets,
    );
    const bindMatrices = worlds(actor.rig, order, new Map());
    const actorToDelivery = compose(
      production.delivery.sceneToDelivery,
      actor.actorToScene,
    );
    const selected = selectVisuals(actor, active, side);
    const morphs = sampleMorphs(actor.rig, active);
    const parts = selected.parts
      .map((part) =>
        resolvePart(
          part,
          matrices,
          bindMatrices,
          actorToDelivery,
          morphs.get(part.id),
          selected.drawings.get(part.id)?.paperAppearance,
        ),
      )
      .sort((a, b) => a.drawOrder - b.drawOrder);
    const registeredContacts: ResolvedRegisteredContact[] = [];
    for (const region of selected.regions) {
      const material = actor.visuals!.regions.find(
        (item) => item.id === region.regionId,
      )!.material;
      for (const binding of region.state.parts) {
        const part = selected.parts.find(
          (item) => item.id === binding.partRef,
        )!;
        validatePaperMaterial(part, matrices, bindMatrices, material);
        const drawing = selected.drawings.get(binding.partRef);
        if (!drawing) continue;
        const resolved = parts.find((item) => item.id === binding.partRef)!;
        for (const contact of drawing.contacts)
          registeredContacts.push({
            id: contact.id,
            regionId: region.regionId,
            partId: binding.partRef,
            drawingId: drawing.id,
            assetDigest: drawing.assetDigest,
            visible: resolved.visible,
            point: transform(resolved.attachmentToDelivery!, contact.point),
            ...(contact.throughPoint
              ? {
                  throughPoint: transform(
                    resolved.attachmentToDelivery!,
                    contact.throughPoint,
                  ),
                }
              : {}),
          });
      }
    }
    return {
      id: actor.id,
      morphology: actor.rig.morphology,
      facing: actor.facing,
      boneMatrices: Object.fromEntries(
        [...matrices].map(([id, value]) => [
          id,
          compose(actorToDelivery, value),
        ]),
      ),
      anchors: Object.fromEntries(
        actor.rig.anchors.map((anchor) => [
          anchor.id,
          transform(
            compose(actorToDelivery, matrices.get(anchor.bone)!),
            anchor.point,
          ),
        ]),
      ),
      parts,
      regions: selected.regions,
      registeredContacts,
````

## Unchanged capture/output context: packages/cli/src/run.ts

````typescript
// packages/cli/src/run.ts — spawn helpers for ops handlers

import { spawn } from "node:child_process";
import { existsSync } from "node:fs";
import path from "node:path";

import {
  checkFailure,
  environmentError,
  fromExitCode,
  ok,
  usageError,
} from "./outcome.js";
import type { CliOutcome, CommandContext } from "./types.js";
import { writeErr } from "./format.js";
import { resolveMediaRootSoft } from "@sa/render-cli";

export type SpawnSpec = {
  cmd: string;
  args: string[];
  cwd?: string;
  env?: NodeJS.ProcessEnv;
  /** If true, inherit stdio; else pipe and capture (default inherit). */
  inherit?: boolean;
  /** Keep child diagnostics off structured parent stdout. */
  stdoutToStderr?: boolean;
};

export async function spawnExit(spec: SpawnSpec): Promise<number> {
  const inherit = spec.inherit !== false;
  return new Promise((resolve, reject) => {
    const child = spawn(spec.cmd, spec.args, {
      cwd: spec.cwd,
      env: spec.env ?? process.env,
      stdio: inherit
        ? spec.stdoutToStderr
          ? ["inherit", 2, 2]
          : "inherit"
        : "pipe",
      shell: false,
    });
    child.on("error", reject);
    child.on("exit", (code, signal) => {
      if (signal) resolve(1);
      else resolve(code ?? 1);
    });
  });
}

export async function runSpawn(
  ctx: CommandContext,
  label: string,
  spec: SpawnSpec,
): Promise<CliOutcome> {
  if (ctx.global.dryRun) {
    const line = `$ ${spec.cmd} ${spec.args.join(" ")}`;
    writeErr(line);
    return ok(`dry-run: ${label}`, { cmd: spec.cmd, args: spec.args });
  }
  try {
    const code = await spawnExit({
      ...spec,
      cwd: spec.cwd ?? ctx.repoRoot,
      stdoutToStderr: ctx.global.json || spec.stdoutToStderr,
    });
    return fromExitCode(code, label);
  } catch (err) {
    const msg = err instanceof Error ? err.message : String(err);
    return environmentError(`${label}: ${msg}`);
  }
}

export function flagString(
  ctx: CommandContext,
  name: string,
): string | undefined {
  const v = ctx.args[name];
  if (v === undefined || v === null) return undefined;
  return String(v);
}

export function flagBool(ctx: CommandContext, name: string): boolean {
  return Boolean(ctx.args[name]);
}

export function requireFlag(
  ctx: CommandContext,
  name: string,
): { ok: true; value: string } | { ok: false; outcome: CliOutcome } {
  const v = flagString(ctx, name);
  if (v) return { ok: true, value: v };
  // path positional fallback
  if ((name === "path" || name === "file") && ctx.positionals[0]) {
    return { ok: true, value: ctx.positionals[0] };
  }
  return {
    ok: false,
    outcome: usageError(`Missing required flag: --${name}`),
  };
}
````

## r1-production-parity.json

````json
{
  "packet": "273f8bba4927efe7623d409b22ba663fb981c341e59d73f419b0d5a223c127cb",
  "referencePacket": "cfe9bda704e7474ebe5258549f8eac809c97356a8184de2795e5b72261042578",
  "samePngs": 17,
  "sameDecodedFrameHashes": 360,
  "sameNumericFindings": 15,
  "onlyFindingChanges": [
    {
      "id": "ride-left-sole",
      "old": "Discrete captured anchor path length in delivery pixels; moving support advects the previous anchor to the next frame. No subframe or painted-contact claim",
      "new": "Discrete captured anchor path length in delivery pixels; captured boneMatrices map bone-local coordinates to delivery pixels after actorToScene and sceneToDelivery, matching captured anchors. Moving support advects the previous anchor to the next frame. No subframe or painted-contact claim"
    },
    {
      "id": "ride-right-sole",
      "old": "Discrete captured anchor path length in delivery pixels; moving support advects the previous anchor to the next frame. No subframe or painted-contact claim",
      "new": "Discrete captured anchor path length in delivery pixels; captured boneMatrices map bone-local coordinates to delivery pixels after actorToScene and sceneToDelivery, matching captured anchors. Moving support advects the previous anchor to the next frame. No subframe or painted-contact claim"
    }
  ]
}
````

## combined-production-parity.json

````json
[
  {
    "label": "negative",
    "receipt": "/Users/rodbot/Documents/SA_Media/renders/zero-employee/episodes/991-fixture-moving-support/20260921063252/receipt.json",
    "packet": "8517b6b5e3586a17a9dbf80aef54e483a5741ca62bc67d1657098dc7c3160685",
    "referencePacket": "c9d2d043ea5753f3f2ee2cc5a616faa2eb6546621c99f110c752391dc545a27e",
    "stdoutBytes": 2790842,
    "exitCode": 0,
    "samePngs": 35,
    "sameDecodedFrameHashes": 360,
    "sameNumericFindings": 15,
    "findingStatuses": {
      "pass": 13,
      "fail": 2,
      "unknown": 0
    },
    "onlyFindingChanges": [
      {
        "id": "ride-left-sole",
        "old": "Discrete captured anchor path length in delivery pixels; moving support advects the previous anchor to the next frame. No subframe or painted-contact claim",
        "new": "Discrete captured anchor path length in delivery pixels; captured boneMatrices map bone-local coordinates to delivery pixels after actorToScene and sceneToDelivery, matching captured anchors. Moving support advects the previous anchor to the next frame. No subframe or painted-contact claim"
      },
      {
        "id": "ride-right-sole",
        "old": "Discrete captured anchor path length in delivery pixels; moving support advects the previous anchor to the next frame. No subframe or painted-contact claim",
        "new": "Discrete captured anchor path length in delivery pixels; captured boneMatrices map bone-local coordinates to delivery pixels after actorToScene and sceneToDelivery, matching captured anchors. Moving support advects the previous anchor to the next frame. No subframe or painted-contact claim"
      }
    ]
  },
  {
    "label": "positive",
    "receipt": "/Users/rodbot/Documents/SA_Media/renders/zero-employee/episodes/991-fixture-moving-support/20260921063351/receipt.json",
    "packet": "7bdfd62326443f278f4355a7a47640e8c2c14c5f916b55960e6c193b79d9ed2d",
    "referencePacket": "f37d163cd446781fec94c3885ea76ad59800fa97ba97d62c137bd818bd237e3e",
    "stdoutBytes": 2534368,
    "exitCode": 0,
    "samePngs": 32,
    "sameDecodedFrameHashes": 360,
    "sameNumericFindings": 15,
    "findingStatuses": {
      "pass": 15,
      "fail": 0,
      "unknown": 0
    },
    "onlyFindingChanges": [
      {
        "id": "ride-left-sole",
        "old": "Discrete captured anchor path length in delivery pixels; moving support advects the previous anchor to the next frame. No subframe or painted-contact claim",
        "new": "Discrete captured anchor path length in delivery pixels; captured boneMatrices map bone-local coordinates to delivery pixels after actorToScene and sceneToDelivery, matching captured anchors. Moving support advects the previous anchor to the next frame. No subframe or painted-contact claim"
      },
      {
        "id": "ride-right-sole",
        "old": "Discrete captured anchor path length in delivery pixels; moving support advects the previous anchor to the next frame. No subframe or painted-contact claim",
        "new": "Discrete captured anchor path length in delivery pixels; captured boneMatrices map bone-local coordinates to delivery pixels after actorToScene and sceneToDelivery, matching captured anchors. Moving support advects the previous anchor to the next frame. No subframe or painted-contact claim"
      }
    ]
  }
]
````

## combined-patch-parity.json

````json
[
  {
    "revision": "d15ba32d",
    "file": "docs/COORDINATED_PERFORMANCE.md",
    "matchesStandaloneHead": true,
    "sha256": "f6789fa48828ac142550a73632976563832c6a6f58ff633d287e8080a4edf114"
  },
  {
    "revision": "d15ba32d",
    "file": "packages/render-cli/src/moving-support-fixture.test.mjs",
    "matchesStandaloneHead": true,
    "sha256": "26e5cb9189679422c91fe9efc127ccb983fdbd972debd0e6656983eef7382ef0"
  },
  {
    "revision": "d15ba32d",
    "file": "packages/render-cli/src/performance-contracts.mjs",
    "matchesStandaloneHead": true,
    "sha256": "8b02fc6c20c58d0619b7a3abeb25443a0e23150aee221e23ffde3d296a1e185c"
  },
  {
    "revision": "94578d7f",
    "file": "docs/CLI.md",
    "matchesStandaloneHead": true,
    "sha256": "8d1432beac9a07452f6b8e18e57d19ec4c6f2522f0394a9aec8847e04d05adb0"
  },
  {
    "revision": "94578d7f",
    "file": "packages/cli/src/commands/ops.ts",
    "matchesStandaloneHead": true,
    "sha256": "c2a63709355b157fbfe7c69d833a03e27b0acec23359b5711f1759b3cc184c76"
  },
  {
    "revision": "94578d7f",
    "file": "packages/cli/src/format.ts",
    "matchesStandaloneHead": true,
    "sha256": "201d94f0fe3bfb242604a913392f65054d2972625ce835593a7d8cb6884f5c36"
  },
  {
    "revision": "94578d7f",
    "file": "packages/cli/src/main.ts",
    "matchesStandaloneHead": true,
    "sha256": "18be5f6bfe6ae74faef2b14eaed2774acff3e5243aa0a98287782a06797114d3"
  },
  {
    "revision": "94578d7f",
    "file": "packages/cli/src/ops/worktree/provision.ts",
    "matchesStandaloneHead": true,
    "sha256": "1e2c7ed526401d10a1de9817fd902c1ad3d95ffbf6c9f78ffc78b704da5e5a35"
  },
  {
    "revision": "94578d7f",
    "file": "packages/cli/tests/cli-open-handle.test.ts",
    "matchesStandaloneHead": true,
    "sha256": "bcb0f49b37bf73d435609308b664a554db4a65d51a6ebac974e94d70ff590ef9"
  },
  {
    "revision": "94578d7f",
    "file": "packages/cli/tests/cli-output-pipe.test.ts",
    "matchesStandaloneHead": true,
    "sha256": "2228c710400fdab0a6d92cebf85b6ab7732042e7f10f33d2cc0977b9fd6faff0"
  },
  {
    "revision": "94578d7f",
    "file": "packages/cli/tests/cli-provision-output.test.ts",
    "matchesStandaloneHead": true,
    "sha256": "7c9f1351b0a92f48c5369c7a609c410fab4088e497b0a72a0f82040930fb7dd7"
  }
]
````

## final-pr-status.json

````json
{
  "at": "2026-09-21T13:26:17.232153+00:00",
  "pullRequests": [
    {
      "headRefOid": "9c20fda557343bb9946c9be7a5ca33a67d562e71",
      "number": 169,
      "state": "OPEN",
      "statusCheckRollup": [
        {
          "__typename": "StatusContext",
          "context": "ci/woodpecker/pr/ducktyper",
          "startedAt": "2026-09-21T03:57:34Z",
          "state": "SUCCESS",
          "targetUrl": "https://mac-mini.tail29b7b0.ts.net:8443/repos/21/pipeline/49/1"
        },
        {
          "__typename": "CheckRun",
          "completedAt": "2026-09-21T13:21:51Z",
          "conclusion": "SUCCESS",
          "detailsUrl": "https://github.com/rodriveracom/ducktyper/commit/9c20fda557343bb9946c9be7a5ca33a67d562e71",
          "name": "ci/zeo/ducktyper",
          "startedAt": "2026-09-21T03:37:49Z",
          "status": "COMPLETED",
          "workflowName": ""
        }
      ],
      "url": "https://github.com/rodriveracom/ducktyper/pull/169"
    },
    {
      "headRefOid": "5aadfd74b027b3be2346fd40464b5361b5204922",
      "number": 171,
      "state": "OPEN",
      "statusCheckRollup": [
        {
          "__typename": "StatusContext",
          "context": "ci/woodpecker/pr/ducktyper",
          "startedAt": "2026-09-21T04:24:37Z",
          "state": "SUCCESS",
          "targetUrl": "https://mac-mini.tail29b7b0.ts.net:8443/repos/21/pipeline/51/1"
        },
        {
          "__typename": "CheckRun",
          "completedAt": "2026-09-21T13:26:15Z",
          "conclusion": "SUCCESS",
          "detailsUrl": "https://github.com/rodriveracom/ducktyper/commit/5aadfd74b027b3be2346fd40464b5361b5204922",
          "name": "ci/zeo/ducktyper",
          "startedAt": "2026-09-21T04:02:50Z",
          "status": "COMPLETED",
          "workflowName": ""
        }
      ],
      "url": "https://github.com/rodriveracom/ducktyper/pull/171"
    },
    {
      "headRefOid": "de01b92d210c325c1d6322104ff3fbe4db068bf7",
      "number": 172,
      "state": "OPEN",
      "statusCheckRollup": [
        {
          "__typename": "StatusContext",
          "context": "ci/woodpecker/pr/ducktyper",
          "startedAt": "2026-09-21T04:38:51Z",
          "state": "SUCCESS",
          "targetUrl": "https://mac-mini.tail29b7b0.ts.net:8443/repos/21/pipeline/52/1"
        },
        {
          "__typename": "CheckRun",
          "completedAt": "2026-09-21T13:26:11Z",
          "conclusion": "SUCCESS",
          "detailsUrl": "https://github.com/rodriveracom/ducktyper/commit/de01b92d210c325c1d6322104ff3fbe4db068bf7",
          "name": "ci/zeo/ducktyper",
          "startedAt": "2026-09-21T04:10:01Z",
          "status": "COMPLETED",
          "workflowName": ""
        }
      ],
      "url": "https://github.com/rodriveracom/ducktyper/pull/172"
    },
    {
      "headRefOid": "6f564a7bb5dd3fedc13171fd8a10f344c0218589",
      "number": 173,
      "state": "OPEN",
      "statusCheckRollup": [
        {
          "__typename": "CheckRun",
          "completedAt": "2026-09-21T13:26:07Z",
          "conclusion": "ACTION_REQUIRED",
          "detailsUrl": "https://zeroemployee.org",
          "name": "ci/zeo/ducktyper",
          "startedAt": "2026-09-21T06:32:31Z",
          "status": "COMPLETED",
          "workflowName": ""
        },
        {
          "__typename": "StatusContext",
          "context": "ci/woodpecker/pr/ducktyper",
          "startedAt": "2026-09-21T06:45:51Z",
          "state": "SUCCESS",
          "targetUrl": "https://mac-mini.tail29b7b0.ts.net:8443/repos/21/pipeline/63/1"
        }
      ],
      "url": "https://github.com/rodriveracom/ducktyper/pull/173"
    },
    {
      "headRefOid": "d15ba32d73b161b5de642711cd65ee78e729337e",
      "number": 175,
      "state": "OPEN",
      "statusCheckRollup": [
        {
          "__typename": "StatusContext",
          "context": "ci/woodpecker/pr/ducktyper",
          "startedAt": "2026-09-21T13:19:57Z",
          "state": "SUCCESS",
          "targetUrl": "https://mac-mini.tail29b7b0.ts.net:8443/repos/21/pipeline/65/1"
        },
        {
          "__typename": "CheckRun",
          "completedAt": "2026-09-21T13:26:04Z",
          "conclusion": "SUCCESS",
          "detailsUrl": "https://github.com/rodriveracom/ducktyper/commit/d15ba32d73b161b5de642711cd65ee78e729337e",
          "name": "ci/zeo/ducktyper",
          "startedAt": "2026-09-21T13:08:40Z",
          "status": "COMPLETED",
          "workflowName": ""
        }
      ],
      "url": "https://github.com/rodriveracom/ducktyper/pull/175"
    },
    {
      "headRefOid": "31f03e847c37355c38f1e6d40091c27e7ea4c9d9",
      "number": 176,
      "state": "OPEN",
      "statusCheckRollup": [
        {
          "__typename": "StatusContext",
          "context": "ci/woodpecker/pr/ducktyper",
          "startedAt": "2026-09-21T06:58:27Z",
          "state": "SUCCESS",
          "targetUrl": "https://mac-mini.tail29b7b0.ts.net:8443/repos/21/pipeline/64/1"
        },
        {
          "__typename": "CheckRun",
          "completedAt": "2026-09-21T13:25:59Z",
          "conclusion": "SUCCESS",
          "detailsUrl": "https://github.com/rodriveracom/ducktyper/commit/31f03e847c37355c38f1e6d40091c27e7ea4c9d9",
          "name": "ci/zeo/ducktyper",
          "startedAt": "2026-09-21T06:41:58Z",
          "status": "COMPLETED",
          "workflowName": ""
        }
      ],
      "url": "https://github.com/rodriveracom/ducktyper/pull/176"
    },
    {
      "headRefOid": "94578d7f43ff1e583f515d5593503798b43c24be",
      "number": 177,
      "state": "OPEN",
      "statusCheckRollup": [
        {
          "__typename": "CheckRun",
          "completedAt": "2026-09-21T13:25:54Z",
          "conclusion": "ACTION_REQUIRED",
          "detailsUrl": "https://zeroemployee.org",
          "name": "ci/zeo/ducktyper",
          "startedAt": "2026-09-21T13:21:27Z",
          "status": "COMPLETED",
          "workflowName": ""
        },
        {
          "__typename": "StatusContext",
          "context": "ci/woodpecker/pr/ducktyper",
          "startedAt": "2026-09-21T13:21:17Z",
          "state": "PENDING",
          "targetUrl": "https://mac-mini.tail29b7b0.ts.net:8443/repos/21/pipeline/66/1"
        }
      ],
      "url": "https://github.com/rodriveracom/ducktyper/pull/177"
    }
  ]
}
````

## r1-focused-final.log

````text

> @sa/render-cli@0.1.0 test
> vitest run src/moving-support-fixture.test.mjs src/moving-support.test.mjs src/performance-contracts.test.mjs


 RUN  v3.2.4 /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/packages/render-cli

 ✓ src/moving-support.test.mjs (15 tests) 3ms
stderr | src/performance-contracts.test.mjs

── Materializing episode: fixture-coordinated-performance ──

stderr | src/performance-contracts.test.mjs

[05.4] Narrating code via Nebius...
   0 code events · 0 cache hits · 0 API calls (all cached) · 1ms

[05.5] Translating dialect via Nebius...
   0 voice events · 0 cache hits · 0 API calls (all cached) · 0ms

[05.65] Extracting video-overlay audio via ffmpeg...
   0 video events · 0 cache hits · 0 extracted · 0ms

[05.6] Synthesizing via Rime...
   0 voice events · 0 on disk · 0 cache hits · 0 Rime calls (all cached) · 0ms

[05.7] Aligning via Speechmatics...
   0 voice events · 0 cache hits · 0 Speechmatics calls (all cached) · 0ms

[05.8] Retiming timeline...
   total duration: no change

── Materialization complete in 42ms ──


stderr | src/moving-support-fixture.test.mjs

── Materializing episode: fixture-moving-support ──

stderr | src/moving-support-fixture.test.mjs

[05.4] Narrating code via Nebius...
   0 code events · 0 cache hits · 0 API calls (all cached) · 1ms

[05.5] Translating dialect via Nebius...
   0 voice events · 0 cache hits · 0 API calls (all cached) · 0ms

[05.65] Extracting video-overlay audio via ffmpeg...
   0 video events · 0 cache hits · 0 extracted · 0ms

[05.6] Synthesizing via Rime...
   0 voice events · 0 on disk · 0 cache hits · 0 Rime calls (all cached) · 0ms

[05.7] Aligning via Speechmatics...
   0 voice events · 0 cache hits · 0 Speechmatics calls (all cached) · 0ms

[05.8] Retiming timeline...
   total duration: no change

── Materialization complete in 52ms ──


 ✓ src/moving-support-fixture.test.mjs (11 tests) 1306ms
 ✓ src/performance-contracts.test.mjs (25 tests) 1340ms

 Test Files  3 passed (3)
      Tests  51 passed (51)
   Start at  13:56:25
   Duration  5.44s (transform 2.30s, setup 0ms, collect 7.61s, tests 2.65s, environment 0ms, prepare 168ms)
````

Log `r1-verify.log`: 98338 bytes; SHA256 `dfa248a3b2f30da0f8a1fce4021efbf10d038f5c742052580dd2e28dc8465923`. Final100 lines follow. Full gate completed with exit0 (implementer attestation).

## r1-verify.log

````text


 RUN  v3.2.4 /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/packages/composition-canvas

 ✓ tests/pins-constraints.test.ts (5 tests) 5ms
 ✓ tests/commands.test.ts (11 tests) 5ms
 ✓ tests/interaction-parity.test.ts (5 tests) 7ms
 ✓ tests/roundtrip.test.ts (9 tests) 7ms

 Test Files  4 passed (4)
      Tests  30 passed (30)
   Start at  14:00:40
   Duration  404ms (transform 221ms, setup 0ms, collect 1.01s, tests 23ms, environment 0ms, prepare 121ms)


> @sa/studio-web@0.1.0 test
> vitest run --passWithNoTests


 RUN  v3.2.4 /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/apps/studio-web

 ✓ tests/compose-screenshot-diff-v2.test.ts (2 tests) 275ms
 ✓ tests/compose-source.test.ts (10 tests) 63ms
 ✓ tests/compose-fixture-matrix.test.ts (5 tests) 37ms
 ✓ tests/composition-source-compile.test.ts (2 tests) 21ms
 ✓ tests/catalog.test.ts (3 tests) 19ms
 ✓ tests/music-review-ops.test.ts (14 tests) 18ms
 ✓ tests/moments.test.ts (31 tests) 11ms
 ✓ tests/library-shutdown.test.ts (1 test) 6ms
 ✓ tests/observations.test.ts (1 test) 7ms
 ✓ tests/brand-fonts.test.ts (6 tests) 7ms
 ✓ tests/distribution-render-path.test.ts (6 tests) 5ms
 ✓ tests/dailies.test.ts (6 tests) 6ms
 ✓ tests/ops.test.ts (9 tests) 3ms
 ✓ tests/voice-assign.test.ts (1 test) 3ms
 ✓ tests/library-daily.test.ts (3 tests) 1ms
 ✓ tests/review-journey.test.ts (12 tests) 1ms
 ✓ tests/diff.test.ts (12 tests) 1ms
 ✓ tests/compose-tldraw.test.ts (4 tests) 1ms
 ✓ tests/briefs.test.ts (12 tests) 1ms
 ✓ tests/evidence-selection.test.ts (9 tests) 0ms
 ✓ tests/fuzzy.test.ts (2 tests) 0ms
 ✓ tests/composition-save-state.test.ts (3 tests) 0ms

 Test Files  22 passed (22)
      Tests  154 passed (154)
   Start at  14:00:41
   Duration  1.71s (transform 469ms, setup 0ms, collect 1.09s, tests 484ms, environment 0ms, prepare 25ms)


> @sa/composition-canvas@0.1.0 typecheck
> tsc -p tsconfig.json --noEmit


> @sa/studio-web@0.1.0 typecheck
> tsc -p tsconfig.json --noEmit


> @sa/composition-canvas@0.1.0 lint:ci
> ESLINT_STRICT=1 eslint . --max-warnings=0 --cache --cache-location ../../node_modules/.cache/eslint


> @sa/studio-web@0.1.0 lint:ci
> ESLINT_STRICT=1 eslint . --max-warnings=0 --cache --cache-location ../../node_modules/.cache/eslint

compose-fixture-smoke: starting Studio on :14201
🎨 brand            → zero-employee [default] (../../brands/zero-employee/zero-employee.brand.yaml)
compose-fixture-smoke: GET http://127.0.0.1:14201/compose/fixture/outdoor-01 @ 1280x720
compose-fixture-smoke: GET http://127.0.0.1:14201/compose/fixture/outdoor-01 @ 1440x900
compose-fixture-smoke: GET http://127.0.0.1:14201/compose/fixture/outdoor-01 @ narrow
compose-fixture-smoke: GET http://127.0.0.1:14201/compose/901-fixture-furniture-coverage/furniture-grid-01 (furniture)
compose-fixture-smoke: GET http://127.0.0.1:14201/compose/910-fixture-living-backgrounds-coverage/bg-starfield-01 (living-background)
compose-fixture-smoke: GET http://127.0.0.1:14201/compose/912-fixture-world-prop-scenes-coverage/scene-office-03 (world-prop)
compose-fixture-smoke: GET http://127.0.0.1:14201/compose/900-fixture-captions-coverage/captions-frame-01 (source-backed read-only)
compose-fixture-smoke: GET http://127.0.0.1:14201/compose/compose-persist-smoke/hook-01 (persistence flow)
compose-fixture-smoke: ok

Tips:
  - Regenerate reviewed baselines with UPDATE_COMPOSE_SCREENSHOTS=1.

[4c/6] verify-variant-coverage --source-only (IR resolvability; asset existence is the provisioned machine's proof)(B
▶ Variant coverage — 79 episode IR(s), 0 clip(s) verified.

Warnings (3) — not blocking:
  [warn] 902 · intro-humanrod-01: 'humanrod' variant 'intro' resolves by convention, not in HumanrodRegistry.ts. Seed it with: make new-video-variant CHARACTER=humanrod VARIANT=intro
  [warn] 902 · observe-humanrod-02: 'humanrod' variant 'closing' resolves by convention, not in HumanrodRegistry.ts. Seed it with: make new-video-variant CHARACTER=humanrod VARIANT=closing
  [warn] 943 · show-hudclip-01: 'hudclip' variant 'job-spotlight-916' resolves by convention, not in HudclipRegistry.ts. Seed it with: make new-video-variant CHARACTER=hudclip VARIANT=job-spotlight-916
✓ Variant coverage complete

[5/6] viz-discovery audit (both packages)(B
viz-discovery: audit OK — package=packages/episode-visuals/src/infographics — 10/10 primitives covered.
viz-discovery: audit OK — package=packages/episode-visuals/src — 10/10 primitives covered.
viz-discovery: audit OK — package=packages/episode-visuals/src/diagrams — 2/2 primitives + 2/2 helpers covered.
viz-discovery: audit OK — package=packages/episode-visuals/src/notation — 7/7 primitives covered.

✓ verify complete: pre-push gates pass(B

Tips:
  - Agents: prefer dt agent-smoke for the fast loop.
  - Lighter compose: dt hygiene-check && npm run typecheck && dt lint-ci && npm test
````

Log `r1-push.log`: 86981 bytes; SHA256 `8142a1d69edcfea59500a1b729e9d5c0a8581104989527e8ffb64c27bac53b2b`. Final100 lines follow. Full gate completed with exit0 (implementer attestation).

## r1-push.log

````text
No test files found, exiting with code 0


> @sa/screenwriter@0.1.0 pretest
> npm run typecheck


> @sa/screenwriter@0.1.0 typecheck
> tsc -p tsconfig.json --noEmit


> @sa/screenwriter@0.1.0 test
> vitest run


 RUN  v3.2.7 /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/packages/screenwriter

 ✓ tests/checks.test.ts (11 tests) 3ms
 ✓ tests/contracts.test.ts (2 tests) 7ms
 ✓ tests/citation-gate.test.ts (7 tests) 2ms
 ✓ tests/catalog.test.ts (17 tests) 40ms
 ✓ tests/compile.test.ts (5 tests) 29ms
 ✓ tests/fixture-showcase.test.ts (6 tests) 33ms

 Test Files  6 passed (6)
      Tests  48 passed (48)
   Start at  14:04:32
   Duration  395ms (transform 266ms, setup 0ms, collect 604ms, tests 115ms, environment 0ms, prepare 182ms)


> @sa/sfx@0.1.0 test
> vitest run


 RUN  v1.6.1 /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/packages/sfx

 ✓ src/index.test.ts  (20 tests) 6ms

 Test Files  1 passed (1)
      Tests  20 passed (20)
   Start at  14:04:33
   Duration  138ms (transform 29ms, setup 0ms, collect 34ms, tests 6ms, environment 0ms, prepare 28ms)


> @sa/studio@0.4.0 test
> vitest run


 RUN  v3.2.4 /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/packages/studio

 ✓ tests/unit/postiz-watcher.test.ts (5 tests) 891ms
   ✓ PostizWatcher — ASK1 rider: manifest write-stability > waits for the manifest to stop changing before treating it as ready (does not read a half-written manifest)  376ms
 ✓ tests/unit/watcher.test.ts (3 tests) 851ms
 ✓ tests/unit/postiz-completeness.test.ts (10 tests) 233ms
 ✓ tests/unit/voice-loader.test.ts (8 tests) 17ms
 ✓ tests/unit/character-loader.test.ts (10 tests) 11ms
 ✓ tests/unit/postiz-idempotency.test.ts (7 tests) 19ms
 ✓ tests/unit/cache-key-and-cache.test.ts (20 tests) 6ms
 ✓ tests/unit/postiz-scheduler.test.ts (7 tests) 3ms
 ✓ tests/unit/distribution-media.test.ts (1 test) 3ms
 ✓ tests/unit/postiz-manifest.test.ts (16 tests) 2ms
 ✓ tests/unit/distribution-buffer.test.ts (2 tests) 2ms
 ✓ tests/unit/prosody-markup.test.ts (11 tests) 0ms

 Test Files  12 passed (12)
      Tests  100 passed (100)
   Start at  14:04:33
   Duration  2.46s (transform 120ms, setup 0ms, collect 303ms, tests 2.04s, environment 0ms, prepare 25ms)


> @sa/voice@0.0.0 test
> vitest run


 RUN  v3.2.4 /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/packages/voice

 ✓ src/adapters/tts-rime.resolve.test.ts (4 tests) 1ms
 ✓ src/catalog/rime-catalog.test.ts (3 tests) 8ms

 Test Files  2 passed (2)
      Tests  7 passed (7)
   Start at  14:04:36
   Duration  158ms (transform 32ms, setup 0ms, collect 41ms, tests 9ms, environment 0ms, prepare 54ms)


> @ducktyper/zeo-creator-adapter@0.1.0 test
> vitest run


 RUN  v2.1.9 /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/packages/zeo-creator-adapter

 ✓ test/adapter.test.ts (11 tests) 51ms

 Test Files  1 passed (1)
      Tests  11 passed (11)
   Start at  14:04:36
   Duration  246ms (transform 39ms, setup 0ms, collect 69ms, tests 51ms, environment 0ms, prepare 26ms)

To github.com:rodriveracom/ducktyper.git
   7f0ade73..d15ba32d  codex/moving-support-contracts -> codex/moving-support-contracts
````

## r2-open-handle-before.log

````text

> @ducktyper/cli@0.1.0 test
> vitest run tests/cli-open-handle.test.ts


 RUN  v2.1.9 /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/packages/cli

 ❯ tests/cli-open-handle.test.ts (3 tests | 3 failed) 15052ms
   × flushes JSON and stderr, then exits 0 despite a command's open interval 5032ms
     → expected Error: spawnSync /Users/rodbot/.nvm/versi… { …(5) } to be undefined
   × flushes JSON and stderr, then exits 1 despite a command's open interval 5009ms
     → expected Error: spawnSync /Users/rodbot/.nvm/versi… { …(5) } to be undefined
   × flushes JSON and stderr, then exits 3 despite a command's open interval 5011ms
     → expected Error: spawnSync /Users/rodbot/.nvm/versi… { …(5) } to be undefined

⎯⎯⎯⎯⎯⎯⎯ Failed Tests 3 ⎯⎯⎯⎯⎯⎯⎯

 FAIL  tests/cli-open-handle.test.ts > flushes JSON and stderr, then exits 0 despite a command's open interval
 FAIL  tests/cli-open-handle.test.ts > flushes JSON and stderr, then exits 1 despite a command's open interval
 FAIL  tests/cli-open-handle.test.ts > flushes JSON and stderr, then exits 3 despite a command's open interval
AssertionError: expected Error: spawnSync /Users/rodbot/.nvm/versi… { …(5) } to be undefined

- Expected: 
undefined

+ Received: 
[Error: spawnSync /Users/rodbot/.nvm/versions/node/v24.19.0/bin/node ETIMEDOUT]

 ❯ tests/cli-open-handle.test.ts:27:24
     25|     ["--import", "tsx", "--input-type=module", "--eval", program],
     26|     { cwd: repoRoot, encoding: "utf8", timeout: 5000, maxBuffer: 4 * 1…
     27|   expect(result.error).toBeUndefined();
       |                        ^
     28|   expect(result.status).toBe(code);
     29|   expect(result.stderr.startsWith(diagnostic)).toBe(true);

⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯[1/3]⎯

 Test Files  1 failed (1)
      Tests  3 failed (3)
   Start at  14:04:59
   Duration  15.22s (transform 14ms, setup 0ms, collect 14ms, tests 15.05s, environment 0ms, prepare 28ms)

npm error Lifecycle script `test` failed with error:
npm error code 1
npm error path /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/packages/cli
npm error workspace @ducktyper/cli@0.1.0
npm error location /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/packages/cli
npm error command failed
npm error command sh -c vitest run tests/cli-open-handle.test.ts
````

## r2-progress-before.log

````text

> @ducktyper/cli@0.1.0 test
> vitest run tests/cli-output-pipe.test.ts


 RUN  v2.1.9 /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/packages/cli

 ❯ tests/cli-output-pipe.test.ts (3 tests | 1 failed) 734ms
   × keeps in-process progress off JSON stdout on provisioning refusal 244ms
     → Expected ',' or ']' after array element in JSON at position 2 (line 1 column 3)

⎯⎯⎯⎯⎯⎯⎯ Failed Tests 1 ⎯⎯⎯⎯⎯⎯⎯

 FAIL  tests/cli-output-pipe.test.ts > keeps in-process progress off JSON stdout on provisioning refusal
SyntaxError: Expected ',' or ']' after array element in JSON at position 2 (line 1 column 3)
 ❯ tests/cli-output-pipe.test.ts:50:15
     48|   expect(result.error).toBeUndefined();
     49|   expect(result.status).toBe(3);
     50|   expect(JSON.parse(result.stdout)).toMatchObject({ok:false,kind:"envi…
       |               ^
     51|   expect(result.stderr).toContain("[1/4] skip-create");
     52| });

⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯[1/1]⎯

 Test Files  1 failed (1)
      Tests  1 failed | 2 passed (3)
   Start at  14:05:40
   Duration  1.48s (transform 379ms, setup 0ms, collect 594ms, tests 734ms, environment 0ms, prepare 24ms)

npm error Lifecycle script `test` failed with error:
npm error code 1
npm error path /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/packages/cli
npm error workspace @ducktyper/cli@0.1.0
npm error location /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/packages/cli
npm error command failed
npm error command sh -c vitest run tests/cli-output-pipe.test.ts
````

## r2-focused-final.log

````text

> @ducktyper/cli@0.1.0 test
> vitest run tests/cli-output-pipe.test.ts tests/cli-open-handle.test.ts tests/cli-provision-output.test.ts tests/cli-subprocess-output.test.ts


 RUN  v2.1.9 /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/packages/cli

 ✓ tests/cli-subprocess-output.test.ts (3 tests) 254ms
 ✓ tests/cli-open-handle.test.ts (3 tests) 707ms
 ✓ tests/cli-provision-output.test.ts (2 tests) 947ms
   ✓ preserves provisioning output and exit status with json=true 621ms
   ✓ preserves provisioning output and exit status with json=false 326ms
 ✓ tests/cli-output-pipe.test.ts (3 tests) 763ms

 Test Files  4 passed (4)
      Tests  11 passed (11)
   Start at  14:07:29
   Duration  1.71s (transform 541ms, setup 0ms, collect 879ms, tests 2.67s, environment 0ms, prepare 130ms)
````

Log `r2-verify-pass.log`: 97832 bytes; SHA256 `493e4bb4b82f466a196a8ceacadfee6e720aae97cb2aeb8c12d98fb2ef21f13e`. Final100 lines follow. Full gate completed with exit0 (implementer attestation).

## r2-verify-pass.log

````text


 RUN  v3.2.4 /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/packages/composition-canvas

 ✓ tests/pins-constraints.test.ts (5 tests) 4ms
 ✓ tests/commands.test.ts (11 tests) 4ms
 ✓ tests/interaction-parity.test.ts (5 tests) 6ms
 ✓ tests/roundtrip.test.ts (9 tests) 7ms

 Test Files  4 passed (4)
      Tests  30 passed (30)
   Start at  14:16:48
   Duration  403ms (transform 243ms, setup 0ms, collect 1.05s, tests 21ms, environment 0ms, prepare 118ms)


> @sa/studio-web@0.1.0 test
> vitest run --passWithNoTests


 RUN  v3.2.4 /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/apps/studio-web

 ✓ tests/compose-screenshot-diff-v2.test.ts (2 tests) 267ms
 ✓ tests/compose-source.test.ts (10 tests) 63ms
 ✓ tests/compose-fixture-matrix.test.ts (5 tests) 34ms
 ✓ tests/catalog.test.ts (3 tests) 19ms
 ✓ tests/composition-source-compile.test.ts (2 tests) 18ms
 ✓ tests/music-review-ops.test.ts (14 tests) 17ms
 ✓ tests/moments.test.ts (31 tests) 9ms
 ✓ tests/observations.test.ts (1 test) 7ms
 ✓ tests/brand-fonts.test.ts (6 tests) 6ms
 ✓ tests/library-shutdown.test.ts (1 test) 5ms
 ✓ tests/distribution-render-path.test.ts (6 tests) 5ms
 ✓ tests/dailies.test.ts (6 tests) 4ms
 ✓ tests/ops.test.ts (9 tests) 3ms
 ✓ tests/voice-assign.test.ts (1 test) 3ms
 ✓ tests/library-daily.test.ts (3 tests) 1ms
 ✓ tests/review-journey.test.ts (12 tests) 1ms
 ✓ tests/diff.test.ts (12 tests) 1ms
 ✓ tests/compose-tldraw.test.ts (4 tests) 1ms
 ✓ tests/briefs.test.ts (12 tests) 1ms
 ✓ tests/evidence-selection.test.ts (9 tests) 0ms
 ✓ tests/fuzzy.test.ts (2 tests) 0ms
 ✓ tests/composition-save-state.test.ts (3 tests) 0ms

 Test Files  22 passed (22)
      Tests  154 passed (154)
   Start at  14:16:49
   Duration  1.68s (transform 474ms, setup 0ms, collect 1.08s, tests 465ms, environment 0ms, prepare 25ms)


> @sa/composition-canvas@0.1.0 typecheck
> tsc -p tsconfig.json --noEmit


> @sa/studio-web@0.1.0 typecheck
> tsc -p tsconfig.json --noEmit


> @sa/composition-canvas@0.1.0 lint:ci
> ESLINT_STRICT=1 eslint . --max-warnings=0 --cache --cache-location ../../node_modules/.cache/eslint


> @sa/studio-web@0.1.0 lint:ci
> ESLINT_STRICT=1 eslint . --max-warnings=0 --cache --cache-location ../../node_modules/.cache/eslint

compose-fixture-smoke: starting Studio on :14201
🎨 brand            → zero-employee [default] (../../brands/zero-employee/zero-employee.brand.yaml)
compose-fixture-smoke: GET http://127.0.0.1:14201/compose/fixture/outdoor-01 @ 1280x720
compose-fixture-smoke: GET http://127.0.0.1:14201/compose/fixture/outdoor-01 @ 1440x900
compose-fixture-smoke: GET http://127.0.0.1:14201/compose/fixture/outdoor-01 @ narrow
compose-fixture-smoke: GET http://127.0.0.1:14201/compose/901-fixture-furniture-coverage/furniture-grid-01 (furniture)
compose-fixture-smoke: GET http://127.0.0.1:14201/compose/910-fixture-living-backgrounds-coverage/bg-starfield-01 (living-background)
compose-fixture-smoke: GET http://127.0.0.1:14201/compose/912-fixture-world-prop-scenes-coverage/scene-office-03 (world-prop)
compose-fixture-smoke: GET http://127.0.0.1:14201/compose/900-fixture-captions-coverage/captions-frame-01 (source-backed read-only)
compose-fixture-smoke: GET http://127.0.0.1:14201/compose/compose-persist-smoke/hook-01 (persistence flow)
compose-fixture-smoke: ok

Tips:
  - Regenerate reviewed baselines with UPDATE_COMPOSE_SCREENSHOTS=1.

[4c/6] verify-variant-coverage --source-only (IR resolvability; asset existence is the provisioned machine's proof)(B
▶ Variant coverage — 79 episode IR(s), 0 clip(s) verified.

Warnings (3) — not blocking:
  [warn] 902 · intro-humanrod-01: 'humanrod' variant 'intro' resolves by convention, not in HumanrodRegistry.ts. Seed it with: make new-video-variant CHARACTER=humanrod VARIANT=intro
  [warn] 902 · observe-humanrod-02: 'humanrod' variant 'closing' resolves by convention, not in HumanrodRegistry.ts. Seed it with: make new-video-variant CHARACTER=humanrod VARIANT=closing
  [warn] 943 · show-hudclip-01: 'hudclip' variant 'job-spotlight-916' resolves by convention, not in HudclipRegistry.ts. Seed it with: make new-video-variant CHARACTER=hudclip VARIANT=job-spotlight-916
✓ Variant coverage complete

[5/6] viz-discovery audit (both packages)(B
viz-discovery: audit OK — package=packages/episode-visuals/src/infographics — 10/10 primitives covered.
viz-discovery: audit OK — package=packages/episode-visuals/src — 10/10 primitives covered.
viz-discovery: audit OK — package=packages/episode-visuals/src/diagrams — 2/2 primitives + 2/2 helpers covered.
viz-discovery: audit OK — package=packages/episode-visuals/src/notation — 7/7 primitives covered.

✓ verify complete: pre-push gates pass(B

Tips:
  - Agents: prefer dt agent-smoke for the fast loop.
  - Lighter compose: dt hygiene-check && npm run typecheck && dt lint-ci && npm test
````

Log `r2-push.log`: 87196 bytes; SHA256 `19cdbd3354df0a1d6c466f8bda5ef9cec6273d82454b74b17a7ced2e18c8b4fe`. Final100 lines follow. Full gate completed with exit0 (implementer attestation).

## r2-push.log

````text
No test files found, exiting with code 0


> @sa/screenwriter@0.1.0 pretest
> npm run typecheck


> @sa/screenwriter@0.1.0 typecheck
> tsc -p tsconfig.json --noEmit


> @sa/screenwriter@0.1.0 test
> vitest run


 RUN  v3.2.7 /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/packages/screenwriter

 ✓ tests/checks.test.ts (11 tests) 2ms
 ✓ tests/contracts.test.ts (2 tests) 7ms
 ✓ tests/citation-gate.test.ts (7 tests) 2ms
 ✓ tests/catalog.test.ts (17 tests) 40ms
 ✓ tests/compile.test.ts (5 tests) 29ms
 ✓ tests/fixture-showcase.test.ts (6 tests) 32ms

 Test Files  6 passed (6)
      Tests  48 passed (48)
   Start at  14:21:07
   Duration  386ms (transform 246ms, setup 0ms, collect 571ms, tests 113ms, environment 0ms, prepare 245ms)


> @sa/sfx@0.1.0 test
> vitest run


 RUN  v1.6.1 /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/packages/sfx

 ✓ src/index.test.ts  (20 tests) 5ms

 Test Files  1 passed (1)
      Tests  20 passed (20)
   Start at  14:21:08
   Duration  186ms (transform 55ms, setup 0ms, collect 62ms, tests 5ms, environment 0ms, prepare 41ms)


> @sa/studio@0.4.0 test
> vitest run


 RUN  v3.2.4 /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/packages/studio

 ✓ tests/unit/postiz-watcher.test.ts (5 tests) 878ms
   ✓ PostizWatcher — ASK1 rider: manifest write-stability > waits for the manifest to stop changing before treating it as ready (does not read a half-written manifest)  371ms
 ✓ tests/unit/watcher.test.ts (3 tests) 852ms
 ✓ tests/unit/postiz-completeness.test.ts (10 tests) 232ms
 ✓ tests/unit/voice-loader.test.ts (8 tests) 19ms
 ✓ tests/unit/character-loader.test.ts (10 tests) 10ms
 ✓ tests/unit/postiz-idempotency.test.ts (7 tests) 6ms
 ✓ tests/unit/cache-key-and-cache.test.ts (20 tests) 6ms
 ✓ tests/unit/postiz-scheduler.test.ts (7 tests) 3ms
 ✓ tests/unit/distribution-media.test.ts (1 test) 3ms
 ✓ tests/unit/postiz-manifest.test.ts (16 tests) 2ms
 ✓ tests/unit/distribution-buffer.test.ts (2 tests) 2ms
 ✓ tests/unit/prosody-markup.test.ts (11 tests) 0ms

 Test Files  12 passed (12)
      Tests  100 passed (100)
   Start at  14:21:08
   Duration  2.45s (transform 103ms, setup 0ms, collect 323ms, tests 2.01s, environment 0ms, prepare 25ms)


> @sa/voice@0.0.0 test
> vitest run


 RUN  v3.2.4 /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/packages/voice

 ✓ src/adapters/tts-rime.resolve.test.ts (4 tests) 1ms
 ✓ src/catalog/rime-catalog.test.ts (3 tests) 7ms

 Test Files  2 passed (2)
      Tests  7 passed (7)
   Start at  14:21:11
   Duration  163ms (transform 42ms, setup 0ms, collect 49ms, tests 9ms, environment 0ms, prepare 58ms)


> @ducktyper/zeo-creator-adapter@0.1.0 test
> vitest run


 RUN  v2.1.9 /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/packages/zeo-creator-adapter

 ✓ test/adapter.test.ts (11 tests) 58ms

 Test Files  1 passed (1)
      Tests  11 passed (11)
   Start at  14:21:11
   Duration  284ms (transform 39ms, setup 0ms, collect 73ms, tests 58ms, environment 0ms, prepare 36ms)

To github.com:rodriveracom/ducktyper.git
   82bed8b6..94578d7f  codex/cli-json-flush -> codex/cli-json-flush
````

Log `combined-verify.log`: 101889 bytes; SHA256 `bbf882d13ef7c472e0d401a08a039d0dd9da97a9abd75eccb3e234b33711c345`. Final100 lines follow. Full gate completed with exit0 (implementer attestation).

## combined-verify.log

````text

 RUN  v3.2.4 /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/packages/composition-canvas

 ✓ tests/pins-constraints.test.ts (5 tests) 4ms
 ✓ tests/commands.test.ts (11 tests) 4ms
 ✓ tests/interaction-parity.test.ts (5 tests) 6ms
 ✓ tests/roundtrip.test.ts (9 tests) 7ms

 Test Files  4 passed (4)
      Tests  30 passed (30)
   Start at  14:25:16
   Duration  558ms (transform 284ms, setup 0ms, collect 1.29s, tests 22ms, environment 1ms, prepare 204ms)


> @sa/studio-web@0.1.0 test
> vitest run --passWithNoTests


 RUN  v3.2.4 /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/apps/studio-web

 ✓ tests/compose-screenshot-diff-v2.test.ts (2 tests) 295ms
 ✓ tests/compose-source.test.ts (10 tests) 81ms
 ✓ tests/compose-fixture-matrix.test.ts (5 tests) 38ms
 ✓ tests/composition-source-compile.test.ts (2 tests) 22ms
 ✓ tests/catalog.test.ts (3 tests) 21ms
 ✓ tests/music-review-ops.test.ts (14 tests) 19ms
 ✓ tests/moments.test.ts (31 tests) 11ms
 ✓ tests/library-shutdown.test.ts (1 test) 6ms
 ✓ tests/voice-assign.test.ts (1 test) 4ms
 ✓ tests/observations.test.ts (1 test) 8ms
 ✓ tests/brand-fonts.test.ts (6 tests) 7ms
 ✓ tests/performance-checks.test.ts (9 tests) 5ms
 ✓ tests/dailies.test.ts (6 tests) 5ms
 ✓ tests/distribution-render-path.test.ts (6 tests) 5ms
 ✓ tests/ops.test.ts (9 tests) 3ms
 ✓ tests/review-journey.test.ts (12 tests) 1ms
 ✓ tests/diff.test.ts (12 tests) 1ms
 ✓ tests/library-daily.test.ts (3 tests) 1ms
 ✓ tests/compose-tldraw.test.ts (4 tests) 1ms
 ✓ tests/briefs.test.ts (12 tests) 1ms
 ✓ tests/evidence-selection.test.ts (9 tests) 0ms
 ✓ tests/fuzzy.test.ts (2 tests) 0ms
 ✓ tests/composition-save-state.test.ts (3 tests) 0ms

 Test Files  23 passed (23)
      Tests  163 passed (163)
   Start at  14:25:17
   Duration  2.14s (transform 564ms, setup 0ms, collect 1.44s, tests 534ms, environment 0ms, prepare 27ms)


> @sa/composition-canvas@0.1.0 typecheck
> tsc -p tsconfig.json --noEmit


> @sa/studio-web@0.1.0 typecheck
> tsc -p tsconfig.json --noEmit


> @sa/composition-canvas@0.1.0 lint:ci
> ESLINT_STRICT=1 eslint . --max-warnings=0 --cache --cache-location ../../node_modules/.cache/eslint


> @sa/studio-web@0.1.0 lint:ci
> ESLINT_STRICT=1 eslint . --max-warnings=0 --cache --cache-location ../../node_modules/.cache/eslint

compose-fixture-smoke: starting Studio on :14201
🎨 brand            → zero-employee [default] (../../brands/zero-employee/zero-employee.brand.yaml)
compose-fixture-smoke: GET http://127.0.0.1:14201/compose/fixture/outdoor-01 @ 1280x720
compose-fixture-smoke: GET http://127.0.0.1:14201/compose/fixture/outdoor-01 @ 1440x900
compose-fixture-smoke: GET http://127.0.0.1:14201/compose/fixture/outdoor-01 @ narrow
compose-fixture-smoke: GET http://127.0.0.1:14201/compose/901-fixture-furniture-coverage/furniture-grid-01 (furniture)
compose-fixture-smoke: GET http://127.0.0.1:14201/compose/910-fixture-living-backgrounds-coverage/bg-starfield-01 (living-background)
compose-fixture-smoke: GET http://127.0.0.1:14201/compose/912-fixture-world-prop-scenes-coverage/scene-office-03 (world-prop)
compose-fixture-smoke: GET http://127.0.0.1:14201/compose/900-fixture-captions-coverage/captions-frame-01 (source-backed read-only)
compose-fixture-smoke: GET http://127.0.0.1:14201/compose/compose-persist-smoke/hook-01 (persistence flow)
compose-fixture-smoke: ok

Tips:
  - Regenerate reviewed baselines with UPDATE_COMPOSE_SCREENSHOTS=1.

[4c/6] verify-variant-coverage --source-only (IR resolvability; asset existence is the provisioned machine's proof)(B
▶ Variant coverage — 79 episode IR(s), 0 clip(s) verified.

Warnings (3) — not blocking:
  [warn] 902 · intro-humanrod-01: 'humanrod' variant 'intro' resolves by convention, not in HumanrodRegistry.ts. Seed it with: make new-video-variant CHARACTER=humanrod VARIANT=intro
  [warn] 902 · observe-humanrod-02: 'humanrod' variant 'closing' resolves by convention, not in HumanrodRegistry.ts. Seed it with: make new-video-variant CHARACTER=humanrod VARIANT=closing
  [warn] 943 · show-hudclip-01: 'hudclip' variant 'job-spotlight-916' resolves by convention, not in HudclipRegistry.ts. Seed it with: make new-video-variant CHARACTER=hudclip VARIANT=job-spotlight-916
✓ Variant coverage complete

[5/6] viz-discovery audit (both packages)(B
viz-discovery: audit OK — package=packages/episode-visuals/src/infographics — 10/10 primitives covered.
viz-discovery: audit OK — package=packages/episode-visuals/src — 10/10 primitives covered.
viz-discovery: audit OK — package=packages/episode-visuals/src/diagrams — 2/2 primitives + 2/2 helpers covered.
viz-discovery: audit OK — package=packages/episode-visuals/src/notation — 7/7 primitives covered.

✓ verify complete: pre-push gates pass(B

Tips:
  - Agents: prefer dt agent-smoke for the fast loop.
  - Lighter compose: dt hygiene-check && npm run typecheck && dt lint-ci && npm test
````

## CLI output audit (TypeScript direct subprocess sites)

````text
packages/cli/src/run.ts:32:    const child = spawn(spec.cmd, spec.args, {
packages/cli/src/run.ts:35:      stdio: inherit
packages/cli/src/dump-catalog.ts:5:process.stdout.write(`${JSON.stringify(getCatalog(), null, 2)}\n`);
packages/cli/src/format.ts:20:  process.stdout.write(`${JSON.stringify(data, null, 2)}\n`);
packages/cli/src/commands/release.ts:39:  return execFileSync("git", args, {
packages/cli/src/commands/release.ts:43:    stdio: ["ignore", "pipe", "pipe"],
packages/cli/src/commands/acceptance.ts:361:  return execFileSync("git", args, {
packages/cli/src/commands/acceptance.ts:364:    stdio: ["ignore", "pipe", "pipe"],
packages/cli/src/commands/run.ts:86:  return execFileSync("git", args, {
packages/cli/src/commands/run.ts:90:    stdio: ["ignore", "pipe", "pipe"],
packages/cli/src/main.ts:130:  process.stdout.write("", () => {
packages/cli/src/ops/git/archive-branch.ts:68:  const r = spawnSync("git", args, {
packages/cli/src/ops/worktree/boot.ts:419:  const result = spawnSync(
packages/cli/src/ops/worktree/boot.ts:433:  const result = spawnSync(command, args, {
packages/cli/src/ops/assets/asset-lock.ts:147:  return execFileSync("git", ["-C", sourceRepo, ...args], {
packages/cli/src/ops/assets/asset-lock.ts:150:    stdio: ["ignore", "pipe", "pipe"],
packages/cli/src/ops/assets/asset-lock.ts:155:  return execFileSync("git", ["-C", sourceRepo, "show", revisionPath], {
packages/cli/src/ops/assets/asset-lock.ts:158:    stdio: ["ignore", "pipe", "pipe"],
packages/cli/src/ops/worktree/provision.ts:66:  const r = spawnSync("git", args, {
packages/cli/src/ops/worktree/provision.ts:233:  const npm = spawnSync("npm", ["install"], {
packages/cli/src/ops/worktree/provision.ts:237:    stdio: opts.json ? ["inherit", 2, 2] : "inherit",
packages/cli/src/ops/release/inspect-engine-release.ts:35:    execFileSync("git", args, {
packages/cli/src/ops/release/inspect-engine-release.ts:39:      stdio: ["ignore", "pipe", "pipe"],
packages/cli/src/ops/brief-derive.ts:73:    const r = spawnSync(
packages/cli/src/ops/episode/episode-lint.ts:62:console.log(col(B, "\nepisode-lint — pacing & grid (warn-only)\n"));
packages/cli/src/ops/episode/episode-lint.ts:63:console.log(
packages/cli/src/ops/episode/episode-lint.ts:75:  console.log(
packages/cli/src/ops/episode/episode-lint.ts:83:console.log("");
packages/cli/src/ops/episode/episode-lint.ts:86:  console.log(col(G, "  ✓ no pacing findings\n"));
packages/cli/src/ops/episode/episode-lint.ts:89:    console.log(col(Y, `  ⚠ [${f.code}] ${f.momentId}`));
packages/cli/src/ops/episode/episode-lint.ts:90:    console.log(`      ${f.detail}`);
packages/cli/src/ops/episode/episode-lint.ts:92:  console.log("");
````
