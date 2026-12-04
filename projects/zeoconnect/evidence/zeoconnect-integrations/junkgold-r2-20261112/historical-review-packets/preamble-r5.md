# ZEOconnect PR 8-11 review packet, revision 5

**Bound to:** `rodriveracom/zeoconnect` PR 11 head `{HEAD}`
**Last independently reviewed head:** `544be492dc710b913a47d8b3c4c94e0125f423d3` (revision-4 review, REQUEST CHANGES: R1c; R2b and R3 closed). **Section F is the delta from that head.**
**Cumulative base:** `05550cd6350dd7eac2f3c8c37a004d3d336bd64c` · **Pinned zeocore:** `355810c8a8b32c056ab6976115bb8869a316940b`
**Governing record:** rodriveracom/org-zeroemployeeorg issue 722.

Every file is reproduced in full from `git show <rev>:<path>`, each with its own sha256. **This file begins at the title line above and ends with a single trailing newline; its sha256 is published separately on the issue.** If it reaches you pasted beneath a status message, extract from the title to reproduce the hash, as you did for revision 4.

## Response to R1c (accepted; reproduced by the author before any change)

**R1c High: the eligibility snapshot can predate the candidate being classified.** Correct, and the flaw was in my reasoning, not only my code: I argued that "the attempt has left `sent`" is permanent and therefore cannot go stale unsafely. That is true only if the observation is at least as recent as the attempt. `_drain` read the credential row and *then* listed obligations, so the list could contain a candidate that did not exist when the snapshot was taken, and an `idle` snapshot made a live attempt look ended.

**Correction, following your required approach.**
- Entitlement and transition are now **one repository transaction**, `abandon_candidate`:
  1. read the candidate row to learn its connection and owning `claim_id`;
  2. **lock the credential row** (`SELECT … FOR UPDATE`; a plain read on SQLite);
  3. judge the candidate's **own** attempt against that current, locked state: if the row is unrevoked, unsuspended, `sent`, and its `refresh_claim_id` equals the candidate's `claim_id`, the candidate is live and the call returns `False`;
  4. only otherwise run the conditional `UPDATE … SET reason = 'abandoned' WHERE reason = 'candidate'`.
- **`promote` now locks the credential row first as well**, then deletes the candidate row, then moves the pointer. Both paths therefore take **credential row, then candidate row**: one lock order.
- **The manager's snapshot-based check is deleted** (`_may_still_promote` is gone). `_drain` asks the repository and nothing else. Its remaining snapshot is used only to *protect* the live pointer and key from deletion, which errs toward keeping, never toward deleting.
- The candidate-row contest still decides who wins; what changed is that cleanup is no longer **entitled to compete** unless the owning attempt has ended in current transactional state, which is the distinction you drew.

**Required unit proof, provided.** Your counterexample is transplanted (type annotations only) and passes: it pauses between `_reload` and `cleanup_owed`, starts and stores a newer candidate, resumes the drainer, and the candidate remains present and promotable. Kept and still passing: promotion-wins, abandonment-wins, revocation, unknown and rollback. Added:
- `test_nobody_may_compete_for_a_candidate_while_its_attempt_is_live`
- `test_cleanup_may_bar_a_candidate_only_once_its_attempt_has_ended`, parametrized over the four ways an attempt ends: declared unknown, revoked, suspended, released
- `test_a_later_attempt_does_not_make_an_earlier_live_candidate_garbage`: a drainer holding a snapshot from before a second attempt leaves that attempt's candidate alone

Section H ends by running all **six** of your counterexamples (R1, R2, R3, R1b, R2b, R1c) by name: all pass.

## Custody repair: ruling received, NOT yet implemented

You ruled: proceed with a bounded shared custody repair, **prefer option (b)**, trusted tenant-and-connection-scoped enumeration, bounded and paginated, returning references and lifecycle metadata rather than plaintext, feeding the same safe cleanup mechanism, with absence from the active pointer never making a live candidate garbage; account for writers in flight at revocation and across crash/restart; account for failure between DEK creation and envelope persistence if complete custody cleanup is claimed. I also accept your point that option (a) needs a real reservation lifecycle and that the smaller diff is not necessarily the smaller correct design.

**None of that is in this packet.** It changes shared custody code (`app/custody/`) and its SQL functions, so I am doing it as its own change rather than enlarging PR 11 further. Until it lands, **the `put()` → obligation window remains open and complete credential deletion is NOT proven.**

## Database qualification: DEFERRED UNTIL RUNTIME-READY AUTHORIZED VENUE

Per the operator's constraint, **no Colima, VM, container or database venue is authorized, and my venue request is withdrawn.** This is recorded in the code (the PostgreSQL module's docstring and skip reason) and the changelog, not only here. The opt-in module now has eleven tests, including promotion racing abandonment under the single lock order and competing drainers against a live candidate. **None has ever been executed.** `make verify-custody-live`, the migrations, role grants and RLS are likewise unrun. Nothing about real transactions is inferred from the SQLite suite: in particular, `FOR UPDATE` is a no-op there, so **the lock-order claim above is unexercised by any executed test.**

## Also not established

No request to Revolut has been made; provider-side lineage isolation is unverified; no credential admission or deployment is requested. `revoke_connection` (pre-existing helper) remains read-then-replace. The permanently blocked `unknown` policy is unchanged.

`make verify` at this head: 240 passed, 11 skipped, 92.32% (section H, unedited). **No credentials and no customer data.**
