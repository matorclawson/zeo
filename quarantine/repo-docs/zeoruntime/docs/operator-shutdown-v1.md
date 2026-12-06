# Ending a changed day

**Created:** 2026-09-09 · **Status:** implemented; native graphical qualification pending

Completing a decision can make its original plan stale. The operator can still
choose **Finish my day** directly. Zeo does not require proposing and ratifying
another plan simply to stop requesting the person's attention.

`plan.shutdown` accepts a PROPOSED, RATIFIED or STALE plan only when the supplied
ID, revision and input digest exactly match the currently stored plan. Existing
device enrollment, scope and plan-capability checks remain. A different revision,
digest or plan refuses. Ratification, correction and presentation retain their
stricter freshness checks.

Closure changes the shift to CLOSED. It does not ratify work, resolve a decision,
create effect authority, expand scope or stop actors. Later evidence does not
reopen that closed shift. The native closed state says only that the shift is
closed and unfinished decisions remain held; it promises no unverified next-contact
time. History stays available through the existing navigation.

The regression failed against the original RATIFIED-only implementation and passes
for both proposed and changed plans. It checks exact-reference rejection, unchanged
work resolution/revision, the single closure event and preservation of CLOSED after
new evidence arrives. The governing implementation ruling is private-org SOW 38.
