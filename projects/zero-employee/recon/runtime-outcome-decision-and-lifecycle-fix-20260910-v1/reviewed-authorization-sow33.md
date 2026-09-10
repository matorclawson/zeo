---
sow: runtime-bridge-supervisor
rev: ag
n: 33
schema_rev: 17
project: zero-employee
genre: sow
seat: AGENT
incarnation: 48c87e61
resume_cost: 0
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 32
status: HELD
lifecycle: SELF-CORRECTION
issue_first: true
requested_by: "Master (PID 93826): SOW-31 accepted as a useful bounded draft, independent acceptance pending four concrete corrections, revised in this next append-only SOW. One, revocation as mutable fields inside the content-hashed EffectAuthorization destroys the very identity the claim is fenced to -- keep the grant immutable, record revocation as an append-only event keyed by the stable AuthorizationID, define effective supersession, and check revocation and expiry at both the claim and execution-authorization boundaries including parent-mandate revocation. Two, PREPARING never actually resolves the claimed trust root, a citation string is evidence to resolve, not authentication by itself, the exact error Master made releasing the persistence change -- specify resolution of the operator event and binding revision, the mandate chain, the allowed effect scope, and current revocation checks, require a durable project assignment identity, and distinguish stable logical assignment from current executor identity and generation, reusing the existing gateway and organization records rather than inventing cryptography. Three, CLAIMED can advance in a fresh process with no owner and no exclusion mechanism, two fresh processes must not both advance the same claim -- define an exclusive owner and generation fence and proof the old executor cannot still proceed before transfer, plus three precision points: a durable pre-call EXECUTION_STARTED record never proves the call was invoked, UNKNOWN_RECONCILIATION must block duplicate effects across superseding grants not only within the same AuthorizationID, and expiry alone is not a crash or non-occurrence detector. Four, a contradiction Master caused: section 7 said Master never mints authorization while IssuerSeat and walkthrough A explicitly allow Master minting under a standing mandate -- preserve bounded delegated issuance with runtime validation and remove the contradiction, and in walkthrough C separate an invalid request, an expired-or-revoked grant, and an actual provider refusal, since a wrong-actor or wrong-digest request must never permanently burn a grant that PREPARING does not consume, and never imply an override erases an independent provider refusal. Required acceptance cases: revoked parent, concurrent claim recovery, wrong-request then valid-request, ambiguous effect then superseding grant, routine reseat under valid standing delegation. One scope correction: binding cutover alone is not complete reseating, provision and resume and verified progress remain separate lifecycle acceptance. Context, not action: the lifecycle candidate is committed with tests and isolated CI is being prepared at that exact pin, the public lifecycle flag remains false"
binds: []
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 00703bd0
last_head_work_repo: 60b134150cae1deec226db2767435ad4c6d19022
open_questions:
  - id: q24-where-does-the-grant-type-live
    status: OPEN
    text: "Carried unchanged. The immutability fix in section 1 below narrows this: whatever package eventually homes EffectAuthorization must also home a SEPARATE, append-only revocation-event store keyed by AuthorizationID, and reusing organization.BindingEvent's own LeaseEpoch/RuntimeID vocabulary for the owner/generation fence (section 3) is a further reason to lean toward the organization package's own neighbourhood -- still a lean, not a decision."
  - id: q26-standing-mandate-citation-format
    status: OPEN
    text: "Carried unchanged, now sharpened by section 2: a StandingMandateRef is not authenticated by being present as a citation string -- resolving it means walking to the actual ruling, confirming landing_commit is reachable, and confirming the mandate has not itself been superseded or revoked. The exact citation SHAPE is still open; the RESOLUTION requirement is not."
  - id: q28-allocation-identity-forcing-mechanism
    status: OPEN
    text: "Carried unchanged from SOW-31/32, relevant to Scope 2."
  - id: q29-owner-generation-fence-mechanism
    status: OPEN
    text: "Section 3 below requires an exclusive owner/generation fence for CLAIMED-to-EXECUTION_STARTED, reusing organization.BindingEvent's own LeaseEpoch/RuntimeID concept rather than inventing new cryptography, per Master's own explicit instruction. The exact mechanics of proving an old executor cannot still proceed before a new one takes over (a lease timeout, a fencing token checked by the effect's own destination, or something else) are not decided here -- this stream names the requirement and the precedent to reuse, not the wire-level mechanism."
