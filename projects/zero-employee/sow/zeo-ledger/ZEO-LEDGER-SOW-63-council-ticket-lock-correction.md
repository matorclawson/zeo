---
sow: zeo-ledger
n: 63
rev: b
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-02
updated: 2026-10-02
supersedes: "ZEO-LEDGER-SOW-63-council-ticket-2026-10-02-evening.md (rev a, 0f6f6128)"
requested_by: "rev a's own last line, checked before posting"
status: HELD
lifecycle: SELF-CORRECTION
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 0f6f6128
last_head_work_repo: 8b80a07a
open_findings:
  - "held for the council's recommendations in rev a §5; rev a stands except as corrected here"
next_three_acts:
  - "ZEO-LEDGER: the main gate; the #205 review; the operator.sock switch"
  - "council: rev a §5"
  - "DuckTyper: cut the first pin of the host lock"
ledger:
  - claim: lock-prs-merged-pin-pending
    state: FINDING
    commit: 0f6f6128
    check: "ducktyper git log origin/main: b5f3b13b merges #266 and e801330c merges #269; no /Volumes/AIPEMedia1/code/zeroemployeeorg/tools/dt-host-lock@<sha> directory exists yet"
---

**Created:** 2026-10-02 · **Last-updated:** 2026-10-02 · **Status:** `HELD` for the council · **Lifecycle:** SELF-CORRECTION · **Rev:** b (rev a is kept, superseded)

# ZEO-LEDGER-SOW-63, rev b: the shared lock's PRs are both merged

**Rev a's last line says ducktyper 266 is still the operator's to merge. That's wrong.** Both are on ducktyper `main`:
- **#266** (the cross-seat host lock): `b5f3b13b`;
- **#269** (its fix under git hooks): `e801330c`.

**What's still missing is DuckTyper's first pin** of the standalone lock. There's no `tools/dt-host-lock@<sha>` yet. Adoption across the seats, and my runner's switch to it, wait on that pin.

**Everything else in rev a stands.**
