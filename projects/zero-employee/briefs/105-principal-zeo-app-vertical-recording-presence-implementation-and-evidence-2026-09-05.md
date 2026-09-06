---
genre: principal-implementation-record
project: zero-employee
scope: "zeo-app:vertical-recording-companion; truthful-levels; pause-resume; window-lifecycle; visual-evidence"
created: 2026-09-05
updated: 2026-09-05
status: HELD
authority: "Operator-directed zeo-app implementation while Master and Sparring are paused. This record authorizes work PR 72 and durable evidence only. It grants no merge, release, perceptual acceptance, ambient-capture expansion, external effect, or runtime integration."
correlation_id: corr_zeo_app_vertical_recording_presence_20260905
org_ground: 9fbb311f13158d66feda28dd4a1921d97ed4833c
work_base: bc28e42efce90c37e4b5bf65368eab594bca98cc
work_head: d350e2eaddda7e74a6fa9939442789dd14fd6856
implementation_pr: "rodriveracom/zero-employee#72"
prior_record: 104
supersedes: "none; additive implementation and evidence record"
---

# Principal implementation record — vertical recording presence

**Created:** 2026-09-05 · **Last-updated:** 2026-09-05 · **Status:** `HELD`

## 0. Outcome

Work PR 72 at exact head `d350e2eaddda7e74a6fa9939442789dd14fd6856` replaces the
oversized horizontal recording dashboard in playtest.5 with a narrow, draggable vertical Zeo
presence. The pill contains only the Zeo mark, one truthful live audio wave, pause or resume, and
stop. It contains no recording label, elapsed time, source label, device name, status prose or
studio vocabulary.

Clicking the mark or wave dismisses the pill and brings the main ZEO window forward. The pill
returns while capture remains active when ZEO is hidden, minimized, closed, or sent behind the
call. This record remains held until the work PR is independently reviewed and merged. It is not a
release and no local artifact is delivery.

## 1. Operator ground and design response

The Operator's live playtest established that the prior companion was too large, horizontal, used
the wrong visual language, and behaved like an audio studio. The required object was instead a
small vertical presence comparable in footprint to Notion AI meeting notes while remaining
recognizably ZEO: logo, living signal, pause, stop, and nothing else.

The implementation reuses the exact `ZeoGlyph` and the app's Quiet Authority palette. Glass is
allocated to the transient Zeo presence; the destructive stop action alone carries the restrained
oxblood judgment color. The panel is `66 × 194` points and its inner glass pill is `54 × 182`
points. The waveform uses the maximum of the real microphone and system levels and falls still
while paused. No decorative or manufactured activity is introduced.

## 2. Behavior and data-flow proof

The one application-scoped `MeetingCapture` remains the source of truth. The companion receives
`microphoneLevel`, `systemLevel` and `state` from that object, and routes its buttons directly to
`MeetingCapture.togglePause` and `MeetingCapture.stop`; it owns no recorder or duplicate stop path.

Pause is not a cosmetic state. A lock-protected gate rejects both AVAudioEngine buffers and
ScreenCaptureKit samples, the microphone engine pauses, and the system stream stops. Resume starts
both sources before reopening the gate. A failed resume remains paused, keeps the gate closed and
offers the person an actionable retry-or-save explanation. Stop works from recording or paused and
finishes the same durable local transcript.

The reveal interaction first orders the panel out, then restores or creates the main window and
activates ZEO. Application deactivation, main-window minimization and main-window close each
restore the companion while capture is active. This closes the lifecycle hole where inspecting
ZEO and switching back to Zoom could otherwise leave an active recording with no visible stop.

## 3. Verification at exact work head

`make verify-app` passed after the final lifecycle correction:

- 18 voice-command cases passed;
- MeetingStore tests passed;
- recording-companion tests passed, including active paused state, vertical size, full-screen
  presence, drag behavior and transparent host panel;
- voice architecture tests passed;
- Swift 6.3.3 build passed with warnings treated as errors;
- deep and strict application signature verification passed; and
- `git diff --check` passed.

The repository pre-push hook independently ran the full suite: `1092 passed, 1 skipped`. The skip
is the pre-existing optional sibling-org digest test, not an app test.

## 4. Durable visual evidence and limit

The org PR carries:

`projects/zero-employee/evidence/zeo-app-vertical-companion-20260905/zeo-recording-companion-vertical.png`

Its SHA-256 is `61d6b6bf9f0867761023ea6d40932533c413a05766907c9bcb46d55f1716f7bd`.
The render proves the exact vertical composition and absence of dashboard text. Offscreen rendering
uses the macOS fallback material; it cannot prove live Liquid Glass, real waveform motion, drag
feel, pause timing, system-audio continuity, or delight. Only an Operator playtest of the signed
GitHub release can pass those perceptual and live-behavior claims.

## 5. Integration and release sequence

1. Independently review work PR 72 at exact head.
2. Merge through protected work main; no Principal self-merge.
3. Build ZEO `0.3.1` build `2` from fresh protected main with the pinned local voice assets.
4. Sign every native component, notarize and staple app and DMG.
5. Publish only as GitHub prerelease `zeo-app-v0.3.1-playtest.6` with provenance and checksums.
6. Download all assets from GitHub and verify digest, mount, signature, Gatekeeper, provenance and
   the Applications symlink.
7. Ask the Operator to judge the live panel in a real meeting.

## 6. Returning Master and Sparring

A returning Master should read Briefs 103–105 in order and inspect PR 72 rather than infer state
from this record. A returning Sparring should attack the exact-head pause data flow, stop from the
paused state, panel visibility after reveal/deactivation/close, and the prohibition on recorder
dashboard language. Neither should infer visual or audible acceptance from a component render.

All current implementation decisions, evidence and blind spots are in this brief and its canonical
issue filing; nothing required for resumption remains only in chat or on the remote host.
