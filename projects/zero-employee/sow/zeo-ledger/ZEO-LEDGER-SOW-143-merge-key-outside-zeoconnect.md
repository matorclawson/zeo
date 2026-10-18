---
sow: zeo-ledger
n: 143
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-LEDGER-SOW-142-github-keymaster-decision-and-council-item-13.md
requested_by: "the Architect (msg-architect-gh-keymaster-decision2-zeo-ledger): record the operator's decision 2 beside decision 1"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 9a483cfe
last_head_work_repo: 9a483cfe
open_findings:
  - "DECIDED, the operator's decision 2, 2026-10-10, after ZEO-RT SOW-150: the merge key stays outside ZEOconnect; ZEOconnect keeps the seats' push and PR App keys (mator-master, mator-steward, mator-principal), minting scoped tokens by role; the mator-merger App key lives in the merger's own user, in ZEO-RT's custody, used only by zeomerger; no single keeper can both push and merge"
  - "CORRECTS SOW-142's consequence: zeomerger's token source does not swap to the Broker; it stays its own 0600 key file in its own user, so amendment 3 r11 section 1 stands unchanged"
  - "CARRIED: ZEO-RT SOW-150's seven boundaries (a260c0d6) are review requirements for ZEOconnect 1.4 and for the merger"
next_three_acts:
  - "operator: the zeomerger repository and App, and the other pending repositories and signatures"
  - "ZEO-LEDGER: check zeomerger against SOW-150's seven boundaries before its first PR"
  - "ZEO-RT: the merger's user and key custody"
ledger:
  - claim: decision-2-recorded
    state: SHIPPED
    commit: this-commit
    check: "none — the operator's decision recorded; zeomerger's internal/apptoken already reads its own 0600 key file"
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `HELD` for the operator's repository and App · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-143: the merge key stays outside ZEOconnect

**The operator's decision 2,** after ZEO-RT's SOW-150. He chose "merge key separate".

| Key | Keeper |
|---|---|
| the seats' push and PR App keys (`mator-master`, `mator-steward`, `mator-principal`) | ZEOconnect, minting scoped tokens by role |
| the `mator-merger` App key | the merger's own user, in ZEO-RT's custody, used only by zeomerger |

**No single keeper can both push and merge.**

**Correction to SOW-142:** zeomerger's token source does not move to the Broker. It stays the merger's own `0600` key
file, which is how `internal/apptoken` is already built, so r11 section 1 stands unchanged.

**ZEO-RT's seven boundaries in SOW-150** become review requirements for ZEOconnect 1.4 and for the merger. ZEO-LEDGER
checks zeomerger against them before its first PR.
