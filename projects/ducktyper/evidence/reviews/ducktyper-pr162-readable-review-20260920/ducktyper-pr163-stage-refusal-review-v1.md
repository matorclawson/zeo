# Ducktyper — raw speech-stage refusal follow-up

**Created:** 2026-09-20 · **Last updated:** 2026-09-20 · **Status:** implementation ready for review; elder acceptance pending.

This responds to the [Steward verdict in #721](https://github.com/rodriveracom/org-zeroemployeeorg/issues/721#issuecomment-5749635716). It implements the one required follow-up: a raw speech stage must refuse a bound articulated voice rather than quietly skip it. This file contains the explanation and exact patch in plain text.

## Before and after

Previously, calling verbalize, translate, synth, or align directly with a bound voice returned successfully without processing it. If a caller had bypassed admission and changed its duration to 1,900 ms, that corrupted duration passed through silently. The normal materializer already refused the corruption, but the raw stage APIs did not.

Now each raw stage checks its entire input before reading context, invoking a provider, or editing any voice. A bound voice causes `ARTICULATED_SPEECH_STAGE_VIOLATION`, with the stage name, moment ID, source path, and source line both in the error message and structured error fields. Even an ordinary voice placed earlier in the timeline remains untouched when this guard refuses.

The ordinary materializer still accepts valid bound performances. `validateBoundSpeech` completes admission and returns their ownership keys. The entry point routes only unbound voices to the four raw stages. Bound voices remain in the original timeline; retiming sees the complete episode; validation runs again afterward.

The current IR has no independent voice-event ID. Admission requires exactly one voice per bound moment, so its `momentId` is the ownership key. No new IR identity scheme was introduced.

Stage views retain full moment metadata and share ordinary voice-event references with the original episode. This lets the guard detect misuse and preserves ordinary processing edits without removing and reinserting protected voices. There is no temporary replacement of the original timeline.

## Tests and their limits

The focused suite has **14 passing tests**. New coverage executes each raw stage directly with valid and corrupted bound voice durations; verifies the source-linked error; uses a context-access trap to prove refusal happens before any provider/context access; and checks that neither the bound voice nor an earlier ordinary voice was modified.

Entry coverage verifies that the same valid bound fixture materializes twice without TTS/ASR calls or clock changes, and that corrupted timing still fails admission even with placeholder permission. A mixed-episode test runs real verbalization and retiming: an ordinary `Read $Q$.` becomes `Read the query matrix Q.`, its legacy moment becomes 3,000 ms, and the bound moment moves to 5,000 ms while retaining its 2,000 ms duration and authored speech data. Timeline array identity, event references, and ordering remain intact. The mixed test deliberately skips translation/synthesis/alignment; the bound-only entry test exercises all four raw-stage routes, and direct-refusal tests cover all four guards.

Existing PCM, digest, frame-grid, bubble, and authored-text tests remain passing. Package typecheck, strict lint, and the full `dt verify` gate passed. Pre-push checks also passed; final hosted results are recorded below.

No new production render or visual/audio quality qualification is claimed for this routing change. The valid-fixture test still checks the real playback resolver at closed/open mouth frames. The earlier PR #162 render evidence remains evidence for its own revision.

## Scope and remaining work

Fractional episode FPS remains an honestly refused contract, not a current production defect. If introduced later, it must use rational destination time end to end with the NTSC on-grid/off-grid pair, never rounding. Articulated speaking moments still lack automatic rig-anchored captions. Broader Studio usability and coordinated-performance qualification remain open under #721.

The historical [decoded PR #162 source dossier](https://github.com/rodriveracom/org-zeroemployeeorg/blob/cef4880ba271cad3b0dfb900c31c0ec9e467a11a/pr162-source-dossier-v1.md) is now a normal Markdown file. GitHub Raw/Download retrieves the exact requested bytes, SHA-256 `d552d4c47a0641d50958c17e4d2047bc2999fbd5d82c7b9d42bd2b7ff739dee8`; no decoding is required. Its historical direct-stage probe describes the old behavior, which this follow-up changes.

## Published candidate and completed checks

- [PR #163: Reject bound speech at raw materializer stages](https://github.com/rodriveracom/ducktyper/pull/163).
- Candidate commit: `a0184f524f18b4138e38c975f8ec6f0d960faec0`; base: `50c63403809d8fc6ad65ebd62d0788390cdbf6a8`.
- Pipeline 34: all nine steps passed, including Node 22/24 rigging, scene/CLI smoke, full verification and browser fixtures, governance, release-policy evaluation, evidence retention, and the final aggregate gate. This was not a tagged engine release and no release was published.
- GitHub: `ci/woodpecker/pr/ducktyper` SUCCESS and required `ci/zeo/ducktyper` SUCCESS.
- Signed runtime receipt retrieved and verified by `zeo ci local receipt`: `0dd74a9d817bf3fee2331686135429da4fdfbd42dbf59470fe5a64fc6b7a1601`, PASSED, exit 0, completed `2026-09-20T12:20:37.687216Z`.
- PR is ready for review. The qualification service excludes drafts, so the initial draft was marked ready after local verification. Independent approving review is still required; no merge or elder code acceptance is claimed.

Runtime admission initially hit its source-storage capacity bound. Two completed, superseded main-run request directories were moved to an archive after signature, ancestry, lock, and hash checks. Their receipts, logs, and source bundles were retained byte-for-byte through at least 2026-12-20. No bound, required check, or receipt was weakened or fabricated. Admission recovered and produced the successful receipt above. This clears capacity for this run; it is not an automatic-retention implementation.

Local evidence: `$SA_MEDIA_ROOT/recon/articulated-stage-refusal-20260920/` contains the focused test log, full verify and pre-push logs, pipeline metadata, runtime receipt, GitHub readback, and archive manifest.

## Exact patch

The following is the complete eight-file patch from the base to the candidate above. It is ordinary text for direct review; no extraction step is required.

```diff
diff --git a/docs/EPISODE_OBSERVATION.md b/docs/EPISODE_OBSERVATION.md
index 081c543a..a0b914a3 100644
--- a/docs/EPISODE_OBSERVATION.md
+++ b/docs/EPISODE_OBSERVATION.md
@@ -82,8 +82,14 @@ Authored articulated speech now preserves its existing binding through the ordin
 compiler/materializer path. The compiler uses the binding's duration, audio path
 and word timings while checking authored text/speaker against it. Materialization
 verifies embedded PCM WAVE bytes and the vault file's digest before provider work,
-excludes bound voices from verbalization/translation/synthesis/alignment, and
+partitions validated bound voices away from verbalization/translation/synthesis/alignment, and
 retains the articulated moment's clock without the legacy 700 ms speech tail.
+A direct call to any of those four raw stages with a bound voice refuses with
+`ARTICULATED_SPEECH_STAGE_VIOLATION`, including stage, moment, source path and
+source line, before provider access or any voice mutation. Ownership is returned
+by admission; because voice events have no separate ID, the validated one-voice-per-bound-moment
+contract makes `momentId` the ownership key. Ordinary voices retain their shared
+event references through the stage view; retiming receives the complete timeline.
 It validates again after retiming: a preceding legacy beat that moves the moment
 off the frame grid refuses rather than stretching the performance.
 
diff --git a/packages/episode-materializer/src/align/stage.ts b/packages/episode-materializer/src/align/stage.ts
index edd96e4d..a8eb7da2 100644
--- a/packages/episode-materializer/src/align/stage.ts
+++ b/packages/episode-materializer/src/align/stage.ts
@@ -13,7 +13,7 @@
 // cache) is split from processTimeline (pure orchestration over injected deps),
 // so the stage is unit-testable without touching a real disk.
 
-import { unboundAudioTimeline } from "../articulated-speech";
+import { assertNoBoundSpeech } from "../articulated-speech";
 import { existsSync, readFileSync } from "node:fs";
 
 import { tieredCacheDir } from "@sa/render-cli";
@@ -125,7 +125,8 @@ export async function processTimeline(
 export const alignStage: MaterializeStage<AlignStats> = {
   name: "05.7-align",
   run(episode, ctx): Promise<AlignStats> {
-    const timeline = unboundAudioTimeline(episode);
+    assertNoBoundSpeech(episode, "05.7-align");
+    const timeline = episode.audioTimeline;
     if (!timeline.some((event) => event.kind === "voice"))
       return Promise.resolve({ voiceEvents: 0, ...emptyTally() });
     const deps = loadDeps(ctx);
diff --git a/packages/episode-materializer/src/articulated-speech.ts b/packages/episode-materializer/src/articulated-speech.ts
index f12b89ce..de70d9b1 100644
--- a/packages/episode-materializer/src/articulated-speech.ts
+++ b/packages/episode-materializer/src/articulated-speech.ts
@@ -7,21 +7,42 @@ import {
   type CompiledEpisode,
 } from "@sa/episode-ir";
 
-/** Recorded speech owns its text, duration and exposures; generative stages cannot rewrite it. */
-export function unboundAudioTimeline(episode: CompiledEpisode) {
-  const bound = new Set(
-    episode.moments.filter((m) => m.articulated?.speech).map((m) => m.id),
-  );
-  return episode.audioTimeline.filter(
-    (event) => event.kind !== "voice" || !bound.has(event.momentId),
+/** Raw stages refuse bound voices before inspecting context or invoking providers. */
+export function assertNoBoundSpeech(
+  episode: CompiledEpisode,
+  stage: string,
+): void {
+  const owners = new Map(
+    episode.moments.filter((m) => m.articulated?.speech).map((m) => [m.id, m]),
   );
+  for (const event of episode.audioTimeline) {
+    if (event.kind !== "voice") continue;
+    const moment = owners.get(event.momentId);
+    if (!moment) continue;
+    const code = "ARTICULATED_SPEECH_STAGE_VIOLATION";
+    throw Object.assign(
+      new Error(
+        `${code}: ${stage} received bound voice ${moment.id} at ${episode.meta.sourcePath}:${moment.sourceLine ?? "unknown"}`,
+      ),
+      {
+        code,
+        stage,
+        momentId: moment.id,
+        sourcePath: episode.meta.sourcePath,
+        sourceLine: moment.sourceLine,
+      },
+    );
+  }
 }
 
 /** Validate before any provider work, and again after retiming. Never repair authored bindings. */
 export async function validateBoundSpeech(
   episode: CompiledEpisode,
   mediaRoot: string | undefined,
-): Promise<void> {
+): Promise<ReadonlySet<string>> {
+  // Voice events have no independent id. Admission proves exactly one voice
+  // per bound moment, so momentId is the validated voice ownership key.
+  const boundVoiceIds = new Set<string>();
   admitArticulatedEpisodeTimeline(episode);
   for (const moment of episode.moments) {
     if (!moment.articulated) continue;
@@ -46,5 +67,7 @@ export async function validateBoundSpeech(
         .digest("hex");
     if (digest !== speech.audioDigest)
       throw new Error("ARTICULATED_SPEECH_VAULT_DIGEST_MISMATCH");
+    boundVoiceIds.add(moment.id);
   }
+  return boundVoiceIds;
 }
diff --git a/packages/episode-materializer/src/materialize.ts b/packages/episode-materializer/src/materialize.ts
index 5309ac12..b45692a3 100644
--- a/packages/episode-materializer/src/materialize.ts
+++ b/packages/episode-materializer/src/materialize.ts
@@ -25,10 +25,7 @@
 // stages' "build in loadDeps only when the stage runs" timing): a skipped stage
 // constructs nothing, and a warm run constructs adapters but never calls them.
 
-import {
-  validateBoundSpeech,
-  unboundAudioTimeline,
-} from "./articulated-speech";
+import { validateBoundSpeech } from "./articulated-speech";
 import path from "node:path";
 import { existsSync, readFileSync } from "node:fs";
 import { fileURLToPath } from "node:url";
@@ -410,10 +407,17 @@ export async function materialize(
   const t0 = Date.now();
   console.error(C.bold(`\n── Materializing episode: ${episode.meta.slug} ──`));
 
-  await validateBoundSpeech(episode, resolveMediaRootSoft());
+  const boundVoiceIds = await validateBoundSpeech(
+    episode,
+    resolveMediaRootSoft(),
+  );
+  const unboundAudio = (input: CompiledEpisode) =>
+    input.audioTimeline.filter(
+      (event) => event.kind !== "voice" || !boundVoiceIds.has(event.momentId),
+    );
   const ctx = buildMaterializeCtx(
     options,
-    unboundAudioTimeline(episode).some((e) => e.kind === "voice"),
+    unboundAudio(episode).some((e) => e.kind === "voice"),
   );
   const active = composeMaterializeStages(
     options,
@@ -423,7 +427,29 @@ export async function materialize(
     }),
   );
 
-  const { stages: reports } = await runStages(episode, active, ctx);
+  // Only these four raw stages receive the unbound partition. Keep the full
+  // moment metadata so their refusal guard remains effective. Event references
+  // are shared: ordinary voice edits reach the original timeline, whose order
+  // and bound events remain intact. Retiming sees the complete episode.
+  const rawVoiceStages = new Set<MaterializeStage>([
+    verbalizeStage,
+    translateStage,
+    synthStage,
+    alignStage,
+  ]);
+  const routed = active.map((stage): MaterializeStage =>
+    rawVoiceStages.has(stage)
+      ? {
+          name: stage.name,
+          run: (input, context) =>
+            stage.run(
+              { ...input, audioTimeline: unboundAudio(input) },
+              context,
+            ),
+        }
+      : stage,
+  );
+  const { stages: reports } = await runStages(episode, routed, ctx);
   await validateBoundSpeech(episode, ctx.mediaRoot);
 
   const narrateCode = statFor<NarrateStats>(
diff --git a/packages/episode-materializer/src/synth/stage.ts b/packages/episode-materializer/src/synth/stage.ts
index c47dc4f6..7ed28cae 100644
--- a/packages/episode-materializer/src/synth/stage.ts
+++ b/packages/episode-materializer/src/synth/stage.ts
@@ -9,7 +9,7 @@
 // RimeTTS constructed inline. The composition root supplies cache/tts/paths via
 // MaterializeCtx.
 
-import { unboundAudioTimeline } from "../articulated-speech";
+import { assertNoBoundSpeech } from "../articulated-speech";
 import path from "node:path";
 
 import { loadAllCharacters } from "@sa/studio/character";
@@ -116,7 +116,8 @@ export async function processTimeline(
 export const synthStage: MaterializeStage<SynthStats> = {
   name: "05.6-synth",
   async run(episode, ctx): Promise<SynthStats> {
-    const timeline = unboundAudioTimeline(episode);
+    assertNoBoundSpeech(episode, "05.6-synth");
+    const timeline = episode.audioTimeline;
     if (!timeline.some((event) => event.kind === "voice"))
       return Promise.resolve({
         voiceEvents: 0,
diff --git a/packages/episode-materializer/src/translate/stage.ts b/packages/episode-materializer/src/translate/stage.ts
index 816a9017..79a844a7 100644
--- a/packages/episode-materializer/src/translate/stage.ts
+++ b/packages/episode-materializer/src/translate/stage.ts
@@ -14,7 +14,7 @@
 // those generic names at the top-level `export *`); tests reach them via the
 // "./stage" subpath.
 
-import { unboundAudioTimeline } from "../articulated-speech";
+import { assertNoBoundSpeech } from "../articulated-speech";
 import { tieredCacheDir } from "@sa/render-cli";
 
 import type { CompiledEpisode } from "@sa/episode-ir";
@@ -80,7 +80,8 @@ export async function processTimeline(
 export const translateStage: MaterializeStage<TranslateStats> = {
   name: "05.5-translate",
   run(episode, ctx): Promise<TranslateStats> {
-    const timeline = unboundAudioTimeline(episode);
+    assertNoBoundSpeech(episode, "05.5-translate");
+    const timeline = episode.audioTimeline;
     if (!timeline.some((event) => event.kind === "voice"))
       return Promise.resolve({
         voiceEvents: 0,
diff --git a/packages/episode-materializer/src/verbalize/stage.ts b/packages/episode-materializer/src/verbalize/stage.ts
index 0a3ed0ea..9d3f0c27 100644
--- a/packages/episode-materializer/src/verbalize/stage.ts
+++ b/packages/episode-materializer/src/verbalize/stage.ts
@@ -8,7 +8,7 @@
 // verbalize targets, call processVerbalizeEvent, accumulate stats. The fallback
 // port comes from ctx (stage-1 default: throwingFallbackPort, set in the
 // composition root). Pure given ctx -- no fs, no env, no @sa/voice.
-import { unboundAudioTimeline } from "../articulated-speech";
+import { assertNoBoundSpeech } from "../articulated-speech";
 import type { CompiledEpisode } from "@sa/episode-ir";
 import type { MaterializeCtx, MaterializeStage } from "../substrate";
 import {
@@ -39,6 +39,7 @@ export const verbalizeStage: MaterializeStage<VerbalizeStats> = {
     episode: CompiledEpisode,
     ctx: MaterializeCtx,
   ): Promise<VerbalizeStats> {
+    assertNoBoundSpeech(episode, "05.45-verbalize");
     const fallback = ctx.verbalizeFallback ?? throwingFallbackPort;
     const stats: VerbalizeStats = {
       events: 0,
@@ -46,7 +47,7 @@ export const verbalizeStage: MaterializeStage<VerbalizeStats> = {
       spansDeterministic: 0,
       spansFallback: 0,
     };
-    for (const ev of unboundAudioTimeline(episode)) {
+    for (const ev of episode.audioTimeline) {
       if (!isVerbalizeTarget(ev)) continue;
       stats.events++;
       const r = await processVerbalizeEvent(ev, { fallback });
diff --git a/packages/episode-materializer/tests/articulated-speech.test.ts b/packages/episode-materializer/tests/articulated-speech.test.ts
index 69054bed..e8da48b9 100644
--- a/packages/episode-materializer/tests/articulated-speech.test.ts
+++ b/packages/episode-materializer/tests/articulated-speech.test.ts
@@ -10,11 +10,13 @@ import {
   createArticulatedPlayback,
 } from "@sa/episode-ir";
 import { retimeEpisode } from "../src/retime/stage";
+import { verbalizeStage } from "../src/verbalize/stage";
+import { translateStage } from "../src/translate/stage";
+import { synthStage } from "../src/synth/stage";
+import { alignStage } from "../src/align/stage";
+import type { MaterializeCtx } from "../src/substrate";
 import { materialize } from "../src/materialize";
-import {
-  validateBoundSpeech,
-  unboundAudioTimeline,
-} from "../src/articulated-speech";
+import { validateBoundSpeech } from "../src/articulated-speech";
 import {
   speakingSource,
   silentWave,
@@ -22,6 +24,7 @@ import {
 
 const repo = fileURLToPath(new URL("../../../", import.meta.url));
 const roots: string[] = [];
+const boundMomentId = "gesture-03";
 afterEach(async () => {
   vi.unstubAllEnvs();
   for (const root of roots.splice(0))
@@ -57,8 +60,8 @@ describe("authored articulated speech through compile and materialize", () => {
     vi.stubEnv("SA_MEDIA_ROOT", root);
     const before = structuredClone(episode.moments[2]);
     expect(episode.stageTimeline.some((e) => e.kind === "bubble")).toBe(false);
-    expect(unboundAudioTimeline(episode).some((e) => e.kind === "voice")).toBe(
-      false,
+    expect(await validateBoundSpeech(episode, root)).toEqual(
+      new Set([boundMomentId]),
     );
     const result = await materialize(episode, { skipMusicBed: true });
     expect(result.synth.apiCalls).toBe(0);
@@ -88,6 +91,49 @@ describe("authored articulated speech through compile and materialize", () => {
     await materialize(episode, { skipMusicBed: true });
     expect(episode.moments[2]).toEqual(before);
   });
+  it.each([verbalizeStage, translateStage, synthStage, alignStage])(
+    "$name refuses direct bound input before context/provider access, even with corrupted timing",
+    async (stage) => {
+      const { episode } = await ready();
+      const contextRead = vi.fn(() => {
+        throw new Error("Unexpected provider/context access");
+      });
+      const ctx = new Proxy<MaterializeCtx>({}, { get: contextRead });
+      const voice = episode.audioTimeline.find((e) => e.kind === "voice")!;
+      // A bound voice later in the input must refuse before any earlier
+      // ordinary voice is processed, not halfway through the stage loop.
+      episode.audioTimeline.unshift({
+        ...structuredClone(voice),
+        momentId: "travel-01",
+        text: "Read $Q$.",
+      });
+      for (const durationMs of [2000, 1900]) {
+        voice.durationMs = durationMs;
+        const before = structuredClone(episode);
+        await expect(
+          Promise.resolve().then<unknown>(() => stage.run(episode, ctx)),
+        ).rejects.toMatchObject({
+          code: "ARTICULATED_SPEECH_STAGE_VIOLATION",
+          stage: stage.name,
+          momentId: boundMomentId,
+          sourcePath: episode.meta.sourcePath,
+          sourceLine: episode.moments[2].sourceLine,
+        });
+        expect(episode.moments[2].sourceLine).toBeGreaterThan(0);
+        expect(contextRead).not.toHaveBeenCalled();
+        expect(episode).toEqual(before);
+      }
+    },
+  );
+  it("entry refuses corrupt binding before routing, including with placeholder permission", async () => {
+    const { root, episode } = await ready();
+    vi.stubEnv("SA_MEDIA_ROOT", root);
+    const voice = episode.audioTimeline.find((e) => e.kind === "voice")!;
+    voice.durationMs = 1900;
+    await expect(
+      materialize(episode, { skipMusicBed: true, allowPlaceholders: true }),
+    ).rejects.toThrow("ARTICULATED_SPEECH_TIMELINE_MISMATCH");
+  });
   it("refuses changed vault audio and changed embedded audio", async () => {
     const { root, episode, file } = await ready();
     await writeFile(file, Buffer.from("changed"));
@@ -167,16 +213,65 @@ describe("authored articulated speech through compile and materialize", () => {
       (e) => !(e.kind === "hold" && e.momentId === legacy.id),
     );
     episode.audioTimeline.push(legacyVoice);
-    expect(
-      unboundAudioTimeline(episode).filter((e) => e.kind === "voice"),
-    ).toEqual([legacyVoice]);
+    expect(await validateBoundSpeech(episode, root)).toEqual(
+      new Set([boundMomentId]),
+    );
     const binding = structuredClone(episode.moments[2].articulated);
     retimeEpisode(episode);
     expect(legacy.durationMs).toBe(3000);
     expect(episode.moments[2].startMs).toBe(5000);
     expect(episode.moments[2].durationMs).toBe(2000);
     expect(episode.moments[2].articulated).toEqual(binding);
-    await expect(validateBoundSpeech(episode, root)).resolves.toBeUndefined();
+    await expect(validateBoundSpeech(episode, root)).resolves.toEqual(
+      new Set([boundMomentId]),
+    );
+  });
+  it("materializes mixed input without losing ordinary voice edits, bound voices, or timeline order", async () => {
+    const { root, episode } = await ready();
+    vi.stubEnv("SA_MEDIA_ROOT", root);
+    const legacy = structuredClone(episode.moments[2]);
+    delete legacy.articulated;
+    legacy.id = "travel-01";
+    legacy.startMs = 0;
+    legacy.endMs = 2000;
+    episode.moments[0] = legacy;
+    const bound = episode.audioTimeline.find((e) => e.kind === "voice")!;
+    const binding = structuredClone(episode.moments[2].articulated);
+    const ordinary = {
+      ...structuredClone(bound),
+      momentId: legacy.id,
+      text: "Read $Q$.",
+      startMs: 0,
+      endMs: 2300,
+      durationMs: 2300,
+    };
+    episode.audioTimeline = episode.audioTimeline.filter(
+      (e) => !(e.kind === "hold" && e.momentId === legacy.id),
+    );
+    episode.audioTimeline.unshift(ordinary);
+    const timeline = episode.audioTimeline;
+    const order = [...timeline];
+    const result = await materialize(episode, {
+      skipMusicBed: true,
+      skipTranslate: true,
+      skipSynth: true,
+      skipAlign: true,
+      skipEmitNotation: true,
+    });
+    expect(result.verbalize.verbalized).toBe(1);
+    expect(ordinary.text).toBe("Read the query matrix Q.");
+    expect(episode.audioTimeline).toBe(timeline);
+    expect(episode.audioTimeline.every((event, i) => event === order[i])).toBe(
+      true,
+    );
+    expect(legacy.durationMs).toBe(3000);
+    expect(bound.startMs).toBe(5000);
+    expect(bound.durationMs).toBe(2000);
+    expect(bound.text).toBe("Hello");
+    expect(episode.moments[2].articulated).toEqual(binding);
+    await expect(validateBoundSpeech(episode, root)).resolves.toEqual(
+      new Set([boundMomentId]),
+    );
   });
   it("rejects source text conflicting with the binding", async () => {
     const { result } = await fixture((source) =>
```
