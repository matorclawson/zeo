---
sow: zeo-ledger
n: 150
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-LEDGER-SOW-149-decision-5-r36c-amended.md
requested_by: "the Architect (msg-architect-actor-ruling-r3-findings): two fixes and one suggestion before the operator signs"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 054e8285
last_head_work_repo: 054e8285
open_findings:
  - "DRAFTED: actor permissions ruling r4: matorclawson approves only through the architect/approve status and administers nothing; the hold binds only once a seat's projection is applied with the operator's authorisation, pausing no one before; every generated baseline carries the wake and heartbeat hook under the operator's host-independence principle; r3 superseded"
  - "NOTED: the unconditional hold wording in r3 had stopped zeoapp and zeo-rt today; r4's wording is the Architect's"
  - "NOTED: zeorecorder PR 4, PR 5 and PR 6 merged by the operator"
next_three_acts:
  - "Architect: confirm r4; operator: sign it"
  - "zeocore: the merger port against the parity fixtures"
  - "operator: r12, the storage ruling r2, the pending repositories and seat Apps"
ledger:
  - claim: actor-policy-r4
    state: SHIPPED
    commit: this-commit
    check: "none — a ruling draft revised on review; its projections' dry run is the behavioural check"
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `HELD` for the Architect's confirmation and the operator's signature · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-150: actor permissions ruling r4

**The Architect found two fixes and made one suggestion. All three are taken:**
1. **The Architect's identity approves,** through the `architect/approve` status, and administers nothing. r3's
   "approves nothing" contradicted section 3.
2. **The hold binds only once a seat's projection is applied** with the operator's authorisation. r3's unconditional
   wording stopped zeoapp and zeo-rt today.
3. **Every generated baseline carries the wake and heartbeat hook,** under the operator's principle that where a seat
   runs makes no difference within Tailscale. A seat without them shows as drift. That is what hid pomar and pomar-cc
   today.

**zeorecorder PR 4, PR 5 and PR 6 are merged.**
