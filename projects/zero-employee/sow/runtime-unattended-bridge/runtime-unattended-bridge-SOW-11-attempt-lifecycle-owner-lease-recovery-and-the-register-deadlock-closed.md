---
sow: runtime-unattended-bridge
n: 11
schema_rev: 17
project: zero-employee
genre: sow
created: '2026-09-10'
updated: '2026-09-10'
supersedes: 10
status: HELD
lifecycle: SELF-CORRECTION
issue_first: true
requested_by: "Principal msg_523a7a69 (lease/owner-death/recovery required after 17/17 narrow pass), msg_903533b0 (two further liveness defects at 99a6a69: replay-ambiguous CLI does zero work, legacy in_flight records stuck forever), and the gate 18 isolated-container deadlock report (pytest PID 182, WCHAN locks_lock_inode_wait, 56 percent) -- all relayed by Master, plus Master's own zeoBin PATH-pin finding from an earlier round, closed this round alongside"
binds: [operator-runtime-restoration]
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: zero-employee
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo1
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-zeoruntime-repo2
branch: master/zeoruntime-repo2
last_host: rodbot-local
last_head_sow_repo: 157d267259021647e324381f3f96f2e6c6088456
last_head_work_repo: 3aad8d32f8730286059ee3aafe3c7e274fb2ccc3
ledger:
  - claim: attempt-lease-owner-and-recovery-transition-added
    state: SHIPPED
    commit: 99a6a694f35b5315d52e2cdab9fe8cec2a7d0ec8
    check: "SUPERSEDED IN PART -- see the register-deadlock and two-liveness-defect claims below for the corrections this same design needed one and two rounds later; recorded here as the initial, real, but incomplete shape. RelayMessage gained delivery_attempt_owner, delivery_attempt_lease_expires_at, and a fourth delivery_attempt_status value, ambiguous. begin_delivery_attempt stamps every attempt with _process_identity() (hostname:pid) and a bounded lease deadline. New function reclaim_expired_delivery_attempt fires on lease expiry or a locally-confirmed-dead owner (os.kill(pid, 0) raising ProcessLookupError), moving the attempt to ambiguous, never failed, without touching delivery_attempts/delivery_incarnation. tick() calls it speculatively before every begin_delivery_attempt, making a driver death self-healing across a restart since pending_outbound selects on state==queued, which begin_delivery_attempt never changes. py_compile clean; not run under pytest, per this stream's standing constraint."
    gate: "none — py_compile only"
  - claim: go-zeobin-path-pin-fixed
    state: SHIPPED
    commit: a5626a0be122df99f8b037823a93a12210c89567
    check: "relayAuthorityDirectory.ZeoBin's PATH-resolved 'zeo' fallback removed entirely; WriteAuthorityOf now refuses with ErrRelayAuthorityZeoBinUnconfigured before any exec.Command call if ZeoBin is empty, matching RelayRoot's own existing refusal shape. bridge enqueue and bridge watch both gained a required --zeo-bin flag, threaded straight into relayAuthorityDirectory, refusing early if missing. gofmt clean, go vet clean, go build ./... clean across the whole module, all re-verified this round."
    gate: "none — gofmt/go vet/go build only, per this stream's standing constraint against host test execution (no go test run)"
  - claim: register-reconcile-wait-deadlock-closed-gate-18
    state: SHIPPED
    commit: 3aad8d32f8730286059ee3aafe3c7e274fb2ccc3
    check: "Gate 18's real isolated-container deadlock (pytest PID 182, fd 11 and fd 12 both naming .../principal.lock, WCHAN locks_lock_inode_wait after 8 minutes, output stopped at 56 percent) was caused by register()'s prior round's unconditional _principal_authority_lock wrapping the EXCLUSIVE_SEATS reconcile-window sleep loop, which retire() (needing the same lock) could not run through -- proven same-process by tests/test_relay.py's own fake_sleep calling relay.retire() mid-wait, and named by Master as also a real cross-process defect, not merely a test artifact. Restructured into two phases: the reconcile-window wait now runs entirely BEFORE the lock is acquired, as an advisory loop that decides and writes nothing; the lock is acquired only afterward, wrapping every read/check and a single fresh, non-sleeping peer re-check immediately before save_instance -- safety (atomic check-then-write) and liveness (never held across a wait) both hold, traced by hand against both existing fake-clock tests (test_register_reconciles_within_window_before_refusing, test_register_still_refuses_once_the_window_expires) line by line, confirming unchanged pass/fail outcomes and unchanged clock arithmetic since sleep/monotonic call sites moved location but not behavior. A NEW real cross-process test was added (test_register_reconciles_within_window_against_a_real_cross_process_retire, tests/test_relay.py): an actual child process (subprocess.Popen, sys.executable, PYTHONPATH pointed at this work_repo's own src/ so the child imports the exact code under test, never an installed site-packages copy) sleeps 0.5s then calls relay.retire() on the peer, while this process's own register() call sits inside a real, real-wall-clock 10-second reconcile window; asserts the child exits 0 and the caller's register() succeeds. The disproved source comment ('register() ... cannot self-deadlock, grep-verified') is corrected in place to name the real distinction Master drew: lock-ordering (grep-verifiable, and true) is not the same property as never holding a lock across a wait for an event that needs the same lock (behavioral, and what gate 18 actually found) -- the correction states this explicitly rather than simply deleting the disproved claim."
    gate: "none — py_compile/ruff format only; gate 18 itself is Principal's isolated CI to re-run, not this stream's to claim passing"
  - claim: replay-ambiguous-cli-zero-work-defect-closed
    state: SHIPPED
    commit: 3aad8d32f8730286059ee3aafe3c7e274fb2ccc3
    check: "Isolated attempt-recovery review v1 at 99a6a69 (4 pass / 2 fail, real processes) found zeo relay replay-ambiguous calling begin_delivery_attempt(..., allow_replay_of_ambiguous=True) and exiting without ever transporting -- the CLI process's own exit immediately made the new in_flight attempt's owner dead, and the next tick reclaimed it straight back to ambiguous, forever, regardless of how many times the command ran: zero effects, no matter the invocation count. Fixed by separating authorization from attempt-creation: new function authorize_replay_of_ambiguous() clears delivery_attempt_status from ambiguous back to None WITHOUT beginning an attempt itself (delivery_attempts left unchanged; incarnation/owner/lease cleared as stale). begin_delivery_attempt() no longer accepts any ambiguous-bypass flag at all -- it refuses unconditionally on delivery_attempt_status == 'ambiguous', full stop, closing the exact door the flag opened. The CLI subcommand now calls authorize_replay_of_ambiguous() and prints that no attempt was begun; the actual next attempt is created by whichever ordinary tick() next encounters the message, which always transports immediately after its own begin_delivery_attempt() call in the same process. Per Master's explicit instruction not to relax the assertion to accept zero work: new test test_replay_ambiguous_reaches_delivered_via_a_subsequent_tick (tests/test_codex_runtime.py) simulates a dead-owner in_flight attempt, reclaims it, authorizes a replay, runs a REAL tick() against a FakeCodexRuntime, and asserts result['delivered'] == 1 and the message's own delivery_attempt_status == 'delivered' -- demonstrated progress, not merely that ambiguity was cleared or that a second begin was refused."
    gate: "none — py_compile only; this test is written and reasoned through, not executed under pytest, per this stream's absolute constraint"
  - claim: legacy-in-flight-no-lease-stuck-forever-defect-closed
    state: SHIPPED
    commit: 3aad8d32f8730286059ee3aafe3c7e274fb2ccc3
    check: "Same review round's second failure: reclaim_expired_delivery_attempt() computed lease_expired as False whenever delivery_attempt_lease_expires_at was None (a real record written before these fields existed, or any other anomaly, reads them back as pydantic's None default) -- absence read as benign for, in Master's count, the seventh time in this program, leaving such a record in_flight forever with last_error left at None, reachable by nothing. Fixed with a third, explicit disposition: legacy_unknown = lease_expires_at is None triggers the SAME ambiguous transition as an actually-expired lease or a confirmed-dead owner -- bounded (fires on the very next reclaim call, not indefinitely), non-resending (delivery_incarnation/delivery_attempts left untouched as evidence), and distinctly labeled in last_error so the record's own history says why. New test test_legacy_in_flight_record_with_no_lease_is_reclaimed_not_stuck_forever (tests/test_codex_runtime.py) synthesizes exactly such a record (in_flight, real delivery_incarnation, owner=None, lease_expires_at=None, via direct save_message rather than begin_delivery_attempt, since no post-lease code path can produce this shape -- it exists only to represent the pre-lease legacy case), asserts it is reclaimed to ambiguous immediately with the incarnation preserved, then asserts authorize_replay_of_ambiguous() plus a real tick() against FakeCodexRuntime STILL reaches delivered -- progress all the way from a synthesized stuck-forever state to an actual delivery, not merely that the record moved out of in_flight."
    gate: "none — py_compile only; written and reasoned through, not pytest-executed"
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** HELD

