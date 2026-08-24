---
sow: production-baked-cover-contract
project: ducktyper
rev: c
n: 3
schema_rev: 17
incarnation: ff805f8f
created: 2026-08-24
updated: 2026-08-24
requested_by: "operator directive 2026-08-24 poster-chapter clarification"
status: PROGRESS
lifecycle: SELF-CORRECTION
done_when: "HUD timing and baked-cover contract tests prove a two-frame poster chapter with a hard cut before intro content; focused gates pass"
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-production-baked-cover-contract-20260824
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-production-baked-cover-contract-20260824
branch: stream/production-baked-cover-contract-20260824
last_host: matormini-01
last_head_sow_repo: bc56ab2f
last_head_work_repo: 526e36c6
issue_first: true
ledger:
  - claim: prior-one-second-interpretation-corrected-before-release
    state: SHIPPED
    commit: "ducktyper@526e36c6"
    check: "Operator clarified that the cover is an isolated 1–2 frame feed-poster chapter, not a one-second video segment or a visual overlay after intro starts. No production PR was opened under the incorrect interpretation."
    gate: "operator correction"
open_questions: []
next_three_acts: ["change shared contract to 1–2 frames", "make HUD cover a hard-cut two-frame chapter", "re-run focused gates and retain inherited palette-gate exception"]
restaufwand: 1
---

# SOW — production-baked-cover-contract · 03 · poster-chapter correction

## Correction

SOW-01 interpreted “bake the cover in” as a one-second lead. The operator corrected the
meaning: the platform poster must be an isolated first **one or two frames**, then content starts
on a clean cut. It may never fade, overlay, or underlay the intro. This correction is filed before
the implementation changes and before any PR.

## Corrected contract

For video surfaces `openingFrames` is an integer in `[1, 2]`, with `kind: "poster-chapter"`.
The proof remains a same-run frame-zero PNG and manifest provenance. HUD uses two frames to give
encoders a stable feed poster while preserving the original short-form pace; its intro/template,
captions, and voice begin at frame two. `HudCover` is mounted only in frames 0–1, and it has no
fade envelope, so frame two cannot contain it.

Comic-slide decks remain cover-first but are not reclassified as video chapters: their first
rendered slide and copied thumbnail are the equivalent poster identity/proof.

## Reusable outro boundary

The production contract records that an outro must be a distinct, reusable in-universe component
with its own CTA/audio contract, but does not implement visual or voice changes. HUD owns that
creative component work; episode and comic-slide already own their respective outro systems. This
stream’s only rule is separation: a poster chapter is neither an intro nor an outro and must not
borrow either layer.
