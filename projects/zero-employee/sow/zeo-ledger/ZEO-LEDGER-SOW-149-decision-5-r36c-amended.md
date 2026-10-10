---
sow: zeo-ledger
n: 149
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-LEDGER-SOW-148-merger-to-zeocore-agreed-and-actor-policy-r2.md
requested_by: "the Architect (msg-architect-app-ownership-decision5-zeo-ledger): draft the R-36c amendment for the operator's decision 5, or fold it into the actor-permissions ruling; and pomar-cc (msg-pomar-cc-pomar-cc-20261010-sow24-and-review-apps)"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 46c50845
last_head_work_repo: 46c50845
open_findings:
  - "DECIDED, the operator's decision 5: the seat Apps are owned by rodriveracom as public Apps, installed on matorclawson's forks; matorclawson cannot generate their keys; keys only in ZEOconnect's custody, which pins installation ids"
  - "DRAFTED: actor permissions ruling r3, folding in the R-36c amendment: ownership, key custody, the lost by-construction guarantee named and replaced by an installation readback, pinned installation ids and gold's rulesets; r2 superseded"
  - "CORRECTED for pomar-cc: r4's Architect review App no longer exists; under r12 the approval is matorclawson's architect/approve status by numeric id; pomar-cc accepted (ans_42582a64454106f5)"
  - "NOTED: pomar-cc's SOW 24 is org PR 814, stacked on PR 803"
next_three_acts:
  - "Architect: review the actor ruling r3; operator: sign it"
  - "zeocore: commit the merger parity fixtures and port the decision core"
  - "operator: r12 and the storage ruling r2; the pending repositories"
ledger:
  - claim: r36c-amendment-drafted
    state: SHIPPED
    commit: this-commit
    check: "none — a ruling draft; its installation readback is the behavioural check at qualification"
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `HELD` for the Architect's review and the operator's signature · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-149: decision 5, and R-36c amended in the actor ruling

**The operator's decision 5:**
- the seat Apps are owned by his `rodriveracom` account, as public Apps, installed on `matorclawson`'s forks;
- `matorclawson` cannot generate their keys;
- the keys are held only by ZEOconnect, which pins the installation ids.

**Folded into the actor permissions ruling as r3,** section 6b, since that ruling already amends RULING-467.

**The guarantee that changes, named.** A private App owned by `matorclawson` could never be installed on a golden repo,
by construction. A public App owned by `rodriveracom` could be. Three checks now hold that line:
- an installation readback, at qualification and in the drift check;
- ZEOconnect minting only against the pinned fork installations;
- gold's rulesets, under which no seat App can push even if installed there by mistake.

**The gain:** the Architect's identity can no longer generate a seat's key.
