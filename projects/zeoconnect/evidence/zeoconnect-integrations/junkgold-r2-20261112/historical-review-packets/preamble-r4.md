# ZEOconnect PR 8-11 review packet, revision 4

**Bound to:** `rodriveracom/zeoconnect` PR 11 head `{HEAD}`
**Last independently reviewed head:** `855805ae9d2064a388c2accaecf6fbd2e1f70e17` (follow-up review, verdict REQUEST CHANGES: R1b, R2b; R3 closed). **Section F is the delta from that head.**
**Cumulative base:** `05550cd6350dd7eac2f3c8c37a004d3d336bd64c` · **Pinned zeocore:** `355810c8a8b32c056ab6976115bb8869a316940b`
**Governing record:** rodriveracom/org-zeroemployeeorg issue 722.

Every file is reproduced in full from `git show <rev>:<path>`, each with its own sha256. Note for the reviewer: revision 3 (head `41173fcf`) was published between your two reviews and changed **comments and changelog only** (withdrawing an overclaim about recovery by lineage replacement). Section F therefore contains that wording commit plus the R1b/R2b corrections.

## Response to the follow-up findings (both accepted; both reproduced by the author before any change)

### R1b High: a cleanup worker can delete a candidate still eligible for promotion

Your diagnosis is exactly right: I recorded a live candidate as ordinary cleanup work, and promotion checked the credential row but not whether deletion had claimed the candidate.

**Correction, following your required fix literally.**
- A candidate row now carries `reason = 'candidate'` **and the `claim_id` of the refresh attempt that may promote it**. A candidate is not garbage and `_drain` never deletes a row while it has that reason.
- **Promotion and cleanup contend for the same row, each inside its own transaction:**
  - `promote` first runs `DELETE ... WHERE secret_ref = :c AND reason = 'candidate' AND claim_id = :attempt`. If that matches nothing, it returns `False` **without moving the pointer**.
  - cleanup runs `UPDATE ... SET reason = 'abandoned' WHERE secret_ref = :c AND reason = 'candidate'`.
  - Whichever commits first leaves the other matching zero rows. **A cleanup claim prevents later promotion; a successful promotion prevents cleanup.** No unlocked pointer read decides anything.
- If the pointer move is then refused (revoked, superseded, declared unknown), the transaction is **rolled back**, so the candidate row is restored and stays durably findable.
- Cleanup only *attempts* the bar once the attempt can provably never promote: the credential row has left `sent` under that claim id, or is revoked or suspended. Each is permanent (claim ids are never reused), so the eligibility read cannot go stale in the unsafe direction, **and the row transition still decides** if it somehow did.
- `_owe` no longer rewrites an existing row, so re-owing cannot resurrect an abandoned candidate; it uses a savepoint so competing inserts are absorbed.

**Both orderings are tested** at the eligibility/promotion boundary: your counterexample (promotion wins, envelope stays usable) and the opposite (`test_cleanup_wins_only_after_the_candidate_is_barred_from_promotion`: the drainer leaves a live candidate alone, the owner is declared lost, the drainer bars and deletes, the owner's late `promote` returns `False`, and the pointer never moves onto the deleted envelope). `test_promotion_and_cleanup_contend_for_one_row_and_exactly_one_wins` exercises the row contention directly in both orders, including a foreign claim id and a never-owed handle. `test_failed_pointer_move_keeps_the_candidate_durably_recorded` covers the rollback.

### R2b Medium: a successful read skips acceptance recording

Correct: the pre-call `rejected_versions` snapshot was used as a gate. **The guard is removed**; `note_accepted` is called for every accepted result and the repository predicate applies the ordering rule (an acceptance of version *v* clears evidence only if no newer version has been rejected). This costs one conditional UPDATE per successful read.

You also asked for threshold evaluation racing acceptance before suspension commits. `suspend` now takes `min_rejections`, and for `tokens_rejected` the threshold is **part of the UPDATE predicate**, so an acceptance landing between the count and the write cancels the suspension. `_suspend` then acts on the durable state that won and returns `UNAVAILABLE` rather than reporting a suspension that did not happen (`test_acceptance_landing_before_suspension_commits_cancels_it`).

### Migration backfill
The cleanup migration now **inserts every outstanding `superseded_secret_ref` into `credential_cleanup` before dropping the column** (`on conflict do nothing`), and grants the broker `update (reason)` only, for the candidate-to-abandoned transition. No populated state exists anywhere; this migration has not yet merged, so I amended it in place rather than stacking another.

## Your counterexamples

Both follow-up tests are transplanted into `tests/test_revolut_credentials.py` as you allowed, with type annotations only; scheduling and assertions are yours. Section H ends by running all **five** of your counterexamples (R1, R2, R3, R1b, R2b) by name: all pass.

## What is still NOT established

| Item | Status |
|---|---|
| `put()` → obligation crash window | **Still open**, as you noted. Not newly addressed. I agree it needs a bounded custody-interface change (a durable reservation with lifecycle states so a drainer cannot acknowledge it before the envelope exists, or reliable enumeration by connection). That is shared platform code; **awaiting a ruling** before I touch it. **Complete credential deletion is NOT proven and I do not claim it.** |
| Real PostgreSQL / Supabase qualification | **Not done.** The opt-in module now has **ten** tests and, as you required, covers cleanup and promotion, not only claims: promotion racing cleanup of one candidate, competing obligation inserts and acknowledgements, acceptance racing a threshold suspension, plus the earlier claim, unknown, revocation and R3 cases. **None has ever been executed.** Venue approval is pending with the operator. Migration, role and RLS behaviour likewise unrun. |
| `revoke_connection` (pre-existing helper) is read-then-replace | Unchanged; harmless direction. |
| Any request to Revolut; provider-side lineage isolation | **Never made; unverified.** |
| Credential admission, deployment | Not requested. |

The permanently blocked `unknown` policy is unchanged.

`make verify` at this head: 234 passed, 10 skipped, above the 90% floor (section H, unedited). **No credentials and no customer data.**
