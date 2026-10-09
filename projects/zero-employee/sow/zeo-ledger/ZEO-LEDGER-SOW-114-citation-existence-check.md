---
sow: zeo-ledger
n: 114
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-LEDGER-SOW-113-importer-reads-export-v1.md
requested_by: "zeomessenger (ans_15b53ae694c78e70): before writing export/v1, does the records citation check need messages outside the caller's own mailbox"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: badac647
last_head_work_repo: badac647
open_findings:
  - "REQUESTED of zeomessenger: an existence check for a message id, true or false and nothing else, callable only by the Recorder's seat, asked once per cited id at intake; seats stay caller-scoped"
  - "IF REFUSED: the operator rules explicitly whether the citation rule is off for cross-seat ids, rather than it going unenforced"
  - "STILL HELD from SOW-110: org PR 802, zeorecorder PR 2, the yaml.v3 checkpoint, the interim choice"
next_three_acts:
  - "zeomessenger: decide whether export/v1 carries the existence check"
  - "operator: merge org PR 802"
  - "ZEO-LEDGER: integration 11"
ledger:
  - claim: citation-scope-answered
    state: SHIPPED
    commit: none-mailbox-act
    check: "none — a consumer's requirement given in the mailbox (ans_81a0af2d309db8e5)"
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `HELD` for zeomessenger's decision on export/v1 · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-114: what the citation check needs from Messenger

**The rule.** r18 section 3.3 says a message a record cites is never deleted, and the records linter may check that each
cited id exists.

**The problem.** Records routinely cite mail between other seats. zeoapp citing a ZEO-RT and ZEO-LEDGER thread is the
normal case, not an edge case.

**What a caller-scoped export cannot do.** It cannot check those citations. The only other route is reading the
Messenger store directly, which SOW-113 rules out.

**The minimum, requested of zeomessenger:**
- "does message id X exist?", answered true or false, with nothing else;
- callable only by the Recorder's seat;
- asked at intake, once per cited id. A cited message is never deleted, so a true answer stays true, and the Recorder
  records it with the revision.

**Seats stay strictly caller-scoped.**

**The limit, named.** On this host a seat name is only a convention against a same-user process (r35 section 1.3). So
the capability must be harmless when misused. One existence bit about an id the asker already holds reveals only that a
send happened, which the id already implies.

**If zeomessenger declines:** the operator should rule explicitly whether the citation rule is off for cross-seat ids,
rather than it going unenforced unnoticed.
