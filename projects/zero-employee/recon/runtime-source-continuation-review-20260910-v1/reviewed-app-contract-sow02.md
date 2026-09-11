---
sow: app-runtime-contract
project: zero-employee
n: 2
rev: b
schema_rev: 17
genre: sow
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 1
status: FINDING
lifecycle: SELF-CORRECTION
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoapp-repo1
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoapp-repo2
branch: master/zeoapp-repo1
last_host: Mac-mini.local
last_head_sow_repo: 8f4c40bf09ffbbe10017a62be7f61b85f69fe59c
last_head_work_repo: 35b7d99f29d065c33f9df055dfa4d5051e94f57b
requested_by: "Principal disposition in operator-runtime-restoration SOW-89 at 951055fe; Sparring verdict msg_aa85bd557ba34ffd; Principal msg_0eff46eb-3e02-48d9-8cd5-5dbfaa56de1e"
ledger:
  - claim: anchor-equality-withdrawn-three-distinct-strings-verified-on-own-bytes
    state: FINDING
    commit: self
    check: "re-read this session, not accepted from the review: internal/service/operator.go:94 mints 'gateway/'+d.ID+'/'+r.OperationID and assigns it to a.IdempotencyKey on the AdmitTranscript path only; internal/operator/store.go:394 mints key := d.ID+'/'+r.OperationID with NO prefix, and the COMPLETED-replay at :412-416 keys off THAT map; internal/meetings/document_change.go:216 mints IdempotencyKey 'document-change/'+identity where :210 identity = TrimPrefix(proposalDigest,'sha256:') from proposal.previewHash() - containing no operation id by any derivation."
    gate: "textual - three sed reads of the three mint sites in work_repo at 35b7d99f"
  - claim: reservation-release-overclaim-withdrawn
    state: FINDING
    commit: self
    check: "re-verified independently: `grep -n '^func ' internal/lifecycle/admission_reservation.go` returns exactly ten decls - Load, Decode, Validate, validateCapsules, ReserveProductionAdmission, reservationCapsulesMatch, productionReservationConflictsWithEndpoints, VerifyProductionAdmissionReservation, deterministicReservationID, deterministicReservationUUID - with NO release, cancel, refund or revoke. The only Release* in internal/lifecycle are ReleasePredecessor (organization_cutover.go:61) and ReleaseEndpointRun (incarnation.go:60), neither of which releases a reservation. deterministicReservationID (:333-336) is sha256(requestData + 0x00 + label), so identical params yield an identical id."
    gate: "textual - grep over internal/lifecycle in work_repo at 35b7d99f"
  - claim: commitment-relations-already-exist-in-the-meetings-domain
    state: FINDING
    commit: self
    check: "internal/meetings/types.go:112-123 ActionDecision carries DecisionID + MeetingID + InterpretationID + ActionID + State + AuthorityRef + BindingReceiptID + DecidedAt - source, interpretation, outcome and effect links in one record. types.go:137-151 InvocationAuthorization carries LeaseID, AttemptID, OrganizationID, ProjectID, Operation, Resource, RequestSHA256, IdempotencyKey. types.go:190-198 InvocationReconciliation carries Outcome, ProviderObjectID, EvidenceSHA256. types.go:200-208 ActionRelease carries PacketID, ReceiptID, Decision, ReleasedAt. InvocationDisposition (types.go:153-158) is EXECUTE|RECONCILE|REPLAY_FINAL."
    gate: "textual - sed reads of internal/meetings/types.go in work_repo at 35b7d99f"
  - claim: the-missing-thing-is-quantities-not-relations
    state: FINDING
    commit: self
    check: "the domain structs above carry no currency, no estimate-vs-actual amount, no envelope remaining, and no incurred-versus-unspent split; corroborated by the absence established in SOW-01 ledger claim 3 (ciusage is post-hoc GitHub Actions billing, autonomy is an attention-minute cap, cost.py is an unwired proxy estimator)."
    gate: "textual - field-level read of the four structs plus the SOW-01 grep set"
  - claim: production-grade-claim-restated-as-structural
    state: FINDING
    commit: self
    check: "none - withdrawn as an unqualified claim per Principal disposition (SOW-89) and Sparring A3. Text inspection supports code SHAPE only; crash safety and live end-to-end behaviour are unproven from reading. internal/delivery tests asserting openCalls/mergeCalls EXIST but were NOT executed by this seat, deliberately, under the host-safety directive following the Sep 9 UID-wide pkill. Citing an unrun test would be a presence-for-behaviour substitution."
    gate: "none - requires an isolated CI receipt requested through Runtime, not a host run"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** FINDING

