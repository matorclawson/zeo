# ZEOconnect review packet, revision 10: R8-1 and R8-2 corrected, cleanup made durable

**Supersedes revision 9** (head `c3824362`), which the reviewer has stated was not inspected. Review this one only. What changed since r9 is the section "Durable cleanup" below and nothing else.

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
- **The connection's compare-and-set decides.** Activation claims the enrollment first (`awaiting_accounts → activating`) **before** touching the connection, so an expiry that already won refuses it **before any active connection is exposed**; it then takes the connection `PENDING → ACTIVE` by compare-and-set. `_destroy` takes the same connection `PENDING → REVOKED` by compare-and-set **before it changes anything else**. Exactly one lands. Losing changes nothing at all.
- **The first commit of this PR (`a400780d`) had only the enrollment claim, and I found it insufficient myself** (it was question 1 of the unpublished draft of this packet): a settle could hand a *slow, not dead* activation's claim back, expiry could claim the enrollment, and the activation's connection write could still land, after which expiry revoked a live connection. Reproduced as a failing test at `a400780d` (`test_a_slow_activation_and_expiry_are_decided_by_the_connection[False]`), corrected in `c3824362`, tested in both orders. PR 14's reported passing tests do not close R8 independently; that is the reviewer's to decide from this source.
- **Policy, defined as you asked:** reaching 24 hours makes an unfinished enrollment *eligible* for cleanup; it does **not** by itself bar a late activation.
- **The two-transaction activation window, both positions.** `_settle` brings an interrupted activation in line with the connection's status, which is the truth. Connection `ACTIVE`, whatever step the enrollment shows (including `abandoned` by an expiry that lost): settled to active, and expiry leaves it alone. Connection still `PENDING`: settled back to `awaiting_accounts`, which expiry may then claim. `expire` settles before it claims.
- The member's own `revoke` stays unconditional and wins over activation.

Both counterexamples are transplanted with type annotations only and pass. Your `_destroy` wrapper returns `None`, so `expire` does not assume a boolean from it.

## Durable cleanup (new in r10; the elders' disposition of 2026-09-21 19:58Z)

The disposition: an `abandoned` enrollment that still holds a key and is excluded from future scans is not a completed cleanup; preserve a cleanup-pending state until cleanup succeeds; PR 14 must not claim automatic cleanup; put the crash window in the acceptance tests. Accepted. In `8eef8a20`:

- New step **`cleanup_pending`**, written **before** anything is destroyed by every destruction path (expiry, the member's revoke, a failed callback), because `_teardown` writes it as its own first transaction. **`abandoned` is written only as the last step of a cleanup that reached its end.**
- `expire` selects `cleanup_pending` **whatever its age** and finishes it. Every teardown step was already safe to repeat.
- Expiry no longer marks the enrollment before it has won the connection, so the r9 window (question 3 there) no longer exists in that form: a stop after winning leaves an *unfinished* enrollment over a *revoked* connection, which the next sweep selects and resumes.
- `_settle` **never reinterprets a decided cleanup**: a member's revoke that stopped before revoking the connection is not settled back to active by the still-active connection. An `activating` enrollment whose connection can no longer become active becomes `cleanup_pending`, not `abandoned` (at r9 it was filed as abandoned with its key still in custody: that was a second instance of the same defect, found while fixing the first).
- Acceptance tests: stop after winning the connection; stop mid-teardown by expiry, by revoke of an unfinished enrollment, by revoke of an active one; stop right after recording the decision while the connection is still active; activation that lost its connection.
- **Not claimed: that cleanup is automatic.** Nothing schedules `expire`. It runs only when called, per tenant, and no caller exists. A `cleanup_pending` row in a tenant nobody sweeps stays pending forever, visibly.

## Decisions received, not yet built

- **Option B for enrollment.** WEB authenticates the browser and derives organization, account membership and connect-management permission server-side; the Broker keeps custody, signing, exchange, refresh and provider dispatch; WEB calls a narrow authenticated Broker interface and never receives the Broker database identity or provider secrets; device pairing alone confers no permission to add or manage connections; the state authorizes only its exact callback step; no identity field from a request body becomes a trusted `EnrollmentPrincipal`. **None of this exists yet.** This service layer was written to be identical under either option and needs no change for B; the surface that builds the principal is the unwritten part.
- **Security design draft:** draft 1 delivered and reviewed (not ratified; corrections ordered). The Broker must establish identity and current permission independently rather than trust a WEB claim; that changes the surface above this service, not this service.

## Questions I would attack

1. The expiry/activation decision now rests on `replace_if_status` being a single conditional `UPDATE … WHERE status = :expected` whose rowcount is honest under PostgreSQL READ COMMITTED with two concurrent writers. On SQLite the interleaving is simulated by re-entry, not by real concurrency. **That is the claim I would attack**, and it cannot be executed here.
2. `_teardown` remains several transactions.
3. `_teardown`'s first write is unconditional on status (anything but `abandoned` becomes `cleanup_pending`). It is reachable only from paths that have already decided destruction. If any future caller reaches it without having decided, it destroys an active connection. Is the guard in the right place?
4. The stored callback address is compared as an exact string. A deployment that changes its address strands in-flight enrollments until they expire. That is deliberate, but worth a second opinion.

## What is NOT established

| Item | Status |
|---|---|
| Reachability | **None.** No route exists |
| PostgreSQL | **Not run.** New column, constraint change, both policies and every compare-and-set unexecuted. DEFERRED UNTIL RUNTIME-READY AUTHORIZED VENUE |
| Revolut | No request made |
| Windows you did not certify | Unchanged: the non-atomic teardown, the stranded `exchanging` state, the pending-check in the undo |
| The credential boundary underneath | Code-review acceptance only; DEK-only orphan and atomic `put` open |

`make verify` at this head: 312 passed, 12 skipped (section H, unedited). **No credentials and no customer data.**
