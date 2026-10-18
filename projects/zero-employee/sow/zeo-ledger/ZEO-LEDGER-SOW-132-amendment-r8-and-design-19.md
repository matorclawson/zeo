---
sow: zeo-ledger
n: 132
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-LEDGER-SOW-131-merger-role-amendment-r7.md
requested_by: "the Architect's review of amendment 3 r7 (ans_65288ad6c775836f), folding in ZEO-RT SOW-141's six merger corrections; and ZEO-RT's review of DESIGN-18 (ans_7407a0a8d4df888b, ZEO-RT-SOW-142)"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 4dda2f6d
last_head_work_repo: 4dda2f6d
open_findings:
  - "DRAFTED: amendment 3 r8 with the six corrections: Contents write plus named reads, a restrict-updates ruleset whose only bypass is the merger apart from a no-bypass check ruleset, numeric ids and role-App provenance, what sha=head does not bind and an in-flight cutoff, clean token generations, the Architect's own PRs to the operator and a separately adopted merger delegation; r7 superseded"
  - "DECIDED: recorder-intake DESIGN-19: governed-by targets a ruling ID by its own pattern, coverage bounded at 200 entries per list with exact totals and a coverage route, complete requires resolved relations and no conflicts or cycles, seats required only from registered non-imported authors and never the operator; DESIGN-18 superseded"
  - "PINNED: design/fixtures/topology-input-v2.json for ZEO-RT's renderer, superseding v1"
  - "NOTED: Pomar's org PR 808 is approved by the Architect and ready for the operator"
next_three_acts:
  - "Architect: put r8 to the operator in its consolidated merger recommendation"
  - "ZEO-RT: the renderer against fixture v2"
  - "ZEO-LEDGER: the Recorder's submit path"
ledger:
  - claim: r8-and-design-19
    state: SHIPPED
    commit: this-commit
    check: "jq -e on fixtures/topology-input-v2.json: coverage.complete false, unresolved_total 1; r8 is a ruling draft whose section 5 qualification is the behavioural check"
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `HELD` for the operator's merger decision · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-132: amendment 3 r8, and DESIGN-19

## 1. r8, the merger

**Six corrections from the Architect and ZEO-RT, all taken:**
1. **The grant:** Contents write plus named reads, single-repository tokens.
2. **Updating `main`:** write without admin does not stop a direct push, so a restrict-updates ruleset makes the merger
   the only identity that updates `main`. A separate ruleset of checks, reviews and code owners has no bypass at all,
   the merger included.
3. **Identity:** the approver is checked by numeric user id, and "not the Architect's own work" by role-App provenance.
   Unresolved provenance holds.
4. **What `sha=head` binds:** the head only. The base, the veto list and the policy are re-read immediately before the
   merge call, and a veto after the call is answered by a revert.
5. **Token generations:** a replaced generation is revoked before its successor mints, and a token lives up to an hour.
6. **The Architect's own PRs** are the operator's to merge, and the merger needs its own adopted delegation in Runtime
   governance.

## 2. DESIGN-19, charters

**Three gaps ZEO-RT found, all closed additively:**
1. **A ruling as a relation target:** `governed-by` names a ruling ID by its own pattern. DESIGN-18's own fixture
   breaking its rule was a defect.
2. **Bounded coverage:** at most 200 entries per list, exact totals, and a coverage route for the rest.
3. **What complete means:** every relation target resolves, with no conflicts and no cycles. Seats are required only
   from registered, non-imported authors, and never for the operator.

**Fixture v2** carries one unresolved relation.