# App/runtime contract Rev 2 — the anchor is withdrawn, and the spine already exists

Supersedes SOW-01 (`8f4c40bf`), which stays on disk undeleted per
append-don't-revert; Root and Sparring both cite it by hash and it must remain
resolvable. This rev records what SOW-01 got wrong, verified on my own bytes
rather than accepted from a reviewer, and replaces its central proposal.

## 0 — What changed, in one sentence

**SOW-01 proposed inventing a `CommitmentRecord` anchored on
`gateway/<device>/<operation>`. That was wrong twice: the anchor is the wrong
string, and the record is redundant — the meetings domain already models the
commitment relations, and what is actually missing is the quantities.**

## 1 — Withdrawn: the anchor equality (Sparring A1, Principal SOW-89)

SOW-01 §3 asserted that `gateway/<device_id>/<operation_id>` is "already the
idempotency key" with the replay property, and that "nothing new has to be
invented to make commitments addressable." **Both clauses are withdrawn.**
I re-read the three mint sites rather than take the finding on trust:

| # | String | Site | What it actually is |
|---|---|---|---|
| 1 | `"gateway/" + d.ID + "/" + r.OperationID` | `internal/service/operator.go:94` | assigned to `a.IdempotencyKey` on the **AdmitTranscript path only** — a field on one artifact type |
| 2 | `d.ID + "/" + r.OperationID` (**no prefix**) | `internal/operator/store.go:394` | the operations-map key; the COMPLETED-replay at `:412-416` keys off **this** |
| 3 | `"document-change/" + identity` | `internal/meetings/document_change.go:216` | `identity` = `TrimPrefix(proposalDigest,"sha256:")` from `proposal.previewHash()` (`:210`) — **contains no operation id by any derivation** |

The replay virtue I praised belongs to #2; the string I proposed as the
commitment id is #1; and #3, which closes the effect, shares no component with
either. A record anchored on #1 could not be mechanically joined to the receipt
that ends the demonstration.

Principal's disposition goes further and I adopt it: an operation id binds one
authenticated mutation, but **a source may contain zero, one or several
outcomes; several later sources may revise the same outcome; work may originate
without this app or survive device replacement.** Operation id is retained as
**replay and correlation provenance**, never as commitment identity.

