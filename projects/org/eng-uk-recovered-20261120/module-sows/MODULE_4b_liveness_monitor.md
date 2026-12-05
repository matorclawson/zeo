# SOW — Module 4b: `feat/liveness-monitor`

> **Read `WORKING_AGREEMENT.md` first.**

## Scope summary

A long-running agent that goes silent is not the same as a crashed agent.
M4b adds a liveness monitor that detects three failure modes — stalled
sessions, missing heartbeats, unresponsive workers — and writes structured
observability events the operator can react to.

This module is **independent of M4a** in design (no shared anchors) but
**composes naturally with it**: a `SubprocessWorker` that hangs gets caught
by the liveness monitor; an `InlineWorker` blocked on a tool also does. The
monitor doesn't care which backend; it cares about file-system signals.

## Didactic frame

Sovereign agents are always-on. README sells this as a feature; M4b says:
*always-on means always-observable.* The lesson: **detection of silence is
as important as detection of errors.** A session in state `planning` that
hasn't written a trace event in 10 minutes is a bug, even though nothing
has "failed" — no exception, no return code, just silence.

The decision being deepened: not one of the eight directly, but the
*operational consequence* of #1 (sessions are directories) + #3 (tickets
for every operation). If everything writes files, then absence-of-file IS
a signal.

## Design decisions

- **Detection by file-system signals only.** No process-level pings. No
  health-check HTTP endpoints. The monitor reads `trace.jsonl` timestamps
  and queue depth.
- **Three signals, one monitor.** Combined into a single `LivenessMonitor`
  subsystem that runs as a peer of `IpcWatcher`, `DriftCorrectedScheduler`,
  and `AutoApprover`.
- **Observability events, not exceptions.** The monitor writes events to
  the trace log. The orchestrator decides what to do with them (escalate,
  warn, ignore). M4b doesn't ship a policy — it ships the signal.

## Three signals

### Signal 1: stalled session

Definition: a session in a non-terminal state whose last trace event is
older than `Config.liveness_stall_threshold_s` (default 600).

Detection: scan `sessions/*/logs/trace.jsonl`, read last line, parse
timestamp, compare to now.

Event: `liveness.session_stalled` with `session_id`, `state`, `last_event_age_s`.

### Signal 2: missing heartbeat

Definition: the orchestrator itself writes a heartbeat file at
`<config.sessions_dir>/.orchestrator_heartbeat` every `poll_interval_s`. If
an external watcher (a `LivenessMonitor` instance OR a Unix `inotify`
observer) sees this file's mtime is older than `5 * poll_interval_s`, the
orchestrator is presumed dead.

Detection: the monitor is **inside** the orchestrator, so it doesn't detect
its own death. Instead it writes a `liveness_observer` companion script
(stretch goal — see "Out of scope").

Event: `liveness.orchestrator_dead` written by the external observer if any.

**For M4b in-scope: just emit the heartbeat.** External-observer logic is
documented as future work.

### Signal 3: unresponsive worker

Definition: a worker process (from M4a) that doesn't write its outcome file
within `Config.worker_timeout_s` is killed by the parent. The kill itself
is an event.

Detection: M4a's `SubprocessWorker` is responsible for the timeout; M4b
adds the trace event.

Event: `liveness.worker_timeout` with `session_id`, `pid`, `elapsed_s`.

## Files to deliver

### New files

| Path | Purpose | LoC |
|---|---|---|
| `src/sovereign_agent/orchestrator/liveness.py` | `LivenessMonitor` class | ~200 |
| `tests/test_liveness_monitor.py` | Stalled-session detection | ~250 |
| `tests/test_liveness_heartbeat.py` | Heartbeat file emission | ~80 |

### Modified files

| Path | Patches | Notes |
|---|---|---|
| `src/sovereign_agent/config.py` | 1 | Add 3 fields: `liveness_enabled`, `liveness_stall_threshold_s`, `liveness_poll_interval_s` |
| `src/sovereign_agent/orchestrator/main.py` | 3 | Instantiate, start, shutdown the `LivenessMonitor` |
| `src/sovereign_agent/__init__.py` | 1 | Re-export `LivenessMonitor` |

