---
sow: T-5
n: unknown - pre-schema prose
schema_rev: 16
project: ducktyper
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
created: 2026-07-09
updated: 2026-07-09
sow_repo: sovereignagents/org
work_repo: unknown - pre-schema prose
requested_by: unknown - pre-schema prose
migrated_by: gemma4:latest · 2026-08-02 · sow-lint 0.26.0
---
<!-- MOVED-FROM: sovereignagents-platform/docs/sow/T5-COMPLETE.md
     last-code-commit: e7c02fbf60203e34d7f32bc8e8335e3f6c7fc560
     moved-by: DOCS-SORT (SOW-02-Rev2, uid DS-02-MOVEPREP-Rev2), 2026-07-09 -->
**Created:** 2026-05-31 · **Last-updated:** 2026-05-31 · **Status:** MOVED-FROM-CODE  (§13)

# T5 `phase-e1-video-overlay` — Completion Record

This marks the close of T5. It records what shipped, traces the video-overlay
data flow end-to-end through the cuts that built it, and names the single
remaining hand-off. Authoritative acceptance is in
`SOW-Rev20-AmendmentB-t5-acceptance.md`; the audio-pipeline architecture is in
`SOW-Rev20-AmendmentA-audio-pipeline.md`. This file is the index over both.

## What T5 delivered

A **video-human** character (Rod — a recorded human host) composited as a
sticker-cutout overlay into the illustrated comic world, speaking with audio
extracted from his clip and captioned from a transcription, interacting with the
drawn characters (Prof Rod the teacher, Mator the student, Quackster the foil).

## End-to-end data flow (and the cut that built each link)

1. **Authoring.** A moment names `rod` as a speaker; optionally a `videoShape`
   per moment. — `videoshape`
2. **Character definition.** `content/definitions/characters/rod/` declares
   `species: video-human`, `role: narrator` (host). — `rod-character` (+`rev2`,
   which corrected Rod from "teacher" to the human host; Prof Rod is the teacher)
3. **Load.** `loadAllCharacters()` yields rod's species. — `species`
4. **Resolve (stage 04).** `species` is stamped on the resolved character, and
   `audioSource:"video"` is **inferred from the speaker's species** onto the
   resolved speech/voiceOnly audio. — `species`, `resolve-videosource`
5. **Emit (stage 05).** The entrance carries species; `emitVoiceEvent` copies
   `audioSource:"video"` onto the VoiceEvent. The BubbleEvent text is frozen
   (empty for video, filled later). — `species`, `voice-schema`,
   `audiosource-thread`
6. **Extract (stage 05.65).** ffmpeg pulls the MP4's audio to a sha-keyed mono
   16k WAV in `.narrative-cache/video-audio/`. — `extract-stage` (+ shared
   sec→ms `timing-util`)
7. **Synth (stage 05.6).** Skips `audioSource:"video"` events; synthesizes the
   drawn characters. — `extract-stage`, `synth-complexity`
8. **Transcribe + align (stage 05.7).** Transcribes the WAV (free), joins word
   timings into `event.text`, force-aligns the synthesized lines. — `transcribe`,
   `timing-util`
9. **Bubble/caption.** `BubbleDispatcher` shows `event.text || voiceEvent.text`,
   bridging the emit-time-empty bubble to the materialize-time transcript. —
   `bubble-fallback`
10. **Render.** `VideoOverlay` (shapes via StickerWrapper) + `SafeVideo`;
    `VideoOverlayDispatcher` renders video-humans, mutes when not the active
    speaker; `CharacterDispatcher` excludes video-humans so each renders once. —
    `foundation`, `primitive` (+`primitive-fix`, `stickerwrapper-export`),
    `dispatcher`
11. **Media + strictness.** `make link-media` scaffolds `recordings/rod/`;
    `allowPlaceholders` makes a missing clip a hard error (CI) or warn+continue
    (dev). — `link-media`, `allow-placeholders`
12. **Test.** A runnable fixture episode + operator runbook drive all of the
    above end-to-end. — `fixture`

Architecture decisions and the three justified divergences from the original SOW
(audioSource-flag vs new kind; sha-cache vs recording-id+mtime; WAV +
deferrable-failure vs FLAC + `.placeholder`) are recorded in Amendments A and B.

## The one remaining hand-off

**`--allow-placeholders` CLI surface.** The *behavior* ships (the
`allowPlaceholders` MaterializeOption gates 05.65/05.7). The CLI *flag* does not,
because `cli.ts` calls `compile()`, and `compile()` does not run materialization —
so the flag has no landing spot in that entry point. It belongs at the caller of
`runMaterializationStages` (not present in the sources this work was built from):
one boolean-arg parse → `options.allowPlaceholders = true`; default (absent) =
false = strict. See Amendment B §B.3.

This is the only item between T5-as-shipped and the full original deliverable
list, and it is an environmental/wiring hand-off, not a missing capability.

## Other tracked follow-ups (out of T5 by design)

- `videoShape` species cross-check in compiler cross-validate (not in
  content-collections — species isn't loaded there). Amendment B §B.2 #8.
- `.placeholder` marker for missing clips, if useful. Amendment B §B.1.3.
- Amendment A deferred seams: 05.66 audio-postprocess, 05.9 transcript artifact,
  re-mux, long-form.

## Verify

`make verify-full` green; `.sa-applied-tarballs.log` contains the T5 cuts. Run
the fixture per `docs/runbooks/video-overlay-fixture.md` for a live end-to-end
check with a real Rod recording.
