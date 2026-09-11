---
sow: runtime-bridge-supervisor
rev: ad
n: 30
schema_rev: 17
project: zero-employee
genre: sow
seat: AGENT
incarnation: ae20064f
resume_cost: 0
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 29
status: HELD
lifecycle: SELF-CORRECTION
issue_first: true
requested_by: "Master (PID 93826): retracting the core of the prior relay. ActionDecision does not represent a revisable outcome and the revision case is refused today with no fallback; BindingReceiptID is an authority receipt, ActionRelease is work admission, LeaseID/AttemptID reserve no quantity and spend reservation does not exist anywhere in internal/meetings; the codebase already solves the revision case elsewhere (ReviseDocumentChange, supersede-with-new-identity) and that precedent should be followed rather than invented; WorkPacket lineage should be mapped but not unilaterally anchored, its survival across a revision is Principal's own open fork; the methodology failure behind both this stream's and another party's bad mappings was building from field names without reading the assigning call sites; adopt the evidence-class rule verbatim -- SUPPORTED means a carrier exists and its assigning code says so, never observed to work, and BEHAVIOUR-UNVERIFIED applies to every supported row without exception until an isolated CI receipt exists. Scope 1 still first, live hold unchanged"
binds: []
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 8a83cfc180b9645716ccb6f4608c25b57be2b9ca
last_head_work_repo: 60b134150cae1deec226db2767435ad4c6d19022
open_questions:
  - id: q24-where-does-the-grant-type-live
    status: OPEN
    text: "Carried from SOW-29, unresolved. admission_reservation.go remains disqualified (deterministic ID collision under concurrency). This rev adds a second real candidate ruled out for a different reason: internal/meetings' ActionDecision/Decide cannot represent a revisable outcome at all (confirmed: ErrConflict on any non-identical re-decision at either persisted path, confirmation requires State==ActionProposed which a confirmed action no longer is, zero hits for supersede|revise|revision|replaces|previous in internal/meetings/types.go). The one PROVEN, WORKING precedent for a revisable, identity-superseding record in this codebase is internal/meetings/document_change.go's ReviseDocumentChange (mints a new proposal, new digests, new AuthorizationID/EffectID/IdempotencyKey, linked to its predecessor only via SupersedesProposalID). Whether this contract's own grant type should be built as a sibling of THAT pattern, or as an extension of the ALREADY-REAL operator-to-effect chain (operator.Device to organization.BindingEvent to meetings.ActionDecision.BindingReceiptID) mapped in section 3 below, or as something new entirely, is not decided here -- Master's ruling owns this fork."
  - id: q25-operator-identity-attribution
    status: RESOLVED
    text: "SOW-29 marked this BEHAVIOUR-UNVERIFIED on the premise that no mechanism records who granted an authorization. That premise is WRONG, corrected in section 3 below: a real, traceable consent-to-effect join already exists end to end (operator.Device, Handle-checked and expiring, to its own scoped Binding, to organization.ValidateEffect's independent re-check, to BindingReceiptID stamped on the decision, with AuthorityRef citing the exact device and operation). What remains genuinely open is narrower: whether THIS contract's own grants should be bound to that existing chain directly, or need their own, additional attribution field -- not whether attribution exists at all."
  - id: q26-standing-mandate-citation-format
    status: OPEN
    text: "Carried unchanged from SOW-29."
  - id: q27-sow-89-citation-does-not-check-out
    status: OPEN
    text: "A relayed citation this rev (a settings.local.json effective-settings receipt said to exist in a SOW-89) was checked directly against live bytes by an independent research pass before being used, per the exact discipline this session has repeatedly required. It does not check out: the only SOW numbered 89 anywhere in the corpus (quackverse-cto-relay-SOW-89-archaeology-recon.md) is an unrelated chain-archaeology recon with zero mentions of settings.local.json, and a full-tree search for a file named settings.local.json anywhere under workspaces/ returns nothing. This citation is NOT incorporated into this contract and is flagged back rather than silently dropped or silently built on. If a real receipt exists under a different name or number, it needs to be re-cited precisely."
