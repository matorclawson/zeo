---
sow: runtime-bridge-supervisor
rev: ae
n: 31
schema_rev: 17
project: zero-employee
genre: sow
seat: AGENT
incarnation: fe71d5c2
resume_cost: 0
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 30
status: HELD
lifecycle: DESIGN-MEMO
issue_first: true
requested_by: "Master (PID 93826): withdraws the q27 negative (the SOW-89 citation resolves and exists, verified this rev by this stream's own git cat-file -e and rev-parse against the exact pinned commit:path and blob) and issues three corrections retracting parts of the prior relay -- deterministicReservationID is idempotency, not a concurrency defect, and admission_reservation.go is not disqualified; an effect grant need not itself be a revisable business outcome, immutable version-bound grants superseded by a new grant are correct design, and ActionDecision's own inability to revise in place does not disqualify it as authorization substrate; a confirmed decision does not mutate ActionCandidate out of PROPOSED, the by-action decision index is the actual constraint, verified independently by App Sparring. Then the actual instruction: write the field/state/owner contract now, as a bounded draft, explicitly without requesting a package-home ruling first, naming trust root and mandate evidence, project and assignment lineage, delegated-scope issuance, revocation and expiry; exact operation/resource/destination and artifact digest, approval scope, actor and assignment restriction, and an attempt identity distinct from authorization identity; a prepare/validate to atomic-claim to execution-start to result-known to unknown/reconciliation state machine with crash windows and evidence ownership; the five-layer responsibility split (app/gateway, ZEO runtime, Master, executor, independent provider/OS gates); and three traced walkthroughs -- a routine authorized reseat under standing delegation without a new operator prompt, a version-bound external publication, and an actual refusal that remains refused. Native durable evidence is the product contract, not chat or SOW narration alone. Concrete Scope 2-adjacent evidence supplied: courier-reported-cost-ledger-v1.json (28 dispatches, USD 8.793222, CLI-reported estimates not invoice-reconciled actuals), and one entry reporting USD 0.5905805 against --max-budget-usd 0.50 that returned error_max_budget_usd after SendMessage succeeded and the receiver incorporated it -- already reconciled, not to be resent"
binds: []
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: a76718ef2645df1e7b2f382ad0028e16f3ddb70c
last_head_work_repo: 60b134150cae1deec226db2767435ad4c6d19022
open_questions:
  - id: q24-where-does-the-grant-type-live
    status: OPEN
    text: "Still genuinely open and, per Master's own explicit instruction this rev, NOT to be resolved as a precondition for this SOW. The contract below is written so that EffectAuthorization/AttemptClaim can be homed as an extension of admission_reservation.go's own request/ID/write/verify shape (now un-disqualified, section 2 below), as a sibling of document_change.go's ReviseDocumentChange pattern, or as a new package -- the field/state/owner content does not depend on which."
  - id: q26-standing-mandate-citation-format
    status: OPEN
    text: "Carried unchanged. Walkthrough A below assumes a StandingMandateRef citing a dated ruling with landing_commit, per this stream's own existing proposal -- not newly ruled on."
  - id: q28-allocation-identity-forcing-mechanism
    status: OPEN
    text: "Section 2 below states distinct spend allocations need distinct allocation identities forced independently of shared/repeatable request parameters (e.g. an explicit per-instance nonce or nested attempt counter), so that two genuinely different allocations under the same scope, amount and actor do not collide the way admission_reservation.go's own deterministicReservationID would if used unmodified for that purpose. Exactly how that forcing mechanism should be shaped -- caller-supplied nonce, server-issued sequence, or something else -- is not decided here and belongs with whoever owns Scope 2's own cost contract, not resolved unilaterally by this stream."
