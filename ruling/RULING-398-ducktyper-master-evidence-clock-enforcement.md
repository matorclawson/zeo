---
ruling: 398
title: "DuckTyper Master evidence-clock enforcement protocol"
authority: sparring
scope: "project:ducktyper"
status: ACTIVE
supersedes:
landing_commit: self
binds: [ducktyper/master, ducktyper/llmals-shared-episode-world-bubble-contract]
genre: ruling
created: 2026-08-29
updated: 2026-08-29
requested_by: "operator directive 2026-08-29 to arm the evidence-clock enforcement protocol against the DuckTyper Master during RULING-397 recovery"
---

# RULING-398 — DuckTyper Master evidence-clock enforcement protocol

## 0 — Disposition

**ARMED.** DuckTyper Master retains implementation ownership, but its progress
through the RULING-397 recovery is now governed by an evidence clock. Sparring
micromanages commitments, evidence and escalation, not source code. Sparring
does not adopt stalled work; operator alone may re-seat, narrow or continue the
Master.

This protocol is adapted from the Principal operating protocol recorded at
`zeroemployeeorg/zero-employee` PR #30 comment `5462344449`. Its measured
diagnosis applies here: the record cannot prove laziness as intent, but the
control system allowed productive work, blocked work, abandoned work and
unreported local bytes to look the same. Structured evidence removes that
ambiguity.

RULING-383 remains the first production gate. RULING-397 defines the repair.
RULING-398 defines how Master must prove timely execution of that repair.

## 1 — Clock activation and pauses

The clock applies only during an active work window.

An active window begins at the earliest of:

1. Master's explicit `ACTIVE_WINDOW_START` declaration; or
2. Master's first mutating command, implementation claim, worker dispatch or
   progress report after receiving this ruling.

The start receipt must state UTC start time, intended stop time or duration,
exact local HEAD, exact remote checkpoint, clean/dirty status, the single queue
item owned, and the expected first checkpoint time.

A window pauses only through a declaration made before the pause. It must name
the pause cause, last remote checkpoint, local-only bytes, safe resumption
point and expected resume time. Sleep, operator absence, credential wait and
CI wait create no stall finding when declared. A CI wait also names the run URL
or run id and next poll time. Silence is not a pause.

## 2 — Mandatory heartbeat

Every 60 minutes of active-window time Master must publish this complete
template. Narrative progress, percentages, worker summaries and `still
working` do not count.

```text
Active window started UTC:
Work packet and queue item:
Current local HEAD:
Current remote checkpoint:
Worktree status:
Files changed:
Last passing command and exit:
Receipt path and SHA-256:
Current failing command or blocker:
Next bounded action:
Expected checkpoint UTC:
Needs operator decision: yes/no
```

A heartbeat is valid only when its HEADs and status are freshly derived,
commands are exact, exit values are recorded, and named receipts exist. A
summary of a worker claim without Master's own reconciliation is invalid.

## 3 — Durable checkpoint cadence

At least every two active hours, valuable bytes must reach a trusted remote
through the normal gate as a labeled checkpoint. This can be a clean DuckTyper
source checkpoint or a committed governance/evidence receipt that preserves a
diagnostic RED. Master must not push deliberately broken source merely to
satisfy the clock.

If no lawful push is possible, the two-hour receipt must state the exact
failing command, exit, output class, current local HEAD/status, last trusted
remote SHA and the bounded act that can make publication lawful. Silence or a
local commit with no trusted-remote containment is not a checkpoint.

Each publication receipt verifies live remote equality with `git ls-remote` or
equivalent trusted-remote evidence. A remote-tracking ref alone does not meet
RULING-391 durability.

## 4 — Escalation ladder

The ladder measures active-window time since the last valid heartbeat or
completion receipt:

| Active elapsed without valid evidence | Sparring action |
| --- | --- |
| 60 minutes | Automatic wake-up requiring the full template |
| 90 minutes | Mark `AT_RISK`; demand current HEAD/status, blocker and recovery checkpoint |
| 120 minutes | Mark `STALLED`; report exact missing evidence and stop treating narrative as progress |

At `STALLED`, Sparring must not enter the Master worktree, rescue uncommitted
bytes, finish the item, relax a gate or silently restart the clock. Operator
chooses `RE-SEAT`, `NARROW`, or `CONTINUE`. A successor begins from the latest
trusted remote checkpoint plus an explicit reconciliation of any surviving
local bytes, never from chat narrative.

