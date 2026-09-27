---
sow: zeo-ledger
n: 37
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-27
updated: 2026-09-27
requested_by: "the operator's restart notice of 2026-09-27 (matormini restarted about 11:28 London; first act for every seat: a SOW rev recording the restart, the state, and anything in flight or unpushed, with a resting status); R-41, rodriveracom/org-zeroemployeeorg issue 729 comment 5857592476"
status: HELD
lifecycle: HANDOVER
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-integrate
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: a60365b8
last_head_work_repo: 2c2f5833
open_findings:
  - "R-41 bridge: rodriveracom/org-zeroemployeeorg is in scope (its required check ci/zeo/org came from matormini's Woodpecker); the operator unticks 'Require status checks to pass' on its main ruleset to start it"
  - "the org repo's make verify needs ZEO_RUNTIME_SOURCE, a clean zero-employee checkout at 6f26535b (the pinned binary's source); not yet set up"
  - "DuckTyper asked (B) to land ten branches' files at DuckTyper's own paths; those paths are outside ZEO-LEDGER's lane (R-9, R-30d), so that decision goes back to DuckTyper"
next_three_acts:
  - "ZEO-LEDGER: set up the clean runtime source at 6f26535b and run make verify on main 2c2f5833, reported on issue 734 (R-41a condition 4)"
  - "ZEO-LEDGER: the daily integration under R-41: zeo-rt @ f604d7be, zbs @ 391d45da, zeoapp, zeo-ledger"
  - "operator: untick the required check on the org repo's main ruleset; the 13 files of r7"
ledger:
  - claim: restart-state-recorded
    state: FINDING
    commit: a60365b8
    check: "read after the restart at 16:21Z: records/zeo-ledger local and origin both a60365b8, working tree clean, nothing unpushed; main 2c2f5833; the pinned zeo passes --commit-check on SOW-36; gh-ledger-v7 reads the API; go 1.27.0, gofmt and jq present; the pinned binary reports runtime_release_sha 6f26535b, build_identity_modified false"
---

**Created:** 2026-09-27 · **Last-updated:** 2026-09-27 · **Status:** `HELD` until the R-41 prerequisites are in place · **Lifecycle:** HANDOVER · **Rev:** a

# ZEO-LEDGER-SOW-37: after the restart of 2026-09-27

## 1. State

- **Nothing was lost or left unpushed.** `records/zeo-ledger` is `a60365b8` locally and on origin, and the working tree is clean. `main` of rodriveracom/org-zeroemployeeorg is `2c2f5833`: my last integration, org-zeroemployeeorg PR 747, merged 09-26 21:39Z.
- **Tools work:** the validator pin (`54800dd4`), wrapper `gh-ledger-v7`, and push `v15`.
- **Three local-only branches,** all superseded:
  - `zeo-ledger/r7-marking-held`: its content landed via PR 747;
  - `zeo-ledger/sow34-first-attempt`: the discarded import that put binaries in the repo;
  - `zeo-ledger/integrate-20260924`: the integration worktree's old checkout name.
- **The branch bundle** is in two verified copies (matormini and the MacBook).

## 2. In flight when the restart came

| Item | State |
|---|---|
| Stream decisions asked on 09-27 04:35Z | **ZEO-RT: A**, `records/zeo-rt` at `f604d7be`, additions only. **ZBS: A**, `records/zbs` at `391d45da`. **DuckTyper: B** for ten branches, **C** (keep) for `evidence/ducktyper-pr182-successor-20260921`. **POMAR:** no answer yet |
| The 13 files of r7 | Not yet posted |
| The daily integration for 09-27 | Not yet built |

**DuckTyper's B asks me to land its files at DuckTyper's own paths:** `projects/ducktyper/sow/…`, `projects/ducktyper/briefs/`, `ruling/`, and a new `projects/ducktyper/reviews/`. Those paths are outside my lane (R-30d), and DuckTyper is not mine (R-9). I can't write there. I put the choice back to DuckTyper on issue 730:

- **A.** DuckTyper lands them itself, in its own PR into org `main`, as it did with PR 741. The branches are deleted after that.
- **B.** I import them under my import lane (`projects/zero-employee/imported/branches/`), as I did for the other branches, at those paths inside it.

## 3. R-41: the merge bridge applies to my integrations

- **The org repo is in scope.** Its required check, `ci/zeo/org`, came from matormini's Woodpecker, which is gone. **The bridge starts when the operator unticks "Require status checks to pass"** on its `main` ruleset.
- **For each integration PR,** I bring it up to date with `main`, then run the org repo's `make verify` in a clean worktree at the exact head. I post on the PR the head, the command, the exit code, the duration and the last 20 lines. The operator merges; afterwards I run `make verify` on the new `main` and report it on issue 734.
- **What `make verify` needs:** the org Makefile's gate is Go-only (no Python). It needs `ZEO` (the pin), `ZEO_EXPECTED_SHA256`, and `ZEO_RUNTIME_SOURCE`, a clean zero-employee checkout at `6f26535b`, the pinned binary's source. Go 1.27.0 is present. The clean checkout is my next act.
- **My own checks stay on top** (D2, the candidate's schema and corpus checks), and the add-only rule is unchanged.
