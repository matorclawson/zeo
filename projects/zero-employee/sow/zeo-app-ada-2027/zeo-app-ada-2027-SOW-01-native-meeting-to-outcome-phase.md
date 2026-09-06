---
sow: zeo-app-ada-2027
n: 1
schema_rev: 17
project: zero-employee
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-09-06'
updated: '2026-09-06'
genre: sow
done_when: '`make verify-app` → exit 0 with all Swift build and behavioral checks
  enumerated; `make verify` → exit 0 for the repository-wide gate; A clean first launch
  reaches a real record, import, or voice interaction after organization naming; permissions
  are requested only by the corresponding action and declining optional permissions
  leaves a useful path.; Meetings is the only initial durable destination; native
  collection/detail, toolbar, menus, shortcuts, selection, window restoration, search,
  narrow and large layouts work without the rejected custom shell.; Empty, populated,
  processing, failed, interrupted and completed meeting states use ordinary language;
  processing does not block navigation; meeting identity and original artifacts survive
  derived failures.; Microphone and system-audio paths are separately observable;
  denied Screen Recording yields a truthful mic-only recording, and no missing channel
  is presented as captured.; User-facing Swift contains no Mator, llama.cpp, NeuTTS,
  SurfaceSpec, runtime/connector names, schema/digest mechanics, universal local-only
  claim, or speculative destination labels.; Operator reviews the running signed macOS
  build for light/dark appearance, keyboard and VoiceOver focus, live permissions,
  real recording/import, audio evidence seeking, resizing, Reduce Motion and perceptual
  quality; self-review remains explicitly non-independent.'
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: intake:2026-09-06-zeo-app-bounded-native-meeting-to-outcome
---

# SOW-01: Native meeting to outcome Phase 1 and Phase 2

_Promoted from intake `intake/2026-09-06-zeo-app-bounded-native-meeting-to-outcome.md` (grounded proposal)._

## Problem

The merged app contains verified local meeting mechanisms but presents them inside a fixture-like hero shell with custom navigation, passive meeting notes, premature permission coupling, implementation vocabulary, and no first-run organization setup.

## Desired invariant

A first-time user names an organization or accepts My organization, then enters a native Meetings-only collection/detail window where record, import, search and Zeo voice are actions; optional permission denial never strands the user; processing remains navigable; original evidence survives failures; and no UI, renderer, or test invents authority, runtime truth, unsupported destinations, Mator, or implementation vocabulary.

## Approach

- Add a minimal persisted first-run state that introduces Zeo runs your organization, collects an organization name with My organization as the plain default, explains one real meeting job, and provides Record a meeting, Import recording, and voice entry without a slideshow or permission wall.
- Make a native MeetingsWorkspace the durable app root using NavigationSplitView plus List or Table, a unified toolbar, system search, record/import/voice commands, menus, shortcuts, window restoration, and native resizing; do not add a one-item app sidebar.
- Remove the hand-composed meeting header, Notes/Record segmented destination, refresh control, Finder and icon-only Notes columns, duplicated search field, filler/contradictory empty state, repeated privacy pills, and user-facing implementation vocabulary.
- Keep MeetingStore, MeetingNotesLibrary, capture/transcription, local summary and NeuTTS data flows intact; add explicit contextual actions and ordinary-language processing, failure, cancellation, and recovery copy.
- Split capture authorization by capability: microphone and speech can start a useful microphone-only recording; system audio remains an explicitly requested enhancement through public ScreenCaptureKit and denial produces a truthful visible limitation, never a complete-looking two-channel transcript.
- Add behavioral and source-boundary tests for first-run persistence/defaulting, no empty destinations, toolbar/keyboard actions, empty/populated/processing/failure layouts, forbidden vocabulary, mic-only denial fallback, interrupted-recording preservation, and non-blocking navigation.
- Capture deterministic light/dark evidence and leave live material, focus, VoiceOver, permission prompt, real audio, resizing and motion judgments explicitly for Operator review; document that self-review is not independent Sparring acceptance.

## Files expected to change

- `app/ZEOPlayground/ZEOPlaygroundApp.swift`
- `app/ZEOPlayground/FirstRun/FirstRunStore.swift`
- `app/ZEOPlayground/FirstRun/FirstRunView.swift`
- `app/ZEOPlayground/Meeting/MeetingWorkspace.swift`
- `app/ZEOPlayground/Meeting/MeetingView.swift`
- `app/ZEOPlayground/Meeting/MeetingLibraryView.swift`
- `app/ZEOPlayground/Meeting/MeetingCapture.swift`
- `app/ZEOPlaygroundTests/FirstRunTests.swift`
- `app/ZEOPlaygroundTests/MeetingWorkspaceTests.swift`
- `app/ZEOPlaygroundTests/MeetingStoreTests.swift`
- `app/ZEOPlaygroundTests/VisualEvidenceRenderer.swift`
- `app/ZEOPlayground/test-playground.sh`
- `app/ZEOPlayground/build-playground.sh`

