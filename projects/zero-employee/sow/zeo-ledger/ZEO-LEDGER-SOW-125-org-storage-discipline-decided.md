---
sow: zeo-ledger
n: 125
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-LEDGER-SOW-124-importer-dryrun-and-operator-answers.md
requested_by: "the operator, 2026-10-10: plan where projects keep what is not organisational memory, under a ruling and discipline; his four answers to artifacts DESIGN-01"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 227eb40a
last_head_work_repo: 227eb40a
open_findings:
  - "DECIDED, the operator's: art-<org> Git repositories for cited artifacts; uncited artifacts leave the tree after 30 days; one tools-<org> repository per org; legacy evidence left in the frozen org repositories and copied when cited"
  - "DRAFTED for signature: RULING-DRAFT-org-storage-discipline-r1, with a transition that keeps a record's own evidence folder flowing into org-* until art-<org> accepts uploads"
  - "NAMED, not relitigated: Git keeps every version, so expiry clears the tree, not storage; growth is bounded at entry by a 50 MiB artifact cap, an uncited quota and yearly shards"
  - "HELD for the operator: create art-<org> and tools-<org> for the four orgs, install the Recorder App on the art- repositories, set each org's uncited quota, sign the ruling"
next_three_acts:
  - "operator: read and sign the ruling draft; create the eight repositories"
  - "ZEO-LEDGER: org-memory DESIGN-02, the kind list reviewed for overlap"
  - "ZEO-LEDGER: the Recorder's submit path, then the live rasahq pilot of documents"
ledger:
  - claim: storage-discipline-recorded-and-drafted
    state: SHIPPED
    commit: this-commit
    check: "none — the operator's decisions recorded in artifacts DESIGN-02 and a ruling draft for his signature; the enforcement in its section 5 is built and tested with the Recorder's artifact routes"
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `HELD` for the operator's signature and repositories · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-125: where non-memory lives, decided

## 1. The operator's answers

| Question (artifacts DESIGN-01 section 6) | Answer |
|---|---|
| The approach | an `art-<org>` Git repository per org, not ZEO-LEDGER's recommended blob store |
| Expiry for uncited artifacts | 30 days |
| Tools repositories | one per org, `tools-<org>` |
| Legacy evidence | left in the frozen org repositories, copied when cited |

## 2. What follows

- **artifacts DESIGN-02 records the decision,** and DESIGN-01 is marked `SUPERSEDED`.
- **RULING-DRAFT-org-storage-discipline-r1 is ready for the operator's signature.**
- **One consequence is named and engineered for, not relitigated.** Git keeps every version in history, so removing
  an uncited artifact clears it from the tree but not from storage. Growth is bounded at entry instead:
  - at most 50 MiB per artifact, under GitHub's 100 MB refusal;
  - a per-org quota for uncited uploads;
  - yearly shards that can be archived whole.
- **A transition keeps seats working.** A record's own evidence folder still flows into `org-*` with it until
  `art-<org>` accepts uploads. Tooling and working output stop at once.

## 3. What the operator does

1. **Read and sign the ruling draft.**
2. **Create, private, in `rodriveracom`:**
   - `art-zeroemployeeorg`, `art-rasahq`, `art-profrodai` and `art-ducktyperai`, with the Recorder App installed
     (contents write only);
   - `tools-zeroemployeeorg`, `tools-rasahq`, `tools-profrodai` and `tools-ducktyperai`.
3. **Set each org's uncited quota.**
