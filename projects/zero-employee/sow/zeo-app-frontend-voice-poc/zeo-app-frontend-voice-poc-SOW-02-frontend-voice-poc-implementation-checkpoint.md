---
sow: zeo-app-frontend-voice-poc
n: 2
schema_rev: 17
project: zero-employee
status: HELD
lifecycle: HANDOVER
created: '2026-09-03'
updated: '2026-09-03'
genre: sow
done_when: Operator verifies by ear and eye that live speech and an imported recording resolve the quote command, open the quote surface, and speak the acknowledgement without a backend
restaufwand: 2
sow_repo: zeroemployeeorg/org
work_repo: rodriveracom/zero-employee
requested_by: operator
supersedes: 1
---

# SOW-02: Frontend voice POC implementation checkpoint

## Status

**Created:** 2026-09-03 · **Last-updated:** 2026-09-03 · **Status:** `HELD`

Held only on the operator's perceptual test. Implementation, mechanical gates,
remote transport, and the review surface are complete. This checkpoint supersedes
SOW-01 as the current tail; it does not revise or erase that charter.

## Problem

The downloaded app was an honest shell but did not yet prove the product's central
promise: a person should be able to speak naturally and have Mator act. The requested
proof is deliberately frontend-only so backend work cannot hide whether the voice
interaction itself is useful.

## Delivered invariant

The macOS app now accepts either live microphone speech or an imported audio recording,
transcribes it locally through Apple's Speech framework, resolves variants of
"Mator, show me today's quote" deterministically, opens the existing quote surface,
and speaks a concise acknowledgement. Unsupported speech remains visible and recoverable.
No backend, network call, stored raw recording, calendar-derived consent, or automatic
send is part of this proof.

## Evidence

- App commit: `a744e7b98718d3d8bca3a492514d6828aaa85299`
- App branch: `stream/zeo-app-frontend-voice-poc/sow-01`
- Review URL: `https://github.com/rodriveracom/zero-employee/pull/45`
- Local runnable: `/private/tmp/zeo-app-frontend-voice-poc/app/build/ZEOPlayground.app`
- Deterministic resolver: seven phrase cases pass.
- `make verify-app`: command tests, architecture guards, Swift build, and strict
  ad-hoc signature verification pass.
- `make verify`: 1,078 Python tests pass with one skip; Python distribution, Go vet,
  Go race tests, registry checks, and umbrella checks pass.
- Host capability probe: the `en-GB` speech recognizer is available and supports
  on-device recognition.
- Import fixture: `/tmp/ZEO-voice-command-test.aiff`, a 2.07-second AIFF containing
  the target voice command.
- Remote head reproduces the app commit exactly.

## Operator checkpoint

Open the local runnable and establish the audible/visible ground:

1. Choose **Speak to Mator**, say "Mator, show me today's quote", then choose
   **Done speaking**.
2. Confirm the transcript is substantially correct, the quote surface opens, and
   the spoken acknowledgement is audible.
3. Choose **Use a recording** and import `/tmp/ZEO-voice-command-test.aiff` (the
   file picker accepts Command-Shift-G for the path).
4. Confirm the imported recording opens the same quote surface.

The screen capture instrument was unavailable on this host, and no agent can grade
the listen. Until the operator reports this result, the experiential claim remains
unverified even though the code and build gates are green.

## Release boundary

On a passing operator test, package this exact commit as the next playtest candidate
and publish its GitHub download URL. Apple Developer Program enrollment is still
pending access to the Developer ID Application certificate and notarization controls;
therefore a public DMG would still be ad-hoc signed and subject to Gatekeeper until
those controls activate. Do not disguise that platform-auth dependency as an app fix.

## Done when

The operator verifies by ear and eye that live speech and an imported recording resolve
the quote command, open the quote surface, and speak the acknowledgement without a backend.
