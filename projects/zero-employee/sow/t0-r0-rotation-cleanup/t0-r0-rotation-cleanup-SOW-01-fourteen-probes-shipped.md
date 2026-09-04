---
sow: t0-r0-rotation-cleanup
n: 1
schema_rev: 17
project: zero-employee
incarnation: 60724e91
created: '2026-09-03'
updated: '2026-09-03'
supersedes: none
predecessor: none
requested_by: "projects/zero-employee/sow/watchdog-t0-orgchart-stage-a/watchdog-t0-orgchart-stage-a-SOW-05-charter-t0-r0-rotation-cleanup.md (Master zem7 charter, per brief 51 §3/§9, after PR #399 integrated at db78f91b)"
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
issue_first: true
corpus: zeroemployeeorg
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-worktrees/stream-t0-r0-sow
work_repo: rodriveracom/zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/t0-r0-rotation-cleanup
branch: stream/t0-r0-rotation-cleanup
last_host: rodbot
last_head_sow_repo: 3f982160bb636c62e0e7ef7d1bcf4cb18340e3f5
last_head_work_repo: eb849380717a24b02756cb8707a895588e6f06cf
done_when: "python3 tools/seat-watchdog/test_rotation.py -> exit 0, 'all probes passed', all 14 numbered probes from brief 51 §6 covered; uv run pytest tests/test_codex_runtime.py -> 14 passed (the T0-R0 scheduled-task adapter subset); git diff -- internal/organization/ | wc -l -> 0 at work HEAD eb849380"
restaufwand: 0
ledger:
  - claim: fourteen-probe-acceptance-floor-brief51-section6
    state: SHIPPED
    commit: 3f982160
    check: "python3 tools/seat-watchdog/test_rotation.py -> 'all probes passed', 35 individual PASS assertions across the 14 numbered probes (1-14, none dropped, none renumbered); every refusal probe's test function runs the known-bad reproduction FIRST (asserted positive) before asserting the repaired path closes it, per brief 51 §6's own opening line"
    gate: "brief 51 §6's fourteen-probe acceptance floor (this repo has no pytest/make verify; test_rotation.py's own exit-code discipline is the gate, matching test_watchdog.py precedent)"
  - claim: work-repo-scheduled-task-adapter
    state: SHIPPED
    commit: eb849380717a24b02756cb8707a895588e6f06cf
    check: "cd /Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/t0-r0-rotation-cleanup && uv run pytest tests/test_codex_runtime.py -q -> 14 passed"
    gate: "tests/test_codex_runtime.py (targeted module suite)"
  - claim: full-work-repo-suite-no-regression
    state: SHIPPED
    commit: eb849380717a24b02756cb8707a895588e6f06cf
    check: "cd /Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/t0-r0-rotation-cleanup && uv run pytest tests/ -q -> 1077 passed, 1 skipped (pre-existing unrelated skip: sibling org repo's tools/hooks/zeo-digest.sh not found); ran again identically via git's own pre-push hook at push time"
    gate: "make format + full pytest suite via the repo's pre-push hook"
  - claim: rim0-fence-unbroken
    state: SHIPPED
    commit: eb849380717a24b02756cb8707a895588e6f06cf
    check: "cd /Users/rodbot/code/zeroemployeeorg/zero-employee-worktrees/t0-r0-rotation-cleanup && git diff -- internal/organization/ | wc -l -> 0; find internal/organization -type f confirms organization.go, work.go, organization_test.go, work_test.go all present and unmodified at eb849380"
    gate: "charter done_when: 'the internal/organization/** fence is unbroken (grep-verifiable: zero diff lines under that path)'"
  - claim: model-free-liveness-floor-probe-10-11
    state: SHIPPED
    commit: 3f982160
    check: "rot.run_unchanged_ticks(60) -> 60 LivenessTickResult entries, sum(model_calls_made) == 0 (probe10-zero-model-calls, asserted in test_rotation.py); rot.coordination_delta_while_busy(qualifying_deltas=5, actor_busy=True) -> wake_queued=True, model_calls_made=0 (probe 11's at-most-one ceiling, not a per-delta count)"
    gate: "brief 51 §6 probes 10 and 11"
  - claim: negative-authority-test
    state: SHIPPED
    commit: 3f982160
    check: "test_probe_14's probe14-negative-authority-task-cancelled assertion: after the repaired rotation_reproduction path runs, provider_good.enumerate_tasks(predecessor.session_id) shows the stale task in state CANCELLED — authority was exercised (task actually cancelled at the provider), not merely refused at the admission door"
    gate: "brief 51 §7's required 'negative-authority test result' receipt"
  - claim: no-foreign-activity-mutated
    state: SHIPPED
    commit: eb849380717a24b02756cb8707a895588e6f06cf
    check: "none — explicit statement below (this SOW's 'Foreign-activity non-mutation statement' section); the five live orphaned-poller fixtures and the zep4 duplicate pair were observed exactly once via a single read-only `ps -p <pids>` call and never targeted by any cancel/kill/repoint operation in this stream's session; every cancel_task/cancel call in both test suites operates exclusively against FakeProvider/FakeSchedulerBackend in-memory fixtures, never against a live PID or live provider task"
    gate: "brief 51 §7's required 'no foreign session, poller, schedule or socket was mutated' statement; brief 51 §8's negative list"
