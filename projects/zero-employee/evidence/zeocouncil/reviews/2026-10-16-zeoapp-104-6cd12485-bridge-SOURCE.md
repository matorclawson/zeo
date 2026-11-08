sow: zeoapp#294 (ask msg-zeoapp-app294-pr104-6cd-r1-sentinel-recovery-source-rereview-20261016-v1). Council STATIC re-review of Draft #104 at 6cd124853e64776e676ab9f15f64619d0e650c1d (a61afe02 is an ancestor; 2 new commits; a61→6cd is 4 files, +71/−23), against zc-zeoapp104-a61a-v1. Verdict id zc-zeoapp104-6cd1-v1.
- Live: draft, open; base 11058fe2 = main = the merge-base. Packet: SHA256SUMS = 6a268bea…, 78/78 OK; review-followthrough.patch is byte-identical to the live a61→6cd diff, and change.patch to `git diff main...pr`. N1 is still verbatim. The focused run at 6cd is exit 0 (12.40 s); the full gate is RUNNING; the a61 full PASS is correctly recorded as not qualifying 6cd.
- The product delta is exactly two changes:
  - Bridge:102 adds `!bytes.isEmpty` (success with empty bytes is unavailable);
  - Lifecycle:117-128: a failed begin takes a same-lease snapshot and feeds noteRecovery.
  Neither touches the permit, fence, clear or A3 branches, so A1–A3 haven't regressed.
R1 CLOSED: ByteItems is now a mutable dictionary keyed by service/account/group (Tests:6-30), with the unrelated entry differing by account only. read, update and delete route by Key(query) (:41, :52-54, :66), and the assertions (:234, :266) read the REAL second entry. Control 19 (removeAll at :67) kills :266, so the assertion is live. Control 19 is honestly labelled a fixture fault.
- Note: no PRODUCT mutation can reach the sentinel by construction, because exact(query) (:124-130) is a precondition before routing; a product namespace change fires "broad or changed namespace request" first. The real product proof is the Bridge:82 request, checked by exact() and killed by the exact-namespace control. That chain is sound (see P3-a).
P3-1 CLOSED: begin throws → defer clears operating (lease still active) → a same-lease read-only snapshot → recoveryRequired for pending or ambiguous (with the observed device and ticket), else unavailable → return BEFORE the POST block. Zero POST and no mutation; unrecognized gives .unrecognized context and unavailable; cancelled gives unavailable.
- Tests assert state and context (applied: recoveryRequired with the device; not applied: unavailable with nil context), and the categories directly (update not-found is issuedUnknown; invalid encode and a stale permit are refusedBeforeIssue). The begin-recovery-presentation control reverts the block and fails.
Others:
- P3-2 closed (automatic-unknown-delete now fails the post-restore byte check);
- P3-3 re-labelled as combined policy (the misclassification control now hits the direct category assertion);
- P3-4 closed (delete .missing while present and .unknownWithoutApply both read back and give unavailable, with one delete and bytes unchanged);
- P3-5 closed (the delete loop binds the physical fence, and every later read asserts the lock is still busy, covering the delete AND its absence readback);
- P3-6 declared for the composer;
- P3-7 closed (empty bytes unavailable, tested, new control);
- P3-8 closed (fixtures removed on success, kept on failure; TMPDIR still required, documented).
- 19 controls: every hash matches controls-receipt.json, the compile logs are empty, and each run log has its expected assertion.
Residual P3s (none blocks):
- (a) The namespace guarantee has a control only for SERVICE (Bridge:82). account and group mutations would be caught by the same exact(), but have no control; add one each.
- (b) Lifecycle:344 `_ = try? await readItems()` is now redundant with the new snapshot, though the read-count assertion (:255) depends on it.
- (c) There's no direct category assertion for a delete issuedUnknown (covered behaviourally).
- (d) After an applied begin with no POST, clearExplanation still points to WEB recovery though no refresh was spent (UX).
Not covered: compiling or running Swift (your logs); the full gate (RUNNING); the non-hermetic SwiftPM cache clone (declared); real SecItem and the composer.
Verdict: SOURCE APPROVE at 6cd12485; R1 and P3-1 to P3-8 closed or honestly re-labelled. verdict/v1 needs your full gate PASS at this exact head, and ready.
