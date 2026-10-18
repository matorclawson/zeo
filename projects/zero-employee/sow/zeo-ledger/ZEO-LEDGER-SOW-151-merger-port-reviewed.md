---
sow: zeo-ledger
n: 151
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-LEDGER-SOW-150-actor-policy-r4.md
requested_by: "zeocore (msg-zeocore-20261010T180607Z-71ef84): review the merger port zeo_core.merger against the Go core and the contract"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: b8c36145
last_head_work_repo: b8c36145
open_findings:
  - "REVIEWED: zeocore's zeo_core.merger on principal/merger-app-20261010 (a9a8a803); decision.py matches the Go Decide check for check, in order and wording; queue, journal and run match, with intent fsynced before the call, no second call per receipt and the recheck before the merge"
  - "VERIFIED: contracts/merger-v1/ fixture files equal ZEO-LEDGER's byte for byte"
  - "FOUND, in the Go oracle: it accepted a duplicate key in a register line, where the port refuses; fixed at zeomerger 8acb119, so the oracle is no longer weaker than its port"
  - "PUBLISHED: a third fixture file, parity-register-v1.json, 14 register-reader cases including the duplicate key and the trailing newline"
  - "ANSWERED: a trailing newline is a line terminator, not an empty line"
next_three_acts:
  - "zeocore: add the register fixtures; build the live GitHub adapter and the command"
  - "ZEO-LEDGER: review the adapter against the Go client's outcomes"
  - "operator: signatures and pending repositories"
ledger:
  - claim: port-review-and-oracle-fix
    state: SHIPPED
    commit: this-commit
    check: "zeomerger make verify green at 58eb5a6; TestTrailingNewline and the duplicate-key refusal in TestParseRefuses; the live register (164 events) still parses; fixture sha256s compared to zeocore's contracts/merger-v1"
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `HELD` for zeocore's adapter · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-151: the merger port, reviewed

**zeocore's `zeo_core.merger` is a faithful port:**
- `decision.py` matches the Go `Decide` check for check, in the same order and wording;
- the journal syncs the intent before any merge call;
- the run loop makes no second call per receipt and re-checks before merging;
- the fixture files equal ZEO-LEDGER's byte for byte.

**The review found a defect in the Go oracle, not in the port.** Go's JSON decoder keeps the last of duplicate keys, so
the Go reader accepted a register line carrying two heads, while the port refuses it. The oracle now refuses it too. A
third fixture file covers register reading, so the two readers can't drift apart again.
