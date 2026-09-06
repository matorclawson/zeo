---
sow: zeo-app-ada-2027
n: 2
schema_rev: 17
project: zero-employee
status: HELD
lifecycle: HANDOVER
created: '2026-09-06'
updated: '2026-09-06'
genre: sow
done_when: Operator completes the live Phase 1 eyes and ears checklist; independent
  reviewer verifies exact product head d599f32a6a14a549a3fab5deef3fe73076454f70; Phase
  2 preserves real audio and demonstrates sandboxed system-audio capture or files
  a launch-level refusal.
restaufwand: 5
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: operator directive 2026-09-06 msg_138b01ca-eb20-4d12-8843-47c27ca61cf8
  and outage-continuity instruction
branch: principal/zap3/zeo-app-ada-2027-phase1-20260906
issue_first: true
last_head_sow_repo: f3094f91f93be447df994e8e61766b480ca024bd
last_head_work_repo: d599f32a6a14a549a3fab5deef3fe73076454f70
last_host: matormini-01.local
next_three_acts:
- operator opens the signed build at the recorded path and performs the live Phase
  1 checklist
- returning Sparring checks out exact product head d599f32a6a14a549a3fab5deef3fe73076454f70
  and files an independent verdict
- engineering resumes Phase 2 with durable original-audio preservation and an App-Sandbox
  ScreenCaptureKit proof
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-zap3-zeo-app-ada-2027-governance-20260906
standdown_cause: GATE-CLOSED
standdown_ground: Mechanical Phase 1 is provider-visible; live permissions, real audio,
  VoiceOver and perceptual acceptance require Operator ground, while independent review
  seats are unavailable.
supersedes: 1
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/zeo-app-ada-2027-phase1-20260906
ledger:
- claim: native-meetings-first-run-provider-visible
  state: SHIPPED
  commit: zero-employee@d599f32a6a14a549a3fab5deef3fe73076454f70
  check: make verify-app -> GREEN; signed app satisfies its designated requirement;
    PR 76 head equals d599f32a6a14a549a3fab5deef3fe73076454f70
  gate: make verify-app plus exact remote-head reachability
- claim: repository-gate-at-product-head
  state: SHIPPED
  commit: zero-employee@d599f32a6a14a549a3fab5deef3fe73076454f70
  check: make verify -> GREEN; 1092 pytest cases passed, 1 documented skip;
    Go gate GREEN
  gate: make verify
- claim: deterministic-review-evidence-provider-visible
  state: SHIPPED
  commit: zero-employee@d599f32a6a14a549a3fab5deef3fe73076454f70
  check: render-evidence.sh generated six 1280x800 PNG fixtures committed under
    docs/reviewer-evidence/zeo-app-ada-2027; perceptual verdict explicitly withheld
  gate: deterministic render generation and exact remote-head reachability
---

# SOW-02: Phase 1 implementation handover

**Created:** 2026-09-06 · **Last-updated:** 2026-09-06 · **Status:** `HELD`

This is the durable continuity record for Master and Sparring after the 2026-09-06
outage. It records only evidence this seat produced or re-fetched. It does not treat
Principal self-review as independent acceptance.

## Disposition

- Commission `msg_138b01ca-eb20-4d12-8843-47c27ca61cf8`: **ACCEPTED**, no objection.
- Engineering owner: **ZEO App Principal zap3**, temporarily executing under the
  Operator's explicit outage-continuity authority.
- Hero-interaction design owner: **ZEO App Principal zap3** until a named human design
  owner is appointed; accountability is not left vacant during the outage.
- Phase 1 first build: **2026-09-06**, provider-visible at product PR #76.
- Phase 2 delivery target: **2026-09-10**, contingent on the sandboxed capture proof
  and durable source-audio preservation below.
- First operator dogfood target: **2026-09-11** using a real operator meeting, not a
  fixture.
- Current UI disposition: **remove** the prior decorative application shell as the app
  root; **refactor** the verified capture, transcript, summary and voice mechanisms
  behind the native Meetings journey.

## Provider-visible implementation

- Product PR: https://github.com/rodriveracom/zero-employee/pull/76
- Exact product head: `d599f32a6a14a549a3fab5deef3fe73076454f70`
- Governance PR: https://github.com/rodriveracom/org-zeroemployeeorg/pull/552
- Review images at the exact product head:
  https://github.com/rodriveracom/zero-employee/tree/d599f32a6a14a549a3fab5deef3fe73076454f70/docs/reviewer-evidence/zeo-app-ada-2027
- Signed local build:
  `/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/zeo-app-ada-2027-phase1-20260906/build/ZEOPlayground.app`

The implementation introduces the persisted first-run organization name; Record,
Import and Speak to Zeo as actions; a Meetings-only native root; a system toolbar,
menu commands and shortcuts; a native collection/detail library; stable ordering;
ordinary processing and failure copy; explicit imported-recording consent; navigation
away from active processing; and a truthful microphone-only fallback when call audio
permission or startup is unavailable.

`make verify-app` passed after the final bytes, including 18 command cases, first-run
persistence/defaulting, MeetingStore, recording companion, capture-coverage policy,
voice POC, Swift warnings-as-errors, signing and designated-requirement verification.
`make verify` passed at the same worktree state: 1,092 Python tests passed, one documented
skip, distribution isolation passed and all Go gates passed. The pre-push gate repeated
the 1,092/1 result before both product pushes.

