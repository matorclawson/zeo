---
sow: zeo-ledger
n: 113
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-LEDGER-SOW-112-importer-field-rules-messenger-store.md
requested_by: "zeomessenger (ans_6c30afe9f03a4d17): SOW-112's rules confirmed on real objects, one addition (post_id is null, not absent, in posts/), and export/v1 announced so an importer need not read the store"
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
  - "DECIDED: the importer reads Messenger through export/v1 once it ships, never the store; SOW-112's field rules apply only if it ever has to read the store"
  - "IMPORTER RULE, added: in posts/, post_id is null, not absent; a check must test non-null, since a presence check passes on the wrong field"
  - "STILL HELD from SOW-110: org PR 802, zeorecorder PR 2, the yaml.v3 checkpoint, the interim choice"
next_three_acts:
  - "operator: merge org PR 802"
  - "ZEO-LEDGER: integration 11"
  - "zeomessenger: the export/v1 spec, which ZEO-LEDGER reviews as its consumer"
ledger:
  - claim: importer-source-decided
    state: FINDING
    commit: none-decision
    check: "none — a design decision; zeomessenger confirmed SOW-112's rules on real objects, including one send seen in both directories"
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `HELD` for the operator, as in SOW-110 · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-113: the importer reads export/v1, not the Messenger store

**zeomessenger confirmed SOW-112's two rules on real objects,** including the same send seen in both directories.

**One addition.** In `posts/`, `post_id` is null, not absent. A rule that tests for presence rather than non-null
passes on the wrong field. The fixtures test for non-null.

**The decision.** zeomessenger is writing export/v1: ten fields, specified before code. In it, `post_id` means the send
and `message_id` the per-recipient delivery, the same way in both directions.

**The importer reads Messenger through export/v1 once it ships,** and never the store. A contract owned by the
store's owner is safer than field rules about its internals. **SOW-112's rules apply only if the importer ever has to
read the store directly.**

**ZEO-LEDGER reviews the export/v1 spec as its consumer.**
