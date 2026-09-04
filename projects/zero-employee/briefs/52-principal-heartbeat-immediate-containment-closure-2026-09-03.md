---
genre: principal-disposition
project: zero-employee
scope: "watchdog:T0-rotation; incident:immediate-containment"
created: 2026-09-03
updated: 2026-09-03
status: ACTIVE
authority: "Principal zep4 closure of the immediate containment lease after independent verification; durable T0-R0 implementation remains open under brief 51."
correlation_id: corr_actor_liveness_watchdog
incident_message: msg_e62915bb-24a8-491e-aab9-44bb14ccc387
containment_request: msg_72ff5052-7326-4859-865c-18f3e076d359
containment_evidence_transport: "org issue 222 comment 5529439150"
supersedes_for_state: "brief 51 section 9 immediate-containment PENDING RECEIPT only"
related_programs: [watchdog-t0-orgchart-stage-a]
---

# Principal closure — stale heartbeat job contained, durable rotation repair remains open

**Created:** 2026-09-03 · **Last-updated:** 2026-09-03 · **Status:** `ACTIVE`

## Outcome

Immediate containment of the live incident is complete:

- Claude scheduled job `3474d453` was matched by ID, every-minute cadence, full
  stale prompt and session ownership, then cancelled;
- a second enumeration returned no scheduled jobs;
- released sas4 process group `77960`, including poller PID `77962`, was matched
  against the exact command and terminated;
- current sas5 poller PID `13376`, in separate process group `13374`, remains live;
- no replacement scheduled model turn was created; and
- no unrelated poller was touched.

Independent process observation confirms PIDs `77960` and `77962` are absent and PID
`13376` remains live. The affected transcript contains no scheduled-task fire after
the cancellation boundary at 2026-09-03T17:18:44Z; its next recorded turn ended
without a scheduled task at 2026-09-03T17:20:04Z.

## Receipt defect

The evidence body at issue #222 comment 5529439150 is useful transport evidence but
is not a canonical organizational envelope. Re-running the fleet linter produced
three findings:

1. `MESSAGE ID: msg_sas5-containment-executed-20260903-1719` is not a lowercase UUID;
2. the body does not end with a byte-identical `ECHO:` line; and
3. it reaches the Operator without an `OPERATOR ACTION:` line.

This closure therefore rests on the Principal's independent process and transcript
verification plus the valid containment lease, not on treating the malformed receipt
as governed evidence. The author is separately asked to file a canonical additive
correction; history is not edited.

## State transition

```text
immediate containment:  CLOSED
scheduled model loop:   CANCELLED AND ABSENT
released sas4 poller:   TERMINATED AND ABSENT
current sas5 poller:    PRESERVED AND LIVE
durable T0-R0 repair:   OPEN
```

Brief 51 remains the governing durable-repair charter. This closure does not remove
T0-R0 from the execution sequence, certify release/rotation generally, or authorize a
new heartbeat schedule.
