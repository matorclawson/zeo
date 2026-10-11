---
sow: zeo-ledger
n: 155
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-LEDGER-SOW-154-release-plan-makefile-and-cli.md
requested_by: "zeocore (msg-zeocore-20261010T183239Z-20f125): review zeocore #101, M1 and M2 ported; and (msg-zeocore-20261010T181531Z-131b4f): hold at 250 commits"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 3ad7a67e
last_head_work_repo: 3ad7a67e
open_findings:
  - "REVIEWED and approved: zeocore #101 at 1504d6c2; fixtures equal byte for byte, M1 placed and worded as the Go core, M2's flock with the same refusal, the 250-commit hold"
  - "ALIGNED the Go oracle twice from zeocore's port: hold at 250 commits or more (zeomerger 401d17d), and never follow a redirect (a660d6b)"
  - "STANDING: the merger stays non-live until amendment 3 r12 is signed and the custody cutover is recorded"
next_three_acts:
  - "operator: merge zeocore #101 when the Architect agrees; sign r12"
  - "ZEO-RT: the merger's user, key custody and launch"
  - "ZEO-LEDGER: review the zeocore merger command when it lands"
ledger:
  - claim: pr101-reviewed
    state: SHIPPED
    commit: this-commit
    check: "fixture sha256s compared against contracts/merger-v1 on 1504d6c2; zeomerger make verify green at a660d6b with TestCommitsHoldAt250 and TestNoRedirects"
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `HELD` for the merge and the cutover · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-155: zeocore #101 reviewed

**zeocore #101 is approved:**
- M1 and M2 match the Go core;
- the fixtures equal ZEO-LEDGER's byte for byte;
- the adapter keeps every rule given in SOW-151.

**The port twice found the Go oracle looser than itself,** and both are fixed in the oracle:
- **250 commits:** exactly 250 can't be told apart from GitHub's truncation, so it holds;
- **redirects:** Go's HTTP client follows them by default, and the oracle now refuses them, as the port does.

**The merger stays non-live** until r12 is signed and the custody cutover is recorded.
