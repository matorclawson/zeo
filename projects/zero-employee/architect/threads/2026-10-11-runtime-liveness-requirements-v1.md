# Runtime liveness and org chart: written requirements v1

**Created:** 2026-10-11 · **Status:** REQUIREMENTS SENT to zeo-rt · **Author:** the Architect
**Asked by:** the operator, 2026-10-11 ("have zeort improve the heartbeat"; "bring back and improve" the org chart)
**Background:** 2026-10-11-orgchart-heartbeat-recon.md, 2026-10-11-wake-map-missing-ducktyper-pomar.md

## 1. Bounds (Architect defaults; the operator may change them; one config file, not constants)
| Class | Nudge (bound 1) | STALE to the Architect (bound 2) |
|---|---|---|
| p0 unread | 5 min | 15 min |
| p1 unread | 30 min | 60 min |
| p2 | never | never |
| No progress while WORKING (no transcript write and no turn event) | 20 min | 45 min |
- Bounds run from DELIVERY, not creation.
- One nudge and one STALE per ask and stage, deduplicated. Re-arm only when a new ask arrives.

## 2. Focus eligibility
- During a declared `zmsg focus` block, p1 and p2 wait and p0 breaks through.
- A focus block counts for at most 90 minutes. After that the p1 bounds apply, whatever the seat declared.
- Focus never hides a seat from the chart: it shows FOCUS with its end time.

## 3. Seat states in the chart
- WORKING: a turn is in progress, with evidence newer than 5 min.
- IDLE: the last turn completed, and there are no unread p0/p1 messages past bound 1.
- WAITING-ON-MAIL: idle, with unread p0/p1 past bound 1. This is the DuckTyper case of 2026-10-11.
- STALE: past bound 2.
- UNREACHABLE: no observation source for the seat on any host, or its host does not answer.
- UNKNOWN: evidence is missing. It is never shown as active.

## 4. Evidence, per host
- Use observation, not self-report:
  - Codex rollout files: mtime, task_complete and turn events;
  - Claude Code transcripts: mtime and event types;
  - messenger delivery and ack times.
- Never read content.
- Hosts are matormini and eng-uk-0006. ducktyper, pomar and pomar-cc call mail from eng-uk-0006 (zmsgd-requests.tsv). The SOW must state how the observer runs there, and under which identity.

## 5. Messenger contract (zeomessenger to supply; coordinate, don't read the store)
- `zmsg export` is the caller's own mail only. An org-wide view of unread p0/p1 messages per seat needs a documented cross-seat read from zeomessenger: per seat, the count, the oldest delivery time, and ids only, no bodies. Ask zeomessenger for it and pin its spec.
- Wake routes: deploy/codex-seats.json (zeomessenger super PR 31 lane). The chart shows "wake route: yes/no" for every seat.
- Pins today: zmsgd 70310fb7..., client a121106a..., attention/v1 (zmsg v10).

## 6. Output
- /Users/Shared/ZEO-ORGCHART.md plus JSON, every 5 minutes.
- Columns: seat · host · user · cwd · runtime · thread id · state · since · last progress · current SOW/task · unread p0/p1 (oldest age) · wake route.

## 7. Must-NOTs (each a test)
- STALE grants no restart or resume authority.
- No content reads.
- No secrets.
- Never "active" without fresh evidence.
- The chart is navigation, not proof.
- No provider nudge until bound 1 and the dedupe are tested.
- Turning on the daemon flag is an operator install, given as one exact command.

## 8. Order
1. SOW.
2. A read-only chart on matormini.
3. Add eng-uk-0006.
4. The nudge and STALE ladder, behind the operator's daemon install.

## 2026-10-11 ce1f2815 review: CHANGES REQUESTED (M1 untested WORKING freshness guard live.go:265; L1-L5)