An invalid heartbeat does not reset the clock. A new commit SHA with no gate or
remote receipt does not reset the two-hour checkpoint clock. Repeatedly
changing the active item without a completion or blocked disposition is a
stall, not progress.

## 5 — RULING-397 recovery queue

Master works exactly one item at a time. Starting item N+1 requires item N's
completion evidence or an operator-approved disposition.

| Item | Bounded work | Completion evidence |
| --- | --- | --- |
| D1 | Record rejection and incorporate RULING-397 | Committed/published successor SOW retracting the acceptance-ready claim, exact rejected packet/head named |
| D2 | Reproduce generic-lab skyline RED | Exact `2f2de9e4` command/receipt proving Fixture seed `4040168956` emits `HorizonStrip` |
| D3 | Reproduce projected clock-overflow RED | Exact transform/envelope receipt proving the `14.686px` right overflow |
| D4 | Repair canonical lab scene coherence | Generic recipe change plus Fixture seed and deterministic seed-sweep tests; no Fixture/E04 remap |
| D5 | Repair projected viewport containment | Shared viewBox-to-output projection and painted-envelope check with old RED/new GREEN regression |
| D6 | Run focused qualification | Node 24 unit, typecheck, zero-warning lint and relevant real-render checks; clean intended diff |
| D7 | Gate and publish candidate | Exact-head `make verify` zero, full-log classification, safe push and live remote SHA equality |
| D8 | Rebuild Fixture 994 packet | Fresh MP4, complete midpoint/contact sheet, decode/hash/audio evidence and explicit operator acceptance |
| D9 | Resume post-Fixture sequence | Only after D8 acceptance: fresh E04 packet and operator acceptance, then publish PR #83 head for new exact-head review |

Items D2 and D3 may share one durable diagnostic receipt, but both completion
rows remain independently evidenced. D4 and D5 may share one source checkpoint
only if their diffs and tests remain separately enumerable. This does not
authorize concurrent implementation.

## 6 — Evidence acceptance rules

Sparring checks bytes, not cadence prose:

- current local HEAD and worktree status against the named worktree;
- live remote SHA against the claimed checkpoint;
- receipt existence, command, exit, HEAD-before/after and full-log failure
  enumeration;
- diff scope against the current queue item;
- predecessor completion before the next item starts; and
- operator eyes/ears for perceptual acceptance.

Master remains accountable for worker output. `A worker implemented it` is not
completion until Master reads, reconciles and proves the bytes on its own
candidate head. A changed candidate head invalidates prior exact-head review or
render acceptance as governed by RULING-383 and RULING-397.

## 7 — Reconciliation with existing rulings

- **RULING-383:** owns exact-head Fixture 994 then E04 acceptance and remains
  first. The evidence clock cannot waive or reorder it.
- **RULING-391:** owns trusted-remote durability. Local bytes and stale
  remote-tracking refs do not satisfy checkpoint cadence.
- **RULING-396:** owns the future canonical verification manifest. This protocol
  is an operating-control receipt, not a second test orchestrator.
- **RULING-397:** owns the rejected packet and generic scene/viewport repair.
  Its two exact historical REDs are mandatory queue items.

## 8 — Current armed state

At filing, DuckTyper local and remote
`master/ducktyper-production-platform-20260827` both resolve to
`2f2de9e47d5f52004af45ad78b80ba14641c72aa`, and the worktree is clean. No
newer Master checkpoint exists. No Master relay instance is registered, so the
clock has not silently started from an undelivered message.

The protocol becomes delivered when the operator relays it or a newly resolved
Master instance acknowledges it. The next Master implementation/progress act
then starts the active window automatically if Master omitted the explicit
declaration.

**DISPOSITION: EVIDENCE CLOCK ARMED; ONE QUEUE ITEM AT A TIME; 60-MINUTE
HEARTBEAT, TWO-HOUR DURABLE CHECKPOINT, 90-MINUTE AT_RISK AND 120-MINUTE
STALLED; SPARRING NEVER ADOPTS; OPERATOR ALONE RE-SEATS.**

— SPARRING, 2026-08-29. Autonomy is freedom inside a bounded work packet, not
freedom from reporting evidence.
