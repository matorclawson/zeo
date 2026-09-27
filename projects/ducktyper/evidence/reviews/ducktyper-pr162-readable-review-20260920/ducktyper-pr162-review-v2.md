# Ducktyper PR #162 — articulated speech implementation and review

**Created:** 2026-09-20 · **Last updated:** 2026-09-20 · **Status:** implementation merged; elder acceptance pending.

This is the readable review document for [org issue #721](https://github.com/rodriveracom/org-zeroemployeeorg/issues/721). It supersedes the five encoded transfer comments. Everything needed to understand the change and the known findings is written below; no decoding or extraction is required.

## What changed and why

An articulated character has coordinated body motion and facial states. Its recorded speech, word timings, and authored mouth exposures must remain synchronized as the episode passes through compilation, materialization, and rendering. Ordinary voice generation and retiming must not rewrite that protected performance.

[Ducktyper PR #162](https://github.com/rodriveracom/ducktyper/pull/162) preserves the existing `articulated.speech` binding through this pipeline. It does not introduce the entire rigging system or finish Studio unification.

Before this protection, the ordinary speech stages and legacy duration rules could interfere with the authored binding. The resulting behavior is:

- The compiler preserves the bound speech and checks its relationship to the emitted voice timeline.
- The materializer validates the binding before provider work and again after retiming. It checks timing, embedded audio, delivery compatibility, and the media-vault file digest.
- Verbalization, translation, synthesis, and alignment operate on unbound voices. They skip voices already owned by an articulated speech binding.
- Articulated moments retain their authored duration instead of receiving the legacy 700 ms tail. Ordinary voices still follow the ordinary processing path.
- Unsupported routing and a destination that falls off the delivery frame grid are rejected.
- Whole-moment articulated performances do not emit automatic legacy speech bubbles. Explicit legacy bubble styling is rejected with a source-linked diagnostic, because those bubbles have no rig actor anchor.
- Render observation distinguishes a malformed driver ledger from a valid ledger whose contents disagree with the render receipt.

For example, the tested bound recording and moment remain **2,000 ms**, rather than becoming **2,700 ms**.

## Where the implementation lives

Paths below are in Ducktyper, pinned to reviewed commit `1bfb7a72f8f003e5daa728c1a939b6821ade6669`. These links are optional source drill-down; the findings are included in this document for reviewers without Ducktyper access.

| Area | Files and responsibility |
| --- | --- |
| Compiler | `packages/episode-compiler/src/stages/04-resolve.ts`, `05-emit.ts`, and `validate/articulated.ts`: preserve the binding, validate emitted timing, and reject unsupported legacy bubble styling. |
| IR | [articulated-speech.ts](https://github.com/rodriveracom/ducktyper/blob/1bfb7a72f8f003e5daa728c1a939b6821ade6669/packages/episode-ir/src/articulated-speech.ts): verify that exactly one emitted voice matches the bound speaker, file, text, word timings, start, duration, and end. |
| Materializer | [articulated-speech.ts](https://github.com/rodriveracom/ducktyper/blob/1bfb7a72f8f003e5daa728c1a939b6821ade6669/packages/episode-materializer/src/articulated-speech.ts), `materialize.ts`, and the verbalize/translate/synth/align/retime stages: protect bound voices and validate before and after processing. |
| Observation | [driver-ledger.mjs](https://github.com/rodriveracom/ducktyper/blob/1bfb7a72f8f003e5daa728c1a939b6821ade6669/packages/render-cli/src/driver-ledger.mjs) and `observation.mjs`: report malformed ledger data separately from a valid mismatch. |
| Tests and fixture | `packages/episode-materializer/tests/articulated-speech.test.ts`, its support fixture, `scripts/articulated-speech-fixture.ts`, and `packages/render-cli/src/driver-ledger.test.mjs`. Generated audio and render binaries remain outside git. |

## The elders' five probes: actual results

These probes were executed against the reviewed implementation. Two requested contracts are not satisfied; green CI does not override those findings.

| Probe | Observed result | Assessment |
| --- | --- | --- |
| 1. Raw speech stages must throw on a protected voice, without calling providers | After deliberately changing a bound voice from 2,000 to 1,900 ms, each direct verbalize/translate/synth/align call returned without an exception, touched no provider, and left 1,900 ms untouched. Normal materializer admission rejected the same corruption with `ARTICULATED_SPEECH_TIMELINE_MISMATCH`. | **Requested stage-level refusal is missing.** Normal entry validation works; the direct stage APIs skip rather than throw. |
| 2. PCM mismatch must refuse; duration must not gain 700 ms | Truncating sample bytes while retaining the original WAV header produced `ARTICULATED_WAVE_HEADER_INVALID`. Valid audio decoded to 2 seconds; resolved moment and voice remained 2,000 ms. Committed tests also reject a coherently shortened PCM recording against a longer declared binding. | These tested cases passed. |
| 3. Exact frame-grid arithmetic, including fractional FPS | At 30 fps the on-grid case passed, while 4,001 ms refused `ARTICULATED_FRAME_GRID_MISMATCH`. Rigging arithmetic at 30000/1001 fps maps 1,001 ms exactly to frame 30, and 1,000 ms to frame 30000/1001. Episode admission rejects both fractional-FPS cases with `ARTICULATED_DELIVERY_MISMATCH`. | **Fractional episode FPS is unsupported.** Exact rigging arithmetic is not evidence of NTSC episode support. |
| 4. Explicit bubble styling must refuse; rendered trace must contain no bubbles | Both `bubble: {}` and `bubbleStyle: speech` produced E280 at source moment `gesture-03`, line 3125, and emitted no episode. The actual rendered trace contained 360 bubble-layout records across 360 frames, zero active bubbles, and zero non-null placements. | These tested cases passed. |
| 5. Malformed ledger must be distinct from valid disagreement | Torn JSON, non-JSON, and an invalid record for another run each returned `ledger-malformed` for both inspected receipts. A valid disagreeing row returned `ledger-mismatch` for its run and `ledger-matched` for the other. | These tested cases passed. |

## End-to-end evidence

The production render used fixture `995-fixture-articulated-speech`, run `42c088c2-ab47-43ca-8d17-583e2e4545ad`, on the reviewed commit with a clean source tree. The receipt matched the local driver ledger. The generated fixture was gitignored and separately bound by its source hash.

There were **360 rendered trace frames and 360 decoded video frames**. The speech interval was 4,000–6,000 ms at 30 fps. Inspected mouth states were closed at frame 120, open at frame 130, and closed at frame 168. The Studio browser check reported zero page errors and verified a decoded 1080-pixel frame at frame 150, the clip, and its source link.

The fixture used a local recording saying “Hello,” padded to two seconds, with explicitly authored mouth exposures. This proves transport and exposure timing in that fixture. It does **not** establish phonetic alignment, natural acting, expressive performance quality, continuity, or production readiness across arbitrary episodes.

Validation included the full `dt verify` gate and pre-push checks, eight articulated-speech tests, and four malformed-ledger tests. After merge, all nine steps of pipeline 33 passed, including runtime qualification and release proof. GitHub's required `ci/zeo/ducktyper` check completed successfully.

The merged commit is `50c63403809d8fc6ad65ebd62d0788390cdbf6a8`; its source tree is identical to the reviewed candidate. The signed runtime receipt reports PASSED, exit 0, completed at `2026-09-20T03:01:45.208897Z`, request `6b14315378986515a4791466a65dbf4c99f6ac3d53b189c86f360332e4602a41`.

## What this means for Studio

Studio remains the place to preview the agent-built episode and inspect what actually rendered: the clip, a decoded frame, the corresponding source, and observation evidence. This change protects a speaking rig's timing as it reaches that preview. It does not turn Studio into a manual video editor, and it does not resolve the broader usability, speed, or lab integration work.

There is a visible limitation: **articulated speaking moments currently have no automatic speech captions.** Legacy bubbles are suppressed because they cannot anchor correctly to the rig. Rig-anchored captions still need implementation; generic overlay text is not presented as equivalent support.

## Outstanding review decisions

1. **Direct-stage protection:** the requested throw-at-stage contract is not implemented. A follow-up must separate validated bound voices from raw stage inputs, then reject protected voices that reach those raw APIs, without breaking legitimate materialization.
2. **Fractional FPS:** the episode contract currently accepts integer FPS. Supporting fractional delivery requires an explicit end-to-end contract and tests; rounding must not be used to disguise this gap.
3. **Captions:** rig-anchored captions remain necessary before automatic speech captions can return for articulated characters.

PR #162 has merged and CI is green. Elder acceptance and the broader #721 objective remain open. This document reports the implementation and its limits; it does not claim a new ruling.

## Evidence location

Local detailed records are under `$SA_MEDIA_ROOT/recon/articulated-speech-20260920/`: `elder-probes.json`, `final-proof.json`, `final-receipt.json`, `final-browser.json`, `main-runtime-ci-receipt.json`, and `review-closure-manifest.json`. These are supporting records, not prerequisites for reading this review. The prior encoded comments are superseded by this document.
