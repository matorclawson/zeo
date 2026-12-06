**Created:** 2026-09-11 · **Last-updated:** 2026-09-11 · **Status:** FINDING

# Go-only runtime cutover source review — revision 1

Reviewed source: `github.com/zeroemployeeorg/zero-employee` at commit
`251f7eed1b7be80926f3e5e8be378bef57a23311`, integration branch
`master/runtime-go-only-20260911`, inspected read-only at
`/Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/runtime-go-only-20260911`.
All source paths and line numbers below bind to that commit, not to later fixes.

Reviewer: delegated `session_migration` worker, independent of the cutover author.
This is a source review contribution, not elders-seat approval or native qualification.
Root assigned the review against durable sole-writer/last-transition/permitted-recovery
requirements, authorization independent of both unavailable relays, and actual-store
interruption without duplicate effects or accepted-work loss. No candidate code was
executed on the host. The findings below reproduce the completed review unchanged.

Reviewed integration **251f7ee**, read-only. Sent concrete findings directly to the cutover owner.

1. **P1 — Interrupted journal writes disable all recovery.**
   `internal/runtimecutover/io.go:189` creates the final event filename before writing and syncing. A crash can leave an empty or truncated event. `state.go:139–145` then rejects the journal, blocking both `status` and `recover`. Publish complete events atomically and test interrupted publication.

2. **P1 — Failed readiness permanently prevents successful recovery.**
   `transition.go:240` names readiness evidence using the next event number. `readiness.go:65–69` persists failed readiness without advancing that event. A subsequent healthy attempt uses the same filename with a new request ID, so immutable persistence rejects it. A crash between successful readiness persistence and event append produces the same failure.

3. **P1 — Apply-only authorization permits restoration.**
   `transition.go:55` authorizes `apply`; the failure path at line 102 calls `restoreOld`, which can bootstrap the old runtime at line 264 without checking the separately restricted `restore-old` action.

4. **P1 — Pre-fence interruption lacks a usable recovery path.**
   A crash after `preflight-verified` or plist installation leaves the old writer running. Another `Apply` refuses existing history. Both recovery actions require both writers absent (`transition.go:258,323`); neither fences the verified old writer nor recognizes an already running original writer as successful restoration. The recorded recovery choices cannot finish this boundary.

5. **P2 — Interrupted replacement strands its recovery filename.**
   `io.go:283–290` exclusively creates a staging file. A crash before rename leaves it behind. Recovery reuses the same event-derived suffix (`transition.go:254,332`), so another attempt fails on the existing file.

6. **P2 — Process evidence and filesystem custody remain replaceable.**
   `ExecRunner` resolves bare `launchctl` and `ps` through inherited PATH (`io.go:39`; `process.go:69–74`). Installation parents receive an early symlink check, while subsequent operations resolve paths again. Final-component `O_NOFOLLOW` does not protect replaceable ancestors. Pin trusted OS executables and protect directory custody through mutation.

7. **P2 — CI authorization is only a nonempty string.**
   `cmd/zeo-cutover/main.go:99–103` neither verifies nor passes the authority reference to `CI.Execute`. CI changes lack the daemon’s signed plan/action authorization.

The **daemon public CLI does not expose trust-key injection**; it uses the fixed system trust anchor. Expired approvals are rejected on entry, and fresh signed approvals can support offline recovery.

The relay integration test exercises the actual `relay.Store` with a transport that counts every effect. Its process observations, interruption, readiness and trust key remain injected fixtures. Removing PATH does not exercise native offline recovery because the runner is mocked. This is useful bounded store evidence, **not native interruption proof**.

No source changes or host candidate execution performed. These findings prevent review approval; fixes require rereading and isolated behavioral receipts.

The preceding no-source-changes statement describes the review itself. This artifact
files its results; it changes no runtime implementation. Abbreviated source filenames
above resolve beneath `internal/runtimecutover/`, except the explicitly qualified CLI.
