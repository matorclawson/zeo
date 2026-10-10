---
sow: zeo-ledger
n: 139
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-LEDGER-SOW-138-merger-core-built-locally.md
requested_by: "the Architect (msg-architect-queue-spec-v2-for-zeomerger): build against QUEUE-SPEC-v2, which folds in ZEO-RT SOW-148; whether r10 cites it is ZEO-LEDGER's call"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: rodriveracom/zeomerger
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeomerger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 9871a5c3
last_head_work_repo: 39ca521
open_findings:
  - "BUILT locally, at zeomerger 39ca521: plan mode until cutover, a reviewed base policy per repository, a re-read of the register and approval immediately before the call, a durable intent journal (0600, synced, a damaged journal refused) before any call, and reconciliation by reading with never a second call per receipt"
  - "DRAFTED: amendment 3 r11 aligned with QUEUE-SPEC-v2; r10's moved-base rule was too loose and is replaced by a reviewed per-repository policy; r10 superseded"
  - "HELD for the operator: the zeomerger repository and App; nothing is pushed or credentialed"
next_three_acts:
  - "ZEO-LEDGER: the GitHub client, an offline plan command and the service loop"
  - "operator: create the repository and App; sign r11"
  - "ZEO-RT: the merger's user, key custody and launch"
ledger:
  - claim: merger-queue-v2
    state: SHIPPED
    commit: zeomerger@39ca521
    gate: make verify
    check: "make verify in zeomerger: gofmt, go vet, go test -race all ok; tests cover plan mode, both base policies and a missing one, an approval withdrawn before the call, a status removed before the call, no merge call without a durable intent, a lost answer reconciled both ways with no second call across passes, and the journal's reopen and damage refusal"
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `HELD` for the operator's repository, App and signature · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-139: the merger on QUEUE-SPEC-v2, and amendment 3 r11

**The Architect's QUEUE-SPEC-v2 adds four things,** from ZEO-RT's reading. All are now in the merger:
1. **The register is advisory until cutover,** so the merger plans and never calls merge until it is configured live.
2. **A moved base is allowed only where checks prove the new combination.** Each repository's policy is reviewed:
   checks on the current base, or an unchanged base.
3. **Immediately before the call,** the register and the approval are read again.
4. **A durable intent comes before any call,** and one receipt never gets a second call. A lost answer is settled by
   reading.

**r11 brings the ruling into line.** r10's "a moved base sha alone does not void the approval" was looser than v2's
condition, so r11 replaces it with the reviewed per-repository policy. It also states the journal and no-second-call
duties.
