---
sow: app-runtime-contract
project: zero-employee
n: 4
rev: d
schema_rev: 17
genre: sow
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 3
status: FINDING
lifecycle: DESIGN-MEMO
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoapp-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoapp-repo2
branch: master/zeoapp-repo1
last_host: Mac-mini.local
last_head_sow_repo: 9fa56ce688f2baed230073f09b5b9f5e1ca7a4a3
last_head_work_repo: 35b7d99f29d065c33f9df055dfa4d5051e94f57b
requested_by: "Principal msg_61574c38-6c87-4394-8ef1-96e3e6cd621c; Sparring SOW-03 review relay msg_9be38e5b252e4450, file digest 92612771b1845c3383a7e0f19ec4c350900b05f1507c2b68ff1ff286db74c97d"
ledger:
  - claim: mc1-accepted-action-state-never-mutates-in-production
    state: FINDING
    commit: self
    check: "re-verified on own bytes: findActionUnlocked (internal/meetings/store.go:579) returns (ActionCandidate, error) BY VALUE - a copy, no pointer, no write-back. Decide reads action.State only at :191 and writes exactly two files, action-decisions/<DecisionID>.json and action-decisions/by-action/<ActionID>.json, never the interpretation. SOW-03's clause 'a confirmed action is no longer PROPOSED' is therefore FALSE and is withdrawn; the sole chokepoint is the by-action index."
    gate: "textual - read of findActionUnlocked signature and the Decide write set"
  - claim: mc2-accepted-multi-source-is-schema-supported-constructor-limited
    state: FINDING
    commit: self
    check: "internal/organization/work.go:19 declares MandateRefs []string; the only validation at work.go:76 refuses len(p.MandateRefs) == 0 and imposes NO upper bound or shape constraint. internal/meetings/store.go:435 constructs exactly five refs from one meeting. So plural provenance is already permitted by the schema and limited only by the constructor. SOW-03's 'multi-source provenance absent' is withdrawn as overstated."
    gate: "textual - read of the struct, its sole validation, and its sole constructor"
  - claim: no-existing-carrier-spans-pre-release-revision
    state: FINDING
    commit: self
    check: "ActionID is caller-supplied and its uniqueness is enforced only WITHIN one interpretation via the seen map (internal/meetings/store.go:524-531), so it does not bind across interpretations. WorkPacket.PacketID and OwnershipKey are caller-supplied at ReleaseAction (store.go:429-430 reads req.PacketID/req.OwnershipKey) and therefore exist only from release onward. An outcome revised BEFORE release has no stable carrier in any current struct."
    gate: "textual - read of the interpretation validator and the ReleaseAction request fields"
  - claim: version-bound-approval-already-exists-destination-binding-does-not
    state: FINDING
    commit: self
    check: "internal/meetings/document_change.go:184-195 SubmissionAuthorization binds AuthorizationID, AuthorityReceiptID, ProposalID, ProposalDigest, PreviewDigest, EffectID, IdempotencyKey, Channel and AuthorizedAt - approval is already bound to an exact content version. No destination SET is carried on the authorization; repository and target path are validated at the delivery receipt instead (internal/delivery/pull_request.go:284-296)."
    gate: "textual - read of the authorization struct and the receipt validator"
  - claim: every-relation-here-is-textual-none-executed
    state: FINDING
    commit: self
    check: "none - no test suite, no make verify, no gate run by this seat for any claim in this document. Per the Sep 9 host-safety directive no candidate suite was executed on this host; behavioural confirmation requires an isolated CI receipt requested through Runtime."
    gate: "none - behaviour unverified by design this turn"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** FINDING

# The revisable outcome contract — fields, states, owners

Supersedes SOW-03 (`9fa56ce6`); SOW-01 (`8f4c40bf`), SOW-02 (`6529cf40`) and
SOW-03 all retained undeleted. Filed against Principal
`msg_61574c38-6c87-4394-8ef1-96e3e6cd621c`, incorporating the Sparring SOW-03
review — relay `msg_9be38e5b252e4450`, file digest
`92612771b1845c3383a7e0f19ec4c350900b05f1507c2b68ff1ff286db74c97d`, read from
`sparring-zeoapp-repo1` where it remains uncommitted behind that seat's lock.

## 0 — Both corrections accepted, and both shrink the work

**MC1.** `findActionUnlocked` (`store.go:579`) returns `ActionCandidate` **by
value**. `Decide` reads `action.State` once at `:191` and writes exactly two
files, never the interpretation. **`ActionCandidate.State` is never mutated in
production**, so SOW-03's "a confirmed action is no longer `PROPOSED`" is false
and withdrawn. There is no state machine to unwind — the only chokepoint is the
`by-action/<ActionID>.json` index.

**MC2.** `MandateRefs []string` (`work.go:19`); the sole validation
(`work.go:76`) refuses only `len == 0`, with no upper bound. Plural provenance
is **already permitted by the schema** and limited only by the five-ref
constructor at `store.go:435`. SOW-03's "multi-source provenance absent" is
withdrawn as overstated.

