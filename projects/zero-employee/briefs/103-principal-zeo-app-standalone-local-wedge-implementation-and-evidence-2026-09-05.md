---
genre: principal-implementation-record
project: zero-employee
scope: "zeo-app:standalone-local-wedge; customer-language; liquid-glass; voice-notes; meeting-capture; recording-companion; documents-storage"
created: 2026-09-05
updated: 2026-09-05
status: HELD
authority: "Operator-directed zeo-app implementation while Master and Sparring are paused. This record authorizes the scoped work PR and evidence filing only. It grants no merge, release, perceptual acceptance, ambient capture, external effect, zeo-runtime dependency, or ZeoConnect admission."
correlation_id: corr_zeo_app_local_wedge_repair_20260905
org_ground: 9792c8e134ea77024aec38a6258ade2c306ba858
work_base: 67fe59d5c2cb8997cb8e953caa98ec707692fbca
work_head: 2cb161490d5972ddd321c7365b2f35f1a1a475ba
implementation_pr: "rodriveracom/zero-employee#71"
prior_record: 102
supersedes: "none; additive implementation and evidence record"
---

# Principal implementation record — standalone local ZEO wedge

**Created:** 2026-09-05 · **Last-updated:** 2026-09-05 · **Status:** `HELD`

## 0. Outcome

Work PR 71 at exact head `2cb161490d5972ddd321c7365b2f35f1a1a475ba` turns the native Mac app from a
technical demonstration into a useful standalone local product slice:

- speech that is not a supported command is saved as an ordinary Markdown voice note;
- meeting capture records the person's microphone and call audio without a meeting bot;
- meeting transcripts and voice notes are visible under `Documents/ZEO`;
- the recording object lives at application scope, so hiding or closing the main window does not
  destroy an active capture;
- a draggable, always-on-top recording companion shows truthful live levels for the person and the
  meeting and provides reveal and stop controls;
- the quote's Held state has persistent top navigation and a prominent return action; and
- the primary interface no longer exposes model names, device names, synthetic-fixture labels,
  runtime language, journals, or organizational-memory terminology.

This remains held until PR 71 is reviewed and merged. It is not yet a GitHub release and is not an
Operator-consumable artifact.

## 1. Operator product law

ZEO must provide value after installation without zeo-runtime or ZeoConnect. Lucy, who operates an
ice-cream shop, and David should encounter actions and outcomes rather than implementation nouns.
The default surface therefore says, in substance: speak, record a meeting, saved in Documents,
nothing was shared. NeuTTS, llama.cpp, audio-device identifiers, internal journals and runtime
boundaries remain implementation and diagnostic facts, never product navigation.

The standalone wedge is local voice capture, local dictation notes and local meeting transcripts.
ZeoConnect and zeo-runtime are optional later expansion paths for moving those local artifacts into
Notion, Google Docs or governed organizational workflows. Their absence may never make capture or
local retrieval useless.

## 2. Visual direction and Liquid Glass allocation

The app already uses the real macOS 26 `glassEffect(.regular.interactive(), in:)` API. The defect was
not API absence; it was composition and language that made an implementation dashboard visible.
The implementation now confines glass to Zeo's transient presence, controls, navigation and the
recording companion. Reading matter and the quote remain opaque paper. This preserves the product
law: glass is where Zeo is acting; paper is where the person's work is judged.

Things 3 remains the craftsmanship bar, not a layout to copy. The concrete bar is deliberate
hierarchy, generous but purposeful space, tactile native controls, restrained motion, no generic AI
orb or mascot, and no technical state exposed merely because it exists. Offscreen evidence uses the
macOS 14–15 material fallback because SwiftUI `ImageRenderer` cannot encode Liquid Glass. Only an
Operator render of the signed macOS 26 build can pass the material and delight claim.

## 3. Hard-byte data-flow findings and repairs

### 3.1 Standalone voice value

