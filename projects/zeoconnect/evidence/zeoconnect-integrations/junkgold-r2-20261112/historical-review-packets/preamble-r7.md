# ZEOconnect review packet, revision 7: R6-1 corrected

**Bound to:** `rodriveracom/zeoconnect` PR 11 head `{HEAD}`
**Last independently reviewed head:** `6a3c194a3ff69da572ed0b3a309f226e5bcdc5dc` (PR 12; REQUEST CHANGES, finding R6-1). PR 12 has since been merged **into PR 11's branch**, so PR 11 now carries it. **Section F is the delta from `6a3c194a`**: the merge commit plus the R6-1 correction.
**Pinned zeocore:** `355810c8a8b32c056ab6976115bb8869a316940b` · **Governing record:** rodriveracom/org-zeroemployeeorg issue 722.

Every file is reproduced in full from `git show <rev>:<path>`, each with its own sha256. This file begins at the title line above and ends with one trailing newline.

## Response to R6-1 (accepted; reproduced by the author before any change)

**R6-1 High: a stale scan plus a stale drain can delete the currently active credential.** Exactly right, and it exposes that I fixed R1c too narrowly. I moved *writer entitlement* under the lock, but left the other reason to keep an envelope, **"it is in use"**, in unlocked `protected` snapshots taken before listing. As you put it, those are different reasons, and an `idle` row is what a successful promotion leaves behind.

**Correction, following your bounded requirement.**
- The locked projection now includes `active_secret_ref` and `key_secret_ref`.
- `_is_in_use(owner, secret_ref)`: the live token or client key of an **unrevoked** connection. Judged under the credential-row lock, against the row as it is now.
- **One decision authorizes every deletion:** `claim_for_deletion`. Under the lock: an in-use reference is **never** deletable whatever the obligation's reason, and that spurious obligation is removed; `candidate`/`unrecorded` additionally need no entitled writer and are then turned into `abandoned`; `abandoned`, `superseded` and `revoked` are otherwise deletable. `abandon_candidate` delegates to the same function, restricted to pending reasons, so there is one rule.
- **An in-use reference is not even recorded as `unrecorded`**: `owe_cleanup` checks under the lock and returns without inserting.
- **The drain and the scan keep no snapshot of what is protected.** Both `protected` sets are deleted. A scan may discover a live reference; it never grants permission to delete one.
- **Revocation, and only revocation, lifts the protection**, so the right to delete after revocation is preserved.
- Candidate registration, promotion and abandonment stay serialized on the same lock.

**Why a terminal obligation cannot later name a live reference.** Promotion consumes only a `candidate` row bound to a live claim. A reference whose row is `abandoned`, `superseded` or `revoked` can therefore never become active after the locked check has passed, so the vault deletion that follows, which necessarily happens outside that transaction, cannot hit a reference that is or will become live.

**A gap the new rule exposed, also closed.** If a connection *record* is `REVOKED` but its credential row was never tombstoned, the in-use protection would now, correctly by its own logic, keep that token. Reconciliation therefore tombstones first, so revocation wins.

## Tests

Your counterexample is transplanted (type annotations only) and passes. Added:
- `test_in_use_references_are_never_recorded_or_deleted_until_revoked`: for the active token and the key, under every obligation reason, neither `claim_for_deletion` nor `abandon_candidate` succeeds, the spurious row is removed, the drain deletes nothing, reads still work; after the tombstone both are deletable.
- `test_a_promoted_reference_stops_being_anyones_garbage`: recorded by a scan, registered, promoted; then repeatedly re-recorded and drained by stale workers while the row is `idle`; it survives.
- `test_revoked_connection_without_a_tombstone_is_tombstoned_then_cleaned`.
- An opt-in PostgreSQL race for this ordering, **unexecuted**.

Section H ends by running R6-1, these, all six earlier reviewer counterexamples and the ruling's acceptance cases by name: 19 passed.

## Your other observations, recorded

- **`CustodyScope` is an internal trusted-code convention, not proof of authentication**; its factory accepts a connection-shaped object. Agreed. Endpoint authentication remains the authority boundary, and I will not present the scope as more than that.
- **`relinquish` must not become a caller-authorized arbitrary-reference deletion API.** Agreed; it stays internal to the manager, which supplies only its own freshly minted handle.
- **Duplicate Python/SQL liveness expression:** still a maintenance risk. Conformance tests cover both transitions; not otherwise addressed here.

## What is NOT established

| Item | Status |
|---|---|
| A DEK reference created without its envelope | **Open**, pending the separate atomic `put` change. **Complete credential deletion is not proven and not claimed.** |
| Anything against PostgreSQL | **Not run.** Twelve opt-in tests exist and none has executed. `FOR UPDATE` is a no-op on SQLite; as you noted R6-1 did not depend on that, but every lock-order claim here is exercised as logic, not as locking. DEFERRED UNTIL RUNTIME-READY AUTHORIZED VENUE. |
| The unextracted parent commit | You did not separately certify PR 11's R1c correction at `6958581a`; it is included in full in this packet. |
| Revolut, deployment, production readiness | None. |

`make verify` at this head: 269 passed, 12 skipped (section H, unedited). **No credentials and no customer data.**