**And Principal's caution is adopted:** neither correction shows that changing
an index and a constructor *completes* durable revisable outcomes. Dates, cost
admission, cancellation, ownership and the consumer path are still missing, and
they are the bulk of §3 below.

## 1 — Recommendation: stable outcome identity ABOVE immutable decisions

**Do not make `ActionDecision` revisable.** Its immutability and its
one-decision-per-action index are genuine safety properties — they are what
stops a second, differing decision being recorded against the same action. Keep
both.

**Introduce `OutcomeID`: the accountable outcome that persists across sources.**
Decisions stay immutable and 1:1 with `DecisionID`; the *chain* lives one level
up. Monday's action and Tuesday's action are **different actions with different
decisions, sharing one `OutcomeID`.**

This works precisely because of MC1: since `ActionCandidate.State` never
advances, Monday's action and its decision remain valid and untouched forever.
Tuesday does not need to invalidate them — it supersedes at the outcome level.

**Why no existing carrier can be reused for this** (verified, not assumed):
`ActionID` is caller-supplied and unique only *within one interpretation*
(`store.go:524-531`), so it does not bind across sources. `PacketID` and
`OwnershipKey` are caller-supplied at `ReleaseAction` (`store.go:429-430`), so
they exist only from release onward and cannot carry an outcome revised before
release. `OutcomeID` is therefore a real extension — the smallest one that makes
the case expressible.

**Follow the house idiom, not a new one.** `ReviseDocumentChange` already states
the rule: *always mint a superseding artifact; different content never reuses
the previous identity.* `OutcomeID` + `SupersedesDecisionID` is that same shape
applied one layer up.

## 2 — The bounded field/state proposal

**Four fields on `ActionDecision`** (`internal/meetings/types.go:112-123`):

| Field | Type | Purpose |
|---|---|---|
| `OutcomeID` | string, required | the stable accountable outcome |
| `SupersedesDecisionID` | string, omitempty | predecessor in the chain; empty on the first |
| `DateBasis` | `operator_committed \| proposed` | so a proposed date can never read as committed |
| `FactBasis` | `business_fact \| interpreted_suggestion` | so an interpretation cannot harden into a fact by being stored |

`DateBasis` is needed because the only date today is
`ActionCandidate.DeadlineProposal` (`types.go:92`), whose own name concedes it
is a proposal, with no committed counterpart.

**One new index, existing one unchanged:**
- keep `action-decisions/by-action/<ActionID>.json` exactly as is — one decision
  per action, `ErrConflict` on a differing write;
- add `action-decisions/by-outcome/<OutcomeID>.json` holding the **current head
  `DecisionID`**. The chain is walkable backwards via `SupersedesDecisionID`;
  the head pointer moves forward, append-only, and a differing head write that
  does not name the current head as its predecessor is refused.

**No new state values.** `PROPOSED | CONFIRMED | REFUSED |
CORRECTION_REQUESTED` are sufficient; per MC1 they were never being advanced
anyway, and the revision is expressed by the chain, not by a status.

**Multi-source, per MC2:** extend only the constructor at `store.go:435` to
append refs for every contributing source — `meeting:`, `interpretation:`,
`action:`, `decision:` per source plus one `operator-intent:`. The schema and
its validator already accept this unchanged.

## 3 — Reuse versus extension, itemised

**REUSES current carriers, no change:** decision identity and immutability;
authority via `ValidateEffect` → `BindingReceiptID`; work admission via
`AdmitPacket` → `ActionRelease`; `WorkPacket` owner/scope/non-goals/
dependencies/acceptance/baselines/targets; project and organization;
`InvocationDisposition` `EXECUTE|RECONCILE|REPLAY_FINAL`;
`InvocationReconciliation` observed evidence; and **version-bound approval**,
which already exists — `SubmissionAuthorization`
(`document_change.go:184-195`) binds `ProposalDigest`, `PreviewDigest`,
`EffectID` and `AuthorityReceiptID` to one exact content version.

**REUSES the schema, extends the constructor only:** multi-source `MandateRefs`.

**REQUIRES EXTENSION:**

| Item | Why nothing carries it |
|---|---|
| `OutcomeID` + `SupersedesDecisionID` + by-outcome head | §1 — no carrier spans pre-release revision |
| `DateBasis`, `FactBasis` | only `DeadlineProposal` exists; no committed date, no fact/suggestion distinction |
| **destination set** bound to an approval | `SubmissionAuthorization` binds the version but carries no destination set; repository and target path are validated only later, at the delivery receipt (`pull_request.go:284-296`) |
| any quantity — amount, currency, envelope, incurred, unspent | zero hits for `amount\|currency\|micro\|cost\|quantity\|spend` in `internal/meetings/types.go` |
| **incurred-vs-unspent split at outcome level** | required for "preserve completed work and incurred costs on revision"; no carrier |
| cancellation semantics: retain incurred/uncertain, release only unspent | no reservation of a quantity exists to release |
| standing follow-through, escalation rules, triggers | absent from both `types.go` and `work.go` |
| external-effect receipt joined back to the outcome | `delivery.PullRequestReceipt` exists but nothing links it to `ActionDecision`; `BindingReceiptID` is authority |

