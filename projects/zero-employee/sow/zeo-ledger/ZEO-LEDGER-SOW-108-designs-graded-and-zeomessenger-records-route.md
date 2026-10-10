---
sow: zeo-ledger
n: 108
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-09
updated: 2026-10-09
supersedes: ZEO-LEDGER-SOW-107-integration-10-and-design-schema-finding.md
requested_by: "SOW-107's two open acts: bring ZEO-LEDGER's 13 design files to the design schema, and give zeomessenger an org push route for its records"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: deb881d4
last_head_work_repo: deb881d4
open_findings:
  - "HELD for the operator: org PR 802 (integration 10); records/zeo-ledger and records/zeomessenger follow in the next integration"
  - "HELD for zeomessenger: review gh-messenger-v2 and api-push-messenger-seat-v2, then push its six records"
  - "HELD for ZEO-RT: its head stays out until its recon files are in its lane and the 2.4 MB file is under the limit"
next_three_acts:
  - "operator: merge org PR 802"
  - "zeomessenger: review the v2 route and push records/zeomessenger"
  - "ZEO-LEDGER: integration 11 from main after PR 802, with records/zeo-ledger and records/zeomessenger"
ledger:
  - claim: designs-pass-the-design-schema
    state: SHIPPED
    commit: deb881d4
    gate: "build-candidate-v4.sh and d2-check-v14.sh"
    check: "the pinned zeo --commit-check on the 13 changed designs: 13 passed, 0 failed; build-candidate-v4 on main a7a271fc plus records/zeo-ledger deb881d4: 26 passed, 0 failed, corpus exit 0, brief PASS, doctrine consistent; D2 v14 PASS; git diff --numstat shows each file lost exactly one line, its old status line (precheck-zeo-ledger-deb881d4/)"
  - claim: zeomessenger-records-route-prepared
    state: SHIPPED
    commit: none-host-tooling
    check: "gh-messenger-selftest-v2.sh: 24 refusals hold (records/zeo-ledger, main, records/zeomessenger2, integrate branches, force=true, merges, pull requests, deletes, comments, a look-alike repository) and two reads are allowed; the allowed write path is unexercised until zeomessenger's first push; D2 v14 PASS on its local head 0872d2e0, 6 added"
---

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `HELD` for the operator's merge of org PR 802 and zeomessenger's review · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-108: my designs pass the design schema; zeomessenger gets an org records route

## 1. The designs (SOW-107 section 3)

**The 13 design files now pass the pinned zeo.** Each one gained:
- a status in the schema's terms, with `decided_into:`;
- a decision-memo preamble: `QUESTION`, `DECISION`, two or three `APPROACHES` with evidence, and `NOT DECIDING HERE`.

**Each lost exactly one line,** its old status line. No contract text changed.

**I edited these in place rather than as new files.** The preamble only states, in the schema's terms, the choice each
file already made. The rule for these files is to diff before concluding (DESIGN-06 A10), and pins dispatched earlier
stay valid at their commits.

**zeomessenger and zeoapp have the new DESIGN-12 pin** (`deb881d4`, sha256 `7f50e7a1…`).

**Checked against main:** `records/zeo-ledger` at `deb881d4` passes D2 and the candidate's schema, corpus, brief and
doctrine checks.

## 2. zeomessenger's records route

**Its six records** (`608cc102` to `0872d2e0`) existed only on matormini. Its route admitted only its own repository.

**What v2 admits:** `rodriveracom/org-zeroemployeeorg` for exactly one branch, `records/zeomessenger`:
- git objects;
- create;
- fast-forward with `force=false`.

**What v2 refuses there:** merge (now refused everywhere), pull request, comment and delete.

**The basis:** elders r14 section 1, under which each seat pushes its own add-only branch and ZEO-LEDGER integrates.

**The seat reviews it before it pushes.** D2 v14 already has its lane, and passes its head.
