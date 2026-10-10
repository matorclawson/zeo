---
sow: zeo-ledger
n: 128
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-LEDGER-SOW-127-kind-list-adopted.md
requested_by: "the operator's decisions of 2026-10-10 (SOW-124 to SOW-127), applied to the importer"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: rodriveracom/zeorecorder
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeorecorder-rules
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 32219a85
last_head_work_repo: 872427a
open_findings:
  - "SHIPPED for review: zeorecorder PR 5, the importer's rules under DESIGN-02's eleven kinds and the documents-only decision, stacked on PR 4"
  - "DECIDED: importer DESIGN-02; importer DESIGN-01 marked SUPERSEDED"
  - "MEASURED: across the four orgs, 9,108 documents for mem-, 25,900 artifacts left in place, 1,516 excluded, 105 listed"
next_three_acts:
  - "operator: merge zeorecorder PR 4, then PR 5; sign the storage ruling r2"
  - "ZEO-LEDGER: the Recorder's submit path, enforcing the eleven kinds"
  - "ZEO-LEDGER: integration 11"
ledger:
  - claim: importer-rules
    state: SHIPPED
    commit: zeorecorder@872427a
    gate: make verify
    check: "make verify in zeorecorder-rules all ok; TestClassify covers every rule, TestKindsAreClosed asserts each folder maps to one of the eleven kinds, TestBuild covers lifecycle folding and the four classes"
  - claim: dry-runs-under-new-rules
    state: FINDING
    commit: this-commit
    check: "evidence/zeo-ledger/importer-DESIGN-02/dryrun-*-report.md from the tool at 872427a, binary sha256 in tool.txt"
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `HELD` for the operator's merges and the storage ruling · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-128: the importer takes documents only

**zeorecorder PR 5,** https://github.com/rodriveracom/zeorecorder/pull/5, applies every decision of the day to the
importer's rules. importer DESIGN-02 states them.

| Across the four orgs | Files |
|---|---|
| documents for mem-, in the eleven kinds | 9,108 |
| artifacts left in the legacy archive, copied to art- when cited | 25,900 |
| excluded: tooling, configuration, navigation, tmp | 1,516 |
| listed for a human | 105 |

**76 of the listed files are rasahq's old relay JSON.**

**The write (P3) follows the storage ruling's signature.** The Recorder's submit path comes first.
