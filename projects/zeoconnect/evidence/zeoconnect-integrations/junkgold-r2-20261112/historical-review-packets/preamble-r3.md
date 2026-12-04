# ZEOconnect PR 8-11 review packet, revision 3

**Bound to:** `rodriveracom/zeoconnect` PR 11 head `{HEAD}`
**Independently reviewed head:** `1686d0e562165fdd7a629030e78194c044d88cc6` (verdict REQUEST CHANGES, findings R1-R3). Section F is the delta from that head.
**Cumulative base:** `05550cd6350dd7eac2f3c8c37a004d3d336bd64c` · **Pinned zeocore:** `355810c8a8b32c056ab6976115bb8869a316940b`
**Governing record:** rodriveracom/org-zeroemployeeorg issue 722.

Every file is reproduced in full from `git show <rev>:<path>`, each with its own sha256. This revision supersedes revision 2 (head `855805ae`): the only change since is one comments-and-changelog commit, described under "Wording corrected" below. **No behaviour changed between revision 2 and this one.**

## Response to findings R1-R3 (all accepted; all reproduced by the author before any change)

| Finding | Correction |
|---|---|
| **R1** High: repeated cleanup failures lose the outstanding reference | The single `superseded_secret_ref` column is **removed**. Envelopes awaiting deletion are rows in a new `credential_cleanup` table: one per envelope, acknowledged only after custody confirms deletion, never overwritten. `promote` owes the superseded envelope **in the same transaction** as the pointer move and un-owes the new active one. Candidates are owed from just after `put()` until promoted. `revoke` owes the active token and the key **before deleting anything**, then drains, so a revocation during a custody outage loses nothing and a later revoke finishes it. `_drain` never deletes the live pointer or key of an unrevoked connection. |
| **R2** Medium: the counter counts callers, not versions | Evidence is bound to the token version the provider actually saw. `_call` returns `(result, state_used)` because it can move to a newer version internally. `note_rejected` counts a version **at most once**, only if newer than the last counted one. `note_accepted` clears the evidence **only if no newer version has since been rejected**. New column `last_rejected_version`. |
| **R3** Medium: suspension overwrites a completed revocation | `ConnectionRepository.replace_if_status(record, expected=...)` puts the status check **inside the UPDATE**. `_suspend` uses it, the credential-row `suspend` refuses a tombstoned row, and `_suspend` returns the durable state that won (`REVOKED`), leaving `revoked_at` intact. |

**Your three counterexamples are in the suite and pass**; section H ends by running them by name. They live inside `tests/test_revolut_credentials.py` under an attributed section, because `tests/` is not a package and this repository's gate type-checks tests, so a second module cannot import the harness. **One line differs from your text, deliberately:** R1's intermediate assertion read `superseded_secret_ref`. That overwritable column *was* the defect and no longer exists, so the line reads the obligations table. Your final assertion is unchanged and strengthened to require zero envelopes and zero outstanding obligations. Your original file run verbatim at this head raises `KeyError` on that line for this reason, not because the invariant fails.

## Wording corrected (the only change since revision 2)

An elder disposition I had failed to read (posted 2026-09-21T01:27Z; my comment query started three minutes later) qualified the recovery story. I had written that revoking and enrolling a new connection gives a certificate and client id that "share nothing with the lost request", and in the PR text that this "introduces no provider-side assumption". **Both overclaim and are withdrawn.** The module docstring and changelog now say:

- Nothing in the credential module lifts `unknown` or a suspension.
- Revoke-and-re-enroll is a **proposed** recovery procedure **requiring qualification**, not a provider guarantee.
- Revoking here is **local**: it destroys this service's credentials and refuses further use. It does not remove the old registration at Revolut; only the member deleting that certificate does.
- A distinct local binding does not by itself prove that a late refresh of the old registration cannot affect the replacement.
- Reads served while `unknown` use only the existing grant and current token: no implicit refresh, revocation and suspension honoured, safe failure on rejection. They do not establish synchronization with the provider.

## What is still NOT established

| Item | Status |
|---|---|
| Orphan-candidate window | **Narrowed, not closed.** Custody mints the envelope handle *inside* `put()`, so nothing can be recorded before the envelope exists. A process dying between `put()` returning and the obligation row committing leaves one unreferenced ciphertext envelope. Closing it needs a custody change (caller-supplied handle, or lookup by connection): shared platform code, not changed without a ruling. |
| `revoke_connection` (pre-existing platform helper) is itself read-then-replace | Unchanged. It can overwrite a suspension that landed first, the harmless direction. |
| PostgreSQL competing-worker tests (seven, including the R3 interleaving) | **Written, never executed.** Venue awaiting the operator's approval. |
| Migrations applied to a real database; role grants and RLS | **Not done.** |
| Any request to Revolut | **Never made.** |
| Provider-side isolation between an old and a newly registered API client | **Unverified.** |

`make verify` at this head: 228 passed, 7 skipped, above the 90% coverage floor (section H, unedited). **No credentials and no customer data**: only synthetic test canaries and an in-memory test RSA key.
