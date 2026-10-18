# Ducktyper — mixed voice materialization review

**Created:** 2026-09-20 · **Last updated:** 2026-09-20 · **Status:** follow-up implemented; independent review pending.

This responds to [Steward R1 and N1 in #721](https://github.com/rodriveracom/org-zeroemployeeorg/issues/721#issuecomment-5749897290), message `msg_50142ca1-b726-4b5a-98a9-dc3cb8dd0e85`. PR #163 was already merged as `3a42a9f603c9fb331c104488d9ebac1fbadb94eb`; this follow-up changes two files. The explanation, audit, and complete patch are in this single Markdown file.

## Required test R1

The earlier mixed-voice test skipped translation, synthesis, and alignment. The bound-only test exercised those stages with no ordinary voice to process. That left a real gap in the evidence for the routed episode view.

The expanded test invokes the real `materialize` entry and all four real raw stages. Only the external translator, Rime TTS, and Speechmatics ASR providers are mocked. It retains real character/voice routing, filesystem caches, synthesis writes, alignment reads, and retiming. Provider mocks apply only in this test module; no production provider behavior changes.

The ordinary voice starts as `Read $Q$.`, an estimated 700 ms, empty word timings, no stage debug metadata, and a unique `audioFile` path without an existing recording. Verbalization produces `Read the query matrix Q.`; the mocked translator supplies the spoken dialect. Mocked TTS returns a valid 1,300 ms PCM WAV. The real synth stage writes those bytes. The real align stage reads those same bytes, calls mocked ASR, and applies a 1,300 ms duration and five word intervals.

Assertions read the **original** `episode.audioTimeline`, not a stage view. They verify the ordinary event remains the same object, its duration becomes 1,300 ms, its end time and all word timings are updated, and its synthesis/alignment metadata records the uncached calls. The test reads back the recording and compares it to the TTS bytes. The existing IR field is `audioFile`, not `audioPath`; the stage writes to that preassigned path rather than inventing a new path field.

Each external provider is called exactly once, with the ordinary script/audio. The bound event's complete JSON serialization and its recording bytes are unchanged. The original timeline array, length, order, and every event reference are unchanged; the bound voice is still present in that original array. Its articulated binding is also unchanged and passes admission again.

The ordinary 1,300 ms recording plus the established 700 ms tail occupies its original 2,000 ms slot. This deliberately leaves the bound event's absolute timing unchanged too, allowing a complete byte-equality assertion after real retiming. The separate existing test still covers a preceding ordinary moment that grows and shifts the bound performance on-grid.

The focused suite still contains **14 tests**: this extends the existing mixed test rather than counting it twice. These are implementer/CI executions, not an assertion that the elders executed the package. No live-provider, natural-speech, or perceptual qualification is claimed.

## Array-mutation audit

The four raw-stage directories and their per-event helpers were searched for `audioTimeline =`, `.push(`, `.splice(`, and `.sort(`, and the matching uses were inspected. There is no timeline-array reassignment or mutation. Matches are local spoken-text buffers, notation spans, and `ctx.notationSpans`; they do not modify the voice timeline array. The four paths mutate event properties in place. The exact audit output appears below.

Therefore the existing array view with shared event references is suitable for these current stages. A future stage that changes timeline membership or replaces the array would require an explicit write-through contract; this follow-up does not claim such behavior is supported.

## Optional note N1

Routing now matches the stage's stable `name`, rather than membership by object identity. A decorator that preserves the stage name retains routing even if it returns a new stage object. The source-linked bound-voice refusal remains unchanged.

## Remaining boundaries

Fractional episode FPS remains correctly unsupported. Rig-anchored captions and broader Studio/performance qualification remain open. This follow-up adds the requested evidence and removes the stage-identity trap; it does not close #721 or imply elder code acceptance. The [historical decoded PR #162 dossier](https://github.com/rodriveracom/org-zeroemployeeorg/blob/cef4880ba271cad3b0dfb900c31c0ec9e467a11a/pr162-source-dossier-v1.md) remains available as a plain Markdown file via Raw/Download, with no decoding required.

## Candidate and verification

[PR #164: Prove mixed voice materialization and stabilize stage routing](https://github.com/rodriveracom/ducktyper/pull/164) is ready for review at `3a11375dec881935e54e162b78d07fa66cbbdb32`, based on `3a42a9f603c9fb331c104488d9ebac1fbadb94eb`.

- Expanded articulated-speech suite: 14 tests passed locally and in hosted CI.
- Package typecheck and strict lint, full `dt verify`, and required pre-push checks passed.
- Hosted pipeline 35: all nine steps passed, including both rigging lanes, scene/CLI smoke, full verification and browser fixtures, governance, evidence retention, and aggregate checks. The release-policy step passed without publishing a release; this was not a release tag.
- GitHub `ci/woodpecker/pr/ducktyper` and required `ci/zeo/ducktyper`: SUCCESS.
- Signed runtime receipt verified with `zeo ci local receipt`: request `96d5533905eaf17fa5c33562d3bca532d8566e0eb0675637a74e93b7bf483508`, PASSED, exit 0, completed `2026-09-20T13:13:45.070561Z`.

Independent approval remains required before merge. These executions address R1; they do not assert a new elder acceptance verdict. Local evidence is retained at `$SA_MEDIA_ROOT/recon/articulated-mixed-proof-20260920/`.

## Recorded audit

```text
Audit of four raw-stage directories, including per-event helpers.
Command: rg -n audioTimeline\s*=|\.push\(|\.splice\(|\.sort\( packages/episode-materializer/src/verbalize packages/episode-materializer/src/translate packages/episode-materializer/src/synth packages/episode-materializer/src/align

packages/episode-materializer/src/verbalize/stage.ts:58:      if (r.spans.length > 0) (ctx.notationSpans ??= []).push(...r.spans);
packages/episode-materializer/src/verbalize/process-event.ts:109:      spoken.push(r.spoken);
packages/episode-materializer/src/verbalize/process-event.ts:110:      recorded.push({
packages/episode-materializer/src/verbalize/process-event.ts:119:      spoken.push(await deps.fallback.verbalize(r.latex, event.momentId));
packages/episode-materializer/src/verbalize/to-spoken-form.ts:68:      claimed.push([start, end]);
packages/episode-materializer/src/verbalize/to-spoken-form.ts:69:      spans.push({
packages/episode-materializer/src/verbalize/to-spoken-form.ts:81:  spans.sort((a, b) => a.start - b.start);
packages/episode-materializer/src/verbalize/to-spoken-form.ts:275:      out.push(cur);
packages/episode-materializer/src/verbalize/to-spoken-form.ts:281:  out.push(cur);
packages/episode-materializer/src/verbalize/to-spoken-form.ts:295:    spoken.push(s.spoken);

Classification: all matches are local verbalization buffers, collected spans, or ctx.notationSpans. No assignment to audioTimeline or mutation of the timeline array occurs. Stages mutate event properties in place.
```

## Complete two-file patch

```diff
diff --git a/packages/episode-materializer/src/materialize.ts b/packages/episode-materializer/src/materialize.ts
index b45692a3..a5c73ea5 100644
--- a/packages/episode-materializer/src/materialize.ts
+++ b/packages/episode-materializer/src/materialize.ts
@@ -431,14 +431,14 @@ export async function materialize(
   // moment metadata so their refusal guard remains effective. Event references
   // are shared: ordinary voice edits reach the original timeline, whose order
   // and bound events remain intact. Retiming sees the complete episode.
-  const rawVoiceStages = new Set<MaterializeStage>([
-    verbalizeStage,
-    translateStage,
-    synthStage,
-    alignStage,
+  const rawVoiceStageNames = new Set([
+    verbalizeStage.name,
+    translateStage.name,
+    synthStage.name,
+    alignStage.name,
   ]);
   const routed = active.map((stage): MaterializeStage =>
-    rawVoiceStages.has(stage)
+    rawVoiceStageNames.has(stage.name)
       ? {
           name: stage.name,
           run: (input, context) =>
diff --git a/packages/episode-materializer/tests/articulated-speech.test.ts b/packages/episode-materializer/tests/articulated-speech.test.ts
index e8da48b9..1a2919fb 100644
--- a/packages/episode-materializer/tests/articulated-speech.test.ts
+++ b/packages/episode-materializer/tests/articulated-speech.test.ts
@@ -14,7 +14,11 @@ import { verbalizeStage } from "../src/verbalize/stage";
 import { translateStage } from "../src/translate/stage";
 import { synthStage } from "../src/synth/stage";
 import { alignStage } from "../src/align/stage";
-import type { MaterializeCtx } from "../src/substrate";
+import type {
+  ASRProvider,
+  TTSProvider,
+  MaterializeCtx,
+} from "../src/substrate";
 import { materialize } from "../src/materialize";
 import { validateBoundSpeech } from "../src/articulated-speech";
 import {
@@ -22,11 +26,41 @@ import {
   silentWave,
 } from "./support/articulated-speech-fixture";
 
+import type { TranslatorPort } from "../src/translate/translator";
+
+// Replace only external providers: entry routing, four raw stages, real caches,
+// audio file writes/reads, character routing, and retiming all execute normally.
+const providers = vi.hoisted(() => ({
+  generate: vi.fn<TTSProvider["generate"]>(),
+  align: vi.fn<ASRProvider["align"]>(),
+  translate: vi.fn<TranslatorPort["translate"]>(),
+}));
+vi.mock("@sa/voice/adapters/tts-rime", () => ({
+  RimeTTS: class {
+    name = "mock-rime";
+    generate = providers.generate;
+  },
+}));
+vi.mock("@sa/voice/adapters/asr-speechmatics", () => ({
+  SpeechmaticsASR: class {
+    name = "mock-asr";
+    align = providers.align;
+  },
+}));
+vi.mock("@sa/voice/services/translator", () => ({
+  DialectTranslator: class {
+    translate = providers.translate;
+  },
+}));
+
 const repo = fileURLToPath(new URL("../../../", import.meta.url));
 const roots: string[] = [];
 const boundMomentId = "gesture-03";
+const ordinarySpoken = "Read the query matrix Q.";
+const ordinaryAudioFile = "audio/ordinary.wav";
 afterEach(async () => {
   vi.unstubAllEnvs();
+  vi.resetAllMocks();
   for (const root of roots.splice(0))
     await rm(root, { recursive: true, force: true });
 });
@@ -237,14 +271,39 @@ describe("authored articulated speech through compile and materialize", () => {
     episode.moments[0] = legacy;
     const bound = episode.audioTimeline.find((e) => e.kind === "voice")!;
     const binding = structuredClone(episode.moments[2].articulated);
+    const boundBytes = JSON.stringify(bound);
+    const boundAudioBytes = await readFile(path.join(root, bound.audioFile));
     const ordinary = {
       ...structuredClone(bound),
       momentId: legacy.id,
       text: "Read $Q$.",
       startMs: 0,
-      endMs: 2300,
-      durationMs: 2300,
+      endMs: 700,
+      durationMs: 700,
+      audioFile: ordinaryAudioFile,
+      wordTimings: [],
+      debug: undefined,
     };
+    const fullWave = silentWave();
+    const pcmBytes = fullWave.readUInt32LE(28) * 1.3;
+    const generatedAudio = Buffer.from(fullWave.subarray(0, 44 + pcmBytes));
+    generatedAudio.writeUInt32LE(generatedAudio.length - 8, 4);
+    generatedAudio.writeUInt32LE(pcmBytes, 40);
+    providers.generate.mockResolvedValue(generatedAudio);
+    providers.translate.mockResolvedValue({
+      rimeDialect: ordinarySpoken,
+      cleanDialect: ordinarySpoken,
+    });
+    providers.align.mockResolvedValue({
+      durationSec: 1.3,
+      wordTimings: [
+        { word: "Read", startSec: 0, endSec: 0.2 },
+        { word: "the", startSec: 0.2, endSec: 0.3 },
+        { word: "query", startSec: 0.3, endSec: 0.6 },
+        { word: "matrix", startSec: 0.6, endSec: 1.0 },
+        { word: "Q.", startSec: 1.0, endSec: 1.3 },
+      ],
+    });
     episode.audioTimeline = episode.audioTimeline.filter(
       (e) => !(e.kind === "hold" && e.momentId === legacy.id),
     );
@@ -253,19 +312,64 @@ describe("authored articulated speech through compile and materialize", () => {
     const order = [...timeline];
     const result = await materialize(episode, {
       skipMusicBed: true,
-      skipTranslate: true,
-      skipSynth: true,
-      skipAlign: true,
       skipEmitNotation: true,
     });
     expect(result.verbalize.verbalized).toBe(1);
-    expect(ordinary.text).toBe("Read the query matrix Q.");
+    expect(result.translate.apiCalls).toBe(1);
+    expect(result.synth.apiCalls).toBe(1);
+    expect(result.align.apiCalls).toBe(1);
+    expect(providers.translate).toHaveBeenCalledTimes(1);
+    expect(providers.translate).toHaveBeenCalledWith(ordinarySpoken);
+    expect(providers.generate).toHaveBeenCalledTimes(1);
+    expect(providers.generate.mock.calls[0][0].text).toBe(ordinarySpoken);
+    expect(providers.align).toHaveBeenCalledTimes(1);
+    expect(providers.align).toHaveBeenCalledWith({
+      audioBuffer: generatedAudio,
+      expectedText: ordinarySpoken,
+    });
+    // Assert through the original timeline, not through a routed stage view.
+    const persisted = episode.audioTimeline.find(
+      (event) => event.kind === "voice" && event.momentId === legacy.id,
+    );
+    expect(persisted).toBe(ordinary);
+    expect(persisted).toMatchObject({
+      audioFile: ordinaryAudioFile,
+      durationMs: 1300,
+      endMs: 1300,
+      text: ordinarySpoken,
+      wordTimings: [
+        { word: "Read", startMs: 0, endMs: 200 },
+        { word: "the", startMs: 200, endMs: 300 },
+        { word: "query", startMs: 300, endMs: 600 },
+        { word: "matrix", startMs: 600, endMs: 1000 },
+        { word: "Q.", startMs: 1000, endMs: 1300 },
+      ],
+      debug: {
+        synth: { provider: "mock-rime", cacheHit: false },
+        align: { provider: "mock-asr", cacheHit: false },
+      },
+    });
+    expect(await readFile(path.join(root, ordinary.audioFile))).toEqual(
+      generatedAudio,
+    );
+    expect(JSON.stringify(bound)).toBe(boundBytes);
+    expect(await readFile(path.join(root, bound.audioFile))).toEqual(
+      boundAudioBytes,
+    );
     expect(episode.audioTimeline).toBe(timeline);
+    expect(episode.audioTimeline).toHaveLength(order.length);
+    expect(
+      episode.audioTimeline.find(
+        (event) => event.kind === "voice" && event.momentId === boundMomentId,
+      ),
+    ).toBe(bound);
     expect(episode.audioTimeline.every((event, i) => event === order[i])).toBe(
       true,
     );
-    expect(legacy.durationMs).toBe(3000);
-    expect(bound.startMs).toBe(5000);
+    // 1300 ms ordinary speech + 700 ms tail preserves the original 2000 ms
+    // slot, so the entire bound event can remain byte-equal even after retime.
+    expect(legacy.durationMs).toBe(2000);
+    expect(bound.startMs).toBe(4000);
     expect(bound.durationMs).toBe(2000);
     expect(bound.text).toBe("Hello");
     expect(episode.moments[2].articulated).toEqual(binding);
```
