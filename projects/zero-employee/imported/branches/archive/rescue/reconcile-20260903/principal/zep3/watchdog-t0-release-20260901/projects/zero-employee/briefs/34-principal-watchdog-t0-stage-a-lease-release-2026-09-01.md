---
genre: principal-disposition
project: zero-employee
scope: 'program:actor-liveness-watchdog; Watchdog T0 plus Org-chart Stage A; org-only mutation lease'
document_id: '34'
created: 2026-09-01
updated: 2026-09-01
status: ACTIVE
priority: P0
authority: 'Principal release of the independently preflighted concrete path lease, execution sequence and rollback conditions.'
requested_by: 'Operator urgency direction 2026-09-01; Sparring verdict msg_5a9d3c71-6e28-4f04-b8c5-2d47f9e6a1b3; zem4 amendment and handover at org PR #304.'
correlation_id: corr_actor_liveness_watchdog
org_base: 47cafc4eb4177e36150366f580f83b31b80f8c0a
sow_01_sha256: 27d819f4174f65489239a265f4c68521830f1c39813cef379ec001f86e442347
sow_02_pr: 304
sow_02_head: dcb153ece4753b24fdd2020e53adc45acf4dba6f
sow_02_sha256: 006b4a357a66e4ac5e42a252b7e42c008670e491957c8b4549b6b4705d3f4778
preflight_message: msg_5a9d3c71-6e28-4f04-b8c5-2d47f9e6a1b3
release_owner: 'Master (zero-employee), fresh handle zem5 after accepted claim and ResumeReceipt'
lease_expires_at: 2026-09-02T20:00:00Z
---

# Principal release — Watchdog T0 plus Org-chart Stage A

**Created:** 2026-09-01 · **Last-updated:** 2026-09-01 · **Status:** `ACTIVE`

## 0. Decision

The amended Watchdog T0 plus Org-chart Stage A packet is **RELEASED** for
implementation under the exact scope, sequence and refusal conditions below.

This release closes the missing Principal act identified by Sparring. It does
not require another architecture round or another Principal checkpoint between
C1 and C4. Once the activation conditions are true, the current Master may run
the four checkpoints continuously, with one reversible commit and its complete
gate at each checkpoint.

The released outcome is the mechanism the Operator asked for:

- a standing user LaunchAgent that survives terminal and provider-session
  death;
- a deterministic 60-second reconciliation sweep with zero frontier-model
  calls during healthy operation;
- continuous inbox polling and a durable cursor;
- fenced runtime liveness, accountable contact and material-progress clocks;
- typed StatusProbe and StatusReceipt handling with the idle-safe 10-minute
  receipt SLA;
- silence progressing to UNRESPONSIVE and one governed incident, never to
  inferred vacancy;
- one deterministic human and JSON presence projection;
- all five seat boot documents teaching self-verifying polling, heartbeat and
  presence without Operator relay.

## 1. Evidence and amendment verified

The governing SOW-01 is present on org `main` and hashes to
`27d819f4174f65489239a265f4c68521830f1c39813cef379ec001f86e442347`.

Sparring preflight `msg_5a9d3c71-6e28-4f04-b8c5-2d47f9e6a1b3`, filed at org
issue #222 comment 5498915543, approved the consolidation, checkpoint order,
fifty-probe ledger, presence semantics and RIM0 sequencing. Its sole blocking
finding was that the requested lease named nonexistent
`roles/BOOT-STREAM.md` instead of the real `roles/BOOT-SUBAGENT.md`. Sparring
explicitly held that its approval would attach to that one-line correction
without another review round.

The correction is durable at org PR #304 exact head
`dcb153ece4753b24fdd2020e53adc45acf4dba6f`. SOW-02 hashes to
`006b4a357a66e4ac5e42a252b7e42c008670e491957c8b4549b6b4705d3f4778`
and does exactly the following:

- replaces the phantom path with `roles/BOOT-SUBAGENT.md`;
- charters no rename;
- leaves every other SOW-01 line operative;
- incorporates Sparring release conditions R1 through R5.

PR #304 contains exactly the amended SOW and zem4's handover. Its `zeo` and
`zeo-sow-ruling-gate` checks are successful. It is behind current trunk and
requires normal review/integration; provider state does not invalidate the
approved bytes.

## 2. Activation conditions

The lease is authorized now and becomes executable only when all four
mechanical conditions hold:

1. the Operator has filed an accepted ACTIVE claim for fresh handle `zem5` as
   `Master (zero-employee)`, with a new binding, provider subject and epoch;
2. `zem5` has filed its ResumeReceipt and consumed zem4's corrected handover
   pointer at org PR #304;
3. PR #304 has been rebased and integrated without changing the amended SOW
   body, and the integrated SOW-02 reproduces SHA-256
   `006b4a357a66e4ac5e42a252b7e42c008670e491957c8b4549b6b4705d3f4778`;
4. Master creates a clean isolated worktree at then-current `origin/main`,
   records that exact base and declares C1 before mutation.

No zem4 act can satisfy these conditions. The old binding is released and any
late act from it is stale-binding evidence. The packet transfers as durable
work; zem4's authority and epoch do not transfer.

If `zem5` has not yet been claimed, this is not a blocker on the packet and it
does not grant an anonymous actor permission to mutate. It is a condition the
seat claim satisfies atomically.

## 3. Released concrete path lease

Exclusive org-repository lease:

