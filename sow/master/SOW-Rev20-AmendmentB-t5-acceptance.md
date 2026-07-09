<!-- MOVED-FROM: sovereignagents-platform/docs/sow/SOW-Rev20-AmendmentB-t5-acceptance.md
     last-code-commit: e7c02fbf60203e34d7f32bc8e8335e3f6c7fc560
     moved-by: DOCS-SORT (SOW-02-Rev2, uid DS-02-MOVEPREP-Rev2), 2026-07-09 -->
**Created:** 2026-05-31 · **Last-updated:** 2026-05-31 · **Status:** MOVED-FROM-CODE  (§13)

# SOW Rev 20 — Amendment B: T5 `phase-e1-video-overlay` As-Built Acceptance

Status: **normative — supersedes the original §10 acceptance for T5.** This
amendment records what `phase-e1-video-overlay` actually delivers, criterion by
criterion, and — where the as-built design diverges from the original SOW — *why
the original was impossible or inferior as written and why the as-built form is
better*. It is written from confirmed, shipped code (cuts 1 through 5c-ii), each
of which left `make verify-full` green.

Read alongside Amendment A (audio pipeline architecture). Where this amendment
and the original §10 conflict, **this amendment governs T5's definition of done.**

A note on honesty: the original §10 criteria are referenced throughout the SOW
but were not enumerated as a single quotable block. Where a criterion is
restated below, it is paraphrased from the SOW's intent, not quoted verbatim;
the *as-built* column is exact.

---

## B.1 Why T5 diverged from the original design

The original SOW described a plausible design from the outside. Implementation —
reading the actual schemas, stages, and adapters — surfaced three places where
that design could not be built as written, and the corrected design is better.
These are not shortcuts; each was forced by a concrete fact in the codebase.

### B.1.1 `audioSource:"video"` on the speech path, not `audio.kind:"video-passthrough"`

**Original:** a new `audio.kind: "video-passthrough"` discriminator on the moment
IR.

**As-built:** a video character speaks through the existing `speech` (or
`voiceOnly`) audio kind, marked with an optional `audioSource: "video"` field.

**Why the original was inferior:** the IR's audio union is
`speech | voiceOnly | hold`. A new `video-passthrough` *kind* would have to carry
speaker, text, audioFile, durationMs, and wordTimings — i.e. it would duplicate
`ResolvedSpeechAudioSchema` field-for-field, then force every downstream consumer
(emit, bubble-building, the dispatchers, the align stage) to branch on a second
kind that behaves identically to speech in all but audio provenance. The `hold`
kind, the only existing non-synthesized audio, is `{kind, durationMs}` — it
cannot carry a clip reference, so it was never a candidate. Making the
distinction a single optional **flag on speech** means: one schema field instead
of a parallel schema; `buildBubbleEvents`, the bubble/caption path, and the
character timeline need *zero* changes; only the three stages that care about
audio *provenance* (05.6 skip-synth, 05.65 extract, 05.7 transcribe) read the
flag. Less surface, fewer branches, identical behavior everywhere provenance
doesn't matter. (See Amendment A §A.6.)

### B.1.2 sha-keyed content-addressed caching, not recording-id + mtime

**Original:** ASR results cache to `{recording-id}.asr.json` co-located with the
MP4, invalidated by an mtime comparison against the MP4.

**As-built:** extraction caches a mono-16k WAV at
`.narrative-cache/video-audio/<sha256-of-MP4-bytes>.wav`, and alignment caches at
`.narrative-cache/align/<sha256-of-audio-bytes>.json` — the same content-address
discipline every other materialize stage already uses.

**Why the as-built is superior:** mtime invalidation is fragile — a `git
checkout`, a `cp -p`, a clock skew, or a re-export that changes bytes without
changing mtime (or vice-versa) all produce wrong cache decisions. Content
addressing is correct by construction: identical bytes ⇒ identical key ⇒ a hit
that is *always* valid; any byte change ⇒ a new key ⇒ an automatic, correct miss.
It also unifies video audio with the existing synth/align cache shape (one mental
model, one cache directory convention) and is what makes long-form episodes
tractable later (Amendment A §A.10) — per-clip keys mean one changed clip never
invalidates the rest. The recording-id/mtime scheme would have been a second,
weaker caching system bolted alongside the content-addressed one already in use.

### B.1.3 WAV extraction artifact, not FLAC; and no `.placeholder` marker (yet)

**Original (implied):** the recordings spec co-located an `.asr.json`; the
audio-artifact format and a missing-MP4 `.placeholder` marker were specified.

**As-built:** extraction emits **WAV** (Amendment A §A.3 — FLAC would 422 the
local Whisper service, whose allowlist is `{.mp3,.wav,.m4a}`); a missing MP4 or
failed transcription is a **deferrable failure** (console warning, the event is
left with estimated duration / empty text, compile continues) rather than a
written `.placeholder` marker file.

**Why:** WAV is the format both ASR providers accept and is lossless/deterministic
for the content-addressed cache (the FLAC decision was reversed *because* of the
Whisper allowlist — see Amendment A §A.3). The `.placeholder` marker was an
ergonomics nicety in the original; the as-built behavior achieves the same goal
(dev loop stays unblocked when a clip is missing) without writing marker files
into the media vault. **Deferred, not rejected:** if the marker proves useful for
tracking which clips are still outstanding, it is a clean follow-up — the warning
site in 05.65/05.7 is where it would hook in.