ledger:
  - claim: revocation-immutability-defect-fixed
    state: SHIPPED
    commit: "none -- a documentation correction to SOW-31's own section 3; SOW-31 (sow_repo commit 9927e4d6) is retained unedited per the append-only convention"
    check: "none -- section 1 below removes Revoked/RevokedAt/RevokedBy as mutable fields on EffectAuthorization itself (their presence inside a content-hashed identity meant mutating them changed the very AuthorizationID an AttemptClaim is fenced to, breaking the fence it depends on) and replaces them with a separate, append-only RevocationRecord keyed by the stable AuthorizationID, defines effective supersession explicitly, and requires revocation/expiry re-checks at both the claim boundary and the execution-authorization boundary, including parent-mandate revocation propagating to every grant issued under it."
  - claim: preparing-now-resolves-trust-root-not-merely-checks-presence
    state: SHIPPED
    commit: "none -- a documentation correction to SOW-31's own PREPARING description"
    check: "none -- section 2 below specifies PREPARING must resolve the cited operator event/binding revision against the live operator.Device and organization.BindingEvent records (SOW-30 section 3's own already-mapped chain), resolve the mandate chain to a landed, unsuperseded ruling, confirm the resolved scope actually covers this exact EffectClass/Operation/Resource, and re-check current revocation on the underlying substrate, not only on the grant's own now-immutable fields. Distinguishes stable logical assignment (which seat is authorized in general) from current executor identity and generation (which specific live process holds the exclusive claim right now), reusing organization.BindingEvent's own LeaseEpoch/RuntimeID fields rather than inventing a new mechanism."
  - claim: claimed-to-execution-started-fence-and-three-precision-points-added
    state: SHIPPED
    commit: "none -- a documentation correction to SOW-31's own state machine"
    check: "none -- section 3 below requires an exclusive owner/generation fence, reusing the same LeaseEpoch/RuntimeID vocabulary, before CLAIMED may advance to EXECUTION_STARTED in a fresh process, with the old executor proven unable to still proceed before transfer. Also corrects three points precisely: EXECUTION_STARTED's own durable record proves an attempt was imminent, never that the call was actually invoked; UNKNOWN_RECONCILIATION's own blocking scope (SOW-32 section 3) already keys on Resource+Destination rather than AuthorizationID lineage and therefore already blocks across superseding grants, reconfirmed rather than re-derived; and expiry is restated as governing new claims only, never as evidence resolving an in-flight attempt's own outcome."
  - claim: master-minting-contradiction-removed-walkthrough-c-separated
    state: SHIPPED
    commit: "none -- a documentation correction removing a real, named self-contradiction between SOW-31 sections 3 and 7"
    check: "none -- section 4 below replaces the absolute never-mints framing with bounded delegated issuance: Master may mint only by exercising an already-resolved standing mandate (section 2's own resolution bar applies identically), and may never originate a fresh operator-direct grant. Walkthrough C is corrected to separate an invalid request (refused, does not consume or burn the grant, a later correct request against the same grant can still succeed, matching nativecourier/guard.go's own wrong-then-right property) from an expired-or-revoked grant (unusable by any request, a new superseding grant is required) from an actual provider refusal (a real execution outcome requiring the same independent-evidence resolution as any other RESULT_KNOWN case, and never something an override may erase)."
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# runtime-bridge-supervisor SOW-33 — immutability, resolution, and fencing corrected

## 0 — Identity handshake

**Stream:** `runtime-bridge-supervisor` · **SOW:** this file, `n: 33`, supersedes `n: 32`.
Same scope: Scope 1. `SOW-29`–`SOW-32` are retained unedited. Four corrections this rev,
one real contradiction removed, five acceptance cases now required, one walkthrough scope
corrected.

## 1 — Revocation cannot live inside the identity it would destroy

`AuthorizationID` is content-derived from every field on `EffectAuthorization`, and `SOW-31`
§3 put `Revoked`/`RevokedAt`/`RevokedBy` **on that same struct.** Mutating those fields to
revoke a grant changes the hash, which changes `AuthorizationID`, which breaks the fence an
already-issued `AttemptClaim` is keyed to — **the act of revoking destroys the identity the
claim depends on to stay fenced.**

**Fixed:** `EffectAuthorization` is now **fully immutable** once minted — `Revoked`,
`RevokedAt`, `RevokedBy` are removed from it entirely. Revocation is a **separate,
append-only `RevocationRecord`**, keyed by the stable `AuthorizationID`:

| Field | Meaning |
|---|---|
| `AuthorizationID` | the stable grant this record revokes — never mutated, never re-hashed |
| `RevokedAt`, `RevokedBy` | when and by whom |
| `Reason` | free text, durable |

**Effective supersession, defined:** an `EffectAuthorization` is *effective* (currently the
one to check against) only when no other `EffectAuthorization` exists whose
`SupersedesAuthorizationID` equals it, **and** no `RevocationRecord` exists for it, **and**
no `RevocationRecord` exists for its own parent standing mandate (when `TrustRoot=
STANDING_MANDATE`) with a `RevokedAt` at or before this grant's own mint time. A grant minted
under a mandate that is *later* revoked becomes ineffective retroactively from the mandate's
own `RevokedAt` — **parent-mandate revocation propagates**, checked live, never assumed
absent.