## What is not accepted yet

1. No Operator has yet judged the running app's light/dark materials, resizing,
   keyboard journey, VoiceOver focus, real permission prompts, Reduce Motion or audio.
2. The deterministic PNGs are review instruments, not perceptual verdicts.
3. Explicit live capture persists transcript events and interruption recovery, but does
   **not yet preserve original microphone/system audio bytes**. Any copy implying that
   explicit-capture audio is already durable would be false. Imported originals remain
   unchanged at their source URL.
4. Evidence timestamps do not yet seek a preserved audio file and reveal the matching
   transcript. This is Phase 2 work, not complete behavior.
5. The current system-audio proof is public-API source plus a non-sandboxed ad-hoc build;
   it is not yet evidence of Mac App Store eligibility.
6. The on-device voice machinery remains license-gated and this build contains no gated
   voice weights, so spoken output is unavailable. Text remains usable.
7. No minimum generated decision surface, hero-motion prototype, carry-forward effect or
   durable receipt has been implemented in this phase.

## System-audio and delivery risk register

| Question | Grounded answer at `d599f32` |
|---|---|
| Operator microphone API | `AVAudioEngine.inputNode` with `AVCaptureDevice` audio authorization. |
| Other participants API | Public ScreenCaptureKit `SCStream`, an audio output only, over an `SCContentFilter`; no screen output is registered and current-process audio is excluded. |
| Permission order | After **Start recording**: Microphone, on-device Speech Recognition, then Screen & System Audio Recording. Import asks for a file, explicit transcription confirmation, then Speech Recognition. |
| Entitlements | The built app declares `com.apple.security.device.audio-input=true`. It does **not** yet declare `com.apple.security.app-sandbox`; that absence is a named blocker, not an eligibility claim. |
| Mac App Store eligibility | **UNPROVEN.** ScreenCaptureKit is public, but this exact flow has not run inside an App-Sandbox build or App Review configuration. |
| System-audio denial | Recording continues from the microphone; the UI says **Not captured** and warns that call audio is absent. |
| Microphone-only usefulness | Yes for the operator's own speech and an honest partial transcript; it must never be presented as a complete meeting record. |
| Active-recording proof | The live capture surface exposes per-source meters/status and the existing recording companion remains above full-screen call windows. Operator observation remains required. |
| Partial/interrupted preservation | Transcript snapshots are written incrementally and recoverable. Original audio bytes are not yet written, which is the largest Phase 2 product gap. |
| Supported macOS | Build target and minimum are macOS 14. Long-form SpeechAnalyzer is selected on macOS 26; older supported systems use the on-device Speech fallback. Exact system-audio device/app compatibility remains a live matrix. |

**Top App Store risk:** the present evidence does not prove that ScreenCaptureKit audio
capture, the file paths and helper processes all work with App Sandbox enabled. If the
sandbox proof fails, that is a launch-level finding; private APIs and unsandboxed
assumptions remain prohibited.

## On-device voice disposition and risk

The settled on-device voice implementation remains in place; this phase removed its
implementation names from customer-facing failures and did not reopen the technology
decision. The build intentionally omits gated weights and reports that Zeo's on-device
voice is unavailable while preserving the text path.

**Top delivery risk is commercial redistribution, not code integration.** The binding
`zeo-app-vs0-SOW-01` license record limits current use to internal spike/audition and
requires written commercial redistribution/model-delivery/voice-rights/watermarking
resolution before customer shipment. The current branch contains no evidence that gate
has closed. Bundle size, cold/warm latency, energy, cancellation and audio-session
interaction also remain unmeasured in the packaged native path.

## Minimum generated-surface scope for Phase 3

Only the meeting-to-outcome proof may earn grammar: purpose; observed fact; visibly
distinct inference; evidence/timestamp; editable interpretation; proposed next step;
effect preview; ordinary-language action choice; progress; recovery; and result. The
runtime supplies every action, authority/risk state, parameter and evidence binding.
Unknown component/action/version, stale session or changed authority fails closed.
There are no charts, dashboards, arbitrary layouts, speculative forms or user-facing
protocol vocabulary in scope.

## Operator and returning-review checklist

The Operator should open the exact signed build and verify: first launch reaches each
real action; permission pre-prompts and system prompts agree; denial remains useful;
recording activity is unmistakable; microphone-only is not mistaken for two-sided
capture; keyboard and VoiceOver focus are coherent; light/dark, narrow/large and full
screen remain usable; and a real import/record produces a useful durable meeting.

Returning Sparring checks out `d599f32a6a14a549a3fab5deef3fe73076454f70`, reruns
`make verify-app` and `make verify`, samples the data flow and negative gates, then files
an independent verdict. Returning Master reviews both open PRs, restores normal role
separation, sequences the Phase 2 audio/sandbox work and alone authorizes merge.

All decisions, findings and open gates from this continuity session are filed in this
SOW chain: **yes**.

## Done when

Operator completes the live Phase 1 eyes-and-ears checklist; an independent reviewer
verifies the exact product head; and Phase 2 either demonstrates sandboxed public-API
two-channel capture with durable source audio, or files the launch-level refusal the
commission requires.