ledger:
  - claim: authorization-substrate-remapped-against-assigning-code
    state: FINDING
    commit: "none -- a recon finding correcting SOW-29's own prior finding, not a code landing"
    check: "none -- two general-purpose research agents, run in parallel this session, read full function bodies and their exact assigning call sites (not field names alone) across internal/operator/store.go, internal/organization/organization.go, internal/lifecycle/types.go and controller.go, internal/meetings/store.go and types.go and document_change.go, and internal/organization/work.go, plus searched the sow_repo for the settings-receipt and v8-attempt citations relayed this rev. Every specific claim in sections 3-6 below carries the file:line citation the agents reported; this stream did not re-verify each one byte-for-byte a third time before drafting, and says so rather than implying independent re-confirmation beyond the two parallel passes."
  - claim: sow-29-retractions-applied
    state: SHIPPED
    commit: "none -- SOW-29 (work_repo-adjacent sow_repo commit 8a83cfc1) is retained unedited per the append-only convention for filed SOWs; this SOW records the retraction and supersedes it on the specific points named in section 2, it does not rewrite it"
    check: "none -- a documentation correction, not a code change; the correction itself is the content of sections 2-6 below, checked against the research agents' own live-source citations rather than against any automated gate"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# runtime-bridge-supervisor SOW-30 — the authorization contract, corrected against real substrate

## 0 — Identity handshake

**Stream:** `runtime-bridge-supervisor` · **SOW:** this file, `n: 30`, supersedes `n: 29`.
Same scope: Scope 1, the trusted operator-to-effect authorization contract. `SOW-29` is
retained unedited, per the append-only convention this stream has already paid for twice
(`SOW-26`, `SOW-28`) — this SOW records what in it was wrong and supersedes those specific
claims, it does not rewrite the file itself.

## 1 — The methodology failure, named plainly before the corrections

Master's own words: *"I built it from field NAMES without reading the functions that ASSIGN
them. A NAME IS PRESENCE; THE ASSIGNING CALL SITE IS THE MEANING."* `SOW-29` made exactly
this mistake in one place: it concluded expiry was a codebase-wide gap after checking only
two files (`admission_reservation.go`, `guard.go`) that happened to be already known from
this stream's own prior courier work, rather than searching the actual codebase for where
expiry as a *concept* is enforced. Every correction below was produced by reading the
assigning code directly — full function bodies, not field lists — and every claim below
carries the file:line where that code actually lives.

## 2 — What is retracted from `SOW-29`, one by one

- **"`ActionDecision` already is the commitment" — retracted.** `Decide`
  (`internal/meetings/store.go:173-242`) writes `action-decisions/<DecisionID>.json` and
  `by-action/<ActionID>.json`; a non-identical record at either path returns `ErrConflict`
  (equal is idempotent replay, not revision). Confirming a decision requires
  `action.State == ActionProposed`; a confirmed action is no longer `ActionProposed`, so
  there is no state a later, different confirmation could land in. `grep` for
  `supersed|revise|revision|replaces|previous` across `internal/meetings/types.go` returns
  **zero hits**, confirmed live this session. `ActionDecision` cannot represent the case
  Master posed: *"Monday's source confirms an outcome; Tuesday's source corrects its scope
  and deadline while preserving the same accountable outcome."*
- **"`InvocationAuthorization` is the reservation, with `ProjectID` as cost centre" —
  retracted.** Confirmed against the live type (`internal/meetings/types.go:137-151`):
  `LeaseID`/`AttemptID` are identity fields, not quantities. A package-wide grep for
  `amount|currency|micro|cost|quantity|spend` across all of `internal/meetings` returns zero
  hits. **Spend reservation does not exist anywhere in this codebase.** Any cost-tracking
  contract (Scope 2) is new construction, not reuse of this type.
