---
sow: runtime-bridge-supervisor
rev: af
n: 32
schema_rev: 17
project: zero-employee
genre: sow
seat: AGENT
incarnation: 09bff3ea
resume_cost: 0
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 31
status: HELD
lifecycle: DESIGN-MEMO
issue_first: true
requested_by: "Master (PID 93826): accepts SOW-31's structure and releases Scope 2, with three specific closing items for Scope 1 first. First, the withdrawal-by-re-verification lesson (a tree search or a bare identifier lookup can never falsify a pinned commit:path citation) belongs in the contract's own evidence rules, not only in this stream's chain -- a negative is only as good as the instrument's scope. Second, hold this stream's own rule against itself: reusing seatprofile's re-verify-at-use, the guard's exclusive-after-validation claim, and the classifier's multi-signal discipline is right, but each is SUPPORTED for its prior use and BEHAVIOUR-UNVERIFIED for this new composition, and that must be stated where each reuse is actually cited, not left to a separate table alone. Third, one invariant must be visible in the state machine rather than implied: AMBIGUOUS EXECUTION MUST RECONCILE BEFORE ANOTHER EFFECT -- UNKNOWN_RECONCILIATION must be a state that blocks the next effect, not merely a label the record carries while a second attempt proceeds"
binds: []
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 9927e4d6
last_head_work_repo: 60b134150cae1deec226db2767435ad4c6d19022
open_questions:
  - id: q24-where-does-the-grant-type-live
    status: OPEN
    text: "Carried unchanged. Scope 1 is now accepted in structure with Scope 2 released; this question is still not a precondition for either."
  - id: q26-standing-mandate-citation-format
    status: OPEN
    text: "Carried unchanged."
  - id: q28-allocation-identity-forcing-mechanism
    status: OPEN
    text: "Carried unchanged from SOW-31; now directly relevant to Scope 2, which this stream takes up next."
ledger:
  - claim: evidence-rule-added-a-negative-is-only-as-good-as-the-instrument
    state: SHIPPED
    commit: "none -- a documentation addition to the design contract, no code, no package touched"
    check: "none -- section 1 below states the rule directly: a claimed absence must name the exact instrument used and its scope, and a tree search or bare identifier lookup can never stand as a negative against a pinned commit:path citation, which only resolving that exact citation can falsify. Grounded in this stream's own SOW-30 to SOW-31 sequence: a q27 negative built on a tree search was withdrawn only once the actual commit:path was resolved directly (git cat-file -e, git rev-parse), confirmed live both times this session."
  - claim: reuse-classification-restated-inline-at-each-citation
    state: SHIPPED
    commit: "none -- a documentation correction to SOW-31's own section 5, delivered as a new SOW per the append-only convention rather than an in-place edit"
    check: "none -- section 2 below restates, at each of the three specific reuse points SOW-31 named, that the primitive is SUPPORTED for its own prior, original use and BEHAVIOUR-UNVERIFIED for this contract's new composition -- not left to stand only in a separate classification table, which is what SOW-31's own text as filed actually did."
  - claim: unknown-reconciliation-made-an-explicit-blocking-state
    state: SHIPPED
    commit: "none -- a documentation correction sharpening SOW-31's own state machine; no code exists yet to test this against"
    check: "none -- section 3 below restates UNKNOWN_RECONCILIATION as a precondition-failure PREPARING must check for any OTHER EffectAuthorization or AttemptClaim targeting the same Resource+Destination, not merely a rule that the ORIGINAL claim stays spent -- closing the gap Master named: a label the record carries while a second, different attempt proceeds against the same resource is not blocking, an enforced precondition check is."
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# runtime-bridge-supervisor SOW-32 — the blocking invariant and the evidence rule, Scope 1 closed

## 0 — Identity handshake

**Stream:** `runtime-bridge-supervisor` · **SOW:** this file, `n: 32`, supersedes `n: 31`.
Scope 1's three closing items. `SOW-29`–`SOW-31` are retained unedited, per the append-only
convention this stream has now paid for three times in one scope (`SOW-26`, `SOW-28`, and
implicitly here) — corrections to an already-filed design go in a new SOW, never a rewrite.

## 1 — The evidence rule, stated for the contract itself

*A negative is only as good as the instrument's scope.* This stream's own `q27` (`SOW-30`)
was withdrawn not because Master said so, but because this stream re-ran the actual
resolving instrument (`git cat-file -e` and `git rev-parse` against the exact pinned
`commit:path`) and got a different answer than the earlier tree search had. **The two
instruments answer different questions**: a search over a tree answers "does something
matching this name appear where I looked"; resolving a `commit:path` answers "does this
exact object exist" — and only the second is what a pinned citation asks. This rule now
belongs in the authorization contract's own evidence discipline, not only in this stream's
own chain: **any claimed absence, anywhere this contract's own evidence trail is checked
(an `ExecutionEvidenceRef`, a reconciliation finding, a revocation record), must name the
exact instrument used and its scope.** A negative produced by a broader or looser instrument
than the one the citation itself specifies is not a valid negative — it is evidence of
nothing beyond where that instrument looked.

