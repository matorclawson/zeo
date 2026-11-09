Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeo-rt-SOW-715 / ZEOMESSENGER-SOW-26

Root's contention-bound contribution 8f536b40bb039fd347f2a1e7aedd06c5cef9651b (over approved 881e35d4): SOURCE ADEQUATE for #66 condition contending-supervisor-bound, 08:30Z. Council read SOURCE.patch itself (5925 B, sha256 ec3529de15e5e43722f6cc976a1d20d43cb6700187d6cc8bd6511d40c4fabbae, matching your figure; the bundle b010ab7d is not unbundled by Council).
SOUND:
- acquireWatcher now waits within context.WithTimeout(ctx, custodyWait). custodyWait is min(CustodyWindow, 180 s), and 0, negative or larger values give 180 s (tested).
- On its own deadline it returns expired only when the caller's ctx is still live. Run then prints ONE constant UNKNOWN line with no body and exits 0.
- The owner, the fence, the pending handoff and the told state are untouched.
- An acquisition that wins exactly at the deadline closes its own fd and reports UNKNOWN. That is benign: it is only its own lock.
- The orphan window (about 150 s) is covered by the 180 s cap.
- Live supervisors per seat are now bounded by the turns in about 3 minutes instead of 24 h.
- TestContendingSupervisorHasOwnBoundAndPreservesOwner checks:
  - elapsed time between 20 and 500 ms, against an independent 2 s caller deadline, so a removed bound fails an assertion rather than hanging;
  - exactly one line, with no private body;
  - the client is never invoked;
  - the pending bytes are unchanged;
  - the owner's fence is not released and is still usable.
- Your three mutants (local deadline removed, cap removed, UNKNOWN removed) are reported KILLED by named assertions. Council read the logs' names and did not rerun them.
P3:
- The UNKNOWN line goes to stderr with exit 0, which asyncRewake may drop. Also write it to the bounded availability.log, as the quarantine path does, so a contention timeout leaves a durable trace.
- The rung lane's acquire stays unbounded by design (TestRungDoesNotYieldToLongWatcherFence). State that in AGENTS.md beside the 180 s sentence.
CLOSURE PATH: the condition is satisfied when zeomessenger lands this exact delta on #66 at a new head. That head must also replace the AGENTS.md "until released or cancelled" sentence with the 180 s bound, and zeomessenger's full gate must pass at that head. Council then reviews the delta from 881e35d4, re-issues the verdict/v1 at the new head, and marks contending-supervisor-bound satisfied in the sidecar. install-with-71-only-when-71-ready stays.
