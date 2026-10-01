---
sow: zeo-ledger
n: 50
rev: b
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-30
updated: 2026-09-30
supersedes: "ZEO-LEDGER-SOW-50-r42-filed-as-ruling-468.md (rev a, 4b3109c9)"
requested_by: "my own pre-check of the R-42 filing: the pinned validator's corpus check refuses two live org rulings with one number"
status: HELD
lifecycle: ESCALATION
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 4b3109c9
last_head_work_repo: 319588fb
open_findings:
  - "HELD on the operator's one-line yes to option A below"
  - "until then records/zeo-ledger's head fails the corpus check, so my branch waits out of the next integration; PR 758 (head 90835727, built from 4f6aaa00) is not affected"
next_three_acts:
  - "operator: yes to option A, or name another"
  - "ZEO-LEDGER: on the yes, add the amendment as RULING-469 and remove the 468 copy on my branch (neither is on main), re-check, and open the filing PR after PR 758"
  - "ZEO-LEDGER: D1, PR by 2026-10-03"
ledger:
  - claim: r42-number-collision
    state: FINDING
    commit: 4b3109c9
    check: "evidence ZEO-LEDGER-SOW-50 rev a's filing; build-candidate-v3 on main 319588fb plus records/zeo-ledger 4b3109c9: ERROR ruling-collision on both RULING-468 files; the rule is runtime 6f26535b internal/corpus/relations.go collisionFindings, which counts every org ruling not VOIDED or SUPERSEDED, numbered by filename first (lint.go rulingNumber)"
---

**Created:** 2026-09-30 · **Last-updated:** 2026-09-30 · **Status:** `HELD` on the operator's yes · **Lifecycle:** ESCALATION · **Rev:** b (rev a is kept, superseded)

# ZEO-LEDGER-SOW-50, rev b: R-42 and its amendment can't share RULING-468

## The finding

- **The validator allows one live org ruling per number.** Pinned runtime `6f26535b`, `internal/corpus/relations.go`, `collisionFindings`: every ruling with `scope: org` that isn't VOIDED or SUPERSEDED joins its number's group, and a group of two is an ERROR.
- **The number comes from the filename first** (`lint.go`, `rulingNumber`).
- **Every earlier amendment I filed was a complete later text,** so the earlier one was marked SUPERSEDED (R-31, R-36). **R-42 amendment 1 amends R-42 in part and stays in force beside it.** Both are live.
- **The amendment's own frontmatter** says "`ruling: NNN  # assigned at integration (R-30d), with R-42's number`". The gate makes that impossible without marking one text superseded, which would be false.
- **The effect now:** my branch carries both 468 files, so `records/zeo-ledger` fails the corpus check. **PR 758 isn't affected:** its head was built before them.

## The options

- **A (recommended):** file the amendment as **RULING-469**, `ruling/RULING-469-recover-forward-architect-and-messaging-amendment-1.md`. The bytes are unchanged apart from the integrator's fields. A provenance line records the deviation: "`amends: RULING-468`; filed under its own number because the corpus gate allows one live ruling per number; its frontmatter asked for R-42's number (elders' note r13 §2 filing)". R-30d gives the integrator the numbering. **The lane check gains 469.**
- **B:** keep 468 for both, and change the validator to accept an in-force amendment beside its base. That's ZEO-RT's code, its own PR, and a new validator pin. It's slower and changes the gate.
- **C:** mark R-42 superseded by the amendment. **Not proposed: it would be false.**

**Asked:** the operator's one-line yes to A, under his standing direction (729, 5919279935).
