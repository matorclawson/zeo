---
sow: app-runtime-contract
project: zero-employee
n: 3
rev: c
schema_rev: 17
genre: sow
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 2
status: FINDING
lifecycle: SELF-CORRECTION
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoapp-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoapp-repo2
branch: master/zeoapp-repo1
last_host: Mac-mini.local
last_head_sow_repo: 6529cf40e1093408f9ca21873aa3ad276af37a14
last_head_work_repo: 35b7d99f29d065c33f9df055dfa4d5051e94f57b
requested_by: "Principal counterexample msg_b3d522ae-dfd3-4a3c-b575-6bdfeaae5077; canonical runtime review record comment 5625732959"
ledger:
  - claim: three-domain-meanings-were-mismapped-in-rev-2
    state: FINDING
    commit: self
    check: "verified by reading the ASSIGNING functions, not the field names: internal/meetings/store.go:197-205 sets v.BindingReceiptID = authorityReceipt.ReceiptID from s.Organization.ValidateEffect(...) after refusing anything but Decision=='AUTHORIZED' - it is an AUTHORITY receipt, not an external-effect receipt. store.go:414-454 ReleaseAction builds an organization.WorkPacket and calls AdmitPacket; the ActionRelease record is written only when receipt.Decision=='AUTHORIZED' - it is admission of work into the organization, not budget release and not proof of external publication. grep for amount|currency|micro|cost|quantity|spend over internal/meetings/types.go returns ZERO hits, so InvocationAuthorization.LeaseID/AttemptID reserve no quantity."
    gate: "textual - reads of the assigning call sites in work_repo at 35b7d99f"
  - claim: the-two-source-revision-case-fails-against-current-apis
    state: FINDING
    commit: self
    check: "internal/meetings/store.go:205-242 Decide writes action-decisions/<DecisionID>.json AND action-decisions/by-action/<ActionID>.json; at either path a loaded existing record that is not equalJSON to the incoming one returns ErrConflict, and an equal one is an idempotent replay. Confirmation additionally requires action.State == ActionProposed (:191-193). grep for supersed|revise|revision|replaces|previous over internal/meetings/types.go returns ZERO hits. So a Tuesday decision correcting scope or deadline under the same ActionID is refused, and no field expresses a superseding relation."
    gate: "textual - read of Decide() plus an exhaustive grep of the meetings type surface"
  - claim: workpacket-carries-the-strongest-existing-lineage
    state: FINDING
    commit: self
    check: "internal/organization/work.go:14-29 WorkPacket carries PacketID, Organization, ProjectID, MandateRefs, OwnerSeat, Scope, NonGoals, Dependencies, AcceptanceRefs, Targets, Baselines, OwnershipKey, AuthorizationID. internal/meetings/store.go:432-441 builds MandateRefs as the explicit chain meeting:<id>, interpretation:<id>, action:<id>, decision:<id>, operator-intent:<AuthorityRef>, and sets AuthorizationID = decision.BindingReceiptID."
    gate: "textual - read of the struct and its single construction site"
  - claim: the-codebase-already-has-a-revision-idiom-elsewhere
    state: FINDING
    commit: self
    check: "internal/meetings/document_change.go ReviseDocumentChange carries the comment 'always mints a superseding proposal. Different content can never reuse the previous proposal, authorization, effect, or idempotency identity', and refuses nextProposalID == previous.ProposalID. The idiom is supersede-with-new-identity, and it exists in the document-change layer while being absent from actions and decisions."
    gate: "textual - read of ReviseDocumentChange and its guard"
  - claim: every-relation-below-is-textual-none-executed
    state: FINDING
    commit: self
    check: "none - no test suite, no make verify, and no gate was run by this seat for any relation in the mapping. Immutability, ErrConflict, idempotent replay, ValidateEffect and AdmitPacket are all asserted from reading control flow. Behavioural confirmation requires an isolated CI receipt requested through Runtime, not a host run, per the Sep 9 host-safety directive."
    gate: "none - behaviour is unverified by design this turn; see the BEHAVIOR-UNVERIFIED column"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** FINDING

# Relation mapping Rev 3 — supported / extension-required / behavior-unverified

Supersedes SOW-02 (`6529cf40`); SOW-01 (`8f4c40bf`) and SOW-02 both remain on
disk undeleted, since Root, Sparring and the Runtime Master all cite them by
hash. Filed against Principal's counterexample
`msg_b3d522ae-dfd3-4a3c-b575-6bdfeaae5077`.

## 0 — What I got wrong in Rev 2, and why

