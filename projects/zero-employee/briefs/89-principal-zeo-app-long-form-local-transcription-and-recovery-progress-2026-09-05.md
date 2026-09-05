---
genre: brief
project: zero-employee
scope: "zeo-app:live-long-form-asr; recording-import; interruption-recovery; evidence:exact-head"
created: 2026-09-05
updated: 2026-09-05
status: HELD
authority: "Principal zap1 implementation record under the Operator's Principal-only pause and brief 87. It authorizes no merge, release, ambient capture, automatic memory admission, Notion write, or external effect."
correlation_id: corr_zeo_app_local_meeting_memory_20260905
governing_brief: 87-principal-zeo-app-local-meeting-memory-goal-and-capture-charter-2026-09-05.md
prior_record: 88-principal-zeo-app-local-meeting-capture-m0-progress-2026-09-05.md
org_ground: 03d9c067eedbb27ad13acfd3693de590b14cf75e
work_base: 3db3e9d47e4762e5a94a3c3f2796cc6b2c757dc0
work_head: 528b90a6383404e2748a5ab18c12bc78333cc053
work_pr: 62
supersedes: "none; append-only progress record after brief 88"
---

# Principal progress — long-form local transcription and interruption recovery

**Created:** 2026-09-05 · **Last-updated:** 2026-09-05 · **Status:** `HELD`

## 0. Outcome