## API

### `LivenessMonitor`

```python
class LivenessMonitor:
    """Polls sessions/ looking for stalled sessions. Emits trace events.

    Runs as a peer of IpcWatcher, DriftCorrectedScheduler, AutoApprover.
    In disabled mode (Config.liveness_enabled=False) run() returns
    immediately — the M2 AutoApprover pattern.
    """
    def __init__(self, *, sessions_dir: Path,
                 stall_threshold_s: float,
                 poll_interval_s: float,
                 enabled: bool = True) -> None: ...

    async def run(self) -> None: ...
    async def shutdown(self) -> None: ...
    async def _scan_once(self) -> list[StalledSession]: ...
```

### Heartbeat file

`<sessions_dir>/.orchestrator_heartbeat` — atomically rewritten every
`poll_interval_s` by the orchestrator's main loop. Content: JSON with
`pid`, `started_at`, `now`, `subsystems_alive: list[str]`.

## Config knobs

```python
# Liveness monitor (v0.3 Module 4b)
liveness_enabled: bool = True
liveness_stall_threshold_s: float = 600.0   # 10 minutes
liveness_poll_interval_s: float = 30.0      # every half-minute
```

## Tests

### `test_liveness_monitor.py` (~250 LoC)
- A session with a fresh trace event is NOT flagged
- A session with a stale trace event IS flagged
- Terminal sessions are NEVER flagged (state machine says they're done)
- A session with no `trace.jsonl` (created moments ago) is NOT flagged
  (need `Config.liveness_grace_period_s`?)
- Multiple stalled sessions all get flagged in one scan
- `enabled=False` makes `run()` exit immediately (M2 AutoApprover pattern)
- Stall events appear in the trace with `event_type="liveness.session_stalled"`

### `test_liveness_heartbeat.py` (~80 LoC)
- After `Orchestrator.run()` starts, heartbeat file appears within
  `poll_interval_s + ε`
- Heartbeat file contains `pid` matching current process
- After `shutdown()`, heartbeat file stops updating (mtime stable)

## What `make ci` will check

Same as M3/M4a.

## Out of scope (explicit)

- **External observer / watchdog process.** A separate `sovereign-agent
  observe` CLI subcommand that watches the heartbeat file and emits its own
  events. Future module.
- **Auto-recovery.** The monitor reports; it doesn't decide. Policy lives
  elsewhere.
- **Metrics endpoints.** This is files-first, not Prometheus-first. M5
  (DuckDB observability) can build on these events.

## Acceptance criteria

1. Tarball idempotent.
2. `make ci` passes.
3. With `Config(liveness_enabled=False)`: bit-identical to pre-M4b behavior.
4. With defaults: stall events appear in the trace within
   `stall_threshold_s + poll_interval_s` of a session going silent.
5. Heartbeat file present and recent during `Orchestrator.run()`; absent /
   stale after `shutdown()`.

## Files Rod needs to provide

- `src/sovereign_agent/orchestrator/main.py` (post-M4a state if M4a landed
  first; otherwise post-cleanup)
- `src/sovereign_agent/config.py`
- `src/sovereign_agent/session/directory.py` (`Session.append_trace_event`
  signature)
- Output of `grep -rn "trace.jsonl\|append_trace_event" src/` so we know all
  the writers

## Branch + commit

- Branch: `feat/liveness-monitor`
- Base: `feat/worker-backend-integration` (after M4a) or `feat/plugin-registries`

Suggested commit:
```
feat(liveness): detect stalled sessions, emit heartbeats

Add LivenessMonitor as a peer of the IpcWatcher and scheduler. Three
liveness signals:
  1. Stalled session   — trace event silence past stall_threshold_s
  2. Heartbeat file    — orchestrator writes mtime every poll_interval_s
  3. Worker timeout    — M4a SubprocessWorker timeouts emit trace events

The monitor reports; the orchestrator decides. No auto-recovery policy
shipped in this module — that's the operator's call.

Refs: v0.3 SOW Module 4b.
```

End of Module 4b SOW.