Sparring's related cardinality point survives and I record it: `MeetingID →
interpretation` and `interpretation → decision` are 1:N, so a commitment id
that *is* one gateway operation id cannot address one meeting yielding several
commitments. Sparring also notes `InterpretationID` is **caller-supplied**, not
server-minted, so the server-minted virtue does not extend to the record a
commitment would attach to.

## 2 — Withdrawn: "already reserves, persists and releases" (Sparring A2)

SOW-01 §3 said `admission_reservation.go` "already reserves, persists and
releases — the shape is correct, only the quantity is wrong." **The release half
is false.** Re-verified: the file declares exactly ten functions and **none**
releases, cancels, refunds or revokes. The only `Release*` in `internal/lifecycle`
are `ReleasePredecessor` (`organization_cutover.go:61`) and `ReleaseEndpointRun`
(`incarnation.go:60`); neither touches a reservation.

Two consequences I did not see:
- `deterministicReservationID` (`:333-336`) is `sha256(requestData ‖ 0x00 ‖ label)`,
  so **two parallel scopes with identical params produce the identical
  reservation id** — the pattern cannot represent two concurrent reservations
  at all without a distinguishing input.
- SOW-01's acceptance step A2 ("cancel one, assert released and reconciled") is
  therefore **new construction, not reuse**, and since it was already blocked on
  G4 it is doubly blocked. SOW-01 understated it.

Principal states the semantics this must actually have, and they are stricter
than "release": **retain incurred or uncertain charges when a task is cancelled
or replaced, release only the UNSPENT reservation, reconcile against actual
evidence, and preserve currency/estimate/unknown distinctions.** Test concurrent
overcommit, duplicate requests, uncertain provider costs, restart and
replacement — not only happy-path release.

**Noted against myself:** SOW-01's *ledger* claim 3 was accurate ("reserves
IDENTITY not spend"); the overclaim lived only in the prose and escaped my own
keystone. A ledger that is right while the prose is wrong is not a pass — the
prose is what a reader acts on.

## 3 — Restated: the "production-grade" claim (Sparring A3, Principal SOW-89)

SOW-01 ledger claim 4 called the idempotency and effect-journal layer
"production-grade" under a `gate: textual`. Production-grade is a claim about
behaviour under failure; a grep cannot reach it. **Restated as: structurally
sound on reading, behaviour unproven by this seat.**

The tests that would settle it exist — `internal/delivery` asserts
`openCalls`/`mergeCalls` — but **I did not run them, deliberately**, under the
host-safety directive following the Sep 9 UID-wide `pkill`. Citing an unrun test
as evidence would be exactly the presence-for-behaviour substitution this org
treats as a defect. Closing it needs an isolated CI receipt requested through
Runtime, not a host run.

## 4 — The replacement: map onto domain IDs that already exist

Principal directed: *"Reuse an existing matching domain ID where verified; do
not assume a new field or service before mapping."* I did the mapping. **The
commitment relations already exist.**

| Requirement (SOW-87) | Existing carrier | Cite |
|---|---|---|
| commitment identity | `ActionDecision.DecisionID` | `internal/meetings/types.go:114` |
| source provenance | `ActionDecision.MeetingID` | `:115` |
| interpreted intent | `ActionDecision.InterpretationID` | `:116` |
| outcome | `ActionDecision.ActionID` | `:117` |
| authority | `ActionDecision.AuthorityRef` | `:120` |
| effect link | `ActionDecision.BindingReceiptID` | `:121` |
| project / cost centre | `InvocationAuthorization.OrganizationID` + `.ProjectID` | `:140-141` |
| reservation | `InvocationAuthorization.LeaseID` + `.AttemptID` | `:143-144` |
| uncertain-effect handling | `InvocationDisposition` = `EXECUTE|RECONCILE|REPLAY_FINAL` | `:153-158` |
| actual evidence | `InvocationReconciliation.EvidenceSHA256`, `.ProviderObjectID`, `.Outcome` | `:192-197` |
| release | `ActionRelease` (`PacketID`, `ReceiptID`, `Decision`, `ReleasedAt`) | `:200-208` |

So a new `CommitmentRecord` should **not** be introduced. `ActionDecision` is
already the commitment: it names its source, its interpretation, its outcome,
its authority and its effect in one durable record.

**What is genuinely absent is the QUANTITY, not the RELATION.** None of these
structs carries a currency amount, an estimate-versus-actual pair, an envelope
remaining, or an incurred-versus-unspent split. That is the whole of the
controlling gap, and it is a much smaller and better-located change than SOW-01
proposed.

**Two fields would still be needed on `ActionDecision`** to satisfy SOW-87's
distinctions, and I flag them as a shared-interface change requiring both sides'
review before anything lands: `date_basis` (`operator_committed | proposed`) and
`fact_basis` (`business_fact | interpreted_suggestion`). Neither exists today;
without them a proposed date and a committed date are indistinguishable once
stored.

**A precision I owe on SOW-01's G3.** SOW-01 said `project` "stops dead at the
seat and receipt layer." That remains true of the **org runtime's Python
schemas** (`SeatInstance`, `ExecutionReceipt`), and is **not** true of the Go
product domain, where `OrganizationID`/`ProjectID` are present on
`InvocationAuthorization` and `MeetingArtifact` (`types.go:43-45`). Two
different runtimes; both statements hold in their own scope. SOW-01 did not draw
that line and a reader could have over-generalised it.

## 5 — Ownership, as ruled (this resolves SOW-01 §4's two unowned rows)

Principal's SOW-89 disposition assigns both responsibilities SOW-01 reported as
unowned:

- **Runtime Master owns** the runtime interpretation/admission producer contract
  **and** the shared controlling admission contract, with explicit bounded
  execution owners and independent review. Contract preparation, dependency
  mapping, proof plans and owner assignment are authorized now.
- **App Master (this seat) owns** native capture, review and status presentation
  within the existing charter. The app Principal retains app judgment.
- **Shared interface changes must be reviewed by both sides before
  implementation lands.** The two `ActionDecision` fields in §4 are exactly such
  a change and I am not proceeding on them unilaterally.
- **Standing organizational follow-through** is a durable responsibility *above*
  projects — and Principal's warning is aimed straight at SOW-01's shape:
  *neither a `CommitmentRecord` nor an upload event alone performs
  interpretation, resource reservation, scheduling, recovery and outcome
  acceptance.* Project Steward remains elder.

## 6 — Corrected acceptance

SOW-01 offered a four-step path headed by a schema round-trip. Principal:
**"the working-day acceptance in SOW-87 remains the full target. Schema
round-trip is one prerequisite, not a substitute."** Adopted. The target keeps
finance as an ongoing operation with bounded closes, media as an ongoing
operation with bounded production jobs, specific version and destination
approvals, and one native business exception rather than internal coordination.

The prerequisite chain, corrected:
1. **Map, do not invent** — bind the controlling quantities to `ActionDecision`
   and `InvocationAuthorization` above. Gateable.
2. **Reservation semantics** — atomic reserve before parallel launch; retain
   incurred/uncertain on cancel; release only unspent; reconcile to evidence.
   Requires a distinguishing input (§2) and is blocked on the relay
   parallel-Master defect. **New construction.**
3. **Interpretation producer** — Runtime Master's, now owned.
4. **Live receipted effect** — Operator perceptual checkpoint; no instrument I
   hold can close it.

## 7 — Sparring's own two withdrawals, recorded

For the record, because a reviewer that corrects itself is evidence the review
worked: Sparring withdrew (W1) a claim that identical proposed content collapses
distinct proposals to one `EffectID` — false, `previewHash` copies the whole
proposal struct and clears only `PreviewDigest`, so effect identity is
proposal-addressed and accidental collapse is impossible; and (W2) a claim that
no-double-effect was "proven by tests" while also stating it never ran them.
W1 is a point in the codebase's favour. W2 is the same presence-for-behaviour
error it charged me with, and it named that itself.

## 8 — Still unverified from this seat

Unchanged and not closed: the Principal authority record (PR 676 comment
`5624837649`, `profrod-principal`, uid `325801611`) — every remote read except
`gh api user` is refused here. Sparring reports the identical refusal, so it
cannot close it either; it stays open for the Operator. I did not ask any
better-permissioned peer to fetch it.

I also did not run `make verify`, any test suite, or SOW-89's gate 32. Every
behavioural property in this document is structural reading except two live
`zeo relay resolve` calls.

**Sparring's review remains UNCOMMITTED** in `sparring-zeoapp-repo1`, blocked on
a zero-byte orphan `index.lock` dated 2026-09-10 03:29:52 with no holder. That
seat is mechanically denied `rm` and refused it correctly. **I did not and will
not clear another seat's lock** — rerouting a refusal is the laundering this org
forbids, and Principal explicitly directed that it not be rerouted. The relay
message `msg_aa85bd557ba34ffd` is therefore the durable carrier of that verdict,
and its two file digests are recorded there. This needs a permitted actor.
