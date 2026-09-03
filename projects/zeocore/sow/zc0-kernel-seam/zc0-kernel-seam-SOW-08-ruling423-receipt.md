---
sow: zc0-kernel-seam
project: zeocore
n: 8
rev: 8
schema_rev: 17
created: '2026-09-03'
updated: '2026-09-03'
supersedes: zc0-kernel-seam-SOW-07-step-three-ps-guarantee-hardened-ruling423-positive-control.md
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
issue_first: true
requested_by: "zc0-kernel-seam#7"
resolved_by: "ruling: RULING-423"
done_when: "This revision closes the loop RULING-423 opened against SOW-06/07's vacuous-pass finding, citing the ruling back so resolved_by-ghost cannot fire and a future reader can walk SOW to ruling and back."
restaufwand: 1
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-zcm6-r422
work_repo: zeocore
work_worktree: /private/tmp/zc0-step3-keychain
branch: stream/zc0-kernel-seam/step3-keychain
last_host: rodbot
last_head_sow_repo: e2a176900194da7eaf13929de7c8873573b8535f
last_head_work_repo: 5757dcac20dbb0ff702c5e66a1d5145484eeaf01
ledger:
  - claim: ruling423-cites-sow06-vacuous-pass-finding-and-this-revision-closes-the-receipt
    state: CLOSEOUT
    commit: self
    check: "RULING-423 (projects/zeocore/ruling/RULING-423-...md) names zc0-kernel-seam#6 in requested_by, citing the vacuous ps-instrument finding SOW-06/SOW-07 carry. This revision's resolved_by names the ruling back, per authoring/sow-authoring-SKILL.md's resolved_by closure convention, so the disposition and its receipt land together."
    gate: "none - a citation closure, not a behavioral claim. The remediation itself is SOW-07's ledger, gated by make verify-full and independently re-run by Master; unchanged by this revision."
---

# ZC0-KERNEL-SEAM SOW-08 — RULING-423 receipt

**Created:** 2026-09-03 · **Last-updated:** 2026-09-03 · **Status:** `CLOSEOUT`

Filed by Master (zeocore) zcm6. Closes the citation loop only; no code, no new claim.

## What this closes

RULING-423 ("a negative result is inadmissible from an instrument not shown, in the
same run, to produce a positive") cites `zc0-kernel-seam#6` as the SOW carrying the
vacuous-pass finding it governs — SOW-06's `ps`-instrument defect, remediated in
SOW-07. The ruling could not commit until SOW-06/07 were on main (a ghost citation
otherwise), and once they landed the corpus's `resolved_by` receipt discipline
required this closing revision before the ruling itself could commit.

This is that revision. `resolved_by: "ruling: RULING-423"` is the receipt.

## Nothing else changes

SOW-07's remediation stands as filed and gated. This SOW makes no new claim about the
code, the test, or the transport. Its only job is to let RULING-423 land without a
`resolved_by-ghost` finding, and to give a future reader a citation to walk from either
document to the other.
