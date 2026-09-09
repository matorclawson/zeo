# External review 2

Source: https://github.com/rodriveracom/org-zeroemployeeorg/issues/602#issuecomment-5577525637
Created: 2026-09-08T01:07:41Z

All 112 files hash-verify. Now the patch and the store internals.PR 92 review is above and saved to the project as `claude/ZEO-issue-602-pr92-review-2026-09-07.md`. All 112 embedded files hash-verify and the packet SHA matches.

On the three foci: no blocker.

Atomicity holds because `CancelPending` takes the same `launch.lock` flock that `Redeem` and `Advance` take, reads the current event from disk under it, and appends through the same path; `Redeem` requires CHILD_STARTED and cancel requires `canCancel`, so whichever commits first makes the other refuse. The 32-trial race test uses two separate `Store` instances, which means separate open-file descriptions and real flock contention rather than the in-process mutex. The O_EXCL append is an independent second guard against a lockless double writer. The coordinator clears its cached nonce/proof only on a nil result, so a losing cancel leaves the winner's proof intact.

Fences are permanent by construction: a nonce hash ever seen is refused in `Begin` regardless of state, an old ID can only return its own CANCELLED event, `Advance` refuses `next == Cancelled` so `CancelPending` is the only writer, `allowed(Cancelled, *)` is false everywhere, and replay refuses a CANCELLED event whose predecessor was not cancellable. The test walks all four eligible states past expiry and checks each fence, plus the unexpired-nonce case.

Preservation is enforced through `canCancel` requiring empty `Verification` and `Provider`; since only `Redeem` sets `Verification`, a RECOVERY_REQUIRED reached after activation is not cancellable while one reached from pre-creation drift is. Nothing is signalled or deleted; a still-alive cancelled child fails the state checks and exits, and a lingering tmux session correctly blocks the next launch into a cancellable RECOVERY_REQUIRED. Both canaries at `94ee8896` show the CLI cancel twice, one event, fresh launch reusing the reservation, and refusal against the active provider.

Two notes for the next unit rather than this one. `cancel-pending` sits behind the same-UID boundary like every `terminal.*` method, so a provider process inside a seat can revoke any pending launch, including another seat's; that is the documented cooperative model and bounded to pending, but it is the first revoking operation reachable from inside a seat. And the ACTIVATED-without-child wedge from my M-C is correctly refused here, so it keeps its reservation until the post-activation stop/recovery unit lands. The journal-compatibility caveat is real: older readers fail closed on CANCELLED.

One governance line for the record: this is a technical finding, not the separate GitHub approval the branch rule requires — that decision stays with the operator.

[issue-602-pr92-review-2026-09-07.md](https://github.com/user-attachments/files/31932121/issue-602-pr92-review-2026-09-07.md)
