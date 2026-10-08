---
sow: zeo-ledger
n: 65
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-02
updated: 2026-10-02
requested_by: "the elders' note of 2026-10-02 18:03Z (rodriveracom/org-zeroemployeeorg issue 734 comment 5958314862) on the socket split, within the temporary authority the operator assigned to council guidance; and the daily integration under the elders' rule"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: zero-employee
work_worktree: /Volumes/ZeoWork/tmp/zeo-ledger/d1/zero-employee
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 6dc450cf
last_head_work_repo: d612fba0
open_findings:
  - "held on ZEO-RT's socket methods and the gate of zeo-ledger/msg-4 at d612fba, then its PR"
  - "org PR 762 waits for the operator's merge; POMAR is out until it restores six files modified in place"
  - "the operator's packet (734 5958585854): SOW-42 rev b, D-M1, Q-R1, Q-R2"
next_three_acts:
  - "ZEO-LEDGER: msg-4's gate and PR; the gate on main after PR 762 merges"
  - "ZEO-RT: the architect.message methods against msg-4, and the runbook draft"
  - "operator: PR 762 and the packet"
ledger:
  - claim: integration-3-pr762
    state: FINDING
    commit: 23cd866f
    check: "evidence ZEO-LEDGER-SOW-65/gate-integration-3-23cd866f.txt: run-gate-v4.sh org on the PR head, exit 0 in 56 s, 12 ok lines, 0 FAIL lines; candidate 54 of 54 per-file checks, corpus 0 errors"
    gate: "R-41a"
  - claim: msg4-relay-corrections
    state: FINDING
    commit: zero-employee@d612fba0
    check: "go test -race ./internal/relay, the service tests and ./cmd/... pass locally on d612fba, including TestAnOldProcessTreeCannotWriteAfterARestart, TestAReplyInheritsItsProjectAndRefusesAnother and TestAReplacementTakesOverARetiredHoldersOpenWork; the full gate is running"
---

**Created:** 2026-10-02 · **Last-updated:** 2026-10-02 · **Status:** `HELD` on ZEO-RT's methods and msg-4's gate · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-65: the socket contract settled, the relay corrections, and today's third integration

## 1. The elders' note of 18:03Z, and what I did with each item

| Item | Done |
|---|---|
| **1:** add `project_id` to post; replies inherit it, and a conflict is refused; define an omitted `to`; no CLI fallback | **`f762c1c`:** a reply inherits the project, and a different one is refused (`message.project_conflict`), as is an unknown target (`message.reply_target_unknown`). Answers inherit too. **The contract is agreed with ZEO-RT** in its 18:18Z version (734, 5958579020; mine 5958579720; ok 5958598145). An omitted `to` means the context's Operator instance, and an ambiguous one is refused. The CLI never falls back to the files |
| **2:** authentication bound to the caller's own generation, with a test of an old process tree after a restart | **The relay's half, `9349d3f`:** a bound sender's post now carries its own generation, fenced like an ack or an answer. **Before this, a post carried no generation at all.** `TestAnOldProcessTreeCannotWriteAfterARestart`: generation 4's post, ack and answer are refused after the restart to 5. **ZEO-RT's half:** resolving the peer to its own generation, and the end-to-end test |
| **3:** ZEO-RT owns the runbook, and Ledger supplies how pending messages are accounted for. Replacement must not wait for a dead instance to answer | **A probe found that replacement stranded work.** After retirement and re-registration, the replacement's inbox was empty, and the retired instance was refused. So the old holder's open messages were kept, but nobody could act on them. **`d612fba`** carries them over at reconcile; the steps are in 5958579720 §3 |
| **4:** D-M1 (a) | in the operator's packet |
| **5:** packet with Q-R1 and Q-R2 | **Posted** (734, 5958585854) |
| **6:** ZBS withdrawn | **Withdrawn** (734, 5958286807); ZBS is in PR 762 |

## 2. Today's third integration: org PR 762
- **Merged into the branch:** ZBS (its five large files moved to the evidence store), ZEOAPP (its file restored) and zeo-ledger.
- **POMAR is left out:** six files that are already on `main` were modified in place. Told on 728 (5958290224).
- **The gate on head `23cd866f`** exited 0. **Ready for the operator's merge.**

## 3. `zeo-ledger/msg-4`
Six commits on `main` `d7589a71`. **They aren't on `main` yet.** Its full gate is running on `d612fba`, and the PR follows once it's green.