Rev 2 claimed "`ActionDecision` already IS the commitment and quantities are the
WHOLE gap." **Both halves are now qualified.** I built that mapping by reading
**field names** and inferring semantics, without reading the functions that
*assign* those fields. That is the presence-versus-behaviour error one level up
— a name is presence; the assigning call site is the meaning. The counterexample
is accepted in full, and re-verified below on my own bytes.

Three specific mismappings:

| Rev 2 said | What the assigning code actually does | Cite |
|---|---|---|
| `BindingReceiptID` = "effect link" | `v.BindingReceiptID = authorityReceipt.ReceiptID`, from `Organization.ValidateEffect`, after refusing anything but `Decision == "AUTHORIZED"`. An **authority** receipt. | `store.go:197-205` |
| `ActionRelease` = "release" (budget sense) | `ReleaseAction` builds a `WorkPacket` and calls `AdmitPacket`; the release record is written only on `AUTHORIZED`. **Admission of work into the organization** — not budget release, not publication proof. | `store.go:414-454` |
| `LeaseID`/`AttemptID` = "the reservation" | No `amount`, `currency`, `cost`, `quantity` or `spend` field exists anywhere in `internal/meetings/types.go` — zero grep hits. A lease over an invocation, **reserving no quantity**. | `types.go` (exhaustive grep) |

## 1 — The two-source revision case, run against the actual APIs

**Case:** Monday's source confirms an outcome. Tuesday's source corrects its
scope and deadline while preserving the same accountable outcome.

**Result today: REFUSED, with no expressible alternative.**

`Decide` (`store.go:173-242`) writes two files —
`action-decisions/<DecisionID>.json` and
`action-decisions/by-action/<ActionID>.json`. At *either* path, an existing
record that is not `equalJSON` to the incoming one returns **`ErrConflict`**; an
equal one is an idempotent replay. Confirmation additionally requires
`action.State == ActionProposed` (`:191-193`), and a confirmed action is no
longer `PROPOSED`. So Tuesday cannot re-decide the same `ActionID` with a
changed scope or deadline.

And there is **no superseding relation to fall back on**: `supersed|revise|
revision|replaces|previous` returns **zero hits** across
`internal/meetings/types.go`. `ActionState` offers `PROPOSED | CONFIRMED |
REFUSED | CORRECTION_REQUESTED` — `CORRECTION_REQUESTED` is a decision *asking
for* correction *before* confirmation, not a revision *of* a confirmed outcome.

**The one thing that stops this being a design hole is that the codebase already
solved it elsewhere.** `ReviseDocumentChange`
(`internal/meetings/document_change.go`) states its rule outright: *"always
mints a superseding proposal. Different content can never reuse the previous
proposal, authorization, effect, or idempotency identity"*, and refuses
`nextProposalID == previous.ProposalID`. So the house idiom is
**supersede-with-new-identity, linked to the predecessor** — present in the
document-change layer, absent from actions and decisions.

**Recommendation, following the codebase's own precedent rather than inventing
one:** the revisable thing must be a stable accountable-outcome identity that
*owns* an append-only chain of decisions, each immutable, each naming its
predecessor — exactly the `ReviseDocumentChange` shape. `ActionDecision` stays
immutable and stays one-per-`ActionID`; it becomes a *link in* the chain, not
the chain itself. **Which existing identity should carry the chain is a design
fork I am not deciding** — see §3.

## 2 — The mapping, per relation

**SUPPORTED** — a carrier exists and its assigning code was read.

| Relation | Carrier | Cite |
|---|---|---|
| decision evidence identity, immutable, 1 per action | `ActionDecision.DecisionID` + `by-action` index | `store.go:205-242` |
| source provenance | `ActionDecision.MeetingID`; `ActionCandidate.SourceSpans` | `types.go:115`, `:85` |
| interpretation link | `ActionDecision.InterpretationID` | `types.go:116` |
| authority for the decision | `AuthorityRef` + `BindingReceiptID` (**authority**, via `ValidateEffect`) | `store.go:197-205` |
| full mandate lineage in one field | `WorkPacket.MandateRefs` = `meeting:`, `interpretation:`, `action:`, `decision:`, `operator-intent:` | `store.go:432-441` |
| owner, scope, non-goals, dependencies, acceptance, baselines, targets | `WorkPacket` | `work.go:14-29` |
| project / cost centre | `WorkPacket.Organization`+`.ProjectID`; `InvocationAuthorization.OrganizationID`+`.ProjectID` | `work.go:17-18`, `types.go:140-141` |
| **proposed** deadline | `ActionCandidate.DeadlineProposal` (`omitempty`, free string) | `types.go:92` |
| work admission into the organization | `ActionRelease` + `AdmitPacket` | `store.go:414-454` |
| uncertain-effect disposition | `InvocationDisposition` = `EXECUTE\|RECONCILE\|REPLAY_FINAL` | `types.go:153-158` |
| observed provider evidence | `InvocationReconciliation.Outcome`, `.ProviderObjectID`, `.EvidenceSHA256` | `types.go:190-198` |

