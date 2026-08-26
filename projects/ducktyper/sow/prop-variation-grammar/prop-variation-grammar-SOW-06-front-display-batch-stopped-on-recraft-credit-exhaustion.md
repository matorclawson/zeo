---
sow: prop-variation-grammar
project: ducktyper
n: 6
rev: f
schema_rev: 17
incarnation: 20260824-world-prop-variation
created: 2026-08-24
updated: 2026-08-24
supersedes: e
requested_by: "operator directive 2026-08-24"
status: BLOCKED
lifecycle: HANDOVER
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: matormini-01
last_head_sow_repo: 43421b4
last_head_work_repo: 43421b4
issue_first: true
done_when: "operator replenishes or explicitly reauthorizes Recraft credits, then a successor resumes only the uncompleted candidates with a fresh remaining-budget ledger"
restaufwand: 1
next_three_acts:
  - "Operator reviews the completed roboarm-small front-display evidence and decides whether it merits later conversion."
  - "Operator restores Recraft credit capacity or directs a different provider/budget disposition."
  - "A successor re-enumerates the five uncompleted candidates and resumes from source anchors only; it does not repeat the completed candidate."
ledger:
  - claim: first-fresh-candidate-completed-and-screen-bound-frozen
    state: READY-FOR-EYES
    check: "partial-contact-sheet-before-credit-stop.png and provenance-and-cost.json show roboarm-small-screen-front-v2 source/result/difference, alpha; frozen-display-region.json fixes {x:0.42,y:0.07,w:0.28,h:0.18} against result SHA 094360d533048879463a73fee4173d9262e4d8550f95cd808919e95610605c2a"
    gate: "operator visual review"
  - claim: second-candidate-stopped-on-external-provider-credit-limit
    state: BLOCKED-OUTSIDE-SCOPE
    check: "run command returned POST /v1/images/removeBackground 400 {code:not_enough_credits} during roboarm-tilted-screen-front-v2; its raw-provider-quarantine.png is preserved and no retry was sent"
    gate: "provider response artifact and command log"
  - claim: remaining-fresh-scope-was-not-silently-skipped
    state: VERIFIED
    check: "no result directories exist for standing-double-front-v2, standing-single-front-v2, tars2-front-display-v2, or zeppelin-front-display-v1; source anchors were not sent after the stop"
    gate: "artifact enumeration"
  - claim: existing-approved-zeppelin-remains-untouched
    state: VERIFIED
    check: "no zeppelin-front-display-v1 directory exists and no DuckTyper live asset/registry file changed"
    gate: "artifact and git-diff inspection"
---

# SOW-06 — Explicit front-display batch stopped on Recraft credit exhaustion

**Created:** 2026-08-24 · **Last-updated:** 2026-08-24 · **Status:** BLOCKED

## Exact stop condition

SOW-05's fresh six-candidate batch began in the committed order. `roboarm-small-screen-front-v2`
completed its generation and background removal. `roboarm-tilted-screen-front-v2` generated a raw
candidate, then Recraft rejected its background-removal request with:

`POST /v1/images/removeBackground 400 {"code":"not_enough_credits","message":""}`

This is an external credit condition, not a prompt or local-processing failure. Per the pre-filed
stop rule, the process stopped immediately: no retry, no local substitute, and no calls for the
remaining four candidates. The raw second candidate is quarantined for audit only; it is not a
transparent, review-ready candidate.

## Completed evidence

The only fully complete new result is available for operator review at:

`/Users/rodbot/Documents/SA_Media/tmp/world-prop-front-display-batch/20260824175701/partial-contact-sheet-before-credit-stop.png`

It is a strong front-facing screen result: the articulated arm remains recognizable, while its
cream screen is large, orthographic, blank, and unobstructed. Its measured inner-screen region is
frozen only for the exact review candidate hash in:

`roboarm-small-screen-front-v2/frozen-display-region.json`

That freeze is not a registry promotion and expires if the art changes. All raw/source/result/proof
files remain in the same `SA_Media/tmp` batch root.

## Uncompleted remainder

No call was made for:

- `standing-data-display-double-column-1x1.svg`
- `standing-data-display-single-column-1x1.svg`
- `tars2-data-display-1x1.svg`
- `zeppelin-1x1.svg`

`tars-data-display-1x1.svg` remains the explicit `tars-front` exclusion. A future resume must
re-price and re-file the remaining ledger; it may not call the completed source again by default.

## Required checkpoint

This stream is blocked until the operator restores Recraft credits or directs another provider/budget
path. There is nothing safe to retry against a 400 credit rejection. When unblocked, the new
successor must preserve the scope and no-promotion boundary from SOW-05.

