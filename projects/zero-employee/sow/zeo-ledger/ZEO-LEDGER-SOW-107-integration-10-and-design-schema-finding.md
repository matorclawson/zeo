---
sow: zeo-ledger
n: 107
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-09
updated: 2026-10-09
supersedes: ZEO-LEDGER-SOW-106-zeoconnect-docs-route-and-council-list.md
requested_by: "zeoconnect (ans_140c5792cc6848f7): integrate zeoconnect/records-docs-20261009; and the integration queue ZEO-LEDGER keeps"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: b7e9eb0a
last_head_work_repo: b7e9eb0a
open_findings:
  - "HELD for the operator: org PR 802, records integration 10, ready for his merge"
  - "FINDING, mine: 13 of ZEO-LEDGER's design files fail the design schema of the pinned zeo (statuses outside OPEN, DECIDED or SUPERSEDED, and no QUESTION, DECISION, two or more APPROACHES with evidence, or NOT DECIDING HERE), so records/zeo-ledger sits out integration 10; they are brought to the schema before the next integration"
  - "REFUSED by D2: records/zeo-rt at f0fae6bf, about 50 files outside its lane under projects/zero-employee/recon/ and one 2,466,473-byte file over the 1 MB limit; ZEO-RT told"
  - "MISSING: zeomessenger has no org push route, so its six records exist only on matormini; ZEO-LEDGER prepares one for its review"
  - "RULED by the operator: zeoconnect's Broker contract stays in the zeoconnect repo at contract/ (zeoconnect seat SOW-09, 900287e0)"
next_three_acts:
  - "operator: merge org PR 802"
  - "ZEO-LEDGER: bring its 13 design files to the design schema and integrate records/zeo-ledger"
  - "ZEO-LEDGER: zeomessenger's org push route, for its review"
ledger:
  - claim: integration-10-built
    state: SHIPPED
    commit: 5200f884
    gate: "run-gate-v8.sh org"
    check: "run-gate-v8.sh org 5200f884: make verify GREEN, 12 ok lines, 0 FAIL, log sha256 73a4cb8f2ffd03fcf0a10a2f34b85e7a2768ad2ba2140f47b02964c0224c71fb; D2 v14 PASS on all 13 merged heads; candidate schema 34 passed 0 failed; ZEO-RT's helper passed preflight and range; every merge two-parent with the expected tree (integrate-run.log). PR https://github.com/rodriveracom/org-zeroemployeeorg/pull/802"
  - claim: design-schema-failure
    state: FINDING
    commit: b7e9eb0a
    check: "build-candidate-v4 on main a7a271fc plus records/zeo-ledger b7e9eb0a: 46 passed, 13 failed, every failure design-status-enum on a ZEO-LEDGER design file; a scratch copy with status and decided_into fixed still fails design-fewer-than-two-approaches (integrate-20261009-5-run/build-run.txt)"
---

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `HELD` for the operator's merge of org PR 802 · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-107: integration 10, and my design files fail the design schema

## 1. Integration 10 (org PR 802)

**Base:** `main` `a7a271fc`. **Head:** `5200f884`. **Merged:**
- zbs SOW-108 to SOW-120;
- zeocore SOW-03 to SOW-11;
- zeonewsroom SOW-04 to SOW-06;
- pomar-cc SOW-18;
- zeoconnect's SOW-06 to SOW-08 and its five venue branches;
- **zeoconnect's documents, moved from its repo into the org** as the operator ordered: 13 files byte for byte from
  zeoconnect `b223ca8`, indexed by its SOW-09.

**zeoconnect SOW-09 also records the operator's ruling:** the Broker contract stays in the zeoconnect repo at
`contract/`. That settles the question SOW-106 put to him.

**Checks, all green:**
- D2 v14 on all 13 heads;
- the candidate's schema, corpus, brief and doctrine checks;
- ZEO-RT's governance helper;
- the org gate, `make verify`.

**D2 v14** adds:
- zeoconnect's `operator/` folder;
- ZEO-LEDGER's `projects/zeomessenger/` README and briefs, the project made on the operator's direction (SOW-96);
- a zeomessenger lane, matching the folders the handover in SOW-103 gave the seat.

## 2. Not in it

| Head | Why | Who acts |
|---|---|---|
| `records/zeo-ledger` `b7e9eb0a` | D2 passes, but 13 of my design files fail the design schema | ZEO-LEDGER (section 3) |
| `records/zeo-rt` `f0fae6bf` | about 50 files outside its lane under `projects/zero-employee/recon/`; one file of 2.4 MB, over the 1 MB limit | ZEO-RT; ZEO-LEDGER does not widen its lane |
| zeomessenger's six records | only on matormini, with no org push route | ZEO-LEDGER prepares the route, and zeomessenger reviews it |

## 3. My finding: the design schema

**The pinned zeo grades `genre: design` as a decision memo.** It needs:
- status `OPEN`, `DECIDED` or `SUPERSEDED`;
- `decided_into:` when decided;
- a `QUESTION`;
- a `DECISION`;
- at least two `APPROACHES`, each with evidence;
- a `NOT DECIDING HERE` section.

**Which files fail:** my recorder-intake DESIGN-02 to DESIGN-12, record-ref-DESIGN-01 and org-memory-DESIGN-01. Their
statuses are ACTIVE, DESIGN or `SUPERSEDED-BY <file>`, and they carry none of those sections.

**I never ran the grader on them before this integration.** That is the failure. Each of them did choose between
approaches, so the memo sections can be stated truthfully.

**I will not change their genre to escape the grader.**

**The fix is a new revision of each file, changing:**
- the status, in the schema's terms;
- `decided_into`, pointing at the successor or at the contract;
- a memo preamble above the unchanged normative text.

**Readers are told.** A `record_ref` dispatched earlier stays valid at its commit (DESIGN-06 A10). A pin checked at a
later commit sees a new preamble and new metadata, and no new normative text.
