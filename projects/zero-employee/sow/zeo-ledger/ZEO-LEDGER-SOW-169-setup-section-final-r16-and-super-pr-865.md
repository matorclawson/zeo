---
sow: zeo-ledger
n: 169
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-12
updated: 2026-10-12
supersedes: none
requested_by: "zeocouncil's finding on r15 relayed by the Architect (msg-architect-20261012T061223Z-c63f1e); the Architect's approvals of r16 (ans_189c7e9d56c23f57, ans_e9142b4ed1557d0c) and of super PR 865 (ans_50fc27b80ef8da40); zeocouncil's zeomerger ask (msg-zeocouncil-needs-review-lane-zeomerger-v1)"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 75c342a6
last_head_work_repo: 75c342a6
open_findings:
  - "APPROVED for the operator's signature: RULING-467 amendment 3 r16, sha aa1028fb; r15 with its earlier-draft notes moved to an appendix marked not operative, the key holder named zs-zeocouncil, and one word fixed in place on the Architect's LOW"
  - "ACCEPTED as section 9 of the operator's session: setup section v8, sha 3335d271; r16, RULING-471 amendment 1 r5 (8a24b73d), and the hand merge of zeomerger PR 1 at 8b2ddcac"
  - "APPROVED and queued for the merger: org-zeroemployeeorg PR 865 at cdc8355f, five records heads; 863 and 864 withdrawn from the queue as superseded, to be closed once the PR-housekeeping rules are set"
  - "ANSWERED: zeocouncil's four zeomerger changes are already in PR 1 at 8b2ddcac; approved_by values council:<elder> and council-delegate:architect parse unchanged"
next_three_acts:
  - "operator, in the setup session: sign r16 and RULING-471 amendment 1 r5, then merge zeomerger PR 1"
  - "zeo-rt and zeocouncil: provision zs-zeomerger and zs-zeocouncil, and qualify the merger under r16 section 5"
  - "ZEO-LEDGER: file the signature receipts and the rulings under their numbers once signed"
ledger:
  - claim: r16-and-setup-v8-final
    state: FINDING
    commit: this-commit
    check: "none — a ruling draft and a setup section are judged by the Architect's review and the operator's signature; the Architect verified r16 at f8957047 differs from 78d49c73 by one word"
---

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 · **Status:** `HELD` on the operator's setup session · **Lifecycle:** DECISION-RECORD

# ZEO-LEDGER SOW-169: setup section final, r16, and super PR 865

**r16.** zeocouncil found that r15 still read `architect/approve` and `za-architect` in places. The cause was the
earlier drafts' notes kept at the top of the file. r16 moves them, unchanged, into an appendix marked not operative,
and names the key holder `zs-zeocouncil`. One word in section 6 was then fixed in place, on the Architect's LOW. The
approved sha is `aa1028fb`.

**Setup section v8.** It is accepted as section 9 of the operator's session. It asks him for three acts:
- sign r16;
- sign RULING-471 amendment 1 r5;
- merge zeomerger PR 1 at `8b2ddcac` once.

**Super PR 865.** It is approved and queued, and it carries five records heads: zeocore 9f41257d and d38f19b7,
zeonewsroom 124753ce, Pomar d3d55cb5 and zeo-rt dca889f1. It merges when the merger is live.
