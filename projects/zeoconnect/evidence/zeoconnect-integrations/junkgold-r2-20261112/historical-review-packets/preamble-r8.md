# ZEOconnect review packet, revision 8: assisted Revolut enrollment service

**Bound to:** `rodriveracom/zeoconnect` PR 13 head `{HEAD}`
**Stacked on PR 11**, whose head `edfaa36ed427ebc9906cc9c46b706080a3088086` has your scoped code acceptance (revision 7). **Section F is the delta from that head, i.e. exactly PR 13.**
**Pinned zeocore:** `355810c8a8b32c056ab6976115bb8869a316940b` · **Governing record:** rodriveracom/org-zeroemployeeorg issue 722.

Every file is reproduced in full from `git show <rev>:<path>`, each with its own sha256. This file begins at the title line above and ends with one trailing newline.

## Scope

The enrollment **service layer only**. **No routes and no read dispatcher.** The enrollment-principal decision (paired device on the Broker API, or browser session on WEB) is still unruled; this service is identical under both. It takes an `EnrollmentPrincipal` as an explicit argument and never derives identity from the request it serves. As your revision-7 review said, that acceptance did not establish this service's correctness; this packet is for that.

## How the elders' requirements map to the code

| Requirement | Where |
|---|---|
| Identity from authenticated context; ownership on **each** step | Every member-facing method starts in `_owned()`: looked up under the principal's own organization, then the account compared. Fields on the stored row authorize nobody |
| No existence disclosure | Another member's enrollment and a nonexistent one raise the identical message |
| Pending connection with a stable identity; key in custody first, bindings not weakened | `begin` mints the real `con_` id, stores the key bound to it, then creates a `PENDING` connection whose `secret_ref` names the key for ever |
| Public certificate offered | `begin`, `resume` |
| Client id accepted; consent through a real callback | `submit_client_id`, `complete`. Fixed host, `READ` only, no PKCE, five parameters |
| One-time expiring state | Digest only at rest; one compare-and-set consume; replay, unknown and expired refused before any exchange |
| Verified business/account binding before activation | `complete` reads `/accounts`; `external_subject` derives from accounts seen; `activate` accepts only a non-empty subset |
| Abandoned or expired enrollment cleans up private material | `revoke` at every stage leaves zero envelopes; `expire` after 24 h, per tenant |
| Revocation wins | `activate` uses `replace_if_status(expected=PENDING)` |
| Unresolved states preserved | Nothing here lifts a suspension or an unknown outcome, or promises isolation |

## Two bugs the author found in this PR, both fixed in it

1. When the exchange **succeeded** but the account probe **failed**, tokens stayed installed while the enrollment returned to awaiting consent; the next attempt collided with the credential row and failed for ever. `discard_unactivated` undoes a grant of a connection that never became active, and refuses any connection that is not `PENDING`.
2. That undo at first matched only a version-1 row, so a probe that had spent its one refresh was not undone (see question 3). Fixed; `test_a_probe_that_spent_its_refresh_still_leaves_a_clean_slate` and `test_an_unresolved_refresh_during_the_probe_spends_the_registration` cover both outcomes.

## Questions I would attack if I were reviewing this

1. **`_destroy` is not atomic.** It revokes the connection record, then tombstones and drains credentials, then reconciles, then marks the enrollment abandoned, in separate transactions. A crash between them leaves a revoked connection whose enrollment row still reads as in progress. Re-running `revoke` completes it, and every member step re-checks the connection, but the row can be transiently inconsistent.
2. **`complete` has a window between consuming the state and recording the result.** A crash there leaves the enrollment in `exchanging`, from which nothing moves it except `revoke` or `expire`. It cannot be replayed (the state is gone), so it fails closed, but the member is stuck for up to 24 h unless they revoke.
3. **`discard_unactivated` deletes a credential-state row**, which everything else treats as permanent. While writing this packet I found a real defect here and fixed it in this PR's second commit: a probe whose token is rejected spends the manager's one refresh, the row reaches version 2, and my undo matched only version 1, so tokens stayed and the next consent collided for ever. It now forgets **any `idle`, unrevoked row of a connection that is still `PENDING`**, draining what an earlier refresh left owed and then the envelope the pointer named. It **refuses** a row whose refresh is `claimed`, `sent` or `unknown`: consent on the same registration does not settle a lost request, so that registration is abandoned (`_RegistrationSpent`) and the member starts a new one. Worth attacking: is "the connection is still PENDING", read just before the delete and not inside its transaction, a sufficient guard? Activation is conditional on `PENDING` too, but the two are not serialized with each other.
4. **The tenantless callback policy.** SELECT-only and keyed on the exact digest, so it reveals only the row the caller already holds the preimage for. Anything I have missed about permissive policies combining with the tenant policy?
5. `EnrollmentPrincipal` is a plain model. It is only as trustworthy as the surface that builds it, which does not exist yet.

## What is NOT established

| Item | Status |
|---|---|
| Reachability | **None.** No route exists; nothing here can be called from outside the process |
| PostgreSQL | **Not run.** This table, both policies and the two-step callback lookup are unexecuted. DEFERRED UNTIL RUNTIME-READY AUTHORIZED VENUE |
| Revolut | **No request made.** Consent URL, exchange and `/accounts` probe follow the published description |
| The credential boundary underneath | Code-review acceptance only; DEK-only orphan and atomic `put` open; complete credential deletion not proven |

`make verify` at this head: 294 passed, 12 skipped (section H, unedited; ends by running the enrollment suite by name). **No credentials and no customer data.**
