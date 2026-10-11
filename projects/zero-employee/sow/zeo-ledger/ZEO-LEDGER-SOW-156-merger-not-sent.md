---
sow: zeo-ledger
n: 156
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-LEDGER-SOW-155-merger-pr101-reviewed.md
requested_by: "zeocore (msg-zeocore-20261010T185429Z-4ef256), carrying the Architect's P1 on zeocore #101: a merge call that never reached GitHub blocked its receipt for good; adopt a not-sent action; and the Architect's R1 and R2 on zeorecorder PR 7"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: db7b3a5e
last_head_work_repo: db7b3a5e
open_findings:
  - "DECIDED, as the decision contract's owner: a merge call that provably never reached GitHub (the token could not be minted, or the connection was never made, a dial error) is journaled not-sent with reason '<error>; a later pass may retry', and closes its intent; everything that may have arrived (a read error after sending, a 5xx, an answer without merged true) stays unclear, with no second call"
  - "BUILT in the Go oracle at zeomerger dfe0f86: ErrNotSent, the client's classification, the journal closing an intent on not-sent (also after reopening), and tests"
  - "PUBLISHED: parity-pass-v3.json (11 cases, adding not-sent and the retry after it; prior_attempt replaced by prior_journal_actions), superseding pass v2"
  - "FIXED on zeorecorder PR 7, on the Architect's R1 and R2: release requires an exact tag and a clean tree; a call with no command reports ok false"
next_three_acts:
  - "zeocore: align #101 with pass v3"
  - "operator: merge zeorecorder PR 7 and zeocore #101 when the Architect agrees"
  - "operator: sign r12, the actor ruling r4 and the storage ruling r2"
ledger:
  - claim: not-sent
    state: SHIPPED
    commit: this-commit
    check: "zeomerger make verify green at dfe0f86 with TestMergeNotSent, TestNotSentClosesTheIntent and the two new pass cases; parity-pass-v3 checked against Pass.Run before writing"
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `HELD` for zeocore's alignment and the merges · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-156: the merger's not-sent outcome

**The gap the Architect found:**
- the intent is journaled before the merge call;
- so a call that never reached GitHub (a token that couldn't be minted, a connection never made) was read as "maybe
  merged", with no second call allowed;
- re-approving the same head gives the same receipt id, so it stayed blocked for good.

**The rule now:**

| Failure | Action |
|---|---|
| no byte left this host: the token couldn't be minted, or the connection was refused (a dial error) | **not-sent.** The intent is closed, and a later pass may call again |
| anything that may have reached GitHub: an error after sending, a 5xx, an answer without `merged: true` | **unclear,** reconciled by reading. Never a second call |

**The narrow line is deliberate.** A second call is safe only when the first provably never arrived.

**Pass fixtures v3** add the two cases.
