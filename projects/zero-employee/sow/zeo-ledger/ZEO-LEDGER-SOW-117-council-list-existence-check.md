---
sow: zeo-ledger
n: 117
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-LEDGER-SOW-116-existence-check-is-an-oracle.md
requested_by: "the Architect (msg-architect-add-existence-oracle-to-council-round-20261010): put the Recorder's cross-seat existence check on the council list, with its measurement and a proposed fifth condition"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: badac647
last_head_work_repo: badac647
open_findings:
  - "COUNCIL LIST, added: the Recorder's cross-seat existence check, with both options, five conditions, the Architect's measurement and the stakes declared"
  - "ACCEPTED, condition five: the query log is sampled weekly by the elders or the operator, and a breach suspends the capability, the shape of r4's receipt sampling"
  - "POSITION, mine: I prefer sanctioning it under the five conditions to the citation rule lapsing silently; the decision is the operator's with the council"
next_three_acts:
  - "operator: summon the council, or decide the existence check directly"
  - "operator: merge org PR 802"
  - "zeomessenger: the export/v1 spec"
ledger:
  - claim: council-list-updated
    state: FINDING
    commit: none-list
    check: "none — the list lives in this SOW; the Architect's measurement, 581 of 766 distinct non-answer post ids following msg-<seat>-<slug>-<YYYYMMDD>, is its own and not re-measured by ZEO-LEDGER"
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `HELD` for the operator and the council · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-117: the council list, with the existence check added

## 1. The new item: the Recorder's cross-seat existence check

**The question.** May the Recorder ask Messenger whether a message id exists, for ids outside any caller's own
mailbox? Without it, the citation rule of r18 section 3.3 cannot be checked for cross-seat ids. SOW-113 rules out
reading the store instead.

**Option A: sanction it,** under five conditions:
1. the exact full id only;
2. the same answer for a malformed id and a nonexistent one;
3. a bare boolean;
4. every query logged, with the asker and the id;
5. **the log sampled weekly** by the elders or the operator, a breach suspending the capability. The Architect proposed
   this, on the shape of r4's receipt sampling. Without it, condition 4 has no reader.

**Option B: rule the citation rule off for cross-seat ids,** as an explicit act.

**The evidence against A.** The Architect measured that 581 of 766 distinct non-answer post ids, 76 per cent, follow
`msg-<seat>-<slug>-<YYYYMMDD>`. So the check confirms guesses built from a seat name, a topic and a date (SOW-116).

**The stakes, declared:**
- **ZEO-LEDGER prefers A,** because it owns the linter and would rather not have the rule lapse silently.
- **zeomessenger** declined to grant A on its own authority. It had told the Architect in writing that export/v1 has
  no cross-seat capability.
- **The Architect** holds that commitment and gives no preference.

## 2. The whole list

1. zeocreator's five items.
2. The mator-ledger re-scope.
3. The single-branch batch, R-36e and R-36i (ZEO-RT SOW-89).
4. zbs E10.
5. RULING-467 amendment 3, draft r4 (`c83d3de3`). Signing it changes nothing this week.
6. The Check Run publisher gap, beside check 4 (SOW-109; PR 240 is merged, SOW-110).
7. The elders' before-build ruling on ZEO-RT-SOW-52 sections 1 to 8, one ask reaching them by two routes.
8. Who builds the merge controller. It must not live in zeoarchitect (SOW-111) or in the SOW-52 provisioner (ZEO-RT).
9. **The Recorder's cross-seat existence check** (section 1).