- **"`ActionRelease` is release," stated too loosely in `SOW-29`'s own §10 — sharpened.**
  Read in full this rev: `Store.ReleaseAction` (`internal/meetings/store.go:414-455`)
  requires the linked `ActionDecision.State == ActionConfirmed`, builds an
  `organization.WorkPacket` with `AuthorizationID: decision.BindingReceiptID`
  (`store.go:439`), calls `Organization.AdmitPacket` (`:441`), and only on
  `Decision == "AUTHORIZED"` constructs and idempotently writes the `ActionRelease`
  (`:442-453`). This is **work admission into the organization**, gated on an independent
  authority re-check — never budget release, never publication proof.
- **Expiry — retracted as a codebase-wide gap.** `SOW-29` §5 claimed *"neither existing
  mechanism implements this today,"* generalizing from two files that happen not to. Section
  4 below names four real, independently-enforced expiry mechanisms this stream did not look
  for the first time. The gap is narrower than claimed: not "expiry doesn't exist," but
  "this contract hasn't yet decided which of the four existing shapes, if any, its own grants
  should reuse."
- **Operator-identity attribution — retracted as `BEHAVIOUR-UNVERIFIED` with no carrier.**
  `SOW-29` §8 stated *"no mechanism found records WHO granted an authorization in an
  auditable way."* Section 3 below traces a real, working, end-to-end chain. The open
  question narrows from "does attribution exist" to "should this contract's own grants bind
  to that existing chain, or need something additional" (`open_questions#q25`, now
  `RESOLVED` on the existence question, still `OPEN` on the binding question).

## 3 — The real consent-to-effect join, traced end to end

`internal/operator/store.go` defines `Device{ID, OperatorID, Revision, Revoked, ExpiresAt,
Scopes, Capabilities, Bindings}` (`:22-31`). The **Handle checks at `store.go:348`**, read in
full:

```go
d, ok := st.Devices[deviceID]
if !ok || d.Revoked || !now.Before(d.ExpiresAt) || st.Settings == nil ||
    d.OperatorID != st.Settings.OperatorID {
    return ErrDenied
}
```

This refuses an unknown device, a revoked device, an **expired** device, and any device
whose recorded operator does not match the configured `Settings.OperatorID` — one of the
four expiry mechanisms named in §4.

Tracing the actual caller, `internal/service/operator.go:105-125`: the already-Handle-checked
device's own scoped `Binding` (`CapsuleID`, `GitHubSubjectID`) is read and passed into
`Organization.ValidateEffect` (`internal/organization/organization.go:276-318`) — a
function its own doc comment calls *"intentionally read-only: a failed identity check cannot
create authority."* `ValidateEffect` independently re-checks the claimed capsule and subject
against a **separately recorded** `organization.BindingEvent`, refusing on mismatch,
revocation, or expiry, and returns `Decision: "AUTHORIZED"` only on a full match. `Decide`
(`store.go:198-205`) requires exactly that decision before persisting, and on success stamps
`v.BindingReceiptID = authorityReceipt.ReceiptID` onto the `ActionDecision`. The decision's
own `AuthorityRef` is set to `"operator-gateway/" + d.ID + "/" + r.OperationID`
(`operator.go:124`) — a citable trace from one specific authenticated device, through one
specific operation, to one specific, independently-verified organization receipt.

**This chain already answers "who authorized this" for the parts of the system that use it.**
This contract's own remaining question is whether its grants ride this exact chain or need a
distinct one (`open_questions#q24`, `q25`).

## 4 — Expiry: four real mechanisms, not a gap

1. **Operator device expiry** — `operator/store.go:348`, `!now.Before(d.ExpiresAt)`, quoted
   in full above.
2. **Organization binding expiry** — `organization.go:304-309`:
   ```go
   if current.ExpiresAt != "" {
       expiresAt, _ := time.Parse(time.RFC3339, current.ExpiresAt)
       if !time.Now().UTC().Before(expiresAt) {
           return refused(current.EventID, errors.New("organization.binding_expired")), nil
       }
   }
   ```
   Optional per-binding — an empty `ExpiresAt` never expires under this specific check.