[Work PR #62](https://github.com/rodriveracom/zero-employee/pull/62) now reaches exact
remote head `528b90a6383404e2748a5ab18c12bc78333cc053`. This increment replaces the macOS 26
meeting path's two unproved short-utterance recognition tasks with independent instances of
Apple's long-form, on-device `SpeechAnalyzer` and `SpeechTranscriber`. It also adds local
recording import and relaunch recovery from the durable journal.

This is meaningful progress toward the first boundary in brief 87. It is not yet a claim that
ZEO reliably replaces Notion AI Meeting Notes: real Zoom and Google Meet capture, long-duration
quality, retention/deletion, runtime handoff and Notion publication remain unproved or absent.

## 1. Grounded implementation

### 1.1 Live local transcription

On macOS 26 and newer, each meeting source owns one `LiveSpeechTranscriber` using
`timeIndexedProgressiveTranscription`:

- microphone buffers flow from `AVAudioEngine.inputNode` into one analyzer;
- system-audio `CMSampleBuffer` values flow from ScreenCaptureKit into a separate analyzer;
- each source is converted into the analyzer's declared best available audio format;
- partial text is visible while stable final text accumulates independently per source;
- analyzer timing is preserved in journal events;
- Stop first closes both audio sources, then finalizes and awaits both analyzers, and only then
  seals the local artifact; and
- macOS versions below 26 retain the existing on-device `SFSpeechRecognizer` fallback.

The implementation continues to receive no screen frames and excludes the current process's
audio. It does not add network access or raw-audio persistence.

Apple describes the new on-device speech model as designed for long-form and distant audio,
including meetings and conversations. That platform claim motivated the selection; it is not
accepted as product evidence. The exact implementation remains bound to the local and Operator
tests below: <https://developer.apple.com/videos/play/wwdc2025/277/>.

### 1.2 Selected recording transcription

The meeting surface now offers “Transcribe a recording…” after the same participant-notice
acknowledgement. The native file picker grants scoped access to the selected original. ZEO opens
it in place, transcribes locally and never copies or uploads it.

On macOS 26 the file path uses `SpeechAnalyzer.analyzeSequence(from:)`; older systems use an
on-device `SFSpeechURLRecognitionRequest`. A synthetic AIFF spoken by the OS was transcribed as:

> Remember the Windsor quotation from today's meeting.

The anchor assertion passed. This proves the local test fixture, not arbitrary user recordings.

### 1.3 Interruption recovery

At initialization, the meeting store enumerates non-complete local sessions, parses the
append-only `events.jsonl`, reconstructs the newest durable source text and offers an explicit
recovery surface. “Recover transcript” appends the stop event, atomically materializes the
Markdown and JSON artifacts, verifies the Markdown digest by reading it back and then marks the
session complete. “Keep for later” makes no destructive change.

A behavioral test opens an independent second store against a simulated interrupted session,
recovers the newest acknowledged progressive text, verifies it in `transcript.md`, and confirms
the recovered session no longer appears as incomplete.

## 2. Defects found and corrected before filing

Two defects were found by tracing state rather than accepting green compilation:

1. Long-form results are finalized as chunks. Persisting the whole accumulated UI text for every
   final result would have repeated earlier paragraphs in the Markdown artifact. Final events now
   persist each stable chunk once; partial events preserve the full visible recovery snapshot.
2. The original startup sequence incremented its recognition epoch after installing callbacks.
   That made every callback stale as soon as recording began: meters could move while transcripts
   stayed blank. The invalidation was removed, and the architecture check now refuses any epoch
   increment between long-form setup and the recording state.

The second defect existed in the prior dual-short-form path as well. Brief 88's statement that
recognition was wired was therefore too strong: source buffers were appended, but the UI callback
guard rejected their results after startup. This record narrows that earlier claim explicitly.

## 3. Verification at exact work head

The following passed locally at `528b90a6383404e2748a5ab18c12bc78333cc053` after preserving
the independently authored CI-version commit `64df46142c9fe825e57a0fac7f693f85a75fd58d` beneath it:

- `make verify-app`;
- `make app-recording-transcriber-test`;
- `make app-live-speech-test`, streaming 2,048-frame PCM buffers through the production long-form
  conversion/analyzer channel and asserting the spoken Windsor anchor;
- `make verify`: 1,086 Python tests passed, one documented structural skip, and all Go packages
  passed;
- Swift 6.3.3 full-app compilation with warnings as errors;
- application `codesign --verify --deep --strict`; and
- `git diff --check`.

The remote branch contains the exact head. PR 62 is `OPEN`, `REVIEW_REQUIRED` and `BLOCKED` at
filing time. Its earlier approval correctly does not travel to this new head. GitHub did not yet
report a new status-check rollup; local evidence cannot substitute for the required independent
review or restored remote gates.

## 4. What remains unproved or absent

1. The Operator has not run this exact head in a live Zoom or Google Meet and confirmed that both
   source meters and transcripts advance independently.
2. The `CMSampleBuffer` system-audio conversion compiles but has not been exercised by the
   synthetic PCM test; it requires real ScreenCaptureKit audio ground.
3. The 90-minute duration, ten repeated 30-minute fixtures, overlap, accents, German, WER,
   thermal, memory and backpressure bars in brief 87 remain open.
4. Capture-source disappearance is reported, but disk-full and zero-energy timeout recovery are
   not yet complete.
5. Immediate transcript deletion and the 30-day default retention contract are absent.
6. The restored local transcript is not yet searchable or editable.
7. No transcript reference/digest crosses into zeo-runtime, and no ZeoCore processing is wired.
8. No Notion destination preview, credential repair or user-authorized write exists.
9. NeuTTS and llama.cpp remain ZEO's local reply substrate and are not part of ASR. This branch's
   ordinary app build did not contain the gated NeuTTS weights; a signed playtest must be built
   from an explicitly prepared voice pack later.

## 5. Exact next sequence

1. Obtain independent exact-head review of PR 62 and restore/observe its remote gates.
2. Build and notarize that approved head with the prepared local voice pack and Developer ID.
3. Operator performs one short Zoom and one Google Meet capture, verifying continuous recording
   visibility, separate source energy, separate live text, Stop behavior and the saved artifact.
4. Repair defects discovered from that ground before adding product surface.
5. Add bounded queues/backpressure, source-silence diagnostics, disk-full behavior, 90-minute and
   repeated-fixture measurement.
6. Add immediate deletion and 30-day retention, then complete the first M0/M1 evidence table.
7. Only after a finalized local artifact is reliable, define the digest-bound zeo-runtime handoff;
   then ZeoCore derivation and explicit Notion preview/publication.

## 6. Workspace record

- Work branch: `principal/zap1/local-meeting-capture-m0-20260905`
- Worktree:
  `/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/zeo-app-local-meeting-capture-m0`
- Org branch: `principal/zap1/meeting-memory-brief-20260905`
- Org worktree:
  `/Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-zap1-meeting-memory-20260905`

No foreign worktree, untracked path or shared checkout was modified. The implementation remains
held at PR review; no merge or release is claimed.
