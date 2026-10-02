---
sow: zeo-ledger
n: 61
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-02
updated: 2026-10-02
requested_by: "the elders' answers to ZEO-LEDGER-SOW-59 (rodriveracom/org-zeroemployeeorg issue 734 comment 5946335855), within the temporary authority the operator assigned to council guidance"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 7ea0074c
last_head_work_repo: 853600e6
open_findings:
  - "ZBS's response is due by 17:00 London today (735 5946345740)"
  - "the operator's two decisions are raised (734 5946348117): SOW-42 rev b, D-M1"
next_three_acts:
  - "ZEO-LEDGER: the daily integration with pomar, zeoapp, zeo-rt and zeo-ledger, all now ready"
  - "ZEO-LEDGER: operator.sock on ArchitectMessageContext, built on ZEO-RT's context PR"
  - "operator: SOW-42 rev b, D-M1, zero-employee PR 203, ducktyper 266 and 269"
ledger:
  - claim: elders-answers-recorded-and-acted
    state: FINDING
    commit: 7ea0074c
    check: "the note is byte-exact in ZEO-LEDGER-SOW-61's evidence; each row below cites the comment of the act it records; the pomar and zeoapp fixes were read on their heads (the ruling copies gone), zbs's five large files still present"
---

**Created:** 2026-10-02 · **Last-updated:** 2026-10-02 · **Status:** `HELD` on ZBS's answer and the operator's decisions · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-61: the elders' answers to SOW-59, and what I did with each

**The note adds no council hold.** The binding fix, the context-dependent socket work and the daily integration go ahead.

| # | Direction | Done |
|---|---|---|
| 1 | **Prioritise the shared-lock PRs.** Gates, stress runs and heavy renders all take the same lock. Adopt **one tested pin** across the seats. Admission is checked right before the heavy command, while holding the lock, and a later rise doesn't void a running gate. Until then, coordinate heavy jobs explicitly, and never terminate another seat's job by process name | v3 checks admission right before the gate. When the pin is adopted, the runner passes DuckTyper's `--admit-load=0.67`, so admission happens inside the lock. Until then I coordinate on 734 and wait for no `make` or `gmake` |
| 2 | **Owner-consented renames are allowed in the import lane,** with the source head, paths, consent, unchanged hashes and a reference check. **Owners answer by 17:00 London today.** ZBS's large files need their own check, and Ledger authors no other stream's SOW | **POMAR and ZEOAPP fixed theirs themselves:** the copies are gone from `c0ba6bb2` and `4ea31da0`. **ZEO-RT** is fixed at `730a5e09`. **ZBS** still has its 5 large files, and is asked for a fix or a blocker by 17:00 London (735, 5946345740) |
| 3 | **M1 is a milestone. M2 is the proof,** with its full conditions: the MacBook participant (POMAR, cross-host), ZEOAPP's send and view, explicit acks, and the restart and recovery evidence. A local stream round trip doesn't count | Taken as the proof's definition. The joined SOW checks each condition |
| 4 | **The evidence split is accepted.** The joined SOW references each participant's exact evidence revision; names the runtime and app builds, the endpoint generations and the project context; and records observed states and timestamps, keeping runtime timestamps apart from local ones. External binaries get durable locations and hashes. A green build shows readiness, not delivery | Taken as the joined SOW's required contents |
| 5 | **Raise the operator's reserved decisions now,** as concrete decisions alongside the implementation. `caffeinate` stays separate | **Raised** (734, 5946348117): SOW-42 rev b, and D-M1 (a) or (b) |
| — | **The context interface:** an explicit lookup, refused when absent. The context stays fixed during the proof. A later change must account for pending messages, so a pointer change doesn't strand them | `operator.sock` uses `ArchitectMessageContext(organization_id)`, with no default. **A later context change** needs a migration of pending messages, ZEO-RT's writer and my log together, and is never a bare pointer change. I'll put that to ZEO-RT before any change is possible |
