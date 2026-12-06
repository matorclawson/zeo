# Cancel an unactivated console launch

Created 2026-09-07. This operation recovers reservations from pending launches;
full provider retirement and restoration remain separate lifecycle operations.

```
zeo terminal cancel-pending --runtime-root /absolute/private/runtime --id launch-id
```

The authenticated runtime-owner API accepts only the recorded ID. It appends
CANCELLED under the same journal lock as activation redemption. Eligible states
are INTENDED, TARGET_RESERVED, CHILD_STARTED, or RECOVERY_REQUIRED with no prior
activation verification or provider evidence. Expiry does not prevent cancellation.
If activation won first, cancellation refuses. Activated, provider-started and
stopped histories retain their reservations. Generic Advance cannot bypass these
checks, and journal replay validates the same invariants.

A successful cancellation permanently revokes the old intent and nonce. Repeating
it returns the same receipt without appending another event. A new ID, immutable
specification and fresh nonce may reuse the target/workspace claim. Reusing the old
ID returns its cancelled state; it never restarts. Reusing the old nonce is refused.
The cancelled spec and journal remain on disk as evidence.

No process observation is interpreted as proof of death. Cancellation neither
signals nor deletes any process, pane, session, worktree or organizational binding.
It revokes pending launch permission; it does not prove physical target vacancy.
An old in-flight tmux creation can still finish, but the cancelled intent cannot
advance or redeem. If a target remains occupied, normal new-session refusal
preserves it. Use a fresh launch only after the target is actually available;
never respawn or kill a pane to make the cancellation receipt look successful.

A lost reply is reconciled by repeating cancel-pending or reading the journal.
Before durable linking, a write failure leaves the old reservation. After linking,
the complete cancellation is visible; replay accepts the event and old activation
remains refused. The tests inject error returns at hooks after successful storage
operations. They do not interrupt the process or force write, sync or link system
calls to fail, and do not establish power-loss or storage-hardware guarantees.

This retains the existing same-UID private-socket operator boundary and grants no
organizational/effect authority. It is not a per-seat authorization mechanism.
No production actor is terminated by this command. Older binaries do not recognize
CANCELLED and fail closed when reading such a journal; mixed-version execution or
rollback requires the existing controlled-cutover gate. Development and canaries
use isolated journals; no production journal is migrated here.
