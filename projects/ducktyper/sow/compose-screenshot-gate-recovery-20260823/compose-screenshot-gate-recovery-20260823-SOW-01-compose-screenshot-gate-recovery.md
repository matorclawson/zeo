---
sow: compose-screenshot-gate-recovery-20260823
n: 1
schema_rev: 17
project: ducktyper
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
created: '2026-08-23'
updated: '2026-08-23'
genre: sow
incarnation: 6bc025d7
standdown_cause: DOD-MET
standdown_ground: "ducktyper commit 966429a1 passes make composition-verify and was integrated as 0fbc61c8"
next_three_acts:
  - "Master retain commit 0fbc61c8 on the integration branch"
  - "Rasa stream rerun production prerequisites through the repaired composition gate"
  - "Operator inspect the eventual full-duration episode contact sheets"
restaufwand: 0
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-compose-screenshot-gate-recovery-20260823
work_repo: zeroemployeeorg/ducktyper
work_worktree: /private/tmp/ducktyper-compose-screenshot-gate-recovery-20260823
branch: stream/compose-screenshot-gate-recovery-20260823
requested_by: "operator directive 2026-08-23"
issue_first: true
ledger:
  - claim: compose-screenshot-gate-recovers-browser-raster-drift-without-changing-goldens
    state: SHIPPED
    commit: ducktyper@966429a1
    check: "make composition-verify -> exit 0; 30 canvas tests, 125 Studio tests, both typechecks, both strict lints, full browser matrix"
    gate: "make composition-verify"
  - claim: compose-screenshot-gate-rejects-material-regressions-and-requires-ready-chrome
    state: SHIPPED
    commit: ducktyper@966429a1
    check: "npm test --workspace=@sa/studio-web -- --run tests/compose-screenshot-diff-v2.test.ts -> 2 passed; missing 40x40 block normalized diff 19.24 percent -> rejected"
    gate: "make composition-verify"
  - claim: screenshot-comparison-no-longer-loads-two-libvips-majors-in-one-process
    state: SHIPPED
    commit: ducktyper@966429a1
    check: "make composition-verify -> exit 0 with no duplicate GNotificationCenterDelegate or libvips warning"
    gate: "make composition-verify"
---

# SOW-01: Compose screenshot gate recovery closeout

## Problem

The Compose screenshot smoke was a stable false-red on both clean `origin/main`
and the consolidated integration branch. `desktop-schematic-1280x720` differed
by 9,005 of 688,068 pixels under the raw comparator, and the invocation path
also loaded sharp 0.33 and 0.34 libvips dylibs into one process.

## Diagnosis by falsification

A one-second post-host-switch wait reproduced the identical PNG hash, falsifying
a simple readiness delay. Removing all brand font variables also produced the
identical PNG hash, falsifying the asynchronous brand-font hypothesis. Raw PNG
enumeration showed stable box geometry and localized the mismatch to
browser-revision glyph and edge rasterization. The committed gold dates to the
Phase 9 lock state with split Playwright resolution; the later one-browser
revision commit changed the executing browser provenance without re-certifying
the gold.

## Shipped repair

The raw 0.5 percent comparison remains the first gate. A second sigma-1.5
blur-normalized comparison admits at most 1.0 percent of pixels above channel
delta 16. The exact false-red normalizes from 1.3087369 percent to 0.3871710
percent. The worst measured existing baseline, still-docked, normalizes from
2.0104118 percent to 0.7955609 percent. An adversarial missing 40 by 40 block
normalizes to 19.24 percent and remains red.

Before every schematic screenshot, the smoke now requires opaque bordered
chrome, all three zoom SVGs, visible named controls, and an in-bounds chrome
group. PNG decoding runs in an isolated worker, so the CLI and screenshot
comparator no longer load two libvips majors in one process. No baseline was
changed.

## Verification and handoff

`make composition-verify` exited zero after 30 composition-canvas tests, 125
Studio tests, both typechecks, both strict lints, and the complete browser
matrix. DuckTyper commit `966429a1` was integrated by Master as `0fbc61c8`.

All decisions, ruling requests, and findings from this session are filed in
this SOW chain: yes.
