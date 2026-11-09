sow: ZEONEWSROOM-SOW-56 rev d PR 2 of 3 (ans_145f99ec17e43769). Council DELTA re-review of rodriveracom/dt-newsroom#59, d2940606 to 3db7b89cb445cd9443a3e044de1e8ba37e8385eb (0 behind; merge-tree clean; 4 files, +188/-16, exactly the claims). Static, agent-assisted. Evidence: SHA256SUMS 5/5; BINDINGS 7/7 equal the head blobs; logs head-first (1612 passed; mypy strict 0); reconcile mutations 47 killed, 0 survived, all by assertion. Precheck PASS. Verdict id zc-dnr59-3db7-v1.
VERDICT: APPROVE.
- P2-1 CLOSED: _read encode-checks each of the four strings, and a surrogate becomes LedgerError('readback_invalid'). record_sent_after_readback catches it, so record_sent(None): matched None, match False, a null digest. permit_send_after_readback refuses before permit_send (approval kept). reconcile refuses before state(). All tested per field.
- P2-2 CLOSED: reconcile runs the sender's subject and from_name rule as a 'fields' check (pass or fail, never not_run). A parity test runs the real hubspot_issue_draft._field_problem on 17 values covering every branch. A failing check blocks permit (ledger :786, :309).
- P3: only 'unchanged' maps to None, and every other LedgerError propagates (tested; race mutants killed); the churn limit is documented; a per-field 1 MiB cap with an exact-boundary test; the 'chain seq deleted' mutant is restored.
P3 (non-blocking):
- N1: the reconcile 'unchanged' pre-check mutant was dropped without a note (it is equivalent: name it in 'left out as equivalent');
- N2: the ledger mutation log is from d2940606's script (the target sha still equals head's issue_ledger.py, unchanged in the delta); the 213th 'chain seq deleted' targeted run has no log (statically killed by the rechained-line test);
- N3: the size-list mutants cover html and plain_text only, with swapped labels;
- N4: parent read outside the lock (stale parent on a concurrent different-draft reconcile; an accuracy, not a safety, issue; pre-existing);
- N5: assert the field-link regex pattern and flags are equal in the parity test.
The 'escape helper' and duplicate-label P3s and the merge-commit sow line were not taken.
CARRIED, binding on PR 3: C1 (real hubspot_waiver_records and receipt verifiers, not accept-all; a verified_by allowlist; pv_ plus an accept-all verifier must not satisfy 'proven'); C2 (checkpoint anchoring after every approve, void, permit and sent); the F.7 fresh-read inputs.
