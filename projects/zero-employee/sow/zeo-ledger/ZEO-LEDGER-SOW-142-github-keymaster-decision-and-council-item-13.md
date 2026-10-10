---
sow: zeo-ledger
n: 142
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-LEDGER-SOW-141-merger-complete-locally.md
requested_by: "the Architect (msg-architect-gh-keymaster-decision-zeo-ledger): record the operator's decision that ZEOconnect is the GitHub keymaster; and (msg-architect-council-item-payments-appinfra): add ZEOCORE-SOW-13 section 5(b) to the council list"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 9bc53d80
last_head_work_repo: 9bc53d80
open_findings:
  - "DECIDED, the operator's, 2026-10-10: ZEOconnect is the GitHub keymaster, holding the GitHub App keys and minting short-lived scoped installation tokens only to principals whose role allows it, with no decision or purview over merging; a role topology in ZEOconnect maps principal to role and role to token scope"
  - "CONSEQUENCES: no pr.merge operation in the Broker; zeomerger stays the only principal given a merge-capable token, behind its pluggable token source; r11 changes only at the swap, in section 1's custody sentence and section 5's readback; no push- or merge-capable token goes to a shared rodbot caller before per-seat principals exist (council item 11)"
  - "COUNCIL LIST, added as item 13: whether payment processors (profrod-site's Stripe and Revolut Merchant) and app-infrastructure secrets (Supabase service role, database URLs) belong in the Broker; zeocore recommends no for app infrastructure and a separate ruling for payments, and the Architect agrees"
next_three_acts:
  - "operator: the pending repositories, App and signatures; summon the council for items 1 to 13"
  - "ZEOconnect and zeocore: the GitHub connector and the role topology"
  - "ZEO-LEDGER: push zeomerger and the twelve staged repositories once they exist"
ledger:
  - claim: keymaster-decision-recorded
    state: SHIPPED
    commit: this-commit
    check: "none — the operator's decision and a council item recorded"
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `HELD` for the operator's repositories and the council · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-142: ZEOconnect as GitHub keymaster; council item 13

## 1. The operator's decision

**In his words:** "i agree that zeoconnect should be the keymaster and have no decision or purview over merging,
zeoconnect only hands out keys to allowed seats, in zeoconnect we will need some topology with roles such that it knows
who has access to what".

**So:**
- **ZEOconnect holds the GitHub App keys** and mints short-lived, scoped installation tokens only to principals whose
  role allows it. A role topology maps principal to role, and role to repositories, permissions and branch prefix.
- **There is no merge decision in the Broker.** zeomerger stays separate, the only principal given a merge-capable
  token, through its pluggable token source. The approval stays the Architect's, under r11.
- **r11 changes only at the swap:** section 1's custody sentence, and section 5's readback of the Broker grant.
- **No push- or merge-capable token goes to a shared `rodbot` caller** until per-seat principals exist (council item 11).

**It matches ZEO-LEDGER's answer** (ans_9105a4ba379269cd): the Broker as custodian, not decision layer. ZEO-LEDGER's
earlier "keep GitHub out of the Broker" (to zeocore) meant custody under shared callers. That gate stands, inside this
decision.

## 2. Council item 13: payments and app infrastructure in the Broker

**ZEOCORE-SOW-13 section 5(b), org PR 812:** are payment processors (profrod-site's Stripe and Revolut Merchant) and
app-infrastructure secrets (Supabase service role, database URLs) in the Broker's scope?

- **zeocore recommends no for app infrastructure,** and a separate ruling for payments.
- **The Architect agrees:** app infrastructure is the deployed app's configuration, and payments are effects with their
  own risk class.