# runtime-unattended-bridge SOW-11 — the attempt lifecycle gets an owner, a lease, and a recovery transition; the register reconcile-wait deadlock is closed

## 0 — Stream identity handshake

**Stream:** `runtime-unattended-bridge` · **SOW:** this file, `n: 11`,
`supersedes: 10` · **DoD:** unchanged. This rev covers three rounds of
Master's review compressed into one filing, per Master's own instruction
("treat these as ONE fix, not three"): the initial lease/owner/recovery
build (`99a6a69`), the Go `zeoBin()` PATH-pin fix (`a5626a0`), and the
gate-18 deadlock plus two further liveness defects found against the
lease work itself (`3aad8d3`).

## 1 — The through-line Master named

Three separate safety mechanisms, three separate times, each converted a
real defect into a liveness failure:

1. The attempt FENCE (Master asked for it) deadlocked forever on driver
   death — no lease, no recovery. Closed by `99a6a69`'s lease/owner/
   `reclaim_expired_delivery_attempt`.
2. `register()`'s unconditional lock (Master asked for it) deadlocked
   gate 18 at 56% by holding exclusion across the reconcile wait. Closed
   by `3aad8d3`'s two-phase restructure.
3. The `replay-ambiguous` CLI (this stream built it) created an
   unresolvable attempt and exited, so ambiguity was permanent. Closed by
   `3aad8d3`'s `authorize_replay_of_ambiguous()`, which never begins an
   attempt itself.

