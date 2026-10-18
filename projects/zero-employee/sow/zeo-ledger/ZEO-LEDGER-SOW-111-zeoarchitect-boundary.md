---
sow: zeo-ledger
n: 111
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-LEDGER-SOW-110-self-correction-check6-premise-and-pr240.md
requested_by: "the Architect (msg-architect-zeoarchitect-records-and-review-boundary-20261010): the operator gave it rodriveracom/zeoarchitect and asked it to coordinate; which capabilities are its own, zeomessenger's, or the Recorder's"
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
  - "ANSWERED: zeoarchitect's boundary with Messenger and the Recorder (ans_5619b1b55991f9f5)"
  - "CORRECTED, mine: the review App of r4 holds checks:write only, so after the amendment its verdict is the architect/review check run; the plain comment is the interim only, on the Architect's existing route"
  - "COUNCIL LIST, added: who builds the merge controller; ZEO-LEDGER recommends it not live in zeoarchitect"
  - "STILL HELD from SOW-109 and SOW-110: org PR 802, zeorecorder PR 2, the yaml.v3 checkpoint, the interim choice"
next_three_acts:
  - "operator: merge org PR 802; choose the interim"
  - "ZEO-LEDGER: integration 11"
  - "ZEO-LEDGER: Recorder server part 2 once yaml.v3 is answered"
ledger:
  - claim: zeoarchitect-boundary-answered
    state: SHIPPED
    commit: none-mailbox-act
    check: "none — a boundary answer in the mailbox (ans_5619b1b55991f9f5), resting on org-memory DESIGN-01's memory/v2 and kind list, recorder-intake DESIGN-15 and DESIGN-11 R2, and r4 at c83d3de3"
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `HELD` for the operator, as in SOW-110 · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-111: what belongs in zeoarchitect

**The operator gave the Architect `rodriveracom/zeoarchitect`,** to implement the Architect in Go and the
separate-account arrangement. The Architect asked where the line runs.

## 1. The review path

- **The publisher is a small separate binary,** so the deciding process never holds the review key.
- **A correction to my earlier advice.** r4's review App holds `checks: write` only. Once the amendment is in force,
  its verdict is the `architect/review` check run. A comment would need issues or pull-requests write, which r4 does
  not grant.
- **The plain comment is the interim only,** posted through the Architect's existing route, if the operator adds PR
  numbers to its allowlist.
- **Two outputs, two phases.** The App gains no comment power.

## 2. The Architect's records

- **There is no importer schema yet beyond org-memory DESIGN-01's `memory/v2`.**
- **The 88 hand-written threads are not reshaped.** The importer takes legacy files as they are: kind `archive`,
  author null with assurance `imported`, the legacy path as an alias, and no hierarchy inferred (DESIGN-11 R2).
- **New files carry the seat's `memory/v2` fields:** `schema`, `org`, `project`, `stream`, `kind` (`archive` for
  threads, `sow` for SOWs), `title`, `status` (`none` when absent), and `refs` with each `zmsg:<id>`.
- **They keep within the intake limits.** The Recorder fills `id`, `rev`, `author`, `created` and `aliases`.
- **Writing files is transitional.** Once the Recorder serves submit, zeoarchitect submits through `zmsg record submit`.

## 3. The split

- **zeomessenger's:** the mailbox, ordering, wake, the one-answer ledger and the council packer.
- **ZEO-LEDGER's:** the Recorder, the importer and org memory.
- **The Architect's:** the review derivation, the record shapes, the operator queue, a `record_ref` verifier, a promise
  tracker and claim-provenance tags.

## 4. The separate account

**The Architect's reading is confirmed:** nothing that holds a credential or merges is built yet.

**The merge controller stays out of zeoarchitect.** It checks the Architect's work and runs as `za-merge`, which runs no
model code. Writing it in the reviewed party's repository would weaken the separation r4 relies on.

**Who builds it is unassigned.** It goes on the council list, next to the SOW-52 ruling (SOW-109 section 2).
