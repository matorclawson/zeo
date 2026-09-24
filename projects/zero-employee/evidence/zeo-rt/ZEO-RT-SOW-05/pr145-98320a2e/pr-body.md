Ruling R-31a.3: the runtime restarts its own dead jobs.

**Draft on purpose.** The live controllers still run the pre-R-21 binary, which holds globally when an admitted PR's base falls behind main. So this PR stays a draft while PR 144 (R-31c retention, the priority) is open, and it is marked ready only after PR 144 merges.

**What changes.**
- **Heartbeats.**
  - Serving controllers write `server-ci/heartbeat/<policy>.json` (`at`, `cycle`, `pid`, `state` serving|skipped|held) once per cycle, and every minute while waiting out a backoff.
  - Serving workers write `local-ci/workers/<plan>/heartbeat.json` at every passing check, and `blocked` before a blocked wait.
  - Every R-27b phase end also refreshes the heartbeat (rate-limited to once per 10 s), so a long but healthy cycle keeps showing life.
- **`zeo ci supervise --config <zeo.ci-supervisor/v1> --state-root <dir> [--interval] [--once]`.** It runs as its own launchd job.
  - A job whose heartbeat is older than **3 × interval + its longest phase deadline** is restarted with `launchctl kickstart -k gui/<uid>/<label>`, under a one-minute deadline.
  - Each job gets a full window after the supervisor starts and after each restart, so a restart is never repeated early.
- **Records.** Every restart, and every failed restart, is a `job.restarted` / `job.restart_failed` event in the append-only event log `events/<UTC date>.jsonl` (R-31a.4).
- **Notification.** More than 3 restarts of one job in an hour writes one notification per hour (R-31d).
- **Holds are never touched.** A held job that is alive keeps beating with `state=held`, so it is not restarted, and a credentials hold is never cleared by a restart.

The supervisor's launchd job and config are part of re-pin 2, which is the operator's act.

`internal/localci/events.go` is byte-identical to PR 144's, so either can merge first.

Qualification: isolated zeoci run PASSED on this exact head `98320a2e`, 2026-09-23T11:46:03Z to 11:54:28Z. Request `ad8cc07e0126cd053f25d2aeb42eb604f0564675a9d423f8c02047635df34c62`, plan `ci-review-98320a2e-v1` (digest `7439d4bc…`), base `e0892043`, log digest `08966a4f…`, retired receipt `sha256:9335fead33ffbf13dddebf78df1d6f8e2e9ffd253ba79792c900b8fcc0f64a7f`. The run covered the supervise and heartbeat tests ×5 under race, race tests of ten packages, darwin/arm64 cross-compiles, and `make verify GREEN`. It was pushed through `zeo publish` bound to that receipt.

🤖 Generated with [Claude Code](https://claude.com/claude-code)
