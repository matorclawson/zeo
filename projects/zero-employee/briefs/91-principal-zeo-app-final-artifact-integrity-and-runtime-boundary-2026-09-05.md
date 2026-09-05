---
genre: brief
project: zero-employee
scope: "zeo-app:final-artifact-integrity; digest-verification; runtime-boundary"
created: 2026-09-05
updated: 2026-09-05
status: HELD
authority: "Principal zap1 implementation record under the Operator's Principal-only pause and brief 87. It authorizes no merge, release, runtime admission, ZeoCore interpretation, Notion write, ambient capture, or external effect."
correlation_id: corr_zeo_app_local_meeting_memory_20260905
governing_brief: 87-principal-zeo-app-local-meeting-memory-goal-and-capture-charter-2026-09-05.md
prior_record: 90-principal-zeo-app-dual-source-proof-and-retention-progress-2026-09-05.md
org_ground: ac1936f87f3cadb87d8eb610628522b015f5e755
work_base: dfdcb7ba750c823ca92c7d0b20173155e5393c9e
work_head: fda1d179ca741513ec26cf46ffd3e530f1d16b22
work_pr: 62
supersedes: "none; append-only progress record after brief 90"
---

# Principal progress — finalized artifact integrity and runtime boundary

**Created:** 2026-09-05 · **Last-updated:** 2026-09-05 · **Status:** `HELD`

## 0. Outcome

[Work PR #62](https://github.com/rodriveracom/zero-employee/pull/62) is remotely preserved at
exact head `fda1d179ca741513ec26cf46ffd3e530f1d16b22`. The app now produces a locally
verifiable finalized-meeting artifact, rather than asking a downstream consumer to trust that a
directory containing plausible files is complete or untampered.

The PR remains `REVIEW_REQUIRED` and unmerged. The app head is frozen for exact-head review.
This record does not claim live Zoom or Google Meet success, runtime admission, ZeoCore
interpretation, or Notion publication.

## 1. Finalization contract

On a completed session, `MeetingStore` writes `integrity.json` using schema
`zeo.local-meeting-integrity/v1`. The manifest binds:

- the meeting identifier;
- the canonical finalization timestamp;
- the expected `meeting.json` and `transcript.md` filenames; and
- a SHA-256 digest for each finalized artifact.

The finalized files are permissioned `0600`; session directories remain `0700`. A public
`verifyFinalizedSession(at:)` path reopens the files and fails closed unless the target is a
direct session child, the identifier and schema agree, the record is complete, the canonical
timestamp bytes agree, and both digests reproduce. A behavioral test mutates the transcript
after finalization and proves verification refuses the changed artifact.

This establishes the minimum app-owned boundary for a later digest-bound handoff. It does not
grant a runtime permission to ingest the artifact.

## 2. Real-clock defect caught before review

The first implementation compared a decoded ISO-8601 `Date` from the manifest with the
in-memory completion time. Because the encoder emits millisecond precision while a live `Date`
can contain finer precision, a valid real meeting could fail its own verification even though
fixture timestamps passed.

The repair compares the canonical encoded timestamp bytes across `meeting.json` and
`integrity.json`, while retaining independent decoded structural and digest checks. A new test
uses a real current clock with subsecond precision and proves a newly finalized session verifies.
The defect and repair are recorded because fixture-green integrity code was not sufficient
evidence for a live-clock path.

## 3. Exact-head verification

At `fda1d179ca741513ec26cf46ffd3e530f1d16b22`:

- local `make verify-app app-live-speech-test app-recording-transcriber-test` passed;
- the full Swift 6.3.3 app compiled with warnings treated as errors;
- `codesign --verify --deep --strict` passed on the local ad-hoc build;
- the dual-source smoke passed for independent microphone and system-audio analyzers;
- the imported-recording smoke passed;
- `git diff --check` passed;
- the pre-push gate passed 1,086 Python tests with one documented skip; and
- remote `python`, `macos-unit1` and `zeo` checks passed; remote `go` remained in progress when
  this record was authored, and `zeo-deep-governance` was deliberately skipped by condition.

A pending check is not represented as green. The work PR remains held even if that job later
passes, because exact-head review is separately required.

## 4. Existing runtime ownership, not a rival contract

The org already contains
`projects/zero-employee/sow/meeting-to-department-dogfood/meeting-to-department-dogfood-SOW-01-build-the-meeting-to-department.md`.
That SOW owns the broader digest-bound meeting-artifact admission, ZeoCore interpretation and
operator-authorized Notion projection. It is `HELD` on MEET-G0.

This app increment deliberately stops at a verified local artifact. It does not invent a second
runtime adapter or silently reinterpret the existing provider-session transcript prohibition.
The Operator's current authorization covers visible, explicitly started microphone and system
audio capture; it does not authorize hidden, ambient, calendar-inferred or private-tail capture.

The next cross-product act is to resolve MEET-G0 under the existing SOW, then consume the
verified manifest and its named files without weakening the app's digest boundary. ZeoCore's
current Notion API can create and append content, but no meeting-specific, idempotent projection
capability is claimed to exist yet.

## 5. Immediate critical path

1. Obtain exact-head independent approval for work PR 62 without moving
   `fda1d179ca741513ec26cf46ffd3e530f1d16b22`.
2. Produce a Developer ID signed, notarized and stapled playtest from that approved head,
   including the already prepared local NeuTTS/llama.cpp reply pack.
3. Have the Operator record one short Zoom call and one short Google Meet, inspect both meters
   and transcripts, stop/finalize, and verify the stored local artifact.
4. Repair from those perceptual bytes before undertaking the 90-minute and repeated-fixture
   reliability campaign.
5. Resolve MEET-G0 and execute the existing meeting-to-department SOW for runtime, ZeoCore and
   optional explicit Notion publication.

## 6. Workspace record

- Work branch: `principal/zap1/local-meeting-capture-m0-20260905`
- Worktree:
  `/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/zeo-app-local-meeting-capture-m0`
- Org branch: `principal/zap1/meeting-memory-brief-20260905`
- Org worktree:
  `/Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-zap1-meeting-memory-20260905`

No shared dirty checkout was used. No merge, release, runtime admission, Notion write or
external effect is claimed.
