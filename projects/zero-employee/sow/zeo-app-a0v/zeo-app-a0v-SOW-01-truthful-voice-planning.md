---
sow: zeo-app-a0v
n: 1
schema_rev: 17
project: zero-employee
status: DRAFT
lifecycle: DECISION-RECORD
created: '2026-09-02'
updated: '2026-09-02'
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: "Principal (zeo-app) zap1 operative-charter declaration at 190#5512886607, binding SOW-02 at remote head f0c7c8ce6df1db4ea3b5dce32b007b429d422002; voice recon brief d01d2a85ad467949a557f4f08625970e60d03b808417c5fba78aff316099c59a"
done_when: 'Real microphone capture is planned against a truthful state model in which every visible state corresponds to an actual hardware condition and no motion runs unless capture is live; the macOS 26.0 SpeechAnalyzer availability fork is handled behind an interface so the macOS 14 floor holds without an unconditional call; every failure path — denial, unavailable input, busy input, recognition failure, unsupported locale — has a designed visible state; a fixture transcript remains visibly labelled as fixture and can never be presented as heard speech; and paths are disjoint from A0-E.'
restaufwand: 7
---

# ZEO-APP A0-V — truthful voice, planned

**PLANNING ONLY.** No implementation is authorized by this filing. Binds to the
operative charter (SOW-02 at remote `f0c7c8ce…`).

## 0 — Why this SOW is mostly about honesty, not audio

BUILD-0 has **no continuous animation anywhere**, because refusal 40 makes
continuous motion a claim about live capture and BUILD-0 had no microphone. The
Operator saw a static, plainly-labelled simulated state.

A0-V is where that constraint stops being free. The moment a real microphone
exists, **every animated frame becomes a truth claim about hardware** — and the
temptation is to animate the pretty case and let the failure cases fall back to
something generic. This SOW exists to make that impossible before any audio code
is written.

## 1 — Scope and lease

**Proposed paths, disjoint from A0-E:**

```
app/ZEOPlayground/Voice/**
app/ZEOPlaygroundTests/Voice/**
```

A0-E's `Experience/**` is not touched. The only shared file is
`QuietAuthority.swift` for motion constants; if preflight finds that
contentious, motion constants move to their own file rather than serializing
the two streams.

## 2 — The SDK availability fork, grounded in bytes

zas1 verified in the installed SDK, and I take that as the ground rather than a
release note: `@available(macOS 26.0, …)` sits directly on
`final public actor SpeechAnalyzer` in the `MacOSX26.5.sdk` swiftinterface.

- **A0V-P1** — `SpeechAnalyzer` is **never called unconditionally.** The macOS
  14 floor holds.
- **A0V-P2** — the fork sits **behind an interface**, so the deployment floor is
  not raised and the call site does not branch on OS version inline.
- **A0V-P3** — when on-device recognition is unavailable, the surface says so in
  plain words and falls back to the **visibly-labelled fixture transcript** —
  never to silence, and never to a generic spinner.

## 3 — The truthful state model

Every visible state corresponds to an **actual hardware condition**. No state
exists for visual convenience.

| State | True when | Motion permitted |
|---|---|---|
| Idle | no capture requested | **none** |
| Requesting permission | system prompt active | none |
| Denied | permission refused | none |
| Listening | **microphone actually live** | **energy only, from real input** |
| Recognizing | audio captured, transcription running | none |
| Failed | recognition failed | none |
| Unavailable | no input device, or input busy | none |

- **A0V-P4** — **no motion in any state except Listening**, and Listening's
  motion is driven by **real captured energy**, never a synthetic waveform.
- **A0V-P5** — if capture stops for any reason, motion stops **in the same
  frame**. A trailing animation is a lie about a dead microphone.
- **A0V-P6** — the capture indicator reflects the OS-level state, not the app's
  belief about it.

**Refusal 40 restated with teeth for A0-V: refusal 64 — any animation driven by
a timer, a synthetic envelope or a fixture, rather than by live captured
audio.**

## 4 — Every failure path is designed

The recon names five; none may fall back to a generic error.

- **A0V-P7** — **microphone denial**: states what was denied, what it means, and
  how to change it. Not a dead end.
- **A0V-P8** — **unavailable input**: no device present, stated plainly.
- **A0V-P9** — **busy input**: another application holds the device, stated as
  that, not as failure.
- **A0V-P10** — **recognition failure**: audio captured but not understood —
  distinct from hearing nothing.
- **A0V-P11** — **unsupported locale**: stated before capture is offered, not
  after it fails.
- **A0V-P12** — every path above has a designed surface, verified by reaching it
  in a test, not by reading the code.

**Blocked, offline and permission-denied states are designed as carefully as
success** — Quiet Authority's own trust-signal law, applied where it is hardest.

## 5 — Fixture transcripts can never impersonate speech

- **A0V-P13** — a fixture transcript is **visibly labelled fixture** in every
  state it appears.
- **A0V-P14** — no code path can present fixture text through the same
  presentation as heard speech.
- **A0V-P15** — the seventh-moment-kind hazard stays closed: voice produces a
  **proposal**, never an authority moment. Speech, silence and recognition
  completion never advance a decision (refusals 21, 40).

## 6 — Raw audio

- **A0V-P16** — raw audio is **not retained by default** (refusal 23).
- **A0V-P17** — no audio leaves the device. No network, no provider, no
  credential (refusals 22, A0-P §7).

## 7 — Refusal conditions added

- **64** — animation driven by a timer, synthetic envelope or fixture rather
  than live captured audio (§3).
- **65** — calling `SpeechAnalyzer` unconditionally, or raising the deployment
  floor to reach it (§2).
- **66** — any failure path falling back to a generic error instead of its
  designed state (§4).
- **67** — presenting fixture transcript text through the heard-speech
  presentation (§5).
- **68** — motion continuing after capture has stopped (§3).

## 8 — What this does NOT do

Creates no implementation; touches no A0-E path; claims no protocol semantics;
retains no audio; does not answer the eight taste questions.

**REQUIRED NEXT ACTION:** zas1 preflights this head by set difference against
A0-E's lease. Implementation follows a PASS.
