---
sow: covers
project: ducktyper
n: 30
rev: 1
schema_rev: 17
seat: MASTER
created: 2026-08-19
updated: 2026-08-19
supersedes: 29
status: RULING-REQUESTED
lifecycle: ESCALATION
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: rodbot
last_head_work_repo: 1e229f52
requested_by: "covers-SOW-29's own next_three_acts: item 3 needs a real
  ruling on scope before more work is safe to force; item 1's own residual
  needs a design call on fallback-pose vocabulary size"
resolved_by: null
done_when: "N/A -- this filing merges item 1/2, escalates item 3 and the
  fallback-vocabulary question; it does not itself resolve either open
  design call"
restaufwand: 2   # item 3 (crop rules, needs a scope ruling) + the
  # fallback-pose-vocabulary design call. FLAT from covers-SOW-29's own
  # restaufwand: 2 -- this filing merges real work but does not close
  # either remaining unit.
next_three_acts:
  - "Operator/Master ruling on item 3 (crop rules): authorize a per-pose
     crop-safe-zone data authoring pass, OR authorize more calibration
     time for a shape-aware post-render detector, OR accept RULING-311's
     crop claims as lower-priority given 2/3 real items closed this
     round. covers-SOW-29's own real 930 evidence (book-prop text cut
     mid-word) and characterOnly alpha-render technique are the starting
     point if re-chartered -- do not re-derive."
  - "Real design call on item 1's own residual: is a 4-pose fallback
     vocabulary (act-teaching/act-presenting/act-reading/default) an
     acceptable long-term ceiling given RULING-311's own spirit (real
     content-to-pose matching), or does it need more fallback poses
     authored so unrelated episodes stop legitimately converging on the
     same one. 901/907/925 all correctly match act-teaching's own real
     tag set -- not a rotation bug, a vocabulary-size question."
  - "RULING-316 (filed this session, separately) already charters
     overlapping/successor work -- §5's relevance-in-filter item and the
     fallback-vocabulary question here are adjacent; whoever picks up
     either should read both before re-scoping."
ledger:
  - claim: item1-item2-independently-reverified-by-master-merged-gated-pushed
    state: SHIPPED
    commit: ducktyper@1e229f52
    check: "BEHAVIORAL: Master personally viewed 901.png, 907.png,
      925.png directly (Read tool, real pixels, not the stream's own
      description) at $SA_MEDIA_ROOT/renders/covers-v3-phase23-batch/ --
      confirmed by own eye: all three show Rod in the identical raised-
      arm/chalk-pointing pose against a chalkboard prop, despite
      genuinely different backgrounds/hues/titles -- exactly the
      residual collapse covers-SOW-29 disclosed, and independently
      visible confirmation of RULING-316's own separate finding that 901
      shows a motif-cluster-clipped-to-a-rectangle and 907 shows a
      staircased field. Rebased feat/covers-v3-defect-pass-3 onto
      origin/main (bf8bd8a1, the RULING-313 merge -- clean, no
      conflicts, confirmed file-disjoint). Re-ran the branch gate
      independently: dt hygiene-check (clean) + npm run typecheck (clean,
      every workspace) + dt lint-ci (clean) + vitest run
      packages/covers/src/ (353/353 green) -- not reused from
      covers-SOW-29's own gate run."
    gate: "the merge ritual: rebase, gate on branch, merge --no-ff, gate
      again on main, push"
  - claim: merged-no-ff-gated-again-pushed
    state: SHIPPED
    commit: ducktyper@1e229f52
    check: "git merge --no-ff feat/covers-v3-defect-pass-3 (exactly the
      branch's own 3 real commits' diff -- relevance.ts, relevance.test.ts,
      recent-covers-manifest.json, nothing extra); same hygiene/
      typecheck/lint-ci/covers-vitest gate re-run on merged main, all
      green; git push origin main succeeded (bf8bd8a1..1e229f52),
      pre-push hook's own full workspace test/lint/typecheck re-run also
      green (screenwriter/sfx/studio/voice suites shown passing in the
      push's own output)."
    gate: "the merge ritual"
  - claim: phash-dpp-hypothesis-dead-confirmed-a-third-time
    state: FINDING
    commit: "N/A -- code-reading confirmation, no change"
    check: "Two independent agents (an Explore-agent dispatched by Master
      before charter, and the covers-SOW-29 stream itself, unprompted to
      trust the relay) both read gate/index.ts, gate/features.ts,
      gate/dpp.ts, gate/candidates.ts directly and confirm:
      characterVariant already carries the DPP's highest-tuned feature
      weight (0.9), phashDistanceToRecent is a separate post-render
      sanity filter that never touches DPP ranking. The original
      handover's hypothesis is dead, now confirmed by two independent
      reads plus this ledger's own citation of both."
    gate: "direct file reads, file:line cited in covers-SOW-29's own
      ledger; no runnable gate applicable to a code-reading confirmation"
  - claim: item3-crop-rules-and-fallback-vocabulary-escalated-not-forced
    state: FINDING
    commit: "N/A -- observation, escalated per next_three_acts"
    check: "Master read covers-SOW-29's own item 3 disclosure in full:
      a real, reproduced crop violation on 930 (book-prop text cut
      mid-word, confirmed via characterOnly alpha-channel render showing
      fully-opaque content at the frame edge) exists, but the same
      alpha-opaque-at-edge signal false-positives on a confirmed-clean
      act-teaching/face-hero case (huge-cropped archetypes deliberately
      overflow the frame by design). No per-pose crop-safe-zone data
      exists anywhere in this codebase. Master concurs with the stream's
      own judgment not to ship an uncalibrated detector -- RULING-311 §2's
      own adjacent lesson (an eyeballed-plausible 910-panel claim did not
      survive independent pixel verification) is directly on point.
      Escalated in next_three_acts rather than forced closed or silently
      dropped."
    gate: "none -- this is a FINDING/escalation, not a fix"
