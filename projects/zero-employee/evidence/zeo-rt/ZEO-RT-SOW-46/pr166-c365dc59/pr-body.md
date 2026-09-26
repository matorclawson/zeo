The operator connection: ruling r3 on ZEO-RT-SOW-44, §1–§2, the first build in r3's order (ZEO-RT-SOW-46).

**The hole it closes.** `operator.request` was trusted on a device ID alone. Every seat runs as the runtime's own user and can reach `zeo.sock`, so once a device was enrolled, any seat could have acted as the operator. No device is enrolled and no gateway key is authorized, so it was latent. It must be closed before either happens.

**What changes.**
- **The operator socket.**
  - Operator methods are served only on their own socket, when the daemon runs with `--operator-socket PATH --gateway-user zeo-gateway`. Without those flags, no operator method is served.
  - The boundary: the socket admits only a peer whose **kernel-recorded UID** (`LOCAL_PEERCRED`) is the gateway user's.
  - The second check: the peer's command name must be `zeo`, with an `sshd` ancestor.
  - It serves only `operator.request`.
- **`zeo.sock` refuses every `operator.*` method,** whoever sends it. The host's read-only track-change is now `host.track-change`; its CLI is the same.
- **The daemon refuses a gateway user that is root or its own user,** and a socket directory not owned by it or writable by group or others. It never creates that directory: the operator's step 2 does.
- **`zeo gateway serve` takes `--operator-socket`** in place of `--runtime-root`.
- **`zeo operator request` is removed.**
- **Docs** are updated: `operator-gateway-v1.md` and `operator-review-reconciliation-719.md`.

**One deviation from r3, explained in SOW-46.** r3 keeps the gateway's executable path as the second check. A non-root process on macOS cannot read another user's executable path, so that check would refuse every real gateway. The kernel does give any user a process's command name and parent, so those stand in. The UID stays the exact boundary.

**Tests.**
- **`TestSeatIsRefusedOnBothSockets`:**
  - `zeo.sock` refuses `operator.*`;
  - the operator socket refuses a seat's `operator.request`, `hello` and `message.post`;
  - the right UID alone is refused without the right command, and so is the right process without its `sshd` ancestor;
  - nothing refused reaches a handler;
  - the gateway is admitted, only for `operator.request`.
- **`TestOperatorSocketRefusesAnUnsafeDirectory`.**
- **Existing operator and gateway tests** now run through the operator socket.
- **Baseline:** the full `internal/service` package fails the same nine host-environment tests as main `3a65a565`, identical by name.

**Also:** it removes `zeo`, a 35 MB local build that ZEO-RT committed by mistake in `c57758b1` (#163), and ignores `/zeo`. The blob remains in history.

**Gate on zeoci:** PASSED, request `0fbcb7e5…`, log `60883aeb…`, `make verify` GREEN. The new tests passed 5 of 5 in the Linux guest, and the gateway subprocess test 3 of 3. Retired and published.

**After merge:** the operator's steps 2–4 (SOW-45): install the gateway root-owned, then the key, then the §7 readbacks. The release fragment is `breaking`.

Merging is the operator's act (auto-merge).

🤖 Generated with [Claude Code](https://claude.com/claude-code)
