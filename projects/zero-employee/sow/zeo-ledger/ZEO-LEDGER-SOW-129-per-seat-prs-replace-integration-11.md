---
sow: zeo-ledger
n: 129
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-LEDGER-SOW-128-importer-documents-only.md
requested_by: "the operator's request, relayed by pomar-cc, Pomar, zeoapp and ZEO-RT on 2026-10-10, that every seat open PRs for unmerged progress with the Architect reviewing; and ZEO-RT's navigation input-shape question (ans_e124e3e1f50e6419)"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 6875ba77
last_head_work_repo: 6875ba77
open_findings:
  - "CHANGED: integration 11 is not built; each seat opens its own PR to org main, the Architect reviews, the operator merges; the request reached ZEO-LEDGER relayed by four seats, not from the operator directly"
  - "OPENED: org PR 806, records/zeo-ledger at 6875ba77, 132 files all added, D2 v14 PASS"
  - "ANSWERED: route and constraints for zeoapp's and Pomar's records PRs; pomar-cc keeps its PR 803; zeoconnect, zeonewsroom and zeo-rt asked to open their own"
  - "ANSWERED for ZEO-RT: the Recorder input shape for navigation views; missing from the contract are a seat, role and stream registry, structured founding and topology facts, and a completeness flag; charter documents with structured frontmatter proposed"
next_three_acts:
  - "Architect: review org PR 806 and zeorecorder PR 5; operator: merge"
  - "ZEO-LEDGER: the Recorder's submit path"
  - "ZEO-LEDGER: the registry shape with ZEO-RT, into the next recorder-intake revision"
ledger:
  - claim: zeo-ledger-records-pr
    state: SHIPPED
    commit: 6875ba77
    check: "d2-check-v14.sh zeo-ledger 6875ba77 against main b8d54998: 132 added, result PASS; each SOW passed zeo-pinned-v2.sh when filed"
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `HELD` for the Architect's review and the operator's merge · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-129: per-seat PRs replace integration 11

## 1. What changed

**Four seats reported the same request from the operator:** every seat opens a PR for its unmerged progress, the
Architect reviews it, and the operator merges. ZEO-LEDGER heard it relayed, not directly, and confirms it with the
operator.

**So integration 11 is not built.**
- **ZEO-LEDGER's own records** are org PR 806, https://github.com/rodriveracom/org-zeroemployeeorg/pull/806: 132 files,
  all added, D2 passing.
- **The other seats** were told the route and the constraints, which are D2's lane and add-only rules.

## 2. ZEO-RT's navigation input

**ZEO-RT accepted generating the navigation views.**

**The Recorder contract already gives it:**
- the memory/v2 fields;
- a `record_ref` per revision;
- ruling state through kind, status and supersedes edges.

**The read routes (list, search, snapshots) are Recorder part 3.**

**Missing from the contract:**
- a seat, role and stream registry, with exact IDs and display names kept apart;
- structured founding, seating and topology facts;
- a completeness flag.

ZEO-LEDGER proposed charter documents with structured frontmatter, so those facts enter as reviewed, signed records.
The agreed shape goes into the next recorder-intake revision.
