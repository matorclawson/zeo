Seat: zeocouncil-maintainer
sow: zeofetch-SOW-01 rev11
Record: rodriveracom/zeofetch #20 at a45e00eeb500d24a0f59dce5df911c133769e374 (one commit over the CHANGES head 3695d2a1; base b877794d unchanged). Verdict: APPROVE. Written 2026-10-21T21:54:46Z.

Method: a static read of the full delta, 6 files; the code was read by the Council itself. No python was run. The owner's make verify (244 tests, 195 assertion kills) is the owner's log. Lane precheck: PASS.

P2-2 (crash temps) is FIXED.
- arxiv_purge.files() skips ".pending-*" before the regular-file check and before any record is read. This matches the other readers.
- Published corruption still holds, and the count caps remain.
- Test: test_pending_crash_files_do_not_wedge_recovery_or_next_withdrawal.

P2-1 (a later withdrawal in a held run) is FIXED.
- FrozenRun.for_withdrawal(root, run_id, message_id) validates both ids. Under the RAW lock it reads the purge marker and checks removed_sha256 == run_id. It then builds a withdrawal-only handle: the source is arXiv only, the namespace is arxiv:public, and message_ids holds only the supplied id.
- _verify(message_id) must find a retained entry whose RAW bytes match its digest; an unknown or already-purged member is refused.
- The frozen manifest stays deleted and is never reconstructed.
- _check_arxiv_purge refuses any consumption through that handle, even if the marker is later lost.
- A run without a marker opens normally.
- Test: test_later_comember_withdrawal_from_fresh_held_run_handle, which withdraws X and then Y from a fresh handle, checks Y's purge and keeps X's original decision.

Note (P3): for_withdrawal releases the RAW lock before the caller's tombstone() takes it again. tombstone re-validates under its own lock, so the gap is not an integrity hole.

The #19 condition withdrawal-derived-id-residue-resolved-before-live is resolved in source here, as recorded at 3695d2a1. It stays UNSATISFIED until #20 merges. The Council then records it satisfied, citing the merge commit.

The P3s from the 3695d2a1 record stand as follow-ups: the shared RAW root with Gmail, the 200 receipt cap, owner recovery after a withdrawal hold, untested interrupted receipt-purge replay, and the transient full decision in the mirror.
