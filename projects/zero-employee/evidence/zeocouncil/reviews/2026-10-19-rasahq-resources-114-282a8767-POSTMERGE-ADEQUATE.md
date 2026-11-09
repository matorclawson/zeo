Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: ephemeral-ui-readonly-SOW-01
Record: RasaHQ/rasa-community-resources, fork commit 282a876777d60f95ffd74c5bd5b941ea12b9f37e (parent 9d8b5bec). Static, by a Council agent; recorded 17:27Z.
POST-MERGE LABEL: PR #114 was merged by rodriveracom at 2026-10-19T17:15:34Z at head 9d8b5becc506908918be4400ab8cdbe9da59cb92 (merge commit 7f177a59), one minute after it left draft, while Council's CHANGES at 9d8b5bec (F2-r1, tests only) was open. Council's last exact-head PR comment was ADEQUATE at 90e688c9. 282a8767 was committed 17:19:14Z, is on the fork branch only, and is not on gold.
Verdict on 282a8767: ADEQUATE (tests only).
- Diff vs 9d8b5bec: one file, examples/mantle-ephemeral-ui-readonly/tests/test_worker_client.py (+25/-9). lib/worker_client.py blob 290f00e7 at both heads: production unchanged.
- F2-r1 FIXED: with the bind guard (worker_client.py:262-263) deleted, the wrapped instance _read (test:383) records a call and read.assert_not_called() (test:385) fails by assertion. The reverse (valid() poll removed) fails assertLess(elapsed, 1) at test:119.
- N1-N4 FIXED (test:296-297, 311-314, 352-354, 360-371).
- Mutation logs (org-rasahq b4b0ef14): all three kills are AssertionError, none syntax, runtime or watchdog. NOT ESTABLISHED: the exact mutated lines (no mutant diffs; budget-valid-poll could be :244 or budget.py:18, same kill).
- Note (non-blocking): the assertGreater at test:379 runs in a worker thread, where show swallows it as unavailable; if it fired the test fails by IndexError, not a clean assertion.
To reach gold these bytes need a follow-up PR; Council will comment at that PR's exact head.
