**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** FINDING — root-reviewed fixture capacity correction; isolated validation pending

# Native timeout fixture scheduling correction v2

This supplements v1 and commit `a891bd8abd62ef449e8516766188db144b04de06`. Principal identified a further scheduling edge in the new caller-level fixture: it queues an initial zero exit before invoking `waitBounded`, then the fake may enqueue TERM and Kill notifications while the Wait goroutine has not yet run. The two-slot queue could therefore block the third send inside fake Kill, outside the production wait timer.

The caller fixture now has three slots, one for each possible notification. The lower-level timeout cases start with an empty queue and retain their two slots for TERM and Kill. The production function calls each signal at most once. This bounded queue is a fixture notification model, not a claim that a real process has multiple exits; it ensures synthetic signal methods never wait for scheduling of fake Wait in the exercised cases.

No production code or result assertions change. The cancelled zero exit must still produce `UNKNOWN`, `timeout_or_cancelled` and no exit code. TERM/Kill count bounds and the forced delayed-observation case remain in force. The existing normal-exit tests are untouched.

No host test/build execution occurred. Formatting and diff checks are source checks only. Principal's isolated race/count-100 target remains `TestBoundedWait|TestExpiredDeadline|TestCandidateCancelledZeroExit`, followed by the package and integrated gate.
