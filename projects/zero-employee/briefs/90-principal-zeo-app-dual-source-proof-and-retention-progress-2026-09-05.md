---
genre: brief
project: zero-employee
scope: "zeo-app:dual-source-asr-proof; bounded-audio; source-health; transcript-retention"
created: 2026-09-05
updated: 2026-09-05
status: HELD
authority: "Principal zap1 implementation record under the Operator's Principal-only pause and brief 87. It authorizes no merge, release, ambient capture, automatic memory admission, Notion write, or external effect."
correlation_id: corr_zeo_app_local_meeting_memory_20260905
governing_brief: 87-principal-zeo-app-local-meeting-memory-goal-and-capture-charter-2026-09-05.md
prior_record: 89-principal-zeo-app-long-form-local-transcription-and-recovery-progress-2026-09-05.md
org_ground: 7d4399f1e8edeea4c3abc9e9ffcaf03609bc6465
work_base: 528b90a6383404e2748a5ab18c12bc78333cc053
work_head: dfdcb7ba750c823ca92c7d0b20173155e5393c9e
work_pr: 62
supersedes: "none; append-only progress record after brief 89"
---

# Principal progress — dual-source proof, bounded audio and retention

**Created:** 2026-09-05 · **Last-updated:** 2026-09-05 · **Status:** `HELD`

## 0. Outcome

[Work PR #62](https://github.com/rodriveracom/zero-employee/pull/62) is remotely preserved at
exact head `dfdcb7ba750c823ca92c7d0b20173155e5393c9e`. All reported GitHub checks pass at that
head. The PR remains `REVIEW_REQUIRED` and therefore unmerged.

This increment closes three mechanism gaps left in brief 89:

1. the system-audio CoreMedia bridge now has behavioral test evidence rather than compilation
   evidence only;
2. live analyzer input is bounded and emits an explicit degraded state if transcription cannot
   keep up; and
3. local transcripts now have visible immediate deletion and an enforced 30-day default
   retention policy that excludes interrupted sessions.

## 1. Dual-source behavioral proof

The long-form smoke starts two independent production `LiveSpeechTranscriber` instances. It
feeds one from `AVAudioPCMBuffer`, matching the microphone path, and constructs real
`CMSampleBuffer` values for the second, matching the ScreenCaptureKit system-audio path. Both
concurrently transcribed the same seeded fixture:

```text
microphone: Remember the Windsor quotation from today's meeting?
system: Remember the Windsor quotation from today's meeting?
```

The test proves the two input shapes, conversion bridge, independent analyzers, finalization and
anchor output. It does not prove ScreenCaptureKit permission, capture from Zoom/Meet, mixed voices
or long-duration quality; those remain Operator and fixture checkpoints.

## 2. Backpressure and source truth

The analyzer input stream now retains at most 128 newest converted buffers. Conversion occurs
while the source callback buffer is valid instead of retaining callback-owned microphone memory
for later asynchronous conversion. If the analyzer falls behind far enough to drop buffered
input, ZEO records one explicit backpressure degradation instead of growing memory without bound
or silently pretending the transcript is complete.

The glass source controls now report current state rather than “heard once” state:

- `Receiving` while sound is current;
- `Quiet` after previously detected sound stops;
- `No microphone sound` after ten seconds with no microphone energy; and
- `No call audio yet` after ten seconds with no system-audio energy.

These states complement the continuously moving meters; they do not infer speaker identity.

## 3. Retention and deletion

On meeting-store initialization, ZEO deletes only completed session directories whose recorded
stop time is more than 30 days old. Interrupted or degraded sessions remain recoverable and are
not silently expired. Every removal target must be a direct UUID-named child of the canonical
ZEO meeting root.

The completed-artifact surface exposes `Delete`, followed by a destructive confirmation that
states the removal is immediate and irreversible. Behavioral tests prove both expiry and explicit
deletion remove the intended session directory. The start surface tells the user about the 30-day
policy before recording.

## 4. Exact-head verification

At `dfdcb7ba750c823ca92c7d0b20173155e5393c9e`:

- local `make verify-app` passed;
- local recording and dual live-stream transcription smokes passed;
- the pre-push gate passed 1,086 Python tests with one documented skip;
- remote `python`, `go`, `macos-unit1` and `zeo` checks passed;
- remote `zeo-deep-governance` was deliberately skipped by its own workflow condition; and
- the remote branch contains the exact head.

## 5. Remaining gate and next act

No seat may convert the synthetic dual-source proof into a live-meeting claim. The next act is:

1. exact-head independent review and Operator approval of PR 62;
2. a Developer ID signed and notarized playtest built with the prepared NeuTTS/llama.cpp reply
   pack;
3. Operator capture of a short Zoom call and a short Google Meet while inspecting both source
   meters, both transcripts, Stop/finalization and the local artifact; and
4. repair against those perceptual bytes before the 90-minute and repeated-fixture campaign.

Only after the local artifact passes that reliability campaign should the app-to-zeo-runtime
digest handoff begin. ZeoCore interpretation and Notion publication remain downstream and
authority-gated.

## 6. Workspace record

- Work branch: `principal/zap1/local-meeting-capture-m0-20260905`
- Worktree:
  `/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/zeo-app-local-meeting-capture-m0`
- Org branch: `principal/zap1/meeting-memory-brief-20260905`
- Org worktree:
  `/Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-zap1-meeting-memory-20260905`

Both worktrees are clean at this pause. No merge, release, Notion write or external effect is
claimed.