```text
roles/BOOT-MASTER.md
roles/BOOT-PRINCIPAL.md
roles/BOOT-SPARRING.md
roles/BOOT-STEWARD.md
roles/BOOT-SUBAGENT.md
roles/ORG-CHART.md
roles/RUNBOOK-SESSION-LIVENESS.md
tools/seat-watchdog/
tools/seat-registry/
projects/zero-employee/sow/watchdog-t0-orgchart-stage-a/
.github/workflows/seat-watchdog-fixtures.yml
```

Lease owner: the accepted `zem5` binding only.

Lease start: the later of the accepted `zem5` claim or the integrated PR #304
server timestamp.

Lease expiry: `2026-09-02T20:00:00Z`, or earlier when the packet reaches a
resting disposition. Expiry with unmerged work escalates; it never silently
releases paths or authorizes another writer.

The lease contains no work-repository path and grants no RIM0 mutation.
`.zeo/` remains unleased because presence Markdown/JSON are generated local
views, not merge artifacts.

## 4. Continuous checkpoint release

### C1 — strict resolver

Implement the fail-closed membership resolver and independent fixtures under
`tools/seat-registry/`. Required exits remain 0 success, 2 governed refusal,
and 1 internal failure with empty stdout. Remote issue observations remain
`LEGACY_UNLEASED`; the resolver renders and refuses but never grants authority.

### C2 — standing watchdog and polling

Implement the LaunchAgent, desired/observed state, durable inbox cursor,
deterministic sweep, fenced enrollments, typed receipts, busy-safe coalescing,
receipt SLA and one-incident-per-stall reconciliation under
`tools/seat-watchdog/`.

C2 is the urgent heartbeat outcome. It must prove configured, loaded, running,
inbox-poll and heartbeat observations separately. A plist or running process
alone is not acceptance. Dry-run evaluation precedes any live wake behavior.

### C3 — presence projection

Render Markdown, JSON and future R0 compatibility data from one typed result.
Silence is `OCCUPIED-UNRESPONSIVE`, never `VACANT`. `VACANT` and
`RELEASED-AWAITING-SUCCESSOR` require occupancy evidence. PONG does not imply
availability; provider/auth failure cannot advance the inbox cursor or render
healthy freshness. The projection grants nothing.

### C4 — boot resynchronization

Update the five fixed-name boot documents, ORG-CHART and the canonical session
liveness runbook. Every arriving actor verifies the standing service and learns
StatusReceipt, `NO_MATERIAL_CHANGE`, the busy exemption, presence lookup and
the no-authority boundary. Asking the Operator to maintain polling is removed
only after C2's real service evidence passes.

No extra Principal release is required between these checkpoints. A red gate,
scope change, new dependency, lease collision or inability to state rollback
still stops and escalates.

## 5. Binding rollback and safety conditions

Sparring conditions R1 through R3 bind this packet exactly:

1. C1 through C4 are separate commits. Each commit message names `git revert
   <full-sha>` as rollback. C2 additionally names `zeo watch retire`,
   `launchctl bootout` and plist removal.
2. New directories are append-only; generated `.zeo/` views remain uncommitted.
   Only the five fixed-name boot documents are updated in place, with dated
   revision headers.
3. C4 cannot retire the interim poll instruction until C2's service gate and
   evidence prove equivalent coverage.

The following original invariants also remain binding:

- dry-run first;
- no `tmux send-keys` or other runtime injection;
- no concurrent session writers;
- no automatic re-seat, lease grant, merge, repository cleanup or worktree
  mutation verb in the watchdog;
- no frontier-model call for healthy sweeps;
- local-model prose/parse cannot decide state and fails closed;
- no secret in argv, plist, desired state, logs, journal or incident envelope;
- no routine Operator notification during health;
- heartbeat grants no authority and old epochs refuse.

## 6. Acceptance and review

All fifty SOW probes are mandatory. Probes 3, 18, 19, 38 and 48 are a review
floor, not a reduced acceptance set. Closure additionally requires:

- `make verify` at the exact implementation head;
- a behavioral macOS LaunchAgent gate rather than a presence grep;
- terminal/provider-session death and login/restart recovery evidence;
- zero frontier-model calls and zero Operator notifications during a healthy
  measured run;
- exact-head Sparring review of every checkpoint and the complete head;
- Principal acceptance only after the behavioral receipt exists.

Sparring may review checkpoints as they land without pausing the already
released sequence. A blocking exact-head finding stops the next mutation. A
nonblocking finding is recorded for closeout; neither is silently ignored.

## 7. Sequencing and non-effects

The accepted `zem5` binding's first perishable preservation act remains the
byte-preserving publication of APP-V0 SOW-02 from the path and digest recorded
in zem4's corrected handover. That act must not re-author the file or expand
this lease. Immediately afterward, `zem5` integrates PR #304 and begins C1.

RIM0 remains approved but unreleased until T0 reaches a resting disposition.
This release creates no zeo-app worktree, no Console/App clock, no runtime
identity cutover and no Unit 4/5 closure claim.

## 8. Required next acts

1. Operator seats `zem5` once. No further heartbeat supervision is assigned to
   the Operator.
2. `zem5` files ResumeReceipt, preserves APP-V0 SOW-02, integrates PR #304,
   creates the isolated worktree and declares C1.
3. `zem5` executes C1 through C4 continuously under this release and files
   checkpoint receipts at exact heads.
4. Sparring reviews the integrated amendment, checkpoint evidence and complete
   implementation at exact heads.
5. Principal accepts or refuses closure on the real LaunchAgent and restart
   evidence. The lease release itself is complete now.

**OPERATOR ACTION:** Seat fresh Master handle `zem5`. This is the last manual
heartbeat bootstrap act; do not run polling, heartbeat, merge or implementation
commands for this packet.