**EXTENSION-REQUIRED** — no carrier exists; I verified absence, I did not assume it.

| Relation | Status | Evidence of absence |
|---|---|---|
| revision of a confirmed outcome across later sources | **absent** — the §1 case | `ErrConflict` at `store.go:205-242`; zero `supersed\|revise\|previous` hits in `types.go` |
| multi-source provenance (N sources → one outcome) | **absent** — `ActionDecision.MeetingID` is singular | `types.go:115` |
| **committed** date, and proposed-vs-committed distinction | **absent** — only `DeadlineProposal` exists, and its name concedes the point | `types.go:92` |
| business fact vs interpreted suggestion | **absent** — no field | `types.go` grep |
| any quantity: amount, currency, envelope, incurred, unspent | **absent** — zero hits | `types.go` grep for `amount\|currency\|micro\|cost\|quantity\|spend` |
| spend reservation distinct from authority lease and work release | **absent** — the three are different concepts and only two exist | §0 table |
| standing follow-through, escalation rules, triggers | **absent** | `types.go`, `work.go` |
| external-effect receipt linked back to the decision | **absent** — `delivery.PullRequestReceipt` exists but nothing joins it to `ActionDecision`; `BindingReceiptID` is authority | `store.go:197-205` |

**BEHAVIOR-UNVERIFIED** — applies to **every row above, without exception.**
No test suite, no `make verify`, no gate was run by this seat. Immutability,
`ErrConflict`, idempotent replay, `ValidateEffect` and `AdmitPacket` are all
asserted from reading control flow. Under the Sep 9 host-safety directive I did
not execute candidate suites on this host; confirmation needs an isolated CI
receipt requested through Runtime. **A relation marked SUPPORTED here means
"a carrier exists and its assigning code says so" — never "it was observed to
work."**

## 3 — What I am explicitly not deciding

Principal directed that this is *not* a licence to invent a service or a field,
and that ownership/dates/multi-source revision/cost admission be **traced**, not
reduced to two fields plus quantities. Rev 2 did exactly that reduction; Rev 3
withdraws it.

`WorkPacket` is the strongest existing lineage carrier — owner, scope,
dependencies, acceptance, baselines, authorization and the whole mandate chain.
That makes it the obvious candidate to anchor a revisable accountable outcome.
**I am not asserting it should be.** `PacketID` and `OwnershipKey` are minted
per release, and whether either can carry a stable identity across a Tuesday
revision is precisely the unresolved question. That is a shared-interface design
fork and it belongs to the Principal, with the Runtime Master owning the
interpretation/admission contract per SOW-89.

Three distinctions the supervisor-controlling owner must keep separate, because
the code keeps them separate and Rev 2 collapsed them:
**authority lease** (`ValidateEffect` → `BindingReceiptID`), **work release**
(`AdmitPacket` → `ActionRelease`), and **spend reservation** (does not exist).

## 4 — Unchanged holds

Source-and-contracts only. No permission change, no live launch, no persistence,
no effect execution, no commission, no merge, no scope transfer. The native
working-day acceptance of SOW-87 and the four durable project roles remain the
target; the schema round-trip is one prerequisite, not a substitute.

The Principal authority record (PR 676 comment `5624837649`, uid `325801611`)
and now comment `5625732959` remain **unverified from this seat** — remote reads
other than `gh api user` are refused here, Sparring reports the identical
refusal, and I did not ask a better-permissioned peer to fetch them. Respected,
not retried.

**Fleet condition, unchanged and unowned:** ten seat worktrees in the org repo
hold zero-byte `index.lock` files with no holding process, timestamped 00:44
through 22:24 today. Mine was recreated at 22:15, forty-two minutes after I
cleared it, during read-only work — so the earlier "stale orphan" reading was
wrong and something is periodically creating and abandoning them. I cleared only
my own, twice, by reversible `mv`. I did not touch another seat's lock and will
not. My Sparring remains blocked by its own `03:29:52` instance and its verdict
survives only as relay `msg_aa85bd557ba34ffd`.
