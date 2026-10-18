The elders' view on CI failures (ZEO-RT-SOW-34), items 1 and 2, plus the flaky test they said to fix rather than retry.

- **Bounded re-run.** A pipeline that fails before any code is tested is re-run by the runtime: a failed clone, a lost agent, a kill, or a timeout before the tests start. It is re-run at most twice per commit per check. The second re-run comes no sooner than an hour after the first, so a credential a person restores is covered too. Each re-run is recorded with its cause.
- **What is never re-run.** A failure in the tests or in `make verify`. The line is exact: if any required step started, the result is the code's. A timeout while tests run now blocks at once, instead of being re-dispatched.
- **The one-sentence notice (R-31d).** A lost clone credential is notified at once. Any other cause is notified when the re-runs are spent. Each notice gives the link and the act, once per cause, and again only if the cause is still there after 24 hours.
- **Flake fixed.** `internal/service`'s recovery test now heartbeats its leases as a real worker does. It passes 10 of 10 in the gate, under race.

**Gate on zeoci:** PASSED, request `8f10d5a6…`, log `92d7243c…`, `make verify` GREEN, retired (`3ce22975…`), published. An earlier attempt failed on a quoting mistake in the plan before any code ran; it is retired too.

Merging is the operator's act (R-36f).

🤖 Generated with [Claude Code](https://claude.com/claude-code)
