# ZEOconnect review packet, revision 6: custody enumeration, reconciliation, idempotent revoke

**Bound to:** `rodriveracom/zeoconnect` PR 12 head `{HEAD}`
**PR 12 is stacked on PR 11**, whose head `6958581a4a8b9ec3a132ca0cb20a96edb48124ab` was delivered as packet revision 5 and **has not yet been independently reviewed**. **Section F is the delta from that head**, i.e. exactly PR 12. Section G is cumulative from `05550cd6` and therefore also contains PR 11's still-unreviewed R1c correction.
**Pinned zeocore:** `355810c8a8b32c056ab6976115bb8869a316940b` · **Governing record:** rodriveracom/org-zeroemployeeorg issue 722.

Every file is reproduced in full from `git show <rev>:<path>`, each with its own sha256. This file begins at the title line above and ends with one trailing newline; its sha256 is published separately on the issue.

## What this implements

The elders' custody design ruling of 2026-09-21: **A and C approved; B and D approved with conditions.** Atomic `put` was ruled in as a *separate* change and is **not** here.

### D. Pre-existing defect, with the distinction the ruling required
`private.zeoconnect_revoke_dek` returned `false` alike for a missing reference, a wrong binding and an already revoked key; the wrapper treated `false` as failure. `CredentialVault.delete` revokes the key and then deletes the envelope in two transactions, so a process that stopped between them left that envelope undeletable for ever, for every connector. I had proposed treating `false` as success; the ruling rejected that. Implemented instead:
- `private.zeoconnect_revoke_dek_outcome` returns `revoked | already_revoked | not_found | binding_mismatch`, locks the row, and **checks the binding before reporting a prior revocation**.
- `KeyWrapper.revoke` stays success-or-exception. Correctly bound and live, or correctly bound and already revoked: succeeds. Wrong binding or backend failure: `CustodyError`. Missing reference: the distinct `CustodyKeyMissing`, **and the envelope is kept**.
- The Cloud KMS wrapper was reviewed against the same contract: it keeps no per-key state, so it is trivially idempotent and cannot report a wrong binding or missing key. Its docstring now says so; its behaviour is unchanged.

### A. Enumeration, shared and policy-free
`EnumerableCustody.list_references(scope, after=, limit=)` is a separate protocol, so other connectors and their fakes are untouched. `CustodyScope` cannot be built from two strings; it is derived from a connection already loaded under its tenant. Bounded 1-100, keyset-paginated, new index. Returns `secret_ref, credential_kind, version, created_at` and nothing else. Continuation tokens are bound to their scope. Documented and tested as a traversal, not a snapshot.

### B. Lifecycle, with the three guarantees
1. `abandon_candidate`, candidate registration and `promote` all **lock the credential row first** and judge against that current row.
2. Registering a candidate, including `unrecorded → candidate`, requires under that lock the **current claim id, the version seen, `sent`, and an unrevoked, unsuspended row**.
3. A refused registration **raises** `CandidateRefused`; the manager gives up before promotion. An abandoned reference cannot be registered again.
`unknown` is handled as "that attempt has irrevocably lost permission", established by the state machine, never by elapsed time. Reconciliation protects `connection.secret_ref` and, **where no credential state exists, records and deletes nothing**.

### C. Repeatable reconciliation
Runs on every `revoke` and can be run again. Reports examined / deleted / retained-or-pending, or "this scan found no remaining eligible references", and always adds that a later pass may find envelopes written since. It never says complete.

## Questions I would attack if I were reviewing this

1. **`relinquish` does not check entitlement**; it is the writer giving up its own envelope. It refuses to touch a `candidate` registered under another claim id, but it will abandon any `unrecorded` row for the named envelope. Is there an ordering where the wrong party calls it?
2. **`reconcile` reads `recorded` once, before paging.** A reference that gains a cleanup row mid-scan is then passed to `owe_cleanup`, which does not rewrite an existing row. I believe that is safe; it is worth checking.
3. **An `unrecorded` reference is released when the row is `idle` or `claimed`.** My argument: a writer only stores an envelope after `sent`, so no entitled writer can own a reference seen while the row is not `sent`. Does that hold if a writer stores its envelope and the row then moves to `idle` by `release`? (`release` happens only for an `unavailable` token outcome, in which no envelope is stored.)
4. **For a revoked connection with no credential state**, references are deleted directly with no durable obligation, relying on the next pass to retry. Acceptable?
5. `_attempt_is_live` is the single definition used by registration and abandonment; `promote` expresses the same condition in SQL through `_live(state)` plus `sent` and the claim id. **Two expressions of one rule** is a drift risk.

## What is NOT established

| Item | Status |
|---|---|
| A DEK reference created without its envelope | **Open.** Atomic `put` will address it separately. **Complete credential deletion is not proven and not claimed.** |
| Anything against PostgreSQL | **Not run.** The new SQL function, its `for update`, the index, grants and RLS are unexecuted. `FOR UPDATE` is a no-op on SQLite, so the lock-order claim is exercised as logic, not as locking. Database qualification is DEFERRED UNTIL RUNTIME-READY AUTHORIZED VENUE. |
| PR 11's R1c correction at `6958581a` | **Not yet independently reviewed**, and this PR builds on it. |
| Any request to Revolut; any deployment | None. |

`make verify` at this head: 265 passed, 11 skipped (section H, unedited; it ends by running the ruling's acceptance cases and all six earlier reviewer counterexamples by name: 30 passed). **No credentials and no customer data.**
