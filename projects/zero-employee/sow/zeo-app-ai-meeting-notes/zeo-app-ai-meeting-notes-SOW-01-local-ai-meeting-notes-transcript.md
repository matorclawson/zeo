---
sow: zeo-app-ai-meeting-notes
n: 1
schema_rev: 17
project: zero-employee
status: HELD
lifecycle: DESIGN-MEMO
created: '2026-09-06'
updated: '2026-09-06'
genre: sow
done_when: '`make verify-app` → exit 0 with the complete Swift app build and behavioral
  test log enumerated; `make verify` → exit 0 for the repository-wide gate; A second-instance
  fixture demonstrates multiple transcript rows with different dates, durations and
  summary states; row activation reveals the exact selected transcript.md, not merely
  the Meetings root.; Behavioral tests cover exactly empty, interrupted, missing manifest,
  tampered transcript, duplicate timestamps, concurrent deletion, source-digest change,
  inference cancellation, malformed model output, long-transcript chunk boundaries
  and app-restart recovery.; Network-denial instrumentation proves transcript and
  summary generation complete without upload; logs and reviewer artifacts contain
  no raw private transcript, personal path or credential data.; Every summary artifact
  reproduces its source transcript digest and model digest, uses user-only permissions,
  and renders decisions and action items with source timestamp evidence or explicit
  unknowns.; Review packet contains sanitized screenshots for empty, populated, selected,
  generating, summarized, invalid and failed states at the canonical 1280 by 800 window,
  plus actual macOS 26 captures that visibly distinguish translucent navigation and
  controls from opaque reading surfaces.; Operator judges the running macOS 26 build
  for Liquid Glass fidelity, table density, typography, resizing, keyboard behavior,
  Finder reveal, summary usefulness, progress and failure recovery; code or screenshots
  do not self-grade this criterion.'
restaufwand: 5
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: intake:2026-09-06-zeo-app-local-ai-meeting-notes-and-native
---

# SOW-01: Local AI meeting notes, transcript library and native presentation

_Promoted from intake `intake/2026-09-06-zeo-app-local-ai-meeting-notes-and-native.md` (grounded proposal)._

## Problem

Captured meetings become hard-to-find folders after completion, the app has no durable transcript-library projection, and no local inference path turns verified transcripts into useful recaps, decisions or proposed next steps. The existing control surfaces use a Liquid Glass primitive but do not yet form a coherent native information architecture.

## Desired invariant

Every visible transcript and derived summary is local, attributable to an integrity-verified source digest, reversible and honest about uncertainty; original transcript evidence is never overwritten, invalid artifacts never masquerade as valid, inferred action items never execute authority, and visual acceptance remains a human verdict.

## Approach

- Add a read-only MeetingLibrary projection that enumerates direct UUID session directories, decodes meeting metadata, verifies finalized transcript and record digests through MeetingStore, sorts newest first, and returns explicit valid, interrupted and invalid states. Empty, duplicate-date, missing-file, tampered, expired and concurrently deleted cases receive deterministic behavior.
- Build a macOS-native library using NavigationSplitView and SwiftUI Table: native selection, keyboard navigation, search, date, duration and summary-status columns; a transcript primary action reveals the exact transcript.md through NSWorkspace.activateFileViewerSelecting. Reading and judgment panes remain opaque; sidebar, toolbar and transient controls use the existing macOS 26 Liquid Glass helper rather than decorative glass cards everywhere.
- Extract the existing local process runner and llama-completion lookup into a reusable llama.cpp adapter without changing NeuTTS behavior. Admit a general text GGUF only after recording its model card, registry URL, license, age and download evidence where available, exact bytes, SHA-256, memory envelope, context limit, latency and representative summary-quality evaluation. No model download or install occurs before that dependency checkpoint is accepted.
- Generate summaries automatically only after transcript finalization succeeds, with visible progress, cancellation and bounded retry; saving the transcript never waits on inference. Long transcripts use deterministic segment-aware chunks and a cited reduction pass rather than silent truncation.
- Persist summary.json and summary.md adjacent to the meeting as derived artifacts with user-only permissions. Bind each to transcript SHA-256, meeting ID, model SHA-256, prompt version, schema version and generated-at time. Never mutate the original integrity manifest merely to add a derived artifact; stale summaries are detected from source-digest mismatch and regenerated explicitly.
- Use a structured local output contract for overview, decisions and proposed action items. Every decision or action item carries source channel plus timestamp evidence; unsupported owner, deadline or speaker identity remains unknown. Invalid structured output is refused or shown as a failed summary, never silently rendered as fact.
- Keep recaps, tasks, sharing and external destinations user-authorized and out of this local unit. This unit creates suggested work; it never sends, assigns, publishes or invokes an agent automatically.
- Add deterministic fixtures and screenshot routes for empty library, populated table, selected transcript, summary generating, completed summary, invalid transcript and inference failure. Capture both stable comparison renders and actual running macOS 26 app windows; redact or synthesize transcript content and strip file-system personal data before reviewer sharing.
- Run the full gate, then route exact-head code review and Operator visual review separately. Screenshots narrow presentation defects; the live app decides Liquid Glass, resizing, Finder behavior, animation and perceived quality.