Master's framing, carried forward as this stream's own standing check
from here on: **when an exclusion or a fence is added, state explicitly
what must still be able to make progress, and prove it** — not merely
that the unsafe case now refuses.

## 2 — What actually shipped, briefly (full detail in the ledger above)

- `delivery_attempt_owner` / `delivery_attempt_lease_expires_at` /
  `delivery_attempt_status: "ambiguous"` (new), `_process_identity()`,
  `_owner_presumed_dead()`, `reclaim_expired_delivery_attempt()` — the
  lease and the recovery transition.
- `register()` restructured: the EXCLUSIVE_SEATS reconcile wait now runs
  entirely lock-free; the lock wraps only the decision-and-write, ending
  in one fresh, non-sleeping re-check immediately before the write.
- `authorize_replay_of_ambiguous()` — clears ambiguity without beginning
  an attempt; `begin_delivery_attempt()` now refuses `"ambiguous"`
  unconditionally, no bypass flag.
- `reclaim_expired_delivery_attempt()`'s third disposition: a missing
  lease is `legacy_unknown`, reclaimed immediately, never left alone.
- `relayAuthorityDirectory.ZeoBin` (Go): PATH-fallback removed, required
  and refusing when unset; `--zeo-bin` added to `bridge enqueue`/`bridge
  watch`.
- Four new tests: one real cross-process `register()`/`retire()`
  schedule (`tests/test_relay.py`), two progress proofs reaching
  `"delivered"` from a dead-owner attempt and from a synthesized legacy
  stuck record (`tests/test_codex_runtime.py`).

## 3 — What this round does NOT claim

None of the new tests have been run under `pytest` by this stream (the
standing absolute constraint) — they are written, compile-clean, and
reasoned through by hand against the exact mechanisms they exercise, not
asserted blind. Isolated CI (gate 18, gate 19, and any further
attempt-recovery review rounds) is Principal's to run and this stream's
only to respond to. The `Poll`/submission/readback DoD (Principal
msg_33403765, relayed by Master) has not been started — explicitly
sequenced by Master to follow the lease/recovery work, not precede it.

## 4 — Open, unchanged

The Go-side relay-instance/native-incarnation namespace mapping, the Go
bound-terminal driver's own freeze/reconcile against this receipt path,
and the full `Poll`/submission/readback DoD (`bound_terminal_driver.go`'s
`Poll` still returns `nil, nil`; `bridgeAckCommand` is still read-only;
`ack_bound` is wired into neither).

## 5 — What Master should do with this

Release `3aad8d3` to gate 18/19 and to a fresh attempt-recovery review
round covering the two newly-closed liveness defects. Independently,
confirm the Go housekeeping item is resolved (`master-zeoruntime-repo2`
carries no uncommitted `bridge_watcher.go`/`bridge_relay_authority.go` as
of this SOW).
