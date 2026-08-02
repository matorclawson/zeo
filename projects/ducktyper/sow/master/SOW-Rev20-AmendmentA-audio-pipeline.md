<!-- MOVED-FROM: sovereignagents-platform/docs/sow/SOW-Rev20-AmendmentA-audio-pipeline.md
     last-code-commit: cfe4e3e6e290a8d64974b9eff76b40ba9c024922
     moved-by: DOCS-SORT (SOW-02-Rev2, uid DS-02-MOVEPREP-Rev2), 2026-07-09 -->
**Created:** 2026-05-31 · **Last-updated:** 2026-05-31 · **Status:** MOVED-FROM-CODE  (§13)

# SOW Rev 20 — Amendment A: Audio Pipeline Architecture (T5 and beyond)

Status: **normative**. This amendment is part of the `phase-e1-video-overlay`
(T5) statement of work. It records architectural decisions made during T5
implementation that constrain T5 *and* set the direction for later phases.
Future contributors: read this before touching anything in the
`05.x` compile stages, `@sa/voice`, or the video-overlay path.

---

## A.1 The mental model: a pre-Remotion audio pipeline

Remotion is the **last** consumer, and it sees only finished artifacts. Every
piece of audio work — extraction, (future) noise-cleanup, ASR/alignment, and
(future) re-muxing — happens in the compile pipeline *before* Remotion renders.

```
recorded MP4 (video character)
      │
      ▼
 [05.65 extract-video-audio]  ── owns "video → audio artifact"
      │   (mono 16 kHz WAV, sha-keyed on source MP4 bytes)
      ├──────────────► (FUTURE) [05.66 audio-postprocess]  denoise / normalize
      │                                   │
      │                                   ▼
      └──────────────► [05.7 align/ASR] ──► wordTimings → event.text → caption
                                          │
                                          ▼
                      (FUTURE) re-mux processed audio back onto the MP4
                                          │
                                          ▼
                                    Remotion <OffthreadVideo>
```

Remotion **never** sees: the extraction cache, alignment JSON, intermediate
audio, or any `05.x` stage state. It is handed a single MP4 whose audio is
already final.

## A.2 T5 scope (this phase) vs. deferred

**In T5 — the minimum to ship Rod speaking with captions:**
- `05.65` extracts each video character's clip audio to a cache artifact.
- `05.7` transcribes that artifact (free transcription — see A.5) to obtain
  `wordTimings`, which populate the voice event's `text` for the speech bubble
  and caption.
- Rod's recorded MP4 **already carries final, listenable audio.** Remotion plays
  it as-is. **No re-mux step exists in T5** — extraction feeds ASR only; the
  played audio is the original MP4's track.

**Explicitly deferred (architecture must accommodate, but do not build now):**
- **A.6 audio post-processing** (`05.66`): denoise/normalize/de-ess seam.
- **A.7 re-mux for Remotion**: only needed once we post-process audio *and* want
  the viewer to hear the processed version. Until then, MP4 audio is authoritative.
- **A.8 episode transcript artifact** (`05.9`): serialize the full timeline to
  `$SA_MEDIA_ROOT/transcripts/<slug>.{json,txt}` for downstream LLM tooling.
- **A.9 long-form (≥ 30 min) episodes**: chapter markers, segment recovery.

## A.3 Audio artifact format: WAV now, FLAC gated

The extracted artifact is **mono 16 kHz WAV** (PCM `s16le`).

Rationale — it must satisfy *both* ASR consumers simultaneously:
- **Speechmatics** (`@sa/voice/adapters/asr-speechmatics`) sniffs real format and
  accepts effectively anything.
- **Local Whisper** (`services/audio-ml/app.py`) enforces a hard allowlist:
  `{.mp3, .wav, .m4a}` — **`.flac` is NOT accepted** and would 422.

WAV is lossless and deterministic (stable sha for the alignment cache) and is in
the Whisper allowlist. FLAC's only advantage over WAV here is file size, which is
deprioritized until A.9 (long-form).

**FLAC is a documented future option, gated on a prerequisite:** add `.flac` to
the `services/audio-ml/app.py` allowlist *first*, then the extract stage may emit
FLAC. Do not switch formats without that change — it silently breaks the
Whisper dev loop.

## A.4 The seconds ↔ milliseconds seam

There are two `WordTiming` shapes in the tree, intentionally:
- `@sa/voice` (`core/interfaces.ts`, `core/manifest.ts`): `{word, startSec, endSec}`
  — **seconds, float.** This is the vendor/adapter boundary; ASR providers
  natively return seconds.
- `@sa/episode-ir` (`schema.ts`): `{word, startMs, endMs}` — **milliseconds,
  integer, `.strict()`.** This is the IR unit; frames derive from ms and
  fine-grained timing needs integers-in-ms.

**Rule:** milliseconds are enforced at the IR boundary (already, by `.strict()`).
The seconds→ms conversion lives in exactly one shared helper in `@sa/episode-ir`
(`secToMs` / `toWordTimingsMs`); every stage that ingests ASR output uses it. Do
**not** push ms into the adapters — the adapters speak seconds, the seam converts
once.

## A.5 ASR for video: free transcription, hardcoded provider

- A video character's spoken text is **unknown** at compile time (unlike
  synthesized speech, which has the script). ASR therefore runs in
  **free-transcription** mode. Both adapters already support this: neither
  `SpeechmaticsASR` nor `LocalWhisperASR` requires `ASRRequest.expectedText`
  (Speechmatics ignores it; the field exists for forced-alignment accuracy on
  *known* text). Passing `expectedText: ""` is safe.
- **Empty transcription is a valid, non-error outcome.** Whisper runs with
  `vad_filter=True`; a silent/music-only clip can legitimately yield zero words.
  The pipeline must treat "transcribed, empty" as `text = ""` + no bubble, and
  reserve hard failure (under `--allow-placeholders`, a soft warning) for
  "transcription threw" (service down, clip missing).
- **Provider selection is currently hardcoded to Speechmatics** in `05.7`
  (dynamic `import("@sa/voice/adapters/asr-speechmatics")`). There is no runtime
  factory selecting Whisper vs Speechmatics today. A pluggable ASR factory
  (honoring the documented `USE_SPEECHMATICS` switch, with Whisper as the local
  default) is a **future** improvement; T5 mirrors the existing hardcoded pattern
  rather than expanding the blast radius.

## A.6 IR representation of a video character's speech

A video character speaks through the **speech path**, not the hold path.
`ResolvedHoldAudioSchema` is `{kind:"hold", durationMs}` only (`.strict()`) — it
carries no speaker, text, or clip, so it cannot represent "Rod's clip plays here."
Instead, Rod's spoken moments are `kind:"speech"` (or `voiceOnly`) exactly like
any character, distinguished solely by `audioSource: "video"`:
- `audioSource` rides on the resolved speech audio and is copied into the emitted
  `VoiceEvent` by `emitVoiceEvent`.
- `05.6 synth` skips events with `audioSource === "video"` (audio is recorded,
  not Rime-synthesized).
- `05.65 extract` + `05.7 align` produce the duration and `wordTimings`/`text`
  for those events from the clip.

This keeps the discriminator a single additive flag rather than a structural fork.

## A.10 Caching discipline (why this scales to A.9)

Every stage caches by sha256 of the artifact it consumes:
- `05.65` keys the extracted-audio cache on the **source MP4 bytes**.
- `05.7` keys the alignment cache on the **audio bytes** it transcribes.

Consequence: a 30-min episode recompiles only what changed, and per-event caching
(not whole-episode) means one bad clip never invalidates the rest. This is the
property that makes A.9 tractable later; preserve it.