3. **Lifecycle endpoint ownership expiry** — `internal/lifecycle/types.go`,
   `ActorEndpoint.Validate` (`:122-154`): `if e.OwnershipExpiresAt.IsZero() ||
   !e.OwnershipExpiresAt.After(now) { return errors.New("lifecycle.endpoint_ownership_expired") }`
   — enforced wherever an endpoint is (re-)validated, e.g. `RotationPlan.Validate`.
4. **Lifecycle command expiry** — carried on `LifecycleCommand` (`types.go:210-231`,
   `Validate` checks internal consistency at `:244-253`) and **actively enforced against wall
   clock** at `internal/lifecycle/controller.go:410-411`: `if now.After(status.Command.
   ExpiresAt) { return c.transition(status, StateExpired, ...) }`, independently again at
   `rotation_continuity.go:109`.

None of these four is a spend/quantity mechanism, and none was designed for a one-shot
operator grant — but they are proof that this codebase already has a working, varied
vocabulary for "this identity-bearing record stops being valid at a specific time," which
this contract's own `ExpiresAt` requirement should be checked against for reuse before
inventing a fifth shape.

## 5 — The revision case: the codebase's own answer, not a new invention

`internal/meetings/document_change.go`'s `ReviseDocumentChange` (`:221-235`) is the exact
precedent Master named:

```go
func ReviseDocumentChange(previous DocumentChangeProposal, nextProposalID, baseRevision string,
    targetBaseline, proposedContent []byte, createdAt time.Time) (DocumentChangeProposal, error) {
    if previous.Validate() != nil || nextProposalID == previous.ProposalID {
        return DocumentChangeProposal{}, ErrInvalid
    }
    return NewDocumentChangeProposal(DocumentChangeProposalInput{
        ProposalID: nextProposalID, SupersedesProposalID: previous.ProposalID, ...
    })
}
```

It refuses reusing the predecessor's own `ProposalID`, mints a wholly new proposal whose
`ProposedContentDigest`/`TargetBaselineDigest`/`PreviewDigest` are recomputed from the *new*
bytes, and links back to the predecessor by `SupersedesProposalID` alone. Downstream,
`AuthorizeDocumentChange` derives `AuthorizationID`/`EffectID`/`IdempotencyKey` from the
*new* proposal's own digest — nothing is inherited from the superseded record. **This is
present in document-change and absent from actions and decisions — a real, working,
supersede-with-new-identity pattern this contract should follow rather than invent a
sixth one.** Whether `WorkPacket`'s own `PacketID`/`OwnershipKey` (`internal/organization/
work.go:14-29`, doc comment: *"WorkPacket is immutable authorized work; amendments are later
records, never edits"* — itself already stating the same append-only instinct) should adopt
this exact pattern is **Principal's own open fork**, not resolved here, per Master's explicit
instruction not to let two seats settle it bilaterally.

## 6 — Two citations checked this rev, one did not survive

**A relayed "approved v8 attempt / post-restoration warning" citation was traced, not found
verbatim, but substantiated by a real, closely-matching chain**, not incorporated as a literal
quote: `runtime-principal-definition`'s `SOW-51` records an operator-approved, one-attempt,
digest-pinned daemon-transition run that **aborted fail-closed** with a verified plist revert;
`SOW-52`/`SOW-54` record the restoration and state plainly, in `SOW-54`'s own words: *"the
candidate v8 transition permission is spent and must not be repeated."* That sentence is a
**real, lived instance** of this contract's own core principle — a grant consumed exactly
once, non-transferable, never silently re-issued — already operating in this org outside any
contract like this one existing yet.

**A second relayed citation — a settings-receipt in a "SOW-89" — was checked and does not
survive.** The only SOW numbered 89 anywhere in the corpus is an unrelated chain-archaeology
recon with zero mentions of a settings receipt; no file named `settings.local.json` exists
anywhere in the scanned tree. This is not incorporated into the contract, and is named here
as a citation that failed verification rather than silently dropped (`open_questions#q27`).

