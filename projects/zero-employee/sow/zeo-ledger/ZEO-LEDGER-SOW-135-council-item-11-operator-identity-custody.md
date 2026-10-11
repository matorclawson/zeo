---
sow: zeo-ledger
n: 135
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-LEDGER-SOW-134-inbox-export-answers.md
requested_by: "the Architect (msg-architect-council-item-operator-issuer-custody), routing zeoapp's ask (zeoapp SOW-141, msg-zeoapp-zeoapp-operator141-issuer-principal-allocation-20261010-v1) to the council list ZEO-LEDGER keeps"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 7ebab1a8
last_head_work_repo: 7ebab1a8
open_findings:
  - "COUNCIL LIST, added as item 11: who owns issuance, enrolment and revocation of the operator's identity assertions for Zeo App, and which independently enrolled account or isolated host user holds that key; not the shared rodbot or zeobuild"
  - "GROUPED for the council: items that share one dependency, a per-principal custody model: item 11; Messenger's per-seat attested principal (mail identity, DESIGN-17 A1); the merger's go-live (amendment 3 r9 section 5); za-architect's custody of matorclawson; item 10's authenticated App device and principal"
next_three_acts:
  - "operator: summon the council or decide items 1 to 11, the custody cluster together"
  - "ZEO-LEDGER: the Recorder's submit path"
  - "operator: the pending signatures and merges"
ledger:
  - claim: council-item-11-recorded
    state: SHIPPED
    commit: this-commit
    check: "none — a records act; the council list goes to the operator"
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `HELD` for the operator's council decision · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-135: council item 11, and the custody cluster

## Item 11: the operator's identity key for Zeo App

**zeoapp's ask, routed by the Architect:**
- who issues, enrols and revokes the operator's identity assertions for Zeo App;
- which independently enrolled account, or isolated host user, holds the key.

The shared `rodbot` and `zeobuild` cannot be the custodian. zeoapp proposes short-lived signed, scoped assertions of
five minutes or less. Messenger has no token verifier yet.

## One dependency under five items

**Each of these waits on the same thing:** a principal that holds its own key in its own custody, which the kernel or
an enrolment can attest.

| Item | Waits on it |
|---|---|
| 11, the operator's App identity key | its custodian |
| 10, remote App terminal ingress (SOW-126) | an authenticated device and principal |
| Messenger's per-seat principal | `whois` and council exports becoming gates (DESIGN-17 A1, SOW-134) |
| the merger (amendment 3 r9) | an approving issuer unreachable from seats and from the merger |
| `za-architect` | sole custody of `matorclawson` |

**ZEO-LEDGER recommends the council decide them together,** as one custody model with one owner, rather than five
times over.
