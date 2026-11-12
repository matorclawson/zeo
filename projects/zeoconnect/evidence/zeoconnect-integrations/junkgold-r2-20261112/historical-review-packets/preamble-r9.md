# ZEOconnect review packet, revision 9: R8-1 and R8-2 corrected

**Bound to:** `rodriveracom/zeoconnect` PR 14 head `{HEAD}`
**Last independently reviewed head:** `fba70c0d8ba3fa0f794246dec4478675a8e8c64b` (PR 13; REQUEST CHANGES, R8-1 and R8-2). PRs 11 and 13 have since merged to `main`; PR 14 branches from `main`. **Section F is the delta from `fba70c0d`**: the two merge commits plus this correction.
**Pinned zeocore:** `355810c8a8b32c056ab6976115bb8869a316940b` · **Governing record:** rodriveracom/org-zeroemployeeorg issue 722.

Every file is reproduced in full from `git show <rev>:<path>`, each with its own sha256. This file begins at the title line above and ends with one trailing newline.

## Response to the findings (both accepted; both reproduced by the author before any change)

### R8-1 Medium: the callback did not enforce the enrollment environment
Correct. `_owned` validated the stored environment for member steps; `complete` did not, and then used the *receiving* service's environment for the exchange and the install.
- The stored **environment and callback address are checked before the state is consumed and before the key is touched**, and both are conditions of the consuming compare-and-set.
- A wrong-environment callback **neither exchanges nor spends the valid pending state**. Tested in both directions: zero exchanges, zero clients built, and the *same* state then completes through the correct service.
- **The callback address is now a stored, checked part of the binding**, as you asked. It is recorded at `begin` (new column) because Revolut checks the assertion's issuer against its host; `_owned` checks it too. A constructor argument alone did not prove deployment separation; this turns the binding into a fact on the row.

### R8-2 Medium: a stale expiry selection destroyed a since-activated connection
Correct. Selection and destruction were separate, and nothing serialized them with activation.
- **Two compare-and-sets; the connection's is the one that decides.** Activation claims the enrollment first (`awaiting_accounts → activating`) **before** touching the connection, so an expiry that already won refuses it **before any active connection is exposed**. `_destroy` claims an *unfinished* enrollment, then takes the connection `PENDING → REVOKED` by compare-and-set **before tearing anything down**; activation takes the same connection `PENDING → ACTIVE` by the same kind of statement. Exactly one lands. If expiry's does not, it destroys nothing and puts the enrollment back in line with the connection.
- **The first commit of this PR (`a400780d`) had only the enrollment claim, and I found it insufficient myself** (it was question 1 of the unpublished draft of this packet): a settle could hand a *slow, not dead* activation's claim back, expiry could claim the enrollment, and the activation's connection write could still land, after which expiry revoked a live connection. Reproduced as a failing test at `a400780d` (`test_a_slow_activation_and_expiry_are_decided_by_the_connection[False]`), corrected in `c3824362`, tested in both orders.
- **Policy, defined as you asked:** reaching 24 hours makes an unfinished enrollment *eligible* for cleanup; it does **not** by itself bar a late activation.
- **The two-transaction activation window, both positions.** `_settle` brings an interrupted activation in line with the connection's status, which is the truth. Connection `ACTIVE`, whatever step the enrollment shows (including `abandoned` by an expiry that lost): settled to active, and expiry leaves it alone. Connection still `PENDING`: settled back to `awaiting_accounts`, which expiry may then claim. `expire` settles before it claims.
- The member's own `revoke` stays unconditional and wins over activation.

Both counterexamples are transplanted with type annotations only and pass. Your `_destroy` wrapper returns `None`, so `expire` does not assume a boolean from it.

## Decisions received, not yet built

- **Option B for enrollment.** WEB authenticates the browser and derives organization, account membership and connect-management permission server-side; the Broker keeps custody, signing, exchange, refresh and provider dispatch; WEB calls a narrow authenticated Broker interface and never receives the Broker database identity or provider secrets; device pairing alone confers no permission to add or manage connections; the state authorizes only its exact callback step; no identity field from a request body becomes a trusted `EnrollmentPrincipal`. **None of this exists yet.** This service layer was written to be identical under either option and needs no change for B; the surface that builds the principal is the unwritten part.
- **Security design draft:** assigned to this session; not started.

## Questions I would attack

1. The expiry/activation decision now rests on `replace_if_status` being a single conditional `UPDATE … WHERE status = :expected` whose rowcount is honest under PostgreSQL READ COMMITTED with two concurrent writers. On SQLite the interleaving is simulated by re-entry, not by real concurrency. **That is the claim I would attack**, and it cannot be executed here.
2. `_teardown` remains several transactions.
3. Between expiry's enrollment claim and its connection compare-and-set the enrollment reads `abandoned` while the connection is still `PENDING`. A crash there leaves a PENDING connection with an abandoned enrollment, holding a key, that `expire` no longer selects. It is inert (no step accepts it; the member's `revoke` still tears it down) but it is a leak of a custody record, and I have not closed it.
4. The stored callback address is compared as an exact string. A deployment that changes its address strands in-flight enrollments until they expire. That is deliberate, but worth a second opinion.

## What is NOT established

| Item | Status |
|---|---|
| Reachability | **None.** No route exists |
| PostgreSQL | **Not run.** New column, constraint change, both policies and every compare-and-set unexecuted. DEFERRED UNTIL RUNTIME-READY AUTHORIZED VENUE |
| Revolut | No request made |
| Windows you did not certify | Unchanged: the non-atomic teardown, the stranded `exchanging` state, the pending-check in the undo |
| The credential boundary underneath | Code-review acceptance only; DEK-only orphan and atomic `put` open |

`make verify` at this head: 306 passed, 12 skipped (section H, unedited). **No credentials and no customer data.**
