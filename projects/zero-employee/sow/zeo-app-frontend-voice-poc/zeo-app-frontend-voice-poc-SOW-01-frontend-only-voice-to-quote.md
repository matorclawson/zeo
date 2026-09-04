---
sow: zeo-app-frontend-voice-poc
n: 1
schema_rev: 17
project: zero-employee
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-09-03'
updated: '2026-09-03'
genre: sow
done_when: 'On the Operator Mac, a freshly built frontend-only ZEO app can transcribe either live microphone speech or a user-selected audio recording, route "Mator, show me today\x27s quote" through a deterministic local intent resolver, and open the existing Windsor quotation; an unsupported or ambiguous utterance produces an honest retryable response; the app retains no raw audio, contacts no application backend, and its automated app gate passes.'
restaufwand: 5
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: 'Operator directive 2026-09-03: get everything moving and deliver a frontend-only working POC after the playtest was judged basic and useless'
---

# SOW-01: Frontend-only voice-to-quote proof of concept

**Created:** 2026-09-03 · **Last-updated:** 2026-09-03 · **Status:** `DESIGN`

## Problem

The downloadable playtest launches but has no useful voice-to-outcome behavior. It reads
real microphone buffers only for an energy indicator, renders a hard-coded transcript, and
advances the Windsor quotation through buttons. The Operator has rejected that outcome and
directed a frontend-only proof that Mator can hear or ingest a recording and respond to a
real command. This executes the voice-first outcome in
`projects/zero-employee/briefs/ZEO-APP-EXPERIENCE-FRONTIER-ARCHITECTURE-BRIEF-2026-09-02.md`
and the direct-conversation slice of
`projects/zero-employee/briefs/ZEO-APP-VOICE-NATIVE-ZERO-UI-OPERATING-RELATIONSHIP-ICP-RECON-REV-3-2026-09-02.md`.

## Desired invariant

One real audio input produces one real transcript, one locally resolved business intent and
one relevant artifact. Visual UI appears as the consequence of speech rather than as a menu
of disconnected prototype screens. Failure remains visible and recoverable.

## Approach

- Extend the existing Apple-only SwiftUI application with the Speech framework; add no
  package dependency and no application backend.
- Reuse one recognition controller for microphone buffers and user-selected audio files.
- Require on-device recognition for this frontend-only POC and refuse honestly when the
  recognizer, locale or downloaded speech assets are unavailable.
- Add a deterministic, tested local intent resolver for the quote-of-the-day utterance and
  a bounded fallback for unsupported commands.
- Replace direct fixture navigation with transcript-driven presentation for the voice path;
  retain explicit buttons only for stopping, cancelling, importing a recording and retrying.
- Retain no raw microphone audio and copy no selected recording into application storage.
- Make `make verify-app` build the app, run intent tests and statically reject the prior
  hard-coded fixture-transcript path.

## Done when

1. `make verify-app` exits zero at the exact implementation head.
2. Speaking "Mator, show me today's quote" opens the Windsor quote after a real final
   transcript.
3. Selecting a supported local audio recording follows the same transcript-to-command path.
4. An unrelated utterance states that Mator did not understand and offers retry/import.
5. Permission denial, unavailable on-device recognition and recognition failure never
   display the fixture transcript as heard speech.
6. Source inspection confirms no app backend call and no raw-audio persistence.
7. The Operator's ears and eyes decide whether the loop itself works; automated gates do not
   grade recognition quality or usefulness.