## 7 — Classification, corrected and tightened to Master's own stricter rule

Adopting the rule verbatim: *"SUPPORTED means a carrier exists and its assigning code says
so — never observed to work. BEHAVIOUR-UNVERIFIED applies to EVERY supported row without
exception until an isolated CI receipt exists."* Every row below is corrected against §2-6
above, and every `SUPPORTED` row now carries its mandatory `BEHAVIOUR-UNVERIFIED` companion —
a primitive proven in its own original context is not thereby proven in this new one.

| Piece | Class | Evidence |
|---|---|---|
| Digest-pin + re-verify-at-use | **SUPPORTED**, and **BEHAVIOUR-UNVERIFIED** in this new use | `seatprofile.checkReference`, `profile.go:278-308` — carrier and assigning code confirmed; never run as part of an authorization grant, no isolated CI receipt for that composition |
| Atomic single-use claim, exclusive-after-validation | **SUPPORTED**, and **BEHAVIOUR-UNVERIFIED** in this new use | `nativecourier/guard.go:67-89` — proven for SendMessage dispatch specifically (root CI, fifteen cases); not proven as a general-purpose grant-consumption primitive |
| Operator device / organization binding consent-to-effect join | **SUPPORTED**, and **BEHAVIOUR-UNVERIFIED** for this contract's own use | `operator/store.go:348`, `organization.go:276-318`, `meetings/store.go:198-205`, `operator.go:105-125` — the join is real and enforced for its own existing callers; never invoked by anything resembling this contract's own grant type |
| Expiry (four mechanisms) | **SUPPORTED**, and **BEHAVIOUR-UNVERIFIED** for a fifth, contract-specific shape | §4 above; each independently enforced in its own domain, none built or tested for a one-shot operator grant |
| Supersede-with-new-identity for a revisable outcome | **SUPPORTED**, and **BEHAVIOUR-UNVERIFIED** outside document-change | `document_change.go:221-249`; proven for `DocumentChangeProposal` specifically, never applied to an action, decision, or work packet |
| Durable pre-attempt outcome logging | **SUPPORTED**, and **BEHAVIOUR-UNVERIFIED** in this new use | `phased-daemon-transition-v9.py`'s `note()`, fsync-before-risky-call; proven for that script's own phases only |
| Spend reservation / cost quantity tracking | **DOES NOT EXIST** | zero hits for `amount|currency|micro|cost|quantity|spend` across all of `internal/meetings`; Scope 2's own construction, not reuse |
| `admission_reservation.go` as the grant type's own home | **DISQUALIFIED** | carried from `SOW-29`; concurrent identically-parameterised reservations collide on one deterministic ID |
| `ActionDecision`/`Decide` as the grant type's own home | **DISQUALIFIED, this rev** | cannot represent a revisable outcome; `ErrConflict` on any non-identical re-decision; no supersession fallback exists |

## 8 — Resume pointer

Holding for Master's ruling on `q24` and `q26` (unresolved forks) and on `q27` (the failed
citation, named rather than silently corrected around). `q25` is resolved on the narrow
existence question and left open on the narrower binding question. Scope 2 is **not**
started this rev, per Master's own repeated instruction that Scope 1 comes first — the real
Scope 2 relations mapped by the research this rev (`ActionDecision`, `InvocationAuthorization`,
`InvocationDisposition`, `InvocationReconciliation`, `ActionRelease` in
`internal/meetings/types.go`; `WorkPacket` correctly located at `internal/organization/
work.go:14-29`, not in `internal/meetings` as `SOW-29` implied) are recorded for that later
pass, not acted on now. No `work_repo` git operation this rev — pure `sow_repo` filing,
source-and-contract only, no live effect. **No push attempted**, per the standing Operator
permission checkpoint (`SOW-27`'s `open_questions#q23`, unchanged) — commit locally.
