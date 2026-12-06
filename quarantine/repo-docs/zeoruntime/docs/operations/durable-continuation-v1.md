# Durable actor continuation, increment A

Status: source preparation; no production scheduler, delivery adapter or two-host qualification is established.

The six-outcome plan is ZEO-RT-SOW-235. Existing work packets, attention policy, focus/cooldown accounting, context capsules and standing recovery notice reservations remain authoritative. This increment adds owned Codex event observation and an opt-in native-goal duplication guard.

## Owned metadata

`CodexDriver.ObserveAttention` returns a bounded scalar snapshot from the exact managed session. The reader consumes only supported turn started/completed, thread status and goal updated/cleared fields for this snapshot. It exports no turn items, error text, objective, raw response or transcript. Polling performs no RPC or provider effect and cannot refresh the last event time. No material-progress timestamp exists here: a completed turn does not prove task advancement.

A matched start and completion establishes COMPLETED. Failed and interrupted completions retain distinct states. Cold idle, cold completion and status errors cannot invent a safe boundary. A predecessor completion cannot overwrite a newer running turn. Endpoint generation, binding, controller incarnation and provider thread are fenced. An exited/stopped provider returns unavailable, and old event times remain old.

This snapshot is not an authenticated remote observation contract. The future host observer must authenticate its transport, persist sequence/current binding, publish independent health and map FAILED/INTERRUPTED to conservative planner boundaries. A new observer incarnation must not silently reset durable cursors. Event silence remains incomplete coverage; a future metadata refresh must use a supported owner interface and retain the turn boundary and real progress clocks.

## Native goal guard

`LiveBinding.require_goal_observation` defaults false for backward compatibility and is valid only for Codex. A binding enabling it requires fresh goal metadata before ordinary ACTIVE-work continuation. Missing, unknown or stale goal state suppresses that work nudge. A fresh `none` permits the existing planner to continue unfinished work without mail. A native `active` goal suppresses duplicate work NUDGE, while overdue work can still produce STALE. Paused, blocked, completed and budget/usage-limited goals suppress work continuation. Independently due mail is still evaluated by the original policy.

Goal state is observation, never authority to create a goal. This increment issues no goal RPC. The future adapter must correlate an explicitly authorised objective with the current admitted work packet and stopping condition. Existing callers not opting in retain their original attention occurrence identity. Opt-in changes the effective policy fence, so old receipts cannot be reinterpreted under changed continuation authority.

## Remaining stages and acceptance

The scheduler and queue adapter will reserve through the existing durable notice store, recheck current work/boundary/bindings before effect, and retain uncertain acceptance across restart. Native continuation and queue dispatch need one writer per session. Original task/mail age must survive batching. Bounded continuation capsules retain objective, decisions, blockers, checkpoints and evidence references without inserting large logs into the prompt.

Real deployment requires exact authenticated host adapters and actual automatic continuation on matormini and ENG-UK. Required evidence distinguishes accepted, started, read and task progress. Busy/focus/flood, paused/withdrawn work, lost receipt/crash recovery, wrong session and dispatcher failover remain qualification gates. Source unit tests for this increment do not satisfy those live gates.