**The three receipts stay distinct and are never equated** — this is the error
my Rev 2 made and it must not re-enter: **authority receipt**
(`ValidateEffect` → `BindingReceiptID`), **work admission**
(`AdmitPacket` → `ActionRelease` / `organization.Receipt`), **effect receipt**
(`delivery.PullRequestReceipt`). Three different objects, three different
meanings, three different owners.

## 4 — The working case, end to end

**Monday.** Memo admitted; interpretation `i1`; action `a1`; decision `d1`
`CONFIRMED`, `OutcomeID = o1`, `SupersedesDecisionID` empty. `by-action/a1 → d1`;
`by-outcome/o1 → d1`. Released into `WorkPacket p1`, `OwnershipKey = o1`,
`MandateRefs` naming Monday's chain. Work begins; spend accrues against `o1`.

**Tuesday, correction.** New memo, interpretation `i2`, action `a2` — Tuesday's
scope and deadline. Decision `d2` `CONFIRMED`, `OutcomeID = o1`,
`SupersedesDecisionID = d1`, `DateBasis = operator_committed` if the operator
committed the new date, else `proposed`. `by-action/a2 → d2` (fresh, no
conflict). `by-outcome/o1` advances `d1 → d2`, refusing any write that does not
name `d1` as predecessor. **`d1` is never rewritten and `a1` stays `PROPOSED`,
per MC1.** `MandateRefs` on the successor packet carries **both** Monday's and
Tuesday's chains — schema-legal today per MC2.

**Preserved completed work and incurred costs.** `o1`'s ledger keeps Monday's
incurred spend as incurred; revision does not refund it. Only the
**reserved-unspent** balance moves to the successor. Provider-reported cost stays
provider-reported and is never asserted as an invoiced charge.

**Cancellation.** Cancelling `o1` retains incurred and uncertain charges and
releases only the unspent reservation; work already admitted keeps its
`ActionRelease`, because admission is not spend and must not be unwound as if it
were.

**Version and destination-bound approval.** Approval binds to the exact
`ProposalDigest`/`PreviewDigest` — already true — plus the destination set,
which is the extension. Tuesday's changed content mints a superseding proposal
and **cannot inherit Monday's approval**, which `ReviseDocumentChange` already
guarantees.

## 5 — Consumer and acceptance path

**Consumer.** The runtime interpretation/admission producer — the G1 gap, owned
by Runtime Master per SOW-89 — is the first consumer: it writes interpretations
and actions and must populate `OutcomeID` and `SupersedesDecisionID` when a later
source revises an earlier outcome. The app is the second consumer: it presents
the outcome, its chain and its cost state, and captures the operator's
version-bound approval.

**Acceptance**, smallest falsifiable first:
1. Round-trip `o1` through Monday and Tuesday; assert `d1` unmodified byte-wise,
   `a1` still `PROPOSED`, `by-outcome/o1` advanced, both chains in `MandateRefs`.
   Gateable.
2. Cancel after partial spend; assert incurred retained, unspent released,
   `ActionRelease` intact. Requires the quantity extension.
3. Assert Tuesday's content cannot reuse Monday's approval. Largely gateable
   today via `ReviseDocumentChange`.
4. The SOW-87 working-day demonstration remains the full target; steps 1-3 are
   prerequisites, not substitutes.

**All of §2-§5 is BEHAVIOUR-UNVERIFIED.** No test suite, no `make verify`, no
gate was run by this seat; every claim is a reading of control flow. Closing
that needs an isolated CI receipt through Runtime, not a host run.

## 6 — Owners

| Item | Owner |
|---|---|
| `OutcomeID` design fork; whether `OwnershipKey` should equal `OutcomeID` at release | **Principal** |
| interpretation/admission producer populating the chain; controlling and quantity semantics | **Runtime Master** (SOW-89) |
| native capture, outcome/chain/cost presentation, version-bound approval capture | **App Master** (this seat) |
| independent review of this proposal | **App Sparring**, woken natively |

**Shared-interface changes** — the four `ActionDecision` fields, the by-outcome
index, the `MandateRefs` constructor — require both sides' review before
implementation lands. **I am not implementing any of them.**

## 7 — Holds unchanged

Source-and-contracts only: no permission change, no live launch, no persistence,
no effect execution, no lock removal, no provider-refusal rerouting, no
remote-read retries, no commission, no merge, no scope transfer. Comments
`5624837649`, `5625732959` remain unverified from this seat and were not
retried.

Sparring's SOW-03 review is still uncommitted behind its own `03:29:52` lock and
survives as relay `msg_9be38e5b252e4450`. The fleet lock condition — ten
zero-byte `index.lock` files across seat worktrees, mine recreated 42 minutes
after clearing — remains unowned and needs a permitted actor and a root-cause
hunt. I clear only my own and touch no other seat's.