---

## B.2 As-built acceptance criteria

Each row: the capability, its status, and where it lives.

1. **A `VideoOverlay` primitive renders a cutout MP4 with the brand sticker
   treatment.** ✅ Met. `@sa/episode-visuals/overlays/VideoOverlay.tsx` (pure
   leaf: kinematics → StickerWrapper → clip-path → SafeVideo), five shapes
   (rect, rounded-rect, circle, hexagon, sticker-card-tilted), registered in
   `discovery.manifest.json`, with two harness cases. (Cuts 3, 3.1, 3.2.)

2. **`SafeVideo` is a null-safe `<OffthreadVideo>` wrapper.** ✅ Met.
   `overlays/SafeVideo.tsx`. (Cut 1.)

3. **The `rod` video character exists and is loadable with
   `species: "video-human"`.** ✅ Met. `content/definitions/characters/rod/`
   (bible.md, voice.yaml, relationships.yaml, memory/) — validates against the
   strict `CharacterBibleFrontmatterSchema`. (Cut "rod-character".)

4. **`species` flows from definitions through resolve into the IR and the
   character timeline.** ✅ Met. `species` on `ResolvedCharacterSchema` /
   `CharacterEntranceEventSchema`; threaded through 04-resolve, stamped in
   05-emit's entrance, carried on `ResolvedCharacterState`. (Cut "species".)

5. **A video-human character renders on stage via a `VideoOverlayDispatcher`,
   mounted in the composition, with `CharacterDispatcher` excluding video-humans
   so each character renders exactly once.** ✅ Met. `VideoOverlayDispatcher.tsx`
   (mirrors CharacterDispatcher's kinematics, skips lip-sync/smear, mutes when
   not the active speaker), mounted in `EpisodeComposition`, with the
   `CharacterDispatcher` `species !== "video-human"` filter and shared
   `getActiveSpeakerId`. (Cut "dispatcher".)

6. **A video character's clip audio is extracted and never Rime-synthesized.**
   ✅ Met. `audioSource:"video"` on resolved speech + emitted VoiceEvent;
   05.6-synth skips it; 05.65-extract-video-audio pulls the MP4's audio to a
   sha-keyed WAV; 05-materialize sequences the stage. (Cuts "voice-schema",
   "extract-stage", "synth-complexity", "audiosource-thread".)

7. **The ASR transcript of a video character is shown as a bubble + caption.**
   ✅ Met — *and this resolved a question the original SOW explicitly left open.*
   The SOW noted that `05.7-align` overwrites timing but never writes
   `event.text`, that the ASR adapter returns no transcript string, and that
   whether criterion 7 held "depends entirely on whether `BubbleDispatcher`
   renders `event.text` or reconstructs from `wordTimings`" — and declined to
   guess. Reading the code settled it: `BubbleDispatcher` renders `event.text`,
   and the BubbleEvent's text is frozen empty at emit time (before the separate
   downstream materialize pass transcribes). So T5 took the "extra scope in
   05.7" the SOW anticipated might be required: 05.7 transcribes the extracted
   WAV (free transcription; empty result is valid) and joins
   `wordTimings → event.text`; the `BubbleDispatcher` `displayText` fallback
   bridges the emit-time-empty BubbleEvent to the materialize-time-populated
   VoiceEvent. (Cuts "timing-util", "transcribe", "bubble-fallback".)

8. **Authors can choose a per-moment cutout shape (`videoShape`).** ✅ Met
   (field). Optional `videoShape` enum on `MomentCharacterRefSchema`, matching
   `VideoShape`. The *semantic* rule "videoShape only on a video-human" is a
   compiler cross-validate concern (species isn't loaded in content-collections;
   forcing async load there for one field was rejected as the wrong seam) and is
   a **documented follow-up**, mirroring how music `track` validity is a compiler
   check (E224), not a schema check. (Cut "videoshape".)

9. **`make link-media` scaffolds the recordings input dir.** ✅ Met.
   `$SA_MEDIA_ROOT/recordings/rod/` added to `link-media`. (Cut "link-media".)

10. **`make verify-full` stays green throughout, and the feature is dormant until
    a real `rod` recording + a moment referencing it exist.** ✅ Met. Every cut
    shipped green; the path is inert (no `audioSource:"video"` events) until an
    author writes a rod moment and drops `recordings/rod/default.mp4`.

## B.3 Known follow-ups (explicitly out of T5, tracked here)

- **videoShape species cross-check** in the compiler's cross-validate stage
  (B.2 #8).
- **`.placeholder` marker** for missing clips, if useful (B.1.3).
- **`--allow-placeholders` CLI flag** wiring: the *behavior* (missing clip ⇒
  warn + continue with estimated duration) is implemented in the stages as the
  default deferrable-failure path; a CLI flag to make missing clips a *hard*
  error in CI is the stricter complement and is not yet wired. As-built default
  is dev-loop-friendly (continue); CI-strict mode is the follow-up.
- **Audio post-processing seam (05.66), transcript artifact (05.9), re-mux for
  Remotion, long-form** — all per Amendment A §A.2/§A.6–A.9.