---

# SOW-01 — T0-R0 rotation cleanup and refusal fixture: all fourteen probes shipped

## 0. Charter and lease

Requested by Master zem7's charter, `watchdog-t0-orgchart-stage-a` SOW-05
(`projects/zero-employee/sow/watchdog-t0-orgchart-stage-a/watchdog-t0-orgchart-stage-a-SOW-05-charter-t0-r0-rotation-cleanup.md`,
landed at org trunk commit `3d47cb0307d9c8ddb699ba5a330a2c024f58ca52`, PR #406,
merged and Sparring-approved). This is a fresh executing-stream chain
(`t0-r0-rotation-cleanup`) per the charter's own §9 resume pointer ("The
stream files its own SOW-1 against this lease"); the charter itself stays
in the `watchdog-t0-orgchart-stage-a` chain per its §0 ("no new stream id,
no new packet" refers to the charter document, not the executing stream's
own SOW record).

Spec: `projects/zero-employee/briefs/51-principal-heartbeat-rotation-fail-closed-incident-disposition-2026-09-03.md`
sections 4 (required lifecycle model) and 6 (acceptance floor), read in
full and implemented as stated — not paraphrased into a divergent shape.

**Path lease, exactly as chartered, nothing else touched:**

- Org repo (`rodriveracom/org-zeroemployeeorg`): `tools/seat-watchdog/`,
  `tools/seat-registry/`, `projects/zero-employee/sow/watchdog-t0-orgchart-stage-a/`
  (+ this stream's own new chain dir, `projects/zero-employee/sow/t0-r0-rotation-cleanup/`,
  which is this SOW's own home, not a lease expansion).
- Work repo (`rodriveracom/zero-employee`): `src/zero_employee/runtimes/codex.py`,
  `src/zero_employee/runtimes/__init__.py` (untouched — no change was needed),
  `tests/test_codex_runtime.py`.

**Owner:** stream `t0-r0-rotation-cleanup`, this SOW's sole author.

## 1. What shipped

Two new files in the org repo implement brief 51 §4's lifecycle model and
§6's fourteen-probe floor as a pure, injectable-provider module, following
this repo's existing convention (`tools/seat-watchdog/watchdog.py`):

- **`tools/seat-watchdog/rotation.py`** — `ActivityRecord` (brief 51 §4's
  fourteen named fields, verbatim), `TaskState`/`BindingReleaseState`/
  `AdmissionRefusalReason` enums, the `TaskProvider` port, `is_positively_owned`
  (the one predicate every refusal probe reduces to: exact `binding_id` AND
  exact `lease_epoch`, never session/seat/PID/subject/persona fallback),
  `release_binding` (steps 2-8 of the release transition; step 1,
  freeze-new-work, is registry-side and out of this module's lease),
  `admit_successor_task`, `resolve_peer`, `check_pid_ownership`,
  `validate_no_forged_authority`, `rotation_reproduction` (the known-bad/
  repaired scenario function probes 1 and 14 both drive), and
  `run_unchanged_ticks`/`coordination_delta_while_busy` (probes 10/11).
- **`tools/seat-watchdog/test_rotation.py`** — one test function per
  numbered probe (`test_probe_1` through `test_probe_14`), 35 individual
  `F.check` assertions, run via the repo's existing `Failures` harness
  (no pytest in this repo, matching `test_watchdog.py`/
  `test_resolve_membership.py` precedent).

One extension in the work repo, the minimum brief 51 §3 authorizes ("the
minimum provider-adapter path needed to enumerate and cancel scheduled
tasks"):

- **`src/zero_employee/runtimes/codex.py`** — `ScheduledTask`,
  `SchedulerUnavailable`, `SchedulerBackend` (Protocol), `FakeSchedulerBackend`,
  `enumerate_scheduled_tasks`, `cancel_scheduled_task`. This is a
  *structural* adapter surface only — it has no knowledge of `binding_id`,
  `lease_epoch`, or ownership; those judgments stay entirely in the
  org-side `rotation.py` and are never duplicated here. The two modules are
  NOT cross-imported (org and work are separate repos); a real wiring maps
  `ScheduledTask` -> `ActivityRecord` field-by-field at a future call site
  this charter does not itself build.
- **`tests/test_codex_runtime.py`** — five new tests for the adapter
  primitive (owned-only enumeration, unavailable-raises-not-empty,
  exact+idempotent cancel, unknown-id reports false, cancel-failure marks
  `CANCEL_FAILED`).

`src/zero_employee/runtimes/__init__.py` was in the lease but needed no
change — its single docstring line already covers this addition; touching
it would have been a no-op diff, so it was left alone.

## 2. Why the scenario function needed a correction mid-session

My first draft of `rotation_reproduction`'s known-bad branch called
`admit_successor_task` directly with `apply_repair=False` (skipping only
`release_binding`) and expected it to reproduce the injection. It didn't —
`admit_successor_task`'s binding/epoch check refused the foreign task
immediately, because that check *is* the fix, not a pre-existing gate. A
known-bad control built by calling into the repair path can never fail;
that would have been a false positive on my own probe 1/14 evidence.

The actual defect (brief 51 §1) is that job `3474d453` never passed through
*any* binding-aware gate — the provider's scheduler fired the predecessor's
prompt on its own recurring cadence, independent of which binding currently
held the seat. I corrected the known-bad branch to model that absence
directly: ask the fake provider whether the predecessor's task is still
`ACTIVE` and would still fire, with no admission check interposed at all.
That reproduces `injected=True` without presupposing the fix, and the
repaired branch (which runs `release_binding` first, cancelling the task at
the provider, then additionally proves `admit_successor_task` would refuse
it even if cancellation had somehow been skipped) then closes it on both
layers. Caught by running the test suite before claiming any probe
SHIPPED, not asserted from reading the code — `abweichung: DISCOVERED-WORK`
inside this single session, no external plan divergence to declare since
this is the chain's first rev.

## 3. Fourteen-probe result set (brief 51 §6, verbatim numbering)

All fourteen pass at work-repo head `eb849380717a24b02756cb8707a895588e6f06cf`
/ org-repo head `3f982160bb636c62e0e7ef7d1bcf4cb18340e3f5`. Every refusal
probe's known-bad control was run and shown positive BEFORE the repaired
assertion, per §6's opening line — the test functions below execute both
halves in that order, not just describe it.

1. **Reproduce job 3474d453 across a same-process sas4-to-sas5 rotation.**
   `test_probe_1`: known-bad control (`apply_repair=False`) shows
   `injected=True` against a task still `ACTIVE` with no gate; repaired
   path (`apply_repair=True`) shows `injected=False`, `release_outcome=RELEASED`. PASS.
2. **A released binding with an active provider task becomes
   RELEASE_PENDING_CLEANUP, not RELEASED.** `test_probe_2`: an `ACTIVE`
   task whose `cancel_task` is made to fail forces
   `RELEASE_PENDING_CLEANUP` with a non-empty `half_door`. PASS.
3. **Successful exact cancellation permits release and repeated
   cancellation is idempotent.** `test_probe_3`: first `release_binding`
   call cancels and returns `RELEASED`; second call against the same
   now-cancelled task returns `RELEASED` again with zero new cancellations
   (`already_cancelled_task_ids` populated, `cancelled_task_ids` empty). PASS.
4. **A task with the same seat and session but a different binding or
   lease epoch is refused as foreign; never adopted.** `test_probe_4`:
   fixture explicitly shares `session_id`/`seat_kind` with the successor
   (asserted as the reproduction precondition) yet is refused
   `FOREIGN_BINDING`; a same-binding-different-epoch variant is refused
   `FOREIGN_LEASE_EPOCH`. PASS.
5. **A PID reused by another process cannot satisfy ownership or become a
   kill target.** `test_probe_5`: PID match alone (no start-time evidence)
   -> `False`; PID match with a *different* start time (genuine reuse) ->
   `False`; PID match with matching start time -> `True`. PASS.
6. **Missing task enumeration or provider auth refuses cleanup and records
   the half-door; does not claim absence.** `test_probe_6`:
   `raise_on_enumerate=True` forces `RELEASE_PENDING_CLEANUP` with
   `half_door` naming "unavailable", never a silent `RELEASED`. PASS.
7. **The current handle's mailbox cursor continues while the predecessor
   poller is retired.** `test_probe_7`: predecessor's own poller task is
   cancelled and the binding reaches `RELEASED`; the successor's identity
   never appears among cancelled/already-cancelled ids — its own cursor is
   untouched by construction (this module never receives the successor as
   a release target). PASS.
8. **A stale task ID, missing background task, stale UDS peer and released
   binding each fail independently with typed diagnostics.** `test_probe_8`:
   (a) unknown `task_id` cancel reports `False`, not silent success; (b)
   empty enumeration for an unrelated session still yields a clean
   `RELEASED` (zero owned tasks is not an error); (c) `resolve_peer` never
   echoes the stale cached socket; (d) a `CANCELLED`-state task still
   bearing the predecessor's `binding_id` is refused `FOREIGN_BINDING` at
   admission. PASS.
9. **Re-resolving a peer returns the current binding; an old socket is
   never contacted.** `test_probe_9`: `resolve_peer` returns only the
   current socket; a fake "contact" call list shows the stale socket was
   never dialed. PASS.
10. **Sixty unchanged one-minute liveness ticks produce zero model calls.**
    `test_probe_10`: `run_unchanged_ticks(60)` returns 60 results,
    `sum(model_calls_made) == 0`. PASS.
11. **A qualifying coordination delta produces at most one wake while the
    actor is busy.** `test_probe_11`: five qualifying deltas while busy
    produce `wake_queued=True` (a boolean ceiling, not a count of five) and
    `model_calls_made=0`; zero deltas produce `wake_queued=False`. PASS.
12. **Cleanup cannot kill, cancel, repoint or inspect for mutation any
    activity not positively owned by the releasing binding.**
    `test_probe_12`: a foreign task sharing only `session_id` (modeling the
    exact `zep4`-adjacent shape — same session, different binding) is
    never passed to `cancel_task` and appears in
    `foreign_task_ids_untouched`; `is_positively_owned` independently
    accepts the own task and rejects the foreign one. PASS.
13. **A forged injected frame cannot create a task, advance liveness,
    release a seat, or acquire authority.** `test_probe_13`: a frame
    naming an unregistered `binding_id` is refused `FORGED_FRAME`; a frame
    naming a real `binding_id` but a wrong `lease_epoch`/`session_id` is
    also refused `FORGED_FRAME`; a genuine matching frame is accepted with
    no exception. PASS.
14. **The known-bad control first demonstrates injection; the repaired
    system then makes it unreachable.** `test_probe_14`: same scenario
    function as probe 1, asserted as its own numbered floor per brief 51's
    "none dropped, none renumbered," plus the negative-authority check
    (below). PASS.

## 4. Required receipts (brief 51 §7)

- **Incident message ID:** `msg_e62915bb-24a8-491e-aab9-44bb14ccc387`
  (org issue #222 comment 5529331596).
- **Containment message ID:** `msg_72ff5052-7326-4859-865c-18f3e076d359`
  (org issue #222 comment 5529398314).
- **Exact heads:** org-repo `3f982160bb636c62e0e7ef7d1bcf4cb18340e3f5`
  (branch `stream/t0-r0-rotation-cleanup/sow-01`, this SOW's own commit);
  work-repo `eb849380717a24b02756cb8707a895588e6f06cf` (branch
  `stream/t0-r0-rotation-cleanup`, pushed to `origin/stream/t0-r0-rotation-cleanup`).
- **Path lease and owner:** §0 above; owner is this stream,
  `t0-r0-rotation-cleanup`, sole author of both commits.
- **Before/after provider task enumerations (safe identifiers only):**
  *Before* (the fixture, `test_probe_1`/`test_probe_14`): one `ActivityRecord`
  seeded, `task_id="3474d453"`, `state=ACTIVE`, `binding_id="binding-sas4"`,
  `lease_epoch=4`, `session_id="session-shared-process-1"` (mirrors job
  3474d453's real shape from brief 51 §1 — id, cadence `*/1 * * * *`,
  session-scoped — with a synthetic binding/session id since the real
  session's provider state is not touched by this stream). *After*
  (post-`release_binding`): the same `task_id` re-enumerated with
  `state=CANCELLED` (asserted directly in `probe14-negative-authority-task-cancelled`).
  Work-repo adapter mirrors the identical before/after shape independently
  in `test_scheduled_task_cancel_is_exact_and_idempotent`
  (`ACTIVE` -> `CANCELLED`, exact `task_id="3474d453"`).
- **Before/after process census, owned pollers only:** this stream owns no
  pollers of its own (it is a one-shot implementation stream, not a
  long-lived binding with a registered poller) — there is no before/after
  delta to report for this stream's own activity. The five foreign
  fixtures observed (below) are NOT owned by this stream and their
  before/after state is identically live-unchanged, confirmed by the
  single read-only census in §5.
- **Complete numbered probe result set:** §3 above, all fourteen PASS.
- **Negative-authority test result:** `probe14-negative-authority-task-cancelled`
  — after the repaired `rotation_reproduction` path runs, re-enumerating
  the provider shows the previously-`ACTIVE` task now `CANCELLED`. This
  proves the repair exercises real cancellation authority against the
  provider (not merely a refusal at the admission boundary that leaves the
  underlying task still scheduled) — the actual failure shape brief 51
  names ("the old prompt cannot enter the successor").
- **Model-call count, unchanged-state fixture:** `probe10-zero-model-calls`
  — 60 unchanged one-minute ticks, `sum(model_calls_made) == 0`.
- **Explicit statement — no foreign session/poller/schedule/socket mutated:**
  see §5.

## 5. Live fixtures observed, not touched — process census

Per charter §5, the five released-and-live orphaned pollers plus the
`zep4` duplicate pair were available as present-tense evidence for this
stream's own known-bad-control reproduction (probes 1/14), not as targets
for reconciliation (that is ROT0's scope — brief 54 amends brief 53, not
brief 51; explicitly out of this charter, restated at charter §5's own
"scope discipline" section).

**One read-only `ps -p <pid-list>` call, this session, no other process
inspection or mutation of these seven PIDs:**

```
  PID  PPID     ELAPSED COMMAND
29360 29358 03-00:58:39 seat-poll.sh --seat "Sparring (DuckTyper)" --handle dts2
32504 32502 03-00:55:37 seat-poll.sh --seat "Master (DuckTyper)" --handle dtm1
43727 49790 02-20:16:05 seat-poll.sh --seat "Sparring (zero-employee)" --handle zes3
99151 49790 03-01:17:01 seat-poll.sh --seat "Sparring (zero-employee)" --handle zes2
44071 90954 02-08:44:25 seat-poll.sh --seat "Principal (zero-employee)" --handle zep3
57394 90954 01-17:37:45 seat-poll.sh --seat "Principal (zero-employee)" --handle zep4
24260 90954 01-17:04:37 seat-poll.sh --seat "Principal (zero-employee)" --handle zep4
```

All seven confirmed live at census time, matching the charter's cited
PIDs exactly (zes2 99151, zes3 43727, zep3 44071, dtm1 32504, dts2 29360,
zep4 duplicate 57394/24260). No `kill`, `cancel`, provider API call, or
transcript/state-file edit was issued against any of these seven PIDs, or
against any process/session/schedule/socket outside this stream's own
in-memory `FakeProvider`/`FakeSchedulerBackend` test fixtures, at any point
in this session.

**Explicit statement (brief 51 §7's required closing line): no foreign
session, poller, schedule, or socket was mutated by this stream.** Every
`cancel_task`/`cancel_scheduled_task`/`kill` call executed during this
session's test runs operated exclusively against synthetic, in-process
fixture objects (`FakeProvider` in `test_rotation.py`,
`FakeSchedulerBackend` in `test_codex_runtime.py`) constructed fresh inside
each test function; none held a real PID, real session id, or real
provider credential, and none of the seven live PIDs above (or any other
live process) was named as an argument to any cancel/kill call.

## 6. RIM0 fence — grep-verifiable, zero diff lines

```
$ cd zero-employee-worktrees/t0-r0-rotation-cleanup
$ git diff -- internal/organization/ | wc -l
0
$ find internal/organization -type f
internal/organization/organization.go
internal/organization/work_test.go
internal/organization/organization_test.go
internal/organization/work.go
```

All four files present, unmodified, at work head `eb849380717a24b02756cb8707a895588e6f06cf`.

## 7. What this stream did NOT do (explicitly, matching charter §6)

Did not kill, cancel, or inspect-for-mutation any of the five live
orphaned pollers or the zep4 duplicate pair (observed only, §5). Did not
edit any Claude transcript or provider state file. Did not repoint job
3474d453's real prompt anywhere. Did not preserve any one-minute model
cadence under another name — `rotation.py` has no model client anywhere
in its import graph, confirmed by inspection (stdlib only: `dataclasses`,
`enum`, `typing`). Did not infer vacancy from silence anywhere in
`release_binding` (every non-`RELEASED` path is an explicit
`RELEASE_PENDING_CLEANUP` with a stated `half_door`, never a default).
Did not touch `internal/organization/**` (§6 above). Did not start RIM0,
APP-V0 D, DD0, or implement brief 54's `BindingActivityLease`/ROT0 object
model (§2 above; that model's states — `ORPHANED`/`DUPLICATE`/`UNMANAGED`/
`PLANNED`/`STARTING`/`FREEZE_REQUESTED`/`FROZEN` — do not appear anywhere
in `rotation.py`, which uses only brief 51 §4's own five states). Did not
ask the Operator to manage any recurring job.

## 8. Channel audit

All decisions and findings this session are filed in this SOW; no
ruling-request was needed (no fork was encountered that this charter's
own text did not already resolve — the one design correction in §2 was a
self-caught implementation bug, not a scope ambiguity, and is recorded
here as `SELF-CORRECTION`-in-spirit even though this SOW's overall
`lifecycle` is `CLOSEOUT-RECORD` for the chain as a whole).

## 9. Resume pointer

This stream's scope is complete: all fourteen probes pass at one exact
head pair, all required receipts are present above, the RIM0 fence is
unbroken, and both branches are pushed
(`stream/t0-r0-rotation-cleanup` on `zero-employee`;
`stream/t0-r0-rotation-cleanup/sow-01` on the org repo, not yet merged to
org `main` — that merge, this chain's closing SOW, and the
watchdog-t0-orgchart-stage-a dependency-map cursor correction (charter §8)
are Master's integration act, not this stream's. `restaufwand: 0` — nothing
is left in this stream's own lease; the next act is Master review and
integration, then RIM0 as brief 51 §9 sequences.