ledger:
  - claim: sow89-citation-independently-reverified-this-rev
    state: FINDING
    commit: "none -- a recon finding, not a code landing"
    check: "git cat-file -e 951055fe627bab5d53ee6fe0cbbae8d5d94c06b0:projects/zero-employee/sow/operator-runtime-restoration/operator-runtime-restoration-SOW-89-approved-transition-permission-and-accountable.md, run live this session against the sow_repo, exits 0; git rev-parse against the same commit:path returns ad056457dee9f7171b59103d12e73e1b4316fbb6, the exact blob Master cited. This stream's own prior q27 negative (SOW-30) is confirmed wrong: the earlier research pass searched by bare SOW number and by filename across the wrong worktree tree rather than resolving a pinned commit:path directly, which cannot falsify a citation that names an exact object. The effective-settings path (/Users/rodbot/code/zeroemployeeorg/org/.claude/settings.local.json) and root's own SOW-91 commit (37c7105a, confirmed a real commit this session via git cat-file -t and git show --stat, six files including reviewed-app-contract-sow02.md and reviewed-transition-v10.py) were also independently checked this rev and both resolve. Neither file's actual content was read beyond existence/shape, per the standing discipline against dumping settings/credential content."
  - claim: sow30-three-claims-retracted
    state: SHIPPED
    commit: "none -- SOW-30 (sow_repo commit 254a6dd2) is retained unedited per the append-only convention; this SOW records and supersedes the three specific retracted claims, it does not rewrite the file"
    check: "none -- a documentation correction. Section 2 below states each retraction against Master's own corrected framing: deterministicReservationID is idempotency for a repeated identical allocation, not a defect, and the real requirement (distinct allocation identity plus an atomic shared envelope) is a different subject than what SOW-30's table conflated it with; an immutable, version-bound, supersede-with-a-new-grant authorization design is correct and ActionDecision's own in-place immutability does not disqualify it as substrate; the by-action decision index, not the ActionCandidate state field, is what blocks a second differing decision for one action."
  - claim: field-state-owner-contract-drafted
    state: DESIGN
    commit: "none -- a bounded design draft, no package touched, no code written into any Go package, per the standing no-live-effect instruction and the explicit instruction not to request a package-home ruling as a precondition"
    check: "none -- a design document. Acceptance evidence for the mechanism itself is stated in section 6 below (an AuthorizationID must never be claimable twice even by two well-formed AttemptClaims; a claim surviving a crash between CLAIMED and EXECUTION_STARTED must never be silently retried, only advanced or escalated to UNKNOWN; a nonzero exit or a provider-level refusal signal must never be read as proof of non-occurrence without an independent evidence check, per the courier-reported-cost-ledger-v1.json counterexample cited directly below) -- these are proposed behavioural tests for a not-yet-built mechanism, not results of any test run this session."
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# runtime-bridge-supervisor SOW-31 — the field/state/owner authorization contract, bounded draft

## 0 — Identity handshake

**Stream:** `runtime-bridge-supervisor` · **SOW:** this file, `n: 31`, supersedes `n: 30`.
Same scope: Scope 1. `SOW-29`/`SOW-30` are retained unedited. This rev both retracts three
of `SOW-30`'s own claims and delivers the actual field/state/owner contract Master named
still missing — not deferred behind a package-home ruling, per explicit instruction.

## 1 — `q27` withdrawn, re-verified independently rather than taken on trust

