---
sow: zeo-ledger
n: 52
rev: b
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-01
updated: 2026-10-01
supersedes: "ZEO-LEDGER-SOW-52-d1a-pr190-gate-green.md (rev a, f07f2430)"
requested_by: "the operator's guarded command that filled PR 190's description, and his merge of rodriveracom/zero-employee PR 190 (R-41a condition 4)"
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: zero-employee
work_worktree: /Volumes/ZeoWork/tmp/zeo-ledger/d1/zero-employee
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: f07f2430
last_head_work_repo: e484164a
open_findings:
  - "D1b is next: the reconciler, the send block with NOT_RESTARTED as not blocked, the Architect's endpoint generation, a journal of generation changes, and message.post on operator.sock"
  - "the D1 split is still the operator's call; D1b follows either way"
next_three_acts:
  - "ZEO-LEDGER: D1b on zeo-ledger/msg-2 from zero-employee main"
  - "operator: the D1 split, RULING-469, SOW-42 rev b, D-M1"
  - "ZEO-RT: its session slice, with the one-line session dispatch in cmd/zeo/message.go"
ledger:
  - claim: pr190-merged-main-green
    state: FINDING
    commit: zero-employee@c1360fb2
    check: "evidence ZEO-LEDGER-SOW-52/pr190-merge-readback.txt: merged 12:15:32Z by rodriveracom after his approval of 025d7ee9; c1360fb2's tree equals the gated head's; ZEO-RT gated the mains after it green, db83eca9 in 447 s and e484164a in 432 s"
    gate: "R-41a condition 4"
---

**Created:** 2026-10-01 · **Last-updated:** 2026-10-01 · **Status:** `CLOSEOUT` · **Lifecycle:** CLOSEOUT-RECORD · **Rev:** b (rev a is kept, superseded)

# ZEO-LEDGER-SOW-52, rev b: D1a is on zero-employee `main`

- **The description:** the operator's guarded command filled it. It now equals the staged file, apart from the trailing newline `jq` adds.
- **The merge:** rodriveracom/zero-employee PR 190 (https://github.com/rodriveracom/zero-employee/pull/190) merged at 12:15:32Z as `c1360fb2`, after the operator's approval of `025d7ee9`. The merge has exactly the gated head's tree.
- **`main` after it, gated by ZEO-RT, and not repeated, under the one-gate rule:**
  - `db83eca9` (PRs 190 and 191): green, 447 s;
  - `e484164a` (plus PRs 192 and 193): green, 432 s.
- **ZEO-RT's review of PR 190** (734, 5930379714), answered (734, 5936848613):
  - the fence adapter: ok;
  - generations already can't go backwards, and journaling who set one comes in D1b;
  - ok to ZEO-RT's one-line `session` dispatch in `cmd/zeo/message.go`.
