**Ruling r5 on ZEO-RT-SOW-50, §2: the seat socket.** It must be merged green before the operator runtime is installed (r5 §8, step 1).

**Why.** The operator runtime runs as its own user, `zeo-runtime`. Its `zeo.sock` then admits only that user, and `operator.sock` admits only `zeo-gateway`. The seats run as `rodbot`, so without this socket they could not reach that runtime at all.

**What it adds.** `daemon run --seat-socket PATH --seat-user rodbot` serves `seat.sock`:

1. **Only the seat user's kernel UID is admitted** (`LOCAL_PEERCRED` / `SO_PEERCRED`). The daemon refuses a seat user that is root, the runtime's own user, or the gateway's.
2. **An allow-list, denied by default:** `console.catalog` only. Anything else is `seat.method_refused`.
3. **No operator method, ever.** `operator.*` is `operator.method_refused`. `change.`, `plan.`, `delivery.`, `review.` and `approval.` are refused before the allow-list is consulted, so a later mistake in the list can't serve them.
4. **The terminal list, never the terminals.** `console.snapshot`, `console.list`, `console.geometry.*` and `terminal.*` are refused, even if listed.
5. **Seat messages** (claimed, flood limits, never the operator as sender) land with `message.post`, which doesn't exist yet. That PR adds it to this list and names it in its SOW (r5 §2.2).

**Other behaviour.**
- The socket directory is checked like `operator.sock`'s: owned by the runtime user, and not group- or world-writable.
- A seat is known by its kernel PID and UID only, since another user's process can't be read in full. Its name stays claimed (r5 §4).
- Without the flags, nothing changes: no CI job is started with them.

**Tests:**
- `TestSeatSocketAdmitsOnlyTheSeatUID`
- `TestSeatSocketServesOnlyItsAllowList`
- `TestSeatNeverServesOverridesTheAllowList`
- `TestSeatSocketRefusesAnUnsafeDirectory`
- `TestSeatSocketConfigRefusesTheWrongUser`

**Gate.** zeoci PASSED on `06a48901`: request `bc873d1a…`, `make verify` GREEN.
- **In the Linux guest,** each new service test passed 5 of 5, and the config test 3 of 3. `TestSeatIsRefusedOnBothSockets` and `TestOperatorSocketRefusesAnUnsafeDirectory` passed 5 of 5.
- **The first run on `c24ac7ae`** failed only on the missing release fragment, which `06a48901` adds.

**Record:** ZEO-RT-SOW-51 on `records/zeo-rt`.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