`SummonedShell.resolve` routes an unsupported recognized transcript into `VoiceNoteStore.save`.
The store writes private `0600` Markdown under `Documents/ZEO/Voice Notes`; the directory is `0700`.
Collision handling refuses overwrite by selecting a numbered name when two notes share a timestamp.
The completed surface lets the person copy, reveal in Finder or return to Zeo.

### 3.2 Meeting capture and persistence

The source chain remains real:

```text
microphone AVAudioEngine buffer -> local speech transcriber -> MeetingStore snapshot
ScreenCaptureKit audio output -> local speech transcriber -> MeetingStore snapshot
MeetingStore -> Documents/ZEO/Meetings/<session>/transcript.md
```

ScreenCaptureKit receives `.audio` output only, sets `capturesAudio = true`, and sets
`excludesCurrentProcessAudio = true`; ZEO does not receive screen frames. Existing sessions under
Application Support migrate atomically into Documents on launch. A destination collision is never
overwritten, and a failed move leaves the source intact.

### 3.3 Recording outside the main window

Before this change, `MeetingCapture` was owned by `SummonedShell`; destroying the main window could
destroy the recorder that the companion claimed to represent. `ZEOPlaygroundApp` now owns the one
`MeetingCapture` instance and injects it into the shell. The companion observes that same instance,
uses a non-activating `NSPanel` at `.statusBar` level, joins all Spaces and full-screen auxiliary
spaces, restores its position, displays real microphone and meeting levels, and owns no second
recorder or stop path.

### 3.4 Held-state falsification

The first repair added visible controls but an offscreen render proved the tall quote could still
push them outside the viewport. That repair was rejected before commit. The committed state pins a
top back control and a bottom glass action shelf while the quote itself scrolls. A component render
cannot prove the live ScrollView layout; the next signed build requires Operator eyes at the
13-inch `1280x800` proof size.

## 4. Verification at exact work head

`make verify-app` passed after the final diff:

- 18 voice-command cases passed;
- MeetingStore migration, integrity, privacy and same-second non-overwrite cases passed;
- recording-companion panel tests passed, including visibility and `.statusBar` level;
- voice architecture tests passed;
- Swift 6.3.3 release-like build passed;
- deep/strict signature verification passed; and
- `git diff --check` passed.

The repository pre-push hook independently ran the full suite: `1092 passed, 1 skipped`. The skip is
the pre-existing optional sibling-org digest test, not an app test.

## 5. Durable visual evidence and limits

The org PR carries three evidence renders beside this record:

- `projects/zero-employee/evidence/zeo-app-local-wedge-20260905/zeo-home.png`;
- `projects/zero-employee/evidence/zeo-app-local-wedge-20260905/zeo-meeting-ready.png`; and
- `projects/zero-employee/evidence/zeo-app-local-wedge-20260905/zeo-recording-companion.png`.

These prove composition and customer-language choices under the fallback material. They do not
prove live Liquid Glass, recording across a real Zoom or Google Meet call, speech quality, drag
behavior, persistence after an actual window close, or delight. Those are explicit Operator
eyes/ears checkpoints after a signed GitHub release is produced from merged protected main.

## 6. Release sequence

1. Review and merge work PR 71 at its exact head.
2. Build version `0.3.0` from fresh protected main with the pinned local voice model.
3. Sign with the Developer ID Application identity, notarize and staple app and DMG.
4. Publish only as a GitHub prerelease with provenance and checksums.
5. Download all assets back from GitHub; verify checksum, mounted app signature, Gatekeeper,
   Applications symlink and release provenance.
6. Ask the Operator to test the real call-capture loop, movable companion, Held return path,
   customer language and live Liquid Glass. No local matormini artifact is delivery.

## 7. Returning Master and Sparring

A returning Master should read Briefs 101–103 in order, then inspect work PR 71 rather than infer
state from this summary. A returning Sparring should attack the exact-head data flows, especially
window-lifetime ownership, two-source audio persistence, voice-note collision behavior and the
fixed-navigation Held layout. Neither seat should infer perceptual acceptance from these renders.

All material decisions, findings, known blind spots and evidence are in this brief and the canonical
issue filing. Nothing required for resumption remains only in chat or on the remote host.
