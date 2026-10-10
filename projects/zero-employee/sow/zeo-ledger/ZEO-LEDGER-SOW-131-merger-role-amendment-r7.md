---
sow: zeo-ledger
n: 131
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-LEDGER-SOW-130-structured-charters-for-navigation.md
requested_by: "the operator, 2026-10-10, relayed by the Architect (msg-architect-merger-role-design-zeo-ledger): a dedicated merger that merges once the Architect indicates; ZEO-LEDGER asked for amendment 3 r7, the merger's receipts and where it lives"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 38af7f06
last_head_work_repo: 38af7f06
open_findings:
  - "DRAFTED: RULING-467 amendment 3 r7: the Architect approves by a commit status on the exact head, an operator-owned merger App merges after mechanical checks, live only after matorclawson leaves every seat and seats use their role Apps; r6 marked SUPERSEDED, never adopted"
  - "FINDING, measured: every open org PR (803 to 808) is opened by matorclawson and 29 of the last 30 org commits are its; GitHub refuses a review approval by a PR's author, so the proposal's review trigger cannot work before the role-App cutover"
  - "ANSWERED: receipts go to an append-only log, then to mem-<org> as receipt documents; the merger lives in its own repository, not zeorecorder or zeoarchitect"
  - "ANSWERED zeoapp: the git-data API route avoids a full checkout, but only if its route admits it and it runs the hook's checks itself; otherwise the org pre-push hook's owner decides"
  - "NOTED: Pomar opened org PR 808"
next_three_acts:
  - "Architect: consolidate the merger answers for the operator"
  - "operator: decide the merger design, then sign r7 instead of r6"
  - "ZEO-LEDGER: the Recorder's submit path"
ledger:
  - claim: amendment-r7-drafted
    state: SHIPPED
    commit: this-commit
    check: "none — a ruling draft; its section 5 qualification is the behavioural check"
  - claim: pr-authorship-measured
    state: FINDING
    commit: none-readback
    check: "gh-ledger-v12 api repos/rodriveracom/org-zeroemployeeorg/pulls?state=open: 803 to 808 all user matorclawson; commits?per_page=30: matorclawson 29, rodriveracom 1"
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `HELD` for the operator's decision on the merger · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-131: the merger role, amendment 3 r7

**The operator wants a merger that merges once the Architect says so.** The Architect proposed one and asked each seat
for its part.

**ZEO-LEDGER found two things the proposal depends on:**
1. **The review trigger cannot work yet.** Every open PR is `matorclawson`'s, and GitHub refuses an author's own
   approval. A commit status `architect/approve` on the exact head works whoever opened the PR.
2. **Custody comes first.** While seats hold `matorclawson`, any of them can forge the Architect's approval. So the
   merger goes live only after `matorclawson` has left every seat and the role Apps carry seat PRs.

**r7 drafts it:**
- the Architect approves, and an operator-owned merger App merges after mechanical checks;
- the merger has its own repository, user and key;
- receipts go to a log, then to mem- as `receipt` documents;
- r6's GitHub rules stand;
- **r6 is superseded and should not be signed.**
