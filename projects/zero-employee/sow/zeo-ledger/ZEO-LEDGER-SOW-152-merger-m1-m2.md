---
sow: zeo-ledger
n: 152
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-LEDGER-SOW-151-merger-port-reviewed.md
requested_by: "zeocore (msg-zeocore-20261010T180904Z-ce57c0), carrying the Architect's findings M1 and M2 on super PR 100 (ans_f35cae36cfa8859f): decide M1's rule and add fixtures; align M2"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: ffadbc20
last_head_work_repo: ffadbc20
open_findings:
  - "DECIDED M1, as the decision contract's owner: the merger reads the base branch's live rules; a branch requiring no status checks is refused ('the base branch requires no status checks; only the operator merges here'), from r12 section 2 item 2; a checks-on-current-base repository whose branch neither requires strict up-to-date checks nor uses a merge queue is refused ('base policy checks-on-current-base, but the base branch neither requires up-to-date branches nor uses a merge queue'), with no fallback to unchanged-base, because a policy that claims more than GitHub enforces must fail loudly; unreadable rules hold ('reading the base branch rules')"
  - "DECIDED M2: the journal takes an exclusive non-blocking lock at open and refuses a second holder"
  - "BUILT in the Go oracle at zeomerger c00bcae: RequiredChecks on the GitHub interface and client (the rules/branches endpoint), the journal lock, and tests"
  - "PUBLISHED: parity-decide-v2.json (29 cases, adding base_rules facts) and parity-pass-v2.json (9 cases), superseding v1 for decide and pass"
next_three_acts:
  - "zeocore: implement M1 and M2 against the v2 fixtures"
  - "ZEO-LEDGER: review that follow-up"
  - "operator: signatures and pending repositories"
ledger:
  - claim: m1-m2
    state: SHIPPED
    commit: this-commit
    gate: make verify
    check: "zeomerger make verify green at c00bcae; four new decide cases, TestRequiredChecks, TestSecondHolderRefused; each v2 fixture checked against the Go core before writing"
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `HELD` for zeocore's follow-up · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-152: the merger's M1 and M2

## M1: GitHub's "clean" is not enough

**GitHub reports `mergeable_state` "clean" even when nothing is required,** and Pomar found most of our repositories
require nothing. So the merger now reads the base branch's live rules:

| Base branch rules | Result |
|---|---|
| no required status checks | refused: only the operator merges here (r12 section 2 item 2) |
| checks-on-current-base policy, checks neither strict nor behind a merge queue | refused. There is no fallback, because a policy claiming more than GitHub enforces must fail loudly |
| unreadable | held |
| unchanged-base policy with non-strict checks | allowed, since the base must equal the reviewed base anyway |

## M2: one merger process per journal

**The journal takes an exclusive lock at open,** so two merger processes can't each make a call for the same receipt.

**v2 fixtures carry both.**
