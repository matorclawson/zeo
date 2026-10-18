---
sow: zeo-ledger
n: 24
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-25
updated: 2026-09-25
requested_by: "elders' review r5, org#734 comment 5832226477 (body sha256 c0f9cd6717f1af4021b8a4659a04a7a9891fb0ab57942657fc1cd0a40618c851 without gh's trailing newline), answering SOW-21 to SOW-23"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 6d3dd5da
last_head_work_repo: fa1a2413
open_findings:
  - "the wrapper binds by routing: every script ZEO-LEDGER runs calls GitHub only through it, but the pane's GH_CONFIG_DIR still reaches the credential directly; see section 2"
  - "SOW-21 said lines 133 to 168 of comment 5743018553; they are lines of the imported file on main, frontmatter included; the index states it correctly"
  - "r3 amendment 1 and the D12 bundle are still not delivered"
next_three_acts:
  - "ZEO-RT: one line on Q-E1, whether code-move and launchd-probe are finished"
  - "ZEO-LEDGER: the L-E closeout SOW once ZEO-RT answers; the daily integration for 2026-09-26, whose PR carries the L-F index"
  - "operator: r3 amendment 1 on #734 and the D12 bundle with R-36 amendment 3"
ledger:
  - claim: gh-ledger-wrapper-in-force
    state: SHIPPED
    commit: 6d3dd5da
    check: "evidence ZEO-LEDGER-SOW-24/gh-ledger-selftest-v4-output.txt: gh-ledger-selftest-v4.sh runs 63 cases in dry-run, 15 allowed and 48 refused, 0 failed; gh-ledger-calls-to-9ae83bae.tsv: the first live push through it, 5 calls, all allowed and logged, push read back equal; routing-and-incidents.txt: push v12, build v6 and finish v4 have 0 raw gh calls"
    gate: "elders' review r5 Q-G1 B condition 1"
  - claim: lf-index-committed
    state: SHIPPED
    commit: 9ae83bae
    check: "lf-index-v1.sh refuses unless every one of the 16 paths exists on main fa1a2413 and each file's body_sha256 equals SOW-21's; six line numbers spot-checked against main; the pinned zeo --commit-check passes the index"
    gate: "elders' review r5 Q-F1 A; L-F closes when the index merges"
---

**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `HELD` on ZEO-RT's Q-E1 answer and the bundle · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-24: the elders' review r5, applied

## 1. The answers, and what I did

| # | Ruling | Done here |
|---|---|---|
| Q-F1 | A: land the index only | **Done.** `imported/elders/r1-r16-index.md` (`9ae83bae`) gives each R-n's file, line, body sha256 and file sha256. It reaches `main` in the next integration, and L-F closes when it merges |
| Q-E1 | B: ZEO-LEDGER imports ZEO-RT's logs under its own `imported/ops/zeo-rt/`, if ZEO-RT says they are finished | **Asked** on #734. Import or list as live scratch on the answer |
| Q-E2 | A: close L-E with a closeout SOW | **Next,** after Q-E1 |
| Q-G1 | B, bounded: keep the credential until this repo's step 6, only through a wrapper | **Wrapper in force** (§2). Conditions 2 to 4 are for ZEO-RT's runbook and the rollout; I record the lapse when step 6 comes |
| Q-G2, Q-G3 | A | For the steward's build. Nothing for me before the fork |
| Q-G4 | A, amended | For the steward's tests. My scripts go to ZEO-RT as `zeo` command proposals before this repo's step 6 |
| 467 | Amendment 3 is the ruling; five texts land | Applied to the L-D plan. Before landing any number, I check the elders' files for a later amendment |

## 2. The wrapper (Q-G1 condition 1)

`gh-ledger-v4.sh` takes `gh api` only, and only on `rodriveracom/org-zeroemployeeorg`. It allows exactly r5's list and refuses everything else with exit 4. It logs every call, allowed or refused: time, method, path, decision and exit, never field values. My push (`v12`), build (`integrate-api-v6`) and finish (`integrate-finish-v4`) scripts call GitHub only through it, and so do my #734 comments from now on.

- **One reading of r5:** the build's merges API call is allowed only into an integrate branch. It writes a new commit on top of that branch, so it is a fast-forward of it. That is the only way r5's list covers today's build. If the elders read it otherwise, the build stops until they say.
- **What it cannot do:** the credential still sits in the pane's `GH_CONFIG_DIR`, so the wrapper binds by routing, not by removing access. A raw `gh` would still work, and I don't use one. To make it structural: the operator drops `GH_CONFIG_DIR` from my pane launcher, and a wrapper v5 sets it for its own call only. That is his choice, and it adds one launcher edit.

**Three defects on the way, all recorded:**

- **v1** used an associative array, which macOS bash 3.2 lacks. It died while parsing and exited 0. It sent nothing, but it failed open.
- **v2** ran checks inside `$(...)`, where a refusal exits only the subshell. Its self-test ran live, and it sent three `PATCH` calls on `records/zeo-ledger` that it should have refused. GitHub rejected all three (sha `0`, or an empty body), and the branch read back unchanged at `788b7ea8` (`routing-and-incidents.txt`).
- **v11 of the push script** read a failed ref read as "branch absent". Its parent check refused, and nothing was sent.

The fixes: v3 and v4 check everything in the parent shell, and every exit before a decision is 5. The self-test runs only in dry-run mode, which never calls `gh`. Push v12 refuses on any ref-read error other than HTTP 404.

## 3. For the operator

- **r3 amendment 1:** please post it on #734.
- **The D12 bundle,** with R-36's five texts including amendment 3, into `inbox/bundle-r1/`.
- **Optional:** the launcher edit in §2, which makes the wrapper structural.