## Non-goals

- Today, Attention, Work, Organization or History destinations before a concrete journey earns them.
- Phase 3 general-purpose SurfaceSpec, speculative components, arbitrary layouts, charts, dashboards or forms.
- Phase 4 hero-motion implementation, an AI orb, avatar, lore, Mator, or a second assistant identity.
- Private audio APIs, automatic meeting detection, ambient listening, silent irreversible effects, renderer-invented authority, runtime or connector implementation.
- Perceptual, accessibility, App Store, legal-clearance or audio-quality acceptance based only on source or deterministic renders.

## Grounded observations

- The application root currently opens SummonedShell directly and has no first-run or organization-name state. (`app/ZEOPlayground/ZEOPlaygroundApp.swift:12-43`)
- The current root uses a decorative backdrop and routes Meetings through two separate Meeting notes and Record a meeting buttons. (`app/ZEOPlayground/Experience/Summoned.swift:59-166`)
- MeetingView implements a hand-composed glass header, a Notes versus Record segmented destination switch, and a repeated universal Private on this Mac claim. (`app/ZEOPlayground/Meeting/MeetingView.swift:68-109`)
- The meeting library duplicates toolbar search, exposes manual refresh, and renders permanent Notes and Finder columns. (`app/ZEOPlayground/Meeting/MeetingLibraryView.swift:89-167`)
- The empty library describes meeting notes, has no record or import actions, and simultaneously renders a detail selection prompt. (`app/ZEOPlayground/Meeting/MeetingLibraryView.swift:169-205`)
- Ordinary processing UI exposes llama.cpp and repeats a universal nothing-uploaded claim. (`app/ZEOPlayground/Meeting/MeetingLibraryView.swift:314-343`)
- Meeting startup requests microphone, speech, and Screen Recording in sequence and aborts the entire capture when system-audio permission is denied or either source fails. (`app/ZEOPlayground/Meeting/MeetingCapture.swift:307-360`)
- The existing MeetingNotesLibrary already projects verified MeetingStore sessions and maintains non-blocking derived-summary state at app scope. (`app/ZEOPlayground/Meeting/MeetingNotesLibrary.swift:13-97`)
- The current gate mechanically protects the durable MeetingStore, verified summary pipeline, app-scoped shared store, capture entitlements, and public ScreenCaptureKit path. (`app/ZEOPlayground/test-playground.sh:63-101`)

## Interpretations

- The smallest robust Phase 1 change is a new native app root and meeting workspace around the existing shared MeetingStore rather than a rewrite of capture or summary persistence.
- Recording and import must become toolbar and empty-state actions; they are not peer destinations beside notes.
- Microphone-only usefulness requires the system-audio permission and startup path to degrade independently instead of returning before MeetingStore and microphone capture begin.
- Existing tests that require the rejected custom/glass composition must be replaced by behavioral and negative-boundary tests while retaining storage and capture invariants.

## Done when

- command: `make verify-app` expect exit 0 with all Swift build and behavioral checks enumerated
- command: `make verify` expect exit 0 for the repository-wide gate
- inspection: A clean first launch reaches a real record, import, or voice interaction after organization naming; permissions are requested only by the corresponding action and declining optional permissions leaves a useful path.
- inspection: Meetings is the only initial durable destination; native collection/detail, toolbar, menus, shortcuts, selection, window restoration, search, narrow and large layouts work without the rejected custom shell.
- inspection: Empty, populated, processing, failed, interrupted and completed meeting states use ordinary language; processing does not block navigation; meeting identity and original artifacts survive derived failures.
- inspection: Microphone and system-audio paths are separately observable; denied Screen Recording yields a truthful mic-only recording, and no missing channel is presented as captured.
- inspection: User-facing Swift contains no Mator, llama.cpp, NeuTTS, SurfaceSpec, runtime/connector names, schema/digest mechanics, universal local-only claim, or speculative destination labels.
- inspection: Operator reviews the running signed macOS build for light/dark appearance, keyboard and VoiceOver focus, live permissions, real recording/import, audio evidence seeking, resizing, Reduce Motion and perceptual quality; self-review remains explicitly non-independent.
