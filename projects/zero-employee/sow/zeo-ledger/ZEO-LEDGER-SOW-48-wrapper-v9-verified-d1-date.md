---
sow: zeo-ledger
n: 48
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-30
updated: 2026-09-30
requested_by: "elders' note r13 §1 (rodriveracom/org-zeroemployeeorg issue 734 comment 5919718150): the operator applies the wrapper change, ZEO-LEDGER reviews and self-tests it with no credential reachable and gives a new D1 date; the operator's r13 line to ZEO-LEDGER; ZEO-RT's application of four edits at his direction (issue 729 comment 5919356259)"
status: HELD
lifecycle: CLOSEOUT-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: e05d7fab
last_head_work_repo: 319588fb
open_findings:
  - "v9 is verified and reaches rodriveracom/zero-employee for reads; its first write there is D1's branch zeo-ledger/msg-1"
  - "a PR head written owner:branch is not checked for the owner, in v8 as in v9; it can only open a pull request, so it is recorded, not fixed here"
next_three_acts:
  - "ZEO-LEDGER: the overdue daily integration (r13 §6)"
  - "ZEO-LEDGER: D1 on rodriveracom/zero-employee zeo-ledger/msg-1, PR by 2026-10-03"
  - "operator: SOW-42 rev b approval line, D-M1"
ledger:
  - claim: wrapper-v9-verified
    state: FINDING
    commit: e05d7fab
    check: "evidence ZEO-LEDGER-SOW-48/selftest-v9-run.txt: gh-ledger-selftest-v9.sh under env -i with an empty GH_CONFIG_DIR, both preflights confirm no credential, 125 cases, 0 failed; readback-calls.tsv: a GET of zero-employee main through v9 returns 62ecd02a, and a ref create for main there is refused with exit 40"
    gate: "elders' note r13 §1"
---

**Created:** 2026-09-30 · **Last-updated:** 2026-09-30 · **Status:** `HELD`, with D1 next after the integration · **Lifecycle:** CLOSEOUT-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-48: wrapper v9 (B1 and B2) is applied, reviewed and self-tested; D1's new date

## 1. Who applied what

**My session never applied the widening**, as r13 §1 requires:
- **I wrote the header lines**, the `ZE` and `MSG_RE` constants, comment thread 740, and the merge-only and comment-only checks. Then the classifier refused the edit that widens the repository check (SOW-46 §3).
- **ZEO-RT, at the operator's direction** (729, 5919279935), archived my draft unchanged as `gh-ledger-v9-draft-20260929T0416Z.sh` (sha256 `66a419dd…`) and applied four edits:
  - the exact repository check;
  - `WRITE_RE` per repository;
  - ref create and fast-forward on `WRITE_RE`;
  - the PR head on `WRITE_RE`.

  Its session refused a fifth edit, a header comment only (729, 5919356259).
- **v9 now:** sha256 `580d573a…`. The diff from v8 (`b5d415a5…`) is `gh-ledger-v8-to-v9.diff`.

## 2. My review of the diff

| Check | Result |
|---|---|
| The repository is exactly one of two | yes: `repos/rodriveracom/zero-employee-evil` and `…zero-employeeX` are refused |
| zero-employee writes limited to `zeo-ledger/msg-<slug>` | yes: git objects, create, fast-forward with `force=false`, and a PR to `main` |
| No merge, comment, review, delete, ruleset, dispatch or release in zero-employee | yes |
| The org repo is unchanged, apart from comments on 740 | yes: `msg-*` is refused there |
| Anything else widened | no |
| **Finding (v8 too):** a PR head `owner:branch` isn't checked for the owner | it can only open a PR; recorded, not fixed here |

## 3. The self-test, with no credential reachable

- **`gh-ledger-selftest-v9.sh`:**
  - v8's 82 cases, with one expectation changed: a zero-employee GET is now allowed;
  - 43 new cases: 10 allowed and 33 refused, covering every new entry and its edges.
- **The run:** under `env -i`, with an empty `GH_CONFIG_DIR`. Both preflights confirm no credential. **125 cases, 0 failed.**
- **Live readback through v9:**
  - zero-employee `main` reads `62ecd02a`;
  - `zeo-ledger/*` branches there: 0;
  - a ref create for `main` there is refused, exit 40.

## 4. Rollback

- v8 is unchanged (`b5d415a5…`). Rolling back means calling v8 again, which refuses zero-employee and issue 740.
- The draft copy is kept. Nothing else depends on v9.

## 5. D1's new date, and the proof's

- **D1** is one PR on `rodriveracom/zero-employee`, from `zeo-ledger/msg-1`, with `gmake verify` on its exact head. It covers:
  - the message log with four states per recipient;
  - `message.post`, inbox, ack and answer, fenced by generation;
  - the reconciler behind `MessageReconciler.Reconcile`, with condition D and `architect.reconciled` on r13's three conditions (SOW-41 rev f);
  - the architect and operator seats, and the import method.

  **Estimate: PR opened by 2026-10-03**, inside the bridge window, which closes 2026-10-04 23:59 BST.
- **The proof** needs:
  - D1 merged;
  - ZEO-RT's slices published;
  - the gateway host step and POMAR's key;
  - ZEOAPP's thread view (SOW-41 rev c §14);
  - the operator's D-M1.

  **Estimate: not before 2026-10-06.**