---

# SOW — covers, Rev 30 (Master independently re-verifies and merges items 1-2, escalates item 3)

## What this filing does

Closes the loop `covers-SOW-29` opened: independent re-verification (real
pixels, not the stream's own description) of the fallback-tier-band fix
and the scene-hero re-confirmation, the full merge ritual, and honest
disposition of the two items the stream itself declined to force —
item 3 (crop rules) and the fallback-pose-vocabulary design question.

## Why this merge, despite two open items

`covers-SOW-29`'s own work is real, correct, and independently verified —
2 of 3 `RULING-311` §3 items are genuinely resolved (item 1's fix lands
real behavioral improvement even though its own residual isn't fully
closed; item 2 was already fixed and is now freshly re-confirmed). Both
of the stream's own escalations are the RIGHT call, not a shortfall: it
found a real defect (930's crop) and declined to ship an uncalibrated
fix for it, and it found a real residual (901/907/925) and declined to
either force-close it with more code or silently claim victory. That is
exactly the discipline this whole session has been trying to establish
(RULING-313's own lesson, applied here without anyone having to repeat
the correction). Holding a clean merge hostage to two honestly-named
open design questions would punish the stream for doing the right thing.

## Independent verification, concretely

Not reused from `covers-SOW-29`'s own description. Master personally
opened `901.png`, `907.png`, `925.png` at the real
`$SA_MEDIA_ROOT/renders/covers-v3-phase23-batch/` path and confirms the
residual collapse by direct eye: same raised-arm chalk-pointing pose on
all three, chalkboard prop present on all three, despite different
backgrounds (green rain field, orange staircased-seam field, orange
star-scatter field) and different episode titles. This same viewing
independently confirms `RULING-316`'s own separate finding on the SAME
covers: `901` shows an obvious rectangular motif cluster (upper-middle-
left, not scattered across the canvas) and `907`'s field is visibly
staircased. Two independent review chains, filed hours apart, landing on
the same real defects from different angles — a good cross-check, not a
coincidence worth ignoring.

## What remains open, named plainly

**Item 3 (crop rules).** A real defect (930), a real reason not to ship
a fix (the naive detector false-positives on a confirmed-clean case, and
no per-pose crop-safe-zone data exists to build a better one quickly).
Needs a scope ruling before more work is safe to force.

**The fallback-pose-vocabulary question.** Not a bug — `act-teaching`'s
own tag set genuinely, correctly matches all three of 901/907/925's real
content. Three different episodes converging on the best of only 4
available fallback poses is the honest ceiling of a 4-pose vocabulary,
not a rotation defect. Whether to expand that vocabulary is a real
design call, adjacent to but distinct from `RULING-316`'s own §5
relevance-in-filter item — both should be read together by whoever picks
this up next.

## Channel audit

All decisions this session are filed in the SOW/ruling chain: yes.
`RULING-311` is the origin charter; `covers-SOW-29` is the stream's own
honest disclosure; this filing is Master's own independent re-
verification and merge, escalating rather than force-resolving the two
items the stream correctly declined to force itself.

— DUCKTYPER Master, 2026-08-19
