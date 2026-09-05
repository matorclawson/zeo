---
brief: zeo-app-signed-voice-first-implementation-record
rev: 4
project: zero-employee
genre: brief
created: '2026-09-05'
updated: '2026-09-05'
status: HELD
prepared_by: 'Principal zero-employee acting directly while Master and Sparring workflows are paused'
requested_by: 'Operator finding 2026-09-05: microphone enabled but live attempt ended with I could not understand that recording'
provenance: 'rodriveracom/zero-employee PR #56 merged as 521fd31754b83a0a7f1aa619cfa0588bf6ff8d75; release zeo-app-v0.2.0-playtest.2; download-back digests below'
authority: 'Operator-directed corrective implementation and continuity record. It records machine evidence and preserves the Operator retest as the behavioral verdict. It grants no ambient capture or external-effect authority.'
correlation_id: corr_zeo_app_live_speech_repair_20260905
supersedes: ZEO-APP-SIGNED-VOICE-FIRST-IMPLEMENTATION-RECORD-REV-3-2026-09-05.md
---

# ZEO App signed voice-first implementation record, Rev 4

**Created:** 2026-09-05 · **Last-updated:** 2026-09-05 · **Status:** `HELD`

## 0. Operator finding

The first live test of playtest.1 passed signing and permission but failed the product
goal: after microphone use the only visible result was “I couldn't understand that
recording.” The phrase was emitted by one generic error branch for both microphone and
file input, so it concealed the failure origin and offered no useful diagnosis.

## 1. Falsification record

Initial hypothesis: the app either tapped Core Audio with the wrong buffer format or a
stale recognition callback overwrote the active attempt.

Direct evidence:

- `VoiceCapture` installed its input-node tap with `inputFormat(forBus:)`, while the
  tap receives the node's output buffers;
- every empty Speech error selected the recording-specific sentence, even when the
  request originated at the microphone;
- two copies sharing `org.zeroemployee.zeo` were running simultaneously: the notarized
  `/Applications` build and an older worktree build; and
- the Mac audio inventory at diagnosis time exposed `Mac mini Speakers` only and no
  default input device.

Falsifier: a connected default input sends non-silent buffers through the repaired
build, but Speech still returns an empty transcript. That observation means the format,
callback and duplicate-process repairs are insufficient and the emitted metadata must
drive the next diagnosis.

Blind spot: this host had no microphone input available to the Principal. Only the
Operator can exercise live capture with the device they used. No static or file-based
test substitutes for that hardware path.

## 2. Corrective implementation

PR #56 changes only four app-owned files and:

- installs the microphone tap with `input.outputFormat(forBus: 0)`, the format of the
  buffers actually delivered to the tap;
- asks whether `AVCaptureDevice.default(for: .audio)` exists instead of treating a
  discoverable but inactive Continuity device as the recording route;
- assigns every recognition task an epoch and ignores callbacks from cancelled or
  superseded tasks;
- marks both live and file requests as dictation and supplies only product vocabulary
  as recognition context;
- records input frame count and peak energy so silence, absent buffers and recognition
  failure are distinguishable;
- uses separate, actionable user sentences for microphone and imported-recording
  failures; and
- logs only error domain/code, origin, frame count and peak energy. Speech and
  transcripts are never logged.

The known duplicate development process was terminated by exact path and PID. Exactly
one `/Applications/ZEO.app` process remained. The prior notarized installation was
preserved in an ignored local backup before the signed test build replaced it.

## 3. Verification and integration

At approved PR head `1890fa61f0d8a207948f030d975a67e5c5836bac`:

- `make verify-app`: GREEN;
- `make verify`: GREEN;
- Python: 1,083 passed, one previously documented structural skip;
- all Go packages: GREEN;
- all hosted Python, Go, macOS and ZEO checks: GREEN; and
- approval was recorded against the exact integrated head after main was merged into
  the branch.

PR #56 merged to protected main as
`521fd31754b83a0a7f1aa619cfa0588bf6ff8d75`.

## 4. Replacement release

Release:
`https://github.com/rodriveracom/zero-employee/releases/tag/zeo-app-v0.2.0-playtest.2`

Both app and DMG were Developer ID signed, independently notarized, stapled and
Gatekeeper-accepted. A fresh GitHub download then passed:

```text
DMG SHA-256: 281cce1d495331b67188c66fc99f066cc47b51bda32c7af34278e1d4c4b8d78d
mounted binary SHA-256: 978cd4e03c9883f656a6e16c9770b5ecdba4499ab34b4da0c46d3b514ac5d403
codesign --verify --deep --strict: PASS
DMG Gatekeeper assessment: accepted, source Notarized Developer ID
mounted app Gatekeeper assessment: accepted, source Notarized Developer ID
```

## 5. Remaining verdict

The replacement is mechanically shipped but the chain remains `HELD`: the Operator
must connect or select a real input device, speak “Zeo, show me today's quote,” finish
capture, and report the exact resulting sentence. Success means a real transcript
drives the quote surface. Any failure is now classified precisely enough to falsify the
current repair and continue from evidence.

Neuphonic customer/public-distribution licensing remains separately unresolved. No
ambient listening, meeting capture, customer retrieval or external effect was added.