## Files expected to change

- `app/ZEOPlayground/Meeting/MeetingRecord.swift`
- `app/ZEOPlayground/Meeting/MeetingStore.swift`
- `app/ZEOPlayground/Meeting/MeetingCapture.swift`
- `app/ZEOPlayground/Meeting/MeetingView.swift`
- `app/ZEOPlayground/Meeting/MeetingLibrary.swift`
- `app/ZEOPlayground/Meeting/MeetingSummary.swift`
- `app/ZEOPlayground/LocalInference/LlamaRunner.swift`
- `app/ZEOPlayground/ZEOPlaygroundApp.swift`
- `app/ZEOPlayground/QuietAuthority.swift`
- `app/ZEOPlaygroundTests/MeetingStoreTests.swift`
- `app/ZEOPlaygroundTests/MeetingLibraryTests.swift`
- `app/ZEOPlaygroundTests/MeetingSummaryTests.swift`
- `app/ZEOPlaygroundTests/VisualEvidenceRenderer.swift`
- `app/ZEOPlayground/build-local-voice.sh`
- `app/ZEOPlayground/build-playground.sh`
- `app/ZEOPlayground/test-playground.sh`

## Non-goals

- Copying Notion branding, prose, layout, cloud architecture or security claims.
- Individual remote-speaker diarization or invented speaker names from the aggregate Meeting channel.
- Calendar synchronization, joining calls as a bot, ambient capture or capture without explicit user initiation and consent.
- Automatic Slack or email recaps, task assignment, proposal or PRD publication, ZeoConnect delivery or irreversible agent action.
- Making local transcript reading or summary history depend on zeo-runtime, ZeoConnect, login or network availability.
- Claiming Apple-native visual quality from source presence, a fallback render or screenshots alone.

## Grounded observations

- The current capture schema preserves only microphone and aggregate system sources labeled You and Meeting; it contains no individual remote-speaker identity. (`app/ZEOPlayground/Meeting/MeetingRecord.swift:3-20`)
- Finalization already writes transcript.md, meeting.json and integrity.json, hashes the transcript and record, reads them back and verifies the complete artifact before returning success. (`app/ZEOPlayground/Meeting/MeetingStore.swift:170-230`)
- Finder reveal already exists for only the current completed-capture state, while the meeting-library action merely opens the root directory. (`app/ZEOPlayground/Meeting/MeetingCapture.swift:263-270`)
- The bundled llama.cpp helper is currently coupled to NeuTTS paths, a speech-token prompt and the NeuTTS backbone; it is an execution substrate, not an existing general transcript summarizer. (`app/ZEOPlayground/Voice/VoiceReply.swift:225-284`)
- The current material law correctly confines Liquid Glass to transient presence, navigation and controls, and explicitly states that offscreen ImageRenderer output cannot encode live Liquid Glass. (`app/ZEOPlayground/QuietAuthority.swift:99-121`)
- The existing store test proves transcript digest binding and rejects a tampered transcript through the public finalized-session verifier. (`app/ZEOPlaygroundTests/MeetingStoreTests.swift:93-115`)

## Interpretations

- The transcript table should project only finalized sessions that pass the existing integrity boundary, while surfacing invalid and interrupted sessions separately instead of silently treating presence as validity.
- Individual speaker naming is a future capture-and-diarization architecture, not UI polish; the current unit must preserve truthful You and Meeting attribution.
- The existing llama.cpp binary can be reused behind a general process adapter, but transcript summarization requires a separately admitted text model and cannot reuse the NeuTTS model by assertion.
- Screenshot evidence must include actual running macOS 26 windows in addition to deterministic fallback renders; neither artifact may claim to replace Operator judgment of motion, interaction or delight.

## Done when

- command: `make verify-app` expect exit 0 with the complete Swift app build and behavioral test log enumerated
- command: `make verify` expect exit 0 for the repository-wide gate
- inspection: A second-instance fixture demonstrates multiple transcript rows with different dates, durations and summary states; row activation reveals the exact selected transcript.md, not merely the Meetings root.
- inspection: Behavioral tests cover exactly empty, interrupted, missing manifest, tampered transcript, duplicate timestamps, concurrent deletion, source-digest change, inference cancellation, malformed model output, long-transcript chunk boundaries and app-restart recovery.
- inspection: Network-denial instrumentation proves transcript and summary generation complete without upload; logs and reviewer artifacts contain no raw private transcript, personal path or credential data.
- inspection: Every summary artifact reproduces its source transcript digest and model digest, uses user-only permissions, and renders decisions and action items with source timestamp evidence or explicit unknowns.
- inspection: Review packet contains sanitized screenshots for empty, populated, selected, generating, summarized, invalid and failed states at the canonical 1280 by 800 window, plus actual macOS 26 captures that visibly distinguish translucent navigation and controls from opaque reading surfaces.
- inspection: Operator judges the running macOS 26 build for Liquid Glass fidelity, table density, typography, resizing, keyboard behavior, Finder reveal, summary usefulness, progress and failure recovery; code or screenshots do not self-grade this criterion.
