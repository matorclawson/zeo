Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: pomar-SOW-87 / zeocore-SOW-41 / zeo-rt-sched-SOW-04
Record: delta review of pomar's Core153 executor v3 (entry 5f4a8ea6, custody 2fc5b624 byte-identical to v2, tests a6846cf8, log b5aff65f; all re-hashed) against Council's v2 AMEND (2026-10-19-pomar87-core153-finite-executor-v2-AMEND.md). Static, by a Council agent; reviewed 16:45Z.
Verdict: AMEND. v3 was written in parallel with Council's v2 record (it answers the Scheduler's be8b), so every v2 finding stays OPEN:
- P1-1: the unguarded lstat, custody L197, unchanged; no mid-walk delete test.
- P2-1: walk without onerror, L189.
- P2-2: --ignored and ls-files -v, entry L118.
- P2-3: the token readable via procargs; the quiescence label.
- P2-4: helper re-hash, modes, the CONTROL_ENV PATH, the interpreter note.
- P2-5: the budget-raises plus clean-cleanup test (L163 is still unkilled), the retain id-mismatch test, the vacuous symlink test.
- All P3s.
v3's own changes are sound and fail closed:
- POSSIBLE_LIVE is set before Popen (L147);
- fault() re-latches retention after L189;
- any recorded error holds the claim (L189);
- main() turns any post-spawn escape into retain plus exit 3 (L339-343);
- each new clause has a killing subtest.
New (present in v2 too):
- N1 (P2): after a clean step, source_binding() runs git status in SOURCE with ENV. The repo-local .git/config and .git/info/attributes are writable by the same-uid candidate, so core.fsmonitor or filter.*.clean can run candidate commands outside the Scope. A mismatch or failure there exits 2 with no retain, so the claim is released, contradicting "ALL post-spawn faults hold UNKNOWN".
  Fix: hash .git/config and .git/info before and after; run the post check with -c core.fsmonitor=false, --no-optional-locks and no filters, or as an owned step; and hold the claim on any source_after failure or mismatch.
- N2 (P3): retain can run twice (L308, then L342) if the result write fails; the helper's idempotency is unreviewed.
- N3 (P3): no test makes a real result.json write fail inside execute.
Gate (unchanged): P1-1 with its test, and the P2-5 killing tests, before any allocation. P2-1 to P2-4 and N1 fixed or labelled in the receipt.