Master's own correction: a pinned citation is `commit:path`, and searching a different
worktree or a bare SOW number cannot falsify it. Re-run live this session, independently of
Master's own report: `git cat-file -e 951055fe627bab5d53ee6fe0cbbae8d5d94c06b0:projects/
zero-employee/sow/operator-runtime-restoration/operator-runtime-restoration-SOW-89-approved-
transition-permission-and-accountable.md` exits `0`; `git rev-parse` against the same
`commit:path` returns `ad056457dee9f7171b59103d12e73e1b4316fbb6` — the exact blob cited.
Root's own `SOW-91` (`37c7105a…`) is confirmed a real commit (`git cat-file -t`, `git show
--stat`: six files, including a reviewed app contract and a reviewed transition script).
The effective-settings path, `/Users/rodbot/code/zeroemployeeorg/org/.claude/
settings.local.json`, exists on disk (confirmed by `ls`, content not read, matching the
standing discipline against dumping permission/credential file content). `SOW-30`'s own
`q27` is retracted here as the wrong instrument applied to the right question: a tree search
answers "does this exist somewhere I looked," never "does this specific pinned object
exist" — those are different questions, and only the second is what a citation asks.

## 2 — Three retractions from `SOW-30`, precisely

- **`admission_reservation.go` is NOT disqualified.** `SOW-30` treated
  `deterministicReservationID`'s content-derived identity as a concurrency defect. Master's
  correction: deterministic same-request identity is **idempotency** — a genuine feature,
  since a repeated attempt at the *same* allocation must dedupe onto one record, never be
  double-counted. The real, separate requirement this stream's own prior framing conflated
  with that one: **distinct spend allocations need distinct allocation identities, forced
  independently of shared or repeatable request parameters, plus an atomic shared envelope**
  that every allocation attempt checks-and-decrements against so concurrent allocations
  cannot overcommit it together. `admission_reservation.go`'s own shape already gives the
  dedupe half correctly; the distinct-identity-forcing half and the atomic envelope are what
  would need adding, not a reason to rule the whole primitive out (`open_questions#q28`).
- **An effect grant does not need to be a revisable business outcome itself.** `SOW-30`
  disqualified `ActionDecision`/`Decide` as the grant's own substrate because it cannot
  represent a revision in place. Master's correction: immutable, version-bound grants,
  revised only by minting a **superseding new grant**, are the *correct* design — exactly
  the pattern `SOW-30` §5 already recommended (`ReviseDocumentChange`'s own
  supersede-with-new-identity shape). `ActionDecision`'s own immutability is not a defect in
  an authorization substrate; it is the same property this contract wants. Un-disqualified.
- **A confirmed decision does not move `ActionCandidate` out of `PROPOSED`.** Verified
  independently by App Sparring. The actual constraint enforcing "no second, different
  decision for one action" is the **by-action decision index** (`by-action/<ActionID>.json`'s
  own idempotent-write-with-conflict-on-mismatch behaviour), not a state-machine transition.
  This is a useful correction for this contract specifically: an idempotent index keyed by
  the *right* identity is a real, reusable pattern for attempt tracking (§4 below), independent
  of whatever a candidate's own lifecycle state says.

## 3 — `EffectAuthorization`: the grant, immutable per version