## 2 — Reuse classification, restated at each citation, not left to a table alone

`SOW-31` §5 cited three existing, proven mechanisms without restating, at each citation
itself, that proof of the primitive in its own original use is not proof of this new
composition. Corrected here, inline, exactly where each is used:

- **`seatprofile.checkReference`'s re-verify-at-use pattern (`PREPARING`).** **SUPPORTED**
  for its own original purpose — pinning and re-verifying a Go executable's identity before
  invocation. **BEHAVIOUR-UNVERIFIED** for re-verifying an arbitrary `ArtifactDigest` inside
  this contract's own `PREPARING` step — that composition has never run, anywhere, and no
  isolated CI receipt exists for it.
- **`nativecourier/guard.go`'s exclusive-after-validation claim (`CLAIMED`).** **SUPPORTED**
  for its own original purpose — at-most-one-`SendMessage`-per-dispatch, proven this session
  across all fifteen courier cases under root's own isolated CI. **BEHAVIOUR-UNVERIFIED** as
  a general-purpose `AuthorizationID` claim primitive for five different effect classes —
  fifteen proven cases of one narrow effect are not proof of this contract's own, much wider
  surface.
- **The courier classifier's multi-signal discipline (`RESULT_KNOWN`).** **SUPPORTED** for
  its own original purpose — classifying one `SendMessage` dispatch's own JSONL capture.
  **BEHAVIOUR-UNVERIFIED** as the general shape for confirming *any* of this contract's five
  effect classes (a launchd registration, a git push, a signed binary, a spend receipt) —
  each of those has its own, not-yet-designed set of independent signals, and none of them is
  the courier's own JSONL stream.

Prior proof of a primitive confirmed narrowly does not transfer whole to a new, wider use —
each row in `SOW-30`'s own classification table already said this once; it now says it again
at the point of use, where a reader is least likely to miss it.

## 3 — `UNKNOWN_RECONCILIATION` is a blocking state, not a label

`SOW-31` §5 stated the original `AttemptClaim`'s own claim on its `AuthorizationID` "stays
spent regardless" of reconciliation — true, but insufficient: that sentence prevents the
**same** claim from being reopened, it says nothing about a **different, freshly-superseding**
`EffectAuthorization` proceeding against the **same** `Resource`/`Destination` while the
original attempt's outcome is still unresolved. Corrected, as an explicit precondition:

**While any `AttemptClaim` sits in `UNKNOWN_RECONCILIATION` for a given `Resource` +
`Destination` pair, `PREPARING` for any OTHER `EffectAuthorization` or `AttemptClaim`
targeting that same `Resource` + `Destination` MUST fail this check before any other check is
even evaluated** — expiry, actor, and digest checks are moot if this one fails. This is not a
convention the record merely carries; it is a precondition `PREPARING` enforces, the same way
it enforces `ExpiresAt` and `Revoked`, and it fails the same way: loudly, before any claim,
logged with the specific unresolved `AttemptClaim` it is blocking behind. The block lifts
only when reconciliation resolves the ambiguous attempt to `SUCCESS` or `FAILURE` — never on
a timeout, never on a superseding authorization's own mere existence, and never silently.

This closes exactly the gap the `courier-reported-cost-ledger-v1.json` counterexample (`SOW-31`
§6) would otherwise leave open one level up: that specific ambiguous-then-reconciled call is
safe *because* it was never resent while ambiguous — this section makes that safety a
checked precondition for every future effect this contract governs, not a fact that happened
to hold once.

## 4 — Resume pointer

`SOW-31`'s structure stands as accepted; this SOW's three additions are the whole of what
was missing. Scope 1 is closed for this rev. **Scope 2 — the shared controlling cost
contract — is released** and taken up next, carrying forward: authority lease, work release,
and spend reservation as three separate things; the quantity itself as the whole gap;
distinct allocations require distinct allocation identities plus an atomic shared envelope,
while repeats of the *same* allocation must deduplicate (deterministic same-request identity
is idempotency, not a defect, per `SOW-31` §2); retain incurred-or-uncertain charges on
cancel, release only the unspent; reconcile against actual evidence; keep currency, estimate,
and unknown distinct; and the four required test shapes — concurrent overcommit, duplicate
requests, uncertain provider costs, restart and replacement — against the real evidence
already supplied (`courier-reported-cost-ledger-v1.json`, 28 dispatches, USD 8.793222, CLI
estimates, not invoice-reconciled actuals, not total project cost). No `work_repo` git
operation this rev — pure `sow_repo` filing, source-and-contract only, no live effect. **No
push attempted**, per the standing Operator permission checkpoint (`SOW-27`'s
`open_questions#q23`, unchanged) — commit locally.
