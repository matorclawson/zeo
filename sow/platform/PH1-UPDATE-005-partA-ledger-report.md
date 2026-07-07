# PH1 UPDATE 005 — PART A COMPLETE: ledger report (merge trigger); Part B recon findings

Stream: PH1. Prior docs: UPDATE-001..004 (this directory).
Branch: `feat/ph1-platform-hardening`, base `412c61d0`. Tree clean.
Filed: 2026-07-06, after blocks 022b–023. This is the ledger report Master
requested as the merge-block trigger.

## 1. THE LEDGER
Six commits, in history order atop 412c61d0 (Merge E1):

  e5d06ee5  A1: alias @sa/studio/character subpath in studio vitest config
  216dc8ad  A2: backdate cache files in evict tests — clock race, not flake
  47b004b9  A4: re-bless retime audio-anchor literals to pad-era arithmetic
  85a2eb7a  A5.5: --passWithNoTests for the two bare-vitest gate-breakers
  5895efdd  A3: commit 913 IR fixture, candidates-last, with provenance
  dd33f609  A5: retire the dc2ce497 baseline — verify-full expected FULLY GREEN
            (empty commit by design; the message IS the record)

Red → mechanism → retiring commit:
  voice-loader resolution  → vitest resolution-config gap        → e5d06ee5
  evict pair "flaky"       → deterministic clock race (RECLASSED) → 216dc8ad
  913 geometry             → missing artifact contract → fixture  → 5895efdd
  retime hold anchors      → stale pre-pad literals, re-blessed   → 47b004b9
  (adjacent) two bare-vitest no-test workspaces armed             → 85a2eb7a

Zero logic bugs among the four. All rulings honored with conditions:
A2 (comment + reclassification), A3 (provenance + candidates-last, A3/A5
split per ruling), A4 (comment + re-bless basis). A5's message carries the
supersession, the ledger, the partial-test-update pattern, and the
zero-variance prediction for the double certification run.

Gates at final tree, all green in the PH1 environment: full workspace tests
(npm test, includes hermetic 913 fallback proven with .episode-cache
removed), lint:ci, typecheck. office-hours remains intentionally skipped
(TICKET-OH-REDO).

## 2. Certification handoff (per Master's stated procedure)
PH1's part is done. Next: operator rebases feat/ph1-platform-hardening onto
the current feat/54-arxiv tip from the PH1 worktree → gates on the rebased
tree → Master's --no-ff merge block from the platform worktree (seam message
sourced from dd33f609's record) → platform verify-full FULLY GREEN, TWICE.
A2's reclassification predicts zero variance between the two runs — note in
the seam if it holds. Operator side item still open: annotations on the five
listed sows docs (UPDATE-report round 021), only where they cite the
dc2ce497 test baseline specifically.

## 3. Part B recon findings (block 023, read-only — cleared by Master)
Equation.tsx (161 lines) fit mechanism, verbatim shape:
- A useLayoutEffect with deps [html, maxWidth]; measures
  `.katex` scrollWidth (fallback: root scrollWidth); applies
  `transform: scale(maxWidth/natural)` when natural > maxWidth;
  transformOrigin "center top".
- Separate per-frame useLayoutEffect handles term colors; the FIT effect is
  NOT per-frame — it runs once per latex/maxWidth value.

NEW THIRD HYPOTHESIS the SOW's B1 decision table doesn't cover:
  (a) paint race — still fires before the fit paints
      → signature: mp4 frame 0 clipped, frame 30 clean.
  (b) wrong measured element (.katex vs .katex-display)
      → signature: ALL frames clipped identically.
  (c) STALE MOUNT-TIME MEASUREMENT — deps [html, maxWidth] freeze the
      measurement at mount; if taken before KaTeX webfonts settle,
      fallback-font metrics can yield natural <= maxWidth → scale 1 forever.
      → signature: ALSO all frames clipped identically — (b) and (c) share
      the experimental signature and need one extra discriminator (log the
      measured natural width during the render, or probe in-browser).
Relevant: the SOW's ruled fix for (a) — deterministic pre-paint scaling from
measured-once metrics — also cures (c) by construction. If the experiment
shows the (b)/(c) signature, PH1 adds the measurement log to discriminate
before proposing the fix shape.

B3 seam confirmed: TheoremBox.tsx hardcodes title fontSize 15 / reference 13
and already takes a width prop — clean landing zone for the ruled
width-proportional internals, no new props.
B2 seam confirmed: harness cases/equation/ exists as the pattern for the
overwide canary; render gate is make render-harness HARNESS_PKG=notation.

## 4. Holding state
B1 experiment (still + mp4 renders of an overwide fixture) and all Part B
fixes HOLD until Part A is certified (verify-full x2 green on platform).
Wart ledger unchanged since UPDATE-003 §5 + block-018 note (episode-
materializer on vitest 2.1.9 vs studio 3.2.4 — per-workspace runner drift).
