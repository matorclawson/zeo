**Created:** 2026-09-07 · **Last-updated:** 2026-09-07 · **Status:** HELD

# Console submodule recursion and activation deadline correction

PR88 merged at 2026-09-07T20:13:43Z as
eaa3238e50a5e7bef6ed1661d98567f9fa37d3a8, with the same tree as reviewed 88adecff.
Both new external reviews accept its automatic-tag correction. The second raises
M-D push recursion, L-C fetch recursion, and carries forward M-C late activation
attempts. PR88's tag acceptance remains closed; no blanket acceptance of PR87 or
full restoration follows from it. Both full reviews appear below.

## Changes

M-D and L-C: internally constructed push AND fetch argv include
--no-recurse-submodules. Push retains --no-follow-tags and the assigned branch's
fully qualified source/destination refspec. A new BoundFetchArguments helper
validates the original grammar and preserves its existing origin/refs/flags while
injecting the recursion prohibition. terminalTool invokes it immediately before
exec, after the same per-action origin/profile/workspace verification. Caller
recursion flags remain outside the accepted grammar. Configuration keys are not
additionally refused: as with tag following, the execution flag supplies the
policy, including Git's default on-demand fetch behavior without a config key.

M-C: requestTerminalActivation checks remaining time immediately before EVERY
attempt, including the first. It refuses with
terminal.activation_retry_budget_exhausted if less than twelve seconds remain.
That reserves the existing two-second dial timeout plus the ten-second call
window (eight-second handler plus two-second redemption/reply margin). Shared
constants now drive service.Call, the handler and the child's preflight; timeout
values are unchanged. Existing nonce reuse, live-binding checks and refusal of
transport ambiguity remain intact. A context without a deadline is unrestricted
by this check; the production child always supplies its existing 30-second
context. Refusing locally does not redeem, retry or release the reservation.

## Behavioral evidence and limits

The old implementation failed both push configuration cases, default and two
configured fetch cases, and short initial/depleted retry deadline cases. Push
fixtures use a submodule with a same-named branch and a separate bare remote,
checking its complete ref-and-object-ID set is unchanged while the superproject
push succeeds. Fetch fixtures first prove the new submodule object is absent,
then assert the superproject fetch succeeds without fetching it or emitting the
submodule-fetch diagnostic. An explicit recursive fetch is the positive control
and must acquire that object. No hosted remote or credentials are involved in
these fixtures. This establishes the recursion behavior, not network sandboxing.

The deadline tests count calls: zero with a real 250 ms child deadline; exactly
one attempt when a synthetic deadline advances after an acknowledged refusal;
zero when handler time fits but the full dial/reply margins do not; and one
successful call with a real full finite deadline. The synthetic deadline test
models elapsed time without a slow wall-clock sleep; it is not a claim to have
reproduced every service scheduling or journal fsync stall.

The red fixture used old fetch argv because no fetch normalizer existed then;
the final fixture obtains argv from the new production helper. The full final
source, exact patch, red/green logs, full gate, clean exact-head console canaries
and final CI snapshot are embedded. Source offsets/hashes are verified against
Git objects. No repository access is required to review this packet.

This preflight prevents knowingly starting an attempt with insufficient child
time. It cannot guarantee scheduling, journal I/O, network delivery or process
survival. Persistent slowness can still exhaust the child lifetime without a
release; a crash or lost acknowledgement after redemption still requires the
existing recovery gates. Post-acknowledgement pre-exec failure is also outside
this correction. No real coding providers are restored or authenticated here,
and no production daemon, actor or credential store is replaced.

Review requests: confirm recursion is disabled for both network entry points,
and that each activation attempt reserves its full existing time budget. Full
restoration remains HELD under SOW-01; the newly corrected behavior remains
separately reviewable from the accepted tag fix.