| Field | Meaning |
|---|---|
| `AuthorizationID` | content-derived identity of every field below; the grant's own identity |
| `SupersedesAuthorizationID` | empty for a genesis grant; set to the prior `AuthorizationID` when this grant replaces one, per §2's supersede-with-new-identity resolution |
| `TrustRoot` | `OPERATOR_DEVICE_EVENT` \| `STANDING_MANDATE` — which evidence kind backs this grant, never inferred |
| `OperatorEventRef` | when `TrustRoot=OPERATOR_DEVICE_EVENT`: the citable trace, reusing the real, already-enforced shape found in `SOW-30` §3 (`"operator-gateway/" + deviceID + "/" + operationID"`, itself resting on `operator.Device`'s Handle-checked, expiring, revocable identity, cross-checked by `organization.ValidateEffect`) |
| `StandingMandateRef` | when `TrustRoot=STANDING_MANDATE`: a dated ruling citation carrying a `landing_commit`, reusing this org's own existing ruling vocabulary |
| `IssuerSeat` | the seat exercising delegated scope to mint this grant (the operator directly, or Master exercising a standing mandate on the operator's behalf) — never blank |
| `Organization`, `ProjectID` | reusing `organization`/`WorkPacket`'s own vocabulary directly |
| `MandateRefs` | reusing `WorkPacket`'s own `meeting:/interpretation:/action:/decision:/operator-intent:` citation shape (`SOW-30` §3, §5) |
| `ExpiresAt` | required, non-optional, absolute wall-clock deadline, checked before every other test |
| `Revoked`, `RevokedAt`, `RevokedBy` | mirrors `operator.Device.Revoked` and `organization.BindingEvent.Revoked`'s own existing vocabulary, deliberately, rather than a new shape |
| `EffectClass` | `PERSISTENCE` \| `LAUNCH` \| `INSTALL` \| `SPEND` \| `PUBLICATION` (`SOW-29` §3) |
| `Operation`, `Resource`, `Destination` | the exact verb, target, and landing place — no wildcards |
| `ArtifactDigest` | required sha256 whenever the operation acts on a specific artifact; empty only when structurally inapplicable |
| `ArtifactVersion` | optional human-readable label alongside the required digest |
| `ApprovedActorSeat` | the one seat authorized to consume this grant; blank/wildcard explicitly disallowed |
| `AssignmentRestriction` | optional binding to a specific worktree/machine/incarnation, closing the non-transferable requirement |

## 4 — `AttemptClaim`: the one-shot consumption record, its own distinct identity

| Field | Meaning |
|---|---|
| `AttemptID` | its own identity, derived from `AuthorizationID` plus a forced-distinct nonce — **never equal to `AuthorizationID`**, satisfying the attempt-identity-distinct-from-authorization-identity requirement directly |
| `AuthorizationID` | the grant being consumed |
| `State` | the state machine, §5 |
| `ClaimedAt` | when the atomic claim succeeded |
| `ExecutionEvidenceRef` | populated once durable, native evidence exists — never a chat/SOW narration standing in for it |
| `Outcome` | unset \| `SUCCESS` \| `FAILURE` \| `AMBIGUOUS`, set only at `RESULT_KNOWN` or on reconciliation |

**The idempotency reuse from §2:** exactly one `AttemptClaim` may ever successfully claim a
given `AuthorizationID` — enforced the same way `by-action/<ActionID>.json` enforces at most
one decision content per action (an index keyed by the identity that must be unique,
conflict on any second write), and the same way `nativecourier/guard.go`'s own
`claim_exclusively()` enforces at-most-one-send per dispatch (`O_CREAT|O_EXCL`, claimed only
after every precondition already passed).

## 5 — The state machine, with crash windows and evidence ownership named at each step

1. **`PREPARING`** — `EffectAuthorization` re-verified against present reality: `ExpiresAt`
   not passed, `Revoked` false, the actor requesting is `ApprovedActorSeat`, and — reusing
   `seatprofile.checkReference`'s own re-verify-at-use pattern — the artifact on disk still
   hashes to `ArtifactDigest` right now, not merely at grant time. **No claim exists.** Owner
   of evidence: none yet required. **Crash window:** free — nothing has happened, a full
   restart from `PREPARING` costs nothing and risks nothing.
2. **`CLAIMED`** — the atomic single-use claim succeeds, exclusively, only after every
   `PREPARING` check passed (`nativecourier/guard.go`'s own ordering, reused deliberately: a
   wrong attempt never burns the claim, but a second *correct* attempt is refused). **This is
   the point of no re-claim** — no other `AttemptClaim`, ever, for this `AuthorizationID`.
   Owner of evidence: the claim record itself, durable, written before the next step is
   attempted. **Crash window:** if the process dies here, the claim exists with no execution
   evidence; on resume this is **never re-claimed** (the claim is already exclusive and
   spent) — it must advance to `EXECUTION_STARTED` if a fresh attempt process can safely
   resume the same claim, or be escalated directly to `UNKNOWN_RECONCILIATION` if too much of
   `ExpiresAt`'s own window has elapsed to trust a stale claim's own freshness.
3. **`EXECUTION_STARTED`** — the effect-producing call is actually invoked. This mirrors
   `nativecourier`'s own ERROR/OUTCOME BOUNDARY: from this instant forward, **no bare error
   return is permitted anywhere in this contract's own machinery** — every exit is an
   `Outcome`, `AMBIGUOUS` at minimum, never silence read as failure. Owner of evidence: the
   executor (`ApprovedActorSeat`), who must durably record the attempt-in-progress **before**
   the risky call, reusing the daemon-transition scripts' own `note()`-before-risky-call
   discipline. **Crash window: the most dangerous one.** If the process dies here, the effect
   may or may not have landed — this state is **never silently retried**, by construction; it
   transitions only to `RESULT_KNOWN` (independent confirmation) or `UNKNOWN_RECONCILIATION`
   (no confirmation yet reachable).
4. **`RESULT_KNOWN`** — an **independent** signal confirms the outcome, never the
   effect-producing call's own self-report alone. This reuses the courier's own classify()
   discipline directly: multiple signals must agree (a provider-side receipt, a re-read of
   the destination, a receiver's own confirmation) before `SUCCESS` is recorded; a single
   convenient signal is never trusted alone, and a disagreement among signals is
   `AMBIGUOUS`, never resolved by picking one. Owner of evidence: whichever layer captured
   the independent signal (§7) — the record lives in `ExecutionEvidenceRef`, native and
   durable, never only narrated.
5. **`UNKNOWN_RECONCILIATION`** — evidence is incomplete or contradictory, or a crash
   occurred inside `EXECUTION_STARTED` with nothing conclusive recovered yet. The original
   `AttemptClaim`'s own exclusive claim on the `AuthorizationID` **stays spent regardless** —
   reconciliation resolves what already happened, it never reopens the claim for a fresh
   attempt. If reconciliation concludes the effect did **not** occur, a fresh attempt
   requires a **new**, superseding `EffectAuthorization` (§2, §3) — never a second claim
   against the original. Owner of evidence: whoever performs reconciliation, durably,
   including the exact independent check that resolved it.

## 6 — The worked counterexample this state machine is built to survive

`courier-reported-cost-ledger-v1.json` (SHA `6e18a47c653d94f069d2d01b9ae489db9920070af8fca5f1ff54b502f086ab31`,
28 completed dispatches, USD 8.793222 total, explicitly CLI-reported estimates, not
invoice-reconciled actuals, not total project cost) contains one entry worth the whole
ledger: a call reporting USD 0.5905805 against a configured `--max-budget-usd 0.50`, which
returned `error_max_budget_usd` **after** the `SendMessage` had already succeeded and the
receiver had already incorporated it. Mapped onto §5 directly: `EXECUTION_STARTED`
completed a real, successful effect; the process's own self-reported signal
(`error_max_budget_usd`, a refusal-shaped exit) is exactly the kind of single, convenient,
un-independently-checked signal `RESULT_KNOWN` must never trust alone — an independent
signal (the receiver's own confirmation) is what actually resolves this to `SUCCESS`. This
is **already reconciled** — under §5's own rule, the original `AttemptClaim` stays spent and
is never re-claimed; the message is never resent. It is also, separately, direct evidence
for §7 below: a provider-level threshold (`--max-budget-usd`) is an independent gate distinct
from this contract's own layers, and it can refuse *after* an effect has already landed — the
CLI threshold is not a hard aggregate budget, and its own nonzero-shaped exit is not proof of
no delivery.

## 7 — The five layers, and what each may and may not do

- **App/gateway capture and receipt presentation.** Authenticates the operator (or the
  standing-mandate citation), captures intent, and presents a durable receipt back
  (`BindingReceiptID`'s own existing pattern, reused). Never executes anything itself.
- **ZEO runtime validation, admission, reconciliation.** Re-verifies `PREPARING`'s own
  checks, performs the atomic `CLAIMED` admission (reusing `organization.AdmitPacket`'s own
  vocabulary deliberately, not a new word for the same concept), and owns the
  `UNKNOWN_RECONCILIATION` resolution path.
- **Master sequencing and assignment.** Decides *when* an already-admitted `AttemptClaim`
  proceeds relative to other in-flight work, and *which* seat (`ApprovedActorSeat`)
  consumes it. **Never** mints, alters, or bypasses the authorization itself — the direct
  encoding of this session's own `SOW-27`/`SOW-28` lesson: a relay from Master is
  sequencing, never authorization.
- **Executor consumption.** The one assigned seat is the only party that may transition
  `CLAIMED` → `EXECUTION_STARTED`, by actually performing the effect — the same
  author-never-self-execute-across-a-venue-boundary discipline this stream has itself
  operated under all session for anything requiring root's or the operator's own venue.
- **Independent provider/OS permission gates.** Launchd, a git remote's own push ACLs, a
  signing certificate's own OS Keychain gate, a CLI's own budget threshold — these are
  **separate from, and not guaranteed to agree with,** every layer above. Passing this
  contract's own admission never implies the provider will comply, and the provider's own
  refusal signal never proves the effect didn't happen either — §6 is the concrete proof of
  both directions of that asymmetry.

## 8 — Three traced walkthroughs

**A — Routine authorized reseat under standing delegation, no new operator prompt.** A
`StandingMandateRef` already exists (dated, `landing_commit`-carrying, narrowly scoped to
routine reseats in one project). Master, as `IssuerSeat`, mints an `EffectAuthorization`
citing it directly — `TrustRoot=STANDING_MANDATE`, no fresh operator event required, because
the mandate itself is the pre-granted consent for exactly this repeated, narrow class.
`EffectClass=PERSISTENCE`, `Operation="organization.cutover"`, `ApprovedActorSeat`=the
reseating stream. `PREPARING` re-verifies the mandate is still unexpired and unrevoked and
the endpoint digest matches; `CLAIMED`/`EXECUTION_STARTED` perform the reseat via the real,
already-existing `organization.Cutover` (`organization.go:204-263`); `RESULT_KNOWN` is
confirmed by independently re-reading the new `BindingEvent`'s own existence afterward,
never by trusting the cutover call's own return value alone.

**B — Version-bound external publication.** An operator event authorizes publishing artifact
digest `D` to `origin/main`. `EffectClass=PUBLICATION`, `ArtifactDigest=D` required and
exact, `ExpiresAt` short (publication windows should be tight; a stale grant against a moved
target is exactly the digest-mismatch case `PREPARING` exists to catch). `PREPARING`
re-hashes the artifact on disk against `D` — a change since grant time refuses outright, even
under an otherwise valid, unexpired grant. `EXECUTION_STARTED` is the push itself;
`RESULT_KNOWN` requires an **independent** read of the destination (fetch, then
content-address the tip against `D` — exactly this stream's own `§SHARED-MAIN` discipline,
practiced all session for every SOW push this rev's own chain performed), never merely the
push command's own exit code. A network partition after the object reaches the remote but
before the client confirms is `UNKNOWN_RECONCILIATION`, resolved by the same independent
read; any retry requires a new, superseding `EffectAuthorization`, never a second claim.

**C — An actual refusal that remains refused.** `PREPARING` finds a mismatch — expired grant,
wrong actor, artifact digest drift. Refusal happens **before** any claim, logged durably with
the exact failing check named, mirroring the daemon-transition's own note-before-risky-call
discipline applied to the refusal path too. This specific `EffectAuthorization` **stays
refused** — never silently retried by the same or a different seat; a genuine fresh attempt
needs either a corrected, new grant or an explicit, separately-authorized override, never a
blind retry (this stream's own standing `§8` rule: never blind-retry a refusal). This
walkthrough also covers §6's own shape explicitly: a refusal *signal* arriving after an
effect already landed is not, by itself, proof the effect didn't happen — it is evidence
requiring the same independent check `RESULT_KNOWN` always requires, never a shortcut around it.

## 9 — Native durable evidence is the product, not chat or SOW narration

Every claim above is designed so its OWN proof lives in a durable, native record —
`ExecutionEvidenceRef`, the claim file itself, the independently re-read destination — never
solely in a SOW's own prose or a chat transcript. This SOW narrates the design; it is not
itself the evidence the design produces once built.

## 10 — Resume pointer

Holding. Per Master's own explicit instruction, no package-home ruling is requested as a
precondition for this filing (`open_questions#q24` stays open, stated as genuinely
undecided, not blocking). `open_questions#q26` and the newly opened `q28` (the
allocation-identity-forcing mechanism) remain for Master's or Scope 2's own owner to settle.
No `work_repo` git operation this rev — pure `sow_repo` filing, source-and-contract only, no
live effect, no package touched. **No push attempted**, per the standing Operator permission
checkpoint (`SOW-27`'s `open_questions#q23`, unchanged) — commit locally.
