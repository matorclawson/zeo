---
sow: runtime-bridge-supervisor
rev: ah
n: 34
schema_rev: 17
project: zero-employee
genre: sow
seat: AGENT
incarnation: 997add45
resume_cost: 0
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 33
status: HELD
lifecycle: DESIGN-MEMO
issue_first: true
requested_by: "Master (PID 93826): concrete Scope 2 grounding, re-verified on app-side bytes, explicitly not a reprioritisation -- Scope 1's commissioned implementation stays first. Recorded here rather than acted on, per that explicit instruction"
binds: []
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 721013da
last_head_work_repo: 60b134150cae1deec226db2767435ad4c6d19022
open_questions:
  - id: q30-effect-receipt-not-joined-to-decision
    status: OPEN
    text: "Named this rev as a required extension, not assumed to exist: there is no link from delivery.PullRequestReceipt to ActionDecision. Authority receipt (ValidateEffect to BindingReceiptID), work admission (AdmitPacket to ActionRelease/organization.Receipt), and effect receipt (delivery.PullRequestReceipt) are three separate objects; without this join, spend cannot be attributed back to the decision that authorized it. Not this stream's to build unilaterally -- named for Scope 2's own owner."
  - id: q31-outcomeid-is-principals-fork
    status: OPEN
    text: "The OutcomeID proposal (four new fields on ActionDecision plus a by-outcome head index) is a shared-interface change and Principal's own fork, not settleable between seats. This stream will not design against it as decided and will not implement any part of it. Scope 2's own contract may name it as a dependency with its status marked undecided."
ledger:
  - claim: scope2-spend-semantics-and-object-separation-recorded
    state: FINDING
    commit: "none -- a recon finding relayed and re-verified by Master on app-side bytes, not independently re-verified by this stream, and not a code landing"
    check: "none -- recorded for Scope 2's own later use: on revision, incurred spend stays incurred, only reserved-unspent moves to the successor; on cancellation, retain incurred and uncertain, release only unspent; ActionRelease is work admission and must never be unwound as spend, since release names both concepts; provider-reported cost stays provider-reported, never asserted as invoiced, evidenced by the 28-dispatch USD 8.793222 ledger and the error_max_budget_usd overrun. Two prior assumptions withdrawn by Master this rev and recorded as withdrawn, not carried as live claims: ActionCandidate.State is never mutated in production (findActionUnlocked returns by value, Decide reads it once and writes only the two decision files -- no state machine to unwind), and MandateRefs is already []string with no upper bound, so multi-source provenance is schema-legal today. Everything in this finding is BEHAVIOUR-UNVERIFIED by its own author, no suite, no gate, no host run -- carried at that classification, not upgraded."
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# runtime-bridge-supervisor SOW-34 — Scope 2 grounding, carried forward, not acted on

## 0 — Identity handshake

**Stream:** `runtime-bridge-supervisor` · **SOW:** this file, `n: 34`, supersedes `n: 33`.
Scope 1's commissioned source implementation stays first, per Master's own explicit
instruction this rev. This SOW records Scope 2 grounding for later use; it changes nothing
in `work_repo` and starts no Scope 2 work.

## 1 — Recorded for later: spend semantics, three separate objects, one real gap

**Outcome-level spend semantics proposed:** revision keeps incurred spend incurred (only
reserved-unspent moves to a successor); cancellation retains incurred and uncertain,
releasing only unspent; `ActionRelease` (work admission) must never be unwound as spend —
the word "release" naming both is the likely trap. Provider-reported cost stays
provider-reported, never asserted as invoiced — the `courier-reported-cost-ledger-v1.json`
evidence (`SOW-31` §6) is exactly this: 28 dispatches, USD 8.793222, CLI estimates, and the
`error_max_budget_usd` call that exceeded its own configured ceiling.

**Three objects, three meanings, kept separate:** the **authority receipt**
(`ValidateEffect` → `BindingReceiptID`, already this contract's own trust-root citation,
`SOW-30` §3), **work admission** (`AdmitPacket` → `ActionRelease`/`organization.Receipt`,
already this contract's own §3 mapping), and the **effect receipt**
(`delivery.PullRequestReceipt`, not yet read or mapped by this stream).

**The named gap:** no link exists from `delivery.PullRequestReceipt` back to
`ActionDecision`. Today the system can authorize an effect, admit the work, and produce a
real external receipt with no path from that receipt back to the decision that authorized
it — for a controlling ledger, that join is what turns spend into attribution. Recorded as a
**required extension**, not assumed to exist (`open_questions#q30`).

## 2 — Two withdrawals, recorded as withdrawn

- **`ActionCandidate.State` is never mutated in production.** `findActionUnlocked` returns
  by value; `Decide` reads `action.State` once and writes only the two decision files. There
  is no state machine to unwind — `SOW-30`'s own earlier framing (built on a relay, not a
  direct read) is superseded by this more precise finding, itself still relayed and not yet
  independently read by this stream.
- **`MandateRefs` is already `[]string`, validated only for `len==0`, no upper bound.**
  Multi-source provenance is schema-legal today; "multi-source absent" is withdrawn.

## 3 — Scope line held: `OutcomeID` is Principal's fork, not built against

The `OutcomeID` proposal (four new fields on `ActionDecision`, a `by-outcome` head index) is
a shared-interface change belonging to Principal, not settleable between seats. This stream
will not design against it as decided and will implement no part of it
(`open_questions#q31`). Scope 2's own eventual contract may name it as an undecided
dependency, nothing more.

## 4 — Evidence class, held at the floor

Every claim in section 1-2 above is **`BEHAVIOUR-UNVERIFIED` by its own author** — no suite,
no gate, no host run — and is recorded at that classification here, not upgraded by the
retelling.

## 5 — Resume pointer

Returning immediately to Scope 1's commissioned source implementation (`SOW-31`–`SOW-33`'s
own design, now to be written as real Go source under a concrete package proposal, per
Master's own explicit instruction not to delay on nomenclature). No `work_repo` git
operation this rev — pure `sow_repo` filing. **No push attempted**, per the standing
Operator permission checkpoint (`SOW-27`'s `open_questions#q23`, unchanged) — commit
locally.