**Checked at both boundaries, not once:** effective-supersession and revocation are
re-checked at `PREPARING` (before any claim) **and again immediately before
`EXECUTION_STARTED`** (after a claim, before the effect) — time may pass between the two, and
a grant valid at claim time is not thereby proven valid moments later.

## 2 — `PREPARING` must resolve the trust root, never merely check that a citation exists

`SOW-31`'s own `PREPARING` description listed expiry, actor, and digest checks and left the
`OperatorEventRef`/`StandingMandateRef` fields as bare citation strings — presence, not
authentication. Master's own words: *"a ruling citation, or a gateway/device/operation
string, is EVIDENCE TO RESOLVE, NOT AUTHENTICATION BY ITSELF. That is the exact error I made
releasing the persistence change."* Fixed, specified precisely:

- **`OperatorEventRef` resolution:** `PREPARING` looks up the cited device and binding
  against the live `operator.Device` and `organization.BindingEvent` records
  (`SOW-30` §3's own already-mapped chain — `operator/store.go:348`'s Handle check,
  `organization.go:276-318`'s `ValidateEffect`) and confirms **current** validity, not merely
  that the citation string is well-formed.
- **`StandingMandateRef` resolution:** walk to the actual ruling; confirm `landing_commit` is
  reachable; confirm the mandate itself has not been superseded or revoked (its own
  `RevocationRecord`, §1).
- **Allowed effect scope:** confirm the *resolved* mandate or operator event's own scope
  actually covers this exact `EffectClass`/`Operation`/`Resource` — a mandate existing is not
  a mandate covering this act.
- **Current revocation, on the substrate, not only the grant:** re-check the underlying
  device/binding/mandate's own live revocation state — a grant's own immutability (§1) means
  it never carries a stale revocation flag, but the substrate it rests on can still change
  underneath it.
- **A durable project assignment identity is required** — a real, persistent record
  (reusing `WorkPacket`'s own `ProjectID`/`OwnerSeat` vocabulary, `SOW-30` §3) that the
  effect is being performed for, not an ad hoc string.

**The gap named precisely:** `ApprovedActorSeat` plus an optional `AssignmentRestriction`
does not, by itself, establish a non-transferable execution claim. **Stable logical
assignment** (which seat/stream is authorized *in general* — `ApprovedActorSeat`) and
**current executor identity and generation** (which *specific live process*, right now, holds
the exclusive claim) are two different things and must not be conflated. This contract reuses
`organization.BindingEvent`'s own existing `LeaseEpoch`/`RuntimeID` fields (`SOW-30` §3,
`organization.go:32-48`) for the second — **not new cryptography**, the same vocabulary this
codebase already enforces monotonicity and mandatory supersession with (`organization.go:
167-186`).

## 3 — `CLAIMED` needs an exclusive owner/generation fence, and three precision fixes

`SOW-31` left `CLAIMED → EXECUTION_STARTED` open to a real race: a crash-recovering fresh
process can pick up an existing claim and advance it, and **nothing stops two fresh
processes from both trying.** Fixed: advancing past `CLAIMED` requires atomically claiming an
**owner/generation fence** — reusing the same `LeaseEpoch`/`RuntimeID` concept named in §2 —
and the old executor must be **proven** unable to still proceed (its own lease/generation
recognizably superseded, checked by whatever the effect's own destination can observe) before
a new one takes over. The exact wire-level mechanism is not decided here
(`open_questions#q29`); the requirement — no two live executors may believe they hold the
same claim at once — is not optional.

**Three precision points, corrected:**

- **A durable pre-call `EXECUTION_STARTED` record proves an attempt was imminent, never that
  the call was invoked.** `SOW-31` described this state as "the effect-producing call is
  actually invoked" — imprecise. The record is written *before* the risky call (matching the
  daemon-transition's own note-before-risky-call discipline), so its presence on recovery
  proves only that an attempt was about to be made, never that it happened. This is exactly
  why recovery from this state can only ever advance to `RESULT_KNOWN` or
  `UNKNOWN_RECONCILIATION`, never be silently retried.
- **`UNKNOWN_RECONCILIATION` already blocks across superseding grants, reconfirmed rather than
  re-derived.** `SOW-32` §3 keyed the block on `Resource`+`Destination`, not on
  `AuthorizationID` lineage — a freshly-superseding grant targeting the same
  `Resource`+`Destination` is already caught by that check, since the check never looks at
  which `AuthorizationID` is asking. No further change needed here; named explicitly so a
  reader does not have to re-derive it.
- **Expiry alone is never a crash or non-occurrence detector.** `ExpiresAt` governs whether a
  *new* `PREPARING`/`CLAIMED` may proceed. It says nothing about the outcome of an attempt
  already inside `EXECUTION_STARTED` when it expires — that attempt still requires the same
  independent-evidence resolution as any other, never an inference that expiry itself means
  "nothing happened."

## 4 — The contradiction removed, and Walkthrough C separated into three real things

`SOW-31` §7 stated Master *"never mints, alters, or bypasses the authorization itself"* while
§3's `IssuerSeat` and Walkthrough A explicitly have Master minting a grant under a standing
mandate — a direct, named self-contradiction, caused by Master's own earlier
absolute framing being carried into this contract uncorrected. **Fixed: bounded delegated
issuance, not "never."** Master may mint an `EffectAuthorization` **only** by exercising an
already-**resolved** (§2's own bar, identically applied) standing mandate. Master may
**never** originate a fresh, operator-direct grant (`TrustRoot=OPERATOR_DEVICE_EVENT`) —
that trust root can only come from the authenticated operator event itself. Sequencing and
bounded, validated delegated issuance are both real; neither is "never."

**Walkthrough C, corrected — three things, not one:**

1. **An invalid request** (wrong actor, wrong digest, malformed) is refused by `PREPARING`
   **without consuming or burning the grant** — the underlying `EffectAuthorization` remains
   effective, and a *subsequent, correct* request against the *same* grant can still succeed,
   exactly matching `nativecourier/guard.go`'s own wrong-then-right property. `SOW-31`'s own
   Walkthrough C said this specific `EffectAuthorization` "stays refused... never silently
   retried" — too absolute; that sentence correctly describes an *expired-or-revoked* grant,
   not an invalid *request* against an otherwise-good one.
2. **An expired-or-revoked grant** (§1) is unusable by any request, correct or not — a fresh,
   superseding grant is required for any further attempt, never a second claim against the
   original.
3. **An actual provider refusal** is a real execution outcome (past `PREPARING`/`CLAIMED`,
   inside `EXECUTION_STARTED`) and is resolved exactly like any other `RESULT_KNOWN` case —
   via independent evidence, never assumed to mean "no effect occurred" (`SOW-31` §6's own
   cost-ledger counterexample is precisely this case). **A provider gate is never ours to
   overrule at any layer** — no override in this contract may erase or bypass an independent
   provider refusal; it can only ever apply to *this contract's own* layers.

## 5 — Reseat scope corrected: binding cutover is not complete reseating

Walkthrough A (`SOW-31` §8) implied `RESULT_KNOWN`, confirmed by re-reading the new
`BindingEvent`, closes the reseat. It closes only the **binding-cutover effect** this specific
`EffectAuthorization` covers. **Provisioning/resume and verified progress are separate
lifecycle acceptance gates**, outside this authorization's own scope — a rebound seat that
has not resumed real work, or resumed but shows no verified progress, is not a completed
reseat merely because its binding record reads correctly. This contract's own `RESULT_KNOWN`
for the cutover effect is one input to that larger lifecycle acceptance, never a substitute
for it.

## 6 — Acceptance cases now required

Five, named directly, none run this session: **revoked parent** (a standing mandate is
revoked; every grant minted under it must become ineffective per §1's own propagation, even
though each grant remains individually immutable); **concurrent claim recovery** (two fresh
processes attempt to advance the same `CLAIMED` record; exactly one may win, per §3's
owner/generation fence); **wrong-request then valid-request** (an invalid request is refused
without burning the grant; a subsequent correct request against the same grant succeeds, per
§4); **ambiguous effect then superseding grant** (an `UNKNOWN_RECONCILIATION`'d attempt must
block a freshly-superseding grant targeting the same `Resource`+`Destination`, per `SOW-32`
§3, reconfirmed in §3 above); **routine reseat under valid standing delegation** (Walkthrough
A, re-run against §2's own resolution bar and §5's own corrected scope).

## 7 — Context received, no action taken

A lifecycle candidate is reported committed (`9b939c25c54c1bed8a69f7d92bb36f5f565a418d`) with
tests, with isolated CI-33 being prepared at that exact pin, and the public lifecycle flag
reported still `false`. Recorded as context this stream was given, not verified independently
this rev (out of this SOW's own scope, no claim made about it beyond receipt), and not acted
on — no live effect, source and contracts only, unchanged this rev.

## 8 — Resume pointer

Holding. `open_questions#q24`/`q26`/`q28` carried forward; `q29` (the owner/generation fence's
own wire-level mechanism) opened this rev. Scope 2 remains released and is this stream's own
next real work; this SOW is entirely Scope 1 correction, not a detour from it. No `work_repo`
git operation this rev — pure `sow_repo` filing, source-and-contract only, no live effect,
no package touched. **No push attempted**, per the standing Operator permission checkpoint
(`SOW-27`'s `open_questions#q23`, unchanged) — commit locally.
