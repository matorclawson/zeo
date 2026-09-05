---
genre: principal-implementation-record
project: zero-employee
scope: "zeo-app:meeting-capture; floating-recording-companion; always-on-top; liquid-glass; remote-evidence"
created: 2026-09-05
updated: 2026-09-05
status: IMPLEMENTED_PENDING_REVIEW
authority: "Operator-directed ZEO App recording-companion implementation during the Principal-only workflow pause. It authorizes exact-head review of work PR 67 only. It grants no merge, release, ambient-capture expansion, external effect, runtime or ZeoConnect mutation, or perceptual acceptance claim."
correlation_id: corr_zeo_app_recording_companion_20260905
org_ground: be38f9924a365d5c00a2ad2d994538621c66d5bf
work_base: ee58800e9d44961e06da17ffd5ca725c636231e4
implementation_head: 71e1cd0f2cc92cf4248d5fd98dd5d48aaedab836
implementation_pr: "rodriveracom/zero-employee#67"
evidence_commit: 59e55c0bcfb9437ad330944717a1b7f7c790056a
canonical_issue_comment: "rodriveracom/org-zeroemployeeorg#190 issuecomment-5553322620"
prior_records: [91, 96, 97]
supersedes: "none; additive implementation and evidence record"
---

# Principal implementation record — ZEO App floating recording companion

**Created:** 2026-09-05 · **Last-updated:** 2026-09-05 · **Status:** `IMPLEMENTED_PENDING_REVIEW`

## 0. Outcome

Work PR 67 adds the compact companion the Operator requested for a meeting that continues while
the main ZEO window is behind Zoom, Google Meet, or another application. The companion is a small,
draggable, always-on-top Liquid Glass presence with:

- elapsed recording time;
- independently visible microphone and meeting-audio energy;
- an action to return to ZEO; and
- an immediate stop-and-save action.

It follows the user across Spaces and into full-screen call contexts, remains visible while another
application is active or ZEO itself is hidden, remembers where the user dragged it, and brings the
main window forward when recording enters finalization or failure.

This implements the useful behavioral pattern observed in meeting-note products without copying
another product's visual identity. The form, material, palette, typography and source distinction
belong to the ZEO visual language established by VQ-2.

## 1. Ground and containment

The implementation started from protected work main
`ee58800e9d44961e06da17ffd5ca725c636231e4` in isolated worktree
`zero-employee-worktrees/zeo-app-recording-companion-20260905` on branch
`principal/zap1/zeo-app-recording-companion-20260905`.

Commit `71e1cd0f2cc92cf4248d5fd98dd5d48aaedab836` changes exactly seven paths:

```text
app/ZEOPlayground/CHANGELOG.md
app/ZEOPlayground/Experience/Summoned.swift
app/ZEOPlayground/Meeting/RecordingCompanion.swift
app/ZEOPlayground/ZEOPlaygroundApp.swift
app/ZEOPlayground/test-playground.sh
app/ZEOPlaygroundTests/RecordingCompanionTests.swift
app/ZEOPlaygroundTests/VisualEvidenceRenderer.swift
```

No microphone engine, ScreenCaptureKit stream, recognizer, transcript store, retention rule,
NeuTTS path, llama.cpp path, runtime protocol, ZeoCore path, ZeoConnect path, credential, entitlement
or external-effect boundary changed.

## 2. Level-4 behavior trace

The companion does not create a parallel meeting session.

```text
RecordingCompanionContent microphone bars
→ RecordingCompanionView.microphoneLevel
→ MeetingCapture.microphoneLevel
→ RMS measured from AVAudioEngine input buffers

RecordingCompanionContent meeting bars
→ RecordingCompanionView.systemLevel
→ MeetingCapture.systemLevel
→ RMS measured from ScreenCaptureKit audio sample buffers

Stop control
→ RecordingCompanionView onStop
→ MeetingCapture.stop
→ existing finalization, journal seal and local transcript result
```

`SummonedShell` binds the controller to the exact `MeetingCapture` object also supplied to
`MeetingView`. The controller observes `capture.$state`; it orders the panel forward only for the
real `.recording` state and removes it when that state ends. No timer, click-only boolean, synthetic
waveform, second recorder or duplicated stop implementation stands in for the capture state.

## 3. Window behavior

The companion is an AppKit `NSPanel`, because a separate SwiftUI content window would not provide
the required non-activating, utility-level behavior. Its configured properties are:

- `level = .floating`;
- borderless and non-activating;
- `hidesOnDeactivate = false` and `canHide = false`;
- draggable by the window background;
- eligible for all Spaces and as a full-screen auxiliary window;
- transparent and non-opaque behind its SwiftUI glass surface; and
- frame autosaving under one stable name.

The main SwiftUI `WindowGroup` now has stable scene identity `main`. If its window is merely behind
another app or minimized, the companion restores it directly. If the main window was closed, the
captured `openWindow` action recreates that scene before activation. Stopping from the companion
therefore does not strand the user after the companion disappears.

## 4. Visual treatment

The 390×76 point capsule uses the existing ZEO material allocation: glass for transient presence
and controls, never for transcript or consequential prose. It carries:

- a small oxblood recording bead and the Zeo wordmark;
- tabular elapsed time;
- five real-energy bars for the microphone in oxblood;
- five real-energy bars for meeting audio in Deep Harbor;
- a quiet return control; and
- a large oxblood stop target with an unambiguous square stop glyph.

The two channels remain visually distinct without becoming a dashboard. Their bars interpolate
only when the measured input values change. Reduce Motion removes that interpolation. The whole
non-control surface is the drag target.

## 5. Mechanical verification

At exact implementation head:

- `make verify-app` passed, including 18 command cases, MeetingStore tests, the new executable
  AppKit panel test, the voice/architecture guards, Swift 6.3.3 compilation and strict bundle
  signature verification;
- the AppKit test instantiated the real panel factory and verified floating level, borderless and
  non-activating masks, Space/full-screen behavior, background dragging, visibility while inactive
  or hidden, transparency and SwiftUI hosting;
- `make verify` passed with 1,092 Python tests, one existing documented structural skip, Python
  distribution coexistence and every Go package green;
- `make app-live-speech-test app-recording-transcriber-test` passed for controlled microphone,
  system-audio and selected-recording paths; and
- `git diff --check` passed.

The first attempt to capture `make verify-app` output with `tee` named a log inside a build
directory that did not yet exist. The actual gate completed green, but that missing log was not
counted as evidence. The directory was created and the whole gate rerun; the second run and its log
completed at exit zero.

## 6. Remote visual evidence

The evidence is published on canonical issue 190:

<https://github.com/rodriveracom/org-zeroemployeeorg/issues/190#issuecomment-5553322620>

Two remotely preserved publication derivatives live under
`projects/zero-employee/evidence/zeo-app-recording-companion-20260905/` at org commit
`59e55c0bcfb9437ad330944717a1b7f7c790056a`:

| Artifact | SHA-256 |
|---|---|
| `recording-companion-context.png` | `fce1e40468e99352f0d39cf0ec392b18e2f9e93bbcbaf239db44cf2af877e778` |
| `recording-companion-detail.png` | `84be5414ad555851e04933f955fdaf80c870d01273e4bb72a9445b3ff8b4de3e` |

The off-screen renderer supplies fixed representative values so composition can be inspected
without starting an undisclosed recording. The shipped view does not use those fixtures; it reads
the live `MeetingCapture` values traced in section 2.

## 7. Honest limit and Operator checkpoint

Off-screen SwiftUI evidence uses the fallback material and does not prove native macOS 26 Liquid
Glass. Source and automated checks also cannot prove that a human can comfortably drag and operate
the panel over a real Zoom or Meet call.

After review and integration, the signed build must be tested by the Operator for:

1. Does the companion remain above Zoom and Meet, including their full-screen modes?
2. Can it be dragged anywhere without accidentally activating a control?
3. Do both signal clusters visibly follow real microphone and call audio?
4. Is stopping immediate, obvious and confidence-inspiring?
5. Does return reopen ZEO even after its main window was closed?
6. Does stopping return to finalization without losing locally acknowledged words?
7. Does the native glass feel compact, aesthetic and delightful rather than like a utility HUD?

The implementation must not claim perceptual acceptance until that listen-and-render checkpoint is
closed by the Operator.

## 8. Returning Master and Sparring

A returning Master should review the then-current PR 67 head, preserve the single-capture-object
invariant, and package only after integration. A returning Sparring should attack the state
transition from recording to finalizing, full-screen/Space visibility, real dual-source signal
flow, stop-path identity and closed-main-window recovery. Neither seat should infer those behaviors
from the screenshot alone.
