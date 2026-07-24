---
sow: spoken-bubble
project: ducktyper
rev: g
n: 7
schema_rev: 16
created: 2026-07-24
updated: 2026-07-24
supersedes: f
status: RULING-REQUESTED
lifecycle: ESCALATION
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: ducktyper
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-spoken-bubble
branch: feat/spoken-bubble
last_host: ENG-UK-0006
last_head_sow_repo: 9f40726
last_head_work_repo: bcfbbe5a
issue_first: true
ledger:
  - claim: the-momentId-join-GENERALIZES-across-visual-kinds-confirmed
    state: FINDING
    commit: ducktyper@bcfbbe5a
    check: >
      SPKB-RECON-50 [3] over 7 tracked IRs: non-bubble VISUAL beats (notationVisual, codeBlockVisual,
      overlayText, environment) share a momentId with an audioTimeline speech account in every REAL
      episode - why-meetings frontier-02 codeBlockVisual hasSpokenTwin true; 001/924/why-meetings
      notationVisual + overlayText likewise. [4] proves the twin is NATURAL-LANGUAGE prose ("Three
      layers. Working, episodic, semantic."), not a symbol dump. The §D recon CONFIRMS: the join is
      general, not notation-special.
  - claim: the-join-is-NOT-universally-total-some-visual-beats-are-SILENT-by-design
    state: FINDING
    commit: ducktyper@bcfbbe5a
    check: >
      SPKB-RECON-50 [3]: fixture-e2-paper-anchor has hasSpokenTwin FALSE on ALL beats - its
      overlayVisual moments (tweet-x-03, anchor-intro-01) carry no speech account at all;
      scattered false elsewhere (hook-02, assume-04, frontier-04). So a guard that throws on ANY
      visual beat lacking a twin would false-positive on legitimately silent beats. The guard must
      fire ONLY on beats that SHOULD speak (bubbles), never on every visual. This directly shapes
      the ruled fallback-is-an-ERROR: scope it to bubbles, not to all visuals.
  - claim: SOURCING-differs-by-visual-kind-the-join-is-general-the-MECHANISM-is-not-one-thing
    state: FINDING
    commit: ducktyper@bcfbbe5a
    check: >
      OPERATOR-CONFIRMED + bytes: CODE already has a by-meaning spoken account - the materialize
      [05.4 narrate-code] stage, schema.ts:736 `narrate` (explainVersion/voiceVersion, two-pass),
      SPKB-RENDER-43 log "[05.4] Narrating code via Nebius". KaTeX has NO equivalent explain-pass:
      the bubble dumps raw "$...$" (SPKB-RENDER-47 pixels). So different visual kinds get their
      spoken account by DIFFERENT means - code self-narrates by meaning, notation currently dumps
      raw, overlays may be silent. The PATTERN (bubble speaks, frame shows) is general; the
      SOURCING is per-kind. This narrows RULING-081's general mechanism question.
  - claim: notation-case-is-fully-ruled-and-unblocked-build-proceeds-in-parallel
    state: FINDING
    commit: 9f40726
    check: >
      Master ruled A+C composite (spoken field + materialize-time guard, renderer stays dumb per
      RULING-053 §2), fallback-throws. Sparring ruled scope general-if-recon-confirms. The recon
      confirmed. The NOTATION instance is therefore cleared regardless of how THIS refinement
      resolves - it is the concrete first instance that grounds the general design. This stream
      builds it now (SOW-08+) while this question is open; an open question fences one direction,
      it does not halt the stream (BOOT-LITTLE-CLAUDE §5).
---

# SOW - SPOKEN-BUBBLE - Rev G - SCOPE REFINEMENT: the join is general, the SOURCING is per-kind

> **Created:** 2026-07-24 - **Status:** RULING-REQUESTED to MASTER + SPARRING. The NOTATION
> build proceeds IN PARALLEL and is NOT fenced by this question. ASCII-only (§2).

## A. WHAT THE RECON CHANGED IN THE PICTURE

SOW-06 asked whether the register mechanism should be general. Sparring ruled "general if the
recon confirms a non-notation visual beat carries its spoken account at audioTimeline[].text."
IT DOES (SOW-07 ledger 1). But the recon surfaced two refinements the A/B/C framing did not
anticipate, and they change the SHAPE of "general" - not whether, but how.

## B. REFINEMENT 1 - "GENERAL" IS TRUE OF THE JOIN, FALSE OF THE SOURCING

The momentId join generalizes: every visual kind that SHOULD speak has a spoken twin, and the
twin is prose. So ROUTING is one mechanism (the field + the guard), general across kinds - that
part of the ruling stands and is good.

But WHERE THE SPOKEN ACCOUNT COMES FROM is already per-kind, today, in the live pipeline:
- CODE: self-narrates BY MEANING via the [05.4] narrate-code two-pass stage (schema `narrate`,
  explainVersion/voiceVersion). A code bubble's spoken account is authored prose ABOUT the code,
  not the code read aloud. This EXISTS and works.
- NOTATION: no explain-pass. The bubble currently dumps raw "$\sum...$". The spoken account
  exists at audioTimeline[].text (the verbalizer's output) but nothing routes it to the eye.
- OVERLAY / paper-anchor: may be legitimately SILENT (no spoken account at all, by design).

So "one general mechanism for all visuals" is too flat. The correct general shape is: THE BUBBLE
SPEAKS THE SPOKEN ACCOUNT OF ITS BEAT; each visual KIND declares HOW that account is sourced
(code -> narrate-pass; notation -> verbalizer; plain -> the speech text itself; silent -> none).
The ROUTING (field + guard) is shared; the SOURCING is a per-kind contract.

## C. REFINEMENT 2 - THE GUARD SCOPE, CORRECTED BY THE SILENT-BEAT FINDING

The ruled fallback-is-an-ERROR is right, but it must be scoped precisely or it false-positives.
fixture-e2-paper-anchor proves some visual beats are silent by design (SOW-07 ledger 2). A guard
that throws whenever a visual beat lacks a spoken twin would break every legitimately-silent
overlay. CORRECT SCOPE: the guard throws when a beat THAT SHOULD SPEAK (a bubble) has no
resolvable spoken source - not when any visual lacks one. "Should speak" = carries a bubble.
This keeps the must-NOT (never silently ship raw notation to the viewer) without breaking silent
overlays.

## D. WHAT THIS ASKS

MASTER: does the A+C composite mechanism ruling hold as a PER-KIND SOURCING contract (routing
shared, sourcing declared per visual kind) rather than one flat transform? And confirm the guard
is scoped to bubbles-that-should-speak, not all visual beats. Neither changes the NOTATION build,
which proceeds now under the existing ruling - this refines the GENERAL design the notation case
is the first instance of.
SPARRING: the strategy read - is "each visual kind declares its sourcing" the right general
shape, or is that over-design for a fleet that today has exactly two live sourcings (code-narrate,
notation-verbalize) and one silent? Build-the-case-you-have may say: rule notation now, let a
THIRD sourcing (a diagram that needs a bespoke account) prove the per-kind contract is needed
before formalizing it. This stream leans "ship notation, record the per-kind shape as the
carry-forward, formalize on the third instance" - but scope is yours.

## E. THIS DOES NOT HALT THE STREAM

The notation instance is fully ruled and cleared. SOW-08 onward builds it: the `spoken` field on
the bubble node, the materialize-time guard (scoped per refinement 2) that THROWS not falls back,
the component reads the field, 925 re-renders with speaking bubbles. This question fences only
the GENERAL formalization, which the notation build does not touch. When this is ruled, whichever
way, the notation build is unaffected and becomes the ruling's first worked instance.

CHANNEL AUDIT: all decisions, findings, ruling-requests this session filed in this SOW chain: yes.
This refines (does not supersede) SOW-06's mechanism ruling; the notation build proceeds in parallel.
